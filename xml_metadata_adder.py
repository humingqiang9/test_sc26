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


def main():
    # Exemplo de XML para demonstração
    sample_xml = """<?xml version="1.0" encoding="UTF-8"?>
<document>
    <header>
        <title>Exemplo de Documento</title>
        <author>João Silva</author>
    </header>
    <content>
        <section id="intro">
            <paragraph>Este é um exemplo de conteúdo XML.</paragraph>
        </section>
        <section id="main">
            <paragraph>Esta é a seção principal do documento.</paragraph>
            <subsection>
                <paragraph>Subseção com mais detalhes.</paragraph>
            </subsection>
        </section>
    </content>
    <footer>
        <date>2023-01-01</date>
    </footer>
</document>"""
    
    print("XML original:")
    print(sample_xml)
    print("\n" + "="*50 + "\n")
    
    # Adiciona atributos de metadados
    modified_root = add_metadata_attributes(sample_xml)
    
    # Converte de volta para string para exibir
    modified_xml_str = ET.tostring(modified_root, encoding='unicode')
    print("XML modificado com atributos de metadados:")
    print(modified_xml_str)
    print("\n" + "="*50 + "\n")
    
    # Salva em arquivo com nome aleatório
    filename = save_xml_to_random_file(modified_root)
    print(f"XML salvo em: {filename}")
    
    return filename


if __name__ == "__main__":
    main()