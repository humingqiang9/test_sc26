section .data
    ; Dados iniciais
    msg db 'Armazenando dados na memoria', 0
    value1 dd 12345       ; Um valor inteiro para armazenar
    value2 dd 67890       ; Outro valor inteiro
    buffer db 100 dup(0)  ; Buffer para armazenar dados

section .bss
    ; Área não inicializada para armazenamento
    storage resd 10       ; Reserva 10 dword (40 bytes)

section .text
    global _start

_start:
    ; Armazenar valores em diferentes locais de memória
    
    ; Armazenar value1 na posição storage[0]
    mov eax, [value1]
    mov [storage], eax
    
    ; Armazenar value2 na posição storage[1]
    mov eax, [value2]
    mov [storage + 4], eax  ; +4 para pular 4 bytes (próximo dword)
    
    ; Armazenar um valor calculado em storage[2]
    mov eax, [value1]
    add eax, [value2]       ; Soma dos dois valores
    mov [storage + 8], eax  ; +8 para pular 8 bytes (2 dwords)
    
    ; Manipular o buffer
    mov ecx, 5              ; Contador
    mov esi, 0              ; Índice
    
loop_start:
    cmp esi, ecx
    jge loop_end
    
    ; Armazenar um valor sequencial no buffer
    mov eax, esi
    mov [buffer + esi], al  ; Armazenar byte por byte
    
    inc esi
    jmp loop_start
    
loop_end:
    ; Exemplo de leitura e modificação de dados na memória
    mov eax, [storage]      ; Lê o primeiro valor
    add eax, 100            ; Modifica
    mov [storage + 12], eax ; Armazena em storage[3]
    
    ; Fim do programa - saída normal
    mov eax, 1      ; sys_exit
    xor ebx, ebx    ; código de saída 0
    int 0x80