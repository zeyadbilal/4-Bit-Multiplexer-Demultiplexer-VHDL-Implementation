# 4-Bit Multiplexer & Demultiplexer — VHDL Implementation

> **Course:** Electronic Circuits — Digital Systems Design  
> **Institution:** Benha University, Shoubra Faculty of Engineering  
> **Department:** Communications and Electronics Engineering  
> **Academic Year:** 2025–2026 | Third Year  
> **Supervisor:** Dr. Mahaba

---

## 👥 Team

| Name | Bench No. |
|------|-----------|
| Zeyad Bilal Gamal | 17 |
| Ahmed Ashraf | 1 |
| Ahmed Saber | 2 |
| Mahmoud Mohamed | 24 |

---

## 📋 Project Overview

This project designs, implements, simulates, and verifies a **4-Bit Multiplexer (MUX)** and a **4-Bit Demultiplexer (DEMUX)** using VHDL. The design demonstrates professional HDL development practices including:

- Behavioral and dataflow modeling styles
- Active-high enable control signal
- Latch-free combinational synthesis
- Self-checking assertion-based testbenches
- Hierarchical structural wrapper connecting MUX → DEMUX

All simulations were performed using **ModelSim Intel FPGA Edition v10.5b** with zero errors and zero functional mismatches across all test cases.

---

## 🗂️ Repository Structure

```
.
├── src/
│   ├── MUX4BIT.vhd              # 4-to-1 Multiplexer (Behavioral + Dataflow)
│   ├── DEMUX4BIT.vhd            # 1-to-4 Demultiplexer (Behavioral)
│   └── MUX_DEMUX_SYSTEM.vhd    # Top-level hierarchical wrapper (Structural)
├── tb/
│   ├── TB_MUX4BIT.vhd           # Self-checking MUX testbench
│   ├── TB_DEMUX4BIT.vhd         # Self-checking DEMUX testbench
│   └── TB_MUX_DEMUX_SYSTEM.vhd # System-level integration testbench
├── sim/
│   ├── run_mux.do               # ModelSim script for MUX simulation
│   ├── run_demux.do             # ModelSim script for DEMUX simulation
│   └── run_system.do            # ModelSim script for system simulation
└── README.md
```

---

## 🔧 Component Details

### MUX4BIT — 4-to-1 Multiplexer

Selects one of four 4-bit input channels and routes it to a single 4-bit output based on a 2-bit selection signal.

| EN | SEL | Active Input | Y_OUT |
|----|-----|-------------|-------|
| 1  | 00  | DATA_A      | DATA_A |
| 1  | 01  | DATA_B      | DATA_B |
| 1  | 10  | DATA_C      | DATA_C |
| 1  | 11  | DATA_D      | DATA_D |
| 0  | X   | (none)      | 0000   |

**Boolean equation:**
```
Y = (¬S1·¬S0)·A + (¬S1·S0)·B + (S1·¬S0)·C + (S1·S0)·D
```

**Two architecture styles included:**
- `Behavioral` — process-based with named sensitivity list (primary)
- `Dataflow` — concurrent `when/else` assignments (alternative)

---

### DEMUX4BIT — 1-to-4 Demultiplexer

Routes a single 4-bit input to one of four 4-bit output channels. All non-selected outputs are explicitly driven to `0000`.

| EN | SEL | Y0   | Y1   | Y2   | Y3   |
|----|-----|------|------|------|------|
| 1  | 00  | X_IN | 0000 | 0000 | 0000 |
| 1  | 01  | 0000 | X_IN | 0000 | 0000 |
| 1  | 10  | 0000 | 0000 | X_IN | 0000 |
| 1  | 11  | 0000 | 0000 | 0000 | X_IN |
| 0  | X   | 0000 | 0000 | 0000 | 0000 |

> **Latch Prevention:** All outputs are pre-assigned to `(others => '0')` at the top of the process body before the case statement. This guarantees every output is driven on every execution path, preventing latch inference during synthesis.

---

### MUX_DEMUX_SYSTEM — Hierarchical Wrapper

A structural top-level entity that instantiates `MUX4BIT` and `DEMUX4BIT` in cascade. The MUX output (`MUX_OUT`) is wired directly to the DEMUX data input (`X_IN`) via an internal signal, demonstrating hierarchical component-based FPGA design methodology.

```
DATA_A ─┐
DATA_B ─┤  ┌──────────┐  MUX_OUT  ┌───────────┐  ─► Y0
DATA_C ─┤─►│ MUX4BIT  │──────────►│ DEMUX4BIT │  ─► Y1
DATA_D ─┘  └──────────┘           └───────────┘  ─► Y2
            SEL_MUX, EN_MUX        SEL_DEMUX,     ─► Y3
                                   EN_DEMUX
```

