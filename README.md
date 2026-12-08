# SPI Master Controller: RTL to GDSII (SKY130)

A configurable SPI master in Verilog with all four SPI modes, MSB-first and LSB-first transfers, a programmable SCLK divider, a register-bus host interface and four slave-select lines. It is verified against an independent SPI slave model and taken through a full RTL-to-GDSII flow on the open SkyWater SKY130 process with LibreLane / OpenROAD.

![Final layout](docs/final_layout.png)

## Key results

| | |
|---|---|
| Verification | 9 testbenches; self-checking regression of 176 transfers (all 4 modes, MSB/LSB-first, 7 divider values) against a mode-aware SPI slave model: 0 errors |
| Technology | SKY130A, `sky130_fd_sc_hd`, LibreLane (Yosys, OpenROAD, Magic, KLayout, Netgen) |
| Clock | 50 MHz system clock (20 ns); SCLK = clk / (2 × (CLKDIV + 1)), up to 25 MHz |
| Timing | Met at all 9 PVT/RC corners: worst setup slack +11.96 ns, worst hold slack +0.108 ns |
| Size | 378 standard cells (63 flip-flops), 3,587 µm² cell area, 0.0086 mm² die, 62% utilization |
| Signoff | Magic and KLayout DRC, LVS, antenna: all clean. Max slew / capacitance / fanout violations: 0 |

## Features

- All four SPI modes (CPOL/CPHA = 00, 01, 10, 11)
- 8-bit full-duplex transfers, MSB-first or LSB-first
- Programmable SCLK divider (8-bit)
- Register-bus host interface: CTRL, STATUS, CLKDIV, TX_DATA, RX_DATA, SS_SEL
- Four slave-select lines; only the selected `ss_n` asserts
- CTRL.ENABLE gates new transfers; a transfer already running always finishes
- STATUS: BUSY, DONE (write 1 to clear) and TX_EMPTY
- RX_DATA holds the last received byte until the next transfer completes

## Architecture

```
                     spi_master_regbus_top  (top level)
   ┌─────────────────────────────────────────────────────────────────┐
   │                                                                 │
   │  host      ┌──────────────┐        ┌───────────────────────────┐│
   │  register  │  spi_regfile │        │      spi_master_top       ││
   │  bus  ────►│ CTRL  STATUS │ cpol,  │ ┌──────────┐ ┌──────────┐ ││──► sclk
   │            │ CLKDIV TX_DATA─cpha,──►│ │spi_ctrl_ │ │spi_clkdiv│ ││──► mosi
   │  ◄────     │ RX_DATA SS_SEL│ tx_data│ │  fsm     │ └──────────┘ ││◄── miso
   │            └──────────────┘        │ └────┬─────┘ ┌──────────┐ ││──► ss_n[3:0]
   │                   ▲   busy, done,   │      └──────►│spi_shift_│ ││
   │                   └── rx_data ◄─────│              │  reg     │ ││
   │                                     │              └──────────┘ ││
   │                                     └───────────────────────────┘│
   └─────────────────────────────────────────────────────────────────┘
```

| File | Role |
|---|---|
| `rtl/spi_clkdiv.v` | Programmable divider; one-cycle `sclk_en` pulse every CLKDIV + 1 clocks |
| `rtl/spi_ctrl_fsm.v` | Transfer FSM: SCLK and SS_n generation, and the sample / shift timing for each mode |
| `rtl/spi_shift_reg.v` | 8-bit shift register (MSB- or LSB-first) with a 1-bit MISO holding flop |
| `rtl/spi_master_top.v` | Pin-level SPI master, ENABLE gating and the RX holding register |
| `rtl/spi_regfile.v` | Register bus interface |
| `rtl/spi_master_regbus_top.v` | **Top level.** Register file + SPI master + slave-select decode |

### How each mode is timed

Each bit has a leading SCLK edge (away from the idle level) and a trailing edge (back to idle). Following the SPI convention, the master drives MOSI on one edge and samples MISO on the other:

| Mode | CPOL | CPHA | SCLK idle | Sample MISO on | Drive next MOSI bit on |
|---|---|---|---|---|---|
| 0 | 0 | 0 | low | leading (rising) | trailing (falling) |
| 1 | 0 | 1 | low | trailing (falling) | leading (rising) |
| 2 | 1 | 0 | high | leading (falling) | trailing (rising) |
| 3 | 1 | 1 | high | trailing (rising) | leading (falling) |

The FSM issues a `sample` pulse (MISO into a holding flop) and a `shift` pulse (next MOSI bit out, held MISO bit in) on opposite edges, so MOSI never changes on the edge where the slave samples it.

## Registers

