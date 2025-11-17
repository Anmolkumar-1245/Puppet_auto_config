class common {
  package { ['vim', 'curl', 'git']:
    ensure => installed,
  }

  # ensure timezone (example)
  file { '/etc/timezone':
    ensure  => file,
    content => "UTC\n",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  service { 'ntp':
    ensure => running,
    enable => true,
  }
}
