# Questa compile and run


Baseline version: Questa 2026.2 or later. Commands are not yet verified on this baseline in a commercial environment.
Commands below are the usual form for Questa. They are not verified in this environment because no commercial simulator or license is installed here. Verify the exact flags in the user's EDA environment before saving a change to the skill.

Compile with `vlog` and run with `vsim`.

```bash
vlib work
vlog -sv dut.sv tb.sv
vsim -c work.tb -do "run -all; quit"
```

Run `vlib work` once when the `work` library does not exist yet. Replace `tb` with the testbench top module name. Use `-sv` for SystemVerilog files.
