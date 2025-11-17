class apache (
  String $docroot = '/var/www/html',
  Integer $port = 80,
) {
  package { 'apache2':
    ensure => installed,
  }

  service { 'apache2':
    ensure => running,
    enable => true,
    require => Package['apache2'],
  }

  file { $docroot:
    ensure => directory,
    owner  => 'www-data',
    group  => 'www-data',
    mode   => '0755',
  }

  # deploy index.html
  file { "${docroot}/index.html":
    ensure  => file,
    content => "<h1>Hello from ${facts['networking']['hostname']}</h1>\n",
    owner   => 'www-data',
    group   => 'www-data',
    mode    => '0644',
  }

  # Optionally manage virtual host with template
  include apache::vhost
}
