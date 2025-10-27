; x86汇编程序：使用寄存器计算和
section .data
    ; 定义一些数据（可选）
    msg db 'Calculation completed', 0

section .bss
    ; 未初始化数据段
    result resb 4    ; 为结果预留4字节

section .text
    global _start

_start:
    ; 初始化寄存器
    mov eax, 5        ; 将第一个数(5)加载到EAX
    mov ebx, 10       ; 将第二个数(10)加载到EBX
    mov ecx, 15       ; 将第三个数(15)加载到ECX
    mov edx, 20       ; 将第四个数(20)加载到EDX
    
    ; 计算和：EAX = EAX + EBX + ECX + EDX
    add eax, ebx      ; EAX = EAX + EBX = 5 + 10 = 15
    add eax, ecx      ; EAX = EAX + ECX = 15 + 15 = 30
    add eax, edx      ; EAX = EAX + EDX = 30 + 20 = 50
    
    ; 将结果存储到内存
    mov [result], eax ; 将计算结果存储到result变量中
    
    ; 使用更多寄存器进行额外计算
    mov esi, 100      ; 将100加载到ESI
    mov edi, 200      ; 将200加载到EDI
    add esi, edi      ; ESI = ESI + EDI = 300
    
    ; 将最终和计算为所有寄存器的值之和
    ; 注意：这里我们只使用EAX作为最终结果
    ; 程序结束前，EAX中的值是50
    
    ; 系统调用退出
    mov eax, 1        ; sys_exit系统调用号
    xor ebx, ebx      ; 设置退出状态为0
    int 0x80          ; 调用内核