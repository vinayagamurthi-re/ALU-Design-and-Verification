# 8-Bit ALU Design and Functional Verification

An 8-bit combinational Arithmetic Logic Unit (ALU) designed using Verilog HDL and verified using SystemVerilog.

This project demonstrates RTL design, reference-model-based verification, scoreboard checking, exhaustive testing, constrained-random testing, assertion-based verification, functional coverage, and fault injection.

## Project Overview

| Parameter | Specification |
|---|---|
| Design | 8-bit Combinational ALU |
| Operand width | 8 bits |
| Opcode width | 3 bits |
| Number of operations | 8 |
| Output flags | Carry, Negative, Zero, Overflow |
| RTL language | Verilog |
| Verification language | SystemVerilog |
| Simulator | Verilator 5.054 |

## Supported Operations

| Opcode | Operation | Description |
|---|---|---|
| `000` | ADD | A + B |
| `001` | SUB | A - B |
| `010` | AND | Bitwise AND |
| `011` | OR | Bitwise OR |
| `100` | XOR | Bitwise XOR |
| `101` | NOT | Bitwise complement of A |
| `110` | SLL | Logical shift left |
| `111` | SRL | Logical shift right |

## Status Flags

- **Carry:** Addition carry-out, subtraction no-borrow indication, or shifted-out bit.
- **Negative:** Most significant bit of the result.
- **Zero:** Indicates whether the result is zero.
- **Overflow:** Indicates signed arithmetic overflow for ADD and SUB.

## Verification Architecture

The SystemVerilog verification environment includes:

1. **Reference Model** — Independently calculates expected ALU outputs.
2. **Scoreboard** — Compares DUT outputs with reference-model outputs.
3. **Transaction Class** — Generates constrained-random input transactions.
4. **Assertions** — Checks selected output and status-flag properties.
5. **Functional Coverage** — Tracks opcode, operand categories, result categories, shift amounts, and operation/result combinations.
6. **Top-Level Testbench** — Coordinates directed, exhaustive, and randomized testing.

## Verification Methodology

| Test type | Number of checks | Result |
|---|---:|---|
| Directed testing | 18 | PASS |
| Exhaustive testing | 524,288 | PASS |
| Constrained-random testing | 1,000 | PASS |
| **Total** | **525,306** | **PASS** |

**Scoreboard failures:** 0

**Functional covergroup coverage:** 100% (47/47)

## Code Coverage Results

Coverage was collected and analyzed using Verilator 5.054.

### ALU Design Unit

| Coverage metric | Result |
|---|---:|
| Line coverage | 90% (9/10) |
| Toggle coverage | 100% (88/88) |
| Branch coverage | 100% (4/4) |
| Expression coverage | 100% (12/12) |

### Functional Coverage

| Coverage item | Result |
|---|---:|
| Opcode coverage | 100% |
| Operand A categories | 100% |
| Operand B categories | 100% |
| Result categories | 100% |
| Shift amount coverage | 100% |
| Operation/result cross | 100% |
| **Overall covergroup** | **100% (47/47)** |

The uncovered RTL line belongs to the default branch of the opcode case statement. All eight binary opcode values are explicitly handled, so the default branch was not reached during exhaustive testing.

The overall code coverage report also includes testbench and supporting library code; it is distinct from the ALU design-unit coverage.

## Fault Injection Testing

An intentional defect was introduced into a separate copy of the ALU RTL.

Injected modification:

```verilog
result = arith_result[7:0] ^ 8'h01;
```

This flips the least significant bit of every ADD result.

### Fault Injection Results

| Metric | Result |
|---|---:|
| Total scoreboard checks | 525,306 |
| Passed checks | 459,642 |
| Failed checks detected | 65,664 |
| Functional coverage | 100% |
| Fault detection | SUCCESS |

The scoreboard detected the incorrect ADD results using the independent reference model.

The original ALU RTL remained unchanged.

## Final Regression Results

After the fault-injection experiment, the original ALU was rebuilt and tested again.

| Metric | Result |
|---|---:|
| Total checks | 525,306 |
| Passed checks | 525,306 |
| Failed checks | 0 |
| Functional coverage | 100% |
| Final regression | PASS |

## Project Structure

```text
ALU/
├── RTL_DESIGN/
│   ├── alu.v
│   ├── tb_alu.v
│   └── Results/
│       ├── simulation.png
│       ├── waveform.png
│       ├── yosys.png
│       └── yosys_check.log
│
├── DESIGN_VERIFY/
│   ├── ALU_Verification_Plan.md
│   ├── SV_TESTBENCH/
│   │   ├── Assertions/
│   │   ├── Coverage/
│   │   ├── Reference_Model/
│   │   ├── Scoreboard/
│   │   ├── Tests/
│   │   └── alu_tb.sv
│   │
│   ├── FAULT_INJECTION/
│   │   └── alu_faulty.v
│   │
│   └── Reports/
│       ├── ALU_Verification_Report.md
│       ├── Fault_Injection_Report.md
│       ├── coverage_summary.txt
│       └── annotated/
│
├── ALU_Specification.md
├── README.md
└── .gitignore
```

## Tools Used

- Verilog HDL
- SystemVerilog
- Verilator 5.054
- Icarus Verilog
- GTKWave
- Yosys
- Ubuntu 24.04 LTS
- Windows Subsystem for Linux (WSL2)

## Key Learning Outcomes

- Combinational RTL design
- Reference-model-based verification
- Scoreboard implementation
- Constrained-random stimulus generation
- SystemVerilog assertions
- Functional and code coverage analysis
- Exhaustive input-space verification
- Fault injection and defect detection
- Regression testing

## Final Project Status

**RTL Design: Completed**

**Functional Verification: Passed**

**Fault Injection: Successfully Detected**

**Final Regression: Passed — 525,306 checks, zero failures**
