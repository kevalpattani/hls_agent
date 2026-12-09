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
    print("Set it with:")
    print("  export GEMINI_API_KEY='YOUR_API_KEY'")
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

MAX_ITERATIONS = 4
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
        "errors": [],
    }

    if xml_path.exists():
        try:
            tree = ET.parse(xml_path)
            root = tree.getroot()

            latency_paths = [
                ".//PerformanceEstimates/SummaryOfOverallLatency/Average-caseLatency",
                ".//SummaryOfOverallLatency/Average-caseLatency",
                ".//Average-caseLatency",
            ]
            for path in latency_paths:
                node = root.find(path)
                if node is not None and node.text:
                    state["latency"] = safe_int(node.text)
                    if state["latency"] is not None:
                        break

            interval_paths = [
                ".//PerformanceEstimates/SummaryOfOverallLatency/Average-caseInterval",
                ".//SummaryOfOverallLatency/Average-caseInterval",
                ".//PerformanceEstimates/SummaryOfOverallLatency/Interval-min",
                ".//SummaryOfOverallLatency/Interval-min",
            ]
            for path in interval_paths:
                node = root.find(path)
                if node is not None and node.text:
                    state["interval"] = safe_int(node.text)
                    if state["interval"] is not None:
                        break

            dsp_paths = [".//AreaEstimates/Resources/DSP", ".//Resources/DSP"]
            for path in dsp_paths:
                node = root.find(path)
                if node is not None and node.text:
                    state["DSP"] = safe_int(node.text)
                    if state["DSP"] is not None:
                        break

            bram_paths = [".//AreaEstimates/Resources/BRAM_18K", ".//Resources/BRAM_18K"]
            for path in bram_paths:
                node = root.find(path)
                if node is not None and node.text:
                    state["BRAM_18K"] = safe_int(node.text)
                    if state["BRAM_18K"] is not None:
                        break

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
                "WARNING:", "Unable to schedule", "memory ports", 
                "Loop Constraint Status", "loop-carried", "dependency", 
                "II violation", "cannot meet", "failed to schedule", "dataflow"
            ]
            error_patterns = [
                "ERROR:", "SYNTHESIS FAILED", "violates the dataflow", 
                "multiple writes", "multi-access"
            ]
            seen_warn = set()
            seen_err = set()

            for line in content.splitlines():
                line = line.strip()
                if not line:
                    continue

                if any(p.lower() in line.lower() for p in error_patterns):
                    clean = re.sub(r"Resolution:.*", "", line).strip()
                    if clean and clean not in seen_err:
                        state["errors"].append(clean)
                        seen_err.add(clean)

                elif any(p.lower() in line.lower() for p in warning_patterns):
                    clean = re.sub(r"Resolution:.*", "", line).strip()
                    if clean and clean not in seen_warn:
                        state["warnings"].append(clean)
                        seen_warn.add(clean)

        except Exception as exc:
            print(f"[WARN] Failed to parse HLS log: {exc}")

    return state

# ============================================================
# 4. CODE CLEANING & SANITY CHECKS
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
            return False, f"Generated C++ contains unexpected meta commentary: {marker}"

    return True, "OK"

# ============================================================
# 5. MULTI-AGENT PROMPTS & ARCHITECTURE
# ============================================================

def format_trajectory_memory(memory_bank):
    if not memory_bank:
        return "- No prior failures recorded yet. Exploration space is wide open.\n"
    
    formatted = ""
    for mem in memory_bank:
        formatted += (
            f"- [Iteration {mem['iteration']} | {mem['status']}] "
            f"Strategy '{mem['strategy']}' failed/regressed. "
            f"Reasoning used: \"{mem['reasoning']}\". "
            f"Hardware Penalty: {mem['penalty']}. "
            f"Actionable takeaway: {mem['takeaway']}\n"
        )
    return formatted

