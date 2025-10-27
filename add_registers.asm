section .data
    result db 0          ; 存储结果的变量

section .text
    global _start

_start:
    ; 使用寄存器进行加法运算
    mov eax, 10         ; 将10放入EAX寄存器
    mov ebx, 20         ; 将20放入EBX寄存器
    mov ecx, 30         ; 将30放入ECX寄存器
    mov edx, 40         ; 将40放入EDX寄存器
    
    ; 执行加法运算
    add eax, ebx        ; EAX = EAX + EBX (10 + 20 = 30)
    add eax, ecx        ; EAX = EAX + ECX (30 + 30 = 60)
    add eax, edx        ; EAX = EAX + EDX (60 + 40 = 100)
    
    ; 将结果存储到内存中
    mov [result], al    ; 将EAX的低8位存储到result变量中
    
    ; 系统调用退出程序
    mov eax, 1          ; sys_exit系统调用号
    mov ebx, 0          ; 退出状态
    int 0x80            ; 调用内核