# 8-Bit ALU Design and Verification using SystemVerilog

## Project Overview

This project implements an 8-bit Arithmetic Logic Unit (ALU) using Verilog HDL and verifies its functionality using a SystemVerilog testbench.

The ALU performs arithmetic, logical, and shift operations based on a 3-bit select signal. The testbench uses directed and randomized test cases to validate the design through a reference model and automated PASS/FAIL checking.

## Features

- 8-bit input operands (A and B).
- 3-bit operation select signal.
- Eight ALU operations.
- Combinational logic implementation using `always_comb`.
- Directed and randomized verification.
- Reference model for expected output generation.
- Reusable verification task.
- Automated expected-value checking.
- PASS/FAIL reporting.
- Simulation waveform generation using VCD.

## ALU Operations

| Select (`sel`) | Operation | Description |
|---|---|---|
| 000 | ADD | A + B |
| 001 | SUB | A - B |
| 010 | AND | A & B |
| 011 | OR | A \| B |
| 100 | XOR | A ^ B |
| 101 | LEFT SHIFT | A << 1 |
| 110 | RIGHT SHIFT | A >> 1 |
| 111 | NOT | ~A |

## Design Architecture

The project consists of two main modules:

**1. ALU Design (`alu_8_bit.sv`)**
- Accepts two 8-bit operands.
- Decodes the 3-bit select signal.
- Performs the selected operation.
- Produces an 8-bit result.

**2. SystemVerilog Testbench (`alu_8_bit_tb.sv`)**
- Instantiates the ALU as the Device Under Test (DUT).
- Generates directed test cases.
- Generates randomized input combinations.
- Uses a reference model to calculate expected results.
- Compares expected and actual outputs.
- Reports PASS/FAIL status and test summary.

## Verification Methodology

The ALU is verified using the following approach:

1. **Directed Testing:** Tests all eight ALU operations using predefined inputs.
2. **Randomized Testing:** Generates random operand values and operation selections.
3. **Reference Model:** Independently calculates the expected ALU output.
4. **Expected-Value Checking:** Compares the DUT output with the reference model.
5. **PASS/FAIL Reporting:** Identifies successful and failed test cases.

## Test Summary

| Test Type | Number of Tests |
|---|---:|
| Directed Testing | 8 |
| Randomized Testing | 10 |
| Total | 18 |

*Expected test count. Update the results based on your actual simulation.*

## Tools Used

- Verilog HDL
- SystemVerilog
- Icarus Verilog
- GTKWave

## Project Structure

```text
8-bit-ALU-SystemVerilog/
│
├── alu_8_bit.sv
├── alu_8_bit_tb.sv
├── 8_Bit_ALU.vcd
└── README.md
```


## Expected Output

## Expected Output

```text
DIRECTED TESTING

PASS: A=14 B=0a SEL=000 EXPECTED=1e ACTUAL=1e
PASS: A=14 B=0a SEL=001 EXPECTED=0a ACTUAL=0a
PASS: A=01 B=03 SEL=010 EXPECTED=01 ACTUAL=01
PASS: A=01 B=03 SEL=011 EXPECTED=03 ACTUAL=03
PASS: A=01 B=03 SEL=100 EXPECTED=02 ACTUAL=02
PASS: A=08 B=00 SEL=101 EXPECTED=10 ACTUAL=10
PASS: A=08 B=00 SEL=110 EXPECTED=04 ACTUAL=04
PASS: A=aa B=00 SEL=111 EXPECTED=55 ACTUAL=55

RANDOMIZED TESTING

PASS: A=92 B=40 SEL=000 EXPECTED=d2 ACTUAL=d2
PASS: A=31 B=86 SEL=110 EXPECTED=18 ACTUAL=18
PASS: A=32 B=09 SEL=100 EXPECTED=3b ACTUAL=3b
PASS: A=86 B=bb SEL=100 EXPECTED=3d ACTUAL=3d
PASS: A=f6 B=c6 SEL=111 EXPECTED=09 ACTUAL=09
PASS: A=63 B=62 SEL=010 EXPECTED=62 ACTUAL=62
PASS: A=f2 B=3b SEL=000 EXPECTED=2d ACTUAL=2d
PASS: A=c7 B=f9 SEL=011 EXPECTED=ff ACTUAL=ff
PASS: A=74 B=62 SEL=101 EXPECTED=e8 ACTUAL=e8
PASS: A=5e B=16 SEL=001 EXPECTED=48 ACTUAL=48


TEST SUMMARY

Total Tests : 18
Passed      : 18
Failed      : 0

FINAL STATUS: ALL TESTS PASSED
```


## Learning Outcomes

Through this project, I gained practical experience in:

- Designing combinational digital circuits using Verilog HDL.
- Implementing arithmetic and logical operations.
- Developing SystemVerilog testbenches.
- Understanding directed and randomized testing.
- Building reference models for functional verification.
- Implementing automated result checking.
- Analyzing simulation waveforms and debugging functional errors.
