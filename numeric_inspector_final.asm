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
    
    ret
    

