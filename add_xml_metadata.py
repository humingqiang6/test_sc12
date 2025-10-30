import xml.etree.ElementTree as ET
import random
import string
import os

def add_metadata_attributes(xml_content):
    """
    Adiciona atributos de metadados a elementos XML
    """
    # Parse do XML
    root = ET.fromstring(xml_content)
    
    # Adiciona atributos de metadados a todos os elementos
    for element in root.iter():
        # Gera um ID aleatório para o elemento
        element.set('id', ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)))
        # Adiciona timestamp (simulado)
        element.set('timestamp', f'2023-{random.randint(1,12):02d}-{random.randint(1,28):02d}')
        # Adiciona versão
        element.set('version', f'{random.randint(1,3)}.{random.randint(0,9)}')
        # Adiciona autor (simulado)
        element.set('author', f'user_{random.randint(1,100)}')
    
    return root

def generate_random_filename(extension='.xml'):
    """
    Gera um nome de arquivo aleatório
    """
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=12))
    return f"{random_name}{extension}"

def main():
    # Exemplo de conteúdo XML
    sample_xml = """<?xml version="1.0" encoding="UTF-8"?>
<root>
    <person>
        <name>John Doe</name>
        <age>30</age>
        <city>New York</city>
    </person>
    <person>
        <name>Jane Smith</name>
        <age>25</age>
        <city>Los Angeles</city>
    </person>
</root>"""
    
    print("XML original:")
    print(sample_xml)
    
    # Adiciona atributos de metadados
    root_with_metadata = add_metadata_attributes(sample_xml)
    
    # Gera nome de arquivo aleatório
    filename = generate_random_filename()
    
    # Salva em arquivo
    tree = ET.ElementTree(root_with_metadata)
    tree.write(filename, encoding='utf-8', xml_declaration=True)
    
    print(f"\nXML com metadados salvos em: {filename}")
    
    # Lê e exibe o conteúdo do arquivo salvo
    with open(filename, 'r', encoding='utf-8') as f:
        result_xml = f.read()
    
    print("\nXML com atributos de metadados:")
    print(result_xml)

if __name__ == "__main__":
    main()