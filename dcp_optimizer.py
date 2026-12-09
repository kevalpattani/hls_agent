#!/usr/bin/env python3
"""Agentic EDA Phase 2: isolated MCP workers, deterministic plays, verified banking.

Python 3.11+, Linux, Vivado, RapidWright, mcp 1.x, JPype1, jsonschema.
The file also implements the three MCP servers and the RapidWright worker.
Run --help, --self-test, or --check-only. See README.md for the full contract.
No HLS source, HDL algorithm, or unconstrained LLM-generated code is executed.

Native/binary checkpoint netlists use RapidWright proposal-only jobs followed
by physical replay in Vivado. The original native IP implementation remains in
Vivado throughout the action. Logical fanout cloning is excluded in this mode.
"""
from __future__ import annotations

import argparse
import asyncio
import collections
import csv
import dataclasses
import datetime as dt
import fcntl
import glob
import hashlib
import json
import logging
import math
import os
import re
import shutil
import signal
import subprocess
import sys
import tempfile
import threading
import time
import traceback
import uuid
import xml.etree.ElementTree as ET
import zipfile
from contextlib import AsyncExitStack
from decimal import Decimal, ROUND_CEILING
from pathlib import Path
from typing import Any

VERSION = "1.0.0"
LOG = logging.getLogger("agentic_eda")
PLAYS = (
    "ILS_PARTIAL_RUIN",
    "PBLOCK_CONFINEMENT",
    "SHIFT_HARD_BLOCKS",
    "HIGH_FANOUT_SPLIT",
)
FLOAT_RE = r"[-+]?(?:\d+(?:\.\d*)?|\.\d+)(?:[eE][-+]?\d+)?"
CLOCK_PERIOD_GRID_NS = Decimal("0.001")
CLOCK_PERIOD_EPS_NS = 1e-6
PHYSICAL_PROPERTIES = {
    "LOC", "BEL", "IS_LOC_FIXED", "IS_BEL_FIXED", "RLOC", "RLOC_ORIGIN",
    "RLOC_RANGE", "HU_SET", "U_SET", "PBLOCK", "LOCK_PINS", "DONT_TOUCH", "KEEP",
    # LUT packing groups constrain placement; they do not define logic.
    "HLUTNM", "SOFT_HLUTNM", "LUTNM",
}


class EDAError(RuntimeError):
    """An operation did not produce sufficient, trustworthy evidence."""


class BudgetExpired(EDAError):
    """The remaining budget is reserved for process cleanup."""


def canonical(value: Any) -> str:
    return json.dumps(
        value,
        sort_keys=True,
        separators=(",", ":"),
        allow_nan=False,
    )


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for block in iter(lambda: f.read(4 << 20), b""):
            h.update(block)
    return h.hexdigest()


def fsync_dir(path: Path) -> None:
    fd = os.open(path, os.O_RDONLY | os.O_DIRECTORY)
    try:
        os.fsync(fd)
    finally:
        os.close(fd)


