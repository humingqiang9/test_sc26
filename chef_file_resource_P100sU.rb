# Recurso Chef para gestionar archivos
# Este recurso permite crear, actualizar, eliminar y gestionar permisos de archivos

file '/path/to/managed/file.txt' do
  owner 'root'
  group 'root'
  mode '0755'
  action :create
  content <<-EOH
Este es un archivo gestionado por Chef.
Puede contener cualquier contenido que necesites.
EOH
end

# Ejemplo de cómo copiar un archivo desde un origen local
cookbook_file '/etc/myconfig.conf' do
  source 'myconfig.conf'
  owner 'root'
  group 'root'
  mode '0644'
  action :create
end

# Ejemplo de cómo eliminar un archivo
file '/tmp/old_file.txt' do
  action :delete
end

# Ejemplo de cómo crear un directorio
directory '/opt/myapp/config' do
  owner 'myuser'
  group 'mygroup'
  mode '0755'
  recursive true
  action :create
end

# Ejemplo de cómo gestionar un archivo con contenido dinámico
template '/etc/myapp/config.ini' do
  source 'config.ini.erb'
  owner 'myuser'
  group 'mygroup'
  mode '0644'
  variables(
    database_host: 'localhost',
    database_port: 5432
  )
  action :create
end