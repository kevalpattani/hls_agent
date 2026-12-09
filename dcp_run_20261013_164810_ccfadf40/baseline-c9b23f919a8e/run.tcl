
proc eda_write {path value} {
    set f [open "${path}.tmp" w]; puts -nonewline $f $value; close $f
    file rename -force "${path}.tmp" $path
}
proc eda_field {value} {
    if {[regexp {[\t\r\n]} $value]} {error "Unexpected control character in design name"}
    return $value
}
proc eda_prop {object property {default ""}} {
    if {[lsearch -exact [list_property $object] $property] < 0} {
        return $default
    }

    set value [get_property $property $object]

    # Vivado can list a property but return an empty/unset value.
    # Use the caller's default for both missing and empty properties.
    if {[string trim $value] eq ""} {
        return $default
    }

    return $value
}
proc eda_cell {name} {
    set escaped [string map [list "\\" "\\\\" "\"" "\\\""] $name]
    set cells [get_cells -hierarchical -filter [format {NAME == "%s"} $escaped]]
    if {[llength $cells] != 1} {error "Cell did not resolve uniquely: $name"}
    return [lindex $cells 0]
}
proc eda_clock {name period} {
    set matches {}
    foreach clk [get_clocks] {if {[get_property NAME $clk] eq $name} {lappend matches $clk}}
    if {[llength $matches] != 1} {error "Target clock missing or ambiguous: $name"}
    set clk [lindex $matches 0]
    if {$period > 0 && abs([get_property PERIOD $clk] - $period) > 0.000001} {
        if {[get_property IS_GENERATED $clk]} {error "Sweep requires a primary clock, not a generated clock"}
        set sources [get_property SOURCE_PINS $clk]
        if {[llength $sources] != 1} {error "Sweep requires one physical primary clock source"}
        set obj [get_ports -quiet $sources]
        if {[llength $obj] != 1} {set obj [get_pins -quiet $sources]}
        if {[llength $obj] != 1 || [llength [get_clocks -of_objects $obj]] != 1} {
            error "Virtual or multiplexed primary clocks require explicit user constraints"
        }
        set old [get_property PERIOD $clk]
        set wave {}
        foreach edge [get_property WAVEFORM $clk] {lappend wave [expr {$edge * $period / $old}]}
        create_clock -name $name -period $period -waveform $wave $obj
        set clk [get_clocks $name]
    }
    return $clk
}
proc eda_assert_complete_netlist {} {
    set missing [get_cells -quiet -hierarchical -filter {IS_BLACKBOX == 1}]
    if {[llength $missing] > 0} {
        error "Checkpoint has [llength $missing] unresolved black boxes: [lrange $missing 0 7]. Refusing placement or verification with missing IP implementation."
    }
}
proc eda_native_release {targets} {
    eda_assert_complete_netlist
    set selected {}
    foreach name $targets {
        set cell [eda_cell $name]
        if {[eda_prop $cell IS_LOC_FIXED 0] || [eda_prop $cell IS_BEL_FIXED 0] || [eda_prop $cell DONT_TOUCH 0]} {
            error "Native physical proposal targets a fixed/protected cell: $name"
        }
        if {[llength [get_pblocks -quiet -of_objects $cell]] > 0} {
            error "Native physical proposal targets a pblock-constrained cell: $name"
        }
        lappend selected $cell
    }
    if {[llength $selected] == 0} {error "Empty native physical proposal"}
    # Preserve all original IP definitions. Only physical state is released.
    route_design -unroute
    unplace_cell $selected
}
proc eda_local_place {targets pin_cells} {
    set moving [dict create]
    foreach name $targets {dict set moving $name 1}
    set restored {}
    foreach c [get_cells -hierarchical -filter {IS_PRIMITIVE && PRIMITIVE_LEVEL != MACRO && REF_NAME != GND && REF_NAME != VCC}] {
        set name [get_property NAME $c]
        set loc [get_property LOC $c]
        if {$loc ne "" && ![dict exists $moving $name]} {
            set old [get_property IS_LOC_FIXED $c]
            if {!$old} {set_property IS_LOC_FIXED true $c; lappend restored $name}
        }
    }
    # Vivado has no place_design -cells switch: fix the complement of the target set.
    place_design -directive Explore -no_psip -no_bufg_opt
    foreach name $restored {set_property IS_LOC_FIXED false [eda_cell $name]}
    foreach name $pin_cells {set_property IS_LOC_FIXED true [eda_cell $name]}
}
proc eda_hold_diagnostics {directory phase} {
    # Enumerate each endpoint's worst hold path, with a bounded collection.
    # These counts diagnose the failure; they never replace the timing gate.
    set limit 10000
    set all_paths [get_timing_paths -quiet -delay_type min -slack_lesser_than 0 -max_paths $limit -nworst 1]
    set input_paths {}
    set output_paths {}
    set register_paths {}
    set internal_worst NA
    set inputs [all_inputs]
    set outputs [all_outputs]
    set launch_pins [all_registers -clock_pins]
    set capture_pins [all_registers -data_pins]
    if {[llength $inputs] > 0} {
        set input_paths [get_timing_paths -quiet -delay_type min -slack_lesser_than 0 -from $inputs -max_paths $limit -nworst 1]
    }
    if {[llength $outputs] > 0} {
        set output_paths [get_timing_paths -quiet -delay_type min -slack_lesser_than 0 -to $outputs -max_paths $limit -nworst 1]
    }
    if {[llength $launch_pins] > 0 && [llength $capture_pins] > 0} {
        set register_paths [get_timing_paths -quiet -delay_type min -slack_lesser_than 0 -from $launch_pins -to $capture_pins -max_paths $limit -nworst 1]
        set worst [get_timing_paths -quiet -delay_type min -from $launch_pins -to $capture_pins -max_paths 1 -nworst 1]
        if {[llength $worst] > 0} {
            set internal_worst [get_property SLACK [lindex $worst 0]]
        }
    }
    set truncated [expr {[llength $all_paths] >= $limit || [llength $input_paths] >= $limit || [llength $output_paths] >= $limit || [llength $register_paths] >= $limit}]
    set details "BEGIN\n"
    append details "total_paths=[llength $all_paths]\n"
    append details "input_paths=[llength $input_paths]\n"
    append details "output_paths=[llength $output_paths]\n"
    append details "register_paths=[llength $register_paths]\n"
    append details "internal_worst_slack=$internal_worst\ntruncated=$truncated\nEND\n"
    eda_write "$directory/hold_${phase}.txt" $details
    # No deprecated -nets switch. Reports include clock and datapath details.
    eda_write "$directory/hold_${phase}.rpt" [report_timing -delay_type min -slack_lesser_than 0 -max_paths 10 -nworst 1 -path_type full_clock_expanded -input_pins -return_string]
}
proc eda_collect {directory nonce target path_count} {
    eda_assert_complete_netlist
    set clk [eda_clock $target 0]
    set summary [report_timing_summary -delay_type min_max -report_unconstrained -check_timing_verbose -return_string]
    eda_write "$directory/timing.rpt" $summary
    eda_write "$directory/route.rpt" [report_route_status -return_string]
    eda_write "$directory/check_timing.rpt" [check_timing -override_defaults {no_clock unconstrained_internal_endpoints no_input_delay no_output_delay} -verbose -return_string]
    eda_write "$directory/utilization.rpt" [report_utilization -return_string]
    eda_write "$directory/clock_interaction.rpt" [report_clock_interaction -return_string]
    # Router congestion is advisory evidence; unavailable is never reported as zero.
    set congestion_available 1
    if {[catch {report_design_analysis -congestion -min_congestion_level 3 -return_string} congestion]} {
        set congestion_available 0
    }
    eda_write "$directory/congestion.rpt" $congestion
    # All checks must be enabled and no waiver can hide a violation.
    set disabled 0
    foreach check [get_drc_checks] {
        set enabled [eda_prop $check IS_ENABLED UNKNOWN]
        if {$enabled eq "UNKNOWN"} {error "DRC check enable state is unavailable"}
        if {!$enabled} {incr disabled}
    }
    report_drc -ruledeck default -file "$directory/drc.rpt"
    set drcs [llength [get_drc_violations]]
    set waivers [llength [get_waivers]]
    set body "BEGIN\nnonce=$nonce\ntarget_clock=$target\ntarget_period=[get_property PERIOD $clk]\n"
    append body "part=[get_property PART [current_design]]\nvivado_version=[version -short]\n"
    append body "congestion_available=$congestion_available\n"
    append body "drc_violations=$drcs\ndisabled_drc_checks=$disabled\nwaivers=$waivers\n"
    set unplaced 0; set cellmap [dict create]; set rows ""
    foreach c [get_cells -hierarchical -filter {IS_PRIMITIVE && PRIMITIVE_LEVEL != MACRO}] {
        set name [eda_field [get_property NAME $c]]
        set ref [get_property REF_NAME $c]
        set loc [get_property LOC $c]; set bel [get_property BEL $c]
        set x ""; set y ""; set cr ""; set slr ""
        set sites [get_sites -quiet -of_objects $c]
        if {[llength $sites] > 0} {
            set site [lindex $sites 0]; set tile [lindex [get_tiles -of_objects $site] 0]
            set x [get_property COLUMN $tile]; set y [get_property ROW $tile]
            set cr [get_property CLOCK_REGION $site]
            set slr [join [get_slrs -of_objects $site] ,]
        }
        if {$ref ni {GND VCC} && ($loc eq "" || [llength $sites] == 0)} {incr unplaced}
        set fixed [expr {[eda_prop $c IS_LOC_FIXED 0] || [eda_prop $c IS_BEL_FIXED 0]}]
        set pb [join [get_pblocks -quiet -of_objects $c] ,]
        set dont [eda_prop $c DONT_TOUCH 0]
        set movable [expr {!$fixed && !$dont && $pb eq "" && $ref ni {GND VCC} &&
                      ![regexp {^(IBUF|OBUF|IOBUF|INBUF|DIFFINBUF|BUFG|BUFIO|BUFR|BUFMR|MMCM|PLL|IDELAY|ODELAY|ISERDES|OSERDES|NOC|NOC2|GT|PCIE|PS|BSCAN|STARTUP)} $ref]}]
        set fields [list $name $ref $loc $bel $x $y $cr $slr $fixed $movable $pb]
        append rows "[join $fields \t]\n"
        dict set cellmap $name $fields
    }
    eda_write "$directory/cells.tsv" $rows
    append body "unplaced=$unplaced\n"
    set paths [get_timing_paths -delay_type max -max_paths $path_count -nworst 1 -to $clk]
    if {[llength $paths] == 0} {error "No constrained setup paths for target clock"}
    set prows ""; set critical_nets [dict create]; set index 0
        foreach path $paths {
        set last ""
        set order 0
        set slack [get_property SLACK $path]

        # Query actual datapath nets directly from the timing-path object.
        foreach net [get_nets -quiet -of_objects $path] {
            dict set critical_nets [get_property NAME $net] 1
        }

        # Vivado returns these pins in datapath order.
        set path_pins [get_pins -quiet -of_objects $path]

        if {[llength $path_pins] == 0} {
            error "No datapath pins returned for timing path $index"
        }

        foreach pin $path_pins {
            foreach c [get_cells -quiet -of_objects $pin] {
                set name [get_property NAME $c]

                if {$name eq $last} {
                    continue
                }

                if {![dict exists $cellmap $name]} {
                    continue
                }

                append prows \
                    "$index\t$order\t[eda_field $name]\t$slack\n"

                set last $name
                incr order
            }
        }

        if {$order == 0} {
            error "No physical cells resolved for timing path $index"
        }

        incr index
    }
    eda_write "$directory/paths.tsv" $prows
    set frows ""
    # FLAT_PIN_COUNT is a prefilter. Fanout is the actual leaf input-pin count.
    foreach net [get_nets -hierarchical -filter {FLAT_PIN_COUNT > 100}] {
        set sinks [get_pins -leaf -of_objects $net -filter {DIRECTION == IN}]
        set fanout [llength $sinks]
        if {$fanout <= 100} {continue}
        set drivers [get_pins -leaf -of_objects $net -filter {DIRECTION == OUT}]
        set dname ""; set dref ""
        if {[llength $drivers] == 1} {
            set dc [get_cells -of_objects [lindex $drivers 0]]
            if {[llength $dc] == 1} {set dname [get_property NAME $dc]; set dref [get_property REF_NAME $dc]}
        }
        set nname [eda_field [get_property NAME $net]]
        set isclock [eda_prop $net IS_CLOCK 0]
        append frows "[join [list $nname $fanout [dict exists $critical_nets $nname] $dname $dref $isclock] \t]\n"
    }
    eda_write "$directory/fanout.tsv" $frows
    set crows ""
    foreach clock [get_clocks] {
        append crows "[join [list [get_property NAME $clock] [get_property PERIOD $clock] [get_property IS_GENERATED $clock] [get_property WAVEFORM $clock] [get_property SOURCE_PINS $clock] [eda_prop $clock MASTER_CLOCK]] \t]\n"
    }
    eda_write "$directory/clocks.tsv" $crows
    append body "END\n"
    eda_write "$directory/gate.txt" $body
}

