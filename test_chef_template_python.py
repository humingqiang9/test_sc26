#!/usr/bin/env python3

# Test script to demonstrate the Chef template functionality using Python
import uuid
import datetime
import random
import string
import os

def generate_random_filename():
    """Generate a random filename similar to what Chef would do"""
    random_hex = ''.join(random.choices(string.hexdigits.lower(), k=8))
    return f"config_{random_hex}.conf"

def process_template(template_content, variables):
    """Process the template by replacing placeholders with actual values"""
    # Replace placeholders in the template
    processed_content = template_content
    
    # Replace placeholders with actual values
    for key, value in variables.items():
        placeholder = f"<%= @{key} %>"
        processed_content = processed_content.replace(placeholder, str(value))
    
    return processed_content

# Sample template content (similar to the ERB template)
template_content = """# Generated configuration file
# Created at: <%= @timestamp %>
# Random ID: <%= @random_id %>
# Hostname: <%= @hostname %>

[general]
config_id = <%= @random_id %>
generated_at = <%= @timestamp %>

[server]
hostname = <%= @hostname %>
port = 8080
enabled = true

[logging]
level = INFO
file = /var/log/app.log

[database]
host = localhost
port = 5432
name = myapp_db"""

# Generate random filename
random_filename = generate_random_filename()

print(f"Generating configuration file with random name: {random_filename}")

# Prepare template variables
variables = {
    'timestamp': datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S'),
    'random_id': str(uuid.uuid4()),
    'hostname': 'test-server'
}

# Process the template
processed_config = process_template(template_content, variables)

# Write the processed template to a file with the random name
output_path = f"/tmp/{random_filename}"
with open(output_path, 'w') as f:
    f.write(processed_config)

print(f"Configuration file created at: {output_path}")
print("File contents:")
print("-" * 50)
print(processed_config)
print("-" * 50)