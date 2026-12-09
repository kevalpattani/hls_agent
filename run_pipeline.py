#!/usr/bin/env python3
"""
Run the complete Agentic EDA pipeline:

    run_agent.py -> Vivado RTL implementation -> dcp_optimizer.py

Examples:
    python run_pipeline.py --part xczu9eg-ffvb1156-2-e --top softmax --benchmark-io

    python run_pipeline.py \
        --project-dir proj_softmax \
        --solution solution1 \
        --part xczu9eg-ffvb1156-2-e \
        --top softmax \
        --clock-period 5.0 \
        --benchmark-io

The FPGA part, top module, and clock period are inferred from the HLS synthesis
report when available. Explicit command-line values take precedence.

Neither agent script is modified. Child-process output is streamed directly
to the terminal. Each execution retains its Tcl script, logs, and intermediate
artifacts in a separate pipeline_runs directory.

Interface timing must be provided using --xdc, or explicitly selected using
--benchmark-io. The benchmark model assumes input min=0/max=2 ns and output
min=0/max=2 ns; these are not inferred board timing specifications.
"""

from __future__ import annotations

import argparse
import math
import os
import shutil
import subprocess
import sys
import tempfile
import xml.etree.ElementTree as ET
from pathlib import Path
from typing import Sequence


class PipelineError(RuntimeError):
    """An actionable pipeline failure."""


def resolve_path(value: str | Path, root: Path) -> Path:
    path = Path(value).expanduser()
    return (path if path.is_absolute() else root / path).resolve()


def require_file(path: Path, description: str) -> None:
    if not path.is_file() or path.stat().st_size == 0:
        raise PipelineError(f"{description} is missing or empty: {path}")


def tcl_quote(value: str | Path) -> str:
    """Quote a literal Tcl argument without allowing Tcl substitutions."""
    text = str(value)
    replacements = {
        "\\": "\\\\",
        '"': '\\"',
        "$": "\\$",
        "[": "\\[",
        "]": "\\]",
        "\n": "\\n",
        "\r": "\\r",
        "\t": "\\t",
    }
    return '"' + "".join(replacements.get(char, char) for char in text) + '"'


def tcl_list(values: Sequence[str | Path]) -> str:
    return "[list " + " ".join(tcl_quote(value) for value in values) + "]"


def run_stage(
    name: str,
    command: Sequence[str],
    *,
    cwd: Path,
    timeout: float | None,
) -> None:
    print(f"\n{'=' * 72}\n{name}\n{'=' * 72}", flush=True)
    print(f"Working directory: {cwd}", flush=True)
    print(f"Command: {list(command)!r}", flush=True)

    try:
        subprocess.run(
            list(command),
            cwd=str(cwd),
            check=True,
            timeout=timeout,
        )
    except FileNotFoundError as exc:
        raise PipelineError(f"{name}: executable not found: {command[0]}") from exc
    except subprocess.TimeoutExpired as exc:
        raise PipelineError(f"{name}: exceeded the {timeout:g}-second timeout.") from exc
    except subprocess.CalledProcessError as exc:
        raise PipelineError(
            f"{name}: process exited with status {exc.returncode}."
        ) from exc
    except OSError as exc:
        raise PipelineError(f"{name}: could not start process: {exc}") from exc


def infer_hls_settings(solution_dir: Path) -> dict[str, str]:
    """Read configuration from the newest valid HLS csynth XML report."""
    report_dir = solution_dir / "syn" / "report"
    if not report_dir.is_dir():
        return {}

    reports = sorted(
        report_dir.glob("*_csynth.xml"),
        key=lambda path: path.stat().st_mtime_ns,
        reverse=True,
    )
    wanted = {"TopModelName", "Part", "TargetClockPeriod"}

    for report in reports:
        try:
            document = ET.parse(report)
        except (ET.ParseError, OSError):
            continue

        settings: dict[str, str] = {}
        for element in document.iter():
            tag = element.tag.rsplit("}", 1)[-1]
            if tag in wanted and element.text and element.text.strip():
                settings.setdefault(tag, element.text.strip())

        if settings:
            return settings

    return {}


