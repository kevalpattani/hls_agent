#!/usr/bin/env python3

import os
import sys
import json
import re
import shutil
import subprocess
import time
import xml.etree.ElementTree as ET
from pathlib import Path

from google import genai
from google.genai import types

# ============================================================
# 1. CONFIGURATION
# ============================================================

API_KEY = os.environ.get("GEMINI_API_KEY")

if not API_KEY:
    print("[FATAL] GEMINI_API_KEY environment variable is not set.")
    sys.exit(1)

client = genai.Client(api_key=API_KEY)

CANDIDATE_MODELS = [
    "gemini-3.1-flash-lite",
    "gemini-flash-lite-latest",
    "gemini-2.5-flash-lite",
    "gemini-2.5-flash",
]

CPP_FILE = Path("src/kernel.cpp")
TCL_SCRIPT = Path("scripts/run_hls.tcl")
XML_REPORT = Path("proj_softmax/solution1/syn/report/csynth.xml")
LOG_FILE = Path("run.log")
VITIS_LOG = Path("vitis_hls.log")
MARKDOWN_REPORT = Path("dse_report.md")

MAX_ITERATIONS = 3
REJECT_WORSE_INTERVAL = True

# ============================================================
# 2. UTILITY FUNCTIONS
# ============================================================

def print_separator(char="=", width=80):
    print(char * width)

def safe_int(value):
    if value is None:
        return None
    try:
        return int(value)
    except (ValueError, TypeError):
        return None

def read_text_file(path):
    if not path.exists():
        return ""
    try:
        return path.read_text(encoding="utf-8", errors="replace")
    except Exception as exc:
        print(f"[WARN] Could not read {path}: {exc}")
        return ""

def write_text_file(path, content):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(content, encoding="utf-8")

# ============================================================
# 3. HLS REPORT EXTRACTION
# ============================================================

def extract_hls_state(xml_path, log_path):
    state = {
        "latency": None,
        "interval": None,
        "DSP": None,
        "BRAM_18K": None,
        "warnings": [],
    }

    if xml_path.exists():
        try:
            tree = ET.parse(xml_path)
            root = tree.getroot()

            # Latency
            latency_paths = [
                ".//PerformanceEstimates/SummaryOfOverallLatency/Average-caseLatency",
                ".//SummaryOfOverallLatency/Average-caseLatency",
            ]
            for path in latency_paths:
                node = root.find(path)
                if node is not None and node.text:
                    state["latency"] = safe_int(node.text)
                    if state["latency"] is not None: break

            # Interval (Throughput)
            interval_paths = [
                ".//PerformanceEstimates/SummaryOfOverallLatency/Average-caseInterval",
                ".//SummaryOfOverallLatency/Average-caseInterval",
                ".//PerformanceEstimates/SummaryOfOverallLatency/Interval-min"
            ]
            for path in interval_paths:
                node = root.find(path)
                if node is not None and node.text:
                    state["interval"] = safe_int(node.text)
                    if state["interval"] is not None: break

            # DSP
            dsp_paths = [".//AreaEstimates/Resources/DSP", ".//Resources/DSP"]
            for path in dsp_paths:
                node = root.find(path)
                if node is not None and node.text:
                    state["DSP"] = safe_int(node.text)
                    if state["DSP"] is not None: break

            # BRAM
            bram_paths = [".//AreaEstimates/Resources/BRAM_18K", ".//Resources/BRAM_18K"]
            for path in bram_paths:
                node = root.find(path)
                if node is not None and node.text:
                    state["BRAM_18K"] = safe_int(node.text)
                    if state["BRAM_18K"] is not None: break

        except Exception as exc:
            print(f"[WARN] Failed to parse HLS XML: {exc}")
    else:
        print(f"[WARN] XML report not found: {xml_path}")

    actual_log = None
    if log_path.exists():
        actual_log = log_path
    elif VITIS_LOG.exists():
        actual_log = VITIS_LOG

    if actual_log:
        try:
            content = read_text_file(actual_log)
            warning_patterns = [
                "ERROR:", "WARNING:", "Unable to schedule", "memory ports", 
                "Loop Constraint Status", "loop-carried", "dependency", 
                "II violation", "cannot meet", "failed to schedule", "dataflow"
            ]
            seen = set()

            for line in content.splitlines():
                line = line.strip()
                if not line:
                    continue

                if any(pattern.lower() in line.lower() for pattern in warning_patterns):
                    clean = re.sub(r"Resolution:.*", "", line).strip()
                    if clean and clean not in seen:
                        state["warnings"].append(clean)
                        seen.add(clean)
        except Exception as exc:
            print(f"[WARN] Failed to parse HLS log: {exc}")

    return state

