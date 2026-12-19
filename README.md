# SPI Slave with Single-Port RAM

A synthesizable Verilog RTL implementation of an **SPI Slave Controller** interfaced with a **Single-Port Synchronous RAM**, designed, verified, linted, and implemented on a **Xilinx Artix-7 (Basys 3)** FPGA (`xc7a35ticpg236-1L`) using **QuestaSim**, **Questa Lint**, and **Xilinx Vivado 2018.2**.

---

## Architecture Overview

The top-level module `slave_ram` connects an FSM-driven SPI Slave serial interface (`slave`) to a configurable 256×8 single-port RAM (`Ram`).

![Block Diagram](block.jpeg)

### Interface & Internal Signals

| Signal | Width | Direction | Description |
| :--- | :---: | :---: | :--- |
| `clk` | 1 | Input | System clock |
| `rst_n` | 1 | Input | Active-low synchronous/asynchronous reset (mapped to switch) |
| `SS_n` | 1 | Input | Active-low Slave Select (mapped to switch) |
| `MOSI` | 1 | Input | Master Out Slave In serial data (mapped to switch) |
| `MISO` | 1 | Output | Master In Slave Out serial data (mapped to LED) |
| `rx_data` / `din` | 10 | Internal | Parallel command/address/data bus from SPI Slave to RAM |
| `rx_valid` | 1 | Internal | Valid strobe indicating `rx_data` is ready for RAM write/address latch |
| `tx_data` / `dout` | 8 | Internal | Parallel read data bus from RAM to SPI Slave |
| `tx_valid` | 1 | Internal | Valid strobe indicating `tx_data` is ready for serial transmission |

---

## FSM Design & Encoding Analysis

The SPI Slave controller (`slave.v`) is implemented as a 5-state Finite State Machine controlling protocol framing and RAM handshaking:

* `IDLE` → `CHK_CMD` → `WRITE` / `READ_ADD` / `READ_DATA`

Three FSM encodings were evaluated (`gray`, `one_hot`, and `sequential`). **One-Hot encoding** (`(* fsm_encoding = "one_hot" *)`) was synthesized and selected for final implementation, mapping the state register `cs_reg` as follows:

| State | Previous Encoding | One-Hot Encoding |
| :--- | :---: | :---: |
| `IDLE` | `000` | `00001` |
| `CHK_CMD` | `010` | `10000` |
| `WRITE` | `001` | `01000` |
| `READ_ADD` | `011` | `00100` |
| `READ_DATA` | `100` | `00010` |

---

## Verification & Linting

* **Simulation (QuestaSim):** Verified with a directed testbench exercising state transitions, serial-to-parallel write commands, read address latching, and parallel-to-serial RAM readback via `MISO`. Automated using a standalone `.do` script.
  * ![QuestaSim Waveform](pic/waveform2.png)
* **Static Analysis (Questa Lint 2021.1):** Checked hierarchy, RTL design style, and multi-driven nets prior to synthesis.
  * ![Questa Lint Report](pic/linting.png)

---

## Synthesis & Implementation Results

**Target Device:** Xilinx Artix-7 `xc7a35ticpg236-1L` (Basys 3)  
**Tool:** Vivado 2018.2  
**Constraints:** `Constraints_basys3.xdc` (`rst_n`, `SS_n`, `MOSI` → switches; `MISO` → LED; `sys_clk_pin`)

### Timing Summary

All user-specified timing constraints are met with **0 failing endpoints**:

| Stage | WNS (Setup) | TNS | WHS (Hold) | THS | WPWS (Pulse Width) | Total Endpoints |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Post-Synthesis** | `6.710 ns` | `0.000 ns` | `0.142 ns` | `0.000 ns` | — | 95 |
| **Post-Implementation** | `6.774 ns` | `0.000 ns` | `0.112 ns` | `0.000 ns` | `4.500 ns` | 96 |

*Critical Path (Post-Synthesis):* `slave1/s1/PO_reg[6]/C` → `ram1/mem_reg...BWRADDR[10]` (1 logic level, 2 routes, **2.544 ns** total delay).

### Resource Utilization (`slave_ram`)

| Resource | Used | Available | Utilization |
| :--- | :---: | :---: | :---: |
| **Slice LUTs** | 43 | 20,800 | < 1% |
| **Slice Registers (FF)** | 34 | 41,600 | < 1% |
| **Block RAM Tile** | 0.5 | 50 | 1% |
| **Bonded IOB** | 5 | 106 | ~4.7% |
| **BUFGCTRL** | 1 | 32 | ~3.1% |

*Module Breakdown:* `slave1` utilizes 34 LUTs and 26 Slice Registers; `ram1` utilizes 6 LUTs and 0.5 Block RAM Tile.

### Hardware Artifacts & Visuals

 FPGA Device Placement 
 ![Device View](pic/implementation/device.png) 

* **Bitstream Generation:** Completed cleanly (`write_bitstream Complete`) with **0 errors** and **0 critical warnings** in the Vivado Messages tab.

---
