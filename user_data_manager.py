import json
import random
import string
import os


def save_user_data(user_dict, directory="user_data"):
    """
    Função que manipula um dicionário com dados de usuário e salva em um arquivo com nome aleatório.
    
    Args:
        user_dict (dict): Dicionário contendo os dados do usuário
        directory (str): Diretório onde o arquivo será salvo (padrão: "user_data")
    
    Returns:
        str: Caminho completo do arquivo salvo
    """
    # Cria o diretório se não existir
    if not os.path.exists(directory):
        os.makedirs(directory)
    
    # Gera um nome de arquivo aleatório
    random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    filepath = os.path.join(directory, f"{random_filename}.json")
    
    # Salva o dicionário em formato JSON no arquivo
    with open(filepath, 'w', encoding='utf-8') as file:
        json.dump(user_dict, file, ensure_ascii=False, indent=4)
    
    return filepath


def load_user_data(filepath):
    """
    Função auxiliar para carregar dados de usuário de um arquivo JSON.
    
    Args:
        filepath (str): Caminho do arquivo a ser carregado
    
    Returns:
        dict: Dicionário com os dados do usuário
    """
    with open(filepath, 'r', encoding='utf-8') as file:
        return json.load(file)


def add_user_data(user_dict, key, value):
    """
    Função auxiliar para adicionar ou atualizar dados no dicionário do usuário.
    
    Args:
        user_dict (dict): Dicionário contendo os dados do usuário
        key (str): Chave do dado a ser adicionado/atualizado
        value: Valor a ser adicionado
    
    Returns:
        dict: Dicionário atualizado
    """
    user_dict[key] = value
    return user_dict


# Exemplo de uso
if __name__ == "__main__":
    # Exemplo de dados de usuário
    user_data = {
        "nome": "João Silva",
        "idade": 30,
        "email": "joao.silva@example.com",
        "cidade": "São Paulo"
    }
    
    print("Dados do usuário antes de salvar:")
    print(user_data)
    
    # Salvar os dados em um arquivo com nome aleatório
    saved_file = save_user_data(user_data)
    print(f"\nDados salvos no arquivo: {saved_file}")
    
    # Carregar os dados novamente para verificar
    loaded_data = load_user_data(saved_file)
    print("\nDados carregados do arquivo:")
    print(loaded_data)
    
    # Adicionar mais dados
    user_data = add_user_data(user_data, "profissao", "Engenheiro")
    user_data = add_user_data(user_data, "telefone", "+55 11 99999-9999")
    
    # Salvar novamente com novo nome aleatório
    saved_file2 = save_user_data(user_data)
    print(f"\nDados atualizados salvos no arquivo: {saved_file2}")
    
    # Carregar e exibir dados atualizados
    updated_data = load_user_data(saved_file2)
    print("\nDados atualizados:")
    print(updated_data)