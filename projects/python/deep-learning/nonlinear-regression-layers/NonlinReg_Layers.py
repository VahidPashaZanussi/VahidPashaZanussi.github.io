# Step 1: import necessary libs
import tensorflow as tf
from tensorflow import keras
import numpy as np
import matplotlib.pyplot as plt
from sklearn. model_selection import train_test_split

# Step 2: generate the dataset
X = np.arange (-80, 80.5, 0.5)
Y = X ** 2 + 5 * X + 3

# Step 3: split the dataset into Train and Test data
X_Train, X_Test, Y_Train, Y_Test = train_test_split (X, Y, test_size=0.2)
X_Train.shape, X_Test.shape

# Step 4: define the models
# First way
Model_1 = keras.Sequential([
    keras.layers.Dense(units=1024, activation='relu', input_shape =[1]),  # one hidden layer with 1024 neurons and one input layer
    keras.layers.Dense(units=1)                                           # output layer with 1 neuron and linear activation
])

Model_2 = keras.Sequential([
    keras.layers.Dense(units=256, activation='relu', input_shape =[1]),   # 1st hidden layer with 256 neurons and one input layer
    keras.layers.Dense(units=256, activation='relu'),                     # 2nd hidden layer with 256 neurons
    keras.layers.Dense(units=256, activation='relu'),                     # 3rd hidden layer with 256 neurons
    keras.layers.Dense(units=256, activation='relu'),                     # 4th hidden layer with 256 neurons
    keras.layers.Dense(units=1, activation='relu'),                       # output layer with 1 neuron and linear activation
])

# Second way
#Model_1 = keras.Sequential()
#Model_1.add(keras.layers.Dense(units=1024, input_shape =[1], activation='relu'))  # one hidden layer with 1024 neurons and one input layer
#Model_1.add(keras.layers.Dense(units=1))                                          # output layer with 1 neuron and linear activation

#Model_2 = keras.Sequential()
#Model_2.add(keras.layers.Dense(units=256, input_shape =[1], activation='relu'))   # 1st hidden layer with 256 neurons and one input layer
#Model_2.add(keras.layers.Dense(units=256, activation='relu'))                     # 2nd hidden layer with 256 neurons
#Model_2.add(keras.layers.Dense(units=256, activation='relu'))                     # 3rd hidden layer with 256 neurons
#Model_2.add(keras.layers.Dense(units=256, activation='relu'))                     # 4th hidden layer with 256 neurons
#Model_2.add(keras.layers.Dense(units=1))                                          # output layer with 1 neuron and linear activation

# Step 5: compile the models
Model_1. compile (optimizer='adam', loss='mean_squared_error')
Model_1.summary()

Model_2. compile (optimizer='adam', loss='mean_squared_error')
Model_2.summary()

# Step 6: train the models
Hist_1 = Model_1.fit (X_Train, Y_Train, batch_size=64, epochs=1000, validation_data=(X_Test, Y_Test))

Hist_2 = Model_2. fit (X_Train, Y_Train, batch_size=64, epochs=1000, validation_data =(X_Test, Y_Test))

# Step 7: model predictions
Y_Pred_1 = Model_1. predict (X_Test)

Y_Pred_2 = Model_2. predict (X_Test)

# Step 8: plot the results
plt. scatter (X_Test, Y_Test, color='g', label='Actual Data', linewidths=6)
plt. scatter (X_Test, Y_Pred_1, color='b', label='Model 1 Prediction', linewidths=1)
plt. scatter (X_Test, Y_Pred_2, color='r', label='Model 2 Prediction', linewidths=1)

plt. xlabel('X_Test')
plt. ylabel('Y_Test/Y_Pred')
plt. title ('Comparison of Model_1 and Model_2')

plt. legend()
plt. show()

# Step 9: plot models entire history (val_loss)
plt. plot (Hist_1. history ['val_loss'], linewidth=0.5, color='b', label='Hist. of Model 1')
plt. plot (Hist_2. history ['val_loss'], linewidth=0.5, color='r', label='Hist. of Model 2')

plt. xlabel ('Iteration')
plt. ylabel ('loss')
plt. title ('Complete History Comparison of Model 1 and Model 2')

plt. legend()
plt. show()

# Step 10: plot models last 200 history iterations (val_loss)
plt. plot (Hist_1. history ['val_loss'][800:], linewidth=0.5, color='b', label='Hist. of Model 1')
plt. plot (Hist_2. history ['val_loss'][800:], linewidth=0.5, color='r', label='Hist. of Model 2')

plt. xlabel ('Iteration')
plt. ylabel ('loss')
plt. title ('Comparison of the Last 200 Iterations of Model 1 and Model 2')

plt. legend()
plt. show()