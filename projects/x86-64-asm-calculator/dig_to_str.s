.intel_syntax noprefix
.global atoi_digit
atoi_digit:
    xor rax, rax
    movzx rax, byte ptr [rdi]   # load 1 byte (ASCII digit) from pointer rdi
    sub rax, 0x30                # convert ASCII digit to integer (0..9)
    ret

.global atoi
atoi:
    push r8                      # r8 holds first char (value, not pointer)
    movzx r8, byte ptr [rdi]     # check first character
    cmp r8, '-'
    je inc_rdi                   # if '-', skip sign and start parsing digits

positive:
    xor rax, rax                 # total = 0

loop:
    movzx rcx, byte ptr [rdi]    # read current char byte
    sub rcx,'0'
    cmp rcx, 0x9                #check if it is a digit
    jg done                     #stop if not a digit
    cmp rcx,0x0                 #check if it is a digit
    jl done                     #stop if not a digit
    push rax                     # save running total across call
    call atoi_digit              # rax = digit at [rdi]
    pop rdx                      # rdx = running total
    imul rdx, 10                 # total * 10
    add rdx, rax                 # total * 10 + digit
    mov rax, rdx                 # update running total in rax

    inc rdi                      # next character pointer
    jmp loop

done:
    cmp r8, '-'                  # check original first char (value)
    pop r8                       # restore r8 (preserves flags)
    je negative                  # negate result if it started with '-'
    ret

inc_rdi:
    inc rdi                      # step past '-'
    jmp positive

negative:
    neg rax                      # rax = -rax
    ret
