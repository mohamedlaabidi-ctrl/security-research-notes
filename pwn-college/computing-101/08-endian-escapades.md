# pwn.college — Computing 101: Endian Escapades (Week 2)

**Date:** 2026-11-28
**Time spent:** ~30 min
**Module challenges completed:** 8 / 8

---

## 1. Core Concept

> This module focuses on x86-64 little-endian byte ordering and how multi-byte values (`qword`, `dword`, `word`) vs. single `byte` values are stored in memory, loaded into registers, and compared against expected passwords in disassembled code. It also covers sign-extension (`movsx` / `movsxd`) vs. zero-extension (`movzx`) and reconstructing multi-chunk/out-of-order memory checks into the right password string.

---

## 2. Key Insight / "Aha!" Moment

> Reading a multi-byte constant from a register/immediate into ASCII requires byte-swapping each multi-byte chunk (least-significant byte first in little-endian), keeping multi-byte chunks in their actual memory offset order rather than instruction order, and remembering that SUID binaries drop privileges if debugged with `gdb`.

---

## 3. Hardest Challenge & How I Solved It

> The hardest part of the module was getting the exact byte-swapping and offset assembly right—especially when a password was split across multiple sizes (`QWORD`, `DWORD`, `WORD`, `BYTE`) and checked out of offset order in the disassembly, plus hitting silent empty output when testing/debugging earlier. Using `objdump -d -M intel /challenge/reverse-me` to inspect the `movabs`/`cmp` constants and offsets, then reversing bytes per multi-byte chunk in offset order (`0x00` → `0x0f`) and running `/challenge/reverse-me` directly outside `gdb` (and restarting the workspace when needed) solved it cleanly.

---

## 4. One Thing to Revisit

> I should revisit multi-chunk struct/offset reconstruction (`QWORD`/`DWORD`/`WORD`/`BYTE`) and write a small Python helper script so I don't waste time byte-swapping by hand.

---

## 5. Cheat Sheet

```text
Little-Endian Concept
- Least significant byte (LSB) sits at the lowest memory address; most significant byte (MSB) sits at the highest address.
- A multi-byte value (word = 2B, dword = 4B, qword = 8B) loaded into a register as a single integer/value has its bytes ordered from LSB (right) to MSB (left).
- Sequential single-byte writes/reads at ascending offsets (addr + 0, addr + 1, ...) stay in address order left-to-right.
- Multi-byte chunks larger than a register are read chunk-by-chunk in address order, with bytes reversed inside each multi-byte value.

Sign vs. Zero Extension
- Same-size `mov` copies bits directly (32-bit `mov` into 32-bit `eax` zero-extends upper 32 bits of `rax`; smaller sub-register `mov` leaves upper bits untouched).
- `movzx` pads upper bits with `0` (unsigned).
- `movsx` / `movsxd` copies the sign bit (MSB of source) into upper bits to preserve signed two's complement value.
```

---

## Tags

`pwn.college` `computing-101` `endian-escapades` `little-endian` `objdump` `movsx` `assembly`

---

*Published as part of Pillar 5 portfolio — AI Security Engineer roadmap.*