# ============================================================
# 4. SOURCE CODE VALIDATION
# ============================================================

def clean_generated_cpp(code):
    if not code:
        return ""
    code = code.strip()
    code = re.sub(r"^\s*```(?:cpp|c\+\+|c)?\s*", "", code, flags=re.IGNORECASE)
    code = re.sub(r"\s*```\s*$", "", code)
    return code.strip()

def validate_cpp(code):
    if not code:
        return False, "Generated code is empty."
    if len(code) < 100:
        return False, "Generated code is suspiciously short."

    cpp_markers = ["void ", "float ", "int ", "for", "#pragma HLS"]
    marker_count = sum(1 for marker in cpp_markers if marker in code)

    if marker_count < 2:
        return False, "Generated code does not look like expected C++ HLS source."
    if code.count("{") != code.count("}"):
        return False, "Mismatched { } braces."

    bad_markers = ["Here is the modified code", "Here is the complete code", "Explanation:", "```json"]
    for marker in bad_markers:
        if marker.lower() in code.lower():
            return False, f"Generated C++ contains unexpected text: {marker}"

    return True, "OK"

# ============================================================
# 5. SYSTEM-2 COGNITIVE PROMPT
# ============================================================

def build_critic_prompt(state, cpp_code, iteration):
    warnings_text = "\n".join(f"- {warning}" for warning in state["warnings"])
    if not warnings_text:
        warnings_text = "- No compiler warnings were detected."

    latency = str(state["latency"]) if state["latency"] is not None else "UNKNOWN"
    interval = str(state["interval"]) if state["interval"] is not None else "UNKNOWN"
    dsp = str(state["DSP"]) if state["DSP"] is not None else "UNKNOWN"
    bram = str(state["BRAM_18K"]) if state["BRAM_18K"] is not None else "UNKNOWN"
    
    FENCE = "```"

    prompt = f"""
You are an elite AI Hardware Architect (a System-2 Cognitive Engine) specializing in AMD Versal DSP58 and URAM utilization.
Your objective is to achieve maximum throughput (lowest Initiation Interval II) on the provided ML kernel through advanced Architectural AST Rewriting.

This is DSE iteration {iteration}.

============================================================
CURRENT HARDWARE STATE
============================================================
Latency: {latency} cycles
Interval (Throughput): {interval} cycles
DSP: {dsp}
BRAM_18K: {bram}

============================================================
COMPILER WARNINGS / BOTTLENECKS
============================================================
{warnings_text}

============================================================
CURRENT C++ SOURCE
============================================================
{FENCE}cpp
{cpp_code}
{FENCE}

============================================================
INSTRUCTIONS FOR THE COGNITIVE ENGINE (SYSTEM 2)
============================================================
You must perform a Tree of Thoughts (ToT) analysis inside <thinking> tags BEFORE outputting JSON.

Inside the <thinking> block, you must:
1. Data-Flow Graph Analysis: Trace the RAW dependencies preventing II=1.
2. Strategy Generation: You must consider TASK-LEVEL PIPELINING. If the algorithm has sequential stages, propose a Dataflow Architecture using `#pragma HLS dataflow`. Break the monolithic function into smaller sub-functions connected by local arrays or `hls::stream`. 
3. Micro-Architecture: If Dataflow is overkill, propose Loop Fission/Fusion or deep Spatial Reduction Trees.
4. Selection: Select the strategy that maximizes concurrent DSP utilization and eliminates sequential bottlenecks.

After closing the </thinking> tag, output ONLY a valid JSON object matching this schema:

{{
    "bottleneck_class": "DATA_DEPENDENCY | MEMORY_CONTENTION | RESOURCE_EXHAUSTION",
    "selected_strategy": "Brief name of the winning architecture (e.g., Task-Level Dataflow)",
    "ast_rewrite_applied": true,
    "reasoning": "Technical explanation of why this architecture achieves pipeline concurrency.",
    "pragmas_to_inject": ["#pragma HLS dataflow"],
    "updated_cpp_code": "COMPLETE C++ SOURCE CODE WITH NEW ARCHITECTURE"
}}

RULES:
- The bottleneck_class MUST be exactly one of the three options above.
- Do NOT wrap the JSON in Markdown fences. Just raw JSON.
- The updated_cpp_code MUST contain the COMPLETE source file, not a snippet.
- CRITICAL HARDWARE RULE: If the algorithm requires multiple passes over the same input array (e.g., computing mean, then variance, then normalizing), you CANNOT pass the same array into multiple Dataflow sub-functions. You MUST create local caching arrays (e.g., `float local_in[VECTOR_LEN]`) inside the top-level function to store the data for subsequent passes.
"""
    return prompt

