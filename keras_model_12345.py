import keras
from keras import layers
import numpy as np

def create_model():
    """Function to create a Keras model with one dense layer."""
    model = keras.Sequential([
        layers.Dense(10, activation='relu', input_dim=5)  # Example: 5 input features, 10 neurons
    ])
    return model

print("Keras model function defined successfully! Call create_model() to instantiate the model.")