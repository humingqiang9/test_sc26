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
    
    # Adiciona atributos de metadados a cada elemento
    for element in root.iter():
        # Gera valores aleatórios para os atributos de metadados
        element.set('id', ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)))
        element.set('created_at', f'2023-{random.randint(1,12):02d}-{random.randint(1,28):02d}')
        element.set('version', f'{random.randint(1,5)}.{random.randint(0,9)}.{random.randint(0,9)}')
        element.set('source', 'auto-generated')
    
    return root

def generate_random_filename(extension='xml'):
    """
    Gera um nome de arquivo aleatório
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12))
    return f"{random_name}.{extension}"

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
    
    # Adiciona atributos de metadados
    modified_root = add_metadata_attributes(sample_xml)
    
    # Gera nome de arquivo aleatório
    filename = generate_random_filename('xml')
    
    # Salva em arquivo
    tree = ET.ElementTree(modified_root)
    tree.write(filename, encoding='utf-8', xml_declaration=True)
    
    print(f"XML com metadados salvo em: {filename}")
    
    # Lê e exibe o conteúdo do arquivo gerado
    with open(filename, 'r', encoding='utf-8') as f:
        print("\nConteúdo do arquivo:")
        print(f.read())

if __name__ == "__main__":
    main()