def generate_vivado_tcl(
    *,
    rtl_dir: Path,
    work_dir: Path,
    checkpoint: Path,
    part: str,
    top: str,
    clock_port: str,
    clock_period: float,
    xdc_files: Sequence[Path],
    extra_ip_scripts: Sequence[Path],
    benchmark_io: bool = False,
) -> Path:
    """Generate an out-of-context synthesis, placement, and routing flow."""
    files = sorted(path.resolve() for path in rtl_dir.rglob("*") if path.is_file())

    verilog = [path for path in files if path.suffix.lower() == ".v"]
    systemverilog = [path for path in files if path.suffix.lower() == ".sv"]
    vhdl = [
        path for path in files
        if path.suffix.lower() in {".vhd", ".vhdl"}
    ]
    ip_files = [path for path in files if path.suffix.lower() == ".xci"]

    # HLS commonly emits these scripts for floating-point and other vendor IP.
    generated_ip_scripts = [
        path for path in files if path.name.lower().endswith("_ip.tcl")
    ]

    if not (verilog or systemverilog or vhdl):
        raise PipelineError(f"No Verilog, SystemVerilog, or VHDL found in {rtl_dir}")

    # Prefer existing IP definitions. When none exist, instantiate the IP
    # using the HLS-generated creation scripts.
    ip_scripts = list(extra_ip_scripts)
    if not ip_files:
        ip_scripts = generated_ip_scripts + ip_scripts
    ip_scripts = list(dict.fromkeys(path.resolve() for path in ip_scripts))

    include_dirs = sorted({
        rtl_dir,
        *(
            path.parent
            for path in files
            if path.suffix.lower() in {".v", ".sv", ".vh", ".svh"}
        ),
    })

    # Read package-like VHDL sources before entity/architecture sources.
    vhdl.sort(
        key=lambda path: (
            not any(token in path.stem.lower() for token in ("package", "pkg")),
            str(path),
        )
    )

    lines = [
        "# Automatically generated by run_pipeline.py.",
        "proc pipeline_build {} {",
        "    create_project -force baseline_impl "
        f"{tcl_quote(work_dir / 'vivado_project')} -part {tcl_quote(part)}",
        "    set_property target_language Verilog [current_project]",
        "    set_property include_dirs "
        f"{tcl_list(include_dirs)} [get_filesets sources_1]",
    ]

    for script in ip_scripts:
        lines.append(f"    source {tcl_quote(script)}")

    if ip_files:
        lines.append(f"    read_ip {tcl_list(ip_files)}")

    lines.extend([
        "    set pipeline_ips [get_ips -quiet]",
        "    if {[llength $pipeline_ips] > 0} {",
        "        generate_target all $pipeline_ips",
        "    }",
    ])

    if verilog:
        lines.append(f"    read_verilog {tcl_list(verilog)}")
    if systemverilog:
        lines.append(f"    read_verilog -sv {tcl_list(systemverilog)}")
    for source in vhdl:
        lines.append(f"    read_vhdl {tcl_quote(source)}")

    for xdc_file in xdc_files:
        lines.append(f"    read_xdc {tcl_quote(xdc_file)}")

    lines.extend([
        f"    set_property top {tcl_quote(top)} [get_filesets sources_1]",
        "    update_compile_order -fileset sources_1",
        "    synth_design -mode out_of_context "
        f"-top {tcl_quote(top)} -part {tcl_quote(part)}",
    ])

    if clock_port:
        lines.extend([
            f"    set pipeline_clock_port [get_ports -quiet {tcl_quote(clock_port)}]",
            "    if {[llength $pipeline_clock_port] != 1} {",
            "        error "
            + tcl_quote(
                f"Expected one clock port named '{clock_port}'. "
                "Use --clock-port to select the correct port, or "
                '--clock-port "" for a combinational design.'
            ),
            "    }",
            "    if {[llength [get_clocks -quiet "
            "-of_objects $pipeline_clock_port]] == 0} {",
            "        create_clock -name pipeline_clock "
            f"-period {clock_period:.12g} $pipeline_clock_port",
            "    }",
        ])

    if benchmark_io:
        # Explicit synchronous benchmark model, not board timing specifications.
        # Only enabled by --benchmark-io; user XDC constraints take a separate
        # path so these assumptions cannot override a supplied interface model.
        lines.extend([
            "    set pipeline_io_clock [get_clocks -quiet "
            "-of_objects $pipeline_clock_port]",
            "    if {[llength $pipeline_io_clock] != 1} {",
            '        error "Benchmark IO requires exactly one clock on the clock port"',
            "    }",
            '    puts "Using benchmark IO delays: input 0..2 ns, output min 0/max 2 ns"',
            "    set pipeline_inputs {}",
            "    foreach pipeline_port [all_inputs] {",
            "        if {[get_property NAME $pipeline_port] ne "
            "[get_property NAME $pipeline_clock_port]} {",
            "            lappend pipeline_inputs $pipeline_port",
            "        }",
            "    }",
            "    if {[llength $pipeline_inputs] > 0} {",
            "        set_input_delay -clock $pipeline_io_clock "
            "-max 2.0 $pipeline_inputs",
            "        set_input_delay -clock $pipeline_io_clock "
            "-min 0.0 $pipeline_inputs",
            "    }",
            "    set pipeline_outputs [all_outputs]",
            "    if {[llength $pipeline_outputs] > 0} {",
            "        set_output_delay -clock $pipeline_io_clock "
            "-max 2.0 $pipeline_outputs",
            "        set_output_delay -clock $pipeline_io_clock "
            "-min 0.0 $pipeline_outputs",
            "    }",
        ])

    lines.extend([
        "    opt_design",
        "    place_design",
        "    route_design",
        # Vivado may complete route_design while leaving routing violations.
        # A checkpoint with incomplete/conflicting routes is not a baseline.
        "    set pipeline_bad_routes [get_nets -quiet -hierarchical "
        "-filter {ROUTE_STATUS == UNROUTED || "
        "ROUTE_STATUS == PARTIALLY_ROUTED || "
        "ROUTE_STATUS == CONFLICTS}]",
        "    if {[llength $pipeline_bad_routes] > 0} {",
        '        error "Routing incomplete: '
        '[llength $pipeline_bad_routes] nets remain unrouted or conflicted."',
        "    }",
        f"    report_route_status -file {tcl_quote(work_dir / 'route_status.rpt')}",
        "    report_timing_summary "
        "-delay_type min_max -report_unconstrained "
        f"-file {tcl_quote(work_dir / 'timing_summary.rpt')}",
        "    report_utilization "
        f"-file {tcl_quote(work_dir / 'utilization.rpt')}",
        f"    write_checkpoint -force {tcl_quote(checkpoint)}",
        "}",
        "if {[catch {pipeline_build} pipeline_error pipeline_options]} {",
        '    puts stderr "PIPELINE ERROR: $pipeline_error"',
        "    if {[dict exists $pipeline_options -errorinfo]} {",
        "        puts stderr [dict get $pipeline_options -errorinfo]",
        "    }",
        "    exit 1",
        "}",
        "exit 0",
        "",
    ])

    script_path = work_dir / "build_baseline.tcl"
    script_path.write_text("\n".join(lines), encoding="utf-8")
    return script_path


