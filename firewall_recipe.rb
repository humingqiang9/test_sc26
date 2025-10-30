# Chef Recipe to Configure Firewall Rules

# Install the firewall cookbook resource
include_recipe 'firewall::default'

# Configure the firewall service
firewall 'default_firewall' do
  action [:enable, :start]
end

# Allow SSH connections (port 22)
firewall_rule 'ssh' do
  port 22
  protocol :tcp
  direction :in
  action :allow
  description 'Allow SSH connections'
end

# Allow HTTP connections (port 80)
firewall_rule 'http' do
  port 80
  protocol :tcp
  direction :in
  action :allow
  description 'Allow HTTP connections'
end

# Allow HTTPS connections (port 443)
firewall_rule 'https' do
  port 443
  protocol :tcp
  direction :in
  action :allow
  description 'Allow HTTPS connections'
end

# Allow loopback connections (important for local services)
firewall_rule 'allow_loopback' do
  interface 'lo'
  action :allow
  description 'Allow loopback connections'
end

# Optionally, you can deny all other incoming connections by default
# firewall_rule 'deny_all_other_incoming' do
#   action :deny
#   direction :in
#   position 1000
#   description 'Deny all other incoming connections'
# end