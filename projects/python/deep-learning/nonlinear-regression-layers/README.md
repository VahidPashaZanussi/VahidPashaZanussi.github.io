# Comparison of Two Nonlinear Regression Models with Different Layering for a 2D Dataset

## Overview

This project implements and compares two neural network architectures for a nonlinear regression problem using a two-dimensional dataset. Both models are developed using TensorFlow and Keras, with different numbers of hidden layers.

## Method

The dataset is generated using the following nonlinear function:

\[
Y = X^2 + 5X + 3
\]

The dataset is divided into training and testing subsets.

Two neural network architectures are implemented:

1. **Model 1 – Single Hidden Layer:** Consists of one hidden layer with 1024 neurons and ReLU activation.
2. **Model 2 – Four Hidden Layers:** Consists of four hidden layers, each containing 256 neurons with ReLU activation.

Both models are compiled using the Adam optimizer and Mean Squared Error (MSE) loss function. The models are trained for 1000 epochs with a batch size of 64.

Their predictions and validation loss histories are compared to investigate the effect of network depth on nonlinear regression performance.

## Inputs

No external dataset is required. The input dataset is generated directly within the Python script.

## Outputs

- Predictions of both models on the test dataset.
- Comparison of actual data and predicted values.
- Comparison of model training histories using validation loss.
- Comparison of the final 200 epochs of validation loss histories.

## Requirements

- Python 3
- TensorFlow / Keras
- NumPy
- Matplotlib
- Scikit-learn

## Results

### Model Architecture Comparison

![Model Architecture Comparison](results/Model-Architecture-Comparison.png)

### Performance Metrics Comparison

![Performance Metrics Comparison](results/Performance-Metrics.png)

### Test History

![Test History](results/Test-History.png)

### Training History

![Training History](results/Training-History.png)

### Prediction Comparison

![Prediction Comparison](results/Prediction-Comparison.png)

## Running the Code

Run `NonlinReg_Layers.py` in a Python environment with the required libraries installed. The dataset generation, model definition, training, prediction, and result visualization are performed within the script.

## Project Structure

```text
nonlinear-regression-layers/
├── README.md
├── NonlinReg_Layers.py
└── results/
    ├── Model-Architecture-Comparison.png
    ├── Performance-Metrics.png
    ├── Test-History.png
    ├── Training-History.png
    └── Prediction-Comparison.png
```
