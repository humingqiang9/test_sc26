import xml.etree.ElementTree as ET
import random
import string
from datetime import datetime


def add_metadata_attributes(xml_string):
    """
    Adiciona atributos de metadados a elementos XML
    """
    # Parseia o XML de entrada
    root = ET.fromstring(xml_string)
    
    # Adiciona metadados gerais ao elemento raiz
    root.set('xml_created_at', datetime.now().isoformat())
    root.set('xml_generator', 'xml_metadata_adder')
    
    # Função para adicionar metadados a cada elemento
    def add_attributes_recursive(element, depth=0):
        # Adiciona atributos de metadados
        element.set('xml_depth', str(depth))
        element.set('xml_id', ''.join(random.choices(string.ascii_letters + string.digits, k=8)))
        element.set('xml_processed_at', datetime.now().strftime('%Y-%m-%d %H:%M:%S'))
        
        # Processa os filhos recursivamente
        for child in element:
            add_attributes_recursive(child, depth + 1)
    
    # Aplica a função recursiva a todos os elementos
    add_attributes_recursive(root)
    
    return root


def save_xml_to_random_file(root_element, prefix='xml_metadata_', extension='.xml'):
    """
    Salva o elemento XML em um arquivo com nome aleatório
    """
    # Gera um nome de arquivo aleatório
    random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12))
    filename = f"{prefix}{random_suffix}{extension}"
    
    # Converte o elemento para string e salva no arquivo
    tree = ET.ElementTree(root_element)
    tree.write(filename, encoding='utf-8', xml_declaration=True)
    
    return filename


def process_user_xml(user_xml_string):
    """
    Processa XML fornecido pelo usuário, adiciona metadados e salva em arquivo com nome aleatório
    """
    try:
        # Adiciona atributos de metadados
        modified_root = add_metadata_attributes(user_xml_string)
        
        # Salva em arquivo com nome aleatório
        filename = save_xml_to_random_file(modified_root)
        
        print(f"XML processado com sucesso!")
        print(f"Atributos de metadados adicionados a todos os elementos")
        print(f"Arquivo salvo como: {filename}")
        
        return filename
    except ET.ParseError as e:
        print(f"Erro ao fazer parsing do XML: {e}")
        return None
    except Exception as e:
        print(f"Erro ao processar XML: {e}")
        return None


# Exemplo de uso com XML personalizado
if __name__ == "__main__":
    # XML de exemplo que pode ser substituído pelo XML do usuário
    sample_user_xml = """<?xml version="1.0" encoding="UTF-8"?>
<books>
    <book id="1">
        <title>Livro Exemplo 1</title>
        <author>Autor Exemplo</author>
        <year>2023</year>
    </book>
    <book id="2">
        <title>Livro Exemplo 2</title>
        <author>Outro Autor</author>
        <year>2024</year>
        <chapters>
            <chapter number="1">Introdução</chapter>
            <chapter number="2">Desenvolvimento</chapter>
        </chapters>
    </book>
</books>"""
    
    print("Processando XML de exemplo...")
    print("XML original:")
    print(sample_user_xml)
    print("\n" + "="*60 + "\n")
    
    # Processa o XML do usuário
    result_file = process_user_xml(sample_user_xml)
    
    if result_file:
        print(f"\nArquivo XML resultante: {result_file}")
        
        # Mostra uma prévia do XML resultante
        print("\nPrévia do XML com metadados:")
        with open(result_file, 'r', encoding='utf-8') as f:
            content = f.read()
            print(content[:500] + "..." if len(content) > 500 else content)