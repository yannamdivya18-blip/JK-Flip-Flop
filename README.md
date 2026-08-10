# JK Flip-Flop using Verilog

## Description

This project implements a JK flip-flop using Verilog HDL.

The JK flip-flop has:

- Clock input
- Reset input
- J input
- K input
- Q output
- Qbar output

The output changes on the positive edge of the clock.

## Truth Table

| J | K | Q(next) | Operation |
|---|---|---------|-----------|
| 0 | 0 | Q       | Hold      |
| 0 | 1 | 0       | Reset     |
| 1 | 0 | 1       | Set       |
| 1 | 1 | ~Q      | Toggle    |

## Files

```text
jk_flipflop/
├── README.md
├── jk_flipflop.v
└── tb_jk_flipflop.v