#!/usr/bin/env bash
set -euo pipefail

TESTS=(
    mabp4_basic_tb
    mabp4_serial_tb
    mabp4_memory_tb
    mabp4_branch_tb
    mabp4_branch_not_taken_tb
    mabp4_alu_matrix_tb
    mabp4_flags_tb
    mabp4_serial_alu_matrix_tb
    mabp4_serial_flags_tb
    mabp4_mode_switch_tb
    mabp4_isa_validation_tb
    mabp4_immediate_alu_tb
    mabp4_immediate_flags_tb
    mabp4_branch_conditions_tb
)

mkdir -p sim
PASSED=0
FAILED=0

for tb in "${TESTS[@]}"; do
    echo
    echo "========== $tb =========="

    if ! iverilog -g2012 -Wall -s "$tb" \
        -o "sim/$tb" \
        rtl/*.v "tb/integration/$tb.v"; then
        echo "COMPILE FAILED: $tb"
        FAILED=$((FAILED + 1))
        continue
    fi

    if ! vvp "sim/$tb" > "sim/${tb}.log" 2>&1; then
        cat "sim/${tb}.log"
        echo "SIMULATION FAILED: $tb"
        FAILED=$((FAILED + 1))
        continue
    fi

    cat "sim/${tb}.log"

    if grep -Eq "TOTAL ERRORS: 0|FAILED: 0" "sim/${tb}.log" &&
       grep -Eq "PASSED!" "sim/${tb}.log"; then
        echo "REGRESSION PASS: $tb"
        PASSED=$((PASSED + 1))
    else
        echo "REGRESSION FAIL: $tb"
        FAILED=$((FAILED + 1))
    fi
done

echo
echo "========== INTEGRATION REGRESSION SUMMARY =========="
echo "PASSED: $PASSED"
echo "FAILED: $FAILED"
echo "TOTAL:  ${#TESTS[@]}"

if [[ "$FAILED" -eq 0 && "$PASSED" -eq "${#TESTS[@]}" ]]; then
    echo "ALL INTEGRATION TESTS PASSED!"
    exit 0
else
    echo "INTEGRATION REGRESSION FAILED!"
    exit 1
fi
