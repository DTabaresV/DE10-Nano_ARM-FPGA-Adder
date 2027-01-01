# DE10-Nano ARM-FPGA Adder

Hardware/software co-design project targeting the **Terasic DE10-Nano** development board and its **Intel Cyclone V SoC**.

The long-term goal is to control a custom VHDL arithmetic unit from the dual-core ARM Cortex-A9 Hard Processor System (HPS) through memory-mapped registers.

> **Project status:** The standalone 8-bit FPGA adder has been designed, synthesized, and functionally simulated. ARM-to-FPGA communication is not yet implemented.

## Project Objectives

- Design a reusable unsigned 8-bit combinational adder in VHDL.
- Verify its behavior using a self-checking VHDL testbench.
- Integrate the adder into an HPS-accessible FPGA peripheral.
- Develop a bare-metal C application on the ARM Cortex-A9 to write operands and read the computed result.
- Document the hardware/software integration and verification process.

## Hardware and Development Tools

| Component | Details |
|---|---|
| Development board | Terasic DE10-Nano |
| SoC | Intel Cyclone V SoC |
| FPGA device | 5CSEBA6U23I7 |
| Processor | Dual-core ARM Cortex-A9 HPS |
| Hardware description | VHDL |
| Arithmetic library | IEEE numeric_std |
| FPGA development | Quartus Prime Lite 25.1 |
| Simulation | Questa Altera FPGA Starter Edition 2025.2 |
| Version control | Git and GitHub |

## Current Hardware Design

The `adder_8bit` entity implements an unsigned combinational addition.

### Input and Output Signals

| Signal | Direction | Data Type | Width |
|---|---|---|---|
| A | Input | unsigned | 8 bits |
| B | Input | unsigned | 8 bits |
| C | Output | unsigned | 9 bits |

The arithmetic operation is:

C = A + B

Both input operands represent unsigned integers between 0 and 255.

The output is 9 bits wide to preserve the carry-out.

The maximum possible result is:

255 + 255 = 510

### Design Characteristics

- Purely combinational logic.
- No clock signal required.
- No finite-state machine.
- No internal registers.
- Arithmetic implemented using IEEE `numeric_std`.
- Operand width extension before addition.

The VHDL source code is available at:

`hardware/rtl/adder_8bit.vhd`

## Functional Verification

A self-checking VHDL testbench has been developed to validate the adder.

The testbench applies input stimuli and automatically verifies the expected output using VHDL assertions.

Testbench file:

`hardware/simulation/tb_adder_8bit.vhd`

### Simulation Results

| Test | Operand A | Operand B | Expected Result | Observed Result | Status |
|---|---:|---:|---:|---:|---|
| Basic addition | 2 | 3 | 5 | 5 | PASS |
| Intermediate values | 100 | 50 | 150 | 150 | PASS |
| Carry verification | 255 | 1 | 256 | 256 | PASS |
| Maximum addition | 255 | 255 | 510 | 510 | PASS |

All four test cases produced the expected results in Questa.

The simulation confirms that the 9-bit output correctly represents results exceeding the 8-bit input range.

These tests validate the selected input combinations but do not constitute exhaustive verification.

### Synthesis Results

The standalone adder was synthesized using Quartus Prime Lite 25.1.

Target FPGA:

`5CSEBA6U23I7`

Synthesis status:

- Analysis & Synthesis: Successful.
- Errors: 0.
- The combinational design was recognized by Quartus.

## Repository Structure

```text
DE10-Nano_ARM-FPGA-Adder/
│
├── hardware/
│   ├── rtl/
│   │   └── adder_8bit.vhd
│   │
│   ├── simulation/
│   │   └── tb_adder_8bit.vhd
│   │
│   └── quartus/
│       ├── DE10_Nano_Adder.qpf
│       └── DE10_Nano_Adder.qsf
│
├── software/
│   ├── src/
│   └── include/
│
├── docs/
│
├── README.md
├── LICENSE
└── .gitignore
```

The repository separates hardware design, simulation, software development, and technical documentation.

Generated synthesis databases, simulation outputs, temporary files, and local license files are excluded using `.gitignore`.

## Reproducing the Simulation

To reproduce the standalone adder verification:

1. Install a compatible version of Quartus Prime Lite.
2. Install Questa Altera FPGA Starter Edition.
3. Configure the required Questa license locally.
4. Open the Quartus project:

   `hardware/quartus/DE10_Nano_Adder.qpf`

5. Verify the target FPGA device:

   `5CSEBA6U23I7`

6. Set `adder_8bit` as the synthesis top-level entity.
7. Run Analysis & Synthesis.
8. Configure `tb_adder_8bit` as the simulation top-level entity.
9. Launch RTL Simulation using Questa.
10. Inspect the following signals:

    - `tb_A`
    - `tb_B`
    - `tb_C`

11. Verify the simulation results and check for assertion errors.

The testbench is intended exclusively for simulation and is not synthesized into FPGA hardware.

## Hardware/Software Co-Design Roadmap

### Phase 1: FPGA Arithmetic Unit

- [x] Create and organize the GitHub repository.
- [x] Configure the Quartus project for the DE10-Nano.
- [x] Implement the unsigned 8-bit VHDL adder.
- [x] Synthesize the standalone arithmetic unit.
- [x] Develop a self-checking VHDL testbench.
- [x] Verify four arithmetic operations using Questa.

### Phase 2: Extended Verification

- [ ] Add further arithmetic test cases.
- [ ] Verify additional boundary conditions.
- [ ] Consider exhaustive verification of all input combinations.

### Phase 3: ARM-FPGA Interface

- [ ] Design an FPGA register interface.
- [ ] Define operand and result registers.
- [ ] Integrate the arithmetic unit using Platform Designer.
- [ ] Configure an appropriate HPS-to-FPGA bridge.
- [ ] Establish the memory-mapped register address map.

### Phase 4: ARM Cortex-A9 Software

- [ ] Configure the bare-metal ARM development environment.
- [ ] Develop a C application for the Cortex-A9.
- [ ] Implement memory-mapped register access.
- [ ] Write operands from ARM to FPGA.
- [ ] Read the arithmetic result from FPGA.

### Phase 5: System Integration

- [ ] Deploy the integrated design to the DE10-Nano.
- [ ] Validate ARM-to-FPGA communication.
- [ ] Execute arithmetic operations from the ARM application.
- [ ] Document integration results and limitations.

## License

This project is released under the **MIT License**.

See the [LICENSE](LICENSE) file for details.

Third-party development tools, board support packages, and vendor IP remain subject to their respective licenses.
