# UART Receiver (RX) – RTL to GDSII Flow

## Overview
This repository demonstrates a complete RTL to GDSII implementation of a
UART Receiver (RX) block used in asynchronous serial communication systems.

## Design Features
- UART RX module
- Start bit detection
- 8-bit data reception
- Stop bit checking
- Baud-rate controlled sampling

## Project Structure
- rtl/        : Verilog RTL design
- tb/         : Functional verification
- synthesis/  : Genus synthesis scripts and LEC setup
- netlist/    : Gate-level synthesized netlist
- place_route/: Innovus backend outputs

## Tools Used
- Verilog HDL(incisive)
- Cadence Genus
- Cadence Innovus
- Cadence LEC

## Author
Deepthi D
