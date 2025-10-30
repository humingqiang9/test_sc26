section .text
    global _start
    global add_numbers

; Function to add two numbers
; Takes two integer arguments in EAX and EBX registers
; Returns result in EAX register
add_numbers:
    push ebp
    mov ebp, esp
    
    ; Load the two parameters from stack
    mov eax, [ebp + 8]   ; First parameter
    mov ebx, [ebp + 12]  ; Second parameter
    add eax, ebx         ; Add them together
    
    pop ebp
    ret

; Alternative implementation using registers as input
; This version expects first number in EAX and second in EBX
; and returns result in EAX
add_numbers_regs:
    add eax, ebx
    ret

; For testing purposes, a simple _start to demonstrate the function
_start:
    ; Example: add 5 and 7
    mov eax, 5
    mov ebx, 7
    call add_numbers_regs
    
    ; Result is now in EAX
    
    ; Exit program
    mov ebx, 0      ; exit status
    mov eax, 1      ; sys_exit
    int 0x80