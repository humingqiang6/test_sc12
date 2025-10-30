<?php

class ClasseMagica
{
    private $propriedades = [];

    // Método mágico chamado quando tentamos definir um valor para uma propriedade inacessível
    public function __set($nome, $valor)
    {
        echo "Definindo a propriedade '$nome' com o valor '$valor'\n";
        $this->propriedades[$nome] = $valor;
    }

    // Método mágico chamado quando tentamos obter o valor de uma propriedade inacessível
    public function __get($nome)
    {
        echo "Obtendo o valor da propriedade '$nome'\n";
        if (array_key_exists($nome, $this->propriedades)) {
            return $this->propriedades[$nome];
        } else {
            echo "A propriedade '$nome' não existe\n";
            return null;
        }
    }

    // Método mágico chamado quando tentamos chamar um método inacessível
    public function __call($nome, $argumentos)
    {
        echo "Tentando chamar o método '$nome' com os argumentos: " . implode(', ', $argumentos) . "\n";
    }

    // Método mágico chamado quando tentamos converter o objeto para string
    public function __toString()
    {
        return "Este é um objeto da classe ClasseMagica com as seguintes propriedades: " . 
               json_encode($this->propriedades);
    }

    // Método mágico chamado quando o objeto é clonado
    public function __clone()
    {
        echo "Clonando o objeto...\n";
        $this->propriedades = $this->propriedades; // Cópia das propriedades
    }

    // Método mágico chamado quando o objeto é destruído
    public function __destruct()
    {
        echo "Destruindo o objeto da classe ClasseMagica\n";
    }

    // Método mágico chamado quando verificamos se uma propriedade está definida
    public function __isset($nome)
    {
        echo "Verificando se a propriedade '$nome' está definida\n";
        return isset($this->propriedades[$nome]);
    }

    // Método mágico chamado quando tentamos unset em uma propriedade
    public function __unset($nome)
    {
        echo "Removendo a propriedade '$nome'\n";
        unset($this->propriedades[$nome]);
    }
}

// Exemplo de uso
$objeto = new ClasseMagica();

// Testando o método __set
$objeto->nome = "Maria";
$objeto->idade = 30;

// Testando o método __get
echo $objeto->nome . "\n";
echo $objeto->idade . "\n";

// Testando o método __isset
var_dump(isset($objeto->nome));

// Testando o método __unset
unset($objeto->idade);
var_dump(isset($objeto->idade));

// Testando o método __call
$objeto->metodoInexistente("arg1", "arg2");

// Testando o método __toString
echo $objeto . "\n";

// Testando o método __clone
$novoObjeto = clone $objeto;