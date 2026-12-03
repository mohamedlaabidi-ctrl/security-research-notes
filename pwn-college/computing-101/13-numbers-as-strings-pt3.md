# pwn.college — Computing 101: Numbers as Strings (Part 3 — Custom printf) (Week 3)

**Date:** 2026-12-03
**Time spent:** ~4 hours
**Module challenges completed:** 24 / 24

---

## 1. Core Concept

> This module strips away C standard library abstractions (`libc`, `printf`, `atoi`, `itoa`) and forces you to parse, convert, and format data directly in x86-64 assembly using raw Linux syscalls (`sys_write`, `sys_exit`). Across two multi-file projects—a CLI calculator and a custom `printf` supporting `\n`, `\\`, `%%`, `%d`, `%s`, and `\xHH`—it teaches how strings, integers, and raw bytes actually live in memory, how `argv` is laid out on the process stack, and how to link separate object modules with `as` and `ld`.

---

## 2. Key Insight / "Aha!" Moment

> Registers don't have memory addresses, and every `push` or `sub rsp` shifts every stack-relative `argv` offset above it by the exact number of bytes allocated. Once you treat `rsp` as a moving cursor and explicitly preserve caller-saved registers (`rsi`, `r8`) across `call` boundaries, pointer dereferencing (`lea` vs. `mov`) and dynamic argument indexing (`[rsp + r8]`) stop being guesswork.

---

## 3. Hardest Challenge & How I Solved It

> Implementing the full `printf` parser through `string-markers` (`%s`) and `hex-byte-escapes` (`\xHH`) exposed several subtle stack and register bugs at once. First, pushing `rsi` before loading the next argument shifted `rsp` by 8 bytes, causing `mov rsi, [rsp + r8]` to read the previous `argv` pointer—solved cleanly by indexing `[rsp + r8 + 8]` instead of manipulating `rsp` below saved data, and moving the null-byte check to the top of the `%s` loop so empty strings (`""`) didn't overrun memory. Next, `hex-byte-escapes` printed nothing under `/challenge/check` because `shl r9b` defaulted to shifting by `1` instead of `4` and `lea rsi, [r9]` passed the raw byte value as a memory address, making `sys_write` fail silently with `-EFAULT`. Fixing it to `shl r9b, 4`, packing the low nibble with `or r9b, r10b`, and writing from a stack temporary (`push r9; mov rsi, rsp`) made every escape pass—including raw null bytes (`A\x00B`)—without corrupting the format string buffer.

---

## 4. One Thing to Revisit

> Using callee-saved registers (`rbx`, `r12`–`r15`) for long-lived loop state instead of manually pushing/popping caller-saved registers (`r8`, `rsi`) around every `call`, and always using `movzx` for single-byte loads to avoid accidental 8-byte reads across page boundaries.

---

## 5. Cheat Sheet

```asm
# Initial Linux x86-64 process stack layout at _start
# [rsp + 0]   -> argc
# [rsp + 8]   -> argv[0] (program name)
# [rsp + 16]  -> argv[1] (format string)
# [rsp + 24]  -> argv[2] (1st extra arg)
# [rsp + 32]  -> argv[3] (2nd extra arg)

# Dynamic argv indexing when rsi is pushed onto the stack (+8 offset)
add r8, 8
push rsi
mov rsi, [rsp + r8 + 8]    # avoids leaving saved data below rsp

# Pack two hex nibbles (0..15) into one byte: (first << 4) | second
shl r9b, 4
or  r9b, r10b

# Print a single computed byte safely (works even for \x00)
push rsi
push r9
mov rsi, rsp               # sys_write needs a memory address, not a register value
mov rdi, 1
mov rax, 1
mov rdx, 1
syscall
pop r9
pop rsi

# Assemble & link multi-file project (no libc)
# as -o prog.o prog.s && as -o atoi.o atoi.s && as -o itoa.o itoa.s
# ld -o prog prog.o atoi.o itoa.o

# GDB: inspect argv pointers and registers
# x/6gx $rsp
# i r rsi r8 r9 r10
```

---

## Tags

`pwn.college` `computing-101` `numbers-as-strings` `x86-64` `assembly` `printf` `syscalls` `gdb`

---

*Published as part of Pillar 5 portfolio — AI Security Engineer roadmap.*
