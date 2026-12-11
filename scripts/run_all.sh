#!/bin/bash
# Run every example in examples/ with one command and report a summary.
# Usage: SIMULATOR=iverilog ./run_all.sh
# Run from the repository root or from examples/.
set -u
SIMULATOR="${SIMULATOR:-iverilog}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
if [ -d "$SCRIPT_DIR/../examples" ]; then
    EXAMPLES_DIR="$SCRIPT_DIR/../examples"
else
    EXAMPLES_DIR="."
fi
cd "$EXAMPLES_DIR" || exit 1

PASS=0
FAIL=0
FAILED=""

run_case() {
    local name="$1"; shift
    echo "--- $name ($SIMULATOR) ---"
    if SIMULATOR="$SIMULATOR" "$SCRIPT_DIR/run_sim.sh" "$@" > "/tmp/my_eda_skill_$name.log" 2>&1; then
        if grep -q "PASS:" "/tmp/my_eda_skill_$name.log"; then
            echo "PASS: $name"
            PASS=$((PASS + 1))
        else
            echo "FAIL: $name (no PASS in log, see /tmp/my_eda_skill_$name.log)"
            FAIL=$((FAIL + 1))
            FAILED="$FAILED $name"
        fi
    else
        echo "FAIL: $name (run_sim.sh failed, see /tmp/my_eda_skill_$name.log)"
        FAIL=$((FAIL + 1))
        FAILED="$FAILED $name"
    fi
}

run_case counter counter.v counter_tb.v
run_case counter_sv counter_sv.sv counter_tb.sv
run_case adder adder.v adder_tb.v
run_case seq101 seq101.v seq101_tb.v

echo "--- summary: $PASS passed, $FAIL failed ---"
if [ "$FAIL" -ne 0 ]; then
    echo "Failed:$FAILED"
    exit 1
fi
