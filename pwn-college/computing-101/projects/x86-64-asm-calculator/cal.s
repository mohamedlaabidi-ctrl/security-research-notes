.intel_syntax noprefix
.global _start
_start:
        mov r12,[rsp+16]
        cmp byte ptr[r12],'-'
        je negative
        cmp byte ptr[r12],'~'
        je noting
        cmp byte ptr[r12],'9'
        jg exit_2
        cmp byte ptr[r12],'0'
        jl exit_2
        mov r12,[rsp+24]
        mov rdi,[rsp+16]
        call atoi
        mov r13,rax
        mov rdi,[rsp+32]
        call atoi
        cmp byte ptr[r12],'+'
        je addition
        cmp byte ptr[r12],'-'
        je substraction
        cmp byte ptr[r12],'*'
        je multiplication
        cmp byte ptr[r12],'^'
        je xoring
        cmp byte ptr[r12],'&'
        je anding
        cmp byte ptr[r12],'|'
        je oring
        jmp exit_2
write:
        mov rdx,rax
        mov rdi,1
        mov rax,1
        syscall
        jmp exit
writing_zero:
        mov rdx,1
        mov rdi,1
        mov rax,1
        mov qword ptr [rsi],0
        syscall
        jmp exit
addition:

        add r13,rax
        mov rdi,r13
        sub rsp,64
        lea rsi,[rsp]
        push rsi
        call itoa
        pop rsi
        jmp write

substraction:

        sub r13,rax
        mov rdi,r13
        sub rsp,64
        lea rsi,[rsp]
        push rsi
        call itoa
        pop rsi
        jmp write

multiplication:

        imul r13,rax
        mov rdi,r13
        sub rsp,64
        lea rsi,[rsp]
        push rsi
        call itoa
        pop rsi
        jmp write

xoring:

        xor r13,rax
        mov rdi,r13
        sub rsp,64
        lea rsi,[rsp]
        push rsi
        call itoa
        pop rsi
        jmp write

anding:

        and r13,rax
        mov rdi,r13
        sub rsp,64
        lea rsi,[rsp]
        push rsi
        call itoa
        pop rsi
        jmp write

oring:

        or r13,rax
        mov rdi,r13
        sub rsp,64
        lea rsi,[rsp]
        push rsi
        call itoa
        pop rsi
        jmp write
negative:
        cmp qword ptr[r12],0
        je writing_zero
        mov rdi,[rsp+24]
        call atoi
        mov r13,rax
        neg r13
        mov rdi,r13
        sub rsp,64
        lea rsi,[rsp]
        push rsi
        call itoa
        pop rsi
        jmp write
noting:
        mov rdi,[rsp+24]
        call atoi
        mov r13,rax
        not r13
        mov rdi,r13
        sub rsp,64
        lea rsi,[rsp]
        push rsi
        call itoa
        pop rsi
        jmp write
exit:
        add rsp,64
        mov rax,60
        mov rdi,0
        syscall
exit_2:
        add rsp,64
        mov rax,60
        mov rdi,1
        syscall
