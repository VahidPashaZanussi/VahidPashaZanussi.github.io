# 2D Steady-State Heat Transfer Analysis Using FEM (CST & Q4 Elements)

## Overview

This project presents two MATLAB implementations of a two-dimensional steady-state heat transfer analysis using the Finite Element Method (FEM).

The problem is solved using two different element formulations: Constant Strain Triangle (CST) and four-node quadrilateral (Q4) elements.

The project also includes temperature distribution results obtained using Abaqus for visual comparison with the MATLAB implementations.

## Method

The steady-state heat conduction equation is solved using the Finite Element Method.

Two element formulations are implemented:

- **CST:** Three-node triangular elements with linear shape functions.
- **Q4:** Four-node quadrilateral elements with bilinear shape functions and 2×2 Gauss integration.

The analysis considers prescribed temperature and convection boundary conditions.

## Inputs

The MATLAB implementations use the following input files:

| Input File | Description |
|---|---|
| `NodesCST.txt` | Nodal coordinates for the CST mesh. |
| `ElementsCST.txt` | Element connectivity for the CST mesh. |
| `NodesQ4.txt` | Nodal coordinates for the Q4 mesh. |
| `ElementsQ4.txt` | Element connectivity for the Q4 mesh. |

## Outputs

The implementations calculate the nodal temperature distribution and generate temperature contour plots for the corresponding finite element meshes.

## Requirements

- MATLAB
- The corresponding nodal coordinate and element connectivity files for each formulation.

## Results

### CST Elements

![CST Temperature Distribution](Results/CST-Temperature.png)

![CST Mesh Distribution](Results/CST-Mesh.png)

### Q4 Elements

![Q4 Temperature Distribution](Results/Q4-Temperature.png)

![Q4 Mesh Distribution](Results/Q4-Mesh.png)

### Abaqus

![Abaqus Temperature Distribution](Results/Abaqus-Temperature.png)

![Abaqus Mesh Distribution](Results/Abaqus-Mesh.png)

## Running the Code

1. Open the project folder in MATLAB.
2. Place the corresponding mesh input files in the appropriate directories.
3. Run the CST or Q4 MATLAB implementation.
4. View the calculated nodal temperatures and temperature contour plots.

## Project Structure

```text
2d-steady-state-heat-transfer/
│
├── README.md
│
├── CST/
│   ├── HeatTransfer2DFEMCST.m
│   ├── NodesCST.txt
│   └── ElementsCST.txt
│
├── Q4/
│   ├── HeatTransfer2DFEMQ4.m
│   ├── NodesQ4.txt
│   └── ElementsQ4.txt
│
└── Results/
    ├── CST-Temperature.png
    ├── CST-Mesh.png
    ├── CST-Temperature.txt
    ├── Q4-Temperature.png
    ├── Q4-Mesh.png
    ├── Q4-Temperature.txt
    ├── Abaqus-Temperature.png
    └── Abaqus-Mesh.png
```
