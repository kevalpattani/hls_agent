# Resolve paths relative to this script.
set script_dir [file dirname [file normalize [info script]]]
set project_root [file dirname $script_dir]
cd $project_root

# Example device; override using the FPGA_PART environment variable.
set target_part "xczu9eg-ffvb1156-2-e"
if {[info exists ::env(FPGA_PART)]} {
    set target_part $::env(FPGA_PART)
}

# Keep this project name: run_agent.py has its report path hardcoded.
open_project -reset proj_softmax
set_top layernorm

add_files src/kernel.cpp
add_files -tb tb/test_layernorm.cpp

open_solution -reset solution1 -flow_target vivado
set_part $target_part
create_clock -period 10 -name default

# Validate C++ behavior before synthesizing each candidate.
csim_design -clean
csynth_design

# Ensure the report filename expected by run_agent.py is available.
set report_dir "proj_softmax/solution1/syn/report"
set top_report "$report_dir/layernorm_csynth.xml"
set agent_report "$report_dir/csynth.xml"

if {[file exists $top_report]} {
    file copy -force $top_report $agent_report
}

if {![file exists $agent_report]} {
    error "Required HLS report not generated: $agent_report"
}

exit