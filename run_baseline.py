import os
import sys
import subprocess
import shutil
import time

def main():
    # Verify vitis_hls is in PATH
    vitis_hls_path = shutil.which('vitis_hls')
    if not vitis_hls_path:
        raise RuntimeError(
            "ERROR: 'vitis_hls' not found in PATH.\n"
            "Please source your Xilinx tools environment before running. Example:\n"
            "source /tools/Xilinx/Vitis_HLS/2022.1/settings64.sh"
        )
    print(f"[INFO] Found vitis_hls at: {vitis_hls_path}")

    tcl_script = "scripts/run_hls.tcl"
    xml_report = "proj_softmax/solution1/syn/report/csynth.xml"
    log_file = "run.log" # <--- Changed to our explicit run.log

    if not os.path.exists(tcl_script):
        raise FileNotFoundError(f"TCL script missing: {tcl_script}")

    print(f"[INFO] Executing run 0 (Baseline) via {tcl_script}...")
    start_time = time.time()

    try:
        # Run subprocess and stream stdout to terminal AND a log file
        process = subprocess.Popen(
            ["vitis_hls", "-f", tcl_script],
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            text=True
        )

        with open(log_file, "w") as f:
            for line in process.stdout:
                print(line, end="")  # Print to terminal
                f.write(line)        # Save to run.log
            
        process.wait()

        if process.returncode != 0:
            print(f"\n[WARNING] vitis_hls exited with return code {process.returncode}")

    except Exception as e:
        print(f"\n[FATAL] Subprocess execution failed: {e}")
        sys.exit(1)

    elapsed_time = time.time() - start_time

    # Validate output target
    if os.path.exists(xml_report):
        print(f"\n[SUCCESS] Baseline synthesis complete in {elapsed_time:.2f}s.")
        print(f"[SUCCESS] Target generated: {xml_report}")
    else:
        print(f"\n[ERROR] Synthesis finished, but {xml_report} was not found.")
        print("[ERROR] Scanning log file for fatal errors:")
        if os.path.exists(log_file):
            with open(log_file, "r") as f:
                for line in f:
                    if "ERROR:" in line or "FATAL:" in line:
                        print("  ->", line.strip())
        else:
            print(f"  -> Log file {log_file} also missing.")
        sys.exit(1)

if __name__ == "__main__":
    main()
