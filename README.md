# ALU – 8-bit Arithmetic Logic Unit

## Overview

An 8-bit combinational Arithmetic Logic Unit implemented using Verilog HDL. The ALU supports eight arithmetic, logical, and shift operations.

## Specifications

- Operand A: 8 bits
- Operand B: 8 bits
- Opcode: 3 bits
- Result: 8 bits
- Status flags: Carry, Negative, Zero, Overflow
- Architecture: Combinational logic

## Supported Operations

| Opcode | Operation | Function |
|---|---|---|
| 000 | ADD | A + B |
| 001 | SUB | A - B |
| 010 | AND | A AND B |
| 011 | OR | A OR B |
| 100 | XOR | A XOR B |
| 101 | NOT | NOT A |
| 110 | SLL | Shift A left |
| 111 | SRL | Shift A right |

## Project Structure

```text
ALU/
├── RTL_Design/
│   ├── alu.v
│   ├── tb_alu.v
│   └── Results/
│       ├── simulation.png
│       ├── waveform.png
│       └── yosys.png
├── SystemVerilog_Verification/
├── UVM_Verification/
├── docs/
│   ├── ALU_Specification.md
│   └── Design_Notes.md
└── README.md
```

## Verification Results

- Directed test cases: 13
- Passed: 13
- Failed: 0
- Verilator lint: Passed
- Yosys structural check: Zero reported problems

## Simulation Results

### Simulation Output

![ALU Simulation](RTL_Design/Results/simulation.png)

### GTKWave Waveform

![ALU Waveform](RTL_Design/Results/waveform.png)

### Yosys Synthesis

![Yosys Results](RTL_Design/Results/yosys.png)

## Tools Used

- Verilog HDL
- Icarus Verilog
- Verilator
- GTKWave
- Yosys

## Future Work

- SystemVerilog constrained-random verification
- Assertions and functional coverage
- UVM-based verification environment
