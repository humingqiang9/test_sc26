# Adição de Atributos de Metadados a Elementos XML

Este projeto contém scripts Python que adicionam atributos de metadados a elementos XML e salvam o resultado em arquivos com nomes aleatórios.

## Funcionalidades

- Adiciona atributos de metadados a todos os elementos de um documento XML
- Gera nomes de arquivos aleatórios para os XMLs resultantes
- Preserva a estrutura original do XML

## Atributos de Metadados Adicionados

- `xml_created_at`: Timestamp de quando o XML foi processado
- `xml_generator`: Identificador do gerador (xml_metadata_adder)
- `xml_depth`: Profundidade do elemento na árvore XML
- `xml_id`: ID aleatório para o elemento
- `xml_processed_at`: Data e hora em que o elemento foi processado

## Arquivos

- `xml_metadata_adder.py`: Script principal com exemplo completo
- `usage_example.py`: Script demonstrando como usar a funcionalidade com XML personalizado

## Como Usar

1. Importe as funções do script:
   ```python
   from xml_metadata_adder import add_metadata_attributes, save_xml_to_random_file
   ```

2. Use as funções para processar seu XML:
   ```python
   # Seu XML como string
   meu_xml = """<root><element>Conteúdo</element></root>"""
   
   # Adiciona metadados
   root_com_metadados = add_metadata_attributes(meu_xml)
   
   # Salva em arquivo com nome aleatório
   nome_arquivo = save_xml_to_random_file(root_com_metadados)
   print(f"XML salvo em: {nome_arquivo}")
   ```

## Exemplo de Execução

Execute um dos scripts para ver a funcionalidade em ação:

```bash
python xml_metadata_adder.py
```

Ou use o exemplo com XML personalizado:

```bash
python usage_example.py
```

Ambos os scripts irão gerar um arquivo XML com atributos de metadados adicionados e nome aleatório.