# ALU Fault Injection Verification Report

## 1. Objective

Evaluate the effectiveness of the ALU verification environment by deliberately introducing a functional defect into the ADD operation and checking whether the scoreboard detects it.

## 2. Injected Fault

Original statement:

```verilog
result = arith_result[7:0];
```

Modified statement:

```verilog
result = arith_result[7:0] ^ 8'h01;
```

The modification flips the least significant bit of every ADD result.

The fault was introduced only in `DESIGN_VERIFY/FAULT_INJECTION/alu_faulty.v`. The original RTL was not modified.

## 3. Verification Configuration

- DUT: Faulty 8-bit ALU
- Simulator: Verilator 5.054
- Reference model: SystemVerilog
- Checker: Scoreboard
- Test scenarios: Directed, exhaustive, and randomized
- Total checks: 525,306

## 4. Simulation Results

| Metric | Result |
|---|---:|
| Total checks | 525,306 |
| Passed checks | 459,642 |
| Failed checks | 65,664 |
| Functional coverage | 100% |
| Verification result | FAULT DETECTED |

## 5. Failure Analysis

The scoreboard identified differences between expected and actual ALU results.

Example:

```text
Expected Result = 0x84
Actual Result   = 0x85
```

The least significant bit was inverted because of the injected XOR operation.

The scoreboard successfully detected these mismatches.

## 6. Conclusion

The fault-injection experiment successfully demonstrated that the ALU verification environment can detect an intentional functional defect.

The reference model and scoreboard identified incorrect ADD results, producing 65,664 failures across 525,306 checks.

**Final Status: FAULT DETECTED — VERIFICATION ENVIRONMENT PASSED THE FAULT-DETECTION EXPERIMENT.**
