# Chef Recipe for Firewall Configuration
#
# This recipe configures firewall rules using the iptables or ufw resources
# depending on the platform.

# Configure default firewall rules
firewall 'default' do
  action :install
end

# Allow SSH connections (port 22)
firewall_rule 'ssh' do
  port     22
  protocol 'tcp'
  direction 'in'
  action   :allow
end

# Allow HTTP connections (port 80)
firewall_rule 'http' do
  port     80
  protocol 'tcp'
  direction 'in'
  action   :allow
end

# Allow HTTPS connections (port 443)
firewall_rule 'https' do
  port     443
  protocol 'tcp'
  direction 'in'
  action   :allow
end

# Allow loopback connections (essential for system operations)
firewall_rule 'loopback' do
  interface 'lo'
  action    :allow
end

# Allow established connections (for outbound traffic)
firewall_rule 'allow_established' do
  connection_state ['ESTABLISHED', 'RELATED']
  action         :allow
end

# Deny all other incoming connections by default
firewall_rule 'deny_all_other_incoming' do
  direction 'in'
  action    :deny
  position  100
end

# Example: Allow custom port (e.g., 8080)
firewall_rule 'custom_port' do
  port   8080
  protocol 'tcp'
  direction 'in'
  action :allow
  only_if { node['platform'] != 'windows' }
end

# Example: Block specific IP address
firewall_rule 'block_ip' do
  source '192.168.1.100'
  action :block
end