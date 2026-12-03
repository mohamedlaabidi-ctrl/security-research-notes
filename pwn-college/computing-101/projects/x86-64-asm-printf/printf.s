.intel_syntax noprefix
.global _start
_start:
    mov r8,16
    mov rsi,[rsp+16]
	cmp byte ptr[rsi],0
	je exit
writing_loop:
	
	cmp byte ptr[rsi],0
	je exit
	cmp byte ptr[rsi],0x5c
	je writing_new_line
    cmp byte ptr[rsi],0x25
	je writing_percent

continue_1:
	mov rdi,1
	mov rax,1
	mov rdx,1
	syscall

continue_2:
	cmp byte ptr[rsi],0
	je exit
	inc rsi 
	jmp writing_loop

exit:

	mov rdi,0
	mov rax,60
	syscall

writing_new_line:

	inc rsi
	cmp byte ptr[rsi],0x5c
	je continue_1
	cmp byte ptr [rsi], 'x'
	je hex_byte
	cmp byte ptr [rsi], 0x6e
	jne continue_1
	dec rsi
	mov byte ptr[rsi],0x0a
	mov rdi,1
	mov rax,1
	mov rdx,1
	syscall
	inc rsi
	jmp continue_2

writing_percent:

    inc rsi
    cmp byte ptr[rsi],0x25
    je continue_1
    cmp byte ptr[rsi],0x73
	je writing_strings
	cmp byte ptr [rsi], 0x64
	jne continue_1
writing_numbers:

    add r8,8
	mov rdi,[rsp+r8]
	push rsi
    push r8
	call atoi
    pop r8
	pop rsi
	mov rdi,rax
	push rsi
	sub rsp,64
	mov rsi,rsp
	push rsi
    push r8
	call itoa
    pop r8
	pop rsi
    mov rdi,1
    mov rdx,rax
    mov rax,1
    syscall
	add rsp,64
	pop rsi
    jmp continue_2

writing_strings:

    add r8,8
	push rsi
	mov rsi,[rsp+r8+8]
	looop:
		cmp byte ptr[rsi],0
		je out
		mov rdi,1
		mov rdx,1
		mov rax,1
		syscall
		inc rsi
		jmp looop 
	out:
	pop rsi
    jmp continue_2

hex_byte:
	inc rsi
	mov r9,[rsi]
	cmp byte ptr[rsi],'0'
	setge al
	cmp byte ptr[rsi],'9'
	setle dil
	and al,dil	
	test al, al
	jnz zero_through_9_for_r9
	cmp byte ptr[rsi],'a'
	setge al
	cmp byte ptr[rsi],'f'
	setle dil
	and al,dil	
	test al, al
	jnz a_through_f_for_r9
	cmp byte ptr[rsi],'A'
	setge al
	cmp byte ptr[rsi],'F'
	setle dil
	and al,dil 
	test al, al 
	jnz A_through_F_for_r9
	second:
	inc rsi
	mov r10,[rsi]
	cmp byte ptr[rsi],'0'
	setge al
	cmp byte ptr[rsi],'9'
	setle dil
	and al,dil	
	test al, al
	jnz zero_through_9_for_r10
	cmp byte ptr[rsi],'a'
	setge al
	cmp byte ptr[rsi],'f'
	setle dil
	and al,dil	
	test al, al
	jnz a_through_f_for_r10
	cmp byte ptr[rsi],'A'
	setge al
	cmp byte ptr[rsi],'F'
	setle dil
	and al,dil 
	test al, al
	jnz A_through_F_for_r10
	continue_3:
	shl r9b,4
	or r9b,r10b
	push rsi 
	push r9	
	mov rsi,rsp
	mov rdi,1
	mov rax,1
	mov rdx,1
	syscall
	pop r9
	pop rsi
	jmp continue_2
	
	
	
zero_through_9_for_r9:
	sub r9,'0'
	jmp second

	
a_through_f_for_r9:
	sub r9,'a'
	add r9,10
	jmp second

A_through_F_for_r9:
	sub r9,'A'
	add r9,10
	jmp second

zero_through_9_for_r10:
	sub r10,'0'
	jmp continue_3

	
a_through_f_for_r10:
	sub r10,'a'
	add r10,10
	jmp continue_3

A_through_F_for_r10:
	sub r10,'A'
	add r10,10
	jmp continue_3
