# Project Details

1. Synchronous FIFO operating at 100 MHz.
2. Active-high synchronous reset.
3. Parameterized FIFO depth and data width.
4. RTL design written in SystemVerilog.
5. Pure SystemVerilog class-based verification environment.
6. Constrained-random and directed stimulus.
7. Predictor-based reference model.
8. Self-checking scoreboard.
9. SystemVerilog Assertions.
10. Functional and code coverage collection.
11. Cadence Xcelium and IMC reporting support.

# Repository Structure

```text
sync_fifo/
├── rtl/
│   ├── sync_fifo_pkg.sv
│   ├── sync_fifo_intf.sv
│   └── sync_fifo_top.sv
├── tb/
│   ├── sync_fifo_transaction.sv
│   ├── sync_fifo_sequence.sv
│   ├── sync_fifo_driver.sv
│   ├── sync_fifo_monitor.sv
│   ├── sync_fifo_predictor.sv
│   ├── sync_fifo_scoreboard.sv
│   ├── sync_fifo_coverage.sv
│   ├── sync_fifo_assertions.sv
│   ├── sync_fifo_env.sv
│   ├── sync_fifo_test.sv
│   └── sync_fifo_tb.sv
└── sim/
    ├── scripts/
    │   ├── run.sh
    │   ├── generate_report.sh
    │   ├── imc_report.tcl
    │   └── filelist.f
    └── work/
        └── <run_directory>/
```

# Simulation Commands

Create and enter a run directory:

```bash
mkdir -p sim/work/test1
cd sim/work/test1
```

Run the simulation:

```bash
../../scripts/run.sh
```

Generate text coverage reports:

```bash
../../scripts/generate_report.sh
```

Generated simulation logs, coverage databases, and reports remain inside the selected run directory.

# Verification Architecture

```text
Sequence
   ↓
Mailbox
   ↓
Driver
   ↓
Interface
   ↓
DUT
   ↓
Monitor
   ├── Predictor → Expected transaction ┐
   ├── Scoreboard → Actual transaction  ├── Comparison
   └── Functional coverage collector    ┘
```

# Test Plan

1. Reset test — apply initial reset and reset during traffic.
2. Sanity test — write known data and verify FIFO ordering.
3. Read/write test — test write-only, read-only, and simultaneous operations.
4. Full/overflow test — attempt writes while full and confirm no corruption.
5. Empty/underflow test — attempt reads while empty and confirm output holds.
6. Boundary test — test simultaneous read/write when empty, partially occupied, and full.
7. Pointer wraparound test — repeatedly fill and drain the FIFO.
8. Random stress test — execute 2,000 or more constrained-random transactions.
9. Error-injection test — enable an intentional RTL bug and confirm that the testbench detects it.

# Assertion Test Plan

1. Verify reset behavior.
2. Verify that `full` and `empty` are mutually exclusive.
3. Verify FIFO behavior while full and idle.
4. Verify that write attempts are blocked while full.
5. Verify that reading from a full FIFO deasserts `full`.
6. Verify FIFO behavior while empty and idle.
7. Verify that read attempts are blocked while empty.
8. Verify that writing to an empty FIFO deasserts `empty`.
9. Verify simultaneous read/write behavior.
10. Verify partially occupied FIFO behavior.
11. Verify that control signals and output data do not contain unknown values.
12. Verify that `data_out` remains stable when no valid read occurs.

Assertion development is ongoing.

# Functional Coverage Plan

The functional coverage collector samples monitored transactions and includes coverpoints for:

1. Reset active and inactive states.
2. Write enable active and inactive states.
3. Read enable active and inactive states.
4. Input data values:
   - Zero
   - Intermediate ranges
   - Maximum value
5. FIFO full and not-full states.
6. FIFO empty and not-empty states.
7. Output data values:
   - Zero
   - Intermediate ranges
   - Maximum value
8. Cross coverage between write enable and read enable:
   - Idle
   - Write only
   - Read only
   - Simultaneous read/write

The coverage collector is passive and receives monitored transactions through a dedicated mailbox.

# Coverage Reporting

The simulation collects:

- Block coverage
- Expression coverage
- Toggle coverage
- Assertion coverage
- Functional covergroup coverage

The IMC batch script generates:

```text
reports/coverage_summary.txt
reports/coverage_detailed.txt
```

The detailed report contains coverpoint bins, cross bins, hit counts, uncovered bins, and assertion results.

# Current Functional Coverage

The current functional coverage result is:

```text
Covered bins   : 24/26
Uncovered bins : 2/26
Coverage grade : 92.31%
```

The uncovered bins correspond to the maximum input and output value, `8'hFF`. A directed sequence will be added to write and read `8'hFF` and close these coverage holes.

# Tools

- SystemVerilog
- Cadence Xcelium
- Cadence IMC
- Shell scripting
- Git