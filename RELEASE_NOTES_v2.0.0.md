# v2.0.0 — Multi-Stage Agentic EDA Pipeline (Dual-Agent HLS + Physical DCP Optimizer)

This release upgrades the project from a single-LLM Vitis HLS optimizer (`v1.0.0`) into an end-to-end, **multi-stage Agentic EDA pipeline** spanning **Dual-Agent System-2 HLS DSE**, **automated Vivado RTL implementation**, and **MCP-driven physical `.dcp` timing optimization** with strict verification gates.

---

## 🚀 What's New in v2.0.0

### 1. Stage 1 — Dual-Agent System-2 HLS DSE (`run_agent.py`)
- **Architect + Synthesizer Split:** Separates optimization into two specialized agents:
  - **Agent A (Senior Hardware Architect & Critic):** Performs `<thinking>` Tree-of-Thoughts analysis over latency, II, DSP/BRAM utilization, and compiler diagnostics to output a structured JSON micro-architectural blueprint.
  - **Agent B (HLS C++ Synthesizer):** Translates the Architect's blueprint and required pragmas into complete, compilable Vitis HLS C++ source code.
- **Experience Replay Memory Bank (Tabu List):** Tracks failed and regressed trajectories (compiler crashes and II degradations) with penalties and takeaways so Agent A avoids repeating flawed strategies.
- **Functional Verification Before Synthesis:** `scripts/run_hls.tcl` now runs `csim_design -clean` prior to `csynth_design` to validate C++ correctness on every candidate, featuring a LayerNorm kernel (`src/kernel.cpp`) and testbench (`tb/test_layernorm.cpp`).
- **Improved Diagnostics & Reporting:** Separate extraction of compiler errors vs. warnings, configurable `FPGA_PART` target override, `MAX_ITERATIONS = 4`, and an upgraded `dse_report.md` containing the Performance Trajectory, Experience Replay Tabu List, and Multi-Agent Decision Ledger.

### 2. End-to-End Pipeline Orchestrator (`run_pipeline.py`)
- Connects the full hardware flow in a single command:
  1. **Stage 1:** Autonomous HLS DSE (`run_agent.py`) + final accepted RTL rebuild (`vitis_hls`)
  2. **Stage 2:** Automated Vivado out-of-context synthesis, `opt_design`, `place_design`, and `route_design` with incomplete/conflicted-route checks
  3. **Stage 3:** Physical `.dcp` timing optimization (`dcp_optimizer.py`)
  4. **Stage 4:** Atomic publication of `baseline_routed.dcp`, `final_optimized.dcp`, and `build_baseline.tcl`
- Automatically infers FPGA part, top module, and clock period from the HLS `csynth.xml` report, while enforcing explicit timing constraints via `--xdc` or `--benchmark-io`.

### 3. Stage 2 — Physical Design Optimization Agent (`dcp_optimizer.py` + `SYSTEM_PROMPT.TXT`)
- **Isolated MCP Architecture:** Orchestrates **Vivado** and **RapidWright** workers via MCP (`VivadoMCP/`, `RapidWrightMCP/`, and built-in isolated worker servers) with process watchdogs, runtime budgets, and persistent JSONL experience replay.
- **Bounded Deterministic Physical Plays:** The Decision Engine (`--policy auto | llm | heuristic`, supporting OpenRouter / OpenAI-compatible models) selects only from verified, bounded physical recipes—never unconstrained LLM-generated Tcl/code:
  - `ILS_PARTIAL_RUIN` — bounded outlier LUT/FF unplacement via RapidWright followed by targeted Vivado re-placement and routing
  - `PBLOCK_CONFINEMENT` — SLR-aware contiguous pblock creation for sprawling multi-SLR/clock-region modules
  - `SHIFT_HARD_BLOCKS` — legal same-SLR DSP/URAM site relocation preserving internal BEL mappings
  - `HIGH_FANOUT_SPLIT` — spatial LUT driver replication for high-fanout critical nets (>100 sinks)
