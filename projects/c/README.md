# C Programming Functions

## Overview

This repository contains a collection of C functions developed for common programming tasks, numerical computations, and data management. The collection includes array operations, number conversion, matrix calculations, and structured data handling.

The functions are organized in a single source file with a corresponding header file, along with supporting functions for dynamic memory allocation and matrix operations.

## Implemented Functions

The collection includes the following functions:

1. **Linear Search (`LinearSearch`)**  
   Searches for a specified value in an array and returns the indices of all matching elements.

2. **Selection Sort (`SelectionSort`)**  
   Sorts the elements of an array in ascending order using the Selection Sort algorithm.

3. **Decimal to Hexadecimal Conversion (`DecHexa`)**  
   Converts an unsigned decimal integer to its hexadecimal representation using recursion.

4. **Matrix Multiplication (`MultiplyArr`)**  
   Multiplies two matrices with compatible dimensions and returns the resulting matrix.

5. **Course Information Management (`CoursesInfo`)**  
   Collects course information, including course title, code, lecturer, department, semester, dates, student statistics, and GPA. The information is then saved to a text file.

6. **Matrix Determinant (`DetMat`)**  
   Calculates the determinant of a square matrix using recursive expansion.

7. **Matrix Inversion (`InvMat`)**  
   Calculates the inverse of a square matrix using its determinant, cofactor matrix, and transpose.

## Function Inputs and Outputs

| Function | Inputs | Outputs |
|---|---|---|
| `LinearSearch` | Array, array size, target value | Number of matches and their indices |
| `SelectionSort` | Array and array size | Sorted array |
| `DecHexa` | Unsigned decimal integer | Hexadecimal representation printed to the console |
| `MultiplyArr` | Two matrices and their dimensions | Resulting matrix |
| `CoursesInfo` | User-provided course information | Text file containing course records |
| `DetMat` | Square matrix and its size | Matrix determinant |
| `InvMat` | Square matrix and its size | Inverse matrix, or `NULL` if the matrix is not invertible |

## Supporting Functions

The source code also includes supporting functions for memory management and matrix operations:

- **Memory Management:** `Int1DPtr`, `Fl2DPtr`, `FreeFl2DPtr`, `Dbl2DPtr`, and `FreeDbl2DPtr`.
- **Matrix Operations:** `TransMat` and `CoFactor`.

These functions are used internally by the main functions to allocate and release memory and perform matrix calculations.

## Requirements

- C compiler supporting the C99 standard or later.
- Standard C libraries: `stdio.h`, `stdlib.h`, and `string.h`.
- Math library: `math.h`.

## Running the Code

The functions are provided as a reusable collection and do not contain a standalone `main()` function.

To use them in another C program:

1. Include `C_Functions.h` in your main source file.
2. Compile your main file together with `C_Functions.c`.
3. Link the math library when compiling.

Example using GCC:

```bash
gcc -std=c99 main.c C_Functions.c -lm -o program
```

## Project Structure

```text
c/
├── README.md
├── C_Functions.c
└── C_Functions.h
```