# ============================================================
# 6. GEMINI API CALL
# ============================================================

def ask_gemini(prompt):
    response_text = None
    successful_model = None

    for model_name in CANDIDATE_MODELS:
        print(f"[INFO] Consulting Gemini model: {model_name}")
        try:
            response = client.models.generate_content(
                model=model_name,
                contents=prompt,
                config=types.GenerateContentConfig(
                    temperature=0.1,
                ),
            )
            if response and response.text:
                response_text = response.text.strip()
                successful_model = model_name
                print(f"[SUCCESS] Gemini responded using {model_name}")
                break
        except Exception as exc:
            print(f"[WARN] {model_name} failed: {exc}")
            time.sleep(1)

    if not response_text:
        raise RuntimeError("All Gemini candidate models failed.")

    return response_text, successful_model

# ============================================================
# 7. PARSE SYSTEM-2 RESPONSE
# ============================================================

def parse_gemini_response(response_text):
    thinking_process = ""
    json_payload = response_text

    if "<thinking>" in response_text and "</thinking>" in response_text:
        thinking_process = response_text.split("<thinking>")[1].split("</thinking>")[0].strip()
        json_payload = response_text.split("</thinking>")[1].strip()

    cleaned = json_payload.strip()
    cleaned = re.sub(r"^\s*```json\s*", "", cleaned, flags=re.IGNORECASE)
    cleaned = re.sub(r"^\s*```\s*", "", cleaned)
    cleaned = re.sub(r"\s*```\s*$", "", cleaned)
    cleaned = cleaned.strip()

    try:
        decision = json.loads(cleaned)
        return decision, thinking_process
    except json.JSONDecodeError:
        pass

    start = cleaned.find("{")
    end = cleaned.rfind("}")
    if start != -1 and end != -1 and end > start:
        candidate = cleaned[start:end + 1]
        try:
            return json.loads(candidate), thinking_process
        except json.JSONDecodeError as exc:
            raise ValueError(f"Could not parse Gemini JSON: {exc}")

    raise ValueError("Gemini response did not contain valid JSON.")

def validate_decision(decision):
    if not isinstance(decision, dict):
        raise ValueError("Gemini response is not a JSON object.")

    required_fields = [
        "bottleneck_class",
        "selected_strategy",
        "ast_rewrite_applied",
        "reasoning",
        "pragmas_to_inject",
        "updated_cpp_code",
    ]

    for field in required_fields:
        if field not in decision:
            raise ValueError(f"Gemini response missing field: {field}")

    valid_classes = {"DATA_DEPENDENCY", "MEMORY_CONTENTION", "RESOURCE_EXHAUSTION"}
    if decision["bottleneck_class"] not in valid_classes:
        raise ValueError(f"Invalid bottleneck_class: {decision['bottleneck_class']}")

    code = clean_generated_cpp(decision["updated_cpp_code"])
    valid, reason = validate_cpp(code)
    if not valid:
        raise ValueError(f"Generated C++ failed validation: {reason}")

    decision["updated_cpp_code"] = code
    return decision

# ============================================================
# 8. RUN VITIS HLS
# ============================================================

def run_synthesis():
    print(f"\n[INFO] Running Vitis HLS synthesis (Script: {TCL_SCRIPT})...")
    if not TCL_SCRIPT.exists():
        print(f"[FATAL] TCL script not found: {TCL_SCRIPT}")
        return False

    try:
        result = subprocess.run(
            ["vitis_hls", "-f", str(TCL_SCRIPT)],
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            text=True,
            errors="replace",
        )
        write_text_file(LOG_FILE, result.stdout or "")
        
        if result.returncode != 0:
            print("[ERROR] Vitis HLS returned a non-zero exit code.")
            return False
            
        if not XML_REPORT.exists():
            print("[ERROR] Vitis HLS completed but csynth.xml was not found.")
            return False

        print(f"[SUCCESS] Synthesis completed.")
        return True
    except FileNotFoundError:
        print("[FATAL] 'vitis_hls' command was not found.")
        return False
    except Exception as exc:
        print(f"[ERROR] Failed to run Vitis HLS: {exc}")
        return False

