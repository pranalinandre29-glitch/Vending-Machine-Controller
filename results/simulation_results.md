# Simulation Results

## 1. Simulation Overview

- **Design:** Vending Machine Controller
- **Language:** Verilog HDL
- **Testbench:** Self-Checking Testbench
- **Product Price:** ₹15
- **Coin Inputs:** ₹5 and ₹10

## 2. Test Scenarios

| Test Case | Expected Result |
|---|---|
| ₹5 + ₹10 | Dispense |
| ₹10 + ₹5 | Dispense |
| ₹10 + ₹10 | Dispense |
| ₹5 + ₹5 + ₹5 | Dispense |
| ₹5 + ₹5 + ₹10 | Dispense |
| Idle input | No dispense |
| Invalid input (11) | No dispense |
| Reset operation | Balance cleared |

## 3. Simulation Summary

- **Total Checks:** To be updated
- **Errors:** To be updated
- **Simulation Status:** Pending Verification

## 4. Waveform

### Simulation Waveform

![Vending Machine Simulation Waveform](waveform.png)

## 5. Simulation Files

- `waveform.png` – Simulation waveform screenshot
- `vmc.vcd` – Value Change Dump waveform file
