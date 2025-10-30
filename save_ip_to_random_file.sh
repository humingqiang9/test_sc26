#!/bin/bash

# Initialize Terraform
terraform init

# Apply the configuration (this will use the default variable value)
terraform apply -auto-approve

# Get the public IP output from Terraform
PUBLIC_IP=$(terraform output -raw public_ip_address)

# Generate a random filename
RANDOM_FILENAME=$(mktemp --suffix=.txt)

# Save the IP to the random filename
echo "$PUBLIC_IP" > "$RANDOM_FILENAME"

echo "Public IP address saved to: $RANDOM_FILENAME"
echo "IP Address: $PUBLIC_IP"

# Show the content of the created file
cat "$RANDOM_FILENAME"