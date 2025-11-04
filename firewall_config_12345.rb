# Chef Recipe to Configure Firewall Rules
#
# This recipe configures firewall rules using the Chef firewall resource

# Configure the firewall to allow SSH connections
firewall_rule 'ssh' do
  port     22
  protocol :tcp
  direction :in
  action   :allow
end

# Configure the firewall to allow HTTP connections
firewall_rule 'http' do
  port     80
  protocol :tcp
  direction :in
  action   :allow
end

# Configure the firewall to allow HTTPS connections
firewall_rule 'https' do
  port     443
  protocol :tcp
  direction :in
  action   :allow
end

# Configure the firewall to allow specific application ports
firewall_rule 'app_port_3000' do
  port     3000
  protocol :tcp
  direction :in
  action   :allow
end

# Example of blocking specific IPs
firewall_rule 'block_ip' do
  source   '192.168.1.100'
  action   :block
end

# Configure the firewall to allow loopback connections
firewall_rule 'allow_loopback' do
  interface 'lo'
  action    :allow
end

# Configure the firewall to allow established connections
firewall_rule 'allow_established' do
  command   '-m state --state RELATED,ESTABLISHED -j ACCEPT'
  position  1
  action    :allow
end

# Log dropped packets (optional)
firewall_rule 'log_dropped_packets' do
  command   '-j LOG --log-prefix "FIREWALL-DROP: "'
  action    :block
end