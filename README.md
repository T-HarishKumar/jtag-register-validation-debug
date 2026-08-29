# JTAG Register Validation & Debug Framework

A SystemVerilog project that models the IEEE 1149.1-style TAP state flow and demonstrates JTAG-based debug register access, IDCODE validation, write/readback testing, and Python regression analysis.

> This is a portfolio/learning model, not a full IEEE 1149.1 compliance implementation.

## Skills demonstrated
- JTAG TAP controller state machine
- TMS/TCK/TDI/TDO behavior
- Instruction Register (IR) shifting
- Data Register (DR) shifting
- IDCODE access
- BYPASS concept
- Debug register read/write validation
- Self-checking testbench
- Python log analysis
- CI regression

## Requirements
- Linux / WSL / Ubuntu
- Icarus Verilog 11+
- Python 3.9+
- GNU Make
- Git

## Run
```bash
make
```

## Validation sequence
1. Force TAP through Test-Logic-Reset.
2. Enter Run-Test/Idle.
3. Load IDCODE instruction.
4. Shift 32-bit IDCODE and compare expected value.
5. Load custom REGACC debug instruction.
6. Select and read a debug register.
7. Write a debug register through JTAG.
8. Read it back and compare.
9. Parse simulation results using Python.

## Custom REGACC data format
This demo uses:
```text
[31:24] Address
[23]    Write flag
[22:0]  Payload
```

This compact custom protocol is only for demonstrating JTAG-driven register validation.

## Interview talking points
- Describe the 16-state TAP controller.
- Explain Capture-IR, Shift-IR, Update-IR.
- Explain Capture-DR, Shift-DR, Update-DR.
- Explain the role of TMS, TCK, TDI, and TDO.
- Explain how JTAG can be used for post-silicon debug/register access.
- Explain how automated readback can detect stuck bits or access-path failures.

## Suggested enhancements
- Full 32-bit debug write payload
- Boundary-scan register model
- EXTEST/SAMPLE/PRELOAD instructions
- Random TAP transition testing
- Register map loaded from JSON
- OpenOCD-style command layer
