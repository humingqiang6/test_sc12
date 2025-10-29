import tensorflow as tf
import numpy as np

# Generate random data for linear regression
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)  # y = 2x + 1 + noise

# Build a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd',  # Using SGD instead of Adam to avoid potential issues
              loss='mean_squared_error',
              metrics=['mae'])

# Train the model
print("Training the linear regression model...")
history = model.fit(X, y, epochs=10, verbose=1)

# Print final loss
print(f"Final loss: {history.history['loss'][-1]:.4f}")

# Show the learned parameters (should be close to slope=2 and intercept=1)
weights, bias = model.layers[0].get_weights()
print(f"Learned slope: {weights[0][0]:.4f}")
print(f"Learned intercept: {bias[0]:.4f}")

# Make a prediction example
sample_input = np.array([[1.0]], dtype=np.float32)
prediction = model.predict(sample_input, verbose=0)
print(f"Prediction for input {sample_input[0][0]}: {prediction[0][0]:.4f}")

print("Linear regression model built and trained successfully!")