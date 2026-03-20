# 🔥 1-Bit ALU Design in Verilog

This project implements a **1-bit Arithmetic Logic Unit (ALU)** using Verilog HDL. The ALU performs multiple arithmetic and logic operations based on a 3-bit select input.

## 🚀 Features
- Supports 6 operations:
  - AND
  - OR
  - ADD
  - SUBTRACT (using 2's complement)
  - NAND
  - NOR
- Designed using basic logic gates and full adder principles
- Efficient operation selection using `case` statement
- Waveform verification using GTKWave

## 🧠 Working Principle
The ALU takes inputs:
- `A`, `B` → data inputs  
- `Cin` → carry input  
- `Sel[2:0]` → operation selector  

All operations are computed internally, and the required output is selected based on the `Sel` input.

Subtraction is implemented using **2’s complement**:
A - B = A + (~B) + 1

## 📊 Operation Table

| Sel  | Operation |
|------|----------|
| 000  | AND      |
| 001  | OR       |
| 010  | ADD      |
| 011  | SUB      |
| 100  | NAND     |
| 101  | NOR      |

## 🛠️ Tools Used
- Verilog HDL
- Icarus Verilog (iverilog)
- GTKWave

## ▶️ How to Run

```bash
iverilog -o alu alu_1bit.v tb_alu_1bit.v
vvp alu
gtkwave alu.vcd
