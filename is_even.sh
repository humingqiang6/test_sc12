#!/bin/bash

# Função para verificar se um número é par
is_even() {
    local number=$1
    
    # Verifica se o número é divisível por 2
    if [ $((number % 2)) -eq 0 ]; then
        return 0  # Verdadeiro (par)
    else
        return 1  # Falso (ímpar)
    fi
}

# Exemplo de uso:
# is_even 4 && echo "É par" || echo "É ímpar"