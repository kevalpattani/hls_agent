# HLS Agent — Multi-Stage Agentic EDA Pipeline

An end-to-end, autonomous FPGA hardware optimization pipeline that takes a C++ High-Level Synthesis (HLS) kernel all the way to a timing-optimized, verified routed Vivado Design Checkpoint (`.dcp`).

The pipeline connects three autonomous stages with strict functional and physical verification gates:

1. **Stage 1 — Dual-Agent System-2 HLS DSE (`run_agent.py`):** Splits HLS optimization into a Hardware Architect & Critic (Tree-of-Thoughts + Experience Replay Tabu List) and an HLS C++ Synthesizer, validating every candidate with Vitis HLS C-simulation (`csim_design`) and C-synthesis (`csynth_design`).
2. **Stage 2 — Automated Vivado RTL Implementation (`run_pipeline.py`):** Infers target part, top module, and clock period from the HLS synthesis report, then runs out-of-context synthesis, placement, routing, and routing-completeness checks to produce `baseline_routed.dcp`.
3. **Stage 3 — Physical `.dcp` Timing Optimizer (`dcp_optimizer.py`):** Orchestrates isolated **Vivado** and **RapidWright** MCP workers to apply bounded, deterministic physical optimizations (`ILS_PARTIAL_RUIN`, `PBLOCK_CONFINEMENT`, `SHIFT_HARD_BLOCKS`, `HIGH_FANOUT_SPLIT`) gated by full STA, DRC, and netlist-equivalence checks to publish `final_optimized.dcp`.

> See [RELEASE_NOTES_v2.0.0.md](RELEASE_NOTES_v2.0.0.md) for a summary of v2.0.0 changes.

---

## Contents

