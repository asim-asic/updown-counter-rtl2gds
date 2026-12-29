# 8-bit Up-Down Counter: RTL to GDSII

![License](https://img.shields.io/badge/License-MIT-green)
![Verilog](https://img.shields.io/badge/Verilog-RTL-blue)
![Linted](https://img.shields.io/badge/Linted-Verilator-yellow)
![Formatted](https://img.shields.io/badge/Formatted-Verible-ff69b4)
![UVM](https://img.shields.io/badge/UVM-Passed-brightgreen)
![Signoff](https://img.shields.io/badge/DRC%20%7C%20LVS-Clean-brightgreen)
![PDK](https://img.shields.io/badge/PDK-sky130-orange)
![OS](https://img.shields.io/badge/OS-Linux-brightgreen)

A small design taken through the complete ASIC flow with the SkyWater sky130 PDK: specification, RTL, verification, synthesis, physical design, sign-off, timing exploration and gate-level simulation.

The goal was to learn every stage, so the design is kept small on purpose.

## Highlights

- DRC, LVS and antenna checks passed, GDSII generated
- UVM testbench: 792 scoreboard checks, 0 errors
- Timing met at 5.2 ns (about 192 MHz) with custom SDC constraints
- Gate-level simulation of the final netlist: 304 checks, 0 errors
- Whole flow automated with one command: `make all`

## Layout

![Final layout](docs/layout.png)

## Design

| Port | Direction | Width | Description |
| --- | --- | --- | --- |
| `clk` | input | 1 | Clock |
| `rst_n` | input | 1 | Asynchronous reset, active low |
| `en` | input | 1 | Count enable |
| `up` | input | 1 | 1 = count up, 0 = count down |
| `count` | output | 8 | Counter value |
| `wrap` | output | 1 | High for one cycle after 255 → 0 or 0 → 255 |

## Flow

```mermaid
flowchart LR
  A[Spec] --> B[RTL] --> C[Lint] --> D[Simulation] --> E[UVM]
  E --> F[Synthesis] --> G[Place and route] --> H[Sign-off] --> I[Gate-level sim]
```

| Stage | Tool |
| --- | --- |
| Lint and format | Verilator, Verible |
| Simulation | Icarus Verilog, GTKWave |
| Verification | UVM on Questa Altera Starter FPGA Edition |
| Synthesis | Yosys |
| Physical design and sign-off | OpenLane (OpenROAD, OpenSTA, Magic, Netgen) |
| Layout viewing | KLayout, OpenROAD |

## Verification

- Plain Verilog testbench, checked in the waveform
- UVM environment with driver, monitor, agent, scoreboard and reference model
- Directed sequence for corner cases and a 500-cycle random sequence
- SystemVerilog assertions for reset, hold and wrap behavior
- Manual coverage counters for wrap up, wrap down, hold, direction change and reset while counting

![Waveform](docs/waveform.png)

#### UVM run summary
```
# UVM_INFO @ 0: reporter [RNTST] Running test counter_test...
# UVM_INFO /home/asim-asic/counter/uvm/counter_coverage.sv(23) @ 7920: uvm_test_top.env.cov [COV] wrap_up=7 wrap_down=7 hold=107 dir_change=166 mid_reset=1
# UVM_INFO /home/asim-asic/counter/uvm/counter_scoreboard.sv(40) @ 7920: uvm_test_top.env.scb [SCB] checks=792 errors=0
# UVM_INFO :    6
# UVM_WARNING :    0
# UVM_ERROR :    0
# UVM_FATAL :    0
# [COV]     1
# [RNTST]     1
# [SCB]     1
```
## Results

| Item | Result |
| --- | --- |
| Yosys synthesis | 59 cells, 9 flip-flops, 533 µm² |
| Instance area after place and route | about 825 µm² (60 × 60 µm die) |
| DRC, LVS, antenna | Passed |

### Timing exploration

Input and output delays of 2 ns, clock uncertainty of 0.25 ns.

| Clock | Setup slack | Hold slack | Result |
| --- | --- | --- | --- |
| 7 ns (143 MHz) | +1.878 ns | +0.125 ns | Met |
| 5.2 ns (192 MHz) | +0.056 ns | +0.114 ns | Met |
| 5 ns (200 MHz) | -0.007 ns | +0.112 ns | Setup fails |

At 5 ns the failing path starts at the `up` input and ends at a count flip-flop, in the slow corner (`max_ss_100C_1v60`).

## How to run

```bash
make all       # full flow: format to gate-level simulation
make lint      # Verilator lint
make sim       # plain simulation
make uvm       # UVM verification
make synth     # Yosys synthesis
make openlane  # place and route to GDSII
make timing    # slack and area of the latest run
make gls       # gate-level simulation
make layout    # open the GDS in KLayout
```

Requirements: Verilator, Verible, Icarus Verilog, GTKWave, Questa, Yosys, Docker, OpenLane and the sky130 PDK.

The `Makefile` has two machine-specific settings you can override:

- `PDK`: path to your sky130A folder
- `LIC`: a local license wrapper for Questa; use `make uvm LIC=` if you do not need one

## Repository structure

```
rtl/        counter design
tb/         plain and gate-level testbenches
uvm/        UVM environment and assertions
synthesis/  Yosys script
openlane/   configuration and SDC constraints
netlist/    final gate-level netlist
docs/       screenshots
Makefile    flow automation
```

## Limitations and next steps

- Learning project; the design has not been fabricated
- The simulator edition does not support covergroups, so coverage is counted manually
- Gate-level simulation is functional only, without timing annotation
- Possible next steps: register `en` and `up` to shorten the input path, and try a shared shuttle such as Tiny Tapeout

## License

This project is licensed under the MIT License.

© 2027 Asim Khan (asim-asic)
