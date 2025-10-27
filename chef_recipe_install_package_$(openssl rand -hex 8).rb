# Chef Recipe for Installing a Package
#
# This recipe installs a package using the package resource

# Install a common package (e.g., curl)
package 'curl' do
  action :install
end

# You can install other packages by adding more package resources like:
# package 'git' do
#   action :install
# # end
# 
# package 'vim' do
#   action :install
# end

# The package resource will work across different platforms
# It automatically detects the platform and uses the appropriate package manager
# (apt, yum, zypper, etc.)