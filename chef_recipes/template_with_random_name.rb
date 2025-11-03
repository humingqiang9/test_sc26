# Recipe to create a configuration file using a template with a random filename
require 'securerandom'

# Generate a random filename
random_filename = "config_#{SecureRandom.hex(8)}.conf"

# Create the configuration file using the template
template "/tmp/#{random_filename}" do
  source 'sample_config.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    :random_id => SecureRandom.uuid,
    :timestamp => Time.now.strftime('%Y-%m-%d %H:%M:%S'),
    :hostname => node['hostname'] || 'localhost'
  )
  action :create
end

puts "Configuration file created with random name: #{random_filename}"