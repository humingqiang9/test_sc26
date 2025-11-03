# Receita Chef para gerar arquivo de configuração com nome aleatório

# Gerar um nome aleatório para o arquivo de configuração
random_name = "config_#{(0...8).map { ('a'..'z').to_a[rand(26)] }.join}_#{Time.now.to_i}"

# Usar o template para gerar o arquivo de configuração com nome aleatório
template "/tmp/#{random_name}.conf" do
  source 'config.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    port: 3000,
    host: 'example.com',
    debug: true,
    database_name: 'production_db',
    db_user: 'prod_user',
    db_password: 'secure_password_123',
    log_level: 'DEBUG',
    log_file: '/var/log/myapp.log'
  )
  action :create
end

# Exibir mensagem com o nome do arquivo gerado
ruby_block 'show_random_filename' do
  block do
    puts "Arquivo de configuração gerado com nome aleatório: /tmp/#{random_name}.conf"
  end
  action :run
end