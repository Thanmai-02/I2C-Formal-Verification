# Formal Verification of an I²C-Based Memory Subsystem

ECE 506 Project, Portland State University, Fall 2026
Team: Thanmai Neelampalli, Chitra Vagdevi Shivani Kottala, Bhanu Sai Sidhardha Tummala
Instructor: Dr. Xiaoyu Song

We formally verified an existing I²C-style memory subsystem with Synopsys VC Formal and SystemVerilog Assertions (SVA). The RTL comes from our earlier Team 12 design and was **not changed** for this project. The work in this repo is the verification around it: property files, assumptions, bind files, run scripts and results.

## Result

Final integrated run (`top_I2C`, FPV):

| Category | Result |
|---|---|
| Assertions | **26 / 26 proven** |
| Covers | **5 / 5 reached** (depth 2 to 33) |
| Non-vacuity checks | 27 / 27 non-vacuous |
| Constraints | 9 |
| Falsified / vacuous / inconclusive / not run | 0 |

These results hold for our properties under our 9 constraints. They are not a claim of full I²C protocol compliance or 100% functional coverage.

## Design

| Block | What it does |
|---|---|
| Functional Unit | 8-bit universal shift register (8 DFFs + 8 8-to-1 muxes). `S_in` selects hold, load, logical shift right/left, rotate right/left, arithmetic shift right/left. Its output `SR_out` is the data the master sends. |
| I²C Master | On `Master_enable`: START, 8 address bits (MSB first), R/W bit, wait for ACK, data bits, STOP. |
| I²C Slave / memory controller | Detects START/STOP, collects address and R/W, ACKs legal addresses, writes data to memory, returns read data on `data_out` with `done`. |
| Memory | 256 x 8. Addresses 0 to 127 are legal, 128 to 255 are illegal. |

This is an I²C-*style* design: the master drives SDA, ACK is a separate wire, read data comes back in parallel on `data_out`, and bus SCL is the AND of the master's `scl_drv` and the slave's `scl_stretch_n`.

## Repository layout

```
DFF/
  RTL/   DFF.sv, DFF_2.sv, DFF_top.sv, filelist
  Run/   run_fpv.tcl, run_seq.tcl
MUX/
  RTL/   Mux8to1.sv, Mux8to1_2.sv
  Run/   run_seq.tcl
SR/
  RTL/   shift_register.sv, shift_register_2.sv
  Run/   run_seq.tcl
top_I2C/
  RTL/   design, property, assumption and bind files (see below)
  Run/   run.tcl, filelist
Formal Verification of I2C.pdf     Checkpoint 1 verification plan
```

### `top_I2C/RTL`

| File | Contents |
|---|---|
| `top_I2C.sv` | Top level: connects FU, master, slave; wired-AND SCL |
| `I2C_master.sv`, `I2C_slave.sv`, `shift_register.sv` | Design RTL |
| `I2C_package.sv`, `design_defines.vh` | Parameters and state types |
| `I2C_master_sva.sva` | Master assertions m1 to m9 |
| `I2C_slave_sva.sva` | Slave assertions s1 to s13 |
| `shift_register_sva.sva` | FU assertions sr1 to sr3 (hold, load, rotate right) |
| `I2C_protocol_sva.sv` | SDA stable while SCL high (except START/STOP), plus 3 protocol covers |
| `I2C_end2end_sva.sv` | 2 write-then-read covers |
| `I2C_assume_sva.sv` | 2 SVA assumptions for the slave |
| `bind_file.sva` | Binds the property modules into the design |
| `I2C_coverage.sv` | Covergroups (for a future simulation flow; ignored by formal) |

## How to run

Requirements: Synopsys VC Formal (VC Static package) with Verdi.

**Integrated run**

1. On the lab machine, select the VC Static package.
2. `cd top_I2C/Run` (the script uses relative paths, so run it from this folder).
3. Start VC Formal with the GUI.
4. In the VC Formal console:
   ```
   source run.tcl
   ```
5. Check the results in the Verdi goal list / task summary, or in the `report_fv -list` output in `vcf.log`.

What `run.tcl` does:

```tcl
set_fml_appmode FPV                         ;# formal property verification
read_file -top top_I2C -format sverilog -sva -vcs {-f ../Run/filelist}
create_clock clk -period 100
create_reset reset_n -sense low
sim_run -stable                             ;# simulate reset until stable
sim_save_reset                              ;# use it as the starting state
fvassume -expr {Master_enable !== 1'bx}     ;# + 5 more input X-checks
check_fv -block                             ;# prove assertions, search covers
report_fv -list                             ;# print results
```

**Module-level runs**

Same steps, from `DFF/Run`, `MUX/Run` or `SR/Run`, with that folder's script (`run_fpv.tcl` or `run_seq.tcl`). These use the SEQ app to compare each block against a second, behavioral version of it.

## Constraints

| Source | Count | Meaning |
|---|---|---|
| `I2C_assume_sva.sv` | 2 | `asm_single_write`: no second legal write after a completed legal write. `asm_stable_read_addr`: address stays stable while the slave answers a legal read. |
| `fvassume` in `run.tcl` | 6 | Inputs compared against all-X values |
| Reset | 1 | Reset stays deasserted during the analyzed operation |

## Limitations

- `asm_single_write` limits repeated writes over the whole analyzed run.
- The end-to-end checks are covers: they show a correct write-then-read can happen, not that every read is correct.
- The SDA stability property treats any SDA edge while SCL is high as START/STOP, so it is a light check.
- The transaction-termination assertion is commented out, so we make no deadlock-freedom claim.
- Burst, repeated START and the master's response to clock stretching have no targeted properties yet.
- The log reports inferred latches in the master (`addr`, `data`, `wr_rdn_en`) and general clock/reset setup notes.

## Future work

1. Readback assertions backed by a memory reference model.
2. Review the assumptions and allow legitimate repeated transactions.
3. Targeted properties for burst, repeated START and clock stretching.
4. Fix the setup warnings and record a fresh-run baseline.
5. A simulation flow to collect functional coverage from the existing covergroups.

## Team

| Member | Area |
|---|---|
| Thanmai Neelampalli | Functional Unit checks, common formal setup, integration, end-to-end evidence |
| Chitra Vagdevi Shivani Kottala | Master state machine and protocol properties |
| Bhanu Sai Sidhardha Tummala | Slave and memory checks, ACK qualification, assumptions, tool walkthrough |
