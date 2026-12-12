# Xcelium compile and run


Baseline version: Xcelium 26.03.003 or later. Commands are not yet verified on this baseline in a commercial environment.
Commands below are the usual form for Xcelium. They are not verified in this environment because no commercial simulator or license is installed here. Verify the exact flags in the user's EDA environment before saving a change to the skill.

Use `xrun` for compile and run.

```bash
xrun -64bit -sv -access +rwc -timescale 1ns/1ps dut.sv tb.sv
```

Add `-access +rwc` only when waveform or debug access is needed.
