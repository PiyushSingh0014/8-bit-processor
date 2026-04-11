<div align="center">
  
  # 🧠 8-Bit Harvard Processor Design
  
  **A custom-designed 8-bit processor utilizing isolated instruction and data memory paths.**
  
  <p align="center">
    <img src="https://img.shields.io/badge/Language-Verilog_HDL-0540F2?style=for-the-badge&logo=verilog&logoColor=white" alt="Verilog" />
    <img src="https://img.shields.io/badge/Synthesis-Cadence_Genus-E3000F?style=for-the-badge" alt="Cadence Genus" />
    <img src="https://img.shields.io/badge/Simulation-Xilinx_Vivado-26B748?style=for-the-badge" alt="Xilinx Vivado" />
  </p>
</div>

---

## 🚀 Project Overview

This repository contains the RTL design, simulation, and physical synthesis of an **8-bit processor based on the Harvard architecture**. 

Unlike standard Von Neumann architectures, this design physically separates the data and instruction memory paths. This allows the processor to fetch instructions and read/write data simultaneously, significantly optimizing execution speed and overall digital logic efficiency.

## 🛠️ Tech Stack & Tools

* **Hardware Description Language:** Verilog HDL
* **Functional Simulation:** Xilinx Vivado
* **RTL Synthesis & PD:** Cadence Genus (Timing, Power, and Area reports)
* **Version Control:** Git / GitHub

## 🗜️ Architecture Highlights

* **True Harvard Architecture:** Isolated instruction and data memory buses.
* **Word Size:** 8-bit data path and arithmetic logic unit (ALU).
* **Control Unit:** Finite State Machine (FSM) driven execution.

## 📸 Chip Layout & Visuals

Here is the physical layout and structural overview of the processor design:

<div align="center">
  
  ![Processor Layout](images/layout.png)
  
  *(Note: Physical synthesis generated via Cadence tools)*
</div>

## 📂 Repository Structure

| Directory | Description |
| :--- | :--- |
| 📁 `src/` | Contains all Verilog source files (`.v`). |
| 📁 `sim/` | Contains testbenches for behavioral simulation. |
| 📁 `reports/` | Synthesis reports (Timing, Power, Area). |
| 📁 `images/` | Visual assets and layout captures. |

## 🔮 Future Scope

- [ ] Implementation of a multi-stage instruction pipeline.
- [ ] Integration of hardware accelerators for approximate computing tasks.
- [ ] Transitioning to a 16-bit or 32-bit expanded ISA.

---
<div align="center">
  <i>Designed and Synthesized for Advanced Digital Logic Exploration.</i>
</div>