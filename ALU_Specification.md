# Project 01: 8-bit Arithmetic Logic Unit

## 1. Objective

Design and verify an 8-bit combinational ALU using Verilog RTL.
The verification environment will use SystemVerilog and UVM.

## 2. Design characteristics

- Architecture: Combinational ALU
- Data width: 8 bits
- Opcode width: 3 bits
- Number of operations: 8
- Status flags: Carry, Negative, Zero, Overflow
- Clock: Not required
- Reset: Not required

## 3. Input interface

| Signal | Width | Description |
|---|---:|---|
| A | 8 bits | First operand |
| B | 8 bits | Second operand |
| opcode | 3 bits | Operation selection |

## 4. Output interface

| Signal | Width | Description |
|---|---:|---|
| result | 8 bits | Selected operation result |
| carry | 1 bit | Carry/no-borrow/shifted-out status |
| negative | 1 bit | Most significant result bit |
| zero | 1 bit | Indicates a zero result |
| overflow | 1 bit | Signed arithmetic overflow |

## 5. Operation table

| Opcode | Operation | Function |
|---|---|---|
| 000 | ADD | A + B |
| 001 | SUB | A - B |
| 010 | AND | Bitwise AND |
| 011 | OR | Bitwise OR |
| 100 | XOR | Bitwise XOR |
| 101 | NOT | Bitwise NOT of A |
| 110 | SLL | Logical left shift of A |
| 111 | SRL | Logical right shift of A |

## 6. Operation details

- ADD uses unsigned 9-bit extended addition to preserve carry-out.
- SUB uses two's complement subtraction.
- NOT operates on A; B is ignored.
- SLL and SRL use B[2:0] as the shift amount.
- Shift amounts range from 0 to 7.
- All operation results are 8 bits.

## 7. Flag definitions

### Carry (C)

- ADD: Ninth bit of the extended addition result.
- SUB: 1 when unsigned A >= B (no borrow).
- SLL: Last bit shifted out, for nonzero shift amounts.
- SRL: Last bit shifted out, for nonzero shift amounts.
- AND, OR, XOR, NOT: 0.
- Shift by zero: 0.

### Negative (N)

N = result[7].

### Zero (Z)

Z = 1 when result == 8'b00000000; otherwise 0.

### Overflow (V)

For ADD:

V = ~(A[7] ^ B[7]) & (A[7] ^ result[7])

For SUB:

V = (A[7] ^ B[7]) & (A[7] ^ result[7])

For logical and shift operations, V = 0.

## 8. Result and flag behavior

N and Z are calculated from the final 8-bit result for every operation.

C and V follow the operation-specific rules defined above.

## 9. RTL coding requirements

- Use synthesizable Verilog.
- Use combinational logic.
- Use complete assignments to avoid latch inference.
- Preserve arithmetic carry-out using extended-width calculations.
- Keep the RTL and verification reference model separate.

## 10. Verification plan

The verification environment will include:

- Directed testing
- Boundary-value testing
- Self-checking SystemVerilog testbench
- Independent reference model
- Constrained-random testing
- SystemVerilog Assertions
- Functional coverage
- UVM environment
- Regression testing
- Waveform analysis
