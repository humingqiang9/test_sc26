#!/usr/bin/env python3

import random
import string
import os

# Simulate the Terraform output - in a real scenario this would come from Terraform
public_ip = "203.0.113.15"  # Example public IP

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.txt'

# Save the IP to the random filename
with open(random_filename, 'w') as f:
    f.write(public_ip)

print(f"Public IP address saved to: {random_filename}")
print(f"IP Address: {public_ip}")

# Show the content of the created file
with open(random_filename, 'r') as f:
    print(f"File content: {f.read()}")