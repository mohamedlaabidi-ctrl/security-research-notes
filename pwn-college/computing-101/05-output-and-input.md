# pwn.college — Computing 101: Output and Input (Week 2)

**Date:** 2026-11-26
**Time spent:** ~3 hours
**Module challenges completed:** 8 / 8

---

## 1. Core Concept

> This module focuses on handling input and output, the roles of registers like `rax`, `rdi`, `rsi`, `rsp`, and introduces the `rip` register, the `lea` instruction (and how it differs from `mov`), and the `.asciz` directive.

---

## 2. Key Insight / "Aha!" Moment

> The 'Hardcoding the file name' challenge was the key insight — it showed how to embed a string directly in the binary and reference it via RIP-relative addressing.

---

## 3. Hardest Challenge & How I Solved It

> The 'RIP-relative strings' challenge was the hardest. I got confused between `lea` and `mov` at first, so I spent about 10 minutes researching each instruction to understand the difference.

---

## 4. One Thing to Revisit

> I would definitely revisit all challenges in this module.

---

## 5. Cheat Sheet

```asm
.intel_syntax noprefix
.global _start

.text
_start:
    # 1. open("/flag", O_RDONLY) -> syscall 2
    lea rdi, [rip + path]          # address of "/flag\0"
    mov rsi, 0                     # flags = 0 (O_RDONLY)
    mov rax, 2                     # SYS_open
    syscall                        # rax = fd

    # 2. read(fd, buf, 64) -> syscall 0
    mov rdi, rax                   # fd from open()
    lea rsi, [rip + buf]           # buffer address
    mov rdx, 64                    # max bytes to read
    mov rax, 0                     # SYS_read
    syscall                        # rax = bytes actually read

    # 3. write 1 byte ('\n' = 10) at buf + rax using BYTE PTR
    mov BYTE PTR [rsi + rax], 10   # store '\n' after read bytes
    lea rax, [rax + 1]             # add 1 to length using lea

    # 4. write(1, buf, len) -> syscall 1
    mov rdx, rax                   # byte count to write
    mov rdi, 1                     # stdout
    mov rax, 1                     # SYS_write
    syscall

    # 5. exit(0) -> syscall 60
    mov rdi, 0                     # status = 0
    mov rax, 60                    # SYS_exit
    syscall

path:
    .asciz "/flag"

# rdi:arg1
# rsi:arg2
# rdx:arg3
```

> [TODO / CHECK: The assembly snippet above references `buf` (used in `lea rsi, [rip + buf]`) but there is no `.bss` section or label `buf:` defined anywhere in the code. Was there a `.bss` section with a `buf:` reservation (e.g., `.lcomm buf, 64`) that was omitted, or does the program rely on writing past the end of `path` in the `.text` segment? Verify and add the missing section before publishing.]

---

## Tags

`pwn.college` `computing-101` `output-and-input` `syscall` `lea` `mov` `rip-relative` `asciz`

---

*Published as part of Pillar 5 portfolio — AI Security Engineer roadmap.*
