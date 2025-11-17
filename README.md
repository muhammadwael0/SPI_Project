# SPI Slave System

## 🧩 Overview

This project implements a **complete SPI Slave system** integrated with an **SP-RAM** and a **SPI Wrapper**.
It was developed as the **final project** for the *Digital IC Design Diploma* to demonstrate a full FPGA design flow — from RTL design and verification to FPGA synthesis, implementation, and testing.

The system allows communication between an SPI Slave and an internal RAM block through a custom SPI Wrapper, all implemented in Verilog and verified using professional EDA tools.

---

## ⚙️ Components

### 1. **SPI Slave**

- Handles serial data communication from the SPI Master.
- Supports standard SPI modes.

### 2. **SP-RAM**

- Single-port RAM used for data storage and retrieval.
- Fully parameterized for data width and depth.
- Accessible via the SPI interface.

### 3. **SPI Wrapper**

- Integrates the SPI Slave and SP-RAM into a single cohesive system.

---

## 🧪 Verification and Simulation

### ✅ **Testbench**

- A self-checking testbench was developed to verify functionality.
- Covered all SPI operations: read, write, and edge cases.
- Waveforms observed and verified using **QuestaSim**.

### 🧰 **Tools Used**

| Tool                  | Purpose                              |
| :-------------------- | :----------------------------------- |
| **QuestaSim**   | RTL Simulation                       |
| **Questa Lint** | Linting & Static Checks              |
| **Vivado**      | Synthesis, Implementation, Bitstream |

### 📈 **FSM Encoding Comparison**

Different FSM encoding styles were explored and analyzed:

- **Binary Encoding**
- **Gray Encoding**
- **One-Hot Encoding**

Simulation and synthesis results were compared for area, timing, and performance impact.

---

## 🔧 FPGA Flow

The complete FPGA design flow was followed step-by-step:

1. **Elaboration**
2. **Synthesis**
3. **Implementation**
4. **Bitstream Generation**
5. **Programming the FPGA Board**

All stages were validated using **Vivado**, and screenshots were captured for documentation purposes.

---

## 🧠 Design Highlights

- Modular, parameterized Verilog design.
- Clean hierarchy and consistent signal naming.
- Verified against multiple FSM encoding schemes.
- Synthesizable and tested on real FPGA hardware.

---

## 🧾 Results Summary

| Stage                | Tool        | Status        |
| -------------------- | ----------- | ------------- |
| Simulation           | QuestaSim   | ✅ Passed     |
| Linting              | Questa Lint | ✅ Clean      |
| Synthesis            | Vivado      | ✅ Successful |
| Implementation       | Vivado      | ✅ Successful |
| Bitstream Generation | Vivado      | ✅ Done       |
| FPGA Testing         | Board Test  | ✅ Verified   |

---

## 👤 Author

**Muhammad Wael**
Digital IC Design Diploma – Final Project

---

## 🧾 Design Report

[SPI Design Report](Design/SPI_Report.pdf)

---

# SPI Slave Verification Environment (UVM-Based)

## 🧩 Overview
This project implements a **UVM-based verification environment** for a complete SPI subsystem consisting of:
- **SPI Slave**
- **SP-RAM**
- **SPI Wrapper**

The verification flow follows **industry-standard UVM methodology**, ensuring modularity, reusability, and full functional coverage.  
All verification stages — from planning to coverage analysis — were completed using **QuestaSim**.

---

## ⚙️ DUT Components
| Module | Description |
|---------|-------------|
| **SPI Slave** | Handles SPI protocol decoding, data shifting, and synchronization. |
| **SP-RAM** | Single-port RAM with configurable depth and width. |
| **SPI Wrapper** | Integrates the SPI Slave and RAM into a unified top-level interface. |

---

## 🔸 Key Features
- **Constrained-Random Stimulus Generation** using UVM sequences and configuration knobs.
- **Reference Models** for both SPI Slave and SP-RAM.
- **Assertions** for protocol and timing checks.
- **Functional Coverage** (covergroups for commands, data paths, and FSM transitions).
- **Code Coverage** analysis via QuestaSim.
- **Passive Environment Reuse** for the integrated SPI Wrapper test.
- **Automated do run file** for auto run the uvm testbench

---

## 📋 Verification Plan
The verification plan defines:
- Functional features to be verified.
- Constrained-random test scenarios.
- Coverage goals.
- Pass/fail criteria.

Verification metrics achieved:
| Metric | Goal | Achieved |
|---------|------|-----------|
| Functional Coverage | 100% | ✅ 100% |
| Code Coverage | ≥ 90% | ✅ 100% |
| Assertion Pass Rate | 100% | ✅ 100% |

---

## 🧰 Tools and Flow

| Step | Tool | Description |
|------|------|--------------|
| Simulation | **QuestaSim** | Run all testcases and collect coverage. |

---

## 🧾 Verification Report

[SPI Verification Report](Verification/SPI_Verification.pdf)

---