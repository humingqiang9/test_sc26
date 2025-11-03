#!/usr/bin/env ruby

# Script para simular o uso de template do Chef para gerar arquivo de configuração com nome aleatório

require 'erb'
require 'fileutils'

# Ler o template
template_content = File.read('/workspace/chef_cookbook/templates/config.erb')

# Definir variáveis para o template
variables = {
  port: 3000,
  host: 'example.com',
  debug: true,
  database_name: 'production_db',
  db_user: 'prod_user',
  db_password: 'secure_password_123',
  log_level: 'DEBUG',
  log_file: '/var/log/myapp.log'
}

# Criar um contexto para o template
class TemplateContext
  def initialize(variables)
    variables.each { |key, value| instance_variable_set("@#{key}", value) }
  end
  
  def get_binding
    binding
  end
end

context = TemplateContext.new(variables)

# Processar o template
erb = ERB.new(template_content)
rendered_config = erb.result(context.get_binding)

# Gerar um nome aleatório para o arquivo
random_name = "config_#{(0...8).map { ('a'..'z').to_a[rand(26)] }.join}_#{Time.now.to_i}"

# Caminho do arquivo de saída
output_file = "/tmp/#{random_name}.conf"

# Escrever o conteúdo no arquivo
File.write(output_file, rendered_config)

puts "Arquivo de configuração gerado com nome aleatório: #{output_file}"

# Mostrar o conteúdo do arquivo gerado
puts "\nConteúdo do arquivo gerado:"
puts "=" * 50
puts rendered_config
puts "=" * 50