# Step 1: import necessary libs
import tensorflow as tf
from tensorflow import keras
from keras.utils import to_categorical
import numpy as np
import matplotlib.pyplot as plt

# Step 2: generate the dataset
MNIST_Dataset = keras.datasets.mnist

# Step 3: split the dataset into Train and Test data
(Train_Features, Train_Labels), (Test_Features, Test_Labels) = MNIST_Dataset. load_data()

# Step 5: normalize the MNIST dataset
Difference = Max_Value - Min_Value

Train_Features = Train_Features / float (Difference)     # We use 255.0 not 255 to get float values for Train_Features
Test_Features = Test_Features / float (Difference)       # We use 255.0 not 255 to get float values for Test_Features

# Step 6: define the model: with the second way
MNIST_Model = keras.Sequential ()

MNIST_Model.add(keras.layers.Flatten())   # Flattening dataset after the model's definition

MNIST_Model.add(keras.layers.Dense(units=128, input_shape =[1], activation='relu'))   # 1st layer with 128 neurons and one input layer

MNIST_Model.add(keras.layers.Dense(units=128, activation='relu'))   # 2nd layer with 128 neurons

MNIST_Model.add(keras.layers.Dense(units=10, activation='softmax'))   # Output layer with 10 neurons since we have 10 classes (0, 1, ..., 9)

# Step 7: compile the model
MNIST_Model. compile (optimizer=tf.optimizers.Adam(), loss=tf.losses.sparse_categorical_crossentropy, metrics=['accuracy'])

# Step 8: build the model
MNIST_Model. build (input_shape=(None, 28, 28))

# See the summary of the model
MNIST_Model. summary ()

# Step 9: train the model
Hist = MNIST_Model. fit (Train_Features, Train_Labels, epochs=100, batch_size=256, validation_data=(Test_Features, Test_Labels))

# Step 10: plot a sample
Index = 100

print (f"\nThe label of sample {100}: {Test_Labels [Index]}\n")

Image = Test_Features [Index]
plt. gray()
plt. imshow(Image)
plt. show()

# reshape the sample and model's prediction
Sample = np. reshape (Image, (-1, 28, 28))
MNIST_Model. predict (Sample)

# Step 11: plot the accuracies
Labels = ['Train', 'Test (Validation Data)']

Acc_Train = Hist.history['accuracy']
plt. plot (Acc_Train, color='b', label=Labels[0])

Acc_Test = Hist.history['val_accuracy']
plt. plot (Acc_Test, color='r', label=Labels[1])

plt. xlabel('Iteration')
plt. ylabel('Accuracy')
plt. title('Accuracy History')

plt. legend()
plt. show()

# Step 11: plot the losses

Loss_Train = Hist. history ['loss']
plt. plot (Loss_Train, color='b', label=Labels[0])

Loss_Test = Hist. history ['val_loss']
plt. plot (Loss_Test, color='r', label=Labels[1])

plt. xlabel('Iteration')
plt. ylabel('Loss')
plt. title('Loss History')

plt. legend()
plt. show()