def build_architect_prompt(state, cpp_code, iteration, memory_bank):
    warnings_text = "\n".join(f"- {w}" for w in state["warnings"][:12])
    if not warnings_text:
        warnings_text = "- No compiler warnings detected."

    errors_text = "\n".join(f"- {e}" for e in state["errors"][:6])
    if not errors_text:
        errors_text = "- No fatal errors."

    latency = str(state["latency"]) if state["latency"] is not None else "UNKNOWN"
    interval = str(state["interval"]) if state["interval"] is not None else "UNKNOWN"
    dsp = str(state["DSP"]) if state["DSP"] is not None else "UNKNOWN"
    bram = str(state["BRAM_18K"]) if state["BRAM_18K"] is not None else "UNKNOWN"

    memory_text = format_trajectory_memory(memory_bank)
    FENCE = "```"

    prompt = f"""You are Agent A (Senior Hardware Architect & Critic) specializing in AMD Versal AI Engine/DSP58 micro-architectures.
Your objective is to diagnose the hardware bottlenecks in the provided C++ kernel and deliver an actionable architectural blueprint to maximize throughput (minimize Initiation Interval II).

You do NOT write C++ source code. You produce high-level micro-architectural specifications for Agent B (The RTL Synthesizer).

CURRENT HARDWARE STATE (Iteration {iteration}):
- Latency               : {latency} cycles
- Interval (Throughput) : {interval} cycles
- DSP Utilization       : {dsp}
- BRAM_18K Utilization  : {bram}

COMPILER WARNINGS:
{warnings_text}

CRITICAL COMPILER ERRORS:
{errors_text}

============================================================
EXPERIENCE REPLAY MEMORY (FAILED HISTORICAL TRAJECTORIES)
============================================================
The following architectural attempts were REJECTED in previous iterations. You are strictly forbidden from repeating these flawed patterns:
{memory_text}

CURRENT C++ SOURCE:
{FENCE}cpp
{cpp_code}
{FENCE}

ARCHITECTURAL SPECIFICATION PROTOCOL:
1. Conduct a Tree of Thoughts (ToT) exploration inside <thinking> tags:
   - Trace the exact RAW dependencies and memory port contentions causing II stalls.
   - Propose Strategy A vs Strategy B (e.g., Task-Level Dataflow vs Ping-Pong Local Buffering vs Fused Single-Pass Statistics).
   - Evaluate BRAM dual-port saturation: verify that no array is accessed concurrently by multiple unrolled loops or independent processes without complete cyclic partitioning.
   - Deliberately prune any strategy that resembles a failed trajectory in the Memory Bank.
2. Select the optimal micro-architecture.

After </thinking>, output ONLY a valid JSON object:
{{
    "bottleneck_class": "DATA_DEPENDENCY | MEMORY_CONTENTION | RESOURCE_EXHAUSTION",
    "selected_strategy": "Name of the winning micro-architecture",
    "microarchitectural_blueprint": "Exhaustive, step-by-step instructions for Agent B detailing function splitting, local memory buffering, loop fusion, or partitioning factors.",
    "pragmas_required": ["#pragma HLS dataflow", "#pragma HLS array_partition ..."],
    "anti_patterns_to_avoid": "Explicit hardware traps Agent B must not implement."
}}
"""
    return prompt

