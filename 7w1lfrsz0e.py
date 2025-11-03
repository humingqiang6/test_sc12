import tensorflow as tf
import numpy as np
import random

# Set random seed for reproducibility
random.seed(42)
np.random.seed(42)
tf.random.set_seed(42)

# Generate random data for linear regression
num_samples = 1000
X = np.random.randn(num_samples, 1).astype(np.float32)
# True parameters: y = 2.5 * x + 1.3 + noise
true_weights = 2.5
true_bias = 1.3
noise = 0.1 * np.random.randn(num_samples, 1).astype(np.float32)
y = true_weights * X + true_bias + noise

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

# Display model architecture
model.summary()

# Train the model
print("Training the model...")
history = model.fit(X, y, epochs=100, verbose=0, validation_split=0.2)

# Get the learned parameters
learned_weights = model.get_weights()[0][0][0]
learned_bias = model.get_weights()[1][0]

print(f"True weights: {true_weights}, True bias: {true_bias}")
print(f"Learned weights: {learned_weights:.3f}, Learned bias: {learned_bias:.3f}")

# Make predictions
predictions = model.predict(X[:5])
print("\nFirst 5 predictions vs actual values:")
for i in range(5):
    print(f"X: {X[i][0]:.3f}, Predicted: {predictions[i][0]:.3f}, Actual: {y[i][0]:.3f}")

# Save the model
model.save('linear_regression_trained_model')
print("\nModel saved successfully!")