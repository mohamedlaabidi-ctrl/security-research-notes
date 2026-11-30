# pwn.college — Computing 101: Control Flow (Week 2)

**Date:** 2026-11-28
**Time spent:** ~3.5 hours
**Module challenges completed:** 14 / 14

---

## 1. Core Concept

> This module teaches how x86-64 assembly controls program execution through conditional branches (`cmp`/`je`/`jne`), jump tables, loops, and function calls (`call`/`ret`). It also covers building and interacting with shared libraries (`.so`), calling through function pointers, and preserving register state across calls according to the System V AMD64 calling convention.

---

## 2. Key Insight / "Aha!" Moment

> Never store a loaded byte in the same register family holding the memory pointer (e.g., `mov al, BYTE PTR [rax]`), because writing to the low byte (`al`) silently corrupts the pointer address itself. In GDB, distinguishing the jump table's slot address (left column) from the destination code address stored inside it (right column) turns an intimidating 256-entry `switch` into simple offset arithmetic.

---

## 3. Hardest Challenge & How I Solved It

> **Conditionals Without Conditionals** (alongside debugging pointer corruption in **Writing Loops**) forced me to look closely at how memory addressing actually works at runtime. Using `disassemble _start` in GDB, I identified the jump table base address at `0x401088` in `mov 0x401088(,%rax,8),%rax`, realizing that `objdump`'s negative displacement (`-0x75`) was just a `rip`-relative offset from the next instruction. Dumping the table in GDB revealed a single entry at slot `0x401408` pointing to `success` (`0x401013`) instead of `fail` (`0x401078`); calculating `(0x401408 - 0x401088) / 8 = 112` (`0x70`) recovered the ASCII character `'p'` and yielded the flag.

---

## 4. One Thing to Revisit

> Re-verify exact LIFO `push`/`pop` ordering for caller-saved (`rax, rcx, rdx, rsi, rdi, r8–r11`) vs. callee-saved (`rbx, rbp, r12–r15`) registers and always ensure a clean `exit` (`rdi = 0, rax = 60`) or `ret` at the end of shared-library functions.

---

## 5. Cheat Sheet

```bash
# Build & test a shared library (.so)
as -o solve.o solve.s
ld -shared -o solve.so solve.o
/challenge/check solve.so

# Debug shared library inside the native harness
gdb -q --args /challenge/harness solve.so

# Jump table math (8-byte entries)
# index = (slot_addr - table_base) / 8
# GDB: inspect 256-entry jump table & convert index to ASCII
x/256gx 0x401088
p/d (0x401408 - 0x401088) / 8
p/c (0x401408 - 0x401088) / 8

# GDB stepping: si enters calls, ni steps over calls
si
ni

# Safe byte-by-byte string loop (separate pointer & byte registers)
mov rcx, [rsp+16]           # argv[1] pointer in rcx
mov al, BYTE PTR [rcx]      # load 1 byte into al without corrupting rcx

# Preserving caller-saved registers across `call rdi`
push rdi; push rsi; push rax; push rcx; push rdx; push r8; push r9; push r10; push r11
call rdi
pop r11; pop r10; pop r9; pop r8; pop rdx; pop rcx; pop rax; pop rsi; pop rdi
```

---

## Tags

`pwn.college` `computing-101` `control-flow` `x86-64` `gdb` `jump-tables` `calling-conventions` `shared-libraries`

---

*Published as part of Pillar 5 portfolio — AI Security Engineer roadmap.*
