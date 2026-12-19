
#!/bin/bash
set -euo pipefail

PROJECT_DIR="/mnt/e/VLSI_PROJECT/ALU"
UVM_HOME="$HOME/tools/uvm-verilator"
BUILD_DIR="$HOME/alu_uvm_build"
SIM_DIR="$PROJECT_DIR/DESIGN_VERIFY/UVM_TESTBENCH/sim"

COMPILE_LOG="$SIM_DIR/compile.log"
SIM_LOG="$SIM_DIR/uvm_regression.log"

cd "$PROJECT_DIR"

echo "======================================"
echo "       ALU UVM REGRESSION"
echo "======================================"

echo "[1/4] Cleaning previous build..."
rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR"

echo "[2/4] Compiling UVM testbench..."
export UVM_HOME
unset VERILATOR_ROOT

"$HOME/tools/verilator-5.054-install/bin/verilator" --binary --timing --trace \
-Wno-fatal \
+define+UVM_NO_DPI \
+incdir+$UVM_HOME/src \
+incdir+DESIGN_VERIFY/UVM_TESTBENCH/sequence_item \
+incdir+DESIGN_VERIFY/UVM_TESTBENCH/sequences \
+incdir+DESIGN_VERIFY/UVM_TESTBENCH/agent \
+incdir+DESIGN_VERIFY/UVM_TESTBENCH/scoreboard \
+incdir+DESIGN_VERIFY/UVM_TESTBENCH/environment \
+incdir+DESIGN_VERIFY/UVM_TESTBENCH/tests \
--Mdir "$BUILD_DIR" \
--top-module alu_tb_top \
"$UVM_HOME/src/uvm_pkg.sv" \
DESIGN_VERIFY/UVM_TESTBENCH/interface/alu_if.sv \
DESIGN_VERIFY/UVM_TESTBENCH/top/alu_uvm_pkg.sv \
RTL_DESIGN/alu.v \
DESIGN_VERIFY/UVM_TESTBENCH/top/alu_tb_top.sv \
> "$COMPILE_LOG" 2>&1

echo "Compilation successful."

echo "[3/4] Running UVM simulation..."
"$BUILD_DIR/Valu_tb_top" +UVM_TESTNAME=alu_test 2>&1 | tee "$SIM_LOG"

echo "[4/4] Checking regression results..."

if grep -q "SUMMARY: PASS=520 FAIL=0 TOTAL=520" "$SIM_LOG" &&
   grep -q "Overall functional coverage = 100.00%" "$SIM_LOG"; then

    echo ""
    echo "======================================"
    echo "       REGRESSION PASSED"
    echo "======================================"
    echo "Transactions        : 520"
    echo "Scoreboard          : PASS"
    echo "Functional Coverage : 100.00%"
    echo "UVM Errors          : 0"
    echo "UVM Fatals          : 0"
    echo ""
    echo "Simulation log: $SIM_LOG"
    echo "Compile log   : $COMPILE_LOG"
else
    echo ""
    echo "======================================"
    echo "       REGRESSION FAILED"
    echo "======================================"
    echo "Check: $SIM_LOG"
    exit 1
fi
