# NURBS Solid Degree Elevation Algorithm

## Overview

This project contains a MATLAB implementation of the degree elevation procedure for a NURBS solid. The algorithm updates the control net and weighting factors to increase the degree of the solid in the three parametric directions: \(\xi\), \(\eta\), and \(\zeta\).

This implementation is a component of a broader NURBS Solid modeling framework. It operates on the control net and weighting factors prepared by the preceding stages of the framework, while other modules handle the remaining operations, such as basis function generation and knot vector processing.

## Method

The degree elevation procedure is performed sequentially along the three parametric directions:

- **\(\xi\)-direction:** Degree elevation is applied to control point sequences along the \(\xi\)-direction for each combination of the other two parametric directions.
- **\(\eta\)-direction:** The updated control net and weighting factors are processed along the \(\eta\)-direction.
- **\(\zeta\)-direction:** The final degree elevation pass is performed along the \(\zeta\)-direction.

The helper function `Degree_Elevation_RBSSolidDE.m` performs the degree elevation of individual control point sequences using rational weighted blending. Both the control points and their corresponding weights are updated during this process.

The degree elevation can be performed independently in each parametric direction. If no elevation is required in a particular direction, the original control net and weighting factors are retained in that direction.

## Inputs

The main function receives the following inputs:

| Parameter | Description |
|---|---|
| `n`, `m`, `l` | Original numbers of control points in the \(\xi\), \(\eta\), and \(\zeta\) directions, respectively. |
| `nRefined`, `mRefined`, `lRefined` | Desired numbers of control points after degree elevation in the three parametric directions. |
| `WeightingFactors` | Original weighting factors arranged in a matrix of size \((n \times l) \times m\). |
| `B` | Original control net arranged in a matrix of size \((n \times l) \times (3m)\), with the three coordinates of each control point stored in consecutive columns. |

## Outputs

| Parameter | Description |
|---|---|
| `RefinedWeightingFactors` | Updated weighting factors with dimensions \((nRefined \times lRefined) \times mRefined\). |
| `RefinedControlNet` | Updated control net with dimensions \((nRefined \times lRefined) \times (3mRefined)\). |

## Requirements

- MATLAB
- Both MATLAB function files must be placed in the same directory:
  - `Generating_Refined_Control_Net_And_Weights_RBSSolidDE.m`
  - `Degree_Elevation_RBSSolidDE.m`

## Results

The following figure illustrates an example of NURBS solid degree elevation.

![NURBS Solid Degree Elevation](results/NURBS-Solid-Degree-Elevation.png)

## Running the Code

1. Prepare the original control net and weighting factors using the preceding stages of the NURBS Solid framework.
2. Specify the original and desired numbers of control points in the three parametric directions.
3. Place both MATLAB function files in the same directory.
4. Call the main function:

```matlab
[RefinedWeightingFactors, RefinedControlNet] = ...
    Generating_Refined_Control_Net_And_Weights_RBSSolidDE( ...
    n, m, l, nRefined, mRefined, lRefined, WeightingFactors, B);
```

The function returns the updated control net and weighting factors for the subsequent stages of the NURBS Solid framework.

## Project Structure

```text
nurbs-solid-degree-elevation/
│
├── README.md
├── Generating_Refined_Control_Net_And_Weights_RBSSolidDE.m
├── Degree_Elevation_RBSSolidDE.m
│
└── results/
    └── NURBS-Solid-Degree-Elevation.png
```
