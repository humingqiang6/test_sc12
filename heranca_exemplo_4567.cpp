#include <iostream>
#include <string>

// Classe base
class Veiculo {
protected:
    std::string marca;
    std::string modelo;
    int ano;

public:
    // Construtor da classe base
    Veiculo(std::string m, std::string mod, int a) : marca(m), modelo(mod), ano(a) {
        std::cout << "Construindo um veiculo..." << std::endl;
    }

    // Método virtual para demonstrar polimorfismo
    virtual void exibirInfo() {
        std::cout << "Marca: " << marca << std::endl;
        std::cout << "Modelo: " << modelo << std::endl;
        std::cout << "Ano: " << ano << std::endl;
    }

    // Destrutor da classe base
    virtual ~Veiculo() {
        std::cout << "Destruindo um veiculo..." << std::endl;
    }
};

// Classe derivada
class Carro : public Veiculo {
private:
    int portas;

public:
    // Construtor da classe derivada
    Carro(std::string m, std::string mod, int a, int p) : Veiculo(m, mod, a), portas(p) {
        std::cout << "Construindo um carro..." << std::endl;
    }

    // Sobrescrita do método da classe base
    void exibirInfo() override {
        Veiculo::exibirInfo(); // Chama o método da classe base
        std::cout << "Numero de portas: " << portas << std::endl;
    }

    // Método específico da classe derivada
    void abrirPorta() {
        std::cout << "Abrindo " << portas << " portas do carro." << std::endl;
    }

    // Destrutor da classe derivada
    ~Carro() {
        std::cout << "Destruindo um carro..." << std::endl;
    }
};

// Função para demonstrar o uso das classes
int main() {
    std::cout << "Exemplo de Heranca em C++" << std::endl;
    std::cout << "=========================" << std::endl;

    // Criando um objeto da classe derivada
    Carro meuCarro("Toyota", "Corolla", 2022, 4);

    std::cout << "\nInformacoes do carro:" << std::endl;
    meuCarro.exibirInfo();

    std::cout << "\nAcao especifica do carro:" << std::endl;
    meuCarro.abrirPorta();

    return 0;
}