# pwn.college — Computing 101: Assembly Assortment (Week 2)

**Date:** 2026-11-29
**Time spent:** ~45 min
**Module challenges completed:** 11 / 11

---

## 1. Core Concept

> This module expands x86-64 assembly fluency beyond basic `mov` and jumps into bitwise logic (`and`, `or`, `xor`), bit shifting (`shl`, `shr`), arithmetic/multiplication, and indexed memory loops over strings and arrays. It bridges reverse-engineering instruction sequences in compiled binaries with writing standalone assembly functions that manipulate individual bytes in memory in place.

---

## 2. Key Insight / "Aha!" Moment

> A register holding an address (`rdi`) and the byte stored at that address (`[rdi + rdx]`) are completely different things—writing a 1-byte register like `al` to `[rdi + rdx]` updates only that single byte in memory while leaving neighboring bytes untouched, whereas operating directly on `rdi` mutates the pointer itself.

---

## 3. Hardest Challenge & How I Solved It

> The hardest part of the module was writing the string-manipulation and loop routines (`Uppercase a String` / `Swap Case` / `Loops on Data`), where it is easy to confuse pointer arithmetic with memory dereferencing. Early attempts accidentally modified `rdi` directly (`lea rdi, [rdi+rdx]`, `and rdi, 0xdf`) and checked `cmp rdi, 0` instead of loading the character byte into `al` and checking for the null terminator `0`. Keeping `rdi` fixed as the base pointer, indexing with `rdx`, loading and storing single bytes via `al` (`mov al, [rdi + rdx]` and `mov [rdi + rdx], al`), and guarding ASCII letter ranges (`'a'`–`'z'`, `'A'`–`'Z'`) resolved the bugs cleanly.

---

## 4. One Thing to Revisit

> I should revisit scaled memory addressing (`[base + index*scale]`) versus explicit shift/multiply instructions (`shl`, `imul`) so I choose the right operand width and addressing mode instinctively.

---

## 5. Cheat Sheet

**Bitwise Operations & Masks**
* `and dst, mask` — Clears bits where mask has `0`, keeps bits where mask has `1` (e.g., `and al, 0xdf` clears bit 5 `0x20` to convert ASCII lowercase to uppercase).
* `or dst, mask` — Sets bits where mask has `1`, keeps bits where mask has `0` (e.g., `or al, 0x20` sets bit 5 to convert ASCII uppercase to lowercase).
* `xor dst, mask` — Flips bits where mask has `1`, leaves bits where mask has `0` unchanged (operates across the full register width, e.g., `xor rdi, 0x01` flips bit 0 of 64-bit `rdi`).
* **Parity check:** `and reg, 1` or `test reg, 1` isolates the least significant bit (`1` = odd, `0` = even).

**Bit Shifting & Scaling**
* `shl reg, n` — Shifts bits left by `n` (unsigned multiplication by 2^n; `shl reg, 3` = ×8).
* `shr reg, n` — Shifts bits right by `n` (unsigned integer division by 2^n).
* **Scaled addressing:** `[base + index*scale]` (`scale` ∈ {1, 2, 4, 8}) computes an address offset during memory access; `mov` itself cannot perform standalone `+` or `*` math.

**Registers vs. Byte-Addressable Memory**
* `rdi` holds a value/address; `[rdi + rdx]` dereferences the memory location at `rdi + rdx`.
* Reading/writing with an 8-bit register (`al`) accesses strictly 1 byte at `[rdi + rdx]` without affecting adjacent bytes in memory or upper bits of `rax`.
* Null-terminated strings end when the byte at `[rdi + rdx]` equals `0`, not when the pointer `rdi` equals `0`.

---

## Tags

`pwn.college` `computing-101` `assembly-assortment` `x86-64` `bitwise` `bit-shifting` `loops` `strings`

---

*Published as part of Pillar 5 portfolio — AI Security Engineer roadmap.*
