# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = $facts['networking']['primary'],
  $ip_address = $facts['networking']['ip'],
  $netmask = $facts['networking']['netmask'],
  $gateway = $facts['networking']['default_gateway'],
  $dns_servers = $facts['networking']['dns']['nameservers']

  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    require => Package['net-tools'],
    notify  => Exec['restart-networking'],
  }

  # Install required packages
  package { 'net-tools':
    ensure => installed,
  }

  # Restart networking service after changes
  exec { 'restart-networking':
    command     => '/sbin/ifdown ${interface} && /sbin/ifup ${interface}',
    refreshonly => true,
  }

  # Configure DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv.conf.epp'),
    require => Package['net-tools'],
  }

  # Configure hostname
  file { '/etc/hostname':
    ensure  => file,
    content => "${facts['hostname']}\n",
    mode    => '0644',
    owner   => 'root',
    group   => 'root',
  }

  # Manage network service
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => [
      File['/etc/network/interfaces.d/${interface}'],
      File['/etc/hostname'],
    ],
  }
}

# Define resource for adding static routes
define puppet_network_config::route (
  String $destination,
  String $gateway,
  String $interface,
) {
  file { "/etc/network/routes/${name}":
    ensure  => file,
    content => "${destination} via ${gateway} dev ${interface}\n",
    require => Exec['create-routes-dir'],
  }

  exec { 'create-routes-dir':
    command     => '/bin/mkdir -p /etc/network/routes',
    creates     => '/etc/network/routes',
    unless      => '/bin/test -d /etc/network/routes',
  }
}

# Define resource for configuring bonding
define puppet_network_config::bond (
  Array[String] $slaves,
  String $ipaddress = undef,
  String $netmask = undef,
) {
  file { "/etc/network/interfaces.d/bond-${name}":
    ensure  => file,
    content => epp('puppet_network_config/bond.epp'),
    require => Package['ifenslave'],
  }

  package { 'ifenslave':
    ensure => installed,
  }
}