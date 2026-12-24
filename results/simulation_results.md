# Simulation Results

## Testbench
`tb_vending_machine_controller.v`

## Test Scenarios

| Test Case | Expected Output |
|---|---|
| ₹5 + ₹10 | Dispense |
| ₹10 + ₹5 | Dispense |
| ₹10 + ₹10 | Dispense |
| ₹5 + ₹5 + ₹5 | Dispense |
| ₹5 + ₹5 + ₹10 | Dispense |
| Idle input | No dispense |
| Invalid input (11) | No dispense |
| Reset operation | Balance cleared |

## Simulation Status

**Status:** Pending Simulation

**Total Tests:** To be updated

**Errors:** To be updated

**Simulator:** ModelSim / QuestaSim
