# EDA Simulation

## Choose the simulator

- Ask the user which simulator to use when it is not given.
- Use `vcs`, `questa` or `xcelium` for a commercial run.
- Use `iverilog` only as a local fallback when no commercial license is available.
- Read the file for the chosen simulator in `references/` for the exact command.
- Use `references/vcs.md` for VCS, `references/questa.md` for Questa, `references/xcelium.md` for Xcelium or `references/iverilog.md` for Icarus Verilog.
- Read `references/systemverilog.md` when the run uses SystemVerilog.
- Read `references/verification-checklist.md` before a commercial run to see which commands are verified and which still need a commercial environment.
- Keep one simulator per run and do not mix commands from different simulators.

## Check the inputs

- Confirm the design files and the testbench files before compiling.
- Accept Verilog files ending in `.v` and SystemVerilog files ending in `.sv`.
- Confirm the top module name, the clock period, the reset style and the simulation end condition.
- Confirm the `timescale` when the design and the testbench use different time units.
- Ask for a missing file or an unclear expected output before running.

## Compile and run

- Run the compile step from the file for the chosen simulator in `references/`.
- Stop on the first compile error and report the file, the line and the message.
- Run the simulation only after a clean compile.
- Save the log, the waveform file and the output directory with the run name.
- Use `scripts/run_sim.sh` when the user wants one command for the whole run.
- Use `scripts/run_commercial_examples.sh` to run the four examples on one commercial simulator.

## Judge the result

- Compare the actual output with the expected output named in the testbench.
- Treat a run as a pass only when the testbench reports a pass and no error appears in the log.
- Treat X or Z on a checked output as a failure and check reset and initialization first.
- Treat a timeout with no finish as a failure and check the end condition in the testbench.
- Report the pass or fail result, the failing case and the log location.

## Debug a failure

- Read the first error in the log before reading later messages.
- Check the waveform at the failing time when the log names a time.
- Check clock, reset and enable signals before changing the design.
- Change one thing at a time and rerun the same case after each change.
- Keep the failing log and waveform with the report.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.
