import tensorflow as tf
import numpy as np

print("Creating a simple linear regression model...")

# Generate simple data for linear regression
X = np.array([[i] for i in range(10)], dtype=np.float32)
y = np.array([[2*i + 1] for i in range(10)], dtype=np.float32)  # y = 2x + 1

# Create a simple model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, activation='linear', input_shape=(1,))
])

# Compile the model with a simple optimizer
model.compile(
    optimizer=tf.keras.optimizers.SGD(learning_rate=0.01),
    loss='mean_squared_error'
)

print("Model architecture:")
model.summary()

print("Training the model...")
# Train for a few epochs
for epoch in range(5):
    loss = model.train_on_batch(X, y)
    print(f"Epoch {epoch+1}, Loss: {loss:.4f}")

print("Model trained successfully!")

# Test the model
test_input = np.array([[5.0]], dtype=np.float32)
prediction = model.predict(test_input)
print(f"Test prediction for input 5.0: {prediction[0][0]:.4f}")
print(f"Expected value: {2*5.0 + 1:.1f}")

# Get the learned weights
weights, bias = model.layers[0].get_weights()
print(f"Learned weight: {float(weights[0][0]):.4f}")
print(f"Learned bias: {float(bias[0]):.4f}")