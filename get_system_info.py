#!/usr/bin/env python3
import platform
import socket
import psutil
import datetime
import random
import os

def get_system_info():
    """
    Obtém informações do sistema e salva em um arquivo com nome aleatório.
    """
    # Coleta informações do sistema
    system_info = {
        "Computer Name": socket.gethostname(),
        "User Name": os.getenv("USER", "Unknown"),
        "Operating System": f"{platform.system()} {platform.release()}",
        "OS Version": platform.version() if platform.system() == "Linux" else "N/A",
        "Architecture": platform.machine(),
        "Total Physical Memory (GB)": round(psutil.virtual_memory().total / (1024**3), 2),
        "Available Memory (GB)": round(psutil.virtual_memory().available / (1024**3), 2),
        "Processor": platform.processor() or "Unknown",
        "CPU Count": psutil.cpu_count(logical=True),
        "Boot Time": datetime.datetime.fromtimestamp(psutil.boot_time()).strftime("%Y-%m-%d %H:%M:%S"),
        "Current Time": datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    }
    
    # Gera um nome de arquivo aleatório
    random_filename = f"SystemInfo_{random.randint(10000000, 99999999)}.txt"
    
    # Caminho completo do arquivo
    file_path = os.path.join(os.getcwd(), random_filename)
    
    # Cria o conteúdo do arquivo
    content = f"Informações do Sistema - {datetime.datetime.now()}\n"
    content += "=" * 50 + "\n"
    
    for key, value in system_info.items():
        content += f"{key}: {value}\n"
    
    # Salva as informações no arquivo
    with open(file_path, 'w', encoding='utf-8') as f:
        f.write(content)
    
    print(f"Informações do sistema salvas em: {file_path}")
    
    # Retorna o caminho do arquivo
    return file_path

if __name__ == "__main__":
    get_system_info()