# assignment1-numeric-inspector
Assignment 1: Numeric Data Inspector
Student: Zamanbekova Danara | Course: Assembly Programming | Source file: src/numeric_inspector_final.asm

**A. Project Overview**
The first assignment introduces x86-64 assembly using NASM and the SASM IDE. This covers how numbers are stored in memory, as well as how data is transmitted between memory and registers, and also how the CPU completes arithmetic operations. 

Purpose of the Numeric Data Inspector. The program is a tool for looking at data, rather than for producing output. The program declares variables of several sizes, loads them into registers, then copies to the new location of memory and does arithmetical operations on them. There are no console outputs, so results are checked by inspecting registers and memory in the SASM debugger.

  Implemented functionality:

- Declared variables of different sizes: byte, word, doubleword, and quadword, along with a constant named `MULTIPLIER`.
- Loaded values into 64-bit registers using the `MOV` and `MOVZX` instructions.
- Saved the loaded values in the `.bss` section and added an automatic check using `verify_flag` to make sure the copied values match the originals.
- Performed basic arithmetic operations, including addition, subtraction, signed multiplication, and unsigned division (with both quotient and remainder).
- Tested signed addition with a negative value: `-37 + 8 = -29`.
- Used a constant in an additional multiplication operation: `125 × MULTIPLIER = 375`.


**B. Environment and Program Structure**
  Environment and Program Structure
  Environment
  -IDE: SASM
  -Assembler: NASM
  -Architecture: x86-64
  -Syntax: Intel (NASM)
  -OS: Windows 11

  Sections
  .data The purpose of this program is to initialize variables, including byte_value, word_value, dword_value, qword_value, first_number, second_number, and signed_number.
  .bss The purpose is to allocate space with resq for the copies, arithmetic results, and verify_flag.
  .text The executable instructions.

Point of entry. The linker can see the label main thanks to global main, and main: indicates the start of execution. Xor eax, eax, and ret, which return 0 to the caller, mark the conclusion of the program.

Memory and registers. The values that the program is now working on are stored in the CPU's registers (r8–r11, rsi, rdi, rax, and rdx). The named variables are stored in memory. Values are loaded into a register, processed, and then stored back since most tasks cannot be completed by an instruction directly from memory to memory.


**C. Data Representation**
Declared data types.
byte_value - Directive: db, size: 1 byte, value(hex): 0x2A, value in binary: 0010 1010
word_value - Directive: dw, size: 2 bytes, value(hex): 0x1234, value in binary: 0001 0010 0011 0100
dword_value - Directive: dd, size: 4 bytes, value(hex): 0x12345678, value in binary: 0001 0010 0011 0100 0101 0110 0111 1000
qword_value - Directive: dq, size: 8 bytes, value(hex): 0x1122334455667788, value in binary: 16 hex digits, 4 bits each
first_number - Directive: dq, size: 8 bytes, value(hex): 0x70, value in binary: 0111 1101
second_number - Directive: dq, size: 8 bytes, value(hex): 0x08, value in binary: 0000 1000
signed_number - Directive: dq, size: 8 bytes, value(hex): 0xFFFFFFFFFFFFFFDB, value in binary: two's complement

A constant is MULTIPLIER equ 3. Because the assembler substitutes 3 for it whenever it is used, it requires no RAM. A variable is stored in memory, and its contents are subject to change.

Signed numbers. Two's complement is used for negative numbers; all of the positive value's bits are inverted, and one is added. In 64 bits, -37 is 0xFFFFFFFFFFFFFFDB since 37 = 0x25, inverted = 0xDA, plus 1 equals 0xDB. If the same bits are read as unsigned, they indicate a big number. 0xFFFFFFFFFFFFFFE3, or -29, is the result of adding 8.

qword_value in little endian. Although x86-64 saves the least important byte at the lowest position, the value is 0x1122334455667788. From low to high address, the bytes in memory are: 88 77 66 55 44 33 22 11 
<img width="822" height="66" alt="image" src="https://github.com/user-attachments/assets/7fb28c51-3915-4536-8bac-ecc560ab8e44" />

