# Recurso Chef para gestionar archivos
file '/tmp/example.txt' do
  content 'Este es un archivo de ejemplo gestionado por Chef'
  owner 'root'
  group 'root'
  mode '0644'
  action :create
end

# Otro ejemplo de recurso file con diferentes atributos
file '/tmp/config.txt' do
  content <<~EOF
    # Configuración de ejemplo
    server=localhost
    port=8080
    debug=false
  EOF
  owner 'root'
  group 'root'
  mode '0644'
  action [:create, :touch]
  backup 5
  notifies :restart, 'service[myapp]', :delayed
end