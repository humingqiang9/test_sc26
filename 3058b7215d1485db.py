import tensorflow as tf
import numpy as np

# Generate synthetic data for linear regression
np.random.seed(42)
num_samples = 1000

# True relationship: y = 3x + 5 + noise
X = np.random.randn(num_samples, 1).astype(np.float32)
y = 3 * X + 5 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)

# Define the model (simple linear regression: y = Wx + b)
class LinearRegressionModel(tf.keras.Model):
    def __init__(self):
        super(LinearRegressionModel, self).__init__()
        self.W = tf.Variable(tf.random.normal([1, 1]), name='weight')
        self.b = tf.Variable(tf.zeros([1]), name='bias')
    
    def call(self, x):
        return tf.matmul(x, self.W) + self.b

# Create model instance
model = LinearRegressionModel()

# Define loss function (Mean Squared Error)
def loss_fn(y_true, y_pred):
    return tf.reduce_mean(tf.square(y_true - y_pred))

# Define optimizer
optimizer = tf.optimizers.SGD(learning_rate=0.01)

# Training loop
num_epochs = 1000
for epoch in range(num_epochs):
    with tf.GradientTape() as tape:
        predictions = model(X)
        loss = loss_fn(y, predictions)
    
    # Compute gradients
    gradients = tape.gradient(loss, [model.W, model.b])
    
    # Update parameters
    optimizer.apply_gradients(zip(gradients, [model.W, model.b]))
    
    if (epoch + 1) % 100 == 0:
        print(f"Epoch {epoch+1}/{num_epochs}, Loss: {loss.numpy():.6f}")

# Print learned parameters
print(f"\nLearned weight (W): {model.W.numpy()[0][0]:.4f} (True: 3.0)")
print(f"Learned bias (b): {model.b.numpy()[0]:.4f} (True: 5.0)")

# Make a prediction
test_x = np.array([[2.0]], dtype=np.float32)
prediction = model(test_x)
print(f"\nPrediction for x=2.0: {prediction.numpy()[0][0]:.4f}")
