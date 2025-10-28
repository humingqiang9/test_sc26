# Puppet manifest to install Apache web server
class apache_install {
  package { 'apache2':
    ensure => installed,
  }

  service { 'apache2':
    ensure  => running,
    enable  => true,
    require => Package['apache2'],
  }

  # Open port 80 in firewall (if iptables is being used)
  exec { 'open_apache_port':
    command     => '/sbin/iptables -I INPUT -p tcp --dport 80 -j ACCEPT',
    onlyif      => '/sbin/iptables -C INPUT -p tcp --dport 80 -j ACCEPT',
    subscribe   => Package['apache2'],
  }
}

# Apply the class
include apache_install