#!/bin/bash
# Run a Verilog or SystemVerilog simulation.
# Usage: SIMULATOR=vcs|questa|xcelium|iverilog ./run_sim.sh dut.sv tb.sv
set -e
SIMULATOR="${SIMULATOR:-vcs}"
if [ "$#" -lt 2 ]; then
  echo "Usage: SIMULATOR=vcs|questa|xcelium|iverilog $0 <design files> <testbench>"
  exit 1
fi
case "$SIMULATOR" in
  vcs)
    vcs -full64 -sverilog -debug_access+all -timescale=1ns/1ps -o simv "$@"
    ./simv
    ;;
  questa)
    if [ ! -d work ]; then
      vlib work
    fi
    vlog -sv "$@"
    LAST_FILE=$(basename "${!#}")
    TOP=$(basename "$LAST_FILE" .sv)
    TOP=$(basename "$TOP" .v)
    if [ "$LAST_FILE" = "counter_tb.sv" ]; then
      TOP="counter_tb_sv"
    fi
    vsim -c "work.$TOP" -do "run -all; quit"
    ;;
  xcelium)
    xrun -64bit -sv -access +rwc -timescale 1ns/1ps "$@"
    ;;
  iverilog)
    iverilog -g2012 -o sim.vvp "$@"
    vvp sim.vvp
    ;;
  *)
    echo "Unknown simulator: $SIMULATOR"
    exit 1
    ;;
esac
