# Chef Resource: File Management

property :file_path, String, name_property: true
property :content, String, default: ''
property :owner, String, default: 'root'
property :group, String, default: 'root'
property :mode, String, default: '0644'
property :action, Symbol, default: :create

action :create do
  file new_resource.file_path do
    content new_resource.content
    owner new_resource.owner
    group new_resource.group
    mode new_resource.mode
    action :create
  end
  
  notifies :restart, 'service[example]', :delayed if defined?(service)
end

action :delete do
  file new_resource.file_path do
    action :delete
  end
end

action :update do
  file new_resource.file_path do
    content new_resource.content
    owner new_resource.owner
    group new_resource.group
    mode new_resource.mode
    action :create_if_missing
  end
end