| Offset | Register | Access | Contents |
|---|---|---|---|
| 0x00 | CTRL | R/W | [0] ENABLE, [1] CPOL, [2] CPHA, [3] LSB_FIRST |
| 0x04 | STATUS | R, W1C | [0] BUSY, [1] DONE (write 1 to clear), [2] TX_EMPTY |
| 0x08 | CLKDIV | R/W | SCLK = clk / (2 × (CLKDIV + 1)) |
| 0x0C | TX_DATA | W | Byte to send; writing it starts a transfer when ENABLE = 1 |
| 0x10 | RX_DATA | R | Byte received in the last completed transfer |
| 0x14 | SS_SEL | R/W | [3:0] slave select, one-hot |

Full specification: [`docs/spi_master_spec.md`](docs/spi_master_spec.md).

## Verification

All testbenches are in `tb/`. `sim/run_iverilog.sh` runs them all with Icarus Verilog; `sim/run_all.do` does the same in ModelSim / QuestaSim. The output of the last run is in [`sim/iverilog_run.log`](sim/iverilog_run.log).

### Regression against an SPI slave model

`tb_spi_regression.v` connects the master to a behavioural SPI slave that only sees the SPI pins (`sclk`, `ss_n`, `mosi`, `miso`) and the configured mode, never the design's internal signals. The slave samples MOSI and drives MISO on the edges the SPI standard defines for each mode.

It runs 4 modes × MSB/LSB-first × 3 dividers (0, 1, 3) × 6 byte pairs (144 transfers), then 32 random transfers with random mode, bit order, divider (0 to 7) and data. Every transfer is checked for:

- MOSI path: the slave received the master's TX byte
- MISO path: the master's RX_DATA equals the slave's TX byte
- exactly 16 SCLK edges while SS_n is low
- SCLK at the CPOL idle level when SS_n falls and rises
- SCLK half-period equal to CLKDIV + 1 system clocks
- MOSI never changing on the slave's sampling edge (setup and hold)
- RX_DATA keeping the previous byte while the next transfer runs

Result: **176 transfers, 0 errors.**

### Directed and block-level tests

| Testbench | What it checks |
|---|---|
| `tb_clkdiv.v` | `sclk_en` pulse spacing for a given divider (printed, not self-checking) |
| `tb_shift_reg.v` | Load and MSB-first shift-out, bit by bit |
| `tb_spi_directed.v` | Reset state; Mode 0 transfer; bit-accurate MISO capture (RX = 0xC3) |
| `tb_spi_mode1/2/3.v` | SCLK idle level and transfer completion in Modes 1 to 3 (data is checked by the regression) |
| `tb_spi_lsb_first.v` | LSB-first transfer at the top level |
| `tb_regbus.v` | CTRL readback, CLKDIV, TX_DATA starting a transfer, STATUS polling, DONE clear-on-write, TX_EMPTY idle and active, ENABLE gating (including clearing ENABLE mid-transfer), SS_SEL decode |

## Bugs found and fixed

**1. RX data corrupted by an extra shift (bit counter off by one).**
The FSM checked `bit_count == 8` to find the last bit, but `bit_count` counts 0 to 7, so every transfer had a ninth shift that corrupted `rx_data`. The original MISO check only printed the value, so it passed anyway. Once the test compared RX_DATA against the driven pattern, it failed, and the fix was `bit_count == 7`. Lesson: turn informational checks into real pass/fail checks early.

**2. MOSI changed on the slave's sampling edge (drive/sample race).**
The first version shifted MOSI and captured MISO together, on the edge where the slave samples MOSI. In zero-delay simulation that is a race, and on silicon it is a hold-time violation at the slave. The directed tests did not catch it, because they drove MISO from the design's own internal `shift` signal and therefore agreed with whatever the design did. It was found by reviewing the edge timing against the SPI mode definitions and then writing a slave model that only looks at the pins. The fix splits the operation into `sample` and `shift` pulses on opposite SCLK edges, with a 1-bit MISO holding flop. The regression now checks MOSI setup and hold on every sampling edge.

**3. RX_DATA showed the wrong byte during the next transfer.**
RX_DATA was wired straight to the shift register, so as soon as a new transfer loaded TX_DATA, reading RX_DATA returned the outgoing byte. An 8-bit holding register now captures the received byte at the end of each transfer.

## Physical design (RTL to GDSII)

| Item | Value |
|---|---|
| PDK / library | SKY130A / `sky130_fd_sc_hd` |
| Flow | LibreLane (Classic): Yosys, OpenROAD, Magic, KLayout, Netgen |
| Top level | `spi_master_regbus_top` |
| Config | [`physical_design/config.json`](physical_design/config.json) |
| Constraints | [`physical_design/spi_master.sdc`](physical_design/spi_master.sdc) |

### Constraints

`spi_master.sdc` defines:

- a 20 ns (50 MHz) clock on `clk`, with 0.2 ns clock uncertainty
- 2 ns input and output delays on all data ports
- an `sky130_fd_sc_hd__inv_2` driving cell on the inputs
- a 0.033 pF load on every output

The I/O delays, drive and load are assumed values, not taken from a real interface.

`config.json` also sets `DESIGN_REPAIR_MAX_SLEW_PCT` and `DESIGN_REPAIR_MAX_CAP_PCT` to 30. This tells the repair step to leave a 30% margin on slew and capacitance at the nominal corner, which is what cleared the worst-corner violations (see run history).