- [Architecture & Workflow](#architecture--workflow)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Environment Variables](#environment-variables)
- [Quick Start](#quick-start)
- [Running the End-to-End Pipeline (`run_pipeline.py`)](#running-the-end-to-end-pipeline-run_pipelinepy)
- [Stage 1: Dual-Agent HLS DSE (`run_agent.py`)](#stage-1-dual-agent-hls-dse-run_agentpy)
  - [Customizing for Your Own HLS Kernel](#customizing-for-your-own-hls-kernel)
- [Stage 2: Vivado RTL Implementation](#stage-2-vivado-rtl-implementation)
- [Stage 3: Physical DCP Optimizer (`dcp_optimizer.py`)](#stage-3-physical-dcp-optimizer-dcp_optimizerpy)
  - [Bounded Deterministic Plays](#bounded-deterministic-plays)
  - [Verification & Checkpoint Banking Gate](#verification--checkpoint-banking-gate)
  - [Frequency Sweep Mode](#frequency-sweep-mode)
- [Verification & Analysis Tools](#verification--analysis-tools)
  - [Two-Phase DCP Equivalence Checker (`validate_dcps.py`)](#two-phase-dcp-equivalence-checker-validate_dcpspy)
  - [Timing Violation Parser (`violation_engine.py`)](#timing-violation-parser-violation_enginepy)
- [Generated Artifacts](#generated-artifacts)
- [Project Structure](#project-structure)
- [Troubleshooting](#troubleshooting)
- [License](#license)

---

## Architecture & Workflow

```text
src/kernel.cpp  +  tb/test_layernorm.cpp  +  scripts/run_hls.tcl
   │
   ▼  [Stage 1: run_agent.py — Dual-Agent System-2 HLS DSE]
   │  Agent A (Hardware Architect & Critic: <thinking> ToT + Tabu Replay)
   │     └─► JSON micro-architectural blueprint
   │  Agent B (HLS C++ Synthesizer)
   │     └─► Refactored src/kernel.cpp
   │  Vitis HLS Gate: csim_design -clean → csynth_design
   │     └─► Accept (update Pareto best) or Rollback (record to Tabu Memory)
   │  Final accepted RTL rebuild via vitis_hls -f scripts/run_hls.tcl
   │
   ▼  [Stage 2: run_pipeline.py — Vivado OOC Implementation]
   │  Infer Part / Top / Clock Period from *_csynth.xml
   │  Read RTL (.v/.sv/.vhd) + HLS IP scripts (*_ip.tcl / .xci) + Constraints
   │  synth_design -mode out_of_context → opt_design → place_design → route_design
   │  Route-completeness gate (zero unrouted/partial/conflicted nets)
   │     └─► baseline_routed.dcp
   │
   ▼  [Stage 3: dcp_optimizer.py — Physical DSE via Isolated MCP Workers]
   │  Telemetry Extraction (STA, path geometry, SLR/CR crossings, congestion)
   │     └─► Decision Engine (--policy auto | llm | heuristic, SYSTEM_PROMPT.TXT)
   │     └─► Bounded RapidWright / Vivado Deterministic Play
   │     └─► Strict Verification Gate (Routing, Placement, STA, Hold/Pulse, DRC, Proof)
   │     └─► Verified Checkpoint Bank → final_optimized.dcp
   │
   ▼  [Post-Pipeline Validation: validate_dcps.py]
      Phase 1: RapidWright Structural Sanity Checks
      Phase 2: Vivado xsim LFSR Functional Equivalence Simulation
```

---

## Prerequisites

- **OS:** Linux
- **Python:** 3.11+ (required by `dcp_optimizer.py`)
- **AMD/Xilinx Vitis HLS:** `vitis_hls` available on `PATH`
- **AMD/Xilinx Vivado:** `vivado` available on `PATH` (or set via `VIVADO_EXEC` / `--vivado`)
- **Java:** JDK/JRE 11+ for RapidWright (auto-detected from `PATH` or Vivado's bundled JRE when `JAVA_HOME` is configured)
- **LLM API Keys:**
  - `GEMINI_API_KEY` for Stage 1 HLS DSE (`run_agent.py`)
  - `OPENROUTER_API_KEY`, `EDA_API_KEY`, or `OPENAI_API_KEY` for Stage 3 LLM-guided physical DSE (`dcp_optimizer.py` with `--policy auto` or `--policy llm`; not required with `--policy heuristic`)

---

## Installation

```bash
# 1. Clone the repository
git clone <repository-url>
cd hls_agent

# 2. (Recommended) Create and activate a virtual environment
python3 -m venv venv
source venv/bin/activate

# 3. Install core Python dependencies (MCP, RapidWright, VivadoMCP, OpenAI client)
pip install -r requirements.txt

# 4. Install the Google GenAI SDK required by Stage 1 (run_agent.py)
pip install google-genai

# 5. Source AMD/Xilinx Vitis HLS and Vivado environments
source /path/to/Vitis_HLS/<version>/settings64.sh
source /path/to/Vivado/<version>/settings64.sh
```

Verify that the required EDA binaries and Java are available:

```bash
vitis_hls -version
vivado -version
java -version
```

If `java` is not on your `PATH`, point `JAVA_HOME` to the JRE bundled with Vivado:

```bash
VIVADO_ROOT=$(dirname $(dirname $(which vivado)))
export JAVA_HOME=$(ls -d "$VIVADO_ROOT"/tps/lnx64/jre* | head -n 1)
export PATH="$JAVA_HOME/bin:$PATH"
```

---

## Environment Variables

| Variable | Used By | Purpose | Default |
|---|---|---|---|
| `GEMINI_API_KEY` | `run_agent.py` (optional fallback in `dcp_optimizer.py`) | Google Gemini API key for Stage 1 Dual-Agent HLS DSE | Required for Stage 1 |
| `OPENROUTER_API_KEY` / `EDA_API_KEY` / `OPENAI_API_KEY` | `dcp_optimizer.py` | API key for the Stage 3 LLM Physical Decision Engine | Required for `--policy llm` |
| `EDA_MODEL` | `dcp_optimizer.py` | OpenAI-compatible model ID override for Stage 3 | Provider default |
| `EDA_BASE_URL` | `dcp_optimizer.py` | Custom OpenAI-compatible API base URL | Provider default |
| `FPGA_PART` | `scripts/run_hls.tcl`, `run_pipeline.py` | Target AMD/Xilinx FPGA part | `xczu9eg-ffvb1156-2-e` |
| `VIVADO_EXEC` | `dcp_optimizer.py`, `VivadoMCP`, `Makefile` | Path to `vivado` executable | `vivado` (from `PATH`) |
| `JAVA_HOME` | RapidWright / `dcp_optimizer.py` | Java installation directory | Auto-detected from `PATH` |
| `EDA_JVM_HEAP` | `dcp_optimizer.py` | JVM max heap size for RapidWright worker | Auto-configured |
| `FPL_BUDGET_S` | `dcp_optimizer.py` | Default wall-clock optimization budget in seconds | `3600` |

---

## Quick Start

```bash
# Set API keys
export GEMINI_API_KEY="<your_gemini_api_key>"
export OPENROUTER_API_KEY="<your_openrouter_api_key>"

# Optional: override target FPGA part (defaults to xczu9eg-ffvb1156-2-e)
export FPGA_PART="xczu9eg-ffvb1156-2-e"

# Run the complete HLS -> Vivado -> Physical Optimization pipeline
python3 run_pipeline.py \
  --part xczu9eg-ffvb1156-2-e \
  --top layernorm \
  --benchmark-io
```

On completion, `baseline_routed.dcp`, `final_optimized.dcp`, and `build_baseline.tcl` are atomically published to the output directory (default: repo root), while full per-run logs and reports are preserved under `pipeline_runs/run_<id>/`.

---

## Running the End-to-End Pipeline (`run_pipeline.py`)

`run_pipeline.py` orchestrates all stages without modifying either agent script, streaming subprocess output directly to the terminal:

1. **STEP 1/4 — HLS Optimization:** Runs `run_agent.py` to optimize `src/kernel.cpp`, then rebuilds RTL from the final accepted source via `vitis_hls -f scripts/run_hls.tcl` (guaranteeing RTL matches the post-rollback winner).
2. **STEP 2/4 — Vivado Implementation:** Reads `Part`, `TopModelName`, and `TargetClockPeriod` from `proj_softmax/solution1/syn/report/*_csynth.xml` (CLI arguments take precedence), generates `build_baseline.tcl`, and executes Vivado in batch mode to produce `baseline_routed.dcp`.
3. **STEP 3/4 — Physical DSE:** Runs `dcp_optimizer.py <baseline_routed.dcp> -o <final_optimized.dcp>`.
4. **STEP 4/4 — Atomic Publication:** Atomically copies `build_baseline.tcl`, `baseline_routed.dcp`, and `final_optimized.dcp` into `--output-dir` only after every stage succeeds.

### Interface Timing Requirement

`run_pipeline.py` requires explicit interface timing constraints — you must pass **either** `--xdc` **or** `--benchmark-io` (not both):

- **`--xdc <file.xdc>`** (repeatable): Use your board or system interface timing constraints.
- **`--benchmark-io`**: Explicitly applies a synchronous benchmark I/O assumption (`set_input_delay -min 0.0 -max 2.0` on non-clock inputs and `set_output_delay -min 0.0 -max 2.0` on outputs relative to `--clock-port`).

### Examples

```bash
# Using benchmark I/O timing assumptions and inferred HLS settings
python3 run_pipeline.py --benchmark-io

# Explicitly specifying part, top module, and tighter target clock period (5.0 ns = 200 MHz)
python3 run_pipeline.py \
  --project-dir proj_softmax \
  --solution solution1 \
  --part xczu9eg-ffvb1156-2-e \
  --top layernorm \
  --clock-period 5.0 \
  --benchmark-io

# Using custom XDC constraints and an explicit output directory
python3 run_pipeline.py \
  --xdc constraints/timing.xdc \
  --output-dir outputs/layernorm_run \
  --timeout 7200
```

### `run_pipeline.py` Command-Line Options

| Option | Description | Default |
|---|---|---|
| `--root` | Pipeline project root directory | `.` |
| `--hls-agent` | Path to Stage 1 HLS DSE script | `run_agent.py` |
| `--physical-agent` | Path to Stage 3 physical DSE script | `dcp_optimizer.py` |
| `--project-dir` | Vitis HLS project directory | `proj_softmax` |
| `--solution` | Vitis HLS solution name | `solution1` |
| `--rtl-dir` | Override RTL export directory (`<project>/<solution>/syn/verilog`) | Auto-derived |
| `--part` | Vivado FPGA part | `FPGA_PART` env var, else HLS XML |
| `--top` | RTL top module name | Inferred from HLS XML |
| `--clock-port` | Primary clock port name (use `""` for combinational designs) | `ap_clk` |
| `--clock-period` | Clock period in nanoseconds | HLS XML `TargetClockPeriod`, else `10.0` |
| `--xdc` | Constraint `.xdc` file (repeatable; mutually exclusive with `--benchmark-io`) | None |
| `--benchmark-io` | Apply `0..2 ns` synchronous input/output benchmark delays | False |
| `--ip-tcl` | Additional Vivado IP creation Tcl script (repeatable) | Auto-discovered `*_ip.tcl` |
| `--vivado` | Vivado executable path | `vivado` |
| `--python` | Python interpreter used for child agent stages | Current `sys.executable` |
| `--output-dir` | Directory for published deliverables and `pipeline_runs/` | `.` |
| `--timeout` | Optional per-stage timeout in seconds | None |

---

## Stage 1: Dual-Agent HLS DSE (`run_agent.py`)

You can also run Stage 1 standalone to optimize the HLS C++ kernel without running Vivado implementation:

```bash
export GEMINI_API_KEY="<your_gemini_api_key>"
python3 run_agent.py
```

### How It Works

- **Baseline Evaluation:** Parses `proj_softmax/solution1/syn/report/csynth.xml` (running an initial `vitis_hls -f scripts/run_hls.tcl` if missing) to extract `latency`, `interval` (II), `DSP`, `BRAM_18K`, compiler warnings, and compiler errors.
- **Agent A — Senior Hardware Architect & Critic:** Conducts a System-2 Tree-of-Thoughts exploration inside `<thinking>` tags over RAW dependencies, memory port contention, BRAM partitioning, and the **Experience Replay Memory Bank (Tabu List)**, outputting a structured JSON blueprint (`bottleneck_class`, `selected_strategy`, `microarchitectural_blueprint`, `pragmas_required`, `anti_patterns_to_avoid`).
- **Agent B — HLS C++ Synthesizer:** Translates the blueprint into complete, compilable Vitis HLS C++ source code while preserving the top-level kernel signature and headers.
- **C-Sim + C-Synth Gate & Rollback:** Backs up `src/kernel.cpp` (`src/kernel.cpp.iter*.bak`) and runs `vitis_hls -f scripts/run_hls.tcl`, which executes `csim_design -clean` against `tb/test_layernorm.cpp` before `csynth_design`.
  - If C-simulation or C-synthesis fails, or if the Initiation Interval (`interval`) regresses (`REJECT_WORSE_INTERVAL = True`), `src/kernel.cpp` is rolled back and the failure penalty + takeaway are appended to the Tabu List.
  - Otherwise, the candidate is accepted as the new best checkpoint.
- **Model Fallback:** Automatically tries candidate Gemini models in order (`gemini-3.1-flash-lite`, `gemini-flash-lite-latest`, `gemini-2.5-flash-lite`, `gemini-2.5-flash`).
- **Iterations & Report:** Runs up to `MAX_ITERATIONS = 4` iterations and writes `dse_report.md` containing the Performance Trajectory table, Experience Replay Tabu List, and Multi-Agent Decision Ledger.

### Included Example Kernel

The repository ships with a 64-element floating-point **LayerNorm** kernel (`src/kernel.cpp`) and matching 3-case numerical testbench (`tb/test_layernorm.cpp`) configured in `scripts/run_hls.tcl` for `xczu9eg-ffvb1156-2-e` at a `10 ns` (100 MHz) clock target.

### Customizing for Your Own HLS Kernel

1. Replace `src/kernel.cpp` with your target HLS C++ kernel.
2. Add or update the C++ testbench in `tb/` and point `add_files -tb` in `scripts/run_hls.tcl` to it.
3. Update `set_top <your_top_function>` and `set top_report "$report_dir/<your_top_function>_csynth.xml"` in `scripts/run_hls.tcl`.
   - Keep `open_project -reset proj_softmax` and the copy to `proj_softmax/solution1/syn/report/csynth.xml` intact unless you also update `XML_REPORT` in `run_agent.py`.
4. Set `FPGA_PART` (or pass `--part` and `--top` to `run_pipeline.py`).

---

## Stage 2: Vivado RTL Implementation

Stage 2 is managed automatically by `run_pipeline.py` via `generate_vivado_tcl()`:

- Scans the HLS RTL export directory (`proj_softmax/solution1/syn/verilog` by default) for `.v`, `.sv`, `.vhd`/`.vhdl`, `.xci`, and HLS-generated floating-point/vendor IP Tcl scripts (`*_ip.tcl`).
- Sorts VHDL package files ahead of entities/architectures and configures Verilog `include_dirs`.
- Creates a Vivado project inside `pipeline_runs/run_<id>/vivado_project`, generates IP targets, and runs:
  - `synth_design -mode out_of_context -top <top> -part <part>`
  - Clock creation on `--clock-port` (if no clock already exists on that port) + `--xdc` or `--benchmark-io` delays
  - `opt_design`, `place_design`, `route_design`
- Fails fast if any net remains `UNROUTED`, `PARTIALLY_ROUTED`, or `CONFLICTS`.
- Emits `route_status.rpt`, `timing_summary.rpt`, `utilization.rpt`, and `baseline_routed.dcp`.

---

## Stage 3: Physical DCP Optimizer (`dcp_optimizer.py`)

`dcp_optimizer.py` can be invoked directly on any fully placed-and-routed Vivado `.dcp` checkpoint (such as `baseline_routed.dcp` from Stage 2 or standalone designs):

```bash
# Automatic policy (uses LLM if API key is configured, otherwise deterministic heuristic)
python3 dcp_optimizer.py baseline_routed.dcp -o final_optimized.dcp --policy auto

# Deterministic heuristic policy (no LLM API key required)
python3 dcp_optimizer.py baseline_routed.dcp -o final_optimized.dcp --policy heuristic

# LLM-guided Decision Engine via OpenRouter / OpenAI-compatible API
export OPENROUTER_API_KEY="<your_key>"
python3 dcp_optimizer.py baseline_routed.dcp -o final_optimized.dcp --policy llm --model <model_id>

# Verify baseline checkpoint integrity and timing without modifying it
python3 dcp_optimizer.py baseline_routed.dcp -o verified_copy.dcp --check-only

# Run built-in unit self-tests (no Vivado run required)
python3 dcp_optimizer.py --self-test
```

### Bounded Deterministic Plays

The Physical Decision Engine (governed by [SYSTEM_PROMPT.TXT](SYSTEM_PROMPT.TXT)) **never** emits raw Tcl, Python, or RTL. It only chooses an eligible, framework-generated candidate from four bounded physical recipes executed across isolated Vivado and RapidWright MCP workers:

| Play | Target Bottleneck | Mechanism |
|---|---|---|
| `ILS_PARTIAL_RUIN` | Outlying LUT/FF cells on sprawling critical paths | Unplaces a bounded subset via RapidWright `DesignTools`, fixes unaffected cells, and runs Vivado `place_design -directive Explore` + re-routing |
| `PBLOCK_CONFINEMENT` | Critical modules crossing SLRs / clock regions with large bounding boxes | Computes a single-SLR contiguous slice + DSP/BRAM/URAM window with capacity checks and enforces a hard pblock in Vivado |
| `SHIFT_HARD_BLOCKS` | Crowded DSP/URAM columns | Relocates a whole hard-block site instance (preserving DSP58/BEL mappings and SLR legality), unroutes affected nets, and reroutes in Vivado |
| `HIGH_FANOUT_SPLIT` | Critical non-clock LUT nets with >100 leaf sinks | Replicates an identical single-output `LUT1..LUT6` driver, spatially partitions loads by site, and validates full primitive-graph equivalence |

> **Native/Binary IP Netlists:** For checkpoints containing native IP netlists, `dcp_optimizer.py` automatically runs RapidWright in proposal-only mode and replays physical placement changes inside Vivado so native IP remains intact.

### Verification & Checkpoint Banking Gate

No candidate checkpoint is accepted or banked unless **every** check passes (no waivers, no partial evidence):

- Complete routing: zero unrouted, partially routed, or conflicted nets
- Complete placement: zero unplaced real primitives
- Complete timing coverage: zero unconstrained endpoints and zero missing clocks
- Full STA evidence: zero hold violations and zero pulse-width violations
- Clean DRC: zero DRC violations with no disabled checks or waivers
- Structural equivalence: identical primitive netlist or verified identical-LUT replication proof
- Same-period candidates must improve global setup WNS without TNS or hold degradation (default `--hold-tolerance 0.0`, and negative hold slack never passes)

### Frequency Sweep Mode

Use `--sweep` to find the highest clean-timing tested clock frequency for a checkpoint under exploration-only setup clock uncertainty pressure (original timing constraints are restored before gating):

```bash
python3 dcp_optimizer.py baseline_routed.dcp -o optimized_fmax.dcp \
  --sweep \
  --sweep-start-mhz 150 \
  --sweep-step-mhz 25 \
  --sweep-max-mhz 500
```

### Key `dcp_optimizer.py` Command-Line Options

| Option | Description | Default |
|---|---|---|
| `input` | Fully placed and routed input `.dcp` file | Required |
| `-o`, `--output` | Output optimized `.dcp` path | `<input>_optimized.dcp` |
| `--policy` | Decision policy: `auto`, `llm`, or `heuristic` | `auto` |
| `--model` | OpenAI-compatible model ID | `EDA_MODEL` env var |
| `--base-url` | OpenAI-compatible API endpoint | `EDA_BASE_URL` env var |
| `--system-prompt` | System prompt file for the Physical Decision Engine | `SYSTEM_PROMPT.TXT` |
| `--clock` | Target primary clock name (required if multiple primary clocks exist) | Auto-detected |
| `--plays` | Space-separated subset of allowed physical plays | All 4 plays |
| `--max-iterations` | Maximum physical optimization iterations | `12` |
| `--budget-seconds` | Total wall-clock budget in seconds | `FPL_BUDGET_S` or `3600` |
| `--workers` | Concurrent candidate workers (`1` or `2`) | `1` |
| `--threads` | Vivado threads per candidate | `8` |
| `--route-directive` | Vivado `route_design` directive (`Default`, `Explore`, `AggressiveExplore`, `MoreGlobalIterations`, `NoTimingRelaxation`) | `Explore` |
| `--min-improvement` | Minimum required WNS improvement in ns | `0.001` |
| `--hold-tolerance` | Allowed positive-slack hold regression tolerance in ns (negative hold never passes) | `0.0` |
| `--run-dir` | Directory for immutable candidates, telemetry, and checkpoint bank | `dcp_run_<timestamp>_<id>/` |
| `--memory` | Persistent experience JSONL file (optionally shared across runs) | Per-run JSONL |
| `--check-only` | Verify and export baseline without applying any play | False |
| `--sweep` | Enable primary-clock frequency sweep mode | False |
| `--self-test` | Run internal unit tests | False |
| `--debug` | Enable verbose debug logging | False |

---

## Verification & Analysis Tools

### Two-Phase DCP Equivalence Checker (`validate_dcps.py`)

Independently verify that `final_optimized.dcp` is functionally equivalent to `baseline_routed.dcp`:

- **Phase 1 (Structural Checks via RapidWright):** Verifies top module name, I/O port names/directions/widths, device compatibility, and cell count sanity.
- **Phase 2 (Functional Simulation via Vivado `xsim`):** Exports both DCPs as Verilog simulation models, generates an LFSR-based random-stimulus testbench, and compares outputs cycle-by-cycle.

```bash
# Default validation (10,000 random test vectors)
python3 validate_dcps.py baseline_routed.dcp final_optimized.dcp

# Thorough validation with 100,000 vectors
python3 validate_dcps.py baseline_routed.dcp final_optimized.dcp --vectors 100000 --debug
```

### Timing Violation Parser (`violation_engine.py`)

Parse raw Vivado setup or hold timing reports into structured JSON (`setup_parsed.json` or `hold_parsed.json`) with path feature classification (`routing_dominated`, `fanout_problem`, `logic_problem`) and critical net ranking:

```bash
python3 violation_engine.py timing_summary.rpt --domain setup
python3 violation_engine.py timing_hold.rpt --domain hold
```

### Standalone MCP Servers & Makefile Helpers

The repository also includes standalone MCP server implementations in [VivadoMCP/](VivadoMCP/) and [RapidWrightMCP/](RapidWrightMCP/), along with convenience targets in [Makefile](Makefile) (`make help`, `make validate GOLDEN=... REVISED=...`, `make clean`).

---

## Generated Artifacts

| Stage | Artifacts |
|---|---|
| **Stage 1 (HLS DSE)** | Optimized `src/kernel.cpp`, `dse_report.md`, `run.log`, `vitis_hls.log`, iteration backups (`src/kernel.cpp.iter*.bak`), `proj_softmax/solution1/` |
| **Stage 2 (Vivado RTL)** | `baseline_routed.dcp`, `build_baseline.tcl`, and per-run reports (`route_status.rpt`, `timing_summary.rpt`, `utilization.rpt`, `vivado.log`, `vivado.jou`) in `pipeline_runs/run_<id>/` |
| **Stage 3 (Physical DSE)** | `final_optimized.dcp`, `final_optimized.metrics.json`, and per-run immutable candidates, telemetry, experience JSONL, and verified checkpoint bank in `dcp_run_<timestamp>_<id>/` |

---

## Project Structure

```text
hls_agent/
├── run_pipeline.py          # End-to-end orchestrator (HLS -> Vivado -> Physical DSE)
├── run_agent.py             # Stage 1: Dual-Agent System-2 Vitis HLS DSE engine
├── dcp_optimizer.py         # Stage 3: Isolated-MCP Physical DCP optimizer & workers
├── SYSTEM_PROMPT.TXT        # Physical Decision Engine contract and action-pool rules
├── validate_dcps.py         # Two-phase structural + xsim DCP equivalence checker
├── violation_engine.py      # Vivado setup/hold timing report parser & net ranker
├── scripts/
│   └── run_hls.tcl          # Vitis HLS script (csim_design + csynth_design + XML export)
├── src/
│   └── kernel.cpp           # Target HLS C++ kernel (LayerNorm baseline)
├── tb/
│   └── test_layernorm.cpp   # C++ testbench for pre-synthesis functional verification
├── VivadoMCP/               # Standalone Vivado MCP server (Tcl over pexpect)
├── RapidWrightMCP/          # Standalone RapidWright MCP server (JPype/Java)
├── Makefile                 # Setup, validation, and cleanup helper targets
├── requirements.txt         # Core Python dependencies
├── RELEASE_NOTES_v2.0.0.md  # v2.0.0 release notes
└── LICENSE-APACHE-2.0.txt   # Apache 2.0 License
```

---

## Troubleshooting

| Issue | Resolution |
|---|---|
| `vitis_hls` binary not found | Source Vitis HLS settings (`source /path/to/Vitis_HLS/*/settings64.sh`) before running `run_agent.py` or `run_pipeline.py`. |
| `GEMINI_API_KEY environment variable is not set` | Export `GEMINI_API_KEY` before running Stage 1, and ensure `google-genai` is installed (`pip install google-genai`). |
| `Provide --xdc with interface timing constraints, or explicitly select --benchmark-io` | `run_pipeline.py` requires explicit I/O timing constraints; pass `--xdc <file.xdc>` for real board timing or `--benchmark-io` for the 0..2 ns benchmark model. |
| `Expected one clock port named 'ap_clk'` | Pass `--clock-port <port_name>` matching your RTL top module, or `--clock-port ""` for purely combinational modules. |
| `csynth.xml was not generated` | Inspect `run.log` / `vitis_hls.log` for C-simulation (`csim_design`) failures or C++ syntax errors, and verify `scripts/run_hls.tcl` copies `<top>_csynth.xml` to `proj_softmax/solution1/syn/report/csynth.xml`. |
| Vivado executable not found | Source Vivado `settings64.sh`, set `VIVADO_EXEC=/path/to/vivado`, or pass `--vivado /path/to/vivado` to `run_pipeline.py`. |
| RapidWright JVM / `JAVA_HOME` error or out-of-memory | Ensure Java 11+ is installed, export `JAVA_HOME`, and optionally increase `EDA_JVM_HEAP` (e.g., `export EDA_JVM_HEAP=16g`). |
| Stage 3 skips LLM and falls back to heuristic | Verify `OPENROUTER_API_KEY`, `EDA_API_KEY`, or `OPENAI_API_KEY` is exported (or run with `--policy llm` to fail explicitly if credentials are missing). |

---

## License

This project is licensed under the **Apache License 2.0**. See [LICENSE-APACHE-2.0.txt](LICENSE-APACHE-2.0.txt) for details.
