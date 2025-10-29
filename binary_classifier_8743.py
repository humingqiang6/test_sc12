import torch
import torch.nn as nn
import torch.nn.functional as F
import torch.optim as optim

class BinaryClassifier(nn.Module):
    """
    A neural network model for binary classification using PyTorch.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        """
        Initialize the neural network layers.
        
        Args:
            input_size (int): Number of input features
            hidden_size1 (int): Size of the first hidden layer
            hidden_size2 (int): Size of the second hidden layer
            dropout_rate (float): Dropout rate for regularization
        """
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer for binary classification
        
        # Dropout layer for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization layers
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
    
    def forward(self, x):
        """
        Forward pass through the network.
        
        Args:
            x (torch.Tensor): Input tensor of shape (batch_size, input_size)
        
        Returns:
            torch.Tensor: Output tensor of shape (batch_size, 1) with sigmoid activation
        """
        # First hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

def train_model(model, train_loader, criterion, optimizer, num_epochs=10, device='cpu'):
    """
    Train the binary classification model.
    
    Args:
        model (nn.Module): The model to train
        train_loader (DataLoader): Training data loader
        criterion: Loss function
        optimizer: Optimization algorithm
        num_epochs (int): Number of training epochs
        device (str): Device to train on ('cpu' or 'cuda')
    
    Returns:
        list: Training losses for each epoch
    """
    model.train()
    losses = []
    
    for epoch in range(num_epochs):
        epoch_loss = 0.0
        for batch_idx, (data, target) in enumerate(train_loader):
            data, target = data.to(device), target.to(device).float().unsqueeze(1)
            
            optimizer.zero_grad()
            output = model(data)
            loss = criterion(output, target)
            loss.backward()
            optimizer.step()
            
            epoch_loss += loss.item()
        
        avg_loss = epoch_loss / len(train_loader)
        losses.append(avg_loss)
        print(f'Epoch [{epoch+1}/{num_epochs}], Loss: {avg_loss:.4f}')
    
    return losses

def evaluate_model(model, test_loader, device='cpu'):
    """
    Evaluate the binary classification model.
    
    Args:
        model (nn.Module): The trained model
        test_loader (DataLoader): Test data loader
        device (str): Device to evaluate on ('cpu' or 'cuda')
    
    Returns:
        tuple: Accuracy, precision, recall, and F1 score
    """
    model.eval()
    correct = 0
    total = 0
    true_positives = 0
    false_positives = 0
    false_negatives = 0
    
    with torch.no_grad():
        for data, target in test_loader:
            data, target = data.to(device), target.to(device)
            outputs = model(data)
            predicted = (outputs > 0.5).float()
            total += target.size(0)
            correct += (predicted.squeeze() == target.float()).sum().item()
            
            # Calculate metrics for F1 score
            true_positives += ((predicted == 1) & (target == 1)).sum().item()
            false_positives += ((predicted == 1) & (target == 0)).sum().item()
            false_negatives += ((predicted == 0) & (target == 1)).sum().item()
    
    accuracy = correct / total
    precision = true_positives / (true_positives + false_positives + 1e-8)  # Adding small value to avoid division by zero
    recall = true_positives / (true_positives + false_negatives + 1e-8)
    f1_score = 2 * (precision * recall) / (precision + recall + 1e-8)
    
    return accuracy, precision, recall, f1_score

# Example usage:
if __name__ == "__main__":
    # Example: Create a model for binary classification with 10 input features
    model = BinaryClassifier(input_size=10)
    
    # Print model architecture
    print("Model Architecture:")
    print(model)
    
    # Example: Create dummy data for testing
    sample_input = torch.randn(5, 10)  # 5 samples, 10 features each
    output = model(sample_input)
    print(f"\nSample input shape: {sample_input.shape}")
    print(f"Sample output shape: {output.shape}")
    print(f"Sample output: {output.flatten()}")
    
    # Example of how to set up training
    # criterion = nn.BCELoss()  # Binary Cross Entropy Loss
    # optimizer = optim.Adam(model.parameters(), lr=0.001)
    
    print("\nModel created successfully!")