def publish_file(source: Path, destination: Path) -> None:
    """Replace a deliverable only after its complete contents are copied."""
    destination.parent.mkdir(parents=True, exist_ok=True)
    descriptor, temporary_name = tempfile.mkstemp(
        prefix=f".{destination.name}.",
        suffix=".tmp",
        dir=str(destination.parent),
    )
    os.close(descriptor)
    temporary_path = Path(temporary_name)

    try:
        shutil.copyfile(source, temporary_path)
        os.replace(temporary_path, destination)
    finally:
        temporary_path.unlink(missing_ok=True)


def parse_arguments() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Connect HLS DSE, Vivado implementation, and physical DSE."
    )
    parser.add_argument("--root", default=".", help="Pipeline project root.")
    parser.add_argument("--hls-agent", default="run_agent.py")
    parser.add_argument("--physical-agent", default="dcp_optimizer.py")
    parser.add_argument("--project-dir", default="proj_softmax")
    parser.add_argument("--solution", default="solution1")
    parser.add_argument(
        "--rtl-dir",
        help="Override the default PROJECT/SOLUTION/syn/verilog directory.",
    )
    parser.add_argument(
        "--part",
        default=os.environ.get("FPGA_PART"),
        help="Vivado FPGA part; otherwise inferred from the HLS report.",
    )
    parser.add_argument("--top", help="RTL top module; otherwise inferred from HLS.")
    parser.add_argument("--clock-port", default="ap_clk")
    parser.add_argument(
        "--clock-period",
        type=float,
        help="Clock period in ns; otherwise HLS report value, then 10 ns.",
    )
    parser.add_argument(
        "--xdc",
        action="append",
        default=[],
        help="Additional constraint file; repeat for multiple files.",
    )
    parser.add_argument(
        "--benchmark-io",
        action="store_true",
        help="Explicitly assume synchronous input delays min=0/max=2 ns "
             "and output delays min=0/max=2 ns before implementation. "
             "Use --xdc instead for actual interface specifications.",
    )
    parser.add_argument(
        "--ip-tcl",
        action="append",
        default=[],
        help="Additional IP creation Tcl script; repeat as needed.",
    )
    parser.add_argument("--vivado", default="vivado")
    parser.add_argument(
        "--python",
        default=sys.executable,
        help="Python interpreter for both agents.",
    )
    parser.add_argument(
        "--output-dir",
        default=".",
        help="Directory receiving baseline_routed.dcp and final_optimized.dcp.",
    )
    parser.add_argument(
        "--timeout",
        type=float,
        help="Optional timeout in seconds for each subprocess stage.",
    )
    args = parser.parse_args()

    if args.benchmark_io and args.xdc:
        parser.error("Choose --benchmark-io or --xdc, not both.")
    if args.benchmark_io and not args.clock_port:
        parser.error("--benchmark-io requires a nonempty --clock-port.")
    if not args.benchmark_io and not args.xdc:
        parser.error(
            "Provide --xdc with interface timing constraints, or explicitly "
            "select --benchmark-io for the 0..2 ns synchronous benchmark model."
        )

    for name in ("clock_period", "timeout"):
        value = getattr(args, name)
        if value is not None and (not math.isfinite(value) or value <= 0):
            parser.error(f"--{name.replace('_', '-')} must be finite and positive.")

    return args


