# Design of MAC Unit in Artificial Neural Network Architecture Using Verilog HDL

## 1. Project Overview

This project presents the design and implementation of a Multiply-Accumulate (MAC) unit for an Artificial Neural Network (ANN) architecture using Verilog HDL.

The design performs multiplication and accumulation operations using an 8-bit Vedic multiplier and a 16-bit accumulator. A sigmoid activation function is included to generate the activation output.

The design is simulated and implemented using Xilinx Vivado and tested on the ZedBoard FPGA.

## 2. Objectives

- Design an 8-bit Vedic multiplier using Verilog HDL.
- Implement a 16-bit MAC accumulator.
- Integrate a sigmoid activation function.
- Verify the functionality through simulation.
- Implement and demonstrate the design on ZedBoard FPGA.

## 3. Block Diagram

The main architecture consists of:

1. Input data (A and B)
2. 8-bit Vedic multiplier
3. 16-bit accumulator
4. Sigmoid activation function
5. Final output (Y)

## 4. Design Specifications

| Parameter | Specification |
|---|---|
| Design | ANN MAC Unit |
| HDL | Verilog HDL |
| Multiplier | 8-bit Vedic Multiplier |
| Accumulator | 16-bit |
| Activation Function | Sigmoid |
| Simulation Tool | Xilinx Vivado |
| FPGA Board | ZedBoard |

## 5. Tools and Technologies

- Verilog HDL
- Xilinx Vivado Design Suite
- ZedBoard FPGA
- RTL Simulation
- FPGA Synthesis and Implementation

## 6. Repository Structure

- `RTL/` – Main Verilog design files
- `Testbench/` – Simulation testbench files
- `Constraints/` – ZedBoard XDC constraints
- `Vivado_Results/` – Vivado simulation and implementation results
- `ZedBoard_Implementation/` – FPGA implementation files
- `Documentation/` – Final project report

## 7. Simulation and Verification

The RTL design is simulated using Xilinx Vivado.

Simulation results are used to examine:
- Multiplier operation
- Accumulator functionality
- Reset and enable operations
- Sigmoid activation output

## 8. FPGA Implementation

The design is implemented on the ZedBoard FPGA using Xilinx Vivado.

The board interface uses switches, push buttons, and LEDs to provide input control and display the output.

## 9. Results

Simulation waveforms, Vivado implementation results, and ZedBoard hardware output photographs are included in the repository.

## 10. Conclusion

The project demonstrates the design of an ANN-based MAC unit using Verilog HDL. The architecture integrates multiplication, accumulation, and sigmoid activation, with simulation and FPGA implementation used to evaluate its functionality.

## 11. Author

Project developed as part of an academic project in Electronics and Communication Engineering.