def atomic_text(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    fd, name = tempfile.mkstemp(
        prefix="." + path.name + ".",
        dir=path.parent,
    )
    try:
        with os.fdopen(fd, "w", encoding="utf-8") as f:
            f.write(text)
            f.flush()
            os.fsync(f.fileno())
        os.replace(name, path)
        fsync_dir(path.parent)
    finally:
        Path(name).unlink(missing_ok=True)


def atomic_json(path: Path, data: Any) -> None:
    atomic_text(
        path,
        json.dumps(
            data,
            indent=2,
            sort_keys=True,
            allow_nan=False,
        ) + "\n",
    )


def append_event(path: Path, data: dict) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    record = {
        "time_utc": dt.datetime.now(dt.timezone.utc).isoformat(),
        **data,
    }
    with path.open("a", encoding="utf-8") as f:
        fcntl.flock(f, fcntl.LOCK_EX)
        f.write(canonical(record) + "\n")
        f.flush()
        os.fsync(f.fileno())


def validate_dcp(path: Path) -> str:
    if not path.is_file() or path.stat().st_size < 1024:
        raise EDAError(
            f"Missing or implausibly small checkpoint: {path}"
        )
    try:
        with zipfile.ZipFile(path) as z:
            if not z.namelist() or z.testzip() is not None:
                raise EDAError(
                    f"Checkpoint ZIP CRC validation failed: {path}"
                )
    except zipfile.BadZipFile as exc:
        raise EDAError(
            f"Invalid checkpoint container: {path}"
        ) from exc
    return sha256_file(path)


def checkpoint_has_native_netlist(path: Path) -> bool:
    """Detect native/binary netlists without unpacking or changing a DCP.

    A readable EDIF sidecar can expose only opaque IP boundaries. It must not
    replace a native checkpoint's logical payload during physical exploration.
    """
    try:
        with zipfile.ZipFile(path) as archive:
            root = ET.fromstring(archive.read("dcp.xml"))
            members = [
                node.get("Name") for node in root.iter("File")
                if node.get("Type") == "EDIF"
            ]
            if len(members) != 1 or not members[0]:
                raise EDAError("Checkpoint lacks one declared EDIF payload: " + str(path))
            with archive.open(members[0]) as handle:
                prefix = handle.read(256).lstrip().lower()
            # Unknown binary encodings also take the native preservation path.
            return not prefix.startswith(b"(edif")
    except (OSError, KeyError, zipfile.BadZipFile, ET.ParseError) as exc:
        raise EDAError("Cannot identify checkpoint netlist format: " + str(path)) from exc


def atomic_copy(
    src: Path,
    dst: Path,
    *,
    dcp: bool = False,
) -> str:
    dst.parent.mkdir(parents=True, exist_ok=True)
    expected = validate_dcp(src) if dcp else sha256_file(src)
    fd, name = tempfile.mkstemp(
        prefix="." + dst.name + ".",
        dir=dst.parent,
    )
    stage = Path(name)
    try:
        with src.open("rb") as inp, os.fdopen(fd, "wb") as out:
            shutil.copyfileobj(inp, out, 4 << 20)
            out.flush()
            os.fsync(out.fileno())
        observed = validate_dcp(stage) if dcp else sha256_file(stage)
        if observed != expected:
            raise EDAError("Staging copy SHA256 mismatch")
        os.replace(stage, dst)
        fsync_dir(dst.parent)
    finally:
        stage.unlink(missing_ok=True)
    return expected


def tcl_word(value: Any) -> str:
    """Return one literal Tcl word, including bracketed FPGA bus names."""
    s = str(value)
    if "\0" in s:
        raise EDAError("NUL is not a valid Tcl/path character")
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
    return '"' + "".join(
        replacements.get(c, c) for c in s
    ) + '"'


def tcl_list(values: list[str]) -> str:
    return "[list " + " ".join(
        tcl_word(x) for x in values
    ) + "]"


def finite(value: Any, label: str) -> float:
    try:
        n = float(value)
    except (ValueError, TypeError) as exc:
        raise EDAError(
            f"Missing numeric telemetry: {label}={value!r}"
        ) from exc
    if not math.isfinite(n):
        raise EDAError(f"Nonfinite telemetry: {label}")
    return n


def requested_clock_period_ns(period: float) -> float:
    """Use explicit 1 ps clock periods; certify the measured frequency later.

    Round toward a longer period, so a fractional-picosecond request does not
    silently become a faster clock. The actual Vivado PERIOD is still checked.
    """
    value = finite(period, "requested clock period")
    if value <= 0:
        raise EDAError("Requested clock period must be positive")
    return float(Decimal(str(value)).quantize(CLOCK_PERIOD_GRID_NS, rounding=ROUND_CEILING))


def require_clock_period(measured: float, requested: float, stage: str) -> None:
    actual = finite(measured, stage + " measured period")
    expected = finite(requested, stage + " requested period")
    if abs(actual - expected) > CLOCK_PERIOD_EPS_NS:
        raise EDAError(
            f"{stage}: actual clock period does not match the requested grid period; "
            f"requested={expected:.12f} ns, measured={actual:.12f} ns, "
            f"difference={actual - expected:+.12f} ns"
        )


def timing_summary(text: str) -> dict:
    """Parse the complete Design Timing Summary, never sum a sampled path set."""
    lines = text.splitlines()
    for i, line in enumerate(lines):
        if (
            "WNS(ns)" not in line
            or "TNS(ns)" not in line
            or "WHS(ns)" not in line
        ):
            continue
        for row in lines[i + 1:i + 8]:
            fields = row.split()
            if (
                len(fields) < 12
                or not re.fullmatch(FLOAT_RE, fields[0])
            ):
                continue
            vals = [
                finite(x, "timing_summary")
                for x in fields[:12]
            ]
            result = dict(zip(
                (
                    "wns", "tns", "setup_failing", "setup_endpoints",
                    "whs", "ths", "hold_failing", "hold_endpoints",
                    "wpws", "tpws", "pulse_failing", "pulse_endpoints",
                ),
                vals,
            ))
            for key in (
                "setup_failing",
                "setup_endpoints",
                "hold_failing",
                "hold_endpoints",
                "pulse_failing",
                "pulse_endpoints",
            ):
                if (
                    result[key] < 0
                    or result[key] != int(result[key])
                ):
                    raise EDAError("Invalid endpoint count")
                result[key] = int(result[key])
            if min(
                result["setup_endpoints"],
                result["hold_endpoints"],
                result["pulse_endpoints"],
            ) <= 0:
                raise EDAError(
                    "Timing checks are absent; "
                    "a clean frequency cannot be certified"
                )
            return result
    raise EDAError(
        "Complete setup/hold/pulse "
        "Design Timing Summary was not found"
    )


def gate_reasons(
    m: dict,
    reference: dict | None = None,
    *,
    clean_setup: bool = False,
    setup_margin: float = 0.0,
    hold_tolerance: float = 0.0,
) -> list[str]:
    bad = []
    for key in (
        "unplaced",
        "unrouted",
        "partial",
        "route_errors",
        "drc_violations",
        "disabled_drc_checks",
        "waivers",
        "unconstrained_endpoints",
        "no_clock_pins",
        "hold_failing",
        "pulse_failing",
    ):
        if (
            key not in m
            or type(m[key]) is not int
            or m[key] != 0
        ):
            bad.append(f"{key}={m.get(key, 'MISSING')}")
    for key in ("wns", "tns", "whs", "ths", "wpws", "tpws"):
        try:
            finite(m.get(key), key)
        except EDAError as exc:
            bad.append(str(exc))
    if bad:
        return bad
    if (
        m["whs"] < 0
        or m["ths"] < -1e-6
        or m["wpws"] < 0
        or m["tpws"] < -1e-6
    ):
        bad.append("Hold or pulse-width timing is violated")
    if reference is not None:
        for key in ("whs", "ths"):
            if m[key] < reference[key] - hold_tolerance:
                bad.append(
                    f"{key} degraded: "
                    f"{reference[key]} -> {m[key]}"
                )
    if clean_setup and (
        m["wns"] < setup_margin
        or m["tns"] < -1e-6
        or m["setup_failing"] != 0
    ):
        bad.append(
            "Setup timing is not clean at the actual trial period"
        )
    return bad


class OwnedProcesses:
    """Linux process groups registered with PID start ticks to prevent PID reuse kills."""

    def __init__(self, root: Path):
        self.root = root
        self.directory = root / "processes"
        self.directory.mkdir(parents=True, exist_ok=True)
        self.group_anchors: dict[str, list[dict]] = {}

    @staticmethod
    def ticks(pid: int) -> str:
        # Some containers expose the host's /proc with a nested PID namespace.
        # Signals still use local PIDs. Match BOTH namespace inode and NSpid.
        if pid == os.getpid():
            directory = Path("/proc/self")
        else:
            namespace = os.readlink("/proc/self/ns/pid")
            direct = Path(f"/proc/{pid}")
            candidates = [
                direct,
                *Path("/proc").glob("[0-9]*"),
            ]
            directory = None
            for candidate in candidates:
                try:
                    if (
                        os.readlink(candidate / "ns/pid")
                        != namespace
                    ):
                        continue
                    status = (candidate / "status").read_text()
                    match = re.search(
                        r"(?m)^NSpid:\s+([\d\s]+)$",
                        status,
                    )
                    visible = (
                        int(match.group(1).split()[-1])
                        if match else int(candidate.name)
                    )
                    if visible == pid:
                        directory = candidate
                        break
                except (OSError, ValueError):
                    continue
            if directory is None:
                raise ProcessLookupError(
                    f"Process {pid} is not visible "
                    "in the current PID namespace"
                )
        text = (directory / "stat").read_text()
        return text[text.rfind(")") + 2:].split()[19]

    def register(self, pid: int) -> Path:
        record = self.directory / (
            f"{pid}-{uuid.uuid4().hex}.json"
        )
        atomic_json(record, {
            "pid": pid,
            "pgid": os.getpgid(pid),
            "ticks": self.ticks(pid),
        })
        return record

    @staticmethod
    def group_members(pgid: int) -> list[dict]:
        """Snapshot namespace-local members before TERM can remove the leader."""
        namespace = os.readlink("/proc/self/ns/pid")
        result = []
        for directory in Path("/proc").glob("[0-9]*"):
            try:
                if (
                    os.readlink(directory / "ns/pid")
                    != namespace
                ):
                    continue
                status = (directory / "status").read_text()
                match = re.search(
                    r"(?m)^NSpid:\s+([\d\s]+)$",
                    status,
                )
                pid = (
                    int(match.group(1).split()[-1])
                    if match else int(directory.name)
                )
                if (
                    os.getpgid(pid) != pgid
                    or os.getsid(pid) != pgid
                ):
                    continue
                stat = (directory / "stat").read_text()
                fields = stat[stat.rfind(")") + 2:].split()
                result.append({
                    "pid": pid,
                    "ticks": fields[19],
                    "state": fields[0],
                })
            except (OSError, ValueError):
                continue
        return result

    def kill_all(self, sig: int) -> None:
        for record in self.directory.glob("*.json"):
            try:
                data = json.loads(record.read_text())
                pid, pgid = data["pid"], data["pgid"]
                if pgid == os.getpgrp() or pgid != pid:
                    continue
                anchors = [
                    {"pid": pid, "ticks": data["ticks"]},
                    *self.group_anchors.get(str(record), []),
                ]
                owned = False
                for anchor in anchors:
                    try:
                        if (
                            self.ticks(anchor["pid"])
                            == anchor["ticks"]
                            and os.getpgid(anchor["pid"]) == pgid
                            and os.getsid(anchor["pid"]) == pgid
                        ):
                            owned = True
                            break
                    except OSError:
                        continue
                if not owned:
                    continue
                # Surviving child identities preserve ownership
                # if TERM kills the leader first.
                members = self.group_members(pgid) + anchors
                self.group_anchors[str(record)] = list({
                    (m["pid"], m["ticks"]): m
                    for m in members
                }.values())
                os.killpg(pgid, sig)
            except (OSError, ValueError, KeyError):
                continue


class Budget:
    def __init__(
        self,
        seconds: float,
        reserve: float,
        root: Path,
    ):
        self.start = time.monotonic()
        epoch_deadline = float(
            os.getenv("FPL_DEADLINE", "0") or 0
        )
        if epoch_deadline > 0:
            seconds = min(
                seconds,
                max(0, epoch_deadline - time.time()),
            )
        if seconds <= reserve + 5:
            raise EDAError(
                "Budget must exceed the cleanup reserve "
                "by more than five seconds"
            )
        self.hard = self.start + seconds
        self.soft = self.hard - reserve
        self.stop = threading.Event()
        self.published = threading.Event()
        self.processes = OwnedProcesses(root)
        self.thread: threading.Thread | None = None

    def remaining(self) -> float:
        return max(0.0, self.soft - time.monotonic())

    def timeout(self, requested: float) -> float:
        left = self.remaining()
        if left <= 1:
            raise BudgetExpired("Cleanup reserve reached")
        return min(requested, left)

    def start_watchdog(
        self,
        loop: asyncio.AbstractEventLoop,
        task: asyncio.Task,
    ) -> None:
        def watch() -> None:
            if self.stop.wait(
                max(0, self.soft - time.monotonic())
            ):
                return
            self.processes.kill_all(signal.SIGTERM)
            loop.call_soon_threadsafe(task.cancel)
            if self.stop.wait(min(
                5.0,
                max(0, self.hard - time.monotonic() - 2),
            )):
                return
            self.processes.kill_all(signal.SIGKILL)
            if self.stop.wait(
                max(0, self.hard - time.monotonic() - 1)
            ):
                return
            # Set only after a verified DCP was atomically exported.
            os._exit(0 if self.published.is_set() else 2)

        self.thread = threading.Thread(
            target=watch,
            name="eda-budget-watchdog",
            daemon=True,
        )
        self.thread.start()


async def run_owned(
    argv: list[str],
    root: Path,
    cwd: Path,
    log: Path,
    timeout: float,
    deadline_epoch: float,
) -> dict:
    """No shell expansion; kill and reap the complete process group on every timeout."""
    timeout = min(timeout, deadline_epoch - time.time())
    if timeout <= 0:
        raise BudgetExpired("Server deadline reached")
    registry = OwnedProcesses(root)
    with log.open("ab", buffering=0) as f:
        proc = await asyncio.create_subprocess_exec(
            *argv,
            cwd=cwd,
            stdout=f,
            stderr=f,
            start_new_session=True,
        )
        record = None
        try:
            record = registry.register(proc.pid)
            await asyncio.wait_for(proc.wait(), timeout)
            if proc.returncode != 0:
                raise EDAError(
                    f"Worker exit {proc.returncode}; inspect {log}"
                )
            return {
                "ok": True,
                "exit_code": proc.returncode,
                "log": str(log),
            }
        finally:
            # Reap grandchildren even if the leader exited first.
            try:
                os.killpg(proc.pid, signal.SIGTERM)
            except ProcessLookupError:
                pass
            if proc.returncode is None:
                try:
                    await asyncio.wait_for(proc.wait(), 3)
                except asyncio.TimeoutError:
                    os.killpg(proc.pid, signal.SIGKILL)
                    await proc.wait()
            try:
                os.killpg(proc.pid, signal.SIGKILL)
            except ProcessLookupError:
                pass
            if record is not None:
                record.unlink(missing_ok=True)


def confined(
    path: str,
    root: Path,
    *,
    exists: bool = True,
) -> Path:
    p = Path(path).resolve()
    if (
        not p.is_relative_to(root.resolve())
        or (exists and not p.is_file())
    ):
        raise EDAError(
            "MCP file must be a regular file "
            f"beneath the run directory: {p}"
        )
    return p


def serve(role: str, root: Path, slots: int) -> None:
    """Built-in, stateless MCP services. Each tool invocation owns its design process."""
    from mcp.server.fastmcp import FastMCP

    server = FastMCP("agentic-eda-" + role)
    semaphore = asyncio.Semaphore(slots)
    deadline = float(os.environ["EDA_SOFT_DEADLINE"])
    script = Path(__file__).resolve()

    @server.tool()
    def health() -> dict:
        """Return service identity and deterministic worker protocol version."""
        return {
            "ok": True,
            "role": role,
            "version": VERSION,
        }

    if role == "vivado":
        @server.tool()
        async def run_tcl_file(
            tcl_file: str,
            log_file: str,
            timeout_seconds: float,
        ) -> dict:
            """Run a framework-produced Tcl file in a new, isolated Vivado batch process."""
            tcl = confined(tcl_file, root)
            log = confined(log_file, root, exists=False)
            async with semaphore:
                return await run_owned(
                    [
                        os.getenv("VIVADO_EXEC", "vivado"),
                        "-mode", "batch",
                        "-nojournal",
                        "-log",
                        str(log.with_suffix(".vivado.log")),
                        "-source",
                        str(tcl),
                    ],
                    root,
                    tcl.parent,
                    log,
                    timeout_seconds,
                    deadline,
                )
    else:
        tool_name = (
            "apply_play"
            if role == "rapidwright"
            else "verify_candidate"
        )

        async def worker(
            job_file: str,
            timeout_seconds: float,
        ) -> dict:
            job = confined(job_file, root)
            data = json.loads(job.read_text())
            kind = data.get("kind")
            if (
                role == "rapidwright"
                and kind not in ("manifest", "action")
            ) or (
                role == "custom"
                and kind != "verify"
            ):
                raise EDAError(
                    "Job kind does not match service role"
                )
            async with semaphore:
                await run_owned(
                    [
                        sys.executable,
                        str(script),
                        "--rw-worker",
                        str(job),
                    ],
                    root,
                    job.parent,
                    job.with_suffix(".worker.log"),
                    timeout_seconds,
                    deadline,
                )
                result = json.loads(
                    confined(
                        data["result_file"],
                        root,
                    ).read_text()
                )
                if (
                    result.get("nonce") != data["nonce"]
                    or result.get("ok") is not True
                ):
                    raise EDAError(
                        "Missing or stale worker completion evidence"
                    )
                return result

        server.add_tool(
            worker,
            name=tool_name,
            description="Run the complete guarded RapidWright job",
        )
    server.run(transport="stdio")


def mcp_launch(config_path: Path) -> None:
    """Wrap any local MCP command in a registered session/process group."""
    data = json.loads(config_path.read_text())
    if os.getpgrp() != os.getpid():
        os.setsid()
    registry = OwnedProcesses(Path(data["root"]))
    registry.register(os.getpid())
    env = {
        **os.environ,
        **data.get("env", {}),
    }
    os.chdir(data["root"])
    os.execvpe(
        data["command"],
        [
            data["command"],
            *data.get("args", []),
        ],
        env,
    )


class MCPHub:
    def __init__(
        self,
        root: Path,
        budget: Budget,
        slots: int,
        config: Path | None,
    ):
        self.root = root
        self.budget = budget
        self.slots = slots
        self.config = config
        self.stack = AsyncExitStack()
        self.sessions: dict[str, Any] = {}
        self.schemas: dict[tuple[str, str], dict] = {}

    async def start(self) -> None:
        from mcp import ClientSession, StdioServerParameters
        from mcp.client.stdio import stdio_client

        required = {
            "rapidwright": "apply_play",
            "vivado": "run_tcl_file",
            "custom": "verify_candidate",
        }
        config = (
            json.loads(self.config.read_text())
            if self.config else {}
        )
        try:
            for role, needed in required.items():
                default = {
                    "command": sys.executable,
                    "args": [
                        str(Path(__file__).resolve()),
                        "--serve",
                        role,
                        "--root",
                        str(self.root),
                        "--server-slots",
                        str(self.slots),
                    ],
                }
                command = config.get(
                    "servers", {}
                ).get(role, default)
                command = {
                    **command,
                    "root": str(self.root),
                    "env": {
                        **command.get("env", {}),
                        "EDA_SOFT_DEADLINE": str(
                            time.time() + self.budget.remaining()
                        ),
                    },
                }
                launch_file = (
                    self.root / f"mcp-{role}.json"
                )
                atomic_json(launch_file, command)
                errlog = self.stack.enter_context(
                    (
                        self.root / f"{role}-mcp.log"
                    ).open("a")
                )
                params = StdioServerParameters(
                    command=sys.executable,
                    args=[
                        str(Path(__file__).resolve()),
                        "--mcp-launch",
                        str(launch_file),
                    ],
                    cwd=str(self.root),
                    env={**os.environ},
                )
                read, write = (
                    await self.stack.enter_async_context(
                        stdio_client(params, errlog=errlog)
                    )
                )
                session = (
                    await self.stack.enter_async_context(
                        ClientSession(read, write)
                    )
                )
                await asyncio.wait_for(
                    session.initialize(),
                    self.budget.timeout(120),
                )
                response = await asyncio.wait_for(
                    session.list_tools(),
                    self.budget.timeout(60),
                )
                while True:
                    for tool in response.tools:
                        self.schemas[
                            (role, tool.name)
                        ] = tool.inputSchema
                    if not response.nextCursor:
                        break
                    response = await asyncio.wait_for(
                        session.list_tools(
                            cursor=response.nextCursor
                        ),
                        self.budget.timeout(60),
                    )
                if (role, needed) not in self.schemas:
                    raise EDAError(
                        f"{role} MCP must implement "
                        f"the documented {needed} contract"
                    )
                self.sessions[role] = session
                LOG.info(
                    "Connected %s MCP with %d tools",
                    role,
                    len(response.tools),
                )
            atomic_json(
                self.root / "mcp-tool-schemas.json",
                {
                    f"{a}.{b}": s
                    for (a, b), s in self.schemas.items()
                },
            )
        except BaseException:
            self.budget.processes.kill_all(signal.SIGTERM)
            await self.close()
            raise

    async def call(
        self,
        role: str,
        tool: str,
        args: dict,
        seconds: float,
    ) -> dict:
        import jsonschema
        from datetime import timedelta

        jsonschema.validate(
            args,
            self.schemas[(role, tool)],
        )
        timeout = self.budget.timeout(seconds)
        started = time.monotonic()
        try:
            result = await asyncio.wait_for(
                self.sessions[role].call_tool(
                    tool,
                    args,
                    read_timeout_seconds=timedelta(
                        seconds=timeout
                    ),
                ),
                timeout,
            )
            if getattr(result, "isError", False):
                raise EDAError(
                    "MCP tool returned isError: "
                    + " ".join(
                        c.text
                        for c in result.content
                        if hasattr(c, "text")
                    )
                )
            data = getattr(
                result,
                "structuredContent",
                None,
            )
            if data is None:
                text = "\n".join(
                    c.text
                    for c in result.content
                    if hasattr(c, "text")
                )
                data = json.loads(text)
            if (
                not isinstance(data, dict)
                or data.get("ok") is not True
            ):
                raise EDAError(
                    "MCP tool did not return explicit success: "
                    f"{data}"
                )
            append_event(
                self.root / "tools.jsonl",
                {
                    "service": role,
                    "tool": tool,
                    "args": args,
                    "seconds": time.monotonic() - started,
                    "ok": True,
                },
            )
            return data
        except BaseException as exc:
            append_event(
                self.root / "tools.jsonl",
                {
                    "service": role,
                    "tool": tool,
                    "args": args,
                    "seconds": time.monotonic() - started,
                    "ok": False,
                    "error": str(exc),
                },
            )
            # Never retry a timed-out mutation on an active design process.
            raise

    async def close(self) -> None:
        # AnyIO contexts exit on the SAME task that entered them.
        await self.stack.aclose()


# All Tcl is fixed framework code.
# Tcl values use literal quoting, never string eval.
TCL_COMMON = r'''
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
'''


def read_tsv(path: Path, columns: list[str]) -> list[dict]:
    result = []
    with path.open(newline="") as f:
        for fields in csv.reader(
            f,
            delimiter="\t",
            quoting=csv.QUOTE_NONE,
        ):
            if len(fields) != len(columns):
                raise EDAError(
                    f"Incomplete TSV telemetry: {path}"
                )
            result.append(dict(zip(columns, fields)))
    return result


def parse_telemetry(directory: Path, nonce: str) -> dict:
    """Parse verified Vivado reports and physical-design telemetry."""
    directory = Path(directory)

    # ---------------------------------------------------------
    # 1. Completion evidence and timing summary
    # ---------------------------------------------------------
    text = (directory / "gate.txt").read_text()

    if (
        not text.startswith("BEGIN\n")
        or not text.endswith("END\n")
    ):
        raise EDAError("Incomplete gate evidence")

    kv = dict(
        line.split("=", 1)
        for line in text.splitlines()
        if "=" in line
    )

    if kv.get("nonce") != nonce:
        raise EDAError("Stale gate evidence")

    m = timing_summary(
        (directory / "timing.rpt").read_text()
    )

    for key in (
        "unplaced",
        "drc_violations",
        "disabled_drc_checks",
        "waivers",
    ):
        if not re.fullmatch(r"\d+", kv.get(key, "")):
            raise EDAError("Missing gate integer: " + key)

        m[key] = int(kv[key])

    # ---------------------------------------------------------
    # 2. DRC classification
    # ---------------------------------------------------------
    drc_total = m["drc_violations"]

    # Explicitly reviewed nonfatal findings from your report.
    # Any other rule or severity remains blocking.
    allowed_drc = {
        "DPIP-2": "Warning",
        "DPOP-3": "Warning",
        "DPOP-4": "Warning",
        "RTSTAT-10": "Warning",
        "AVAL-155": "Advisory",
        "AVAL-156": "Advisory",
    }

    drc_text = (directory / "drc.rpt").read_text()

    summary_pattern = re.compile(
        r"^[ \t]*\|[ \t]*([^|\r\n]+?)[ \t]*"
        r"\|[ \t]*([^|\r\n]+?)[ \t]*"
        r"\|[ \t]*([^|\r\n]+?)[ \t]*"
        r"\|[ \t]*(\d+)[ \t]*\|[ \t]*$",
        re.M,
    )

    reported_total = 0
    allowed_total = 0
    findings = []

    for match in summary_pattern.finditer(drc_text):
        rule = match.group(1).strip()
        severity = match.group(2).strip()
        description = match.group(3).strip()
        count = int(match.group(4))

        reported_total += count

        allowed = (
            rule in allowed_drc
            and severity.casefold()
            == allowed_drc[rule].casefold()
        )

        if allowed:
            allowed_total += count

        findings.append({
            "rule": rule,
            "severity": severity,
            "description": description,
            "count": count,
            "blocking": not allowed,
        })

    if reported_total != drc_total:
        raise EDAError(
            "DRC summary count mismatch: "
            f"report={reported_total}, telemetry={drc_total}"
        )

    m["drc_violations_total"] = drc_total
    m["drc_allowed_findings"] = allowed_total
    m["drc_findings"] = findings
    m["drc_violations"] = drc_total - allowed_total

    # ---------------------------------------------------------
    # 3. Routing status
    # ---------------------------------------------------------
    route = (directory / "route.rpt").read_text()

    def route_count(label_pattern: str) -> int | None:
        pattern = (
            r"^[ \t]*(?:#\s*of|number\s+of)[ \t]+"
            + label_pattern
            + r"[^\d\r\n]*(\d+)[ \t]*:?[ \t]*$"
        )

        values = [
            int(value)
            for value in re.findall(
                pattern,
                route,
                re.I | re.M,
            )
        ]

        if not values:
            return None

        if len(set(values)) != 1:
            raise EDAError(
                "Conflicting route-status counters: "
                + label_pattern
            )

        return values[0]

    route_errors = route_count(
        r"nets\s+with\s+routing\s+errors"
    )
    routable = route_count(
        r"routable\s+nets"
    )
    fully_routed = route_count(
        r"fully\s+routed\s+nets"
    )
    unrouted = route_count(
        r"unrouted(?:\s+routable)?\s+nets"
    )
    partial = route_count(
        r"partially\s+routed(?:\s+routable)?\s+nets"
    )

    if route_errors is None:
        raise EDAError(
            "Missing route-status counter: route_errors"
        )

    if routable is None or fully_routed is None:
        raise EDAError(
            "Missing routable or fully routed net count"
        )

    if fully_routed > routable:
        raise EDAError(
            "Invalid route status: "
            "fully routed exceeds routable nets"
        )

    complete = (
        fully_routed == routable
        and route_errors == 0
    )

    # Vivado may omit zero-count categories. Infer zero only
    # when its reported totals prove complete routing.
    if complete:
        if (
            unrouted not in (None, 0)
            or partial not in (None, 0)
        ):
            raise EDAError(
                "Contradictory route-status report"
            )

        unrouted = 0
        partial = 0

    elif unrouted is None or partial is None:
        raise EDAError(
            "Routing is incomplete or has errors, "
            "but the report omits unrouted/"
            "partially routed counters"
        )

    m["route_errors"] = route_errors
    m["unrouted"] = unrouted
    m["partial"] = partial
    m["routable_nets"] = routable
    m["fully_routed_nets"] = fully_routed

    # ---------------------------------------------------------
    # 4. Timing constraint coverage
    # ---------------------------------------------------------
    check = (directory / "check_timing.rpt").read_text()

    counts = {}

    for key in (
        "no_clock",
        "unconstrained_internal_endpoints",
        "no_input_delay",
        "no_output_delay",
    ):
        matches = re.findall(
            r"checking\s+"
            + re.escape(key)
            + r"\s*\((\d+)\)",
            check,
            re.I,
        )

        if not matches:
            raise EDAError(
                "Missing check_timing category: " + key
            )

        values = {int(value) for value in matches}

        if len(values) != 1:
            raise EDAError(
                "Conflicting check_timing category: " + key
            )

        counts[key] = values.pop()

    m["unconstrained_endpoints"] = (
        counts["unconstrained_internal_endpoints"]
        + counts["no_input_delay"]
        + counts["no_output_delay"]
    )

    m["no_clock_pins"] = counts["no_clock"]
    m["timing_constraint_counts"] = counts

    for key in (
        "target_clock",
        "target_period",
        "part",
        "vivado_version",
    ):
        if not kv.get(key, "").strip():
            raise EDAError(
                "Missing gate metadata: " + key
            )

    period = finite(
        kv["target_period"],
        "period",
    )

    if period <= 0:
        raise EDAError(
            "Target clock period must be positive"
        )

    m.update({
        "target_clock": kv["target_clock"],
        "target_period_ns": period,
        "part": kv["part"],
        "vivado_version": kv["vivado_version"],
        "nonce": nonce,
    })

    # ---------------------------------------------------------
    # 5. Cell placement telemetry
    # ---------------------------------------------------------
    cells = read_tsv(
        directory / "cells.tsv",
        [
            "name",
            "ref",
            "loc",
            "bel",
            "x",
            "y",
            "cr",
            "slr",
            "fixed",
            "movable",
            "pblocks",
        ],
    )

    byname = {c["name"]: c for c in cells}

    if len(byname) != len(cells):
        raise EDAError(
            "Duplicate cell names in physical telemetry"
        )

    for c in cells:
        for key in ("x", "y"):
            value = c[key].strip()

            try:
                c[key] = int(value) if value else None
            except ValueError as exc:
                raise EDAError(
                    f"Invalid {key} coordinate for cell "
                    f"{c['name']}: {value!r}"
                ) from exc

        for key in ("fixed", "movable"):
            value = c[key].strip().lower()

            if value not in ("true", "false", "1", "0"):
                raise EDAError(
                    f"Invalid {key} Boolean for cell "
                    f"{c['name']}: {value!r}"
                )

            c[key] = value in ("true", "1")

    # ---------------------------------------------------------
    # 6. Critical-path geometry
    # ---------------------------------------------------------
    groups: dict[int, list[dict]] = (
        collections.defaultdict(list)
    )

    for row in read_tsv(
        directory / "paths.tsv",
        ["path", "order", "cell", "slack"],
    ):
        if row["cell"] not in byname:
            raise EDAError(
                "Critical-path cell missing from "
                "physical telemetry: " + row["cell"]
            )

        try:
            path_index = int(row["path"])
            path_order = int(row["order"])
        except ValueError as exc:
            raise EDAError(
                "Invalid critical-path index or order"
            ) from exc

        if path_index < 0 or path_order < 0:
            raise EDAError(
                "Negative critical-path index or order"
            )

        groups[path_index].append({
            "order": path_order,
            **byname[row["cell"]],
        })

    paths = []

    for index, group in sorted(groups.items()):
        group.sort(key=lambda c: c["order"])

        if [c["order"] for c in group] != list(range(len(group))):
            raise EDAError(
                f"Missing or duplicate cell order "
                f"in critical path {index}"
            )

        placed = [
            c
            for c in group
            if c["x"] is not None and c["y"] is not None
        ]

        if (
            len(placed) != len(group)
            or any(
                not c["cr"] or not c["slr"]
                for c in group
            )
        ):
            raise EDAError(
                "Critical-path geometry/CR/SLR "
                "telemetry is incomplete"
            )

        xs = [c["x"] for c in placed]
        ys = [c["y"] for c in placed]

        hops = [
            abs(a["x"] - b["x"])
            + abs(a["y"] - b["y"])
            for a, b in zip(
                placed,
                placed[1:],
            )
        ]

        paths.append({
            "index": index,
            "cells": [c["name"] for c in group],
            "bbox_distance_tiles": (
                max(xs) - min(xs)
                + max(ys) - min(ys)
            ),
            "max_adjacent_distance_tiles": max(
                hops,
                default=0,
            ),
            "cr_transitions": sum(
                a["cr"] != b["cr"]
                for a, b in zip(
                    group,
                    group[1:],
                )
            ),
            "slr_transitions": sum(
                a["slr"] != b["slr"]
                for a, b in zip(
                    group,
                    group[1:],
                )
            ),
            "distinct_crs": len({
                c["cr"] for c in group
            }),
            "distinct_slrs": len({
                c["slr"] for c in group
            }),
        })

    if not paths:
        raise EDAError(
            "No critical-path physical geometry"
        )

    # ---------------------------------------------------------
    # 7. High-fanout nets
    # ---------------------------------------------------------
    fanout = read_tsv(
        directory / "fanout.tsv",
        [
            "net",
            "fanout",
            "critical",
            "driver",
            "driver_ref",
            "is_clock",
        ],
    )

    for n in fanout:
        try:
            n["fanout"] = int(n["fanout"])
        except ValueError as exc:
            raise EDAError(
                "Invalid fanout count for net: " + n["net"]
            ) from exc

        if n["fanout"] < 0:
            raise EDAError(
                "Negative fanout count for net: " + n["net"]
            )

        for key in ("critical", "is_clock"):
            value = n[key].strip().lower()

            if value not in ("true", "false", "1", "0"):
                raise EDAError(
                    f"Invalid {key} Boolean for net "
                    f"{n['net']}: {value!r}"
                )

            n[key] = value in ("true", "1")

    # ---------------------------------------------------------
    # 8. Hard-block column occupancy and geometry summary
    # ---------------------------------------------------------
    hard = [
        c
        for c in cells
        if re.search(r"DSP|URAM", c["ref"])
    ]

    columns = collections.Counter(
        (c["slr"], c["loc"].split("Y")[0])
        for c in hard
    )

    m["geometry"] = {
        "avg_bbox_tiles": sum(
            p["bbox_distance_tiles"]
            for p in paths
        ) / len(paths),

        "max_bbox_tiles": max(
            p["bbox_distance_tiles"]
            for p in paths
        ),

        "avg_cr_transitions": sum(
            p["cr_transitions"]
            for p in paths
        ) / len(paths),

        "max_cr_transitions": max(
            p["cr_transitions"]
            for p in paths
        ),

        "avg_slr_transitions": sum(
            p["slr_transitions"]
            for p in paths
        ) / len(paths),

        "max_slr_transitions": max(
            p["slr_transitions"]
            for p in paths
        ),
    }

    m["hard_column_occupancy"] = [
        {
            "slr": slr,
            "column": column,
            "placed_cells": count,
        }
        for (slr, column), count in sorted(
            columns.items()
        )
    ]

    m["paths"] = paths
    m["cells"] = cells
    m["fanout"] = fanout

    # ---------------------------------------------------------
    # 9. Clock telemetry
    # ---------------------------------------------------------
    m["clocks"] = read_tsv(
        directory / "clocks.tsv",
        [
            "name",
            "period",
            "generated",
            "waveform",
            "sources",
            "master",
        ],
    )

    # ---------------------------------------------------------
    # 10. Advisory congestion evidence
    # ---------------------------------------------------------
    report = directory / "congestion.rpt"

    congestion = (
        report.read_text()
        if report.is_file()
        else "Congestion report is unavailable"
    )

    m["routing_congestion"] = {
        "available": (
            kv.get("congestion_available") == "1"
        ),
        "report_file": str(report),
        "excerpt": congestion[:8000],
        "truncated": len(congestion) > 8000,
    }

    atomic_json(
        directory / "telemetry.json",
        m,
    )

    return m


def pressure_xdc(
    timing_xdc: str,
    target: str,
    delta: float,
) -> str:
    """Add setup-only pressure, preserving original hold and pairwise uncertainty."""
    if delta <= 0:
        return ""
    result = [
        f"set_clock_uncertainty -setup {delta:.9f} "
        f"[get_clocks {tcl_word(target)}]"
    ]
    for line in timing_xdc.splitlines():
        line = line.strip()
        if not line.startswith("set_clock_uncertainty "):
            continue
        if (
            "\\" == line[-1:]
            or ";" in line
            or "\n" in line
        ):
            raise EDAError(
                "Noncanonical multiline clock uncertainty "
                "in exported XDC"
            )
        if (
            re.search(r"(?:^|\s)-hold(?:\s|$)", line)
            and not re.search(
                r"(?:^|\s)-setup(?:\s|$)",
                line,
            )
        ):
            continue
        match = re.search(
            r"(?<!\S)(" + FLOAT_RE + r")(?=\s|$)",
            line,
        )
        if not match:
            raise EDAError(
                "Nonliteral clock uncertainty "
                "cannot be safely pressure-adjusted"
            )
        altered = (
            line[:match.start()]
            + f"{float(match.group()) + delta:.9f}"
            + line[match.end():]
        )
        altered = re.sub(
            r"\s-hold(?=\s|$)",
            "",
            altered,
        )
        if not re.search(
            r"(?:^|\s)-setup(?:\s|$)",
            altered,
        ):
            altered = altered.replace(
                "set_clock_uncertainty ",
                "set_clock_uncertainty -setup ",
                1,
            )
        result.append(altered)
    return "\n".join(result) + "\n"


def check_clock_policy(
    original: dict,
    measured: dict,
    target: str,
    trial_period: float,
) -> None:
    old = {c["name"]: c for c in original["clocks"]}
    new = {c["name"]: c for c in measured["clocks"]}
    if set(old) != set(new) or target not in old:
        raise EDAError(
            "Clock set changed after constraint restoration"
        )
    ratio = trial_period / finite(
        old[target]["period"],
        "original clock period",
    )
    for name, clock in old.items():
        ancestor, seen = name, set()
        while old[ancestor]["generated"].lower() in ("true", "1"):
            if ancestor in seen:
                raise EDAError("Circular generated clock ancestry")
            seen.add(ancestor)
            ancestor = old[ancestor]["master"]
            if ancestor not in old:
                raise EDAError("Missing generated clock master")
        expected = finite(
            clock["period"],
            "clock period",
        ) * (
            ratio if ancestor == target else 1
        )
        # A derived PERIOD can round independently of its primary clock. Keep
        # the primary/independent clocks exact; bound the propagated rounding
        # only for descendants of the swept clock, rather than permitting an
        # arbitrary frequency mismatch or relaxing any STA slack requirement.
        derived_from_target = ancestor == target and name != target
        tolerance = (
            0.001 * (1 + abs(ratio)) + CLOCK_PERIOD_EPS_NS
            if derived_from_target else CLOCK_PERIOD_EPS_NS
        )
        if abs(
            finite(
                new[name]["period"],
                "measured clock period",
            ) - expected
        ) > tolerance:
            raise EDAError(
                "Derived or independent clock period "
                "changed incorrectly: " + name
                + f"; expected={expected:.12f} ns, measured={new[name]['period']} ns"
            )
        if (
            clock["generated"] != new[name]["generated"]
            or clock["sources"] != new[name]["sources"]
            or clock["master"] != new[name]["master"]
        ):
            raise EDAError(
                "Clock generation/source policy changed: " + name
            )


def check_serialized_timing(
    original: dict,
    declared: dict,
    measured: dict,
    target: str,
) -> None:
    """Reopened evidence must match the candidate's actual trial, not the seed clock."""
    if (
        measured["part"] != original["part"]
        or measured["part"] != declared["part"]
    ):
        raise EDAError("Serialized design changed its device part")
    if abs(
        measured["target_period_ns"]
        - declared["target_period_ns"]
    ) > 1e-6:
        raise EDAError(
            "Serialized design changed the candidate clock period"
        )
    check_clock_policy(
        original,
        measured,
        target,
        declared["target_period_ns"],
    )
    for key in ("wns", "tns", "whs", "ths"):
        if abs(
            measured[key] - declared[key]
        ) > 0.002:
            raise EDAError(
                "Serialized timing disagrees "
                "with in-memory timing: " + key
            )


class DisjointSet:
    def __init__(self):
        self.parent: dict[tuple, tuple] = {}

    def find(self, key: tuple) -> tuple:
        self.parent.setdefault(key, key)
        root = key
        while self.parent[root] != root:
            root = self.parent[root]
        while self.parent[key] != key:
            old = self.parent[key]
            self.parent[key] = root
            key = old
        return root

    def union(self, a: tuple, b: tuple) -> None:
        ra, rb = self.find(a), self.find(b)
        if ra != rb:
            self.parent[rb] = ra


def java_properties(instance: Any) -> dict:
    props = instance.getPropertiesMap()
    if props is None:
        return {}
    return {
        str(e.getKey()): str(e.getValue().getValue())
        for e in props.entrySet()
        if str(e.getKey()).upper() not in PHYSICAL_PROPERTIES
    }


def logical_manifest(design: Any) -> dict:
    """Flatten visible EDIF connectivity without modifying the design.

    Hierarchical boundary pins join parent/child net components. Only primitive
    terminals and top-level ports enter the final graph; net/hierarchy type names
    can change without affecting equivalence. Memory and primitive parameters stay.
    Opaque IP leaves expose their boundary connectivity, not their internal logic.
    Native physical replay preserves those implementations inside Vivado.
    """
    dsu = DisjointSet()
    cells, terminals = {}, set()
    top = design.getNetlist().getTopCell()
    top_ports = sorted(
        (
            str(p.getName()),
            str(p.getDirection()),
            int(p.getWidth()),
        )
        for p in top.getPorts()
    )

    def visit(
        cell: Any,
        hierarchy: str,
        active: set[str],
    ) -> None:
        key = (
            str(cell.getLibrary().getName())
            + "/"
            + str(cell.getName())
        )
        if key in active:
            raise EDAError(
                "Recursive EDIF hierarchy is unsupported"
            )
        active = {*active, key}
        instances = list(cell.getCellInsts())
        for instance in instances:
            name = "/".join(
                x for x in (
                    hierarchy,
                    str(instance.getName()),
                )
                if x
            )
            ref = instance.getCellType()
            if not list(ref.getCellInsts()):
                ports = sorted(
                    (
                        str(p.getName()),
                        str(p.getDirection()),
                        int(p.getWidth()),
                    )
                    for p in ref.getPorts()
                )
                cells[name] = {
                    "ref": str(ref.getName()),
                    "properties": java_properties(instance),
                    "ports": ports,
                }
                for pin in instance.getPortInsts():
                    token = (
                        "cell",
                        name,
                        str(pin.getName()),
                    )
                    terminals.add(token)
                    dsu.find(token)
            else:
                visit(ref, name, active)

        for net in cell.getNets():
            tokens = []
            for pin in net.getPortInsts():
                instance = pin.getCellInst()
                if instance is None:
                    token = (
                        ("cell", hierarchy, str(pin.getName()))
                        if hierarchy
                        else ("top", str(pin.getName()))
                    )
                    if not hierarchy:
                        terminals.add(token)
                else:
                    name = "/".join(
                        x for x in (
                            hierarchy,
                            str(instance.getName()),
                        )
                        if x
                    )
                    token = (
                        "cell",
                        name,
                        str(pin.getName()),
                    )
                dsu.find(token)
                tokens.append(token)
            for token in tokens[1:]:
                dsu.union(tokens[0], token)

    visit(top, "", set())
    groups: dict[tuple, list[tuple]] = collections.defaultdict(list)
    for token in terminals:
        groups[dsu.find(token)].append(token)
    return {
        "cells": cells,
        "top_ports": top_ports,
        "groups": sorted([
            sorted(g) for g in groups.values()
        ]),
        "part": str(design.getPartName()),
    }


def lut_init_value(value: Any, inputs: int) -> int:
    """Decode a two-state LUT INIT without accepting unknown/don't-care bits."""
    text = str(value).strip().replace("_", "")
    match = re.fullmatch(r"(?:(\d+))?'([hHbBoOdD])([0-9a-fA-F]+)", text)
    try:
        if match:
            radix = {"h": 16, "b": 2, "o": 8, "d": 10}[match[2].lower()]
            number = int(match[3], radix)
            if match[1] is not None:
                width = int(match[1])
                if width <= 0 or number.bit_length() > width:
                    raise ValueError("INIT does not fit its declared width")
        elif re.fullmatch(r"0[xX][0-9a-fA-F]+", text):
            number = int(text, 16)
        elif re.fullmatch(r"\d+", text):
            number = int(text, 10)
        else:
            raise ValueError("unsupported or unknown-state INIT literal")
        if number.bit_length() > (1 << inputs):
            raise ValueError("INIT exceeds the primitive truth-table width")
        return number
    except ValueError as exc:
        raise EDAError(f"Cannot prove LUT INIT {value!r}: {exc}") from exc


def normalize_lut_permutations(
    original: dict,
    candidate: dict,
) -> tuple[dict, dict, list[dict]]:
    """Prove LUT input permutations, then compare the normalized exact graph.

    Every LUT retains its name, type, output, port definition and other logical
    parameters. A permutation must match the same external net anchors, and all
    truth-table entries (at most 64) must agree after that permutation. Sequential
    primitives, memories, LUT6_2 and opaque IP remain subject to exact comparison.
    """
    if canonical(original) == canonical(candidate):
        return original, candidate, []
    connected_old = {tuple(t) for g in original["groups"] for t in g}
    connected_new = {tuple(t) for g in candidate["groups"] for t in g}
    eligible = {}
    for name, old in original["cells"].items():
        new = candidate["cells"][name]
        match = re.fullmatch(r"LUT([1-6])", old["ref"])
        if (
            match and old["ref"] == new["ref"]
            and canonical(old["ports"]) == canonical(new["ports"])
            and "INIT" in old["properties"] and "INIT" in new["properties"]
        ):
            count = int(match[1])
            expected = sorted([(f"I{i}", "INPUT", 1) for i in range(count)] + [("O", "OUTPUT", 1)])
            if canonical(old["ports"]) == canonical(expected) and all(
                ("cell", name, f"I{i}") in connected_old
                and ("cell", name, f"I{i}") in connected_new for i in range(count)
            ):
                eligible[name] = count

    if not eligible:
        return original, candidate, []

    inputs = {
        ("cell", name, f"I{i}")
        for name, count in eligible.items() for i in range(count)
    }

    def signatures(manifest: dict) -> dict:
        result = {}
        for group in manifest["groups"]:
            members = [tuple(t) for t in group]
            anchors = tuple(sorted(t for t in members if t not in inputs))
            # A net without a stable output/top/other-primitive anchor may not
            # be arbitrarily remapped. Its full terminal set must stay identical.
            signature = ("anchored", anchors) if anchors else ("unanchored", tuple(sorted(members)))
            for token in members:
                if token in inputs:
                    if token in result:
                        raise EDAError("Duplicate LUT input in connectivity evidence")
                    result[token] = signature
        return result

    old_signatures, new_signatures = signatures(original), signatures(candidate)
    old_cells, new_cells = dict(original["cells"]), dict(candidate["cells"])
    renames, proofs = {}, []
    for name, count in eligible.items():
        old_buckets, new_buckets = collections.defaultdict(list), collections.defaultdict(list)
        for i in range(count):
            token = ("cell", name, f"I{i}")
            if token not in old_signatures or token not in new_signatures:
                raise EDAError("Missing LUT input connectivity: " + name + f"/I{i}")
            old_buckets[old_signatures[token]].append(i)
            new_buckets[new_signatures[token]].append(i)
        if set(old_buckets) != set(new_buckets) or any(
            len(old_buckets[k]) != len(new_buckets[k]) for k in old_buckets
        ):
            raise EDAError("LUT input connectivity changed beyond a permutation: " + name)

        mapping = {}
        for signature in old_buckets:
            for old_i, new_i in zip(old_buckets[signature], new_buckets[signature]):
                mapping[new_i] = old_i
                renames[("cell", name, f"I{new_i}")] = ("cell", name, f"I{old_i}")

        old = original["cells"][name]
        new = candidate["cells"][name]
        if all(mapping[i] == i for i in range(count)) and old["properties"]["INIT"] == new["properties"]["INIT"]:
            continue
        old_value = lut_init_value(old["properties"]["INIT"], count)
        new_value = lut_init_value(new["properties"]["INIT"], count)
        normalized = 0
        for old_address in range(1 << count):
            new_address = sum(((old_address >> mapping[i]) & 1) << i for i in range(count))
            normalized |= ((new_value >> new_address) & 1) << old_address
        if normalized != old_value:
            raise EDAError(
                "LUT function changed; truth-table permutation proof failed: " + name
                + "; before=" + str(old["properties"]["INIT"])
                + "; after=" + str(new["properties"]["INIT"])
                + "; candidate_input_to_original_input=" + canonical(mapping)
            )

        normalized_init = f"{1 << count}'h{old_value:X}"
        old_cells[name] = {**old, "properties": {**old["properties"], "INIT": normalized_init}}
        new_cells[name] = {**new, "properties": {**new["properties"], "INIT": normalized_init}}
        if any(mapping[i] != i for i in range(count)) or old["properties"]["INIT"] != new["properties"]["INIT"]:
            proofs.append({
                "cell": name,
                "candidate_input_to_original_input": {f"I{i}": f"I{mapping[i]}" for i in range(count)},
                "original_init": old["properties"]["INIT"],
                "candidate_init": new["properties"]["INIT"],
                "truth_table_entries_checked": 1 << count,
            })

    normalized_groups = sorted(
        sorted(renames.get(tuple(token), tuple(token)) for token in group)
        for group in candidate["groups"]
    )
    return (
        {**original, "cells": old_cells},
        {**candidate, "cells": new_cells, "groups": normalized_groups},
        proofs,
    )


def manifest_difference(original: dict, candidate: dict) -> dict:
    """Bounded failure evidence; never used to waive a logical mismatch."""
    old, new = original["cells"], candidate["cells"]
    changed = []
    for name in sorted(set(old) & set(new)):
        if canonical(old[name]) != canonical(new[name]):
            changed.append({"cell": name, "before": old[name], "after": new[name]})
            if len(changed) >= 25:
                break
    old_groups = {canonical(g) for g in original["groups"]}
    new_groups = {canonical(g) for g in candidate["groups"]}
    return {
        "changed_cells_first_25": changed,
        "removed_cells_first_25": sorted(set(old) - set(new))[:25],
        "added_cells_first_25": sorted(set(new) - set(old))[:25],
        "removed_net_groups_first_10": [json.loads(g) for g in sorted(old_groups - new_groups)[:10]],
        "added_net_groups_first_10": [json.loads(g) for g in sorted(new_groups - old_groups)[:10]],
    }


def verify_manifests(
    original: dict,
    candidate: dict,
    clone_map: dict[str, str],
) -> dict:
    """Exact graph identity, extended ONLY to identical, single-output LUT copies.

    LUT pin permutations additionally require exhaustive truth-table agreement
    and the same normalized net graph. This is not a general equivalence solver.
    Arbitrary logic optimization and sequential duplication remain rejected.
    """
    if (
        original["part"] != candidate["part"]
        or canonical(original["top_ports"])
        != canonical(candidate["top_ports"])
    ):
        raise EDAError("Part or top-level interface changed")

    old, new = original["cells"], candidate["cells"]
    if (
        set(new) != set(old) | set(clone_map)
        or set(clone_map) & set(old)
    ):
        raise EDAError(
            "Undeclared cell addition/removal "
            "or clone-name collision"
        )

    original_graph_sha256 = hashlib.sha256(canonical(original).encode()).hexdigest()
    permutation_proofs = []
    if not clone_map:
        original, candidate, permutation_proofs = normalize_lut_permutations(original, candidate)
        old, new = original["cells"], candidate["cells"]

    for name, data in old.items():
        if canonical(data) != canonical(new[name]):
            raise EDAError(
                "Original primitive or parameters changed: " + name
                + "; before=" + canonical(data)
                + "; after=" + canonical(new[name])
            )

    dsu = DisjointSet()
    terminals = set()
    for group in candidate["groups"]:
        group = [tuple(t) for t in group]
        terminals.update(group)
        for token in group:
            dsu.find(token)
        for token in group[1:]:
            dsu.union(group[0], token)

    for clone, source in clone_map.items():
        if (
            source not in old
            or not re.fullmatch(
                r"LUT[1-6]",
                old[source]["ref"],
            )
        ):
            raise EDAError(
                "Only original single-output "
                "combinational LUTs may be duplicated"
            )
        if canonical(new[clone]) != canonical(old[source]):
            raise EDAError(
                "Clone parameters do not exactly match source: "
                + clone
            )
        if (
            ("cell", clone, "O") not in terminals
            or ("cell", source, "O") not in terminals
        ):
            raise EDAError(
                "Missing clone/source output connection"
            )
        dsu.union(
            ("cell", clone, "O"),
            ("cell", source, "O"),
        )

    for clone, source in clone_map.items():
        count = int(old[source]["ref"][-1])
        for pin in (f"I{i}" for i in range(count)):
            a = ("cell", clone, pin)
            b = ("cell", source, pin)
            if (
                a not in terminals
                or b not in terminals
                or dsu.find(a) != dsu.find(b)
            ):
                raise EDAError(
                    "Clone input differs or is disconnected: "
                    f"{clone}/{pin}"
                )

    groups: dict[tuple, set[tuple]] = collections.defaultdict(set)
    for token in terminals:
        if token[0] == "cell" and token[1] in clone_map:
            if token[2] != "O":
                continue
            normalized = (
                "cell",
                clone_map[token[1]],
                "O",
            )
        else:
            normalized = token
        groups[dsu.find(token)].add(normalized)

    actual = sorted(
        sorted(g)
        for g in groups.values()
        if g
    )
    if canonical(actual) != canonical(original["groups"]):
        raise EDAError("Primitive/top-port connectivity changed")
    return {
        "ok": True,
        "method": (
            "exact_visible_edif_graph_with_proven_LUT_permutations_and_identical_replication"
        ),
        "original_cells": len(old),
        "verified_clones": len(clone_map),
        "verified_lut_permutations": permutation_proofs,
        "ignored_placement_properties": sorted(PHYSICAL_PROPERTIES),
        "original_graph_sha256": original_graph_sha256,
    }


def start_rapidwright() -> dict[str, Any]:
    import jpype

    base = os.getenv("RAPIDWRIGHT_PATH", "")
    cp = os.getenv("RAPIDWRIGHT_CLASSPATH")
    if not cp and base:
        cp = os.pathsep.join([
            str(Path(base) / "bin"),
            str(Path(base) / "jars" / "*.jar"),
            str(
                Path(base)
                / "build"
                / "classes"
                / "java"
                / "main"
            ),
        ])
    cp = cp or os.getenv("CLASSPATH", "")
    paths = []
    for item in cp.split(os.pathsep):
        if item:
            paths.extend(
                glob.glob(item)
                if "*" in item else [item]
            )
    paths = [
        str(Path(p).resolve())
        for p in paths
        if Path(p).exists()
    ]
    if not paths:
        raise EDAError(
            "Set RAPIDWRIGHT_PATH or RAPIDWRIGHT_CLASSPATH "
            "to a complete RapidWright installation"
        )
    heap = os.getenv("EDA_JVM_HEAP", "8g")
    if not re.fullmatch(r"[1-9]\d*[mMgG]", heap):
        raise EDAError(
            "EDA_JVM_HEAP must be a JVM size such as 8g"
        )
    jpype.startJVM(
        f"-Xmx{heap}",
        classpath=paths,
        convertStrings=True,
    )
    names = {
        "Design": "com.xilinx.rapidwright.design.Design",
        "DesignTools": "com.xilinx.rapidwright.design.DesignTools",
        "EDIFTools": "com.xilinx.rapidwright.edif.EDIFTools",
        "Paths": "java.nio.file.Paths",
    }
    return {
        name: jpype.JClass(path)
        for name, path in names.items()
    }


def read_rw(
    classes: dict,
    dcp: Path,
    edif: Path,
) -> Any:
    validate_dcp(dcp)
    if not edif.is_file() or edif.stat().st_size == 0:
        raise EDAError(
            "A Vivado-exported readable EDIF sidecar is required"
        )
    return classes["Design"].readCheckpoint(
        classes["Paths"].get(str(dcp)),
        classes["Paths"].get(str(edif)),
    )


def cell_fixed(cell: Any) -> bool:
    return bool(
        cell.isBELFixed()
        or cell.isSiteFixed()
    )


def site_geometry(site: Any) -> tuple[int, int, str]:
    tile = site.getTile()
    slr = tile.getSLR()
    if slr is None:
        raise EDAError(
            "RapidWright device does not expose SLR geometry"
        )
    return (
        int(tile.getColumn()),
        int(tile.getRow()),
        str(slr.getName()),
    )


def rw_ruin(
    design: Any,
    classes: dict,
    job: dict,
) -> dict:
    names = job["play"]["targets"]
    targets = []
    for name in names:
        cell = design.getCell(name)
        if (
            cell is None
            or not cell.isPlaced()
            or cell_fixed(cell)
        ):
            raise EDAError(
                "Ruin target is missing, unplaced, or fixed: "
                + name
            )
        if not re.fullmatch(
            r"(?:LUT[1-6]|FD(?:RE|SE|CE|PE))",
            str(cell.getType()),
        ):
            raise EDAError(
                "Ruin excludes carry chains, memories, "
                "clocks, and hard macros"
            )
        targets.append(cell)
    if not targets:
        raise EDAError("Empty partial-ruin action")
    if not job.get("proposal_only", False):
        for cell in targets:
            classes["DesignTools"].fullyUnplaceCell(cell, None)
    return {
        "targets": names,
        "pin_cells": [],
        "clone_map": job.get("clone_map", {}),
    }


def rw_pblock(
    design: Any,
    classes: dict,
    job: dict,
) -> dict:
    names = job["play"]["targets"]
    selected = []
    for name in names:
        cell = design.getCell(name)
        if (
            cell is None
            or not cell.isPlaced()
            or cell_fixed(cell)
        ):
            raise EDAError(
                "Pblock target is missing, unplaced, or fixed: "
                + name
            )
        selected.append(cell)
    if not selected:
        raise EDAError("Empty pblock scope")

    owned = {
        str(c.getSiteInst().getName())
        for c in selected
    }
    votes = collections.Counter(
        site_geometry(c.getSite())[2]
        for c in selected
    )
    slr = sorted(
        votes,
        key=lambda k: (-votes[k], k),
    )[0]
    all_sites = [
        s for s in design.getDevice().getAllSites()
        if site_geometry(s)[2] == slr
    ]
    slices = [
        s for s in all_sites
        if re.fullmatch(
            r"SLICE_X\d+Y\d+",
            str(s.getName()),
        )
    ]
    if not slices:
        raise EDAError("No slice geometry in selected SLR")

    coords = lambda s: (
        int(s.getInstanceX()),
        int(s.getInstanceY()),
    )
    minx = min(coords(s)[0] for s in slices)
    maxx = max(coords(s)[0] for s in slices)
    miny = min(coords(s)[1] for s in slices)
    maxy = max(coords(s)[1] for s in slices)

    local = [
        c.getSite() for c in selected
        if site_geometry(c.getSite())[2] == slr
    ]
    tilecx = sum(
        site_geometry(s)[0] for s in local
    ) / len(local)
    tilecy = sum(
        site_geometry(s)[1] for s in local
    ) / len(local)
    anchor = min(
        slices,
        key=lambda s: (
            abs(site_geometry(s)[0] - tilecx)
            + abs(site_geometry(s)[1] - tilecy),
            str(s.getName()),
        ),
    )
    cx, cy = coords(anchor)

    demand = collections.Counter()
    seen = set()
    for cell in selected:
        si = cell.getSiteInst()
        if str(si.getName()) in seen:
            continue
        seen.add(str(si.getName()))
        prefix = str(
            si.getSite().getName()
        ).split("_X")[0]
        demand[prefix] += 1
    if any(
        prefix not in (
            "SLICE",
            "DSP48E2",
            "DSP58",
            "URAM288",
            "RAMB18",
            "RAMB36",
            "RAMB18E2",
            "RAMB36E2",
        )
        for prefix in demand
    ):
        raise EDAError(
            "Pblock scope includes an unsupported hard site type"
        )

    fill = float(job["play"].get("fill", 0.65))
    needed = max(
        4,
        math.ceil(sum(demand.values()) / fill),
    )
    side = max(2, math.ceil(math.sqrt(needed)))
    chosen, rectangle = None, None

    for scale in (
        1, 1.5, 2, 3, 4, 6, 8,
        16, 32, 64, 128,
    ):
        width = min(
            maxx - minx + 1,
            math.ceil(side * scale),
        )
        height = min(
            maxy - miny + 1,
            math.ceil(side * scale),
        )
        x0 = max(
            minx,
            min(cx - width // 2, maxx - width + 1),
        )
        x1 = x0 + width - 1
        y0 = max(
            miny,
            min(cy - height // 2, maxy - height + 1),
        )
        y1 = y0 + height - 1
        ss = [
            s for s in slices
            if (
                x0 <= coords(s)[0] <= x1
                and y0 <= coords(s)[1] <= y1
            )
        ]
        tx0 = min(site_geometry(s)[0] for s in ss)
        tx1 = max(site_geometry(s)[0] for s in ss)
        ty0 = min(site_geometry(s)[1] for s in ss)
        ty1 = max(site_geometry(s)[1] for s in ss)
        region = [
            s for s in all_sites
            if (
                tx0 <= site_geometry(s)[0] <= tx1
                and ty0 <= site_geometry(s)[1] <= ty1
            )
        ]
        capacity = collections.Counter()
        for site in region:
            si = design.getSiteInstFromSite(site)
            if si is None or str(si.getName()) in owned:
                capacity[
                    str(site.getName()).split("_X")[0]
                ] += 1
        if all(
            capacity[k] >= math.ceil(v / fill)
            for k, v in demand.items()
        ):
            chosen = region
            rectangle = (x0, y0, x1, y1)
            break

    if chosen is None:
        raise EDAError(
            "No contiguous single-SLR window "
            "has enough free resource capacity"
        )

    ranges = []
    for prefix in sorted(set(demand) | {"SLICE"}):
        sites = [
            s for s in chosen
            if str(s.getName()).split("_X")[0] == prefix
        ]
        if not sites:
            raise EDAError(
                "Missing pblock resource range: " + prefix
            )
        xs = [coords(s)[0] for s in sites]
        ys = [coords(s)[1] for s in sites]
        x0, x1 = min(xs), max(xs)
        y0, y1 = min(ys), max(ys)

        # Check every actual site in the range, including other SLRs.
        for s in design.getDevice().getAllSites():
            if (
                str(s.getName()).split("_X")[0] == prefix
                and x0 <= coords(s)[0] <= x1
                and y0 <= coords(s)[1] <= y1
            ):
                if site_geometry(s)[2] != slr:
                    raise EDAError(
                        "A derived site range leaks into another SLR"
                    )
        ranges.append(
            f"{prefix}_X{x0}Y{y0}:"
            f"{prefix}_X{x1}Y{y1}"
        )

    # Native jobs only describe the scope/window. Mutating the imported RW
    # model is unnecessary and may encounter incomplete SitePinInst net links.
    if not job.get("proposal_only", False):
        for cell in selected:
            classes["DesignTools"].fullyUnplaceCell(cell, None)

    return {
        "targets": names,
        "pin_cells": [],
        "ranges": ranges,
        "slr": slr,
        "slice_window": rectangle,
        "resource_demand": dict(demand),
        "clone_map": job.get("clone_map", {}),
    }


def rw_shift(
    design: Any,
    classes: dict,
    job: dict,
) -> dict:
    name = job["play"]["targets"][0]
    cell = design.getCell(name)
    if cell is None or not cell.isPlaced():
        raise EDAError(
            "Hard-block target is missing or unplaced"
        )
    si = cell.getSiteInst()
    members = list(si.getCells())
    if any(cell_fixed(c) for c in members):
        raise EDAError(
            "Hard-block site contains a fixed primitive"
        )

    movable = set(job["play"]["movable_names"])
    if any(
        not c.isRoutethru()
        and str(c.getName()) not in movable
        for c in members
    ):
        raise EDAError(
            "Hard-block site contains a protected "
            "or pblock-constrained primitive"
        )
    if not re.search(
        r"DSP|URAM",
        str(si.getSiteTypeEnum()),
    ):
        raise EDAError("Target is not a DSP/URAM site")

    # A dedicated cascade requires moving the whole legal chain.
    for c in members:
        inst = c.getEDIFCellInst()
        if inst is None:
            continue
        for pin in inst.getPortInsts():
            if re.search(
                r"CAS|PCIN|PCOUT|ACIN|ACOUT|BCIN|BCOUT",
                str(pin.getName()),
            ):
                net = pin.getNet()
                if (
                    net is not None
                    and not net.isGND()
                    and not net.isVCC()
                    and len(list(net.getPortInsts())) > 1
                ):
                    raise EDAError(
                        "Active DSP/URAM cascade "
                        "must be moved as a legal chain"
                    )

    old = si.getSite()
    ox, oy, slr = site_geometry(old)
    same = [
        s for s in design.getDevice().getAllSites()
        if (
            s.getSiteTypeEnum() == old.getSiteTypeEnum()
            and site_geometry(s)[2] == slr
        )
    ]
    density = collections.Counter(
        int(s.getInstanceX())
        for s in same
        if design.isSiteUsed(s)
    )
    choices = [
        s for s in same
        if (
            not design.isSiteUsed(s)
            and (
                abs(site_geometry(s)[0] - ox)
                + abs(site_geometry(s)[1] - oy)
            ) <= job["play"].get("max_distance", 96)
        )
    ]
    if not choices:
        raise EDAError(
            "No free compatible hard-block site "
            "within the local move radius"
        )
    target = min(
        choices,
        key=lambda s: (
            density[int(s.getInstanceX())],
            abs(site_geometry(s)[0] - ox)
            + abs(site_geometry(s)[1] - oy),
            str(s.getName()),
        ),
    )

    if not job.get("proposal_only", False):
        for net in list(si.getConnectedNets()):
            net.unroute()

        # Only the RW serialization transport needs to mutate physical state.
        si.unPlace()
        si.place(target)
        for c in members:
            c.setSiteFixed(True)
    names = [
        str(c.getName())
        for c in members
        if not c.isRoutethru()
    ]
    return {
        "targets": names,
        "pin_cells": names,
        "slr": slr,
        "moves": [{
            "cells": names,
            "old_site": str(old.getName()),
            "new_site": str(target.getName()),
        }],
        "clone_map": job.get("clone_map", {}),
    }


def rw_fanout(
    design: Any,
    classes: dict,
    job: dict,
) -> dict:
    classes["EDIFTools"].uniqueifyNetlist(design)
    netlist = design.getNetlist()
    net_name = job["play"]["net"]
    physical = design.getNet(net_name)
    logical = classes["EDIFTools"].getNet(
        netlist,
        net_name,
    )
    if (
        physical is None
        or logical is None
        or physical.isClockNet()
        or logical.isGND()
        or logical.isVCC()
    ):
        raise EDAError(
            "Fanout target is missing, a clock, or a constant"
        )

    # Boundary aliases require a different verified ECO recipe.
    if list(logical.getAllTopLevelPortInsts()):
        raise EDAError(
            "Fanout split requires an internal, hierarchy-local net"
        )
    drivers = list(logical.getSourcePortInsts(False))
    if len(drivers) != 1:
        raise EDAError("Fanout net does not have one driver")
    driver_pin = drivers[0]
    driver = driver_pin.getCellInst()
    if (
        driver is None
        or not re.fullmatch(
            r"LUT[1-6]",
            str(driver.getCellType().getName()),
        )
        or str(driver_pin.getName()) != "O"
    ):
        raise EDAError(
            "Only single-output LUT1..LUT6 drivers "
            "have a built-in replication proof"
        )

    parent = logical.getParentCell()
    prefix = net_name.rpartition("/")[0]
    source_name = "/".join(
        x for x in (
            prefix,
            str(driver.getName()),
        )
        if x
    )
    clones = dict(job.get("clone_map", {}))
    if source_name in clones:
        raise EDAError(
            "Already replicated drivers "
            "are excluded from additional duplication"
        )

    groups: dict[str, list[Any]] = collections.defaultdict(list)
    movable = set(job["play"]["movable_names"])
    for pin in logical.getPortInsts():
        if pin == driver_pin:
            continue
        inst = pin.getCellInst()
        if (
            inst is None
            or not pin.isInput()
            or list(inst.getCellType().getCellInsts())
        ):
            raise EDAError(
                "Fanout split requires primitive input sinks "
                "in the same hierarchy"
            )
        name = "/".join(
            x for x in (
                prefix,
                str(inst.getName()),
            )
            if x
        )
        c = design.getCell(name)
        if (
            c is None
            or not c.isPlaced()
            or cell_fixed(c)
            or name not in movable
        ):
            raise EDAError(
                "Fanout sink is missing, fixed or constrained: "
                + name
            )
        groups[
            str(c.getSiteInst().getName())
        ].append(pin)

    total = sum(len(x) for x in groups.values())
    if total <= 100 or len(groups) < 2:
        raise EDAError(
            "Fanout split requires >100 logical sinks "
            "at at least two sites"
        )

    def centroid(pins: list[Any]) -> tuple:
        cs = [
            design.getCell("/".join(
                x for x in (
                    prefix,
                    str(p.getCellInst().getName()),
                )
                if x
            ))
            for p in pins
        ]
        return (
            sum(
                site_geometry(c.getSite())[0]
                for c in cs
            ) / len(cs),
            sum(
                site_geometry(c.getSite())[1]
                for c in cs
            ) / len(cs),
        )

    ordered = sorted(
        groups.values(),
        key=lambda g: (*centroid(g), str(g[0])),
    )
    factors = min(
        int(job["play"].get("split_factor", 4)),
        len(ordered),
    )
    if factors < 2:
        raise EDAError("Invalid fanout split factor")

    # Keep shared control pins for each packed site in one partition.
    chunks = [
        ordered[
            i * len(ordered) // factors:
            (i + 1) * len(ordered) // factors
        ]
        for i in range(factors)
    ]
    moved_names = set()
    new_cells = []
    physical.unroute()
    inputs = [
        p for p in driver.getPortInsts()
        if p.isInput()
    ]
    if (
        len(inputs) != int(
            str(driver.getCellType().getName())[-1]
        )
        or any(p.getNet() is None for p in inputs)
    ):
        raise EDAError("LUT driver has unconnected inputs")

    for i, partition in enumerate(chunks[1:], 1):
        suffix = f"__eda_copy_{job['nonce'][:10]}_{i}"
        short_name = str(driver.getName()) + suffix
        clone = parent.createCellInst(
            short_name,
            driver.getCellType(),
        )
        clone.setPropertiesMap(
            driver.createDuplicatePropertiesMap()
        )
        for prop in PHYSICAL_PROPERTIES:
            clone.removeProperty(prop)
        for pin in inputs:
            pin.getNet().createPortInst(
                str(pin.getName()),
                clone,
            )

        full_name = "/".join(
            x for x in (prefix, short_name)
            if x
        )
        design.createCell(full_name, clone)
        new_cells.append(full_name)
        clones[full_name] = source_name

        new_net_name = net_name + suffix
        new_net = design.createNet(new_net_name)
        new_logical = new_net.getLogicalNet()
        new_logical.createPortInst("O", clone)

        pins = [
            p for group in partition
            for p in group
        ]
        cells = {
            "/".join(
                x for x in (
                    prefix,
                    str(p.getCellInst().getName()),
                )
                if x
            )
            for p in pins
        }
        for name in sorted(cells):
            if name not in moved_names:
                classes["DesignTools"].fullyUnplaceCell(
                    design.getCell(name),
                    None,
                )
                moved_names.add(name)

        for pin in pins:
            logical.removePortInst(pin)
            new_logical.addPortInst(pin)
            pin.setParentNet(new_logical)

    netlist.resetParentNetMap()
    return {
        "targets": sorted(moved_names) + new_cells,
        "pin_cells": [],
        "clone_map": clones,
        "fanout_before": total,
        "split_factor": factors,
        "new_cells": new_cells,
    }


def rw_worker(job_path: Path) -> int:
    job = json.loads(job_path.read_text())
    result_file = Path(job["result_file"])
    baseline, observed = None, None
    try:
        classes = start_rapidwright()
        design = read_rw(
            classes,
            Path(job["input_dcp"]),
            Path(job["input_edif"]),
        )
        if job["kind"] == "manifest":
            manifest = logical_manifest(design)
            atomic_json(
                Path(job["manifest_file"]),
                manifest,
            )
            result = {
                "ok": True,
                "nonce": job["nonce"],
                "part": str(design.getPartName()),
                "manifest_sha256": sha256_file(
                    Path(job["manifest_file"])
                ),
            }
        else:
            baseline = json.loads(
                Path(job["manifest_file"]).read_text()
            )
            if (
                sha256_file(Path(job["manifest_file"]))
                != job["manifest_sha256"]
            ):
                raise EDAError("Reference manifest changed")

            observed = logical_manifest(design)
            source_proof = verify_manifests(
                baseline,
                observed,
                job.get("clone_map", {}),
            )
            if job["kind"] == "verify":
                proof = source_proof
                result = {
                    "ok": True,
                    "nonce": job["nonce"],
                    "proof": proof,
                    "dcp_sha256": validate_dcp(
                        Path(job["input_dcp"])
                    ),
                    "edif_sha256": sha256_file(
                        Path(job["input_edif"])
                    ),
                }
            else:
                proposal_only = bool(job.get("proposal_only", False))
                if proposal_only and job["play"]["action"] not in PLAYS[:3]:
                    raise EDAError(
                        "Native checkpoint replay supports physical plays only; "
                        "HIGH_FANOUT_SPLIT requires a native logical ECO implementation"
                    )
                functions = dict(zip(
                    PLAYS,
                    (
                        rw_ruin,
                        rw_pblock,
                        rw_shift,
                        rw_fanout,
                    ),
                ))
                action = functions[
                    job["play"]["action"]
                ](
                    design,
                    classes,
                    job,
                )
                observed = logical_manifest(design)
                proof = verify_manifests(
                    baseline,
                    observed,
                    action["clone_map"],
                )
                if proposal_only:
                    if action["clone_map"] != job.get("clone_map", {}):
                        raise EDAError("A native physical proposal changed logical clone state")
                    # RapidWright computes the legal proposal but does NOT
                    # serialize a reduced EDIF netlist over native IP payloads.
                    atomic_json(result_file, {
                        "ok": True,
                        "nonce": job["nonce"],
                        "action": action,
                        "proof": proof,
                        "transport": "native_vivado_replay",
                        "source_dcp_sha256": validate_dcp(Path(job["input_dcp"])),
                    })
                    return 0
                output = Path(job["output_dcp"])

                # A private staging file can never overwrite the bank.
                stage = output.with_name(
                    output.stem + ".staging.dcp"
                )
                design.writeCheckpoint(str(stage))
                validate_dcp(stage)
                os.replace(stage, output)
                fsync_dir(output.parent)
                design.getNetlist().exportEDIF(
                    str(Path(job["output_edif"]))
                )
                result = {
                    "ok": True,
                    "nonce": job["nonce"],
                    "action": action,
                    "proof": proof,
                }

        atomic_json(result_file, result)
        return 0
    except Exception as exc:
        evidence_file = None
        if baseline is not None and observed is not None:
            try:
                evidence_file = job_path.parent / "verification_failure.json"
                atomic_json(evidence_file, {
                    "error": str(exc),
                    "nonce": job.get("nonce"),
                    **manifest_difference(baseline, observed),
                })
                print("Manifest comparison evidence: " + str(evidence_file), file=sys.stderr)
            except Exception as diagnostic_exc:
                print("Could not save comparison evidence: " + str(diagnostic_exc), file=sys.stderr)
        atomic_json(result_file, {
            "ok": False,
            "nonce": job.get("nonce"),
            "error": str(exc),
            "traceback": traceback.format_exc(),
            "comparison_evidence": str(evidence_file) if evidence_file else None,
        })
        traceback.print_exc()
        return 1


@dataclasses.dataclass
class Candidate:
    dcp: Path
    edif: Path
    metrics: dict
    clone_map: dict
    proof: dict
    sha256: str
    label: str
    frequency_mhz: float | None = None


class Bank:
    def __init__(
        self,
        root: Path,
        output: Path,
        budget: Budget,
    ):
        self.directory = root / "bank"
        self.directory.mkdir()
        self.output = output
        self.budget = budget
        self.best: Candidate | None = None
        self.generations = 0

    def commit(self, candidate: Candidate) -> Candidate:
        if (
            gate_reasons(candidate.metrics)
            or candidate.proof.get("ok") is not True
        ):
            raise EDAError("Bank received an unverified state")
        if (
            candidate.frequency_mhz is not None
            and gate_reasons(
                candidate.metrics,
                clean_setup=True,
            )
        ):
            raise EDAError(
                "Frequency certificate requires clean setup timing"
            )
        if (
            validate_dcp(candidate.dcp)
            != candidate.sha256
        ):
            raise EDAError(
                "Candidate checkpoint changed after verification"
            )

        self.generations += 1
        stage = self.directory / (
            ".stage-" + uuid.uuid4().hex
        )
        stage.mkdir()
        final = self.directory / (
            f"generation-{self.generations:04d}"
        )
        metadata = {
            "version": VERSION,
            "label": candidate.label,
            "sha256": candidate.sha256,
            "clone_map": candidate.clone_map,
            "proof": candidate.proof,
            "frequency_mhz": candidate.frequency_mhz,
            "metrics": candidate.metrics,
        }
        try:
            atomic_copy(
                candidate.dcp,
                stage / "design.dcp",
                dcp=True,
            )
            atomic_copy(
                candidate.edif,
                stage / "design.edf",
            )
            atomic_json(stage / "metadata.json", metadata)
            os.rename(stage, final)
            fsync_dir(self.directory)
            atomic_json(
                self.directory / "current.json",
                {
                    "generation": final.name,
                    "sha256": candidate.sha256,
                },
            )
            atomic_copy(
                final / "design.dcp",
                self.output,
                dcp=True,
            )
            self.best = dataclasses.replace(
                candidate,
                dcp=final / "design.dcp",
                edif=final / "design.edf",
            )
            self.budget.published.set()
            atomic_json(
                self.output.with_suffix(".metrics.json"),
                metadata,
            )
        finally:
            if stage.exists():
                shutil.rmtree(stage)

        LOG.info(
            "BANK %s: WNS %.4f ns, WHS %.4f ns%s",
            candidate.label,
            candidate.metrics["wns"],
            candidate.metrics["whs"],
            (
                f", verified {candidate.frequency_mhz:.3f} MHz"
                if candidate.frequency_mhz else ""
            ),
        )
        return self.best


class Replay:
    def __init__(self, path: Path):
        self.path = path
        self.records: list[dict] = []
        if path.exists():
            for line in path.read_text().splitlines():
                try:
                    self.records.append(json.loads(line))
                except json.JSONDecodeError:
                    # A crash may leave the last append incomplete.
                    LOG.warning(
                        "Ignoring an incomplete experience record"
                    )
        self.attempted = {
            r["key"] for r in self.records
            if "key" in r
        }

    @staticmethod
    def key(
        source: Candidate,
        period: float,
        play: dict,
    ) -> str:
        play = {
            k: v for k, v in play.items()
            if k not in ("id", "score", "movable_names")
        }
        return hashlib.sha256(
            canonical({
                "source": source.sha256,
                "period": period,
                "play": play,
            }).encode()
        ).hexdigest()

    def note(self, key: str, **data: Any) -> None:
        record = {"key": key, **data}
        append_event(self.path, record)
        self.records.append(record)
        self.attempted.add(key)


def build_pool(
    source: Candidate,
    max_cells: int,
) -> list[dict]:
    m = source.metrics
    byname = {
        c["name"]: c for c in m["cells"]
    }
    movable = {
        n for n, c in byname.items()
        if c["movable"]
    }
    pool = []
    paths = sorted(
        m["paths"],
        key=lambda p: (
            -p["slr_transitions"],
            -p["bbox_distance_tiles"],
            p["index"],
        ),
    )
    for path in paths[:3]:
        cells = [
            byname[n]
            for n in path["cells"]
            if n in movable
            and re.fullmatch(
                r"(?:LUT[1-6]|FD(?:RE|SE|CE|PE))",
                byname[n]["ref"],
            )
        ]
        if cells:
            cx = sum(
                c["x"] for c in cells
            ) / len(cells)
            cy = sum(
                c["y"] for c in cells
            ) / len(cells)
            ordered = sorted(
                cells,
                key=lambda c: (
                    -abs(c["x"] - cx)
                    - abs(c["y"] - cy),
                    c["name"],
                ),
            )
            for fraction in (0.15, 0.30):
                count = min(
                    128,
                    max(
                        1,
                        math.ceil(len(cells) * fraction),
                    ),
                )
                names = sorted(
                    c["name"] for c in ordered[:count]
                )
                pool.append({
                    "action": PLAYS[0],
                    "targets": names,
                    "score": (
                        20 + path["bbox_distance_tiles"] / 10
                    ),
                    "fraction": fraction,
                })

        for name in path["cells"][:12]:
            module = name.rpartition("/")[0]
            if not module:
                continue
            scope = [
                c for n, c in byname.items()
                if (
                    n.startswith(module + "/")
                    and c["ref"] not in ("GND", "VCC")
                )
            ]
            if (
                2 <= len(scope) <= max_cells
                and all(c["movable"] for c in scope)
            ):
                pool.append({
                    "action": PLAYS[1],
                    "module": module,
                    "targets": sorted(
                        c["name"] for c in scope
                    ),
                    "fill": 0.65,
                    "score": (
                        30
                        + 100 * path["slr_transitions"]
                        + path["bbox_distance_tiles"] / 20
                    ),
                })

    for c in sorted(
        m["cells"],
        key=lambda c: c["name"],
    ):
        if c["movable"] and re.search("DSP|URAM", c["ref"]):
            pool.append({
                "action": PLAYS[2],
                "targets": [c["name"]],
                "max_distance": 96,
                "movable_names": sorted(movable),
                "score": (
                    15 + max(
                        (
                            r["placed_cells"]
                            for r in m["hard_column_occupancy"]
                        ),
                        default=0,
                    ) / 10
                ),
            })
            if sum(
                p["action"] == PLAYS[2]
                for p in pool
            ) >= 3:
                break

    for net in sorted(
        m["fanout"],
        key=lambda n: (
            -int(n["critical"]),
            -n["fanout"],
            n["net"],
        ),
    )[:8]:
        if (
            not net["is_clock"]
            and re.fullmatch(
                r"LUT[1-6]",
                net["driver_ref"],
            )
            and net["driver"] in movable
            and net["driver"] not in source.clone_map
        ):
            pool.append({
                "action": PLAYS[3],
                "net": net["net"],
                "targets": [net["driver"]],
                "split_factor": min(
                    8,
                    max(
                        2,
                        math.ceil(net["fanout"] / 100),
                    ),
                ),
                "movable_names": sorted(movable),
                "score": (
                    25
                    + 50 * net["critical"]
                    + math.log2(net["fanout"])
                ),
            })

    unique = {}
    for p in pool:
        key = canonical({
            k: v for k, v in p.items()
            if k != "score"
        })
        unique.setdefault(key, p)

    result = sorted(
        unique.values(),
        key=lambda p: (
            -p["score"],
            p["action"],
            canonical(p["targets"]),
        ),
    )[:24]
    for i, p in enumerate(result):
        p["id"] = f"P{i:02d}-{p['action']}"
    return result


class DecisionEngine:
    def __init__(
        self,
        args: argparse.Namespace,
        root: Path,
        budget: Budget,
    ):
        self.args = args
        self.root = root
        self.budget = budget
        self.client = None
        self.key = (
            os.getenv("EDA_API_KEY")
            or os.getenv("OPENROUTER_API_KEY")
            or os.getenv("OPENAI_API_KEY")
            or os.getenv("GEMINI_API_KEY")
        )
        self.enabled = (
            args.policy == "llm"
            or (
                args.policy == "auto"
                and bool(args.model and self.key)
            )
        )
        if self.enabled:
            if not args.model or not self.key:
                raise EDAError(
                    "LLM policy requires --model "
                    "(or EDA_MODEL) and an API key "
                    "environment variable"
                )
            from openai import AsyncOpenAI

            url = args.base_url or (
                "https://openrouter.ai/api/v1"
                if os.getenv("OPENROUTER_API_KEY")
                else None
            )
            self.client = AsyncOpenAI(
                api_key=self.key,
                base_url=url,
                max_retries=1,
            )
            self.prompt = args.system_prompt.read_text()
        else:
            LOG.info(
                "Using the deterministic telemetry policy; "
                "specify --policy llm and --model "
                "for LLM decisions"
            )

    async def choose(
        self,
        source: Candidate,
        pool: list[dict],
        replay: Replay,
    ) -> dict:
        if not self.enabled:
            return pool[0]
        compact = {
            k: v for k, v in source.metrics.items()
            if k not in ("cells", "paths", "fanout", "clocks")
        }
        options = [
            {
                k: v for k, v in p.items()
                if k not in ("movable_names", "targets")
            } | {
                "target_count": len(p["targets"]),
                "target_examples": p["targets"][:8],
            }
            for p in pool
        ]
        messages = [
            {
                "role": "system",
                "content": self.prompt,
            },
            {
                "role": "user",
                "content": canonical({
                    "telemetry": compact,
                    "eligible_candidates": options,
                    "experience": replay.records[-12:],
                    "remaining_seconds": round(
                        self.budget.remaining()
                    ),
                }),
            },
        ]
        try:
            response = await asyncio.wait_for(
                self.client.chat.completions.create(
                    model=self.args.model,
                    messages=messages,
                    temperature=0,
                    response_format={"type": "json_object"},
                    max_tokens=600,
                ),
                self.budget.timeout(90),
            )
            text = response.choices[0].message.content or ""
            parsed = json.loads(text)
            if (
                set(parsed) != {"candidate_id", "reason"}
                or not isinstance(parsed["reason"], str)
            ):
                raise EDAError(
                    "Decision must have exactly "
                    "candidate_id and reason"
                )
            match = next(
                (
                    p for p in pool
                    if p["id"] == parsed["candidate_id"]
                ),
                None,
            )
            if match is None:
                raise EDAError(
                    "LLM selected a candidate "
                    "outside the eligible action pool"
                )
            append_event(
                self.root / "decisions.jsonl",
                {
                    "decision": parsed,
                    "model": self.args.model,
                    "usage": (
                        response.usage.model_dump()
                        if response.usage else None
                    ),
                },
            )
            return match
        except (Exception,) as exc:
            LOG.warning(
                "LLM decision rejected (%s); "
                "using deterministic candidate %s",
                exc,
                pool[0]["id"],
            )
            append_event(
                self.root / "decisions.jsonl",
                {
                    "fallback": pool[0]["id"],
                    "error": str(exc),
                },
            )
            return pool[0]

    async def close(self) -> None:
        if self.client is not None:
            await self.client.close()


class Optimizer:
    def __init__(
        self,
        args: argparse.Namespace,
        root: Path,
        budget: Budget,
    ):
        self.args = args
        self.root = root
        self.budget = budget
        self.hub = MCPHub(
            root,
            budget,
            args.workers,
            args.mcp_config,
        )
        self.bank = Bank(root, args.output, budget)
        self.replay = Replay(
            args.memory or root / "experience.jsonl"
        )
        self.policy = DecisionEngine(args, root, budget)
        self.manifest_file = root / "original-manifest.json"
        self.manifest_sha = ""
        self.timing_file = root / "original-timing.xdc"
        self.timing_sha = ""
        self.target = args.clock or ""
        self.initial: Candidate | None = None
        self.native_checkpoint_replay = False
        self.steps = []
        self.sweep_bounds = None
        self.action_attempts = 0
        self.candidates_verified = 0
        self.candidates_failed = 0
        self.candidates_accepted = 0

    def directory(self, label: str) -> tuple[Path, str]:
        nonce = uuid.uuid4().hex
        directory = self.root / (
            f"{label}-{nonce[:12]}"
        )
        directory.mkdir()
        return directory, nonce

    @staticmethod
    def _vivado_log_tail(
        path: Path,
        *,
        max_bytes: int = 65536,
        max_lines: int = 120,
    ) -> str:
        """Read bounded diagnostic output without running any command."""
        try:
            with path.open("rb") as handle:
                handle.seek(0, os.SEEK_END)
                size = handle.tell()
                offset = max(0, size - max_bytes)
                handle.seek(offset)
                data = handle.read(max_bytes)

            text = data.decode("utf-8", errors="replace")

            # Discard a potentially partial first line.
            if offset:
                text = text.partition("\n")[2]

            return "\n".join(text.splitlines()[-max_lines:]).strip()

        except OSError as exc:
            return f"Could not read {path}: {exc}"

    def wrap_tcl(
        self,
        directory: Path,
        body: str,
    ) -> Path:
        script = directory / "run.tcl"
        failure_file = directory / "vivado_failure.txt"

        # The existing tcl_word() handles literal Tcl argument quoting.
        diagnostic_header = (
            "set eda_failure_file "
            + tcl_word(failure_file)
            + "\n"
        )

        # Keep thread configuration inside the catch block so configuration
        # failures receive the same diagnostics as checkpoint/report failures.
        protected_body = (
            "set_param general.maxThreads "
            + str(self.args.threads)
            + "\n"
            + body
            + "\n"
        )

        diagnostic_handler = r'''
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
'''

        atomic_text(
            script,
            TCL_COMMON
            + "\n"
            + diagnostic_header
            + "if {[catch {\n"
            + protected_body
            + "} eda_error eda_options]} {\n"
            + diagnostic_handler
            + "}\nexit 0\n",
        )

        return script

    async def vivado(
        self,
        directory: Path,
        body: str,
    ) -> None:
        script = self.wrap_tcl(directory, body)
        process_log = directory / "process.log"

        timeout = self.budget.timeout(
            self.args.tool_timeout
        )

        try:
            call_task = asyncio.create_task(self.hub.call(
                "vivado",
                "run_tcl_file",
                {
                    "tcl_file": str(script),
                    "log_file": str(process_log),
                    "timeout_seconds": max(0.1, timeout - 1),
                },
                timeout,
            ))
            try:
                while not call_task.done():
                    done, _ = await asyncio.wait({call_task}, timeout=30.0)
                    if not done:
                        LOG.info("Vivado is still running; progress log: %s", process_log)
                await call_task
            finally:
                if not call_task.done():
                    call_task.cancel()
                    await asyncio.gather(call_task, return_exceptions=True)

        except Exception as exc:
            sections = [
                f"Vivado stage failed: {exc}",
                f"Generated Tcl: {script}",
                f"Stage directory: {directory}",
            ]

            diagnostic_paths = [
                directory / "vivado_failure.txt",
                process_log,
                process_log.with_suffix(".vivado.log"),
            ]

            found_diagnostics = False

            for diagnostic_path in diagnostic_paths:
                if not diagnostic_path.is_file():
                    continue

                details = self._vivado_log_tail(diagnostic_path)
                if not details:
                    continue

                found_diagnostics = True
                sections.append(
                    f"\n--- {diagnostic_path.name} ---\n{details}"
                )

            if not found_diagnostics:
                sections.append(
                    "No local Vivado diagnostic logs were available. "
                    "The MCP error above is the available failure evidence."
                )

            message = "\n".join(sections)

            # Surface the actual Vivado/Tcl output in the pipeline terminal.
            LOG.error("%s", message)

            # Preserve failure behavior and all existing verification gates.
            raise EDAError(message) from exc

    def check_evidence(
        self,
        m: dict,
        reference: dict | None = None,
    ) -> None:
        reasons = gate_reasons(
            m,
            reference,
            hold_tolerance=self.args.hold_tolerance,
        )
        if reasons:
            LOG.error(
                "Verification failed: %s; WNS=%s ns; WHS=%s ns; THS=%s ns",
                "; ".join(reasons),
                m.get("wns"),
                m.get("whs"),
                m.get("ths"),
            )
            raise EDAError(
                "Verification gate rejected: "
                + "; ".join(reasons)
            )

    async def rw_job(
        self,
        directory: Path,
        kind: str,
        source: Candidate | None,
        **extra: Any,
    ) -> dict:
        nonce = uuid.uuid4().hex
        job = {
            "kind": kind,
            "nonce": nonce,
            "result_file": str(
                directory / f"{kind}-result.json"
            ),
            "manifest_file": str(self.manifest_file),
            "manifest_sha256": self.manifest_sha,
            **extra,
        }
        if source is not None:
            job.update({
                "input_dcp": str(source.dcp),
                "input_edif": str(source.edif),
                "clone_map": source.clone_map,
            })
        job_file = directory / f"{kind}-job.json"
        atomic_json(job_file, job)
        timeout = self.budget.timeout(
            self.args.tool_timeout
        )
        role, name = (
            ("custom", "verify_candidate")
            if kind == "verify"
            else ("rapidwright", "apply_play")
        )
        try:
            return await self.hub.call(
                role,
                name,
                {
                    "job_file": str(job_file),
                    "timeout_seconds": max(0.1, timeout - 1),
                },
                timeout,
            )
        except Exception as exc:
            sections = [
                f"{kind} worker failed: {exc}",
                f"Job: {job_file}",
            ]
            for path in (
                Path(job["result_file"]),
                directory / "verification_failure.json",
                job_file.with_suffix(".worker.log"),
            ):
                if path.is_file():
                    details = self._vivado_log_tail(path, max_bytes=32768, max_lines=100)
                    if details:
                        sections.append(f"\n--- {path.name} ---\n{details}")
            message = "\n".join(sections)
            LOG.error("%s", message)
            raise EDAError(message) from exc

    async def baseline(self) -> Candidate:
        LOG.info(
            "Assessing baseline %s; hold repair %s",
            self.args.input,
            "disabled" if self.args.check_only or self.args.no_baseline_hold_repair
            else "enabled (one attempt)",
        )
        directory, nonce = self.directory("baseline")
        source = directory / "design.dcp"
        edif = directory / "design.edf"
        target = tcl_word(self.target)
        body = (
            f"open_checkpoint {tcl_word(self.args.input)}\n"
            "eda_assert_complete_netlist\n"
            f"set target {target}\n"
        )
        body += (
            'if {$target eq ""} {\n'
            "set primary {}\n"
            "foreach c [get_clocks] {"
            "if {![get_property IS_GENERATED $c]} {"
            "lappend primary [get_property NAME $c]"
            "}}\n"
        )
        body += (
            "if {[llength $primary] != 1} {"
            'error "Specify --clock for a design '
            'with multiple primary clocks"}\n'
            "set target [lindex $primary 0]\n}\n"
        )
        LOG.info("Baseline reports and Vivado progress will be saved in %s", directory)
        body += (
            "write_xdc -force -type timing "
            f"{tcl_word(directory / 'input-timing.xdc')}\n"
            f"eda_hold_diagnostics {tcl_word(directory)} original\n"
        )
        # This is an explicitly selected benchmark environment assumption,
        # never an automatic relaxation in response to negative slack.
        model_min = self.args.benchmark_input_min_ns
        if model_min is not None:
            LOG.warning(
                "Explicit benchmark input minimum arrival = %.12g ns. "
                "This changes the interface timing model; it is not a "
                "physical optimization or a board timing measurement.",
                model_min,
            )
            body += (
                "set model_clock [get_clocks -quiet $target]\n"
                "if {[llength [get_clocks -quiet]] != 1 || "
                "[llength $model_clock] != 1 || "
                "[get_property IS_GENERATED $model_clock]} {"
                'error "Benchmark input model requires exactly one primary clock"}\n'
                "set model_source [get_ports -quiet "
                "[get_property SOURCE_PINS $model_clock]]\n"
                "if {[llength $model_source] != 1} {"
                'error "Benchmark input model requires one primary clock input port"}\n'
                "set model_inputs {}\n"
                "foreach port [all_inputs] {\n"
                "    if {[get_property NAME $port] ne "
                "[get_property NAME $model_source]} {lappend model_inputs $port}\n"
                "}\n"
                "if {[llength $model_inputs] == 0} {"
                'error "No nonclock inputs found for benchmark input model"}\n'
                "set_input_delay -clock $model_clock -min "
                f"{model_min:.12g} $model_inputs\n"
                # The explicitly selected benchmark retains the existing
                # maximum input delays and all output constraints.
                "set model_check [check_timing -override_defaults "
                "{partial_input_delay partial_output_delay} -verbose -return_string]\n"
                "foreach category {partial_input_delay partial_output_delay} {\n"
                '    set pattern [format {checking\\s+%s\\s*\\(([0-9]+)\\)} $category]\n'
                "    if {![regexp -nocase $pattern $model_check unused count] || $count != 0} {\n"
                '        error "Benchmark input model requires complete min/max interface constraints: $category"\n'
                "    }\n}\n"
            )
        # Normalize a hold-failing baseline once, before establishing its
        # logical manifest and committing it to the candidate bank. The input
        # checkpoint on disk is unchanged. Only an explicitly selected
        # benchmark model may alter interface timing assumptions.
        # Check-only mode never performs physical repair.
        if not self.args.check_only and not self.args.no_baseline_hold_repair:
            body += (
                "set baseline_hold_paths [get_timing_paths "
                "-quiet -delay_type min -slack_lesser_than 0 "
                "-max_paths 1]\n"
                "if {[llength $baseline_hold_paths] > 0} {\n"
                '    puts "Baseline has hold violations; attempting repair"\n'
                "    route_design -unroute\n"
                "    phys_opt_design -directive ExploreWithAggressiveHoldFix\n"
                "    route_design -directive Explore\n"
                "}\n"
            )
        body += f"eda_hold_diagnostics {tcl_word(directory)} final\n"
        body += (
            "write_xdc -force -type timing "
            f"{tcl_word(self.timing_file)}\n"
        )
        body += (
            f"eda_collect {tcl_word(directory)} "
            f"{tcl_word(nonce)} $target "
            f"{self.args.paths}\n"
        )
        body += (
            f"write_checkpoint -force {tcl_word(source)}\n"
            f"write_edif -force {tcl_word(edif)}\n"
        )
        await self.vivado(directory, body)
        m = parse_telemetry(directory, nonce)
        diagnosis = {}
        for phase in ("original", "final"):
            evidence = (directory / f"hold_{phase}.txt").read_text()
            if not evidence.startswith("BEGIN\n") or not evidence.endswith("END\n"):
                raise EDAError("Incomplete hold diagnostics: " + phase)
            values = dict(
                line.split("=", 1) for line in evidence.splitlines() if "=" in line
            )
            entry = {}
            for key in ("total_paths", "input_paths", "output_paths", "register_paths", "truncated"):
                if not re.fullmatch(r"\d+", values.get(key, "")):
                    raise EDAError("Missing hold diagnostic integer: " + key)
                entry[key] = int(values[key])
            worst = values.get("internal_worst_slack", "MISSING")
            entry["internal_worst_slack"] = None if worst == "NA" else finite(worst, "internal hold slack")
            diagnosis[phase] = entry
            LOG.info(
                "Hold diagnosis (%s): input paths=%s; output paths=%s; "
                "register paths=%s; worst register hold=%s ns; truncated=%s",
                phase, entry["input_paths"], entry["output_paths"],
                entry["register_paths"], entry["internal_worst_slack"],
                entry["truncated"],
            )
        m["hold_diagnostics"] = diagnosis
        atomic_json(directory / "hold_diagnostics.json", diagnosis)
        atomic_json(self.root / "interface-model.json", {
            "input_checkpoint": str(self.args.input),
            "benchmark_input_min_ns": model_min,
            "model_changed": model_min is not None,
            "original_timing_xdc": str(directory / "input-timing.xdc"),
            "optimization_timing_xdc": str(self.timing_file),
            "description": "Explicit benchmark input-minimum override" if model_min is not None
                           else "Original checkpoint timing constraints",
        })
        final_hold = diagnosis["final"]
        if (
            m["hold_failing"] > 0
            and not final_hold["truncated"]
            and final_hold["input_paths"] == final_hold["total_paths"] == m["hold_failing"]
            and final_hold["output_paths"] == final_hold["register_paths"] == 0
        ):
            LOG.error(
                "All reported hold failures originate at inputs. "
                "Review the external minimum arrival and OOC clock model; "
                "repeating routing may not fix these boundary paths. "
                "For an explicitly defined benchmark only, "
                "--benchmark-input-min-ns VALUE selects its minimum arrival. "
                "Original and final hold reports: %s", directory,
            )
        LOG.info(
            "Baseline evidence: WNS=%s ns; WHS=%s ns; "
            "hold_failing=%s; unconstrained_endpoints=%s; blocking_DRC=%s; "
            "reports=%s",
            m.get("wns"), m.get("whs"), m.get("hold_failing"),
            m.get("unconstrained_endpoints"), m.get("drc_violations"),
            directory,
        )
        self.check_evidence(m)
        self.native_checkpoint_replay = checkpoint_has_native_netlist(source)
        m["checkpoint_transport"] = (
            "native_vivado_replay" if self.native_checkpoint_replay
            else "rapidwright_dcp"
        )
        if self.native_checkpoint_replay:
            LOG.info(
                "Native binary netlist detected: RapidWright will propose "
                "physical actions; Vivado will apply them to the complete source DCP."
            )
            if PLAYS[3] in self.args.plays:
                LOG.warning(
                    "HIGH_FANOUT_SPLIT is excluded for native binary netlists: "
                    "logical cloning cannot be replayed by this physical-only backend."
                )
            if not self.args.check_only and not any(p in PLAYS[:3] for p in self.args.plays):
                raise EDAError("Native checkpoint replay requires at least one physical play")
        self.target = m["target_clock"]
        self.timing_sha = sha256_file(self.timing_file)
        c = Candidate(
            source,
            edif,
            m,
            {},
            {},
            validate_dcp(source),
            "baseline",
        )
        result = await self.rw_job(
            directory,
            "manifest",
            c,
        )
        self.manifest_sha = result["manifest_sha256"]

        # Independently verify the serialized baseline.
        c = await self.reopen_and_verify(c, m)
        self.initial = c
        return self.bank.commit(c)

    def constraint_tcl(self, period: float) -> str:
        if (
            sha256_file(self.timing_file)
            != self.timing_sha
        ):
            raise EDAError(
                "Original timing constraints changed during the run"
            )
        return (
            "reset_timing\n"
            f"read_xdc {tcl_word(self.timing_file)}\n"
            f"eda_clock {tcl_word(self.target)} "
            f"{period:.12f}\n"
        )

    async def reopen_and_verify(
        self,
        c: Candidate,
        reference: dict,
    ) -> Candidate:
        directory, nonce = self.directory("serialized-gate")
        body = f"open_checkpoint {tcl_word(c.dcp)}\n"
        body += (
            f"eda_collect {tcl_word(directory)} "
            f"{tcl_word(nonce)} "
            f"{tcl_word(self.target)} "
            f"{self.args.paths}\n"
        )
        await self.vivado(directory, body)
        measured = parse_telemetry(directory, nonce)
        measured["checkpoint_transport"] = (
            "native_vivado_replay" if self.native_checkpoint_replay
            else "rapidwright_dcp"
        )
        self.check_evidence(measured, reference)
        check_serialized_timing(
            self.initial.metrics if self.initial else reference,
            c.metrics,
            measured,
            self.target,
        )
        proof = await self.rw_job(
            directory,
            "verify",
            c,
        )
        if proof["dcp_sha256"] != c.sha256:
            raise EDAError(
                "Checkpoint changed during the serialized gate"
            )
        if self.native_checkpoint_replay:
            proof["proof"]["checkpoint_transport"] = "native_vivado_replay"
            proof["proof"]["opaque_ip_preservation"] = (
                "Original native source opened in Vivado; physical-only "
                "commands applied; no EDIF replacement; serialized checkpoint "
                "reopened with no unresolved black boxes"
            )
        return dataclasses.replace(
            c,
            metrics=measured,
            proof=proof["proof"],
        )

    async def retime(
        self,
        source: Candidate,
        period: float,
    ) -> Candidate:
        period = requested_clock_period_ns(period)
        directory, nonce = self.directory("retime")
        output = directory / "design.dcp"
        edif = directory / "design.edf"
        body = (
            f"open_checkpoint {tcl_word(source.dcp)}\n"
            + self.constraint_tcl(period)
        )
        body += (
            f"eda_collect {tcl_word(directory)} "
            f"{tcl_word(nonce)} "
            f"{tcl_word(self.target)} "
            f"{self.args.paths}\n"
        )
        body += (
            f"write_checkpoint -force {tcl_word(output)}\n"
            f"write_edif -force {tcl_word(edif)}\n"
        )
        await self.vivado(directory, body)
        m = parse_telemetry(directory, nonce)
        self.check_evidence(m, self.initial.metrics)
        require_clock_period(m["target_period_ns"], period, "Sweep retime")
        c = Candidate(
            output,
            edif,
            m,
            source.clone_map,
            {},
            validate_dcp(output),
            f"retime-{1000 / period:.3f}",
        )
        return await self.reopen_and_verify(
            c,
            self.initial.metrics,
        )

    async def attempt(
        self,
        source: Candidate,
        period: float,
        play: dict,
        pressure: float,
    ) -> Candidate:
        period = requested_clock_period_ns(period)
        directory, nonce = self.directory(
            play["action"].lower()
        )
        raw = directory / "raw.dcp"
        raw_edif = directory / "raw.edf"
        native_replay = self.native_checkpoint_replay
        if native_replay and play["action"] not in PLAYS[:3]:
            raise EDAError("This logical play cannot preserve a native binary netlist")
        result = await self.rw_job(
            directory,
            "action",
            source,
            play=play,
            output_dcp=str(raw),
            output_edif=str(raw_edif),
            proposal_only=native_replay,
        )
        action = result["action"]
        if native_replay:
            if result.get("transport") != "native_vivado_replay":
                raise EDAError("RapidWright backend did not honor native proposal-only transport")
            if result.get("source_dcp_sha256") != source.sha256 or validate_dcp(source.dcp) != source.sha256:
                raise EDAError("Native physical proposal does not match the verified source DCP")
            if action.get("clone_map") != source.clone_map:
                raise EDAError("Native physical replay cannot change logical clone state")
            LOG.info("Applying %s inside the original native Vivado checkpoint", play["action"])
        else:
            validate_dcp(raw)
        output = directory / "design.dcp"
        edif = directory / "design.edf"
        body = (
            f"open_checkpoint {tcl_word(source.dcp if native_replay else raw)}\n"
            "eda_assert_complete_netlist\n"
            + self.constraint_tcl(period)
        )
        if pressure > 0:
            overlay = directory / "pressure.xdc"
            atomic_text(
                overlay,
                pressure_xdc(
                    self.timing_file.read_text(),
                    self.target,
                    pressure,
                ),
            )
            body += f"read_xdc {tcl_word(overlay)}\n"

        if native_replay:
            body += f"eda_native_release {tcl_list(action['targets'])}\n"
            if play["action"] == PLAYS[2]:
                for move in action["moves"]:
                    # Constrain the complete DSP/URAM site's members together.
                    # Let Vivado assign compatible BELs during placement rather
                    # than assigning each expanded DSP subcell's BEL in turn.
                    body += (
                        f"foreach name {tcl_list(move['cells'])} {{\n"
                        "    set moving_cell [eda_cell $name]\n"
                        f"    set_property LOC {tcl_word(move['new_site'])} $moving_cell\n"
                        "    set_property IS_LOC_FIXED true $moving_cell\n"
                        "}\n"
                    )

        if play["action"] == PLAYS[1]:
            pb = "eda_" + nonce[:12]
            body += (
                f"set pb [create_pblock {tcl_word(pb)}]\n"
            )
            body += (
                "resize_pblock $pb -add "
                f"{tcl_list(action['ranges'])}\n"
            )
            body += (
                "set_property IS_SOFT false $pb\n"
                "set selected {}\n"
            )
            body += (
                f"foreach name {tcl_list(action['targets'])} "
                "{lappend selected [eda_cell $name]}\n"
            )
            body += "add_cells_to_pblock $pb $selected\n"

        body += (
            f"eda_local_place {tcl_list(action['targets'])} "
            f"{tcl_list(action['pin_cells'])}\n"
        )
        body += (
            f"route_design -directive "
            f"{self.args.route_directive}\n"
        )

        # Exploration pressure never enters a frequency certificate.
        body += self.constraint_tcl(period)

        if play["action"] == PLAYS[1]:
            body += (
                f"foreach name {tcl_list(action['targets'])} "
                "{\n"
                "set slrs [get_slrs -of_objects [eda_cell $name]]\n"
            )
            body += (
                "if {[llength $slrs] != 1 || "
                f"[lindex $slrs 0] ne {tcl_word(action['slr'])}"
                '} {error "Confinement failed: $name"}\n}\n'
            )

        if play["action"] == PLAYS[2]:
            for move in action["moves"]:
                body += (
                    f"foreach name {tcl_list(move['cells'])} "
                    "{if {[get_property LOC [eda_cell $name]] ne "
                    f"{tcl_word(move['new_site'])}"
                    '} {error "Hard-block shift did not '
                    'survive placement"}}\n'
                )

        body += (
            f"eda_collect {tcl_word(directory)} "
            f"{tcl_word(nonce)} "
            f"{tcl_word(self.target)} "
            f"{self.args.paths}\n"
        )
        body += (
            f"write_checkpoint -force {tcl_word(output)}\n"
            f"write_edif -force {tcl_word(edif)}\n"
        )
        await self.vivado(directory, body)
        m = parse_telemetry(directory, nonce)
        self.check_evidence(m, source.metrics)
        self.check_evidence(m, self.initial.metrics)
        require_clock_period(m["target_period_ns"], period, "Physical candidate")
        c = Candidate(
            output,
            edif,
            m,
            action["clone_map"],
            {},
            validate_dcp(output),
            play["id"],
        )
        atomic_json(
            directory / "action-evidence.json",
            action,
        )
        return await self.reopen_and_verify(
            c,
            source.metrics,
        )

    @staticmethod
    def free_memory_gib() -> float:
        for line in Path("/proc/meminfo").read_text().splitlines():
            if line.startswith("MemAvailable:"):
                return int(line.split()[1]) / (1024 * 1024)
        return 0.0

    def improving(
        self,
        c: Candidate,
        best: Candidate,
    ) -> bool:
        if abs(
            c.metrics["target_period_ns"]
            - best.metrics["target_period_ns"]
        ) > 1e-6:
            raise EDAError(
                "WNS comparisons across different "
                "clock constraints are prohibited"
            )
        return not gate_reasons(
            c.metrics,
            best.metrics,
            hold_tolerance=self.args.hold_tolerance,
        ) and (
            c.metrics["wns"]
            > best.metrics["wns"] + self.args.min_improvement
            and c.metrics["tns"]
            >= best.metrics["tns"] - 0.001
        )

    async def explore(
        self,
        source: Candidate,
        period: float,
        iterations: int,
        pressure: float,
        publish: bool,
    ) -> Candidate:
        best = source
        for iteration in range(iterations):
            if (
                self.budget.remaining()
                < self.args.min_action_seconds
            ):
                break
            pool = [
                p for p in build_pool(
                    best,
                    self.args.max_pblock_cells,
                )
                if p["action"] in self.args.plays
                and (not self.native_checkpoint_replay or p["action"] in PLAYS[:3])
                and self.replay.key(
                    best,
                    period,
                    p,
                ) not in self.replay.attempted
            ]
            if not pool:
                LOG.info(
                    "Eligible deterministic action pool exhausted"
                )
                break

            selected = await self.policy.choose(
                best,
                pool,
                self.replay,
            )
            plays = [selected]
            if self.args.workers > 1 and len(pool) > 1:
                if (
                    self.free_memory_gib()
                    >= self.args.aux_min_free_gib
                ):
                    plays.append(next(
                        p for p in pool
                        if p["id"] != selected["id"]
                    ))
                else:
                    LOG.info(
                        "Auxiliary candidate skipped: "
                        "free RAM is below %.1f GiB",
                        self.args.aux_min_free_gib,
                    )

            snapshot = best

            async def run_one(
                play: dict,
            ) -> tuple[dict, Candidate | None, str, float]:
                started = time.monotonic()
                self.action_attempts += 1
                try:
                    result = await self.attempt(
                        snapshot,
                        period,
                        play,
                        pressure,
                    )
                    self.candidates_verified += 1
                    return (
                        play,
                        result,
                        "",
                        time.monotonic() - started,
                    )
                except Exception as exc:
                    self.candidates_failed += 1
                    return (
                        play,
                        None,
                        str(exc),
                        time.monotonic() - started,
                    )

            tasks = [
                asyncio.create_task(run_one(play))
                for play in plays
            ]
            try:
                for completed in asyncio.as_completed(tasks):
                    play, c, error, duration = await completed
                    key = self.replay.key(
                        snapshot,
                        period,
                        play,
                    )
                    if (
                        c is not None
                        and self.improving(c, best)
                    ):
                        before = best.metrics["wns"]
                        best = (
                            self.bank.commit(c)
                            if publish else c
                        )
                        self.candidates_accepted += 1
                        self.replay.note(
                            key,
                            action=play["action"],
                            period_ns=period,
                            status="ACCEPTED",
                            before_wns=before,
                            after_wns=c.metrics["wns"],
                            after_tns=c.metrics["tns"],
                            after_whs=c.metrics["whs"],
                            after_ths=c.metrics["ths"],
                            seconds=duration,
                        )
                    else:
                        reason = error or (
                            "No strict WNS improvement "
                            "without TNS/hold degradation"
                        )
                        self.replay.note(
                            key,
                            action=play["action"],
                            period_ns=period,
                            status="REJECTED",
                            before_wns=snapshot.metrics["wns"],
                            after_wns=(
                                c.metrics["wns"]
                                if c else None
                            ),
                            before_tns=snapshot.metrics["tns"],
                            after_tns=(
                                c.metrics["tns"]
                                if c else None
                            ),
                            before_whs=snapshot.metrics["whs"],
                            after_whs=(
                                c.metrics["whs"]
                                if c else None
                            ),
                            reason=reason,
                            seconds=duration,
                        )
                        LOG.info(
                            "ROLLBACK %s: %s",
                            play["id"],
                            reason,
                        )
                        # Failed sessions never become authoritative.
                        # Next action reopens the immutable current best.
            finally:
                for task in tasks:
                    if not task.done():
                        task.cancel()
                await asyncio.gather(
                    *tasks,
                    return_exceptions=True,
                )
        return best

    async def sweep(self, source: Candidate) -> None:
        primary = next(
            c for c in source.metrics["clocks"]
            if c["name"] == self.target
        )
        if (
            primary["generated"].lower() in ("true", "1")
            or not primary["sources"]
        ):
            raise EDAError(
                "Fmax sweep requires a physical primary clock; "
                "specify its name with --clock"
            )

        original_frequency = (
            1000 / source.metrics["target_period_ns"]
        )
        start = (
            self.args.sweep_start_mhz
            or original_frequency
        )
        highest: Candidate | None = None
        first_failed: float | None = None
        trial = start
        last_timing_failure_mhz = None
        self.sweep_bounds = {"status": "running"}

        async def test(
            frequency: float,
            index: int,
        ) -> Candidate | None:
            nonlocal last_timing_failure_mhz
            period = requested_clock_period_ns(1000.0 / frequency)
            seed = highest or source
            actual_frequency = None
            try:
                c = await self.retime(seed, period)
                actual_period = finite(c.metrics["target_period_ns"], "measured sweep period")
                require_clock_period(actual_period, period, "Sweep trial")
                actual_frequency = 1000.0 / actual_period
                if gate_reasons(
                    c.metrics,
                    clean_setup=True,
                    setup_margin=self.args.setup_margin,
                ):
                    c = await self.explore(
                        c,
                        period,
                        self.args.sweep_iterations,
                        self.args.pressure_ns
                        + index * self.args.pressure_step_ns,
                        False,
                    )
                reasons = gate_reasons(
                    c.metrics,
                    self.initial.metrics,
                    clean_setup=True,
                    setup_margin=self.args.setup_margin,
                    hold_tolerance=self.args.hold_tolerance,
                )
                if reasons:
                    status = {
                        "mhz": actual_frequency,
                        "requested_mhz": frequency,
                        "requested_period_ns": period,
                        "measured_period_ns": actual_period,
                        "clean": False,
                        "wns": c.metrics["wns"],
                        "reason": "; ".join(reasons),
                    }
                    self.steps.append(status)
                    atomic_json(
                        self.root / "sweep.json",
                        self.steps,
                    )
                    LOG.info(
                        "SWEEP %.3f MHz rejected: %s",
                        actual_frequency,
                        status["reason"],
                    )
                    last_timing_failure_mhz = actual_frequency
                    return None

                # Frequency is actual STA-tested, never inferred from slack.
                c = dataclasses.replace(
                    c,
                    label=f"clean-{actual_frequency:.3f}MHz",
                    frequency_mhz=actual_frequency,
                )
                c = self.bank.commit(c)
                self.steps.append({
                    "mhz": actual_frequency,
                    "requested_mhz": frequency,
                    "requested_period_ns": period,
                    "measured_period_ns": actual_period,
                    "clean": True,
                    "wns": c.metrics["wns"],
                    "sha256": c.sha256,
                })
                atomic_json(
                    self.root / "sweep.json",
                    self.steps,
                )
                return c
            except BudgetExpired:
                raise
            except Exception as exc:
                # Tool/DRC/hold failure is not an Fmax boundary measurement.
                self.steps.append({
                    "mhz": actual_frequency,
                    "requested_mhz": frequency,
                    "requested_period_ns": period,
                    "clean": False,
                    "execution_error": str(exc),
                })
                atomic_json(
                    self.root / "sweep.json",
                    self.steps,
                )
                LOG.warning(
                    "SWEEP requested %.3f MHz failed verification: %s",
                    frequency,
                    exc,
                )
                self.sweep_bounds = {
                    "status": "verification_error",
                    "highest_clean_tested_mhz": highest.frequency_mhz if highest else None,
                    "failed_request_mhz": frequency,
                    "error": str(exc),
                }
                # An execution/constraint/proof failure supplies no failing
                # timing point. Stop rather than shrinking the Fmax interval.
                raise EDAError(
                    "Fmax sweep aborted on verification error; this is not a "
                    "timing boundary. The last verified checkpoint is preserved. "
                    + str(exc)
                ) from exc

        for index in range(self.args.sweep_steps):
            if (
                self.budget.remaining()
                < self.args.min_action_seconds
                or trial > self.args.sweep_max_mhz
            ):
                break
            c = await test(trial, index)
            if c is not None:
                highest = c
                trial += self.args.sweep_step_mhz
            elif highest is None:
                # Establish a measured passing point.
                trial *= 0.8
                if trial < self.args.sweep_min_mhz:
                    break
            else:
                first_failed = last_timing_failure_mhz
                break

        if highest is not None and first_failed is not None:
            low = highest.frequency_mhz
            high = first_failed
            for i in range(self.args.sweep_refine_steps):
                if (
                    high - low <= self.args.sweep_resolution_mhz
                    or self.budget.remaining()
                    < self.args.min_action_seconds
                ):
                    break
                mid = (low + high) / 2
                c = await test(
                    mid,
                    self.args.sweep_steps + i,
                )
                if c is None:
                    high = last_timing_failure_mhz
                else:
                    highest, low = c, c.frequency_mhz
                if high <= low:
                    raise EDAError("Inconsistent pass/fail measurements at the same clock-period grid point")
            first_failed = high

        if highest is None:
            LOG.warning(
                "No clean frequency was established; "
                "the verified original-constraint "
                "checkpoint remains exported"
            )
        passing = highest.frequency_mhz if highest else None
        width = first_failed - passing if passing is not None and first_failed is not None else None
        self.sweep_bounds = {
            "status": (
                "bracketed" if width is not None
                else "lower_bound_only" if passing is not None
                else "no_clean_frequency"
            ),
            "highest_clean_tested_mhz": passing,
            "lowest_failing_tested_mhz": first_failed,
            "bracket_width_mhz": width,
            "requested_resolution_mhz": self.args.sweep_resolution_mhz,
            "resolution_met": width is not None and width <= self.args.sweep_resolution_mhz,
        }
        atomic_json(self.root / "sweep_bounds.json", self.sweep_bounds)
        LOG.info("Fmax sweep evidence: %s", canonical(self.sweep_bounds))

    async def run(self) -> None:
        await self.hub.start()
        source = await self.baseline()
        if not self.args.check_only:
            source = await self.explore(
                source,
                source.metrics["target_period_ns"],
                self.args.max_iterations,
                self.args.pressure_ns,
                True,
            )
            if self.args.sweep:
                await self.sweep(source)
            if self.action_attempts and self.candidates_verified == 0:
                LOG.warning(
                    "No optimization candidate passed verification (%d failed). "
                    "The verified baseline remains exported; no improvement was achieved. "
                    "See worker diagnostics above and verification_failure.json files.",
                    self.candidates_failed,
                )
            elif self.candidates_accepted == 0:
                LOG.info("No strict improvement accepted; the baseline remains exported.")

    async def close(self) -> None:
        await self.policy.close()
        await self.hub.close()


def self_test() -> int:
    """Hardware-independent failure/admission tests; no EDA/MCP dependencies needed."""
    import copy
    import unittest
    from unittest.mock import patch

    def clean() -> dict:
        return {
            "wns": 0.1,
            "tns": 0.0,
            "whs": 0.1,
            "ths": 0.0,
            "wpws": 0.1,
            "tpws": 0.0,
            "unplaced": 0,
            "unrouted": 0,
            "partial": 0,
            "route_errors": 0,
            "drc_violations": 0,
            "disabled_drc_checks": 0,
            "waivers": 0,
            "unconstrained_endpoints": 0,
            "no_clock_pins": 0,
            "hold_failing": 0,
            "pulse_failing": 0,
            "setup_failing": 0,
        }

    def manifests() -> tuple[dict, dict]:
        cell = {
            "ref": "LUT1",
            "properties": {"INIT": "2'h2"},
            "ports": [
                ("I0", "INPUT", 1),
                ("O", "OUTPUT", 1),
            ],
        }
        original = {
            "part": "xcvu3p",
            "top_ports": [
                ("in", "INPUT", 1),
                ("a", "OUTPUT", 1),
                ("b", "OUTPUT", 1),
            ],
            "cells": {"driver": cell},
            "groups": [
                [
                    ("top", "in"),
                    ("cell", "driver", "I0"),
                ],
                [
                    ("cell", "driver", "O"),
                    ("top", "a"),
                    ("top", "b"),
                ],
            ],
        }
        original["groups"] = sorted(
            sorted(g) for g in original["groups"]
        )
        duplicate = copy.deepcopy(original)
        duplicate["cells"]["clone"] = copy.deepcopy(cell)
        duplicate["groups"] = [
            [
                ("top", "in"),
                ("cell", "driver", "I0"),
                ("cell", "clone", "I0"),
            ],
            [
                ("cell", "driver", "O"),
                ("top", "a"),
            ],
            [
                ("cell", "clone", "O"),
                ("top", "b"),
            ],
        ]
        return original, duplicate

    def clock_metrics(period: float = 2.0) -> dict:
        return {
            **clean(),
            "part": "xcvu3p",
            "target_period_ns": period,
            "clocks": [
                {
                    "name": "clk",
                    "period": str(period),
                    "generated": "0",
                    "waveform": "0 1",
                    "sources": "clk",
                    "master": "",
                },
                {
                    "name": "div2",
                    "period": str(2 * period),
                    "generated": "1",
                    "waveform": "0 2",
                    "sources": "divider/O",
                    "master": "clk",
                },
                {
                    "name": "other",
                    "period": "5.0",
                    "generated": "0",
                    "waveform": "0 2.5",
                    "sources": "other_clk",
                    "master": "",
                },
            ],
        }

    def telemetry_fixture(root: Path) -> None:
        (root / "gate.txt").write_text(
            "BEGIN\n"
            "nonce=fresh\n"
            "target_clock=clk\n"
            "target_period=2\n"
            "part=xcvu3p\n"
            "vivado_version=2025.2\n"
            "unplaced=0\n"
            "drc_violations=0\n"
            "disabled_drc_checks=0\n"
            "waivers=0\n"
            "END\n"
        )
        (root / "timing.rpt").write_text(
            "WNS(ns) TNS(ns) "
            "TNS Failing Endpoints TNS Total Endpoints "
            "WHS(ns) THS(ns) "
            "THS Failing Endpoints THS Total Endpoints "
            "WPWS(ns) TPWS(ns) "
            "TPWS Failing Endpoints TPWS Total Endpoints\n"
            "---\n"
            "0.1 0 0 100 0.1 0 0 100 0.2 0 0 20\n"
        )
        (root / "route.rpt").write_text(
            "# of unrouted nets : 0\n"
            "# of partially routed nets : 0\n"
            "# of nets with routing errors : 0\n"
        )
        (root / "check_timing.rpt").write_text(
            "\n".join(
                "checking " + k + " (0)"
                for k in (
                    "no_clock",
                    "unconstrained_internal_endpoints",
                    "no_input_delay",
                    "no_output_delay",
                )
            )
        )
        rows = [
            ("a", 0, 0, "CR0", "SLR0"),
            ("b", 5, 7, "CR1", "SLR1"),
            ("c", 10, 3, "CR0", "SLR0"),
        ]
        (root / "cells.tsv").write_text(
            "".join(
                "\t".join(map(str, (
                    name,
                    "LUT1",
                    "SLICE_X0Y0",
                    "A6LUT",
                    x,
                    y,
                    cr,
                    slr,
                    0,
                    1,
                    "",
                ))) + "\n"
                for name, x, y, cr, slr in rows
            )
        )
        (root / "paths.tsv").write_text(
            "0\t0\ta\t0.1\n"
            "0\t1\tb\t0.1\n"
            "0\t2\tc\t0.1\n"
            "1\t0\ta\t0.2\n"
            "1\t1\tc\t0.2\n"
        )
        (root / "fanout.tsv").write_text(
            "internal/high_load\t101\t1\ta\tLUT1\t0\n"
        )
        (root / "clocks.tsv").write_text(
            "clk\t2\t0\t0 1\tclk\t\n"
        )

    class Tests(unittest.TestCase):
        def test_geometry_uses_bounding_box_and_ordered_transitions(self):
            with tempfile.TemporaryDirectory() as td:
                root = Path(td)
                telemetry_fixture(root)
                m = parse_telemetry(root, "fresh")
                self.assertEqual(
                    m["geometry"]["avg_bbox_tiles"],
                    15,
                )
                self.assertEqual(
                    m["geometry"]["max_bbox_tiles"],
                    17,
                )
                self.assertEqual(
                    m["paths"][0]["max_adjacent_distance_tiles"],
                    12,
                )
                self.assertEqual(
                    m["paths"][0]["cr_transitions"],
                    2,
                )
                self.assertEqual(
                    m["paths"][0]["slr_transitions"],
                    2,
                )
                self.assertEqual(
                    m["paths"][0]["distinct_slrs"],
                    2,
                )
                self.assertEqual(
                    m["fanout"][0]["fanout"],
                    101,
                )
                self.assertFalse(
                    m["routing_congestion"]["available"]
                )

        def test_stale_or_truncated_telemetry_rejected(self):
            with tempfile.TemporaryDirectory() as td:
                root = Path(td)
                telemetry_fixture(root)
                with self.assertRaises(EDAError):
                    parse_telemetry(root, "different-run")
                path = root / "gate.txt"
                path.write_text(
                    path.read_text().removesuffix("END\n")
                )
                with self.assertRaises(EDAError):
                    parse_telemetry(root, "fresh")

        def test_missing_route_counter_rejected(self):
            with tempfile.TemporaryDirectory() as td:
                root = Path(td)
                telemetry_fixture(root)
                (root / "route.rpt").write_text(
                    "# of unrouted nets : 0\n"
                    "# of nets with routing errors : 0\n"
                )
                with self.assertRaises(EDAError):
                    parse_telemetry(root, "fresh")

        def test_generated_clocks_scale_and_independent_clocks_stay_fixed(self):
            original = clock_metrics()
            measured = clock_metrics(1.5)
            check_clock_policy(
                original,
                measured,
                "clk",
                1.5,
            )
            measured["clocks"][2]["period"] = "4.0"
            with self.assertRaises(EDAError):
                check_clock_policy(
                    original,
                    measured,
                    "clk",
                    1.5,
                )

        def test_missing_generated_clock_master_rejected(self):
            original = clock_metrics()
            measured = clock_metrics(1.5)
            original["clocks"][1]["master"] = "missing"
            with self.assertRaises(EDAError):
                check_clock_policy(
                    original,
                    measured,
                    "clk",
                    1.5,
                )

        def test_serialized_sweep_compares_candidate_period_not_seed_period(self):
            original = clock_metrics()
            candidate = clock_metrics(1.5)
            check_serialized_timing(
                original,
                candidate,
                copy.deepcopy(candidate),
                "clk",
            )
            with self.assertRaises(EDAError):
                check_serialized_timing(
                    original,
                    candidate,
                    original,
                    "clk",
                )

        def test_improvement_never_compares_different_clock_periods(self):
            optimizer = Optimizer.__new__(Optimizer)
            optimizer.args = argparse.Namespace(
                hold_tolerance=0.001,
                min_improvement=0.001,
            )
            before = Candidate(
                Path("a.dcp"),
                Path("a.edf"),
                clock_metrics(),
                {},
                {},
                "a",
                "baseline",
            )
            after = dataclasses.replace(
                before,
                metrics=clock_metrics(1.5),
            )
            with self.assertRaises(EDAError):
                optimizer.improving(after, before)

        def test_all_gate_counters_fail_closed(self):
            for key in (
                "unplaced",
                "unrouted",
                "partial",
                "route_errors",
                "drc_violations",
                "disabled_drc_checks",
                "waivers",
                "unconstrained_endpoints",
                "no_clock_pins",
                "hold_failing",
                "pulse_failing",
            ):
                for value in (1, None, "0"):
                    m = clean()
                    m[key] = value
                    self.assertTrue(
                        gate_reasons(m),
                        (key, value),
                    )

        def test_missing_nonfinite_slack_fails(self):
            for v in (
                None,
                float("nan"),
                float("inf"),
                "unknown",
            ):
                m = clean()
                m["wns"] = v
                self.assertTrue(gate_reasons(m))

        def test_hold_degradation_rejected_even_if_setup_improves(self):
            m = clean()
            m["wns"] = 1.0
            m["whs"] = 0.05
            self.assertTrue(gate_reasons(m, clean()))

        def test_default_hold_policy_rejects_subpicosecond_degradation(self):
            m = clean()
            m["whs"] = 0.0999
            self.assertTrue(gate_reasons(m, clean()))
            self.assertFalse(gate_reasons(
                m,
                clean(),
                hold_tolerance=0.001,
            ))

        def test_negative_setup_is_a_physical_anchor_not_frequency_certificate(self):
            m = clean()
            m.update(
                wns=-0.3,
                tns=-4,
                setup_failing=10,
            )
            self.assertFalse(gate_reasons(m))
            self.assertTrue(gate_reasons(
                m,
                clean_setup=True,
            ))

        def test_actual_negative_hold_rejected(self):
            m = clean()
            m["whs"] = -0.0001
            self.assertTrue(gate_reasons(m))

        def test_complete_timing_summary(self):
            text = (
                "WNS(ns) TNS(ns) "
                "TNS Failing Endpoints TNS Total Endpoints "
                "WHS(ns) THS(ns) "
                "THS Failing Endpoints THS Total Endpoints "
                "WPWS(ns) TPWS(ns) "
                "TPWS Failing Endpoints TPWS Total Endpoints\n"
                "---\n"
                " -0.120 -8.0 20 200 "
                "0.042 0.0 0 200 0.300 0.0 0 20\n"
            )
            m = timing_summary(text)
            self.assertEqual(m["wns"], -0.120)
            self.assertEqual(m["tns"], -8)
            self.assertEqual(m["hold_failing"], 0)
            self.assertEqual(m["pulse_endpoints"], 20)
            with self.assertRaises(EDAError):
                timing_summary(
                    "WNS(ns) TNS(ns)\n---\n0 0 0\n"
                )

        def test_identical_lut_fanout_split_proved(self):
            before, after = manifests()
            self.assertTrue(verify_manifests(
                before,
                after,
                {"clone": "driver"},
            )["ok"])

        def test_disconnected_clone_input_rejected(self):
            before, after = manifests()
            after["groups"][0].remove(
                ("cell", "clone", "I0")
            )
            after["groups"].append([
                ("cell", "clone", "I0")
            ])
            with self.assertRaises(EDAError):
                verify_manifests(
                    before,
                    after,
                    {"clone": "driver"},
                )

        def test_clone_parameter_change_rejected(self):
            before, after = manifests()
            after["cells"]["clone"]["properties"]["INIT"] = "2'h1"
            with self.assertRaises(EDAError):
                verify_manifests(
                    before,
                    after,
                    {"clone": "driver"},
                )

        def test_undeclared_netlist_change_rejected(self):
            before, after = manifests()
            after["cells"]["extra"] = copy.deepcopy(
                after["cells"]["driver"]
            )
            with self.assertRaises(EDAError):
                verify_manifests(
                    before,
                    after,
                    {"clone": "driver"},
                )

        def test_tcl_bus_names_and_injection_are_literal(self):
            try:
                import tkinter
                interp = tkinter.Tcl()
            except (ImportError, RuntimeError):
                self.skipTest("Tcl runtime unavailable")
            for s in (
                "top/data[31]",
                "a;b $secret [exit]",
                'braces{a}\\b"c',
                "spaces and\nnewlines",
            ):
                self.assertEqual(
                    interp.eval("set answer " + tcl_word(s)),
                    s,
                )
            self.assertTrue(
                interp.call("info", "complete", TCL_COMMON)
            )

        def test_pressure_changes_setup_only(self):
            xdc = (
                "set_clock_uncertainty -setup 0.2 "
                "[get_clocks clk]\n"
                "set_clock_uncertainty -hold 0.08 "
                "[get_clocks clk]\n"
                "set_clock_uncertainty 0.3 "
                "-from [get_clocks a] -to [get_clocks b]\n"
            )
            result = pressure_xdc(xdc, "clk", 0.1)
            self.assertIn("-setup 0.300000000", result)
            self.assertIn("-setup 0.400000000", result)
            self.assertNotIn("-hold", result)

        def test_corrupt_candidate_never_replaces_output(self):
            with tempfile.TemporaryDirectory() as td:
                path = Path(td)
                source = path / "bad.dcp"
                output = path / "best.dcp"
                source.write_bytes(b"broken")
                output.write_bytes(
                    b"last verified checkpoint"
                )
                with self.assertRaises(EDAError):
                    atomic_copy(
                        source,
                        output,
                        dcp=True,
                    )
                self.assertEqual(
                    output.read_bytes(),
                    b"last verified checkpoint",
                )

        def test_replace_failure_preserves_previous_file(self):
            with tempfile.TemporaryDirectory() as td:
                path = Path(td)
                source = path / "next"
                output = path / "best"
                source.write_bytes(b"candidate")
                output.write_bytes(b"bank")
                with patch(
                    "os.replace",
                    side_effect=OSError("fault injection"),
                ):
                    with self.assertRaises(OSError):
                        atomic_copy(source, output)
                self.assertEqual(
                    output.read_bytes(),
                    b"bank",
                )

        def test_crc_corruption_is_detected_before_publication(self):
            with tempfile.TemporaryDirectory() as td:
                p = Path(td) / "broken.dcp"
                with zipfile.ZipFile(
                    p,
                    "w",
                    compression=zipfile.ZIP_STORED,
                ) as z:
                    z.writestr("design.edf", b"X" * 2048)
                data = bytearray(p.read_bytes())
                data[100] ^= 1
                p.write_bytes(data)
                with self.assertRaises(EDAError):
                    validate_dcp(p)

        def test_budget_timeout_has_cleanup_reserve(self):
            with tempfile.TemporaryDirectory() as td:
                b = Budget(60, 10, Path(td))
                self.assertLessEqual(
                    b.timeout(1000),
                    50,
                )
                b.soft = time.monotonic() - 1
                with self.assertRaises(BudgetExpired):
                    b.timeout(100)

        def test_worker_timeout_reaps_child_process_group(self):
            async def execute(root: Path):
                code = (
                    "import subprocess,sys,time; "
                    "subprocess.Popen([sys.executable,'-c',"
                    "'import time; time.sleep(60)']); "
                    "time.sleep(60)"
                )
                with self.assertRaises(asyncio.TimeoutError):
                    await run_owned(
                        [sys.executable, "-c", code],
                        root,
                        root,
                        root / "log",
                        0.15,
                        time.time() + 5,
                    )
                self.assertFalse(list(
                    (root / "processes").glob("*.json")
                ))

            with tempfile.TemporaryDirectory() as td:
                asyncio.run(execute(Path(td)))

        def test_registration_failure_still_reaps_launched_worker(self):
            async def execute(root: Path):
                with patch.object(
                    OwnedProcesses,
                    "register",
                    side_effect=OSError("registry fault"),
                ):
                    with self.assertRaises(OSError):
                        await run_owned(
                            [
                                sys.executable,
                                "-c",
                                "import time; time.sleep(60)",
                            ],
                            root,
                            root,
                            root / "log",
                            3,
                            time.time() + 5,
                        )

            with tempfile.TemporaryDirectory() as td:
                asyncio.run(execute(Path(td)))

        def test_watchdog_cancels_at_soft_deadline(self):
            async def execute(root: Path):
                budget = Budget(15, 5, root)
                budget.soft = time.monotonic() + 0.05
                budget.start_watchdog(
                    asyncio.get_running_loop(),
                    asyncio.current_task(),
                )
                try:
                    with self.assertRaises(asyncio.CancelledError):
                        await asyncio.sleep(5)
                finally:
                    budget.stop.set()
                    budget.thread.join(timeout=1)
                self.assertFalse(budget.thread.is_alive())

            with tempfile.TemporaryDirectory() as td:
                asyncio.run(execute(Path(td)))

        def test_watchdog_kills_term_ignoring_child_after_leader_exits(self):
            async def execute(root: Path):
                child = (
                    "import signal,time; "
                    "signal.signal(signal.SIGTERM,signal.SIG_IGN); "
                    "print('ready',flush=True); "
                    "time.sleep(60)"
                )
                parent = (
                    "import subprocess,sys,time; "
                    "subprocess.Popen([sys.executable,'-c',"
                    + repr(child)
                    + "]); time.sleep(60)"
                )
                proc = await asyncio.create_subprocess_exec(
                    sys.executable,
                    "-c",
                    parent,
                    stdout=asyncio.subprocess.PIPE,
                    start_new_session=True,
                )
                registry = OwnedProcesses(root)
                try:
                    registry.register(proc.pid)
                    self.assertEqual(
                        await asyncio.wait_for(
                            proc.stdout.readline(),
                            3,
                        ),
                        b"ready\n",
                    )
                    registry.kill_all(signal.SIGTERM)

                    # The orphan still holds stdout open.
                    # Check waitpid separately from pipe EOF.
                    for _ in range(100):
                        if proc.returncode is not None:
                            break
                        await asyncio.sleep(0.02)
                    self.assertIsNotNone(proc.returncode)
                    self.assertTrue(any(
                        m["state"] != "Z"
                        for m in registry.group_members(proc.pid)
                    ))
                    registry.kill_all(signal.SIGKILL)
                    for _ in range(50):
                        if all(
                            m["state"] == "Z"
                            for m in registry.group_members(proc.pid)
                        ):
                            break
                        await asyncio.sleep(0.02)
                    self.assertTrue(all(
                        m["state"] == "Z"
                        for m in registry.group_members(proc.pid)
                    ))
                    await asyncio.wait_for(
                        proc.stdout.read(),
                        3,
                    )
                finally:
                    try:
                        os.killpg(proc.pid, signal.SIGKILL)
                    except ProcessLookupError:
                        pass
                    await proc.wait()

            with tempfile.TemporaryDirectory() as td:
                asyncio.run(execute(Path(td)))

    result = unittest.TextTestRunner(
        verbosity=2
    ).run(
        unittest.defaultTestLoader.loadTestsFromTestCase(Tests)
    )
    return 0 if result.wasSuccessful() else 1


def arguments() -> argparse.Namespace:
    p = argparse.ArgumentParser(
        description=__doc__,
        formatter_class=argparse.RawDescriptionHelpFormatter,
    )
    p.add_argument(
        "input",
        nargs="?",
        type=Path,
        help="Fully placed and routed input DCP",
    )
    p.add_argument("--output", "-o", type=Path)
    p.add_argument(
        "--clock",
        help=(
            "Exact target clock name; required "
            "if multiple primary clocks exist"
        ),
    )
    p.add_argument(
        "--run-dir",
        type=Path,
        help=(
            "New/empty directory for immutable candidates, "
            "evidence, and bank"
        ),
    )
    p.add_argument(
        "--memory",
        type=Path,
        help=(
            "Persistent experience JSONL file, "
            "optionally shared across runs"
        ),
    )
    p.add_argument(
        "--mcp-config",
        type=Path,
        help=(
            "Optional external servers implementing "
            "the documented job contracts"
        ),
    )
    p.add_argument(
        "--budget-seconds",
        type=float,
        default=float(os.getenv("FPL_BUDGET_S", "3600")),
    )
    p.add_argument("--cleanup-reserve", type=float, default=45)
    p.add_argument("--tool-timeout", type=float, default=1800)
    p.add_argument("--min-action-seconds", type=float, default=120)
    p.add_argument("--workers", type=int, choices=(1, 2), default=1)
    p.add_argument("--aux-min-free-gib", type=float, default=18)
    p.add_argument(
        "--threads",
        type=int,
        default=8,
        help="Vivado threads per candidate",
    )
    p.add_argument("--paths", type=int, default=50)
    p.add_argument("--max-iterations", type=int, default=12)
    p.add_argument(
        "--no-baseline-hold-repair",
        action="store_true",
        help="Skip the single automatic baseline hold-repair attempt; "
             "verification still requires zero hold violations",
    )
    p.add_argument("--max-pblock-cells", type=int, default=4096)
    p.add_argument(
        "--benchmark-input-min-ns",
        type=float,
        default=None,
        help="Explicit benchmark assumption: set minimum input arrival in ns "
             "for nonclock inputs of a single-clock design. Existing input "
             "maximum and output constraints are retained. This changes the "
             "interface model, not the physical design; disabled by default.",
    )
    p.add_argument(
        "--plays",
        choices=PLAYS,
        nargs="+",
        default=list(PLAYS),
        help="Allowed deterministic plays; default enables all four",
    )
    p.add_argument(
        "--min-improvement",
        type=float,
        default=0.001,
        help="Required WNS gain in ns",
    )
    p.add_argument(
        "--hold-tolerance",
        type=float,
        default=0.0,
        help=(
            "Optional numerical hold regression tolerance in ns; "
            "default forbids any degradation, "
            "negative hold never passes"
        ),
    )
    p.add_argument(
        "--route-directive",
        choices=(
            "Default",
            "Explore",
            "AggressiveExplore",
            "MoreGlobalIterations",
            "NoTimingRelaxation",
        ),
        default="Explore",
    )
    p.add_argument(
        "--policy",
        choices=("auto", "llm", "heuristic"),
        default="auto",
    )
    p.add_argument(
        "--model",
        default=os.getenv("EDA_MODEL"),
        help="Explicit OpenAI-compatible model ID",
    )
    p.add_argument(
        "--base-url",
        default=os.getenv("EDA_BASE_URL"),
    )
    p.add_argument(
        "--system-prompt",
        type=Path,
        default=Path(__file__).with_name("SYSTEM_PROMPT.TXT"),
    )
    p.add_argument(
        "--check-only",
        action="store_true",
        help="Verify and export the baseline without applying an action",
    )
    p.add_argument("--sweep", action="store_true")
    p.add_argument("--sweep-start-mhz", type=float)
    p.add_argument("--sweep-min-mhz", type=float, default=25)
    p.add_argument("--sweep-max-mhz", type=float, default=1000)
    p.add_argument("--sweep-step-mhz", type=float, default=25)
    p.add_argument("--sweep-steps", type=int, default=20)
    p.add_argument("--sweep-iterations", type=int, default=3)
    p.add_argument("--sweep-refine-steps", type=int, default=4)
    p.add_argument("--sweep-resolution-mhz", type=float, default=2)
    p.add_argument(
        "--setup-margin",
        type=float,
        default=0,
        help="Extra clean setup margin required during sweep (ns)",
    )
    p.add_argument(
        "--pressure-ns",
        type=float,
        default=0.1,
        help="Exploration-only added setup uncertainty",
    )
    p.add_argument("--pressure-step-ns", type=float, default=0.01)
    p.add_argument("--self-test", action="store_true")
    p.add_argument("--debug", action="store_true")

    p.add_argument(
        "--serve",
        choices=("rapidwright", "vivado", "custom"),
        help=argparse.SUPPRESS,
    )
    p.add_argument("--root", type=Path, help=argparse.SUPPRESS)
    p.add_argument(
        "--server-slots",
        type=int,
        default=1,
        help=argparse.SUPPRESS,
    )
    p.add_argument(
        "--rw-worker",
        type=Path,
        help=argparse.SUPPRESS,
    )
    p.add_argument(
        "--mcp-launch",
        type=Path,
        help=argparse.SUPPRESS,
    )

    args = p.parse_args()
    if (
        args.self_test
        or args.serve
        or args.rw_worker
        or args.mcp_launch
    ):
        return args
    if args.input is None:
        p.error("An input DCP is required")
    args.input = args.input.resolve()
    if (
        not args.input.is_file()
        or args.input.suffix.lower() != ".dcp"
    ):
        p.error("Input must be an existing .dcp file")

    args.output = (
        args.output
        or args.input.with_name(
            args.input.stem + "_optimized.dcp"
        )
    ).resolve()
    if (
        args.output == args.input
        or (
            args.output.exists()
            and os.path.samefile(args.input, args.output)
        )
    ):
        p.error("Input and output must be different files")
    if args.output.suffix.lower() != ".dcp":
        p.error("Output must use the .dcp extension")
    if args.check_only and args.sweep:
        p.error("--check-only and --sweep are mutually exclusive")
    if args.benchmark_input_min_ns is not None:
        if not math.isfinite(args.benchmark_input_min_ns) or args.benchmark_input_min_ns < 0:
            p.error("--benchmark-input-min-ns must be finite and nonnegative")
        if args.check_only:
            p.error("--check-only preserves the original model; omit --benchmark-input-min-ns")

    for key in (
        "budget_seconds",
        "cleanup_reserve",
        "tool_timeout",
        "min_action_seconds",
        "threads",
        "paths",
        "max_pblock_cells",
        "min_improvement",
        "aux_min_free_gib",
        "sweep_min_mhz",
        "sweep_max_mhz",
        "sweep_step_mhz",
        "sweep_steps",
        "sweep_resolution_mhz",
    ):
        if (
            not math.isfinite(float(getattr(args, key)))
            or getattr(args, key) <= 0
        ):
            p.error(
                f"--{key.replace('_', '-')} "
                "must be positive and finite"
            )

    for key in (
        "pressure_ns",
        "pressure_step_ns",
        "hold_tolerance",
        "setup_margin",
        "max_iterations",
        "sweep_iterations",
        "sweep_refine_steps",
    ):
        if (
            not math.isfinite(float(getattr(args, key)))
            or getattr(args, key) < 0
        ):
            p.error(
                f"--{key.replace('_', '-')} "
                "must be nonnegative and finite"
            )

    if (
        args.sweep_start_mhz is not None
        and not (
            args.sweep_min_mhz
            <= args.sweep_start_mhz
            <= args.sweep_max_mhz
        )
    ):
        p.error(
            "Sweep start must be within the minimum/maximum range"
        )
    if args.sweep_min_mhz >= args.sweep_max_mhz:
        p.error("Sweep minimum must be below sweep maximum")
    return args


async def async_main(args: argparse.Namespace) -> int:
    root = (
        args.run_dir
        or Path.cwd() / (
            "dcp_run_"
            + dt.datetime.now().strftime("%Y%m%d_%H%M%S_")
            + uuid.uuid4().hex[:8]
        )
    ).resolve()
    if root.exists() and any(root.iterdir()):
        raise EDAError(
            "Run directory must be empty so old evidence "
            "cannot be mistaken for current results"
        )
    root.mkdir(parents=True, exist_ok=True)
    os.chmod(root, 0o700)

    file_handler = logging.FileHandler(root / "optimizer.log")
    file_handler.setFormatter(logging.Formatter(
        "%(asctime)s %(levelname)s %(message)s"
    ))
    LOG.addHandler(file_handler)
    args.output.parent.mkdir(parents=True, exist_ok=True)

    with args.output.with_suffix(".lock").open("a") as lock:
        try:
            fcntl.flock(
                lock,
                fcntl.LOCK_EX | fcntl.LOCK_NB,
            )
        except BlockingIOError as exc:
            raise EDAError(
                "Another optimizer owns this output path"
            ) from exc

        budget = Budget(
            args.budget_seconds,
            args.cleanup_reserve,
            root,
        )
        budget.start_watchdog(
            asyncio.get_running_loop(),
            asyncio.current_task(),
        )
        optimizer = None
        code, status = 0, "completed"

        try:
            validate_dcp(args.input)
            optimizer = Optimizer(args, root, budget)
            await optimizer.run()
        except (asyncio.CancelledError, BudgetExpired):
            if time.monotonic() >= budget.soft:
                status = "budget_exhausted"
                code = 0 if budget.published.is_set() else 2
                LOG.warning(
                    "Budget reserve reached; preserving "
                    "the most recent verified checkpoint"
                )
            else:
                status, code = "interrupted", 130
                LOG.warning(
                    "Interrupted; preserving "
                    "the most recent verified checkpoint"
                )
        except Exception as exc:
            status, code = "failed", 1
            LOG.exception("Optimizer stopped: %s", exc)
        finally:
            budget.processes.kill_all(signal.SIGTERM)
            try:
                if optimizer is not None:
                    await optimizer.close()
            except BaseException:
                LOG.exception(
                    "MCP cleanup failed; forcing owned "
                    "process groups to terminate"
                )
            finally:
                budget.processes.kill_all(signal.SIGKILL)

            best = optimizer.bank.best if optimizer else None
            summary = {
                "version": VERSION,
                "status": status,
                "exit_code": code,
                "benchmark_input_min_ns": args.benchmark_input_min_ns,
                "interface_model_changed": args.benchmark_input_min_ns is not None,
                "checkpoint_transport": (
                    "native_vivado_replay" if optimizer and optimizer.native_checkpoint_replay
                    else "rapidwright_dcp"
                ),
                "verified_output": budget.published.is_set(),
                "output": (
                    str(args.output)
                    if budget.published.is_set()
                    else None
                ),
                "elapsed_seconds": (
                    time.monotonic() - budget.start
                ),
                "highest_clean_tested_mhz": (
                    best.frequency_mhz if best else None
                ),
                "sweep_bounds": optimizer.sweep_bounds if optimizer else None,
                "best_wns_ns": (
                    best.metrics["wns"] if best else None
                ),
                "best_whs_ns": (
                    best.metrics["whs"] if best else None
                ),
                "bank_generations": (
                    optimizer.bank.generations
                    if optimizer else 0
                ),
                "action_attempts": optimizer.action_attempts if optimizer else 0,
                "candidates_verified": optimizer.candidates_verified if optimizer else 0,
                "candidates_failed": optimizer.candidates_failed if optimizer else 0,
                "candidates_accepted": optimizer.candidates_accepted if optimizer else 0,
                "result_kind": (
                    "optimized" if optimizer and optimizer.candidates_accepted > 0
                    else "retimed" if best and best.frequency_mhz is not None
                    else "baseline_only" if best else "no_verified_output"
                ),
                "setup_clean_at_output_period": (
                    best.metrics["setup_failing"] == 0
                    and best.metrics["wns"] >= 0
                    and best.metrics["tns"] >= -1e-6
                    if best else None
                ),
            }
            atomic_json(root / "summary.json", summary)
            budget.stop.set()
            if budget.thread:
                budget.thread.join(timeout=1)
            print(json.dumps(
                summary,
                indent=2,
                allow_nan=False,
            ))
        return code


def main() -> int:
    args = arguments()
    if args.self_test:
        return self_test()
    if args.mcp_launch:
        mcp_launch(args.mcp_launch)
        return 0
    if args.rw_worker:
        return rw_worker(args.rw_worker)
    if args.serve:
        if args.root is None:
            raise EDAError("MCP service requires --root")
        serve(
            args.serve,
            args.root.resolve(),
            args.server_slots,
        )
        return 0

    logging.basicConfig(
        level=logging.DEBUG if args.debug else logging.INFO,
        format="%(asctime)s %(levelname)s %(message)s",
        stream=sys.stderr,
    )
    LOG.info("Optimizer transport revision: native-vivado-replay-v3-period-grid")
    try:
        return asyncio.run(async_main(args))
    except KeyboardInterrupt:
        return 130
    except Exception as exc:
        LOG.error("%s", exc)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
