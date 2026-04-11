<div align="center">
  
  # ⚙️ Advanced 8-Bit Digital Logic & Processor Design
  
  **RTL Design, Simulation, Synthesis, and Physical Design of pipelined and non-pipelined 8-bit arithmetic units.**
  
  <p align="center">
    <img src="https://img.shields.io/badge/Language-Verilog_HDL-0540F2?style=for-the-badge&logo=verilog&logoColor=white" alt="Verilog" />
    <img src="https://img.shields.io/badge/Synthesis-Cadence_Genus-E3000F?style=for-the-badge" alt="Cadence Genus" />
    <img src="https://img.shields.io/badge/Simulation-Xilinx_Vivado-26B748?style=for-the-badge" alt="Xilinx Vivado" />
  </p>
</div>

---

## 🚀 Project Overview

This repository contains a comprehensive suite of 8-bit digital arithmetic and logic units, culminating in the foundational components for an advanced processor architecture. 

A primary focus of this project is the comparative analysis of **Pipelined vs. Non-Pipelined** architectures. Every major component has been developed in both variants to evaluate trade-offs in maximum clock frequency, throughput, area, and power consumption.

## 🛠️ Tech Stack & Workflow

For every module in this repository, the following full-custom ASIC/FPGA design flow was executed:
1. **RTL Design:** Verilog HDL
2. **Functional Simulation:** Xilinx Vivado & Cadence Simulation
3. **Logic Synthesis:** Cadence Genus (Extracting Area, Power, and Timing reports)
4. **Physical Design (PD):** Floorplanning, placement, and routing for the final layouts.

## 📂 Repository Structure

| Component Directory | Description |
| :--- | :--- |
| 📁 `8_bit_non_restoring_divider/` | 8-bit Divider utilizing the non-restoring algorithm. |
| 📁 `8_bit_recursive_doubling_based_CLA/` | Carry Look-Ahead Adder optimized with recursive doubling. |
| 📁 `8_bit_shifter/` | Logical and Arithmetic shift units. |
| 📁 `8x8_bit_wallace_tree_multiplier/` | High-speed 8x8 multiplier using Wallace Tree reduction. |
| 📁 `elementary_units/` | Basic logic gates and foundational sub-modules. |
| 📁 `PD/` | Physical Design implementations and layout databases. |

*(Note: Inside each component folder, you will find isolated environments for **With Pipeline** and **Without Pipeline** implementations, alongside their respective Vivado/Cadence simulation and synthesis data).*

## 📸 Processor Physical Layout

Below is the generated physical layout (PD) for the design, highlighting the final placement and routing:

<div align="center">
  
  ![Processor Layout](layout.png)
  
  *(Generated via Cadence Physical Design Tools)*
</div>

## 🔬 Key Architectural Features

* **Pipelining:** Deep pipeline registers inserted into the Wallace Tree and Divider modules to drastically reduce the critical path delay.
* **Wallace Tree Reduction:** Optimized partial product reduction to accelerate multiplication compared to standard array multipliers.
* **Recursive Doubling CLA:** Logarithmic depth carry-computation for high-speed addition.

---
<div align="center">
  <i>Designed, simulated, and synthesized for advanced hardware architecture exploration.</i>
</div>