class apache::vhost (
  String $servername = $facts['networking']['fqdn'],
  String $docroot = '/var/www/html',
  Integer $port = 80,
) {
  file { "/etc/apache2/sites-available/${servername}.conf":
    ensure  => file,
    content => epp("apache/vhost.erb", { 'servername' => $servername, 'docroot' => $docroot, 'port' => $port }),
    notify  => Service['apache2'],
  }

  exec { "a2ensite-${servername}":
    command => "a2ensite ${servername}.conf && systemctl reload apache2",
    unless  => "test -L /etc/apache2/sites-enabled/${servername}.conf",
    require => File["/etc/apache2/sites-available/${servername}.conf"],
  }
}
