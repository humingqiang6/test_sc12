import tensorflow as tf
import numpy as np

# Create sample data for linear regression
X = np.random.rand(100, 1).astype(np.float32)
y = 2 * X + 1 + np.random.normal(scale=0.1, size=(100, 1)).astype(np.float32)

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

# Train the model
print("Training the model...")
model.fit(X, y, epochs=100, verbose=0)

# Make a prediction to verify the model works
test_input = np.array([[0.5]], dtype=np.float32)
prediction = model.predict(test_input)
print(f"Prediction for input {test_input[0][0]}: {prediction[0][0]:.4f}")

# Print model summary
print("\\nModel Summary:")
model.summary()

print("\\nLinear regression model created and trained successfully!")