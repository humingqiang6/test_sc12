import random
import string
import os

def create_random_filename():
    """Generate a random filename for the model file."""
    letters = string.ascii_lowercase + string.digits
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"model_{random_string}.py"

def generate_binary_classifier_model_file():
    """
    Generates a PyTorch binary classifier model in a randomly named file.
    """
    # Generate a random filename
    random_filename = create_random_filename()
    
    # Model code as a string template
    model_code = '''import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A neural network model for binary classification using PyTorch.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer for binary classification
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
    
    def forward(self, x):
        # First hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

# Example usage:
# model = BinaryClassifier(input_size=10)
# sample_input = torch.randn(5, 10)  # 5 samples with 10 features each
# output = model(sample_input)
# print(output)
'''
    
    # Write the model code to the randomly named file
    filepath = f'/workspace/{random_filename}'
    with open(filepath, 'w') as f:
        f.write(model_code)
    
    print(f"Binary classification model saved to: {filepath}")
    return filepath

if __name__ == "__main__":
    generate_binary_classifier_model_file()