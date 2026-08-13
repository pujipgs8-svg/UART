# UART Transmitter in Verilog

This project implements a basic UART Transmitter.

Configuration:
- 8-bit data
- 1 start bit
- 1 stop bit
- No parity
- LSB transmitted first

Inputs:
- clk
- rst
- tx_start
- tx_data[7:0]

Outputs:
- tx
- busy

Files:
- uart_tx.v       : UART transmitter
- uart_tx_tb.v    : Testbench

The testbench transmits ASCII character 'A' (8'h41).