---

## ✅ Testbench Coverage

### TB_MUX4BIT
| Test Group | Description |
|------------|-------------|
| T1 | EN = 0 → output forced to `0000` regardless of inputs |
| T2 | EN = 1, all four SEL combinations verified |
| T3 | Dynamic input change while SEL is held fixed |
| T4 | All-ones (`1111`) pattern on all channels |
| T5 | Alternating patterns (`1010`, `0101`, `1100`, `0011`) |

### TB_DEMUX4BIT
| Test Group | Description |
|------------|-------------|
| T1 | EN = 0 → all four outputs simultaneously `0000` |
| T2 | All four SEL combinations — active output AND non-selected outputs verified |
| T3 | Different data pattern (`0101`) routing |
| T4 | All-ones (`1111`) input pattern |
| T5 | All-zeros (`0000`) input pattern |

### TB_MUX_DEMUX_SYSTEM
| Test Case | Route |
|-----------|-------|
| T1 | System disabled — all outputs `0000` |
| T2 | DATA_A (`1010`) → Y0 via SEL = `00`/`00` |
| T3 | DATA_B (`1100`) → Y1 via SEL = `01`/`01` |
| T4 | DATA_C (`0110`) → Y2 via SEL = `10`/`10` |
| T5 | DATA_D (`1111`) → Y3 via SEL = `11`/`11` |

All testbenches use **VHDL `assert` statements** with `severity ERROR` for automatic pass/fail detection — no manual waveform inspection required.

---

## 🖥️ Simulation Results

All three testbenches passed with **zero errors and zero functional mismatches**.

| Testbench | Sim Duration | Pass Message | Time Logged |
|-----------|-------------|--------------|-------------|
| TB_MUX4BIT | 200 ns | `INFO: All MUX4BIT tests PASSED.` | 150 ns |
| TB_DEMUX4BIT | 200 ns | `INFO: All DEMUX4BIT tests PASSED.` | 80 ns |
| TB_MUX_DEMUX_SYSTEM | 200 ns | `INFO: ALL SYSTEM TESTS PASSED` | 50 ns |

---

## 🚀 How to Run

### ModelSim (Command Line)

```tcl
# Compile and simulate MUX
vlib work
vcom src/MUX4BIT.vhd
vcom tb/TB_MUX4BIT.vhd
vsim work.TB_MUX4BIT
add wave *
run 200 ns

# Compile and simulate DEMUX
vcom src/DEMUX4BIT.vhd
vcom tb/TB_DEMUX4BIT.vhd
vsim work.TB_DEMUX4BIT
add wave *
run 200 ns

# Compile and simulate full system
vcom src/MUX4BIT.vhd
vcom src/DEMUX4BIT.vhd
vcom src/MUX_DEMUX_SYSTEM.vhd
vcom tb/TB_MUX_DEMUX_SYSTEM.vhd
vsim work.TB_MUX_DEMUX_SYSTEM
add wave *
run 200 ns
```

> **Note:** Compile order matters. Always compile sub-components (`MUX4BIT`, `DEMUX4BIT`) before the top-level wrapper (`MUX_DEMUX_SYSTEM`).

---

## 💡 Key Concepts Demonstrated

- **Latch inference prevention** via process-level default assignments
- **VHDL-2008** direct entity instantiation (no component declaration needed)
- **Named processes** with complete sensitivity lists for clean synthesis
- **Two modeling styles** — behavioral and dataflow — producing identical hardware
- **Hierarchical structural design** using port maps and internal signals
- **Assertion-based verification** — industry-standard self-checking testbench pattern

---

## 📚 References

1. Mano, M. M. & Ciletti, M. D. (2018). *Digital Design with VHDL and SystemVerilog* (6th ed.). Pearson.
2. Perry, D. L. (2002). *VHDL: Programming by Example* (4th ed.). McGraw-Hill.
3. Ashenden, P. J. (2008). *The Designer's Guide to VHDL* (3rd ed.). Morgan Kaufmann.
4. IEEE Std 1076-2008 — VHDL Language Reference Manual.
5. Xilinx/AMD. (2023). *Vivado Design Suite User Guide: Simulation* (UG900).
6. Intel. (2023). *Quartus Prime Pro Edition Handbook Vol. 1*.
7. Mentor Graphics. (2021). *ModelSim ALTERA User's Manual*.
