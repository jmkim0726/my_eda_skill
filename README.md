# my_eda_skill

A Muse skill for running Verilog and SystemVerilog simulation with VCS, Questa, Xcelium, or Icarus Verilog, and judging the result.

## What it does

- Picks one simulator per run and keeps its commands separate from the others.
- Checks the design files, the testbench, the top module, the clock, the reset style, and the end condition before compiling.
- Compiles, runs, and reports pass or fail from the testbench result and the log.
- Points to the first error on a failure, and suggests checking the waveform, clock, reset, and enable signals before changing the design.

## Supported simulators

| Simulator | Use | Status |
| --- | --- | --- |
| VCS Y-2026.03-SP1 | Commercial run | Baseline version; commands not yet verified in a commercial environment |
| Questa 2026.2 | Commercial run | Baseline version; commands not yet verified in a commercial environment |
| Xcelium 26.03.003 | Commercial run | Baseline version; commands not yet verified in a commercial environment |
| Icarus Verilog | Local fallback when no commercial license is available | Verified on 2026-12-10 with Icarus Verilog 12.0 |

Commercial simulator commands need verifying in your own EDA environment, including license and environment setup, before you rely on them.

## Quick start

Run the included counter example with Icarus Verilog:

```bash
cd examples
SIMULATOR=iverilog ../scripts/run_sim.sh counter.v counter_tb.v
```

Expected output: `PASS: counter test passed`.

The SystemVerilog counter works the same way:

```bash
cd examples
SIMULATOR=iverilog ../scripts/run_sim.sh counter_sv.sv counter_tb.sv
```

Expected output: `PASS: SystemVerilog counter test passed`.

The adder example works the same way, with carry and overflow cases:

```bash
cd examples
SIMULATOR=iverilog ../scripts/run_sim.sh adder.v adder_tb.v
```

Expected output: `PASS: adder test passed`.

The '101' sequence detector covers a state machine, including overlapping sequences and reset in the middle of a sequence:

```bash
cd examples
SIMULATOR=iverilog ../scripts/run_sim.sh seq101.v seq101_tb.v
```

Expected output: `PASS: seq101 test passed`.

Run every example at once from the repository root:

```bash
SIMULATOR=iverilog ./scripts/run_all.sh
```

Expected output: `--- summary: 4 passed, 0 failed ---`.

For a commercial simulator, set `SIMULATOR` to `vcs`, `questa`, or `xcelium` and run the same script with your design and testbench files. See the matching file in `references/` for the exact commands.

Run the four examples on one commercial simulator:

```bash
SIMULATOR=vcs ./scripts/run_commercial_examples.sh
```

This commercial run is not verified yet. `references/verification-checklist.md` separates what Icarus Verilog verified from what still needs a commercial environment.

## Repository structure

```text
my_eda_skill/
  SKILL.md                  # The skill: how to run a simulation, step by step
  skill.yaml                # Skill metadata: name, title, description, category
  README.md                 # This file
  scripts/run_sim.sh        # One command for a whole run: SIMULATOR=vcs|questa|xcelium|iverilog
  scripts/run_all.sh        # Run every example and print a pass/fail summary
  scripts/run_commercial_examples.sh  # Run the four examples on one commercial simulator
  references/
    simulators.md           # Index: which reference file to read for each simulator
    vcs.md                  # VCS compile and run
    questa.md               # Questa compile and run
    xcelium.md              # Xcelium compile and run
    iverilog.md             # Icarus Verilog compile and run (fallback)
    systemverilog.md        # SystemVerilog notes
    verification-checklist.md  # Verified with Icarus vs needs commercial verification
  examples/
    counter.v               # 4-bit counter with clock, active-low reset, enable
    counter_tb.v            # Testbench: count 1, count 5, hold when disabled
    counter_sv.sv           # Parameterized SystemVerilog counter
    counter_tb.sv           # SystemVerilog testbench for the same behavior
    adder.v                 # 8-bit adder with carry out
    adder_tb.v              # Self-checking testbench: zero, carry-in, overflow
    seq101.v                # '101' sequence detector with overlap
    seq101_tb.v             # Self-checking testbench: overlap, no-detect, mid-sequence reset
```

## References as knowledge chunks

Each file in `references/` covers one topic, so it can be read alone or used as one knowledge chunk later. `references/simulators.md` is the index; `SKILL.md` points at the file for the chosen simulator instead of repeating every command.

## Notes

- One simulator per run. Do not mix commands from different simulators.
- Icarus Verilog has limited SystemVerilog support. Prefer a commercial simulator for SystemVerilog testbenches.
- Treat X or Z on a checked output as a failure, and check reset and initialization first.
- Simulation outputs (`*.vvp`, `*.vcd`, `simv`, `work/`, logs) are ignored by `.gitignore`.
