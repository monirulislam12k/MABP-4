# MABP-4
### Mode-Adaptive Bit-Precision Processor

MABP-4 is a 4-bit research processor implemented in Verilog HDL.
It explores runtime-selectable parallel and bit-serial arithmetic
execution within a single processor architecture.

The project includes RTL design, an instruction set, simulation
testbenches, synthesis artifacts, and SkyWater SKY130 physical-design
results generated using LibreLane.

> **Project status:** Functional RTL integration and simulation
> regression completed. Physical implementation results are available.
> Formal equivalence verification remains incomplete.

---

## 1. Research Motivation

Conventional small processors generally use a fixed datapath width
and arithmetic execution structure.

MABP-4 explores a different approach: selecting between two arithmetic
execution modes at runtime.

- **Parallel mode:** processes all 4 operand bits in one ALU operation.
- **Serial mode:** processes one bit per cycle over four processing cycles.

The goal is to investigate the trade-offs between execution latency,
hardware area, timing, and power.

The architecture is intended as an educational and experimental
research platform. Its results should not be interpreted as proof
that one mode is universally more efficient.

## 2. Architecture

| Component | Configuration |
|---|---|
| Data width | 4 bits |
| Instruction width | 16 bits |
| General register count | 8 |
| Program counter | 8 bits |
| Instruction memory | 256 × 16 |
| Data memory | 16 × 4 |
| Flags | Z, C, N, V |
| Execution architecture | Multicycle FSM |
| ALU execution modes | Parallel and serial |

Register R0 is hardwired to zero. R1–R7 are general-purpose registers.

MABP-4 uses separate instruction and data memories (Harvard-style
organization).

### Main RTL modules

- `mabp4_top.v` — processor integration
- `control_unit.v` — multicycle control FSM
- `instruction_decoder.v` — instruction decoding
- `instruction_register.v` — instruction storage
- `program_counter.v` — program sequencing and branching
- `register_file.v` — register storage
- `parallel_alu.v` — 4-bit parallel arithmetic and logic
- `serial_alu.v` — iterative bit-serial arithmetic and logic
- `alu_input_mux.v` and `alu_output_mux.v` — ALU datapath selection
- `flags_register.v` — condition flags
- `branch_condition_unit.v` — branch evaluation
- `address_generation_unit.v` — data-memory address calculation
- `data_memory.v` — data storage
- `writeback_mux.v` — register writeback selection
- `alu_control.v` — ALU operation control

## 3. Parallel and Serial Execution

### Parallel mode

The parallel ALU processes four bits in one processing cycle.

### Serial mode

The serial ALU processes one bit per processing cycle using internal
shift registers, a partial-result register, carry state, and a bit
counter. A 4-bit operation requires four processing cycles.

These figures describe ALU processing cycles, not total processor
instruction latency. Fetch, decode, control, and writeback overhead
must also be considered.

The processor supports runtime mode selection through SETMODE.

Serial execution may reduce some combinational hardware requirements,
but additional cycles can increase total energy. Power and energy
claims require controlled measurements under comparable workloads
and switching activity.

## 4. Instruction Set

### Instruction formats

**R-format**

`[15:12] OPCODE | [11:9] RD | [8:6] RS1 | [5:3] RS2 | [2:0] FUNC`

**I-format**

`[15:12] OPCODE | [11:9] RD | [8:6] RS | [5:0] IMM`

**B-format**

`[15:12] OPCODE | [11:9] COND | [8:0] OFFSET`

### Opcodes

| Opcode | Instruction | Format |
|---|---|---|
| 0 | ALU register operations | R |
| 1 | ADDI | I |
| 2 | ANDI | I |
| 3 | ORI | I |
| 4 | LDI | I |
| 5 | LD | I |
| 6 | ST | I |
| 7 | BR | B |
| 8 | XORI | I |
| 9 | SETMODE | I |
| A | HALT | — |
| B | NOP | — |
| C–F | Reserved | — |

### ALU functions

| Function | Operation |
|---|---|
| 000 | ADD |
| 001 | SUB |
| 010 | AND |
| 011 | OR |
| 100 | XOR |
| 101 | NOT |
| 110 | SHL1 |
| 111 | SHR1 |

### Flags

The processor maintains four flags:

