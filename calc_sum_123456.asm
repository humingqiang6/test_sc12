; x86汇编程序：使用寄存器计算和
section .data
    ; 定义要计算的数字
    num1    dd  10      ; 第一个数字
    num2    dd  20      ; 第二个数字
    num3    dd  30      ; 第三个数字
    num4    dd  40      ; 第四个数字

section .bss
    result  resd 1      ; 用于存储结果的空间

section .text
    global _start

_start:
    ; 将数字加载到寄存器中并计算和
    mov eax, [num1]     ; 将num1加载到EAX寄存器
    add eax, [num2]     ; 将num2加到EAX
    add eax, [num3]     ; 将num3加到EAX
    add eax, [num4]     ; 将num4加到EAX
    ; 此时EAX寄存器包含所有数字的和
    
    ; 将结果存储到内存中
    mov [result], eax   ; 将EAX中的结果存储到result位置
    
    ; 程序退出
    mov ebx, 0          ; 退出状态
    mov eax, 1          ; 系统调用号 (sys_exit)
    int 0x80            ; 调用内核