**D. Implementation and Results**
Data transfer instructions.
-movzx r8, byte [byte_value] and movzx r9, word [word_value] load a smaller value and fill the upper bits with zeros.
-mov r10d, [dword_value] loads 32 bits. Writing a 32-bit register on x86-64 automatically clears the upper 32 bits.
-mov r11, [qword_value], mov rsi, [first_number] and mov rdi, [second_number] are full 64-bit loads.
-mov [byte_copy], r8 (and similar) stores registers into .bss. Reloading a copy and comparing with cmp checks that it matches.

Arithmetic instructions.

add / sub: addition and subtraction on a register.
imul: signed multiplication.
div rdi: unsigned division of RDX:RAX by rdi. RDX is cleared first with xor edx, edx. The quotient ends up in rax and the remainder in rdx.

Expected / actual results 
Addition - Instruction: ADD, Expected: 133, Actual: 133. Memory variable:	sum_result
Subtraction - Instruction: SUB, Expected: 117, Actual: 117. Memory variable:	difference_result
Multiplication - Instruction: IMUL, Expected: 1000, Actual: 1000. Memory variable: product_result
Division quotient - Instruction: DIV, Expected: 15, Actual: 15, Memory variable: 	quotient
Division remainder - Instruction: DIV, Expected: 5, Actual: 5, Memory variable: remainder
Signed addition - Instruction: ADD, Expected: -29, Actual: -29, Memory variable: signed_result
Extra: × MULTIPLIER - Instruction: IMUL, Expected: 375, Actual: 375, Memory variable: scaled_result
Copy verification - Instruction: CMP, Expected: 1, Actual: 1, Memory variable: verify_flag

Screenshots.
Registers after loads 
![Registers after loading values](https://github.com/user-attachments/assets/00fb0071-1e5d-4c78-af3c-77f5903e4236)
Memory: stored copies
![Registers after loading values](https://github.com/user-attachments/assets/c5bc544b-56ac-43f8-96b9-df6a45b1c308)
Arithmetic results
![Registers after loading values](https://github.com/user-attachments/assets/9e2ae59a-51ea-4b8a-bce8-e8f5e75a07ee)
Quotient and remainder
![Registers after loading values](https://github.com/user-attachments/assets/b8275a67-2b2d-49a9-94bd-9a4c46a9a867)
Negative result
![Registers after loading values](https://github.com/user-attachments/assets/692907ff-5b5e-4bfa-af9b-6281b262f3ce)

**E. Instructions to Assemble and Run**
1. Install SASM.
2. Open SASM and go to Settings → Build. Select NASM as the assembler and the x86-64 mode.
3. Create a new project or file, then open src/numeric_inspector.asm.
4. Click Build to assemble. There should be no errors.
T5. To inspect, set a breakpoint on the final ret, press Debug, and open Debug → Show registers and Debug → Show memory. Enter variable names (for example, sum_result) to view their contents.

**F. Reflection**

While completing this assignment, I realized that assembly language requires much more direct control over how the computer processes data. Unlike in high-level languages, nothing happens automatically: values must be manually loaded into registers, and each instruction works with a specific data size. I learned that registers are used for temporary operations, memory is responsible for storing data, and instructions control how information is transferred and modified. I also understood how important concepts such as zero-extension, two's complement, and little-endian byte order are for getting correct results.

The most challenging parts for me were understanding why `RDX` needs to be cleared before using `DIV`, recognizing the difference between `[variable]` and `variable`, and getting familiar with the SASM environment. Unlike high-level languages, where operations such as `a / b` can be written in a single line and most technical details are handled automatically, assembly requires manually managing registers, memory, and data sizes. Although this makes coding more complicated, it also provides a better understanding of how the CPU actually executes instructions.







  
  

