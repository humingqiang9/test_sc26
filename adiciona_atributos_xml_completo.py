import xml.etree.ElementTree as ET
import random
import string
import os

def adiciona_metadados_xml(xml_content, metadados, elemento_alvo=None):
    """
    Adiciona atributos de metadados a elementos XML
    
    Args:
        xml_content (str): Conteúdo XML como string
        metadados (dict): Dicionário com nome do atributo e valor
        elemento_alvo (str, optional): Nome específico do elemento para adicionar os atributos.
                                      Se None, adiciona a todos os elementos.
    
    Returns:
        str: XML com atributos de metadados adicionados
    """
    # Parse do XML
    root = ET.fromstring(xml_content)
    
    # Define os elementos aos quais os metadados serão adicionados
    if elemento_alvo:
        # Adiciona metadados apenas ao elemento específico
        for elem in root.iter(elemento_alvo):
            for attr_nome, attr_valor in metadados.items():
                elem.set(attr_nome, attr_valor)
    else:
        # Adiciona metadados a todos os elementos
        for elem in root.iter():
            for attr_nome, attr_valor in metadados.items():
                elem.set(attr_nome, attr_valor)
    
    # Converte de volta para string com formatação melhorada
    ET.indent(root, space="    ")
    return ET.tostring(root, encoding='unicode')

def gera_nome_aleatorio(extensao='.xml'):
    """Gera um nome de arquivo aleatório"""
    nome_aleatorio = ''.join(random.choices(string.ascii_letters + string.digits, k=12))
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
        <paragrafo id="p1">Este é um exemplo de conteúdo XML.</paragrafo>
        <paragrafo id="p2">Podemos adicionar metadados como atributos.</paragrafo>
        <tabela>
            <linha tipo="cabecalho">
                <celula>Nome</celula>
                <celula>Valor</celula>
            </linha>
            <linha tipo="dados">
                <celula>Produto A</celula>
                <celula>100.00</celula>
            </linha>
        </tabela>
    </conteudo>
    <rodape>
        <data>2023-10-31</data>
    </rodape>
</documento>"""
    
    # Definindo metadados a serem adicionados
    metadados = {
        'data_processamento': '2023-10-31T10:30:00',
        'versao_documento': '2.1',
        'classificacao': 'interno',
        'checksum': 'a1b2c3d4e5f6'
    }
    
    # Adiciona os metadados ao XML em todos os elementos
    xml_com_metadados = adiciona_metadados_xml(xml_exemplo, metadados)
    
    # Gera nome aleatório para o arquivo
    nome_arquivo = gera_nome_aleatorio()
    
    # Salva o XML com metadados em arquivo
    with open(nome_arquivo, 'w', encoding='utf-8') as f:
        f.write(xml_com_metadados)
    
    print(f"XML com metadados salvo em: {nome_arquivo}")
    print("\nConteúdo do XML com metadados:")
    print(xml_com_metadados)
    
    # Demonstração adicional: adicionando metadados apenas a elementos específicos
    print("\n" + "="*60)
    print("EXEMPLO 2: Adicionando metadados apenas aos parágrafos")
    
    # Adicionando metadados apenas aos elementos 'paragrafo'
    metadados_paragrafos = {
        'tipo_conteudo': 'texto',
        'revisado': 'true'
    }
    
    xml_paragrafos_com_metadados = adiciona_metadados_xml(xml_exemplo, metadados_paragrafos, 'paragrafo')
    
    nome_arquivo2 = gera_nome_aleatorio()
    with open(nome_arquivo2, 'w', encoding='utf-8') as f:
        f.write(xml_paragrafos_com_metadados)
    
    print(f"XML com metadados apenas nos parágrafos salvo em: {nome_arquivo2}")
    print("\nConteúdo do XML com metadados apenas nos parágrafos:")
    print(xml_paragrafos_com_metadados)

if __name__ == "__main__":
    main()