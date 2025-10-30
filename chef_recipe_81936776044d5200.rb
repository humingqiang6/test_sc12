# Recipe to install git package
#
# Author:: Assistant
# Description:: This recipe installs the git package

package 'git' do
  action :install
end

# Optional: Print a message after installation
log 'Git package has been installed successfully' do
  level :info
end