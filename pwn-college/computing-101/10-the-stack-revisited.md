# pwn.college — Computing 101: The Stack, Revisited (Week 2)

**Date:** 2026-11-29
**Time spent:** ~2.5 hours
**Module challenges completed:** 9 / 9

---

## 1. Core Concept

> This module explains how the x86-64 stack is actually laid out in memory, why it grows downward toward lower addresses, and how functions carve out and clean up their own stack frames without corrupting the return address. It also shows how uninitialized ("stale") stack data lingers across calls and how initial process inputs (`argv`, `envp`, and debugger context like GDB) shift stack addresses.

---

## 2. Key Insight / "Aha!" Moment

> `reg` holds raw 64-bit bits (a value or pointer) while `[reg + offset]` dereferences memory at that address, and adding bytes to the shell environment (e.g., `pad=xxx...`) pushes stack addresses downward—whereas `env -i` wipes the environment and shifts stack addresses higher (jumping the needed offset from 85 bytes to 690 bytes).

---

## 3. Hardest Challenge & How I Solved It

> **Using Your Own Frame** was the toughest challenge because it required managing a 256-byte stack frame (`sub rsp, 256`) across three sequential assembly loops to count distinct byte values in a buffer (`rdi`, length `rsi`). Keeping `rsp` fixed throughout, I used a first loop to zero `[rsp + 0]` through `[rsp + 255]`, a second loop to load each buffer byte with `movzx rax, byte ptr [rdi + rdx]` and mark `[rsp + rax]` as `1`, and a third loop to count the marked slots into `rax` before restoring `rsp` (`add rsp, 256`) and returning. Debugging off-by-one loop bounds (`jge` vs. `jg`), keeping index registers 64-bit, and specifying explicit operand sizes (`cmp byte ptr [rsp + rdx], 1`) made the compiled shared library (`as` + `ld -shared`) pass `/challenge/check solve.so`.

---

## 4. One Thing to Revisit

> [TODO / CHECK: Your "Hardest Challenge" paragraph was pasted under Section 4 in the original file, leaving Section 3 as `[Write here]`. I moved it to Section 3—please add your 1-sentence "One Thing to Revisit" here.]

---

## 5. Cheat Sheet

### 1. Build & Test (Shared Library)

```bash
as -o solve.o solve.s          # Assemble source into object file
ld -shared -o solve.so solve.o # Link into shared library
/challenge/check solve.so      # Run challenge grader
```

### 2. Stack Frame & Memory Access (x86-64 Intel Syntax)

| Instruction | What It Does |
| ----- | ----- |
| `sub rsp, 256` | Reserve 256-byte frame on stack (contains stale bytes; not zeroed) |
| `add rsp, 256` | Release 256-byte frame before `ret` |
| `movzx rax, byte ptr [rdi + rdx]` | Load 1 byte and zero-extend into 64-bit index register `rax` |
| `mov byte ptr [rsp + rax], 1` | Write `1` to table slot `rax` while keeping `rsp` fixed |
| `cmp byte ptr [rsp + rdx], 1` | Compare 1 byte in memory against immediate `1` (`byte ptr` required) |

### 3. Registers vs. Dereferencing

* `reg` → Raw 64-bit value or address stored in the register.
* `[reg + offset]` → Data in RAM at address `reg + offset`.
* **Rules:** Index registers in `[...]` must be 64-bit (`rax`, `rdx`, `rcx`, etc.), and memory-to-memory `mov` is invalid.

### 4. Environment & GDB Stack Alignment

| Command | Effect on Stack Addresses |
| ----- | ----- |
| `gdb /challenge/program` → `run` | Reveals target address under GDB (e.g., `argv[0]`) |
| `pad=xxxx... /challenge/program` | Adds bytes to environment → pushes stack addresses **lower** |
| `env -i /challenge/program` | Clears environment → shifts stack addresses **higher** |

---

## Tags

`pwn.college` `computing-101` `the-stack-revisited` `x86-64` `stack-frames` `gdb` `environment-variables`

---

*Published as part of Pillar 5 portfolio — AI Security Engineer roadmap.*
