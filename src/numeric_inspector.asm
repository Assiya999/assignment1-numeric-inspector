global main
section .data
byte_value db 0x2A                ;1 byte (42 in decimal)
word_value dw 0x1234              ;2 bytes
dword_value dd 0x12345678         ;4 bytes
qword_value dq 0x1122334455667788 ;8 bytes

first_number dq 125  
second_number dq 8
signed_number dq -37

MULTIPLIER equ 3 ;constant (not stored in memory)

section .bss 
;creating empty boxes
saved_byte    resq 1 ;reserve 8 bytes for saved byte_value
saved_word    resq 1
saved_dword   resq 1
saved_qword   resq 1
saved_first   resq 1
saved_second  resq 1

;results
add_result    resq 1                    
sub_result    resq 1                    
mul_result    resq 1                    
div_quotient  resq 1                   
div_remainder resq 1                    
signed_result resq 1
section .text          
main:
mov rbp, rsp ;for correct debugging    
;values to registers               
movzx rax, byte [byte_value]
movzx rbx, word [word_value]
mov ecx, dword [dword_value]
mov rdx, qword [qword_value]
mov rsi, qword [first_number]
mov rdi, qword [second_number]

;registers to (.bss) memory
mov qword [saved_byte],   rax
mov qword [saved_word],   rbx
mov qword [saved_dword],  rcx
mov qword [saved_qword],  rdx
mov qword [saved_first],  rsi
mov qword [saved_second], rdi

;addition
mov rax, qword [first_number]
add rax, qword [second_number]
mov qword [add_result], rax

;subtraction
mov rax, qword [first_number]
sub rax, qword [second_number]
mov qword [sub_result], rax

;multiplication
mov rax, qword [first_number]
imul rax, qword [second_number]
mov qword [mul_result], rax

;unsigned division
xor rdx, rdx ;clear rdx
mov rax, qword [first_number]
mov r8, qword [second_number]
div r8                                
mov qword [div_quotient], rax  ;store quotient in memory
mov qword [div_remainder], rdx ;store remainder in memory

;signed addition
mov rax, qword [signed_number]
add rax, qword [second_number]
mov qword [signed_result], rax

xor rax, rax
ret
