import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for demonstration
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)  # y = 2x + 1 + noise
    return X, y

# Generate training data
X_train, y_train = generate_data(1000)

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam',
              loss='mean_squared_error',
              metrics=['mae'])

# Train the model
print("Training the linear regression model...")
history = model.fit(X_train, y_train, epochs=50, verbose=0)

# Print final loss
print(f"Final loss: {history.history['loss'][-1]:.4f}")

# Make a prediction example
sample_input = np.array([[1.0]], dtype=np.float32)
prediction = model.predict(sample_input)
print(f"Prediction for input {sample_input[0][0]}: {prediction[0][0]:.4f}")

# Save the model
model.save('linear_regression_trained_model.h5')
print("Model saved as 'linear_regression_trained_model.h5'")

# Generate a random filename and save this script with that name
def generate_random_filename():
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"linear_regression_{random_string}.py"

# In a real scenario, we would save this script with a random name,
# but since we're already in the script, we just print what the random name would be
random_script_name = generate_random_filename()
print(f"This script would be saved with the random name: {random_script_name}")