class haproxy (
  Array[String] $backends = ['10.0.0.11','10.0.0.12'],
  Integer $lb_port = 80,
) {
  package { 'haproxy':
    ensure => installed,
  }

  file { '/etc/haproxy/haproxy.cfg':
    ensure  => file,
    content => template('haproxy/haproxy.cfg.erb'),
    notify  => Service['haproxy'],
  }

  service { 'haproxy':
    ensure => running,
    enable => true,
  }
}
