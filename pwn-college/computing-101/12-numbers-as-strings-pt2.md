# pwn.college — Computing 101: Numbers as Strings (Part 2 — The Calculator) (Week 3)

**Date:** 2026-12-01
**Time spent:** ~1 hour
**Module challenges completed:** 17 / 24

---

## 1. Core Concept

> This second half of the module combines the `atoi` and `itoa` modules into a command-line calculator that parses `argv` expressions, dispatches on a single-character operator, computes the result in 64-bit registers, and writes the formatted output to `stdout`. It progresses from binary arithmetic (`+`, `-`, `*`) to bitwise operations (`^`, `&`, `|`) and finally unary operators (`-`, `~`), rejecting unsupported operators with a non-zero exit code.

---

## 2. Key Insight / "Aha!" Moment

> At `_start`, `[rsp+16]`, `[rsp+24]`, and `[rsp+32]` hold **pointers to strings** (`char *`), not the characters themselves—using `lea` instead of `mov` gave me the stack address (`char **`) and caused `SIGSEGV` when shifting pointers or passing them to `atoi`. Once I dereferenced `argv` properly with `mov`, dispatching both binary (`argv[1] op argv[3]`) and unary (`argv[1] argv[2]`) layouts became straightforward.

---

## 3. Hardest Challenge & How I Solved It

> **Unary Operators** (along with the initial `argv` pointer bug in **Addition**) was the trickiest part because unary expressions (`- x` and `~ x`) break the 3-argument binary layout: the operator sits in `argv[1]` (`[rsp+16]`) and the operand sits in `argv[2]` (`[rsp+24]`), whereas binary expressions put the operator in `argv[2]` and operands in `argv[1]` and `argv[3]`. Early on, I hit a `SIGSEGV` in `cal` because I mixed `lea` and pointer arithmetic on `argv`, which I caught by stepping through the instructions and checking `rdi` in `gdb`. For the final calculator, I inspected `byte ptr [r12]` on `argv[1]` first to branch immediately to `negative` (`-`) or `noting` (`~`), fell through to binary parsing for digit inputs, and routed any unrecognized operator to `exit_2` (`sys_exit` with status `1`). Reusing `dig_to_str.o` (`atoi`) and `str_to_dig.o` (`itoa`) across all five challenges confirmed how clean modular linking is once ABI conventions are respected.

---

## 4. One Thing to Revisit

> I want to revisit refactoring duplicated assembly blocks (combining the repeated `sub rsp, 64` + `call itoa` + `jmp write` sequence into one shared `print_result` label) and checking `argc` (`[rsp]`) so binary expressions with negative left operands (like `-5 + 3`) can be distinguished cleanly from unary negation (`- 5`).

---

## 5. Cheat Sheet

### Build & Link

```bash
as -o cal.o cal.s
ld -o cal cal.o dig_to_str.o str_to_dig.o
./cal 6 + 7
```

### `argv` Stack Layout at `_start` (Before `sub rsp, ...`)

| **Offset** | **Binary (`./cal 6 + 7`)** | **Unary (`./cal ~ 5`)** |
| --- | --- | --- |
| `[rsp]` | `argc` (`4`) | `argc` (`3`) |
| `[rsp + 8]` | `argv[0]` (`"./cal"`) | `argv[0]` (`"./cal"`) |
| `[rsp + 16]` | `argv[1]` (left operand) | `argv[1]` (operator: `-` or `~`) |
| `[rsp + 24]` | `argv[2]` (operator) | `argv[2]` (operand) |
| `[rsp + 32]` | `argv[3]` (right operand) | `NULL` (`0x0`) |

### Operator Dispatch Reference

| **Operator** | **Type** | **x86-64 Instruction** |
| --- | --- | --- |
| `+` | Binary | `add r13, rax` |
| `-` | Binary | `sub r13, rax` |
| `*` | Binary | `imul r13, rax` |
| `^` | Bitwise XOR | `xor r13, rax` |
| `&` | Bitwise AND | `and r13, rax` |
| `\|` | Bitwise OR | `or r13, rax` |
| `-` | Unary Negate | `neg r13` |
| `~` | Unary Bitwise NOT | `not r13` |

### Key Gotchas

```asm
mov r12, [rsp+24]          # Load pointer (argv[2]), NOT `lea` (which gives &argv[2])
cmp byte ptr [r12], '+'    # Dereference first char of the operator string
mov rdi, 1                 # Exit status 1 for unsupported operators (sys_exit: rax=60)
```

---

## Tags

`pwn.college` `computing-101` `numbers-as-strings` `x86-64-assembly` `calculator` `bitwise-operators` `unary-operators` `argv` `gdb`

---

*Published as part of Pillar 5 portfolio — AI Security Engineer roadmap.*
