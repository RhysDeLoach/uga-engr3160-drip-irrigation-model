# Drip Irrigation System Model
University of Georgia | December 2023

This repository contains a MATLAB program to simulate and size a drip irrigation system based on user-specified field and system parameters. It calculates runtime, head loss, pump requirements, and flow rates for a field using hoses, PVC, and galvanized steel pipes.

---

## Features
- Calculates volumetric flow and runtime
- Estimates pump head and power requirements
- Computes major and minor head losses
- Uses a Colebrook equation solver for friction factor estimation

---

## Tools & Technologies
- MATLAB
- Iterative numerical methods (Colebrook equation)

---

## Repository Structure
- `dripIrrigationModel.m` – Main program for system sizing
- `colebrook.m` – Function to compute friction factors

---

## Usage
1. Open `dripIrrigationModel.m` in MATLAB.
2. Run the script.
3. Input the requested parameters (source distance, elevation, field size, etc.).
4. View results for runtime, pump head, and pump power.

---

## Notes
Completed as part of a fluid mechanics course (ENGR 3160).

This repository reflects undergraduate coursework and has not been extensively refactored after submission. It is shared for educational and portfolio purposes.

All work complies with the University of Georgia Academic Honesty Policy.