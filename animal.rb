# Classe base (superclasse)
class Animal
  def initialize(nome)
    @nome = nome
  end

  def fazer_som
    "O animal faz um som"
  end

  def apresentar
    "Olá, sou #{@nome}"
  end
end

# Classe derivada (subclasse) com herança
class Cachorro < Animal
  def initialize(nome, raca)
    super(nome)  # Chama o método da superclasse
    @raca = raca
  end

  # Sobrescrita de método (override)
  def fazer_som
    "O cachorro late: Au au!"
  end

  # Método adicional específico da subclasse
  def mostrar_raca
    "Sou um #{@raca}"
  end
end

# Exemplo de uso
puts "=== Exemplo de Herança e Sobrescrita em Ruby ==="
puts

# Criando instância da classe base
animal_generico = Animal.new("Bicho")
puts animal_generico.apresentar
puts animal_generico.fazer_som
puts

# Criando instância da subclasse
meu_cachorro = Cachorro.new("Rex", "Labrador")
puts meu_cachorro.apresentar          # Método herdado
puts meu_cachorro.fazer_som           # Método sobrescrito
puts meu_cachorro.mostrar_raca        # Método específico da subclasse