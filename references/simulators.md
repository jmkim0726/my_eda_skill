# Simulators

Commands below are the usual form for each tool. They are not verified in this environment because no commercial simulator or license is installed here. Verify the exact flags in the user's EDA environment before saving a change to the skill.

## VCS

Compile and run in two steps.

```bash
vcs -full64 -sverilog -debug_access+all -timescale=1ns/1ps -o simv dut.sv tb.sv
./simv
```

Use `-sverilog` for SystemVerilog files. Add `-debug_access+all` only when waveform or debug access is needed.

## Questa

Compile with `vlog` and run with `vsim`.

```bash
vlog -sv dut.sv tb.sv
vsim -c tb -do "run -all; quit"
```

Replace `tb` with the testbench top module name. Use `-sv` for SystemVerilog files.

## Xcelium

Use `xrun` for compile and run.

```bash
xrun -64bit -sv -access +rwc -timescale 1ns/1ps dut.sv tb.sv
```

Add `-access +rwc` only when waveform or debug access is needed.

## Icarus Verilog fallback

Use this only when no commercial simulator is available.

```bash
iverilog -g2012 -o sim.vvp dut.v tb.v
vvp sim.vvp
```

Icarus Verilog has limited SystemVerilog support. Prefer a commercial simulator for SystemVerilog testbenches.

Verified on 2026-12-10 with Icarus Verilog 12.0 and the counter example in `examples/`: the run reported `PASS: counter test passed`.

The SystemVerilog counter example in `examples/counter_sv.sv` and `examples/counter_tb.sv` was also verified on 2026-12-10 with Icarus Verilog 12.0: the run reported `PASS: SystemVerilog counter test passed`.

## SystemVerilog notes

- Keep `.sv` files separate from `.v` files in the file list.
- Check that the testbench uses SystemVerilog constructs only when the chosen simulator supports them.
- Check the timescale in every file when a design mixes Verilog and SystemVerilog.
