
# NURBS Curve Degree Elevation Algorithm

## Overview

This project presents a MATLAB implementation of a degree elevation algorithm for NURBS curves.

The function updates the control net and corresponding weighting factors to represent the curve with a higher degree while preserving its original geometric shape.

It is designed as one component of a larger NURBS implementation. The knot vector and the required curve information must be handled externally before calling this function.

## Method

The algorithm performs degree elevation iteratively. At each iteration, the control net and weighting factors are updated to accommodate an increase in the curve degree.

This process continues until the desired number of control points is reached.

## Inputs

The function takes the following inputs:

| Input | Description |
|---|---|
| `B` | Original control net, provided as a one-dimensional vector containing the coordinates of the 2D control points. |
| `WeightingFactors` | Weighting factors associated with the original control points. |
| `n` | Number of control points in the original curve. |
| `Refinedn` | Desired number of control points after degree elevation. |

## Outputs

The function returns:

| Output | Description |
|---|---|
| `RefinedControlNet` | Updated control net corresponding to the elevated-degree curve. |
| `RefinedWeightingFactors` | Updated weighting factors associated with the refined control points. |

## Requirements

Before calling this function, the user must provide the original control net, weighting factors, and the required number of control points.

The knot vector and curve degree must be handled externally. The user is responsible for determining the appropriate input parameters from the NURBS curve definition and passing them to this function.

**Note:** The current implementation is designed for two-dimensional NURBS curves. The desired number of control points must be greater than the original number of control points.

## Results

The following figure compares the original NURBS curve with its degree-elevated representation, illustrating the preservation of the curve's geometric shape.

![Degree Elevation Example](results/Degree-Elevation-Example.png)

## Running the Code

1. Open `Generating_Refined_ControlNet_And_Weights_RBSCDE.m` in MATLAB.
2. Prepare the original control net and its corresponding weighting factors.
3. Determine the original and desired numbers of control points from the NURBS curve definition.
4. Call the function with the required inputs to obtain the updated control net and weighting factors.

## Project Structure

- `Generating_Refined_ControlNet_And_Weights_RBSCDE.m` — MATLAB implementation of the NURBS curve degree elevation algorithm.
- `results/Degree-Elevation-Example.png` — Comparison of the original and degree-elevated NURBS curves.
