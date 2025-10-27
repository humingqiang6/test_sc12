# A simple Chef recipe to install the git package

package 'git' do
  action :install
end

# Additional configuration can be added here if needed
log 'Git package installation completed'