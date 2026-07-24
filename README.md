# FPGA-Based Automatic Dual 7-Segment Counter using Verilog HDL

![Verilog](https://img.shields.io/badge/Language-Verilog-blue)
![FPGA](https://img.shields.io/badge/Platform-Xilinx%20Spartan--7-green)
![Vivado](https://img.shields.io/badge/Tool-Vivado%202025.1-orange)
![Status](https://img.shields.io/badge/Status-Completed-success)

---

## Project Overview

This project implements an **automatic dual 7-segment counter system** on the **AMD Xilinx Spartan-7 FPGA** using **Verilog HDL**.

The design demonstrates the complete FPGA design flow from RTL development to hardware implementation. It includes a debounced push-button reset, clock division, finite state machine (FSM), multiplexed 7-segment display driver, binary LED output, and a final **"FINISHED"** display state after completing the counting sequence.

The project was developed as part of an FPGA internship to strengthen practical knowledge in RTL design, digital system implementation, FPGA programming, and hardware validation.

---

# Features

- Automatic counting from **1 to 10**
- Dual independent 7-segment displays
- Debounced reset button
- 100 MHz to 1 Hz clock divider
- Binary counter output on LEDs
- Multiplexed display driver
- Finite State Machine (FSM)
- "FINISHED" message displayed after counting completes
- Hardware verified on FPGA

---

# Hardware Used

| Component | Details |
|-----------|---------|
| FPGA Board | Real Digital Boolean Board |
| FPGA Device | AMD Xilinx Spartan-7 XC7S50 |
| HDL | Verilog |
| Design Tool | Vivado 2025.1 |
| Constraint File | XDC |

---

# Project Architecture

```
                    +----------------+
                    | 100 MHz Clock |
                    +-------+--------+
                            |
                            v
                  +-------------------+
                  | Reset Debouncer   |
                  +-------------------+
                            |
                            v
                  +-------------------+
                  | 1 Hz Clock Divider|
                  +-------------------+
                            |
                            v
                 +----------------------+
                 | Counter State Machine|
                 +----------------------+
                  |                  |
                  |                  |
                  v                  v
          Binary LED Output   7-Segment Decoder
                                   |
                                   v
                        Multiplexed Display Driver
                                   |
                                   v
                          Dual 7-Segment Display
```

---

# Design Modules

### 1. Reset Debouncer

- Eliminates switch bouncing
- Generates a clean reset pulse
- Prevents multiple resets from one button press

---

### 2. Clock Divider

- Converts the onboard **100 MHz** clock into a **1 Hz** clock.
- Controls the counting speed.

---

### 3. Counter FSM

Implements the counting sequence.

```
1 → 2 → 3 → ... → 10

↓

Left counter increments

↓

Repeat

↓

Display "FINISHED"
```

---

### 4. Seven Segment Decoder

Converts binary values into segment patterns for displaying

```
0-9

and

F
I
n
S
H
E
d
```

---

### 5. Display Multiplexer

Drives multiple digits using time multiplexing.

Benefits:

- Fewer FPGA pins
- Reduced hardware resources
- Flicker-free display

---

# Repository Structure

```
FPGA-Dual-7Segment-Counter
│
├── src
│   └── top.v
│
├── constraints
│   └── board.xdc
│
├── images
│
├── README.md
│
└── LICENSE
```

---

# Demonstration

🎥 **Project Demonstration**

**YouTube Video**

👉 **https://youtu.be/69SBHaYiLj8?si=DRCLESZNva2z1G_S**

---

# Results

Successfully implemented on FPGA.

Implemented Features:

- Automatic Counter
- Clock Divider
- Debounced Reset
- Dual 7-Segment Display
- LED Binary Output
- Multiplexing
- FSM Control

---

# Skills Demonstrated

- Verilog HDL
- RTL Design
- Digital Logic Design
- Finite State Machines
- Clock Division
- Display Multiplexing
- FPGA Implementation
- Xilinx Vivado
- Constraint (XDC) Writing
- Hardware Debugging

---

# Future Improvements

- Parameterizable counter width
- AXI Lite interface
- UART communication
- Interrupt support
- SystemVerilog testbench
- Vivado simulation files
- IP Packaging
- PYNQ integration

---

# Learning Outcomes

Through this project, I gained practical experience in:

- FPGA implementation flow
- RTL design methodology
- Hardware debugging
- Timing-aware digital design
- Display driver implementation
- State machine design
- Clock management
- Constraint development

---

# Acknowledgement

This project was developed during an FPGA internship under the guidance of the internship mentors. It represents hands-on learning in digital hardware design using AMD Xilinx FPGA devices.

---

## Author

**Naveen S Babu**
**Anandhu**
**Ajmal**

Electronics and Communication Engineering

CUSAT

GitHub: https://github.com/NSB2004

---
⭐ If you found this project useful, consider giving it a Star!