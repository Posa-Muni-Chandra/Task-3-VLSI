# Task 03 — Simulate Testbench

## Deliverable
This archive contains reconstructed Verilog RTL, a self-checking Verilog testbench, original input files, row-by-row results, validation evidence, and reproduction instructions.

## Input files
- `data/practice-data-original.csv`: supplied 16-row, 6-field practice input (unchanged).
- `data/data-dictionary-original.csv`: supplied field dictionary (unchanged).
- `data/validation-template-original.csv`: supplied validation template (unchanged).

## Reconstructed baseline and assumption
No preceding-task RTL was included. As directed by the learning guide, a small baseline was reconstructed from the supplied truth table. The inferred Boolean function is:

`output_y = (~reset) & enable & input_a & input_b`

The output is asserted only when reset is deasserted and enable, input_a, and input_b are all 1. Supplied expected values were not modified.

## Fields and constraints
`case_id` is a text identifier. `reset`, `enable`, `input_a`, `input_b`, and `expected_output` are treated as binary values (0 or 1). The dictionary gives no physical units. Missing inputs are rejected, not silently replaced.

## Validation
- Normal case: source row T08, expected 1; observed 1.
- Missing input: `input_a=None`; rejected by the validation guard.
- Constraint violation: `input_a=2`; rejected by the binary-domain guard.
- All 16 supplied rows were evaluated using the executed Python reference model; see `results/all-16-case-results.csv`.

## Reproduce Python reference checks
From this folder run:

```bash
python scripts/run_reference.py
```

## Run the Verilog testbench
With Icarus Verilog installed:

```bash
iverilog -g2012 -o sim.out rtl/digital_controller.v testbench/tb_digital_controller.v
vvp sim.out
```

The testbench prints PASS/FAIL for each of the 16 vectors and a final summary. It can alternatively be run in EDA Playground.

## Tools and limitations
Python with pandas was used for the executed reference-model checks. Icarus Verilog/vvp were not available in the preparation environment, so HDL simulation and waveform capture are pending. The Verilog testbench is supplied but no HDL simulator execution is falsely claimed. This is a fictional training exercise, not a production design.