### Final results (`SPI_MASTER_FINAL`)

| Metric | Result |
|---|---:|
| Standard cells (excl. fill / tap) | 378 |
| Flip-flops | 63 |
| Standard-cell area | 3,587 µm² |
| Die area | 8,624 µm² (0.0086 mm²) |
| Utilization | 61.7% |
| Worst setup slack (9 corners) | +11.96 ns |
| Worst hold slack (9 corners) | +0.108 ns |
| Setup / hold violations | 0 / 0 |
| Max slew / capacitance / fanout violations | 0 / 0 / 0 |
| Routing DRC, Magic DRC, KLayout DRC | 0 / 0 / 0 |
| LVS errors | 0 |
| Antenna violations | 0 |
| Verilator lint | 0 errors, 1 warning (unused `rd_en` port) |

Positive slack means the constraints are met at 50 MHz. It is not the maximum frequency of the design.

Files in `results/`: `metrics.csv` (full LibreLane metrics), `spi_master_regbus_top.gds` (layout), `spi_master_regbus_top.nl.v` (final netlist), `synth_stat.rpt` and `yosys-synthesis.log` (synthesis), `verilator-lint.log`.

### Run history

| Run | Change | Worst setup slack | Slew / cap violations | Cells | Cell area |
|---|---|---:|---:|---:|---:|
| `INITIAL` | First run (3 corners) | +16.34 ns | 0 / 0 | 396 | 6,828 µm² |
| `SKY130`, `REDO_01` | Config cleanup, 9 corners | +15.70 ns | 0 / 0 | 347 | 3,099 µm² |
| `STATUS_ENABLE_FIX_01` | RTL: ENABLE gating moved into the SPI core, real TX_EMPTY bit | +15.12 ns | 8 / 1 | 350 | 3,060 µm² |
| `IO_CONSTRAINTS_01` | SDC: 2 ns input / output delays | +12.26 ns | 8 / 1 | 350 | 3,060 µm² |
| `IO_DRIVE_LOAD_01` | SDC: input driving cell and output load | +12.05 ns | 8 / 1 | 350 | 3,060 µm² |
| **`FINAL`** | RTL: MOSI edge fix and RX holding register; config: 30% slew / cap repair margin | **+11.96 ns** | **0 / 0** | 378 | 3,587 µm² |

**The slew and capacitance violations.** After the ENABLE change, the slowest corner (SS, 100 °C, 1.60 V, max RC) reported 8 max-slew and 1 max-capacitance violations. They traced back to one minimum-size cell (`nor3b_1`) that decodes the FSM's LOAD state and drives the select inputs of all 8 shift-register load multiplexers. Its output transition was 1.518 ns against a 1.5 ns limit, about 1% over. The repair step had fixed the nominal corner without leaving margin for the worst one. Adding a 30% repair margin cleared all of them in the final run. The final run also contains the RTL fixes, so the two changes were not tested separately.

## How to run

### Simulation (Icarus Verilog)

From the repository root:

```bash
bash sim/run_iverilog.sh
```

It prints one PASS / FAIL line per testbench and `ALL TESTBENCHES PASS` at the end. A testbench only passes if it runs to `$finish` without printing FAIL or ERROR. The full log and the waveforms (`.vcd`) go to a temporary folder whose path is printed at the end; the log is also copied to `sim/iverilog_run.log`.

### Simulation (ModelSim / QuestaSim)

```bash
cd sim
vsim -do run_all.do
```

### Physical design (LibreLane)

With LibreLane and the SKY130A PDK installed (for example in the IIC-OSIC-TOOLS container):

```bash
cd physical_design
librelane config.json
```

## Repository structure

```text
spi-master/
├── rtl/                 Verilog RTL (6 files)
├── tb/                  Testbenches (9 files)
├── sim/
│   ├── run_iverilog.sh  Runs all testbenches with Icarus Verilog
│   ├── run_all.do       Same in ModelSim / QuestaSim
│   └── iverilog_run.log Output of the last run
├── physical_design/
│   ├── config.json      LibreLane configuration
│   └── spi_master.sdc   Timing constraints
├── results/             Final metrics, GDS, netlist, synthesis and lint reports
├── docs/
│   ├── spi_master_spec.md
│   └── final_layout.png
└── README.md
```

## Scope and next steps

- Verified in simulation (directed tests plus a self-checking regression against an SPI slave model); not yet run on an FPGA or on silicon. Next step: FPGA bring-up.
- 8-bit transfers, with SS_n released between bytes. Multi-byte bursts are a planned extension.
- The SDC input/output delays, driving cell and output load are assumed values, not taken from a real interface.
- No formal or UVM verification yet.

## Tools

Verilog, Icarus Verilog, ModelSim, Verilator, Yosys, OpenROAD, Magic, KLayout, Netgen, LibreLane, SkyWater SKY130 PDK (via IIC-OSIC-TOOLS).
