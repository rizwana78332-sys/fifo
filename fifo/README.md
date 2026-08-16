# FIFO Using Verilog

## Overview

This project implements a **FIFO (First-In, First-Out) memory** using Verilog HDL.

A FIFO is a memory structure in which the first data written into the memory is the first data read from it.

This project implements an **8-bit wide, 4-entry synchronous FIFO**.

## Features

* 8-bit data width
* 4 memory locations
* Synchronous read and write
* Write enable
* Read enable
* Full flag
* Empty flag
* Reset functionality

## FIFO Operation

Data is written into the FIFO using `wr_en`.

Data is read from the FIFO using `rd_en`.

The order of data is maintained:

```text
First In  →  First Out
```

For example:

```text
Write: 10 → 20 → 30

Read:  10 → 20 → 30
```

## Block Diagram

```text
                 +------------------+
                 |                  |
 DATA_IN ------->|                  |
                 |      FIFO        |-----> DATA_OUT
 WR_EN --------->|                  |
 RD_EN --------->|                  |
 CLK ------------|                  |
 RESET ----------|                  |
                 |                  |
                 +--------+---------+
                          |
                    +-----+-----+
                    |           |
                   FULL       EMPTY
```

## Signals

| Signal     | Direction | Description          |
| ---------- | --------- | -------------------- |
| `clk`      | Input     | Clock signal         |
| `reset`    | Input     | Reset signal         |
| `wr_en`    | Input     | Write enable         |
| `rd_en`    | Input     | Read enable          |
| `data_in`  | Input     | 8-bit input data     |
| `data_out` | Output    | 8-bit output data    |
| `full`     | Output    | FIFO full indicator  |
| `empty`    | Output    | FIFO empty indicator |

## FIFO Memory

The FIFO contains four 8-bit locations:

```text
Location 0
Location 1
Location 2
Location 3
```

The write pointer indicates where new data is stored.

The read pointer indicates which data is read next.

## Project Structure

```text
fifo-project/
├── README.md
├── fifo.v
└── fifo_tb.v
```

### `fifo.v`

Contains the RTL implementation of the FIFO.

### `fifo_tb.v`

Contains the testbench used to verify FIFO write and read operations.

## Simulation

The design can be simulated using:

* Icarus Verilog
* ModelSim
* QuestaSim
* Vivado

### Compile

```bash
iverilog -o fifo_sim fifo.v fifo_tb.v
```

### Run

```bash
vvp fifo_sim
```

## Test Sequence

The testbench writes three values into the FIFO:

```text
10
20
30
```

The values are then read from the FIFO.

Expected read order:

```text
10
20
30
```

## Expected Output

```text
Write 10
Write 20
Write 30

Read = 10
Read = 20
Read = 30
```

The FIFO therefore demonstrates:

```text
FIRST IN  →  FIRST OUT
```

## Result

The FIFO was successfully designed and verified using Verilog HDL.

The simulation confirms that data is read in the same order in which it was written.

## Applications

FIFO memories are commonly used in:

* UART communication
* Data buffering
* Processor interfaces
* Network communication
* Clock-domain crossing
* FPGA designs
* Digital signal processing
* Streaming data systems

## Future Improvements

The project can be extended by adding:

* Parameterized FIFO depth
* Almost-full flag
* Almost-empty flag
* Overflow detection
* Underflow detection
* Asynchronous FIFO
* Separate read and write clocks

## Conclusion

This project demonstrates the design and verification of a synchronous FIFO using Verilog HDL. The FIFO correctly stores and retrieves data according to the First-In, First-Out principle.
