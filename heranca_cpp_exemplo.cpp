#include <iostream>
#include <string>

// Classe base
class Animal {
protected:
    std::string nome;
    int idade;

public:
    // Construtor da classe base
    Animal(const std::string& n, int i) : nome(n), idade(i) {
        std::cout << "Construtor da classe Animal chamado para " << nome << std::endl;
    }

    // Método virtual para permitir polimorfismo
    virtual void fazerSom() const {
        std::cout << nome << " faz um som genérico de animal." << std::endl;
    }

    // Método para mostrar informações do animal
    void mostrarInfo() const {
        std::cout << "Nome: " << nome << ", Idade: " << idade << " anos" << std::endl;
    }

    // Destrutor virtual para garantir limpeza adequada
    virtual ~Animal() {
        std::cout << "Destrutor da classe Animal chamado para " << nome << std::endl;
    }
};

// Classe derivada
class Cachorro : public Animal {
private:
    std::string raca;

public:
    // Construtor da classe derivada
    Cachorro(const std::string& n, int i, const std::string& r) : Animal(n, i), raca(r) {
        std::cout << "Construtor da classe Cachorro chamado para " << nome << std::endl;
    }

    // Sobrescrita do método fazerSom da classe base
    void fazerSom() const override {
        std::cout << nome << " faz: Au au!" << std::endl;
    }

    // Método específico da classe derivada
    void mostrarRaca() const {
        std::cout << "Raça: " << raca << std::endl;
    }

    // Destrutor da classe derivada
    ~Cachorro() {
        std::cout << "Destrutor da classe Cachorro chamado para " << nome << std::endl;
    }
};

// Função principal para demonstrar o uso das classes
int main() {
    std::cout << "=== Demonstração de Herança em C++ ===" << std::endl;

    // Criando um objeto da classe base
    Animal* animal1 = new Animal("Bicho", 5);
    animal1->fazerSom();
    animal1->mostrarInfo();
    std::cout << std::endl;

    // Criando um objeto da classe derivada
    Animal* cachorro1 = new Cachorro("Rex", 3, "Labrador");
    cachorro1->fazerSom();  // Chama o método sobrescrito
    cachorro1->mostrarInfo();
    std::cout << std::endl;

    // Demonstrando método específico da classe derivada
    Cachorro* cachorro2 = new Cachorro("Bobby", 2, "Poodle");
    cachorro2->fazerSom();
    cachorro2->mostrarInfo();
    // O método mostrarRaca só está disponível se acessarmos como Cachorro*
    cachorro2->mostrarRaca();
    std::cout << std::endl;

    // Liberação de memória
    delete animal1;
    std::cout << std::endl;
    delete cachorro1;
    std::cout << std::endl;
    delete cachorro2;

    return 0;
}