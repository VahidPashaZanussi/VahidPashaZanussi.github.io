
# Flutter Analysis of a Homogeneous Plate

## Overview

This project presents a MATLAB-based flutter analysis of a homogeneous plate
subjected to supersonic airflow. The analysis combines the Galerkin method,
piston theory, and the P-method to investigate the aeroelastic stability of
the plate and determine its flutter characteristics.

## Methods

- **Galerkin Method:** Used to formulate the reduced-order structural model.
- **Piston Theory:** Used to represent the aerodynamic effects of the
  supersonic flow.
- **P-method:** Used for the flutter analysis and determination of the
  aeroelastic stability characteristics.

## Model Parameters

The MATLAB script currently uses the following parameters:

| Parameter | Value |
|---|---:|
| Young's modulus | 70 GPa |
| Plate density | 2700 kg/m³ |
| Poisson's ratio | 0.35 |
| Plate length | 0.3 m |
| Plate thickness | 0.002 m |
| Air density | 1.225 kg/m³ |
| Speed of sound | 344 m/s |

## Running the Code

1. Open `main.m` in MATLAB.
2. Run the script.
3. Enter the number of shape functions for the Galerkin formulation when
   prompted.

The script calculates and displays the flutter Mach number, flutter velocity,
and flutter frequency. It also generates plots showing the variation of the
real and imaginary parts of the eigenvalues with Mach number.

## Results

### Frequency–Mach Diagram

![Frequency-Mach](results/Frequency-Mach.png)

### Damping–Mach Diagram

![Damping-Mach](results/Damping-Mach.png)

## Project Structure

- `main.m` — MATLAB implementation of the flutter analysis.
- `results/Frequency-Mach.png` — Frequency–Mach plot.
- `results/Damping-Mach.png` — Damping–Mach plot.

## Notes

The material properties and flow parameters are defined at the beginning of
the MATLAB script and can be modified as needed.
