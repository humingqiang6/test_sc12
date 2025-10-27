import matplotlib.pyplot as plt
import numpy as np
import random
import string
import os

# Generate sample data
np.random.seed(42)
x = np.random.normal(50, 15, 100)
y = 2 * x + np.random.normal(0, 10, 100)

# Create a random filename
random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
filename = f"scatter_plot_{random_string}.png"

# Create the scatter plot
plt.figure(figsize=(10, 6))
plt.scatter(x, y, alpha=0.6, color='blue')
plt.plot(np.unique(x), np.poly1d(np.polyfit(x, y, 1))(np.unique(x)), color='red', linewidth=2)
plt.title('Scatter Plot')
plt.xlabel('X Values')
plt.ylabel('Y Values')

# Save the plot with the random filename
plt.savefig(filename)
plt.close()

print(f"Scatter plot saved as: {filename}")
print(f"File exists: {os.path.exists(filename)}")