def build_synthesizer_prompt(state, cpp_code, iteration, architect_decision):
    FENCE = "```"
    pragmas_str = "\n".join(f"- {p}" for p in architect_decision.get("pragmas_required", []))

    prompt = f"""You are Agent B (Elite HLS RTL Synthesizer).
Your sole purpose is to translate the Senior Hardware Architect's blueprint into syntactically perfect, compilable AMD Vitis HLS C++ source code.

ARCHITECT'S DIAGNOSIS (Iteration {iteration}):
- Target Bottleneck : {architect_decision.get('bottleneck_class')}
- Target Strategy   : {architect_decision.get('selected_strategy')}

BLUEPRINT SPECIFICATION:
{architect_decision.get('microarchitectural_blueprint')}

REQUIRED PRAGMAS:
{pragmas_str}

STRICT WARNINGS FROM ARCHITECT:
{architect_decision.get('anti_patterns_to_avoid')}

CURRENT C++ BASELINE TO REFACTOR:
{FENCE}cpp
{cpp_code}
{FENCE}

SYNTHESIZER RULES:
1. Implement the Architect's blueprint faithfully.
2. Do NOT write partial snippets, placeholders, or diffs. Output the ENTIRE compilable C++ source.
3. Keep all necessary headers (#include "kernel.h", <hls_math.h>, <hls_stream.h>).
4. Preserve the exact function signature of the top-level kernel.
5. In Dataflow regions, remember hardware physics: you cannot read from a single input array or stream in multiple independent functions without explicit local caching buffers.
6. Output ONLY the completed C++ code wrapped inside {FENCE}cpp and {FENCE}. No markdown explanations, greetings, or postscripts.
"""
    return prompt

# ============================================================
# 6. MODEL INFERENCE CLIENT
# ============================================================

def ask_gemini(prompt, expect_json=False):
    response_text = None
    successful_model = None

    for model_name in CANDIDATE_MODELS:
        try:
            config_args = {"temperature": 0.1}
            if expect_json:
                config_args["response_mime_type"] = "application/json"

            response = client.models.generate_content(
                model=model_name,
                contents=prompt,
                config=types.GenerateContentConfig(**config_args),
            )
            if response and response.text:
                response_text = response.text.strip()
                successful_model = model_name
                break
        except Exception as exc:
            print(f"[WARN] {model_name} failed: {exc}")
            time.sleep(1)

    if not response_text:
        raise RuntimeError("All candidate Gemini models failed to generate a response.")

    return response_text, successful_model

# ============================================================
# 7. PARSERS FOR MULTI-AGENT RESPONSES
# ============================================================

def parse_architect_response(response_text):
    thinking = ""
    raw_json = response_text

    if "<thinking>" in response_text and "</thinking>" in response_text:
        thinking = response_text.split("<thinking>")[1].split("</thinking>")[0].strip()
        raw_json = response_text.split("</thinking>")[1].strip()

    cleaned = raw_json.strip()
    cleaned = re.sub(r"^\s*```json\s*", "", cleaned, flags=re.IGNORECASE)
    cleaned = re.sub(r"^\s*```\s*", "", cleaned)
    cleaned = re.sub(r"\s*```\s*$", "", cleaned).strip()

    try:
        decision = json.loads(cleaned)
    except json.JSONDecodeError:
        start = cleaned.find("{")
        end = cleaned.rfind("}")
        if start != -1 and end != -1 and end > start:
            decision = json.loads(cleaned[start:end+1])
        else:
            raise ValueError("Agent A response did not contain a valid JSON payload.")

    required = ["bottleneck_class", "selected_strategy", "microarchitectural_blueprint"]
    for f in required:
        if f not in decision:
            raise ValueError(f"Agent A JSON missing required field: {f}")

    return decision, thinking

def parse_synthesizer_response(response_text):
    code = clean_generated_cpp(response_text)
    valid, reason = validate_cpp(code)
    if not valid:
        raise ValueError(f"Synthesizer C++ failed validation: {reason}")
    return code

# ============================================================
# 8. VITIS HLS SYNTHESIS HARNESS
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
            print("[ERROR] Vitis HLS completed but csynth.xml was not generated.")
            return False

        print("[SUCCESS] Synthesis completed successfully.")
        return True
    except FileNotFoundError:
        print("[FATAL] 'vitis_hls' binary not found. Source your Vitis HLS settings first.")
        return False
    except Exception as exc:
        print(f"[ERROR] Failed to execute Vitis HLS: {exc}")
        return False

# ============================================================
# 9. BACKUP, RESTORE & REPORTING
# ============================================================

def backup_source(iteration):
    backup = Path(f"{CPP_FILE}.iter{iteration}.bak")
    shutil.copyfile(CPP_FILE, backup)
    return backup

