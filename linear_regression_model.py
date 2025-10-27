import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Generate synthetic data for linear regression
np.random.seed(42)
X = np.random.randn(1000, 1).astype(np.float32)
true_slope = 2.5
true_intercept = 1.0
noise = 0.5 * np.random.randn(1000, 1).astype(np.float32)
y = true_slope * X + true_intercept + noise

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

# Display model summary
print("Model Summary:")
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(X, y, epochs=100, verbose=0, validation_split=0.2)

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"\nLearned slope: {weights[0][0]:.3f}")
print(f"Learned intercept: {bias[0]:.3f}")
print(f"True slope: {true_slope}, True intercept: {true_intercept}")

# Make predictions
predictions = model.predict(X)

# Plot results
plt.figure(figsize=(10, 6))
plt.scatter(X, y, alpha=0.5, label='Data points')
plt.plot(X, predictions, color='red', label='Fitted line', linewidth=2)
plt.xlabel('X')
plt.ylabel('y')
plt.title('Linear Regression with TensorFlow')
plt.legend()
plt.grid(True, alpha=0.3)
plt.show()

# Evaluate the model
loss, mae = model.evaluate(X, y, verbose=0)
print(f"\nFinal loss (MSE): {loss:.4f}")
print(f"Final MAE: {mae:.4f}")

print("\nLinear regression model built and trained successfully!")