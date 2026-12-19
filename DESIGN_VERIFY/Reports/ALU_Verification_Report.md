# 8-Bit ALU — Functional Verification Report

## 1. Project Overview

This project implements and verifies an 8-bit combinational Arithmetic Logic Unit (ALU) using Verilog and SystemVerilog.

The verification environment uses a reference model, scoreboard, directed testing, exhaustive testing, constrained-random testing, SystemVerilog assertions, and functional coverage.

**Simulation Tool:** Verilator 5.054
**Hardware Description Language:** Verilog
**Verification Language:** SystemVerilog

## 2. DUT Specification

### Inputs
- `A[7:0]` — 8-bit operand A
- `B[7:0]` — 8-bit operand B
- `opcode[2:0]` — Operation selector

### Outputs
- `result[7:0]` — 8-bit operation result
- `carry` — Carry/no-borrow/shift-out flag
- `negative` — Sign flag
- `zero` — Zero-result flag
- `overflow` — Signed arithmetic overflow flag

### Supported Operations

| Opcode | Operation | Description |
|---|---|---|
| 000 | ADD | A + B |
| 001 | SUB | A - B |
| 010 | AND | Bitwise AND |
| 011 | OR | Bitwise OR |
| 100 | XOR | Bitwise XOR |
| 101 | NOT | Bitwise NOT of A |
| 110 | SLL | Logical shift left |
| 111 | SRL | Logical shift right |

## 3. Verification Environment

The SystemVerilog testbench contains the following components:

1. **Reference Model:** Independently calculates expected ALU outputs.
2. **Scoreboard:** Compares DUT outputs against expected results.
3. **Transaction Class:** Generates constrained-random input transactions.
4. **Assertions:** Checks selected output and flag properties.
5. **Functional Coverage:** Tracks opcode, operand categories, result categories, shift amounts, and operation/result combinations.
6. **Top-Level Testbench:** Coordinates directed, exhaustive, and randomized tests.

## 4. Verification Methodology

### Directed Testing
Tests selected functional scenarios, including arithmetic, logical operations, shifts, and status flags.

### Exhaustive Testing
Tests every possible combination of the 3-bit opcode and both 8-bit operands.

Total combinations:

8 × 256 × 256 = 524,288

### Randomized Testing
Executes 1,000 constrained-random transactions to exercise additional input combinations.

### Assertion-Based Verification
Uses concurrent SystemVerilog assertions to check:
- Zero flag consistency.
- Negative flag consistency.
- Overflow behavior for logical operations.
- Shift carry behavior for zero shift amounts.

No assertion failures were reported during the completed simulation.

## 5. Simulation Results

| Test Category | Test Count | Result |
|---|---:|---|
| Directed | 18 | Passed |
| Exhaustive | 524,288 | Passed |
| Randomized | 1,000 | Passed |
| **Total** | **525,306** | **Passed** |

**Scoreboard failures:** 0

**Final simulation result:** ALL TESTS PASSED

## 6. Functional Coverage Results

| Coverage Point | Result |
|---|---:|
| Opcode coverage | 100% (8/8) |
| Operand A categories | 100% (4/4) |
| Operand B categories | 100% (4/4) |
| Result categories | 100% (3/3) |
| Shift amount coverage | 100% (4/4) |
| Operation/result cross | 100% (24/24) |
| **Overall covergroup** | **100% (47/47)** |

## 7. Code Coverage Results

Coverage was analyzed using the Verilator 5.054 coverage utility.

| Metric | Overall Result |
|---|---:|
| Line coverage | 58.2% |
| Toggle coverage | 100% |
| Branch coverage | 50% |
| Expression coverage | 66.7% |
| Functional covergroup | 100% |

### ALU Design Unit Coverage

| Metric | Result |
|---|---:|
| Line coverage | 90% (9/10) |
| Toggle coverage | 100% (88/88) |
| Branch coverage | 100% (4/4) |
| Expression coverage | 100% (12/12) |

The uncovered ALU source lines belong to the `default` branch of the opcode case statement. All eight possible binary opcode values are explicitly handled by the design. Therefore, this branch was not reached during exhaustive testing.

The default branch is retained as defensive logic.

Overall coverage includes testbench and supporting SystemVerilog library code, so it should not be confused with the ALU design-unit coverage.

## 8. Final Verification Conclusion

The 8-bit combinational ALU completed directed, exhaustive, and randomized verification.

A total of 525,306 scoreboard checks completed with zero mismatches. All defined functional coverage points were hit, resulting in 100% functional covergroup coverage.

The ALU design unit achieved 100% toggle, branch, and expression coverage, with 90% line coverage due to the unreachable default branch.

**Final Status: FUNCTIONAL VERIFICATION PASSED**

## 9. Tools Used

- Verilog
- SystemVerilog
- Verilator 5.054
- Icarus Verilog
- GTKWave
- Yosys
- Ubuntu 24.04 / WSL2
