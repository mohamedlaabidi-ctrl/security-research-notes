# security-research-notes

Personal study notes and writeups for offensive security, [pwn.college](https://pwn.college/), and vulnerability research.

## Scope

- **pwn.college** Computing 101 → belt path (Program Security → System Security → Software Exploitation)
- **Offensive security fundamentals** — x86-64 assembly, memory layout, syscalls, binary exploitation
- **Vulnerability research** — fuzzing (AFL++), program analysis, and AI-assisted triage

## Repository layout

```
security-research-notes/
├── README.md
├── .gitignore
└── pwn-college/
    └── computing-101/
        ├── 01-your-first-program.md
        ├── 02-computer-memory.md
        ├── 03-nibbling-on-numbers.md
        ├── 04-the-stack.md
        ├── 05-output-and-input.md
        ├── 06-software-introspection.md
        ├── 07-control-flow.md
        ├── 08-endian-escapades.md
        ├── 09-assembly-assortment.md
        ├── 10-the-stack-revisited.md
        ├── 11-numbers-as-strings-pt1.md
        └── 12-numbers-as-strings-pt2.md
```

## Writeup index

| # | File | Module / Topic | Key concepts | Status |
|---|------|---------------|--------------|--------|
| 1 | [`01-your-first-program.md`](pwn-college/computing-101/01-your-first-program.md) | Your First Program | registers, `mov`, syscall, `rax` vs `rdi` | Ready |
| 2 | [`02-computer-memory.md`](pwn-college/computing-101/02-computer-memory.md) | Computer Memory | addresses, dereferencing pointers | Ready |
| 3 | [`03-nibbling-on-numbers.md`](pwn-college/computing-101/03-nibbling-on-numbers.md) | Nibbling on Numbers | binary, hex, signed/unsigned | Ready |
| 4 | [`04-the-stack.md`](pwn-college/computing-101/04-the-stack.md) | The Stack | `rsp`, `pop`, stack layout | Ready |
| 5 | [`05-output-and-input.md`](pwn-college/computing-101/05-output-and-input.md) | Output and Input | `lea` vs `mov`, RIP-relative, `.asciz`, syscalls | Draft |
| 6 | [`06-software-introspection.md`](pwn-college/computing-101/06-software-introspection.md) | Software Introspection | `gdb`, `objdump`, `strace`, stepping, registers | Draft |
| 7 | [`07-control-flow.md`](pwn-college/computing-101/07-control-flow.md) | Control Flow | branches, jump tables, loops, `.so`, calling convention | Ready |
| 8 | [`08-endian-escapades.md`](pwn-college/computing-101/08-endian-escapades.md) | Endian Escapades | little-endian, `movsx`/`movzx`, multi-chunk offsets | Ready |
| 9 | [`09-assembly-assortment.md`](pwn-college/computing-101/09-assembly-assortment.md) | Assembly Assortment | bitwise ops, shifts, scaled addressing, string loops | Ready |
| 10 | [`10-the-stack-revisited.md`](pwn-college/computing-101/10-the-stack-revisited.md) | The Stack, Revisited | stack frames, stale data, `envp`/GDB alignment | Draft |
| 11 | [`11-numbers-as-strings-pt1.md`](pwn-college/computing-101/11-numbers-as-strings-pt1.md) | Numbers as Strings (Part 1) | `atoi`, `itoa`, multi-file linking, stack buffers, `gdb` | Ready |
| 12 | [`12-numbers-as-strings-pt2.md`](pwn-college/computing-101/12-numbers-as-strings-pt2.md) | Numbers as Strings (Part 2 — Calculator) | `argv` pointers, operator dispatch, bitwise/unary ops | Ready |

> **Status key:** `Ready` = reviewed, can be published. `Draft` = contains `[TODO / CHECK]` markers that need verification.

## Progress

- ✅ Linux Luminarium — 100% complete (all 16 modules)
- 🔄 Computing 101 — 10/13 modules complete, Numbers as Strings in progress (17/24 challenges)
- ⬜ Playing With Programs — not started
- ⬜ Intro to Cybersecurity — not started
- ⬜ Program Security — not started
- ⬜ System Security — not started
- ⬜ Software Exploitation — not started
 
 