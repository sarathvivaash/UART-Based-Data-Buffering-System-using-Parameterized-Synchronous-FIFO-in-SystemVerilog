# UART-Based Data Buffering System Using a Parameterized Synchronous FIFO

A UART receiver connected to a parameterized synchronous FIFO, written in SystemVerilog and evaluated with AMD Vivado 2025.2.

## Overview

The design receives asynchronous serial UART data, converts each frame into an 8-bit parallel word, and stores received bytes in a synchronous FIFO. A consumer controls FIFO reads through `read_enable`; `empty` and `full` indicate FIFO status.

## Architecture

- **UART receiver (`uart_rx.sv`)** — 100 MHz system clock, 115200 baud, start/data/stop-bit FSM, LSB-first data capture, one-cycle `data_valid` pulse, and a two-flop synchronizer on the asynchronous RX input.
- **Synchronous FIFO (`sync_fifo.sv`)** — parameterized data width and depth, full/empty status, guarded read/write operations, simultaneous legal read/write handling, and explicit pointer wrap for non-power-of-two depths.
- **Top level (`uart_fifo_top.sv`)** — connects the UART receiver to the FIFO write interface and exposes FIFO read and status signals.

The UART bit period uses integer division: 100 MHz / 115200 baud = 868 clock cycles per bit.

## Verification

Separate SystemVerilog testbenches are provided for the UART receiver, FIFO, and integrated top-level design:

- `uart_rx_tb.sv`
- `sync_fifo_tb.sv`
- `uart_fifo_top_tb.sv`

The integrated simulation sends test bytes `0x55`, `0xA5`, `0xFF`, and `0x00` and checks that received bytes are buffered and read in order. Waveform images are in [output waveforms](output%20waveforms/).

## Vivado implementation

The project was synthesized, placed, routed, and analyzed in Vivado 2025.2 for the selected Artix-7 target `xc7a12ticsg325-1L`.

| Metric | Routed result |
|---|---:|
| Clock constraint | 10 ns (100 MHz) |
| Worst negative slack (WNS) | +6.097 ns |
| Total negative slack (TNS) | 0 ns |
| Worst hold slack (WHS) | +0.105 ns |
| Total hold slack (THS) | 0 ns |
| Slice LUTs | 57 (0.71%) |
| Slice registers | 59 (0.37%) |
| LUTs used as distributed memory | 6 |
| Block RAM tiles | 0 |
| DSPs | 0 |
| BUFGCTRL | 1 |
| DRC checks found | 0 |

The FIFO storage was inferred using distributed LUT memory in this implementation; no block RAM tiles were used.

Detailed reports are stored in [reports/](reports/):
- Routed timing summary
- Routed implementation utilization
- Routed clock utilization
- Routed design-rule check (DRC)

### Timing-analysis scope

The timing summary reports that the user-specified clock constraint is met. It also reports 3 input ports without input-delay constraints and 10 output ports without output-delay constraints. Therefore, the reported slack should be interpreted as the result for the constrained clocked paths; external interface timing has not been fully constrained.

## Constraints

- `constraints/clock_constraints.xdc` defines the 100 MHz clock.
- `constraints/experimental_pins.xdc` contains experimental package-pin and I/O-standard assignments used during implementation work.

**Hardware note:** No physical FPGA board was available. Pin assignments and 3.3 V bank/configuration assumptions in `experimental_pins.xdc` have not been validated against a board schematic or electrical specifications. They are included for reference only and must not be treated as a board-ready constraints file. No physical programming or hardware validation is claimed.

## Tools

- SystemVerilog
- AMD Xilinx Vivado 2025.2
- Tcl / XDC

## Current limitations and possible extensions

- The UART-to-FIFO path does not currently expose an overflow flag; if the FIFO is full when a byte arrives, that byte can be dropped.
- Add explicit overflow reporting and back-pressure or flow control.
- Add an asynchronous FIFO or a bus interface (AXI/APB).
- Validate pin assignments and I/O standards against a specific FPGA board before hardware testing.