def restore_source(backup):
    shutil.copyfile(backup, CPP_FILE)

def display_state(label, state):
    print(f"\n[{label}]")
    print(f"  Latency  : {state['latency']}")
    print(f"  Interval : {state['interval']}")
    print(f"  DSP      : {state['DSP']}")
    print(f"  BRAM18K  : {state['BRAM_18K']}")
    print(f"  Warnings : {len(state['warnings'])}")
    print(f"  Errors   : {len(state['errors'])}")

def generate_markdown_report(history, trajectory_memory):
    lines = [
        "# Autonomous Multi-Agent Vitis HLS DSE Report",
        "",
        "## Performance Trajectory",
        "",
        "| Iteration | Method / Strategy | Latency | Interval | DSP | BRAM_18K | Status |",
        "|---:|---|---:|---:|---:|---:|---|",
    ]

    for row in history:
        lines.append(
            f"| {row['iter']} | {row['strategy']} | {row['latency']} | "
            f"{row['interval']} | {row['dsp']} | {row['bram']} | {row['status']} |"
        )

    lines.append("")
    lines.append("## Experience Replay Memory Bank (Tabu List)")
    lines.append("")
    if not trajectory_memory:
        lines.append("- No trajectories were rejected during this exploration.")
    else:
        for mem in trajectory_memory:
            lines.append(
                f"- **Iter {mem['iteration']} [{mem['status']}]**: Strategy `{mem['strategy']}` "
                f"resulted in `{mem['penalty']}`. *Takeaway:* {mem['takeaway']}"
            )

    lines.append("")
    lines.append("## Multi-Agent Decision Ledger")
    lines.append("")
    for row in history:
        if row.get("blueprint"):
            lines.append(f"### Iteration {row['iter']}: {row['strategy']}")
            lines.append(f"**Target Bottleneck:** {row.get('bottleneck', 'N/A')}")
            lines.append(f"**Architectural Blueprint:**\n\n```text\n{row['blueprint']}\n```")
            lines.append("")

    write_text_file(MARKDOWN_REPORT, "\n".join(lines))

# ============================================================
# 10. MAIN MULTI-AGENT AUTONOMOUS LOOP
# ============================================================