# ============================================================
# 9. BACKUP / RESTORE
# ============================================================

def backup_source(iteration):
    backup = Path(f"{CPP_FILE}.iter{iteration}.bak")
    shutil.copyfile(CPP_FILE, backup)
    return backup

def restore_source(backup):
    shutil.copyfile(backup, CPP_FILE)

def generate_markdown_report(history):
    lines = ["# Vitis HLS Autonomous DSE Report\n", "| Iteration | Method | Latency | Interval | DSP | BRAM_18K | Status |", "|---:|---|---:|---:|---:|---:|---|"]
    for row in history:
        lines.append(f"| {row['iter']} | {row['tag']} | {row['latency']} | {row['interval']} | {row['dsp']} | {row['bram']} | {row['status']} |")
    
    lines.append("\n## Agent Decisions\n")
    for row in history:
        if row.get("reasoning"):
            lines.append(f"### Iteration {row['iter']}\n")
            lines.append(f"**Strategy Selected:** {row.get('strategy', 'N/A')}\n")
            lines.append(f"**Bottleneck:** {row.get('bottleneck', 'N/A')}\n")
            lines.append(f"**Reasoning:** {row.get('reasoning', 'N/A')}\n")
            
    write_text_file(MARKDOWN_REPORT, "\n".join(lines))

def display_state(label, state):
    print(f"\n[{label}]")
    print(f"  Latency : {state['latency']}")
    print(f"  Interval: {state['interval']}")
    print(f"  DSP     : {state['DSP']}")
    print(f"  BRAM18K : {state['BRAM_18K']}")
    print(f"  Warnings: {len(state['warnings'])}")

# ============================================================
# 10. MAIN AUTONOMOUS DSE ENGINE
# ============================================================

