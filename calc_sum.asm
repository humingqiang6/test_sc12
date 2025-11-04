section .text
    global _start

_start:
    ; 将数值加载到寄存器中
    mov eax, 10      ; 第一个数存入eax
    mov ebx, 20      ; 第二个数存入ebx
    add eax, ebx     ; eax = eax + ebx，结果保存在eax中
    
    ; 退出程序，返回和值
    mov ebx, 0       ; 退出码
    mov eax, 1       ; sys_exit系统调用号
    int 0x80         ; 调用内核