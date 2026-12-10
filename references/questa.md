# Questa compile and run

Commands below are the usual form for Questa. They are not verified in this environment because no commercial simulator or license is installed here. Verify the exact flags in the user's EDA environment before saving a change to the skill.

Compile with `vlog` and run with `vsim`.

```bash
vlog -sv dut.sv tb.sv
vsim -c tb -do "run -all; quit"
```

Replace `tb` with the testbench top module name. Use `-sv` for SystemVerilog files.
