# VCS compile and run

Commands below are the usual form for VCS. They are not verified in this environment because no commercial simulator or license is installed here. Verify the exact flags in the user's EDA environment before saving a change to the skill.

Compile and run in two steps.

```bash
vcs -full64 -sverilog -debug_access+all -timescale=1ns/1ps -o simv dut.sv tb.sv
./simv
```

Use `-sverilog` for SystemVerilog files. Add `-debug_access+all` only when waveform or debug access is needed.
