# Resolve paths relative to this script.
set project_root [file dirname [file normalize [info script]]]
cd $project_root

if {[catch {
    open_checkpoint pipeline_runs/run_l1aw1wd7/baseline_routed.dcp

    set clk [get_clocks -quiet pipeline_clock]
    if {[llength $clk] != 1} {
        error "Expected exactly one pipeline_clock"
    }

    set clock_port [get_ports -quiet ap_clk]
    if {[llength $clock_port] != 1} {
        error "Expected exactly one ap_clk port"
    }

    # Use standard Tcl list operations to exclude the clock input.
    set inputs {}
    foreach port [all_inputs] {
        if {[get_property NAME $port] ne "ap_clk"} {
            lappend inputs $port
        }
    }

    set outputs [all_outputs]

    # Synchronous benchmark assumptions, in nanoseconds:
    # input arrival: 0–2 ns; output setup: 2 ns; output hold: 0 ns.
    if {[llength $inputs] > 0} {
        set_input_delay -clock $clk -max 2.0 $inputs
        set_input_delay -clock $clk -min 0.0 $inputs
    }

    if {[llength $outputs] > 0} {
        set_output_delay -clock $clk -max 2.0 $outputs
        set_output_delay -clock $clk -min 0.0 $outputs
    }

    report_timing_summary \
        -delay_type min_max \
        -report_unconstrained \
        -file baseline_constrained_timing.rpt

    set timing_check [check_timing \
        -override_defaults {
            no_clock
            unconstrained_internal_endpoints
            no_input_delay
            no_output_delay
        } \
        -verbose \
        -return_string]

    set report_handle [open baseline_constrained_check_timing.rpt w]
    puts $report_handle $timing_check
    close $report_handle

    write_checkpoint -force baseline_constrained.dcp

    puts "Created: [file normalize baseline_constrained.dcp]"

} message options]} {
    puts stderr $message

    if {[dict exists $options -errorinfo]} {
        puts stderr [dict get $options -errorinfo]
    }

    exit 1
}

exit 0