#!/usr/bin/env bash
# Runs every testbench with Icarus Verilog. Use from the repo root:
#   bash sim/run_iverilog.sh
# Prints one line per testbench and saves the full output to iverilog_run.log in a
# temporary folder (path printed at the end), then copies it to sim/ if that is writable.
# A testbench counts as PASS only if it runs to $finish and prints no FAIL or ERROR.
# Compiled sims and .vcd waveforms go to a temporary folder (path printed at the end).
set -u
cd "$(dirname "$0")/.."
ROOT=$(pwd)
RTL="rtl/spi_clkdiv.v rtl/spi_shift_reg.v rtl/spi_ctrl_fsm.v rtl/spi_master_top.v rtl/spi_regfile.v rtl/spi_master_regbus_top.v"
BUILD=$(mktemp -d)
LOG="$BUILD/iverilog_run.log"
: > "$LOG"
fails=0
for tb in tb_clkdiv tb_shift_reg tb_spi_directed tb_spi_mode1 tb_spi_mode2 tb_spi_mode3 tb_spi_lsb_first tb_regbus tb_spi_regression; do
    echo "===== $tb =====" >> "$LOG"
    if ! iverilog -g2005 -Wall -o "$BUILD/$tb.vvp" $RTL "tb/$tb.v" >> "$LOG" 2>&1; then
        echo "$tb: COMPILE ERROR"
        fails=$((fails + 1))
        continue
    fi
    out=$(cd "$BUILD" && vvp -n "$tb.vvp" 2>&1)
    echo "$out" >> "$LOG"
    if ! echo "$out" | grep -q '\$finish called'; then
        echo "$tb: FAIL (did not run to the end)"
        fails=$((fails + 1))
    elif echo "$out" | grep -qE "FAIL|ERROR|Error"; then
        echo "$tb: FAIL"
        fails=$((fails + 1))
    else
        echo "$tb: PASS"
    fi
done
echo
grep -E "transfers, .* errors" "$LOG"
if [ "$fails" -eq 0 ]; then echo "ALL TESTBENCHES PASS"; else echo "$fails TESTBENCH(ES) FAILED"; fi
echo "Log and waveforms: $BUILD"
cp "$LOG" "$ROOT/sim/iverilog_run.log" 2>/dev/null || echo "(could not update sim/iverilog_run.log; use the copy in $BUILD)"
