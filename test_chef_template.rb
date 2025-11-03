#!/usr/bin/env ruby

# Test script to demonstrate the Chef template functionality
require 'securerandom'
require 'erb'
require 'fileutils'

# Sample node data (simulating Chef's node object)
node_data = {
  'hostname' => 'test-server'
}

# Generate a random filename
random_filename = "config_#{SecureRandom.hex(8)}.conf"

puts "Generating configuration file with random name: #{random_filename}"

# Read the template
template_content = File.read('/workspace/chef_recipes/templates/sample_config.erb')

# Process the template with ERB
processed_config = ERB.new(template_content).result_with_hash(
  timestamp: Time.now.strftime('%Y-%m-%d %H:%M:%S'),
  random_id: SecureRandom.uuid,
  hostname: node_data['hostname'] || 'localhost'
)

# Write the processed template to a file with the random name
output_path = "/tmp/#{random_filename}"
File.write(output_path, processed_config)

puts "Configuration file created at: #{output_path}"
puts "File contents:"
puts "-" * 50
puts processed_config
puts "-" * 50