def main() -> int:
    args = parse_arguments()
    work_dir: Path | None = None

    try:
        root = Path(args.root).expanduser().resolve()
        hls_agent = resolve_path(args.hls_agent, root)
        physical_agent = resolve_path(args.physical_agent, root)
        output_dir = resolve_path(args.output_dir, root)

        require_file(root / "src" / "kernel.cpp", "Input C++ kernel")
        require_file(hls_agent, "HLS agent")
        require_file(physical_agent, "Physical optimization agent")

        xdc_files = [resolve_path(value, root) for value in args.xdc]
        ip_scripts = [resolve_path(value, root) for value in args.ip_tcl]
        for path in xdc_files:
            require_file(path, "Constraint file")
        for path in ip_scripts:
            require_file(path, "IP creation script")

        # STEP 1: Run the existing HLS agent without changing its interface.
        run_stage(
            "STEP 1/4: HLS optimization",
            [args.python, str(hls_agent)],
            cwd=root,
            timeout=args.timeout,
        )

        # Rebuild RTL from the source retained after any candidate rollback.
        run_stage(
            "Rebuilding final accepted HLS source",
            ["vitis_hls", "-f", str(root / "scripts" / "run_hls.tcl")],
            cwd=root,
            timeout=args.timeout,
        )

        solution_dir = resolve_path(args.project_dir, root) / args.solution
        rtl_dir = (
            resolve_path(args.rtl_dir, root)
            if args.rtl_dir
            else solution_dir / "syn" / "verilog"
        )
        if not rtl_dir.is_dir():
            raise PipelineError(
                f"HLS RTL directory does not exist: {rtl_dir}. "
                "Specify --rtl-dir for a different export location."
            )

        settings = infer_hls_settings(solution_dir)
        part = args.part or settings.get("Part")
        top = args.top or settings.get("TopModelName")

        if not part:
            raise PipelineError(
                "Cannot infer the FPGA part from HLS. Supply --part."
            )
        if not top:
            raise PipelineError(
                "Cannot infer the RTL top module from HLS. Supply --top."
            )

        try:
            clock_period = (
                args.clock_period
                if args.clock_period is not None
                else float(settings.get("TargetClockPeriod", "10.0"))
            )
        except ValueError as exc:
            raise PipelineError(
                "Invalid HLS clock period. Supply --clock-period in nanoseconds."
            ) from exc
        if not math.isfinite(clock_period) or clock_period <= 0:
            raise PipelineError("The clock period must be finite and positive.")

        runs_dir = output_dir / "pipeline_runs"
        runs_dir.mkdir(parents=True, exist_ok=True)
        work_dir = Path(tempfile.mkdtemp(prefix="run_", dir=str(runs_dir)))

        baseline = work_dir / "baseline_routed.dcp"
        optimized = work_dir / "final_optimized.dcp"

        # STEP 2: Generate and execute the Vivado implementation flow.
        tcl_script = generate_vivado_tcl(
            rtl_dir=rtl_dir,
            work_dir=work_dir,
            checkpoint=baseline,
            part=part,
            top=top,
            clock_port=args.clock_port,
            clock_period=clock_period,
            xdc_files=xdc_files,
            extra_ip_scripts=ip_scripts,
            benchmark_io=args.benchmark_io,
        )

        print(
            f"\nImplementation: top={top}, part={part}, "
            f"clock period={clock_period:g} ns",
            flush=True,
        )
        print(f"Run artifacts: {work_dir}", flush=True)

        # Run from the RTL directory so relative HLS .dat/.mem references work.
        run_stage(
            "STEP 2/4: Vivado RTL synthesis, placement, and routing",
            [
                args.vivado,
                "-mode", "batch",
                "-source", str(tcl_script),
                "-log", str(work_dir / "vivado.log"),
                "-journal", str(work_dir / "vivado.jou"),
            ],
            cwd=rtl_dir,
            timeout=args.timeout,
        )
        require_file(baseline, "Routed baseline checkpoint")

        # STEP 3: Run the existing physical DSE agent with its requested CLI.
        run_stage(
            "STEP 3/4: Physical design-space exploration",
            [
                args.python,
                str(physical_agent),
                str(baseline),
                "-o",
                str(optimized),
            ],
            cwd=root,
            timeout=args.timeout,
        )
        require_file(optimized, "Final optimized checkpoint")

        # Publish only successfully produced artifacts. Previous deliverables
        # remain available if an earlier pipeline stage fails.
        publish_file(tcl_script, output_dir / "build_baseline.tcl")
        publish_file(baseline, output_dir / "baseline_routed.dcp")
        final_path = output_dir / "final_optimized.dcp"
        publish_file(optimized, final_path)

        # STEP 4: Report completion only after the final file is available.
        print(
            f"\n{'=' * 72}\n"
            "STEP 4/4: PIPELINE COMPLETED SUCCESSFULLY\n"
            f"final_optimized.dcp is ready: {final_path}\n"
            f"Baseline: {output_dir / 'baseline_routed.dcp'}\n"
            f"Logs and reports: {work_dir}\n"
            f"{'=' * 72}",
            flush=True,
        )
        return 0

    except KeyboardInterrupt:
        print("\nPipeline interrupted.", file=sys.stderr, flush=True)
        if work_dir is not None:
            print(f"Run artifacts: {work_dir}", file=sys.stderr, flush=True)
        return 130
    except (PipelineError, OSError, shutil.Error) as exc:
        print(f"\nPIPELINE FAILED: {exc}", file=sys.stderr, flush=True)
        if work_dir is not None:
            print(f"Run artifacts: {work_dir}", file=sys.stderr, flush=True)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