set eda_failure_file "/home/keval/Documents/fpl26_alpha_submission/fpl26_optimization_contest/dcp_run_20261013_164810_ccfadf40/baseline-c9b23f919a8e/vivado_failure.txt"
if {[catch {
set_param general.maxThreads 2
open_checkpoint "/home/keval/Documents/fpl26_alpha_submission/fpl26_optimization_contest/final_optimized_repeat.dcp"
eda_assert_complete_netlist
set target "pipeline_clock"
if {$target eq ""} {
set primary {}
foreach c [get_clocks] {if {![get_property IS_GENERATED $c]} {lappend primary [get_property NAME $c]}}
if {[llength $primary] != 1} {error "Specify --clock for a design with multiple primary clocks"}
set target [lindex $primary 0]
}
write_xdc -force -type timing "/home/keval/Documents/fpl26_alpha_submission/fpl26_optimization_contest/dcp_run_20261013_164810_ccfadf40/baseline-c9b23f919a8e/input-timing.xdc"
eda_hold_diagnostics "/home/keval/Documents/fpl26_alpha_submission/fpl26_optimization_contest/dcp_run_20261013_164810_ccfadf40/baseline-c9b23f919a8e" original
set model_clock [get_clocks -quiet $target]
if {[llength [get_clocks -quiet]] != 1 || [llength $model_clock] != 1 || [get_property IS_GENERATED $model_clock]} {error "Benchmark input model requires exactly one primary clock"}
set model_source [get_ports -quiet [get_property SOURCE_PINS $model_clock]]
if {[llength $model_source] != 1} {error "Benchmark input model requires one primary clock input port"}
set model_inputs {}
foreach port [all_inputs] {
    if {[get_property NAME $port] ne [get_property NAME $model_source]} {lappend model_inputs $port}
}
if {[llength $model_inputs] == 0} {error "No nonclock inputs found for benchmark input model"}
set_input_delay -clock $model_clock -min 0.2 $model_inputs
set model_check [check_timing -override_defaults {partial_input_delay partial_output_delay} -verbose -return_string]
foreach category {partial_input_delay partial_output_delay} {
    set pattern [format {checking\s+%s\s*\(([0-9]+)\)} $category]
    if {![regexp -nocase $pattern $model_check unused count] || $count != 0} {
        error "Benchmark input model requires complete min/max interface constraints: $category"
    }
}
eda_hold_diagnostics "/home/keval/Documents/fpl26_alpha_submission/fpl26_optimization_contest/dcp_run_20261013_164810_ccfadf40/baseline-c9b23f919a8e" final
write_xdc -force -type timing "/home/keval/Documents/fpl26_alpha_submission/fpl26_optimization_contest/dcp_run_20261013_164810_ccfadf40/original-timing.xdc"
eda_collect "/home/keval/Documents/fpl26_alpha_submission/fpl26_optimization_contest/dcp_run_20261013_164810_ccfadf40/baseline-c9b23f919a8e" "c9b23f919a8e4577b13922c81857b0ee" $target 50
write_checkpoint -force "/home/keval/Documents/fpl26_alpha_submission/fpl26_optimization_contest/dcp_run_20261013_164810_ccfadf40/baseline-c9b23f919a8e/design.dcp"
write_edif -force "/home/keval/Documents/fpl26_alpha_submission/fpl26_optimization_contest/dcp_run_20261013_164810_ccfadf40/baseline-c9b23f919a8e/design.edf"

} eda_error eda_options]} {

    set eda_details "VIVADO TCL FAILURE\n"
    append eda_details "Message: $eda_error\n"

    if {[dict exists $eda_options -errorcode]} {
        append eda_details \
            "Error code: [dict get $eda_options -errorcode]\n"
    }

    if {[dict exists $eda_options -errorline]} {
        append eda_details \
            "Catch-body line: [dict get $eda_options -errorline]\n"
    }

    if {[dict exists $eda_options -errorinfo]} {
        append eda_details \
            "\nTcl stack:\n[dict get $eda_options -errorinfo]\n"
    }

    append eda_details "\nWorking directory: [pwd]\n"

    if {![catch {version -short} eda_version]} {
        append eda_details "Vivado version: $eda_version\n"
    }

    if {![catch {
        get_property PART [current_design]
    } eda_part]} {
        append eda_details "Design part: $eda_part\n"
    }

    puts stderr $eda_details
    flush stderr

    # Diagnostic-write failure must never replace the original Tcl error.
    if {[catch {
        eda_write $eda_failure_file $eda_details
    } eda_write_error]} {
        puts stderr \
            "Could not save failure diagnostics: $eda_write_error"
        flush stderr
    }

    exit 1
}
exit 0
