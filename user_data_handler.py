import json
import random
import string
import os


def save_user_data(user_dict, directory="./user_data/"):
    """
    Manipula um dicionário com dados de usuário e salva em um arquivo com nome aleatório.
    
    Args:
        user_dict (dict): Dicionário contendo os dados do usuário
        directory (str): Diretório onde o arquivo será salvo (padrão: './user_data/')
    
    Returns:
        str: Caminho completo do arquivo salvo
    """
    # Garante que o diretório existe
    os.makedirs(directory, exist_ok=True)
    
    # Gera um nome de arquivo aleatório
    random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.json'
    filepath = os.path.join(directory, random_filename)
    
    # Salva o dicionário em formato JSON no arquivo
    with open(filepath, 'w', encoding='utf-8') as file:
        json.dump(user_dict, file, ensure_ascii=False, indent=4)
    
    return filepath


def load_user_data(filepath):
    """
    Carrega dados de usuário de um arquivo JSON.
    
    Args:
        filepath (str): Caminho do arquivo a ser carregado
    
    Returns:
        dict: Dicionário com os dados do usuário
    """
    with open(filepath, 'r', encoding='utf-8') as file:
        return json.load(file)


def add_user_field(user_dict, key, value):
    """
    Adiciona ou atualiza um campo no dicionário de dados do usuário.
    
    Args:
        user_dict (dict): Dicionário contendo os dados do usuário
        key (str): Nome do campo a ser adicionado/atualizado
        value: Valor do campo
    
    Returns:
        dict: Dicionário atualizado
    """
    user_dict[key] = value
    return user_dict


def remove_user_field(user_dict, key):
    """
    Remove um campo do dicionário de dados do usuário.
    
    Args:
        user_dict (dict): Dicionário contendo os dados do usuário
        key (str): Nome do campo a ser removido
    
    Returns:
        dict: Dicionário atualizado
    """
    if key in user_dict:
        del user_dict[key]
    return user_dict


# Exemplo de uso
if __name__ == "__main__":
    # Cria um dicionário com dados de exemplo
    user_data = {
        "nome": "João Silva",
        "idade": 30,
        "email": "joao.silva@example.com",
        "cidade": "São Paulo"
    }
    
    print("Dados do usuário antes de salvar:")
    print(user_data)
    
    # Salva os dados em um arquivo com nome aleatório
    saved_file = save_user_data(user_data)
    print(f"\nDados salvos no arquivo: {saved_file}")
    
    # Carrega os dados do arquivo
    loaded_data = load_user_data(saved_file)
    print("\nDados carregados do arquivo:")
    print(loaded_data)
    
    # Adiciona um novo campo
    updated_data = add_user_field(user_data, "profissao", "Engenheiro")
    print("\nDados após adicionar profissão:")
    print(updated_data)
    
    # Salva os dados atualizados
    saved_updated_file = save_user_data(updated_data)
    print(f"\nDados atualizados salvos no arquivo: {saved_updated_file}")
    
    # Remove um campo
    final_data = remove_user_field(updated_data, "cidade")
    print("\nDados após remover cidade:")
    print(final_data)
    
    # Salva os dados finais
    saved_final_file = save_user_data(final_data)
    print(f"\nDados finais salvos no arquivo: {saved_final_file}")