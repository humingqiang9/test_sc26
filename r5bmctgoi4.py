import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt
from sklearn.model_selection import train_test_split

def create_linear_regression_model():
    """
    Creates and trains a simple linear regression model using TensorFlow
    """
    # Generate sample data for linear regression
    np.random.seed(42)
    X = np.random.randn(1000, 1).astype(np.float32)
    y = 3 * X + 2 + np.random.randn(1000, 1).astype(np.float32) * 0.1  # y = 3x + 2 + noise
    
    # Split the data into training and testing sets
    X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2, random_state=42)
    
    # Create a simple linear regression model
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,), activation='linear')
    ])
    
    # Compile the model
    model.compile(
        optimizer='adam',
        loss='mean_squared_error',
        metrics=['mae']
    )
    
    # Print model summary
    print("Model Summary:")
    model.summary()
    
    # Train the model
    print("\nTraining the model...")
    history = model.fit(
        X_train, y_train,
        epochs=100,
        batch_size=32,
        validation_split=0.2,
        verbose=1
    )
    
    # Evaluate the model
    print("\nEvaluating the model...")
    test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
    print(f"Test Loss (MSE): {test_loss}")
    print(f"Test MAE: {test_mae}")
    
    # Make predictions
    y_pred = model.predict(X_test)
    
    # Get the learned weights
    weights, bias = model.layers[0].get_weights()
    print(f"\nLearned weight: {weights[0][0]:.4f}")
    print(f"Learned bias: {bias[0]:.4f}")
    
    # Plot the results
    plt.figure(figsize=(12, 4))
    
    # Plot training history
    plt.subplot(1, 2, 1)
    plt.plot(history.history['loss'], label='Training Loss')
    plt.plot(history.history['val_loss'], label='Validation Loss')
    plt.title('Model Loss Over Epochs')
    plt.xlabel('Epoch')
    plt.ylabel('Loss')
    plt.legend()
    
    # Plot predictions vs actual
    plt.subplot(1, 2, 2)
    plt.scatter(X_test, y_test, alpha=0.5, label='Actual')
    plt.scatter(X_test, y_pred, alpha=0.5, label='Predicted')
    plt.title('Actual vs Predicted Values')
    plt.xlabel('X')
    plt.ylabel('y')
    plt.legend()
    
    plt.tight_layout()
    plt.show()
    
    # Save the model
    model.save('linear_regression_trained_model')
    print("\nModel saved successfully!")
    
    return model

if __name__ == "__main__":
    model = create_linear_regression_model()