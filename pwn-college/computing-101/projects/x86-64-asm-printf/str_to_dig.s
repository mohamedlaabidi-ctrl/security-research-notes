.intel_syntax noprefix

.global itoa_digit
itoa_digit:
    mov rax, rdi                  # digit 0..9
    add rax, 0x30                 # convert to ASCII '0'..'9'
    ret

.global itoa
itoa:
    push r12                      # callee-saved: track whether '-' was written
    xor r12, r12

    cmp rdi, 0
    jge check_zero

    mov byte ptr [rsi], '-'
    inc rsi
    neg rdi
    mov r12, 1

check_zero:
    test rdi, rdi
    jnz non_zero

    mov byte ptr [rsi], '0'
    inc rsi
    mov r9, 1
    jmp done

non_zero:
    mov rax, rdi                  # dividend
    xor r8, r8                    # digit count
    mov r10, 10                   # divisor

extract_loop:
    test rax, rax
    jz write_setup

    xor rdx, rdx                  # clear rdx before every div
    div r10                       # rax = quotient, rdx = remainder
    push rdx                      # push remainder to reverse order
    inc r8
    jmp extract_loop

write_setup:
    mov r9, r8                    # total digit count

write_loop:
    test r8, r8
    jz done

    pop rdi                       # next digit value
    push r9                       # preserve digit count across call
    call itoa_digit               # rax = ASCII char
    pop r9

    mov byte ptr [rsi], al        # write 1 byte to buffer
    inc rsi
    dec r8
    jmp write_loop

done:
    test r12, r12
    jz finish
    inc r9                        # include leading '-' in returned length

finish:
    mov rax, r9
    pop r12
    ret
