# Icarus Verilog compile and run

Use this only when no commercial simulator is available.

```bash
iverilog -g2012 -o sim.vvp dut.v tb.v
vvp sim.vvp
```

Icarus Verilog has limited SystemVerilog support. Prefer a commercial simulator for SystemVerilog testbenches.

Verified on 2026-12-10 with Icarus Verilog 12.0 and the counter example in `examples/`: the run reported `PASS: counter test passed`.

The SystemVerilog counter example in `examples/counter_sv.sv` and `examples/counter_tb.sv` was also verified on 2026-12-10 with Icarus Verilog 12.0: the run reported `PASS: SystemVerilog counter test passed`.
