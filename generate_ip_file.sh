#!/bin/bash

# Script to generate a file with a random name containing a public IP

# Define the public IP (this would normally come from your infrastructure)
PUBLIC_IP="203.0.113.10"  # Replace with your actual public IP

# Generate a random filename
RANDOM_FILENAME="public_ip_$(openssl rand -hex 4).txt"

# Save the IP to the file
echo "$PUBLIC_IP" > "$RANDOM_FILENAME"

# Display the output similar to Terraform output
echo "Public IP: $PUBLIC_IP"
echo "Saved to file: $RANDOM_FILENAME"

# Create a simple output file that mimics Terraform output
cat << EOF > terraform_output_simulation.txt
Outputs:

public_ip = "$PUBLIC_IP"
random_filename = "$RANDOM_FILENAME"
EOF

echo "Output simulation saved to terraform_output_simulation.txt"