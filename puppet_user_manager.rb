class Puppet
  def initialize
    @users = []
  end

  def create_user(username, password = nil, uid = nil, gid = nil)
    # Aquí iría la lógica para crear un usuario en el sistema
    # Por simplicidad, solo agregamos un hash básico a @users
    user = {
      username: username,
      password: password,
      uid: uid,
      gid: gid
    }
    @users << user
    puts "Usuario #{username} creado."
  end

  def delete_user(username)
    # Aquí iría la lógica para eliminar un usuario del sistema
    @users.reject! { |user| user[:username] == username }
    puts "Usuario #{username} eliminado."
  end

  def list_users
    puts "Usuarios gestionados por Puppet:"
    @users.each { |user| puts "- #{user[:username]}" }
  end
end