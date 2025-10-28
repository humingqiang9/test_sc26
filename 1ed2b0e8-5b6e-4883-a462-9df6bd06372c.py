import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Generate synthetic data for linear regression
np.random.seed(42)
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd',  # Stochastic Gradient Descent
              loss='mean_squared_error',
              metrics=['mae'])  # Mean Absolute Error

# Display model architecture
print("Model Architecture:")
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(X, y, epochs=100, verbose=0)

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"\nLearned parameters:")
print(f"Weight: {weights[0][0]:.3f}")
print(f"Bias: {bias[0]:.3f}")

# Make predictions
predictions = model.predict(X)

# Print first few actual vs predicted values
print(f"\nFirst 5 actual vs predicted values:")
for i in range(5):
    print(f"X: {X[i][0]:.3f}, Actual: {y[i][0]:.3f}, Predicted: {predictions[i][0]:.3f}")

print("\nLinear regression model has been built and trained successfully!")