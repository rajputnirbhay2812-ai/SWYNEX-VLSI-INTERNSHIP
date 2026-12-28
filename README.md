# Task 02 — Verilog RTL Implementation and Verification

## 1. Objective
To implement and verify a simple, synthesizable digital controller using Verilog HDL. The project uses synthetic CSV input data (`practice-data.csv`, 16 records and 6 fields) in a local sandbox environment to implement and test the controller's combinational logic.

## 2. Tools Used
* Verilog HDL
* Icarus Verilog (`iverilog` & `vvp`)
* Visual Studio Code (Windows PowerShell)
* CSV files for input data, data dictionary, and validation recording

## 3. Design Description
The controller produces a 1-bit output (`output_y`) based on four single-bit inputs:
* `reset`
* `enable`
* `input_a`
* `input_b`

### Boolean Expression
$$Y = \overline{reset} \cdot enable \cdot input\_a \cdot input\_b$$

The output is HIGH (`1`) only when `reset` is LOW (`0`) and all three remaining inputs (`enable`, `input_a`, `input_b`) are HIGH (`1`).

### RTL Implementation
The design is implemented as a pure combinational logic circuit using a continuous assignment statement (`assign output_y = ~reset & enable & input_a & input_b;`).

**File:** `03_Verilog_Design/digital_controller.v`

## 4. Testbench and Simulation
A Verilog testbench was created to verify the controller module locally using Icarus Verilog.

* The testbench instantiates `digital_controller` as the Unit Under Test (`uut`).
* Three core validation scenarios are applied and checked against expected values.
* Observed outputs are printed alongside expected outputs in the terminal and saved to `sim_output.txt`.

### Simulation Commands Used
```powershell
Set-Location .\VLSI_Task02\03_Verilog_Design
iverilog -Wall -o sim.out digital_controller.v tb_digital_controller.v
vvp sim.out | Tee-Object -FilePath sim_output.txt

Simulation Results
Case | rst en a b | output_y | Expected
--------------------------------------
  1  |  0   1 1 1 |    1     |    1 (Normal)
  2  |  0   1 x 1 |    x     |    x (Missing)
  3  |  1   1 1 1 |    0     |    0 (Reset Active)
tb_digital_controller.v:32: $finish called at 30000 (1ps)

Total validation test cases run: 3
Passed: 3
Failed: 0
## File: 03_Verilog_Design/tb_digital_controller.v

5. Data & Design Validation
Three required validation cases were recorded in validation-template.csv with expected results, observed results, and evidence:
Test ID,Test Case,Expected,Observed,Pass/Fail,Evidence
T01Normal input11PASSCase 1 (rst=0, en=1, a=1, b=1 -> output_y=1) in sim_output.txt and VS Code terminal screenshot
T02Missing or empty inputxxPASSCase 2 (rst=0, en=1, a=x, b=1 -> output_y=x) in sim_output.txt and VS Code terminal screenshot
T03Constraint violation00PASSCase 3 (rst=1, en=1, a=1, b=1 -> output_y=0) in sim_output.txt and VS Code terminal screenshot

All three validation cases passed.
File: validation-template.csv

6. Assumptions and Limitations

reset is assumed to be active HIGH (1 forces output_y to 0).
The design is purely combinational; no clock or sequential state is specified.
All controller inputs are single-bit binary signals, and synthetic practice data is used exclusively.
Missing/unknown inputs (x) propagate transparently during Verilog simulation rather than being silently replaced.
Compiling with iverilog -Wall in VS Code may display a timescale warning (Some modules have no timescale) for digital_controller.v if `timescale 1ns/1ps is placed only in tb_digital_controller.v; this does not affect combinational logic behavior.
This simulation verifies functional behavior only; it does not constitute complete ASIC sign-off or physical implementation.

7. Deliverables

Original CSV datasets (practice-data.csv, data-dictionary.csv)
Synthesizable Verilog RTL source (03_Verilog_Design/digital_controller.v)
Verilog testbench (03_Verilog_Design/tb_digital_controller.v)
Validation results CSV (validation-template.csv)
Saved simulation output log (03_Verilog_Design/sim_output.txt)
VS Code terminal simulation screenshot
Project documentation (README.md)

8. Conclusion

The digital controller was successfully implemented using Verilog HDL and functionally verified locally in Visual Studio Code using Icarus Verilog (iverilog / vvp). All three required validation cases—normal input, missing/unknown input, and constraint violation (active reset)—produced the expected output and were logged with evidence in sim_output.txt and validation-template.csv.