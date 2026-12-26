# NURBS Surface Knot Insertion Algorithm

## Overview

This project presents a MATLAB implementation of a knot insertion algorithm for NURBS surfaces.

The function updates the control net and corresponding weighting factors based on the refined knot vectors while preserving the original surface geometry.

It is designed as one component of a larger NURBS implementation. The original and refined knot vectors and the required surface information must be provided externally before calling this function.

## Method

The algorithm performs knot insertion independently in the two parametric directions of the NURBS surface, ξ and η. In each direction, an alpha coefficient matrix is generated and applied to update the control net and weighting factors.

If refinement is not required in a particular direction, the corresponding alpha matrix is set to the identity matrix.

## Inputs

The function takes the following inputs:

| Input | Description |
|---|---|
| `p` | Degree of the NURBS surface in the ξ-direction. |
| `q` | Degree of the NURBS surface in the η-direction. |
| `n` | Number of original control points in the ξ-direction. |
| `m` | Number of original control points in the η-direction. |
| `nRefined` | Number of refined control points in the ξ-direction. |
| `mRefined` | Number of refined control points in the η-direction. |
| `Xnew` | Original knot vector in the ξ-direction. |
| `Ynew` | Original knot vector in the η-direction. |
| `RefinedX` | Refined knot vector in the ξ-direction. |
| `RefinedY` | Refined knot vector in the η-direction. |
| `WeightingFactors` | Original weighting factors associated with the NURBS surface. |
| `B` | Original control net containing the 3D coordinates of the control points. |

## Outputs

The function returns:

| Output | Description |
|---|---|
| `RefinedWeightingFactors` | Updated weighting factors corresponding to the refined NURBS surface. |
| `RefinedControlNet` | Updated control net after knot insertion. |
| `AlphaMatrixX` | Alpha coefficient matrix for the ξ-direction. |
| `AlphaMatrixY` | Alpha coefficient matrix for the η-direction. |

## Requirements

Before calling this function, the user must provide the original control net, weighting factors, original and refined knot vectors, surface degrees, and corresponding control point counts.

The original and refined knot vectors must be handled externally. The user is responsible for determining the appropriate input parameters from the NURBS surface definition and passing them to this function.

**Note:** The current implementation is designed for three-dimensional NURBS surfaces.

## Results

The following figure illustrates an example of a NURBS surface before and after applying the knot insertion algorithm, demonstrating the preservation of its geometric shape.

![NURBS Surface Knot Insertion](results/NURBS-Surface-Knot-Insertion.png)

## Running the Code

1. Download both `Generating_Refined_Control_Net_And_Weights_RBSSS.m` and `Generating_Alpha_Matrix_RBSSS.m` and place them in the same directory.
2. Prepare the original control net and its corresponding weighting factors.
3. Determine the original and refined knot vectors, surface degrees, and control point counts in both parametric directions.
4. Call `Generating_Refined_Control_Net_And_Weights_RBSSS` with the required inputs to obtain the updated control net, weighting factors, and alpha coefficient matrices.

**Note:** Both MATLAB function files must be located in the same directory for the main function to work correctly.

## Project Structure

- `Generating_Refined_Control_Net_And_Weights_RBSSS.m` — Main MATLAB implementation of the NURBS surface knot insertion algorithm.
- `Generating_Alpha_Matrix_RBSSS.m` — Helper function for generating the alpha coefficient matrices.
- `results/NURBS-Surface-Knot-Insertion.png` — Example of a NURBS surface before and after knot insertion.
