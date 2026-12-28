# Task 02 — Verilog RTL Implementation and Verification

## 1. Objective

To implement and verify a simple, synthesizable digital controller using Verilog HDL in Visual Studio Code. The project uses synthetic CSV input data (`practice-data.csv`) to test the controller's combinational logic in a local sandbox environment.

## 2. Tools Used

- Verilog HDL
- Visual Studio Code (Windows PowerShell)
- Icarus Verilog (`iverilog` and `vvp`)
- CSV files for input data, data dictionary, and validation recording

## 3. Design Description

The controller produces a 1-bit output (`output_y`) based on four inputs:

- `reset`
- `enable`
- `input_a`
- `input_b`

### Boolean expression

$$
Y = \overline{reset} \cdot enable \cdot input\_a \cdot input\_b
$$

The output is HIGH (`1`) only when `reset` is LOW (`0`) and all three other inputs are HIGH (`1`).

### RTL implementation

The design is implemented as a combinational logic circuit using a continuous assignment statement (`assign output_y = ~reset & enable & input_a & input_b;`).

File: `VLSI_Task02/03_Verilog_Design/digital_controller.v`

## 4. Testbench and Simulation

A Verilog testbench was created and executed locally inside the VS Code PowerShell terminal using Icarus Verilog.

- The testbench instantiates `digital_controller` as the Unit Under Test (`uut`).
- Three core validation cases (normal input, missing/unknown input, and constraint violation) are applied to the DUT.
- The observed output is displayed alongside the expected output in the simulator and saved to `sim_output.txt`.

### Simulation commands

```powershell
Set-Location .\VLSI_Task02\03_Verilog_Design
iverilog -Wall -o sim.out digital_controller.v tb_digital_controller.v
vvp sim.out | Tee-Object -FilePath sim_output.txt
```

### Simulation results

```text
Case | rst en a b | output_y | Expected
--------------------------------------
  1  |  0   1 1 1 |    1     |    1 (Normal)
  2  |  0   1 x 1 |    x     |    x (Missing)
  3  |  1   1 1 1 |    0     |    0 (Reset Active)
tb_digital_controller.v:32: $finish called at 30000 (1ps)
```

- Total test cases: 3
- Passed: 3
- Failed: 0

File: `VLSI_Task02/03_Verilog_Design/tb_digital_controller.v`

## 5. Data Validation

Three required validation cases were recorded in `validation-template.csv` using the captured simulation output:

| Test ID | Test case | Expected | Observed | Pass/Fail | Evidence |
|---|---|---|---|---|---|
| T01 | Normal input | `1` | `1` | PASS | Case 1 (`rst=0, en=1, a=1, b=1 -> output_y=1`) in `sim_output.txt` and terminal screenshot |
| T02 | Missing or empty input | `x` | `x` | PASS | Case 2 (`rst=0, en=1, a=x, b=1 -> output_y=x`) in `sim_output.txt` and terminal screenshot |
| T03 | Constraint violation | `0` | `0` | PASS | Case 3 (`rst=1, en=1, a=1, b=1 -> output_y=0`) in `sim_output.txt` and terminal screenshot |

All three validation cases passed.

File: `validation.csv`

## 6. Assumptions and Limitations

- Reset is assumed to be active HIGH (`1` forces `output_y` to `0`).
- The design is combinational; no clock or sequential state is specified.
- All controller inputs are single-bit binary signals using synthetic practice data only.
- Missing or unknown inputs (`x`) propagate transparently during simulation instead of being silently replaced.
- Running `iverilog -Wall` prints a timescale warning (`Some modules have no timescale`) for `digital_controller.v` when `` `timescale 1ns/1ps `` is declared only in `tb_digital_controller.v`. This does not affect the combinational behavior.
- The simulation verifies functional behaviour; it does not constitute complete ASIC sign-off or physical implementation.

## 7. Deliverables

- Original CSV datasets (`01_Original_Data/practice-data.csv`, `01_Original_Data/data-dictionary.csv`)
- Verilog RTL source (`03_Verilog_Design/digital_controller.v`)
- Verilog testbench (`03_Verilog_Design/tb_digital_controller.v`)
- Validation results CSV (`04_Validation/validation.csv`)
- Saved simulation log (`04_Validation/sim_output.txt`)
- VS Code terminal simulation screenshot (`05_Evidence/Task2_Evidence`)
- Project documentation (`README.md`)

## 8. Conclusion

The digital controller was implemented using Verilog HDL and functionally verified locally in Visual Studio Code using Icarus Verilog (`iverilog` / `vvp`). All three validation cases—normal input, missing/unknown input, and constraint violation (active reset)—produced the expected output and were recorded with evidence in `sim_output.txt` and `validation.csv`.
