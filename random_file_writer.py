import random
import string
import time
from datetime import datetime

def generate_random_filename():
    """Gera um nome de arquivo aleatório baseado em timestamp e caracteres aleatórios"""
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=6))
    return f"output_{timestamp}_{random_string}.txt"

def main():
    print("Digite seu texto (pressione Ctrl+D no Linux/Mac ou Ctrl+Z no Windows para finalizar):")
    
    # Lê a entrada do usuário
    user_input = []
    try:
        while True:
            line = input()
            user_input.append(line)
    except EOFError:
        pass
    
    # Junta todas as linhas
    content = "\n".join(user_input)
    
    # Gera nome aleatório para o arquivo
    filename = generate_random_filename()
    
    # Escreve a entrada no arquivo
    with open(filename, 'w', encoding='utf-8') as f:
        f.write(content)
    
    print(f"Texto salvo no arquivo: {filename}")

if __name__ == "__main__":
    main()