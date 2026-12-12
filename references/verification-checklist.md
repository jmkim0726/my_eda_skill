# Commercial simulator verification checklist

Baseline versions: VCS Y-2026.03-SP1, Questa 2026.2, Xcelium 26.03.003.

## Verified with Icarus Verilog 12.0

- [x] counter example passes.
- [x] SystemVerilog counter example passes.
- [x] adder example passes.
- [x] seq101 example passes.
- [x] scripts/run_all.sh reports 4 passed, 0 failed with SIMULATOR=iverilog.

## Needs verification in a commercial environment

- [ ] VCS: `vcs -full64 -sverilog -debug_access+all -timescale=1ns/1ps -o simv` compiles each example and `./simv` prints PASS.
- [ ] Questa: `vlog -sv` compiles each example and `vsim -c <top> -do "run -all; quit"` prints PASS.
- [ ] Xcelium: `xrun -64bit -sv -access +rwc -timescale 1ns/1ps` compiles and runs each example and prints PASS.
- [ ] License and environment setup for each simulator.
- [ ] Waveform and debug options for each simulator.
- [ ] scripts/run_commercial_examples.sh with SIMULATOR=vcs, questa, and xcelium.
