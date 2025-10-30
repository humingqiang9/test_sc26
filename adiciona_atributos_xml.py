import xml.etree.ElementTree as ET
import random
import string
import os

def adiciona_metadados_xml(xml_content, metadados):
    """
    Adiciona atributos de metadados a elementos XML
    
    Args:
        xml_content (str): Conteúdo XML como string
        metadados (dict): Dicionário com nome do atributo e valor
    
    Returns:
        str: XML com atributos de metadados adicionados
    """
    # Parse do XML
    root = ET.fromstring(xml_content)
    
    # Adiciona os metadados como atributos ao elemento raiz
    for attr_nome, attr_valor in metadados.items():
        root.set(attr_nome, attr_valor)
    
    # Se quiser adicionar a todos os elementos, descomente o código abaixo:
    # for elem in root.iter():
    #     for attr_nome, attr_valor in metadados.items():
    #         elem.set(attr_nome, attr_valor)
    
    # Converte de volta para string
    return ET.tostring(root, encoding='unicode')

def gera_nome_aleatorio(extensao='.xml'):
    """Gera um nome de arquivo aleatório"""
    nome_aleatorio = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{nome_aleatorio}{extensao}"

def main():
    # Exemplo de XML
    xml_exemplo = """<?xml version="1.0" encoding="UTF-8"?>
<documento>
    <cabecalho>
        <titulo>Exemplo de Documento</titulo>
        <autor>João Silva</autor>
    </cabecalho>
    <conteudo>
        <paragrafo>Este é um exemplo de conteúdo XML.</paragrafo>
        <paragrafo>Podemos adicionar metadados como atributos.</paragrafo>
    </conteudo>
</documento>"""
    
    # Definindo metadados a serem adicionados
    metadados = {
        'data_criacao': '2023-10-31',
        'versao': '1.0',
        'categoria': 'exemplo',
        'importancia': 'alta'
    }
    
    # Adiciona os metadados ao XML
    xml_com_metadados = adiciona_metadados_xml(xml_exemplo, metadados)
    
    # Gera nome aleatório para o arquivo
    nome_arquivo = gera_nome_aleatorio()
    
    # Salva o XML com metadados em arquivo
    with open(nome_arquivo, 'w', encoding='utf-8') as f:
        f.write(xml_com_metadados)
    
    print(f"XML com metadados salvo em: {nome_arquivo}")
    print("\nConteúdo do XML com metadados:")
    print(xml_com_metadados)

if __name__ == "__main__":
    main()