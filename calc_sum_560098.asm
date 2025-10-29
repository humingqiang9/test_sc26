section .data
    ; 数据段（可选）

section .text
    global _start

_start:
    ; 使用寄存器进行加法运算示例
    mov eax, 10      ; 将10放入EAX寄存器
    mov ebx, 20      ; 将20放入EBX寄存器
    add eax, ebx     ; EAX = EAX + EBX (结果为30)
    
    ; 将结果保存到内存（可选）
    mov [result], eax
    
    ; 退出程序
    mov eax, 1       ; sys_exit系统调用号
    mov ebx, 0       ; 退出状态
    int 0x80         ; 调用内核

section .bss
    result resd 1    ; 预留一个双字（4字节）存储结果