# Chef recipe to create a user

# Create a user with specified attributes
user 'chef_user' do
  comment 'Chef Managed User'
  uid 12346
  gid 'users'
  home '/home/chef_user'
  shell '/bin/bash'
  manage_home true
  action [:create, :manage]
end

# Ensure the user's group exists
group 'chef_user' do
  gid 12346
  members 'chef_user'
  action :create
end

# Set up basic user directories
directory '/home/chef_user/.ssh' do
  owner 'chef_user'
  group 'chef_user'
  mode '0700'
  action :create
  recursive true
end