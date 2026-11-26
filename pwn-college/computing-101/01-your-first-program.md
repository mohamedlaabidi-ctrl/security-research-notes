# pwn.college — Computing 101: Your First Program (Week 2)

**Date:** 2026-11-22
**Time spent:** ~1 hour
**Module challenges completed:** 5 / 5

---

## 1. Core Concept

> This module is an introduction to computer architecture and assembly. It focuses mainly on registers, basic assembly instructions, and building executables.

---

## 2. Key Insight / "Aha!" Moment

> At first I did not understand the difference between the roles of `rax` and `rdi`. Then I understood that `rax` holds the return value of a function call, and `rdi` is the first integer/pointer argument register (System V ABI).
> - **RAX** = "where the answer comes back"
> - **RDI** = "where the first argument arrives" (on System V ABI)

---

## 3. Hardest Challenge & How I Solved It

> In general, the module is easy and basic, but if I had to pick a challenge, it would be 'Building executables' — it is the longest and requires a bit more focus.

---

## 4. One Thing to Revisit

> Syscall — maybe I will come back to understand it more in a practical way.

---

## 5. Cheat Sheet

```asm
.intel_syntax noprefix
    inst 1
    inst 2
    .
    .
    .
syscall
```

---

## Tags

`pwn.college` `computing-101` `your-first-program` `syscall` `mov` `rax` `rdi` `exit-code`

---

*Published as part of Pillar 5 portfolio — AI Security Engineer roadmap.*
