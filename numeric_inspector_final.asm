section .data
    byte_value db 0x2A ; 1 byte 
    word_value dw 0x1234 ; 2 bytes
    dword_value dd 0x12345678 ; 4 bytes
    qword_value dq 0x1122334455667788 ; 8 bytes
    first_number dq 125 ; 8 bytes
    second_number dq 8 ; 8 bytes
    signed_number dq -37 ; 8 bytes
    
    MULTIPLIER equ 3; constant, does not take memory
 section .bss
      byte_copy resq 1
      word_copy resq 1
      dword_copy resq 1
      qword_copy resq 1
      first_copy resq 1
      second_copy resq 1
      
      ; results for arithmetics 
      sum_result resq 1 ; for result 133
      difference_result resq 1 ; for result 117
      product_result resq 1 ; for trsult 1000
      quotient resq 1 ; for result 15
      remainder resq 1 ; for result 5
      signed_result resq 1 ; for result -29
      scaled_result resq 1
      
      verify_flag resq 1; 0 for mismatch, 1 = all stored copies match
      
         
    mov [quotient], rax
    mov [remainder], rdx
section .text
 global main
 
 
 main: 
; TASK 1: Load values into registers 
    movzx r8, byte [byte_value]
    movzx r9, word [word_value]
    mov r10d, [dword_value]
    mov r11, [qword_value]
    mov rsi, [first_number]
    mov rdi, [second_number]
    
    ; TASK 2: Store and inspect values
    mov [byte_copy], r8
    mov [word_copy], r9
    mov [dword_copy], r10
    mov [qword_copy], r11
    mov [first_copy], rsi
    mov [second_copy], rdi
 
; verify: reload each copy and compare with the original register
    mov   qword [verify_flag], 0          ; assume failure until proven otherwise
    mov   rax, [byte_copy]
    cmp   rax, r8
    jne   verify_done
    mov   rax, [word_copy]
    cmp   rax, r9
    jne   verify_done
    mov   rax, [dword_copy]
    cmp   rax, r10
    jne   verify_done
    mov   rax, [qword_copy]
    cmp   rax, r11
    jne   verify_done
    mov   rax, [first_copy]
    cmp   rax, rsi
    jne   verify_done
    mov   rax, [second_copy]
    cmp   rax, rdi
    jne   verify_done
    mov   qword [verify_flag], 1       
    
 verify_done:
 ; Part C: Arithmetic
 ; c 1.1: Addition
    mov rax, rsi
    add rax, rdi
    mov [sum_result], rax
 
 ; c 1.2: Substraction
    mov rax, rsi
    sub rax, rdi
    mov [difference_result], rax
    
 ; c 1.3: Multiplication
    mov rax, rsi
    imul rax, rdi
    mov [product_result], rax
    
; c 1.4: Unsigned division
    mov rax, rsi        ; dividend = 125
    xor edx, edx        
    div rdi             ; unsigned divide by 8
    mov [quotient], rax ; 15
    mov [remainder], rdx ; 5
 
 ;c 2.1 signed addition
    mov rax, [signed_number]
    add rax, rdi
    mov [signed_result], rax
 
    mov rax, rsi
    imul rax, MULTIPLIER
    mov [scaled_result], rax
    
    mov rax, rsi        ; делимое (младшие 64 бита)
    xor edx, edx        
    div rdi
    

