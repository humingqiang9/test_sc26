# Chef recipe to create a user

user 'demo_user' do
  comment 'Demo User'
  uid 1001
  gid 'users'
  home '/home/demo_user'
  shell '/bin/bash'
  password '$1$hashed$password'  # This should be a properly hashed password
  action :create
end