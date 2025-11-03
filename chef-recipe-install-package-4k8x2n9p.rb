#
# Cookbook Name:: sample_cookbook
# Recipe:: default
#
# Copyright (c) 2025 The Authors, All Rights Reserved.

# Install a sample package (using curl as an example)
package 'curl' do
  action :install
end

# You can replace 'curl' with any package you want to install
# For example, to install git:
#
# package 'git' do
#   action :install
# end

# Additional example with conditional installation
package 'vim' do
  action :install
  not_if { ::File.exist?('/usr/bin/vim') } # Only install if vim doesn't exist
end