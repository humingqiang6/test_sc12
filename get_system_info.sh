#!/bin/bash

get_system_info() {
    # Função para obter informações do sistema e salvar em um arquivo com nome aleatório
    
    # Gera um nome de arquivo aleatório
    random_filename="SystemInfo_$(printf '%08d' $((RANDOM * RANDOM))).txt"
    
    # Coleta informações do sistema e as salva no arquivo
    {
        echo "Informações do Sistema - $(date)"
        echo "=================================================="
        echo "Computer Name: $(hostname)"
        echo "User Name: $(whoami)"
        echo "Operating System: $(uname -s) $(uname -r)"
        echo "OS Version: $(cat /etc/os-release 2>/dev/null | grep PRETTY_NAME | cut -d'"' -f2 || echo 'N/A')"
        echo "Architecture: $(uname -m)"
        echo "Total Physical Memory (GB): $(free -b | awk 'NR==2{printf "%.2f", $2/1024/1024/1024}')"
        echo "Available Memory (GB): $(free -b | awk 'NR==2{printf "%.2f", $7/1024/1024/1024}')"
        echo "Processor: $(grep 'model name' /proc/cpuinfo | head -n1 | cut -d':' -f2 | xargs)"
        echo "CPU Count: $(nproc)"
        echo "Boot Time: $(who -b | awk '{print $3, $4}')"
        echo "Current Time: $(date)"
    } > "$random_filename"
    
    echo "Informações do sistema salvas em: $PWD/$random_filename"
    
    # Retorna o caminho do arquivo
    echo "$PWD/$random_filename"
}

# Chama a função
get_system_info