def main():
    print_separator()
    print("      MULTI-AGENT SYSTEM-2 HLS DSE ENGINE (ARCHITECT + SYNTHESIZER)")
    print_separator()

    if not CPP_FILE.exists() or not TCL_SCRIPT.exists():
        print("[FATAL] Required project files missing. Ensure src/kernel.cpp and scripts/run_hls.tcl exist.")
        sys.exit(1)

    print("\n[INFO] Evaluating baseline HLS synthesis state...")
    baseline_state = extract_hls_state(XML_REPORT, LOG_FILE)
    display_state("BASELINE", baseline_state)

    history = [{
        "iter": 0, "strategy": "Baseline", "latency": baseline_state["latency"],
        "interval": baseline_state["interval"], "dsp": baseline_state["DSP"],
        "bram": baseline_state["BRAM_18K"], "status": "BASELINE",
        "bottleneck": "NONE", "blueprint": "Original unoptimized textbook C++ implementation."
    }]

    if baseline_state["latency"] is None or baseline_state["interval"] is None:
        print("\n[INFO] csynth.xml missing or incomplete. Synthesizing baseline design first...")
        if not run_synthesis():
            print("[FATAL] Baseline synthesis failed. Please inspect your initial C++ code and TCL script.")
            sys.exit(1)
        baseline_state = extract_hls_state(XML_REPORT, LOG_FILE)
        history[0].update({
            "latency": baseline_state["latency"],
            "interval": baseline_state["interval"],
            "dsp": baseline_state["DSP"],
            "bram": baseline_state["BRAM_18K"]
        })
        display_state("BASELINE AFTER SYNTHESIS", baseline_state)

    best_state = baseline_state.copy()
    trajectory_memory = []

    for iteration in range(1, MAX_ITERATIONS + 1):
        print("\n" + "=" * 80)
        print(f"                     DSE EXPLORATION ITERATION {iteration}")
        print("=" * 80)

        current_state = best_state.copy()
        current_cpp = read_text_file(CPP_FILE)
        display_state("CURRENT BEST CHECKPOINT", current_state)

        # ------------------------------------------------------------------
        # AGENT A: Senior Hardware Architect (Cognitive Scratchpad + Planning)
        # ------------------------------------------------------------------
        print("\n[AGENT A: HARDWARE ARCHITECT & CRITIC]")
        print("-> Performing Tree-of-Thoughts analysis on hardware dataflow & memory ports...")

        architect_prompt = build_architect_prompt(current_state, current_cpp, iteration, trajectory_memory)

        try:
            arch_response, arch_model = ask_gemini(architect_prompt, expect_json=False)
            architect_decision, thinking_scratchpad = parse_architect_response(arch_response)

            if thinking_scratchpad:
                print("\n[SYSTEM-2 COGNITIVE SCRATCHPAD (Tree of Thoughts)]")
                print("-" * 70)
                print(thinking_scratchpad)
                print("-" * 70)

            print(f"\n[ARCHITECT SPECIFICATION] (Model: {arch_model})")
            print(f"  Selected Strategy : {architect_decision['selected_strategy']}")
            print(f"  Primary Bottleneck: {architect_decision['bottleneck_class']}")
            print(f"  Required Pragmas  : {architect_decision.get('pragmas_required', [])}")
            print(f"  Blueprint Summary : {architect_decision['microarchitectural_blueprint'][:180]}...")

        except Exception as exc:
            print(f"\n[FATAL] Agent A (Architect) failed: {exc}")
            break

        # ------------------------------------------------------------------
        # AGENT B: RTL Synthesizer (AST Refactoring & C++ Generation)
        # ------------------------------------------------------------------
        print("\n[AGENT B: HLS C++ SYNTHESIZER]")
        print("-> Refactoring C++ Abstract Syntax Tree to match micro-architectural blueprint...")

        synthesizer_prompt = build_synthesizer_prompt(current_state, current_cpp, iteration, architect_decision)

        try:
            synth_response, synth_model = ask_gemini(synthesizer_prompt, expect_json=False)
            new_cpp_code = parse_synthesizer_response(synth_response)
            print(f"[SUCCESS] Synthesizer generated {len(new_cpp_code.splitlines())} lines of C++ (Model: {synth_model}).")
        except Exception as exc:
            print(f"\n[FATAL] Agent B (Synthesizer) failed: {exc}")
            break

        # Create rollback checkpoint
        backup = backup_source(iteration - 1)
        write_text_file(CPP_FILE, new_cpp_code)
        print(f"[INFO] Applied refactored source code to {CPP_FILE}")

        # ------------------------------------------------------------------
        # ENVIRONMENT HARNESS: Vitis Synthesis & Verification Gate
        # ------------------------------------------------------------------
        synthesis_ok = run_synthesis()

        if not synthesis_ok:
            print("\n[REJECT] Synthesis failed with fatal compiler error.")
            print("[INFO] Reverting design to previous known best checkpoint...")
            restore_source(backup)

            trajectory_memory.append({
                "iteration": iteration,
                "status": "COMPILER_CRASH",
                "strategy": architect_decision["selected_strategy"],
                "reasoning": architect_decision["microarchitectural_blueprint"][:120],
                "penalty": "Vitis HLS C-synthesis non-zero exit code",
                "takeaway": "Invalid Dataflow array scoping or unsupported pipelining syntax. Restructure buffers."
            })

            history.append({
                "iter": iteration, "strategy": architect_decision["selected_strategy"],
                "latency": current_state["latency"], "interval": current_state["interval"],
                "dsp": current_state["DSP"], "bram": current_state["BRAM_18K"],
                "status": "REJECTED - SYNTHESIS CRASH",
                "bottleneck": architect_decision["bottleneck_class"],
                "blueprint": architect_decision["microarchitectural_blueprint"]
            })
            continue

        new_state = extract_hls_state(XML_REPORT, LOG_FILE)
        display_state("SYNTHESIS RESULT", new_state)

        old_interval, new_interval = current_state["interval"], new_state["interval"]
        old_latency, new_latency = current_state["latency"], new_state["latency"]

        if old_interval is not None and new_interval is not None:
            delta_interval = new_interval - old_interval
            print(f"\n[THROUGHPUT EVALUATION] Interval: {old_interval} -> {new_interval} (delta {delta_interval:+d})")
        if old_latency is not None and new_latency is not None:
            delta_latency = new_latency - old_latency
            print(f"[LATENCY EVALUATION]    Latency : {old_latency} -> {new_latency} (delta {delta_latency:+d})")

        # ------------------------------------------------------------------
        # EXPERIENCE REPLAY REJECTION GATE
        # ------------------------------------------------------------------
        if REJECT_WORSE_INTERVAL and old_interval and new_interval and new_interval > old_interval:
            print("\n[REJECT] Throughput regressed (Initiation Interval increased). Reverting source code.")
            restore_source(backup)

            trajectory_memory.append({
                "iteration": iteration,
                "status": "PERFORMANCE_REGRESSION",
                "strategy": architect_decision["selected_strategy"],
                "reasoning": architect_decision["microarchitectural_blueprint"][:120],
                "penalty": f"Interval degraded from {old_interval} to {new_interval} cycles",
                "takeaway": "Aggressive loop unrolling or unbalanced trees saturated BRAM ports. Use fused single-pass reduction."
            })

            history.append({
                "iter": iteration, "strategy": architect_decision["selected_strategy"],
                "latency": current_state["latency"], "interval": old_interval,
                "dsp": current_state["DSP"], "bram": current_state["BRAM_18K"],
                "status": "REJECTED - REGRESSION",
                "bottleneck": architect_decision["bottleneck_class"],
                "blueprint": architect_decision["microarchitectural_blueprint"]
            })
            continue

        # Checkpoint Acceptance
        print("\n[ACCEPT] Optimization verified and accepted into High Score Pareto Frontier.")
        best_state = new_state.copy()

        history.append({
            "iter": iteration, "strategy": architect_decision["selected_strategy"],
            "latency": new_state["latency"], "interval": new_state["interval"],
            "dsp": new_state["DSP"], "bram": new_state["BRAM_18K"],
            "status": "ACCEPTED",
            "bottleneck": architect_decision["bottleneck_class"],
            "blueprint": architect_decision["microarchitectural_blueprint"]
        })

    # ============================================================
    # FINAL METRICS & SUMMARY
    # ============================================================
    generate_markdown_report(history, trajectory_memory)

    print("\n" + "=" * 80)
    print("                     FINAL AUTONOMOUS DSE SUMMARY")
    print("=" * 80 + "\n")
    print(f"{'Method / Strategy':<30} | {'Latency':<9} | {'Interval':<9} | {'DSP':<5} | {'BRAM':<5} | Status")
    print("-" * 80)
    for row in history:
        print(f"{row['strategy']:<30} | {str(row['latency']):<9} | {str(row['interval']):<9} | {str(row['dsp']):<5} | {str(row['bram']):<5} | {row['status']}")
    print("-" * 80)

    base_interval = baseline_state.get("interval")
    final_interval = best_state.get("interval")
    if base_interval and final_interval:
        speedup = (base_interval - final_interval) / base_interval * 100.0
        print(f"\nOverall Throughput Improvement : {speedup:+.2f}% (Interval {base_interval} -> {final_interval})")

    print(f"[INFO] Comprehensive DSE report generated: {MARKDOWN_REPORT}")
    print(f"[INFO] Optimal C++ source checkpoint saved at: {CPP_FILE}")
    print("\n" + "=" * 80 + "\nDSE COMPLETE\n" + "=" * 80)

if __name__ == "__main__":
    main()