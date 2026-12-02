# Synchronous FIFO Design using Verilog HDL

## Overview

This project implements an 8-bit, 8-depth Synchronous FIFO (First-In First-Out) using Verilog HDL.

A FIFO is a memory-based data structure in which the first data written is the first data read. It is commonly used in digital systems for temporary data buffering, clock-cycle management, and communication between hardware modules.

The design uses a single clock for both read and write operations, with independent read and write pointers to manage memory access.

## Design Specifications

| Parameter | Specification |
|---|---|
| Design | Synchronous FIFO |
| HDL | Verilog |
| Data Width | 8 bits |
| FIFO Depth | 8 locations |
| Memory Capacity | 64 bits |
| Clock | Single clock |
| Reset | Synchronous, active-high |
| Read Pointer | 3 bits |
| Write Pointer | 3 bits |
| Occupancy Counter | 4 bits |

## Architecture

The FIFO consists of the following components:

### 1. Memory Array
- 8 memory locations.
- Each location stores 8 bits of data.
- Total storage capacity of 64 bits.

### 2. Write Pointer
- Indicates the memory location where incoming data is stored.
- Increments after an accepted write operation.
- Wraps around from location 7 to location 0.

### 3. Read Pointer
- Indicates the memory location from which data is retrieved.
- Increments after an accepted read operation.
- Wraps around from location 7 to location 0.

### 4. Occupancy Counter
Tracks the number of valid data entries currently stored in the FIFO.

- Increments when only a write is accepted.
- Decrements when only a read is accepted.
- Remains unchanged when both or neither operation is accepted.

### 5. Full and Empty Flags

- `full` becomes HIGH when the occupancy counter reaches 8.
- `empty` becomes HIGH when the occupancy counter reaches 0.

## FIFO Operation

### Write Operation
Data is written into memory when:
- `wr_en = 1`
- `full = 0`

The incoming data is stored at the location indicated by the write pointer.

### Read Operation
Data is retrieved from memory when:
- `rd_en = 1`
- `empty = 0`

The retrieved data is transferred to `data_out`.

### Simultaneous Read and Write
The design supports simultaneous read and write requests when both operations are accepted. In this case, the occupancy counter remains unchanged.

### Pointer Management
Both pointers operate circularly, returning to location 0 after reaching location 7.

## Project Structure

```text
Synchronous-FIFO/
│
├── synchFIFO.v
├── tb_synchFIFO.v
├── README.md
└── wave.vcd
```

| File | Description |
|---|---|
| `synchFIFO.v` | FIFO RTL implementation |
| `tb_synchFIFO.v` | Verilog testbench |
| `README.md` | Project documentation |
| `wave.vcd` | Simulation waveform output |

## Simulation and Verification

The design is simulated using Icarus Verilog and GTKWave.

### Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- VS Code

### Simulation Commands

**Compile:**

```bash
iverilog -g2012 -o sim synchFIFO.v tb_synchFIFO.v
```

**Run simulation:**

```bash
vvp sim
```

**Open waveform:**

```bash
gtkwave wave.vcd
```

## Test Scenarios

The testbench checks the following operations:

1. Synchronous reset.
2. Writing eight data values into the FIFO.
3. Checking the full flag.
4. Reading data in FIFO order.
5. Checking the empty flag.
6. Simultaneous read and write operations.
7. Checking FIFO occupancy after operations.

## Waveform Analysis

GTKWave is used to inspect the simulation signals, including:

- `clk`
- `reset`
- `wr_en`
- `rd_en`
- `data_in`
- `data_out`
- `write_ptr`
- `read_ptr`
- `count`
- `full`
- `empty`

## Future Improvements

- Add parameterized FIFO depth and data width.
- Implement programmable almost-full and almost-empty flags.
- Explore synchronous RAM inference.
- Add randomized and more exhaustive verification.
- Perform RTL synthesis and analyze hardware utilization.
- Explore FIFO implementation in ASIC design flows.

## Learning Outcomes

Through this project, the following RTL design concepts were explored:

- Sequential logic design.
- Clocked procedural blocks.
- Non-blocking assignments.
- Memory arrays in Verilog.
- Pointer-based memory management.
- FIFO control logic.
- Circular buffer implementation.
- RTL simulation and waveform debugging.
- Functional verification using testbenches.

---

**Project Category:** Digital Design / RTL Development  
**Language:** Verilog HDL  
**Design Type:** Synchronous FIFO