- **Strict Verification & Checkpoint Banking Gate:** Candidates are only banked after passing complete routing checks (zero unrouted/conflicted nets), zero unplaced primitives, zero unconstrained endpoints/missing clocks, zero hold/pulse failures, zero DRC violations (no waivers), and netlist equivalence / identical-LUT replication proof.
- **Frequency Sweep Mode (`--sweep`):** Sweeps primary clock periods with exploration-only clock uncertainty pressure and certifies the highest clean-timing tested frequency.
- **Native/Binary DCP Preservation:** Supports proposal-only RapidWright workflows with physical Vivado replay for checkpoints containing native IP netlists.

### 4. Verification, Analysis & Tooling
- **Two-Phase DCP Equivalence Checker (`validate_dcps.py`):** Validates optimized checkpoints via RapidWright structural checks (Phase 1) and Vivado `xsim` LFSR random-vector functional simulation (Phase 2).
- **Timing Violation Parser (`violation_engine.py`):** Parses Vivado setup/hold timing reports into structured JSON (`setup_parsed.json` / `hold_parsed.json`) and ranks critical nets.
- **Build & Setup Automation (`Makefile`, `requirements.txt`):** Added targets for environment setup, optimizer execution, and cleanup (`make setup`, `make run_optimizer`, `make clean`).
- **Licensing:** Updated repository license to **Apache 2.0** (`LICENSE-APACHE-2.0.txt`).

---

## 🔄 End-to-End Autonomous Workflow

```text
src/kernel.cpp
   │
   ▼  [Stage 1: run_agent.py — Dual-Agent HLS DSE]
   │  Agent A (Tree-of-Thoughts Architect + Tabu Replay)
   │     → Agent B (HLS C++ Synthesizer)
   │     → Vitis HLS csim + csynth Gate & Rollback
   │
   ▼  [Stage 2: run_pipeline.py — Vivado Implementation]
   │  Out-of-Context synth_design → opt_design → place_design → route_design
   │     → baseline_routed.dcp
   │
   ▼  [Stage 3: dcp_optimizer.py — Physical DSE via MCP]
   │  Telemetry Analysis → Policy/LLM Play Selection
   │     → RapidWright / Vivado Execution → Strict STA/DRC/Proof Gate
   │     → Verified Checkpoint Bank → final_optimized.dcp
   │
   ▼  [Validation: validate_dcps.py]
      Structural Checks + xsim Equivalence Simulation
```

---

## ⚙️ Configuration & Environment Variables

| Variable | Used By | Purpose |
|---|---|---|
| `GEMINI_API_KEY` | `run_agent.py` (and optional fallback in `dcp_optimizer.py`) | Gemini API access for Stage 1 HLS DSE |
| `OPENROUTER_API_KEY` / `EDA_API_KEY` / `OPENAI_API_KEY` | `dcp_optimizer.py` | LLM Decision Engine for Stage 2 Physical DSE |
| `EDA_MODEL` / `EDA_BASE_URL` | `dcp_optimizer.py` | Optional model ID and API endpoint override |
| `FPGA_PART` | `scripts/run_hls.tcl`, `run_pipeline.py` | Target FPGA part override (default: `xczu9eg-ffvb1156-2-e`) |
| `VIVADO_EXEC` / `JAVA_HOME` | `Makefile`, `VivadoMCP`, `RapidWrightMCP` | Tool binary and JVM paths |

### Quick Run Examples

```bash
# Stage 1 + Vivado + Stage 2 end-to-end pipeline
export GEMINI_API_KEY="<your_gemini_key>"
export OPENROUTER_API_KEY="<your_openrouter_key>"
python3 run_pipeline.py --part xczu9eg-ffvb1156-2-e --top layernorm --benchmark-io

# Standalone Stage 2 physical DCP optimization (deterministic or LLM policy)
python3 dcp_optimizer.py baseline_routed.dcp -o final_optimized.dcp --policy auto

# Validate functional equivalence of an optimized DCP
python3 validate_dcps.py baseline_routed.dcp final_optimized.dcp --vectors 10000
```

---

## 📊 Generated Artifacts
- **Stage 1:** Optimized `src/kernel.cpp`, `dse_report.md`, `run.log`, iteration source backups (`src/kernel.cpp.iter*.bak`)
- **Pipeline & Stage 2:** `baseline_routed.dcp`, `final_optimized.dcp`, `build_baseline.tcl`, per-run logs/telemetry/checkpoints in `pipeline_runs/` and `dcp_run_*/`
