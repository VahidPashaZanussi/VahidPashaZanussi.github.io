
# A Multi-Class Classification Model for Digit Image Prediction

## Overview

This project presents a multi-class classification model developed using Deep Learning to recognize handwritten digits. The model is trained and evaluated using the MNIST dataset, which contains grayscale images of handwritten digits from 0 to 9.

## Method

A sequential neural network is implemented using TensorFlow and Keras. The model consists of:

- A Flatten layer to convert the input images into a one-dimensional representation.
- Two hidden Dense layers, each containing 128 neurons with ReLU activation.
- An output Dense layer with 10 neurons and Softmax activation for multi-class classification.

The model is compiled using the Adam optimizer and sparse categorical cross-entropy loss function. Training and validation performance are monitored through accuracy and loss histories.

## Inputs

| Input | Description |
|---|---|
| MNIST Dataset | Handwritten digit images and their corresponding labels |
| Training Features | Training images with dimensions 28 × 28 |
| Training Labels | Corresponding digit labels (0–9) |
| Test Features | Test images with dimensions 28 × 28 |
| Test Labels | Corresponding test labels |

The MNIST dataset is loaded directly through the Keras datasets API.

## Outputs

- Trained neural network model.
- Predicted digit probabilities for a selected test image.
- Training and validation accuracy histories.
- Training and validation loss histories.
- Visualization of a sample input digit and its prediction.

## Requirements

- Python 3
- TensorFlow
- Keras
- NumPy
- Matplotlib

## Results

### Network Architecture

![Network Architecture](results/Network-Architecture.png)

### Training and Validation Loss

![Loss History](results/Loss-History.png)

### Training and Validation Accuracy

![Accuracy History](results/Accuracy-History.png)

### Sample Input Digit

![Sample Input Digit](results/Sample-Input-Digit.png)

### Digit Prediction Result

![Digit Prediction](results/Digit-Prediction.png)

## Running the Code

1. Install the required Python libraries.
2. Run `MultiClass_Digits.py`.
3. The MNIST dataset is loaded automatically.
4. The model is trained and its performance is evaluated using the test dataset.
5. Training histories and sample prediction results are generated.

## Project Structure

```text
multiclass-digits/
├── README.md
├── MultiClass_Digits.py
└── results/
    ├── Network-Architecture.png
    ├── Loss-History.png
    ├── Accuracy-History.png
    ├── Sample-Input-Digit.png
    └── Digit-Prediction.png
```
