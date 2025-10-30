#include <iostream>
#include <string>

// Classe base
class Veiculo {
protected:
    std::string marca;
    int ano;

public:
    // Construtor da classe base
    Veiculo(std::string m, int a) : marca(m), ano(a) {}

    // Método virtual para demonstrar polimorfismo
    virtual void exibirInfo() {
        std::cout << "Veículo - Marca: " << marca << ", Ano: " << ano << std::endl;
    }

    // Método para obter a marca
    std::string getMarca() const {
        return marca;
    }

    // Método para obter o ano
    int getAno() const {
        return ano;
    }

    // Destrutor virtual
    virtual ~Veiculo() {}
};

// Classe derivada
class Carro : public Veiculo {
private:
    int portas;

public:
    // Construtor da classe derivada
    Carro(std::string m, int a, int p) : Veiculo(m, a), portas(p) {}

    // Sobrescrita do método da classe base
    void exibirInfo() override {
        std::cout << "Carro - Marca: " << marca << ", Ano: " << ano << ", Portas: " << portas << std::endl;
    }

    // Método específico da classe derivada
    int getPortas() const {
        return portas;
    }

    // Destrutor
    ~Carro() {}
};

// Classe derivada adicional para demonstrar herança
class Moto : public Veiculo {
private:
    bool temSidecar;

public:
    // Construtor da classe derivada
    Moto(std::string m, int a, bool s) : Veiculo(m, a), temSidecar(s) {}

    // Sobrescrita do método da classe base
    void exibirInfo() override {
        std::cout << "Moto - Marca: " << marca << ", Ano: " << ano << ", Sidecar: " << (temSidecar ? "Sim" : "Não") << std::endl;
    }

    // Método específico da classe derivada
    bool getTemSidecar() const {
        return temSidecar;
    }

    // Destrutor
    ~Moto() {}
};

int main() {
    // Criando objetos das classes
    Veiculo v1("Generico", 2020);
    Carro c1("Toyota", 2022, 4);
    Moto m1("Honda", 2021, false);

    // Demonstrando herança e polimorfismo
    std::cout << "Informações dos veículos:" << std::endl;
    v1.exibirInfo();
    c1.exibirInfo();
    m1.exibirInfo();

    // Demonstrando acesso a métodos específicos
    std::cout << "\nInformações específicas:" << std::endl;
    std::cout << "Carro " << c1.getMarca() << " tem " << c1.getPortas() << " portas." << std::endl;
    std::cout << "Moto " << m1.getMarca() << " tem sidecar: " << (m1.getTemSidecar() ? "Sim" : "Não") << std::endl;

    return 0;
}