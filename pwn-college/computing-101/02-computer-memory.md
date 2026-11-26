# pwn.college — Computing 101: Computer Memory (Week 2)

**Date:** 2026-11-23
**Time spent:** ~1.5 hours
**Module challenges completed:** 7 / 7

---

## 1. Core Concept

> This module focuses on memory addresses and dereferencing pointers.

---

## 2. Key Insight / "Aha!" Moment

> This module was easy; there was no "Aha!" moment.

---

## 3. Hardest Challenge & How I Solved It

> All challenges were easy and done on the first try; any difficulty was just understanding what was being asked.

---

## 4. One Thing to Revisit

> Maybe I'd go back to address calculation.

---

## 5. Cheat Sheet

```text
        |----------------|
        |address |content|
        |--------|-------|
        | 133700 |  42   |
        |----------------|


mov rdi, 133700


        |----------------|
        |register|content|
        |--------|-------|
        |   rdi  |133700 |
        |----------------|


mov rax, [rdi]


        |----------------|
        |register|content|
        |--------|-------|
        |   rax  |  42   |
        |----------------|
```

---

## Tags

`pwn.college` `computing-101` `computer-memory` `address` `dereferencing`

---

*Published as part of Pillar 5 portfolio — AI Security Engineer roadmap.*
