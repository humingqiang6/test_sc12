section .text
    global add_numbers

; Function to add two numbers
; Takes two integer parameters in EAX and EBX registers
; Returns the sum in EAX
add_numbers:
    push ebp
    mov ebp, esp
    
    ; Load the first parameter (from EAX) into EAX (already there)
    ; Load the second parameter (from EBX) into EBX (already there)
    ; Add the two numbers
    add eax, ebx
    
    ; Restore the base pointer
    pop ebp
    ret