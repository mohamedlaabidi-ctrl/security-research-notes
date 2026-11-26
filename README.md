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
        └── 05-output-and-input.md
```

## Writeup index

| # | File | Module / Topic | Key concepts | Status |
|---|------|---------------|--------------|--------|
| 1 | [`01-your-first-program.md`](pwn-college/computing-101/01-your-first-program.md) | Your First Program | registers, `mov`, syscall, `rax` vs `rdi` | Ready |
| 2 | [`02-computer-memory.md`](pwn-college/computing-101/02-computer-memory.md) | Computer Memory | addresses, dereferencing pointers | Ready |
| 3 | [`03-nibbling-on-numbers.md`](pwn-college/computing-101/03-nibbling-on-numbers.md) | Nibbling on Numbers | binary, hex, signed/unsigned | Ready |
| 4 | [`04-the-stack.md`](pwn-college/computing-101/04-the-stack.md) | The Stack | `rsp`, `pop`, stack layout | Ready |
| 5 | [`05-output-and-input.md`](pwn-college/computing-101/05-output-and-input.md) | Output and Input | `lea` vs `mov`, RIP-relative, `.asciz`, syscalls | Draft |

> **Status key:** `Ready` = reviewed, can be published. `Draft` = contains `[TODO / CHECK]` markers that need verification.

## Progress

- ✅ Linux Luminarium — 100% complete (all 16 modules)
- 🔄 Computing 101 — 5/13 modules written up (Your First Program through Output and Input)
- ⬜ Playing With Programs — not started
- ⬜ Intro to Cybersecurity — not started
- ⬜ Program Security — not started
