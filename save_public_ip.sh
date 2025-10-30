#!/bin/bash

# Initialize Terraform
terraform init

# Apply the configuration to generate the random filename and public IP
terraform apply -auto-approve -var="public_ip_address=203.0.113.10"  # Example IP, replace with actual IP source

# Get the outputs
PUBLIC_IP=$(terraform output -raw public_ip)
OUTPUT_FILENAME=$(terraform output -raw output_filename)

# Save the public IP to the randomly named file
echo "$PUBLIC_IP" > "$OUTPUT_FILENAME"

echo "Public IP ($PUBLIC_IP) saved to file: $OUTPUT_FILENAME"

# List the created file
ls -la *.txt