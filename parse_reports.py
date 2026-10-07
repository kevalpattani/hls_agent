import xml.etree.ElementTree as ET
import os
import re

def extract_hls_state(xml_path, log_path):
    state = {'latency': None, 'DSP': None, 'BRAM_18K': None, 'warnings': []}
    
    # 1. Parse XML for Top-Level Metrics
    if os.path.exists(xml_path):
        tree = ET.parse(xml_path)
        root = tree.getroot()
        try: state['latency'] = int(root.find('.//PerformanceEstimates/SummaryOfOverallLatency/Average-caseLatency').text)
        except: pass
        try: state['DSP'] = int(root.find('.//AreaEstimates/Resources/DSP').text)
        except: pass
        try: state['BRAM_18K'] = int(root.find('.//AreaEstimates/Resources/BRAM_18K').text)
        except: pass
    else:
        print(f"[DEBUG] Could not find XML at {xml_path}")

    # 2. Bulletproof Log Parsing
    actual_log = log_path
    if not os.path.exists(actual_log):
        if os.path.exists("vitis_hls.log"):
            actual_log = "vitis_hls.log"
        else:
            print(f"[DEBUG] Could not find {log_path} OR vitis_hls.log!")
            return state

    print(f"[DEBUG] Extracting warnings from: {actual_log}")
    with open(actual_log, 'r') as f:
        for line in f:
            # Capture II violations, memory port contentions, and scheduling failures
            if "WARNING: [HLS 200-880]" in line or "Unable to schedule" in line or "memory ports" in line or "Loop Constraint Status" in line:
                clean_warning = re.sub(r'Resolution:.*', '', line.strip())
                if clean_warning not in state['warnings']:
                    state['warnings'].append(clean_warning)
                    
    return state

def generate_critic_prompt(state):
    prompt = f"""You are an expert AMD Versal FPGA architect. 
We are optimizing a Softmax C++ kernel in Vitis HLS. Our target Initiation Interval (II) is 1.

CURRENT HARDWARE STATE:
- Total Latency: {state['latency']} cycles
- DSP Usage: {state['DSP']}
- BRAM Usage: {state['BRAM_18K']}

COMPILER WARNINGS:
"""
    for w in state['warnings']:
        prompt += f"- {w}\n"
        
    prompt += """
Based on these warnings, classify the bottleneck and provide the exact Vitis HLS pragmas required to fix it. 
You must output VALID JSON only, using this exact schema:
{
    "bottleneck_class": "DATA_DEPENDENCY | MEMORY_CONTENTION | RESOURCE_EXHAUSTION",
    "reasoning": "Brief explanation of why the compiler failed",
    "target_loop_line": "The loop name or line number to inject the pragma",
    "pragmas_to_inject": ["#pragma HLS ...", "#pragma HLS ..."]
}
"""
    return prompt

if __name__ == "__main__":
    xml_file = "proj_softmax/solution1/syn/report/csynth.xml"
    log_file = "run.log"
    
    current_state = extract_hls_state(xml_file, log_file)
    print("\n=== SYSTEM PROMPT FOR LLM CRITIC ===")
    print(generate_critic_prompt(current_state))
