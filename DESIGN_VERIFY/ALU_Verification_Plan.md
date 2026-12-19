# ALU Functional Verification Plan

## 1. Project Overview

**Project:** 8-bit Arithmetic Logic Unit (ALU)

**Verification Objective:** Verify the functional correctness of the 8-bit ALU using SystemVerilog-based verification techniques.

**Design Under Test (DUT):** Existing Verilog ALU RTL.

## 2. DUT Interface

| Signal | Width | Direction | Description |
|---|---:|---|---|
| A | 8 bits | Input | Operand A |
| B | 8 bits | Input | Operand B |
| opcode | 3 bits | Input | Operation selector |
| result | 8 bits | Output | ALU result |
| carry | 1 bit | Output | Carry or shifted-out bit |
| negative | 1 bit | Output | Sign flag |
| zero | 1 bit | Output | Zero flag |
| overflow | 1 bit | Output | Signed overflow flag |

## 3. Functional Requirements

| Opcode | Operation | Expected Function |
|---|---|---|
| 000 | ADD | A + B |
| 001 | SUB | A - B |
| 010 | AND | A & B |
| 011 | OR | A \| B |
| 100 | XOR | A ^ B |
| 101 | NOT | ~A |
| 110 | SLL | A << B[2:0] |
| 111 | SRL | A >> B[2:0] |

## 4. Flag Verification

- Carry:
  - ADD: Ninth bit of the unsigned addition.
  - SUB: 1 when A >= B (unsigned comparison).
  - SLL: Last bit shifted out.
  - SRL: Last bit shifted out.
  - Logical operations: 0.

- Negative: Must equal result[7].

- Zero: Must be 1 when result equals 8'b00000000.

- Overflow:
  - ADD: Signed addition overflow.
  - SUB: Signed subtraction overflow.
  - Other operations: 0.

## 5. Verification Scenarios

### Arithmetic Operations
- Normal addition.
- Addition with carry.
- Addition with signed overflow.
- Normal subtraction.
- Subtraction with borrow.
- Subtraction with signed overflow.

### Logical Operations
- AND with different operand patterns.
- OR with different operand patterns.
- XOR with equal and different operands.
- NOT with different values of A.
- Verify that B does not affect NOT.

### Shift Operations
- Shift left by zero.
- Shift left by one.
- Shift left by maximum amount (7).
- Shift right by zero.
- Shift right by one.
- Shift right by maximum amount (7).
- Verify shifted-out carry.

### Status Flags
- Zero flag assertion.
- Negative flag assertion.
- Carry flag assertion.
- Overflow flag assertion.
- Verify flags are cleared when not applicable.

### Boundary Conditions
- A = 8'h00.
- A = 8'hFF.
- B = 8'h00.
- B = 8'hFF.
- Arithmetic overflow boundaries.
- Maximum shift amount.

## 6. Verification Methodology

1. Develop a SystemVerilog testbench.
2. Instantiate the existing ALU DUT.
3. Develop an independent reference model.
4. Develop a scoreboard to compare expected and actual outputs.
5. Perform directed testing.
6. Perform constrained-random testing.
7. Implement SystemVerilog Assertions.
8. Implement functional coverage.
9. Analyze simulation results and waveforms.

## 7. Verification Tools

- SystemVerilog
- Verilator
- Icarus Verilog
- GTKWave
- Yosys

## 8. Expected Verification Results

- All eight operations must behave according to the specification.
- All status flags must be correct.
- No unexpected mismatches should occur.
- Functional coverage must be reviewed for missing scenarios.
- Verification results must be documented.

## 9. Completion Criteria

The verification phase is complete only after the required directed and constrained-random tests, assertions, scoreboard checks and functional coverage have been implemented and their results reviewed.