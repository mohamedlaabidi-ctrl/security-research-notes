# pwn.college — Computing 101: Numbers as Strings (Part 1) (Week 3)

**Date:** 2026-11-30
**Time spent:** ~5 hours
**Module challenges completed:** 12 / 24

---

## 1. Core Concept

> This module builds full bidirectional conversion between ASCII text and signed 64-bit integers in x86-64 assembly: parsing strings into numbers (`atoi`) by accumulating base-10 digits and handling signs/delimiters, and formatting integers back into strings (`itoa`) by repeatedly dividing by `10` and reversing remainders on the stack. Along the way, it introduces multi-file assembly development—exporting symbols with `.global`, assembling separate `.o` files with `as`, and linking them into either shared libraries (`.so`) or standalone executables with `ld`.

---

## 2. Key Insight / "Aha!" Moment

> Stepping through execution instruction-by-instruction in `gdb` made memory vs. value distinctions concrete: a register like `r15` holds an _address_ (`p $r15`), while `[r15]` dereferences what lives _at_ that address (`x $r15`), and subtracting from `rsp` to allocate a stack buffer shifts every `argv` offset above it. Once you track exact register states, stack offsets, and operand widths (`byte ptr`, `qword ptr`), crashes like `SIGSEGV` stop being mysteries and point straight to the broken instruction.

---

## 3. Hardest Challenge & How I Solved It

> **Sum Them All** was the hardest challenge because it required linking `prog.s`, `dig_to_str.s` (`atoi`), and `str_to_dig.s` (`itoa`) into one standalone binary while managing `argv`, stack memory, and syscalls manually. Early runs hit `undefined reference` linker errors until `.global` exports matched across all three `.o` files, followed by a `SIGSEGV` inside `write_loop` (`mov %al, (%rsi)`) that I caught in `gdb` using `starti`, `ni`, and `disass`—`rsi` had never been pointed at a writable buffer before calling `itoa`. Stepping further with `p $r15`, `x $r15`, and `i r` exposed two more bugs: `cmp r15, 0` was checking the pointer address instead of dereferencing `cmp qword ptr [r15], 0`, and `sub rsp, 64` shifted `argv[1]` from `[rsp + 16]` to `[rsp + 80]`. After reserving a 64-byte stack buffer (well above the 20-byte max for a signed 64-bit integer), preserving the buffer start pointer across `itoa`, and fixing `sys_write` (`rax = 1`), every test case—including empty inputs and negative sums—passed.

---

## 4. One Thing to Revisit

> I want to revisit System V AMD64 calling convention discipline—specifically preserving callee-saved registers (`rbx`, `rbp`, `r12`–`r15`), keeping `rsp` 16-byte aligned across calls, and initializing local flag registers before branching—so multi-file assembly functions stay bug-free as they scale into the calculator challenges.

---

## 5. Cheat Sheet

### Build & Link

```bash
# Multi-file standalone executable
as -o dig_to_str.o dig_to_str.s
as -o str_to_dig.o str_to_dig.s
as -o prog.o prog.s
ld -o prog prog.o str_to_dig.o dig_to_str.o

# Shared library (.so) for harness challenges (no _start)
ld -shared -o module.so module.o
nm -D module.so                    # verify exported (T) vs undefined (U) symbols
```

### Stack Layout (`_start` after `sub rsp, 64`)

| **Offset** | **Contents** | **Notes** |
| --- | --- | --- |
| `[rsp + 0 .. 63]` | Local output buffer | 64 bytes (max signed 64-bit int = 20 chars) |
| `[rsp + 64]` | `argc` | Argument count |
| `[rsp + 72]` | `argv[0]` | Program name pointer |
| `[rsp + 80]` | `argv[1]` | First argument pointer (`NULL`-terminated list) |

### Essential Syscalls (x86-64 Linux)

| **Syscall** | **rax** | **rdi** | **rsi** | **rdx** |
| --- | --- | --- | --- | --- |
| `sys_write` | `1` | `1` (`stdout`) | Buffer address | Byte length |
| `sys_exit` | `60` | `0` (status) | — | — |

### Assembly Gotchas

```asm
cmp byte ptr [reg], '-'   # Always specify operand size on memory cmp
cmp qword ptr [r15], 0    # Check value AT [r15], not the address in r15
xor rdx, rdx              # Always zero rdx before unsigned div
div r10                   # Divides rdx:rax by r10 -> rax=quotient, rdx=remainder
```

### GDB Debugging Workflow

| **Command** | **Purpose** |
| --- | --- |
| `starti 15 -6` | Start at `_start` with `argv` arguments |
| `disass` | Disassemble current function |
| `ni` | Step one instruction |
| `i r $rax $rdi $rsi $r12 $r15` | Inspect key registers |
| `p $r15` | Print register value (address) |
| `x/gx $r15` | Examine 8 bytes in memory at address `r15` |

---

## Tags

`pwn.college` `computing-101` `numbers-as-strings` `x86-64-assembly` `atoi` `itoa` `gdb` `multi-file-linking` `syscalls`

---

*Published as part of Pillar 5 portfolio — AI Security Engineer roadmap.*
