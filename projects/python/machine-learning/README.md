# Machine Learning Functions

## Overview

This folder contains selected Python function implementations of machine learning algorithms for nonlinear regression and classification tasks. The functions are developed using Scikit-learn and provide model selection, training, and prediction capabilities.

## Methods

### 1. Multiple Nonlinear Regression Function

Implements a nonlinear regression function with two model options:

- **Decision Tree Regression:** Uses `DecisionTreeRegressor` with a user-defined maximum depth.
- **Polynomial Regression:** Combines `PolynomialFeatures` and `LinearRegression` to construct a polynomial regression model.

The function trains the selected model, predicts training and test data, and generates 3D plots comparing actual and predicted values.

### 2. Support Vector Machine (SVM) Algorithm Function

Implements a Support Vector Machine classifier using Scikit-learn's `SVC` class.

The user can select the desired kernel:

- RBF
- Polynomial
- Linear
- Sigmoid
- Precomputed

The function trains the selected SVM model and generates predictions for the training and test datasets.

## Inputs

### Multiple Nonlinear Regression Function

| Parameter | Description |
|---|---|
| `X_Train` | Training input features |
| `Y_Train` | Training target values |
| `X_Test` | Test input features |
| `Y_Test` | Test target values |
| `Directory` | Directory information used to determine the figure save path |

### Support Vector Machine Function

| Parameter | Description |
|---|---|
| `X_Train` | Training input features |
| `Y_Train` | Training class labels |
| `X_Test` | Test input features |

## Outputs

### Multiple Nonlinear Regression Function

- Training data predictions (`Y_Train_pred`)
- Test data predictions (`Y_Test_pred`)
- Model description
- Selected model configuration

### Support Vector Machine Function

- Training data predictions (`Y_Train_pred`)
- Test data predictions (`Y_Test_pred`)
- Algorithm name
- Selected kernel configuration

## Requirements

- Python 3
- NumPy
- Matplotlib
- Scikit-learn

## Running the Code

Import the desired function into your Python script, prepare the training and test datasets, and call the function with the required input arguments. The model configuration is selected interactively during execution.

## Project Structure

```text
machine-learning/
├── README.md
├── NonlinMultiReg.py
└── SupportVectorMachine.py
```