def main():
    print_separator()
    print("        AUTONOMOUS VITIS HLS SYSTEM-2 COGNITIVE DSE")
    print_separator()

    if not CPP_FILE.exists() or not TCL_SCRIPT.exists():
        print(f"[FATAL] Required project files missing.")
        sys.exit(1)

    print("\n[INFO] Reading baseline HLS report...")
    baseline_state = extract_hls_state(XML_REPORT, LOG_FILE)
    display_state("BASELINE", baseline_state)

    history = [{
        "iter": 0, "tag": "Baseline", "latency": baseline_state["latency"], "interval": baseline_state["interval"],
        "dsp": baseline_state["DSP"], "bram": baseline_state["BRAM_18K"],
        "status": "BASELINE", "bottleneck": "", "reasoning": "", "strategy": ""
    }]

    if baseline_state["latency"] is None:
        print("\n[INFO] Running baseline synthesis first...")
        if not run_synthesis():
            sys.exit(1)
        baseline_state = extract_hls_state(XML_REPORT, LOG_FILE)
        history[0].update({"latency": baseline_state["latency"], "interval": baseline_state["interval"], "dsp": baseline_state["DSP"], "bram": baseline_state["BRAM_18K"]})
        display_state("BASELINE AFTER SYNTHESIS", baseline_state)

    best_state = baseline_state.copy()
    last_run_failed = False
    last_run_regressed = False

    for iteration in range(1, MAX_ITERATIONS + 1):
        print("\n" + "="*80)
        print(f"        DSE ITERATION {iteration}")
        print("="*80)

        current_state = best_state.copy()
        
        if last_run_failed:
            current_state["warnings"].insert(0, "CRITICAL FEEDBACK: Your previous architectural rewrite crashed Vitis HLS (non-zero exit). Review your Dataflow memory arrays and try a different strategy.")
            last_run_failed = False
            
        if last_run_regressed:
            current_state["warnings"].insert(0, "CRITICAL FEEDBACK: Your previous architectural rewrite made the Initiation Interval (Throughput) WORSE. You MUST choose a different strategy.")
            last_run_regressed = False

        display_state("CURRENT BEST STATE", current_state)
        current_cpp = read_text_file(CPP_FILE)

        prompt = build_critic_prompt(current_state, current_cpp, iteration)

        try:
            response_text, model_used = ask_gemini(prompt)
            decision, thinking_process = parse_gemini_response(response_text)
            decision = validate_decision(decision)

            if thinking_process:
                print("\n[SYSTEM 2 COGNITIVE SCRATCHPAD]")
                print("------------------------------------------------------------")
                print(thinking_process)
                print("------------------------------------------------------------")

        except Exception as exc:
            print(f"\n[FATAL] Gemini decision failed: {exc}")
            break

        print("\n[AGENT DIAGNOSIS]")
        print(f"  Model       : {model_used}")
        print(f"  Strategy    : {decision['selected_strategy']}")
        print(f"  Bottleneck  : {decision['bottleneck_class']}")
        print(f"  AST Rewrite : {decision['ast_rewrite_applied']}")
        print(f"  Reasoning   : {decision['reasoning']}")

        try:
            backup = backup_source(iteration - 1)
        except Exception as exc:
            print(f"[FATAL] Could not backup source: {exc}")
            break

        write_text_file(CPP_FILE, decision["updated_cpp_code"])
        print(f"\n[SUCCESS] Architectural rewrite written to {CPP_FILE}")

        synthesis_ok = run_synthesis()

        if not synthesis_ok:
            print("\n[REJECT] Synthesis failed. Restoring previous source.")
            restore_source(backup)
            last_run_failed = True
            history.append({
                "iter": iteration, "tag": f"Agent Iter {iteration}",
                "latency": current_state["latency"], "interval": current_state["interval"], "dsp": current_state["DSP"],
                "bram": current_state["BRAM_18K"], "status": "REJECTED - SYNTHESIS FAILED",
                "bottleneck": decision["bottleneck_class"], "reasoning": decision["reasoning"],
                "strategy": decision["selected_strategy"]
            })
            continue

        new_state = extract_hls_state(XML_REPORT, LOG_FILE)
        display_state("NEW STATE", new_state)

        old_interval, new_interval = current_state["interval"], new_state["interval"]
        improved = (new_interval < old_interval) if (old_interval and new_interval) else (new_interval is not None)

        if old_interval and new_interval:
            print(f"\n[EVALUATION] Interval (Throughput): {old_interval} -> {new_interval} (delta {new_interval - old_interval:+d})")

        if REJECT_WORSE_INTERVAL and old_interval and new_interval and new_interval > old_interval:
            print("\n[REJECT] Throughput became worse. Restoring previous source.")
            restore_source(backup)
            last_run_regressed = True
            history.append({
                "iter": iteration, "tag": f"Agent Iter {iteration}",
                "latency": current_state["latency"], "interval": old_interval, "dsp": current_state["DSP"],
                "bram": current_state["BRAM_18K"], "status": "REJECTED - REGRESSION",
                "bottleneck": decision["bottleneck_class"], "reasoning": decision["reasoning"],
                "strategy": decision["selected_strategy"]
            })
            continue

        print("\n[ACCEPT] Optimization accepted.")
        best_state = new_state.copy()

        history.append({
            "iter": iteration, "tag": f"Agent Iter {iteration}",
            "latency": new_state["latency"], "interval": new_state["interval"], "dsp": new_state["DSP"],
            "bram": new_state["BRAM_18K"], "status": "ACCEPTED",
            "bottleneck": decision["bottleneck_class"], "reasoning": decision["reasoning"],
            "strategy": decision["selected_strategy"]
        })

    generate_markdown_report(history)

    print("\n" + "="*80)
    print("            FINAL DSE RESULTS")
    print("="*80 + "\n")
    print(f"{'Method / Step':<22} | {'Latency':<8} | {'Interval':<8} | {'DSP':<5} | {'BRAM':<5} | Status")
    print("-" * 80)
    for row in history:
        print(f"{row['tag']:<22} | {str(row['latency']):<8} | {str(row['interval']):<8} | {str(row['dsp']):<5} | {str(row['bram']):<5} | {row['status']}")
    print("-" * 80)
    print(f"\n[INFO] Report generated: {MARKDOWN_REPORT}")
    print(f"[INFO] Final Code: {CPP_FILE}")
    print("\n" + "="*80 + "\nDSE COMPLETE\n" + "="*80)

if __name__ == "__main__":
    main()