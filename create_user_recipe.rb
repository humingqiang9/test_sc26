# Chef recipe to create a user

# Create a user with specified attributes
user 'demo_user' do
  comment 'Demo User Account'
  uid 12345
  gid 'users'
  home '/home/demo_user'
  shell '/bin/bash'
  password '$1$hashed$Password123'  # This should be a properly hashed password in real usage
  manage_home true
  action [:create]
end

# Create the user's home directory
directory '/home/demo_user' do
  owner 'demo_user'
  group 'users'
  mode '0755'
  action :create
  recursive true
end

# Add the user to additional groups if needed
group 'demo_user_additional' do
  action :modify
  members 'demo_user'
  append true
  only_if { ::File.exist?('/etc/group') }
end