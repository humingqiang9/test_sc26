# Chef Recipe to create a user

# Create a user with specified attributes
user 'demo_user' do
  comment 'Demo User Account'
  uid 1001
  gid 'users'
  home '/home/demo_user'
  shell '/bin/bash'
  password '$1$hashed$Password123'  # This is a placeholder hash
  manage_home true
  action :create
end

# Create the user's group as well
group 'demo_user' do
  gid 1001
  members 'demo_user'
  action :create
end