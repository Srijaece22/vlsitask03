# Task 03 - Simulate Testbench (VLSI Design Internship)

All data is **synthetic** (from the supplied practice-data.csv). No credentials or personal data.

## Files
| File | Purpose |
|---|---|
| `design.v` | Design under test (`and_gate_ctrl`), combinational |
| `tb.v` | **Testbench** (main deliverable) |
| `practice-data.csv` | Original input, unchanged (16 cases) |
| `data-dictionary.csv` | Field descriptions (unchanged) |
| `sim_log.txt` | Simulator output = evidence |
| `validation.csv` | Filled validation template (3 cases) |
| `wave.vcd` | Waveform dump (open in GTKWave) |

## Tools
- Icarus Verilog 12.0 (`iverilog`, `vvp`)
- GTKWave (optional, for viewing `wave.vcd`)

## Steps to reproduce
```
iverilog -o sim design.v tb.v
vvp sim | tee sim_log.txt
```

## Workflow (original -> output)
1. `practice-data.csv` (16 rows: reset, enable, input_a, input_b, expected_output)
2. Testbench loops through all 16 input combinations and compares DUT output with expected value using `===`
3. Result printed as PASS/FAIL per case into `sim_log.txt`
4. Three extra validation cases (normal, missing input, constraint violation) recorded in `validation.csv`

## Results
- practice-data.csv: **16 passed, 0 failed**
- Validation: V01 normal PASS, V02 missing input PASS, V03 constraint violation PASS

## Assumptions
- Logic: `out = (~reset) & enable & input_a & input_b` (only T08 gives 1), from the Task 01 truth table.
- Design is purely combinational (no clock).
- Missing input: if `input_b` is `x`, the output is expected to be `x`. Missing values are not silently replaced.
- Constraint: `reset=1` must force output to 0.
- Design module name is `and_gate_ctrl` (from Task 02); port names used are `reset, enable, input_a, input_b, out`.

## Limitations
- 1-bit inputs only, no clock or timing checks.
- Zero-delay simulation; no gate-level or timing simulation.
- Only one design file tested; results apply to this logic only.