- Z — Zero
- C — Carry / no-borrow for subtraction
- N — Negative
- V — Signed overflow

For subtraction, C = 1 indicates no borrow.

## 5. Repository Structure

```text
MABP-4/
├── rtl/                  # Processor RTL modules
├── tb/                   # Unit-level testbenches
│   └── integration/      # Processor integration tests
├── sim/                  # Simulation and formal scripts
│   └── formal/           # EQY configurations and artifacts
├── physical/
│   ├── mabp4/            # Processor physical-design setup
│   ├── parallel_alu/     # Parallel ALU benchmark setup
│   └── serial_alu/       # Serial ALU benchmark setup
├── results/
│   └── physical/         # Preserved final physical outputs
├── reports/              # Synthesis and implementation reports
├── presentation/         # Demonstration and monitoring tools
└── README.md

## 6. Build and Run

Requirements: Icarus Verilog (`iverilog`, `vvp`); Yosys for synthesis; LibreLane 3.x and Sky130A for physical design; Python 3 for presentation utilities.

Compile the top-level processor from the repository root:

```bash
mkdir -p sim
iverilog -g2012 -Wall -s mabp4_top -o sim/mabp4_top_compile rtl/*.v
```

Run the integration regression:

```bash
chmod +x sim/run_integration_regression.sh
./sim/run_integration_regression.sh
```

The recorded latest integration run passed 14/14 tests with zero failures. Re-run the command to verify the checked-out revision. Testbench sources are under `tb/` and `tb/integration/`.

## 7. Physical Design Results

Final implementation outputs are preserved in `results/physical/`. The recorded runs used LibreLane 3.0.17 and the Sky130A `sky130_fd_sc_hd` standard-cell library.

| Design | Standard-cell area (µm²) | Core area (µm²) | Estimated power (µW) | Cells |
|---|---:|---:|---:|---:|
| MABP-4 processor benchmark | 10,681.5 | 27,552.7 | 697.811 | 1,299 |
| Parallel ALU benchmark | 1,771.7 | 3,942.53 | 147.944 | 209 |
| Serial ALU benchmark | 1,944.36 | 4,264.09 | 186.646 | 207 |

The processor benchmark uses a fixed benchmark instruction-memory wrapper. These are benchmark-specific implementation results, not universal characteristics of every MABP-4 program.

Power values are tool estimates (vectorless in these runs), not measured silicon power or energy per operation. Do not interpret the ALU power figures as energy-per-operation measurements. Meaningful comparisons require consistent constraints, library, tool versions, corners, and benchmark conditions.

The recorded full physical-design runs completed with DRC, LVS, and antenna checks passing. Final outputs are preserved under `results/physical/`.

## 8. Verification Status

- Latest recorded processor integration regression: 14/14 tests passed.
- Parallel ALU functional tests exhaustively covered 2,048 operand/operation combinations.
- Serial ALU tests covered arithmetic, logic, shifts, control, and reset behaviour.
- Physical implementation outputs are preserved for the processor and both ALU benchmarks.
- **Formal equivalence is not yet proven.** Experimental EQY runs encountered setup/tool issues and inconclusive bounded proofs. These attempts must not be treated as a formal pass.

Re-run the available tests after making changes; recorded results do not automatically validate later revisions.

## 9. Limitations and Research Notes

MABP-4 is a small 4-bit research processor prototype. It is non-pipelined and multi-cycle, with runtime-selectable parallel and serial ALU modes. Parallel mode processes a 4-bit operation in one ALU processing cycle; serial mode processes one bit per cycle over four processing cycles. These counts exclude instruction fetch, decode, and other processor-control overhead.

Bit-serial execution may reduce some combinational hardware in certain designs, but it can require more cycles and does not automatically reduce total power or energy. Results here are benchmark-specific estimates.

The project is intended for educational and research exploration. Architectural novelty claims require a separate prior-art review and controlled comparison against clearly defined baselines.

## 10. Reproducibility

1. Clone the repository.
2. Install the tools listed in Section 6.
3. Compile the top-level RTL.
4. Run the integration regression.
5. For physical-design reproduction, use the configuration and SDC files under `physical/` with the documented PDK and tool versions.
6. Compare results only against runs using equivalent constraints and flow settings.

When sharing reproduced results, report tool versions, commands, and any configuration changes.
