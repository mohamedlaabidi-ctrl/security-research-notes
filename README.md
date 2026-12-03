# security-research-notes

Personal study notes and writeups for offensive security, [pwn.college](https://pwn.college/), and vulnerability research.

## Scope

- **pwn.college** Linux Luminarium → Computing 101 → belt path (Program Security → System Security → Software Exploitation)
- **Offensive security fundamentals** — Linux internals & local attack surface, x86-64 assembly, memory layout, syscalls, binary exploitation
- **Vulnerability research** — fuzzing (AFL++), program analysis, and AI-assisted triage

## Repository layout

```
security-research-notes/
├── README.md
├── .gitignore
└── pwn-college/
    ├── linux-luminarium/
    │   ├── 01-hello-hackers.md
    │   ├── 02-pondering-paths.md
    │   ├── 03-comprehending-commands.md
    │   ├── 04-digesting-documentation.md
    │   ├── 05-file-globbing.md
    │   ├── 06-practicing-piping.md
    │   ├── 07-shell-variables.md
    │   ├── 08-data-manipulation.md
    │   ├── 09-processes-and-jobs.md
    │   ├── 10-untangling-users.md
    │   ├── 11-perceiving-permissions.md
    │   ├── 12-chaining-commands.md
    │   ├── 13-terminal-multiplexing.md
    │   ├── 14-pondering-path.md
    │   ├── 15-silly-shenanigans.md
    │   └── 16-daring-destruction.md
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
        ├── 12-numbers-as-strings-pt2.md
        ├── 13-numbers-as-strings-pt3.md
        └── projects/
            ├── x86-64-asm-calculator/
            │   ├── README.md
            │   ├── cal.s
            │   ├── dig_to_str.s
            │   └── str_to_dig.s
            └── x86-64-asm-printf/
                ├── README.md
                ├── printf.s
                ├── dig_to_str.s
                └── str_to_dig.s
```

## Projects

| Project | Description | Tech |
| --- | --- | --- |
| [`x86-64-asm-calculator`](pwn-college/computing-101/projects/x86-64-asm-calculator/) | Standalone Linux CLI calculator (binary arithmetic, bitwise, and unary ops) with custom `atoi`/`itoa` and raw syscalls | x86-64 Assembly (`as`, `ld`) |
| [`x86-64-asm-printf`](pwn-college/computing-101/projects/x86-64-asm-printf/) | Standalone Linux custom `printf` supporting `\n`, `\\`, `%%`, `%d`, `%s`, and `\xHH` raw hex bytes with raw syscalls | x86-64 Assembly (`as`, `ld`) |

## Writeup index

### Linux Luminarium (16 / 16 modules — 128 / 128 challenges)

*Retroactive light writeups compiled from my personal Linux cheat sheet.*

| # | File | Module / Topic | Key concepts | Status |
|---|------|---------------|--------------|--------|
| 1 | [`01-hello-hackers.md`](pwn-college/linux-luminarium/01-hello-hackers.md) | Hello Hackers (3/3) | shell basics, history, aliases | Draft |
| 2 | [`02-pondering-paths.md`](pwn-college/linux-luminarium/02-pondering-paths.md) | Pondering Paths (8/8) | absolute vs. relative paths, `cd`, `pwd` | Draft |
| 3 | [`03-comprehending-commands.md`](pwn-college/linux-luminarium/03-comprehending-commands.md) | Comprehending Commands (15/15) | core CLI commands, flags, shortcuts | Draft |
| 4 | [`04-digesting-documentation.md`](pwn-college/linux-luminarium/04-digesting-documentation.md) | Digesting Documentation (7/7) | built-in Linux docs, `man`, `--help` | Draft |
| 5 | [`05-file-globbing.md`](pwn-college/linux-luminarium/05-file-globbing.md) | File Globbing (10/10) | `*`, `?`, `[...]`, `{...}`, shell expansion | Draft |
| 6 | [`06-practicing-piping.md`](pwn-college/linux-luminarium/06-practicing-piping.md) | Practicing Piping (15/15) | `stdin`/`stdout`/`stderr`, `>`, `\|`, `2>&1`, `<()` | Draft |
| 7 | [`07-shell-variables.md`](pwn-college/linux-luminarium/07-shell-variables.md) | Shell Variables (8/8) | local vs. `export`, `env`, `$(...)`, `read` | Draft |
| 8 | [`08-data-manipulation.md`](pwn-college/linux-luminarium/08-data-manipulation.md) | Data Manipulation (6/6) | `tr`, `cut`, stream & field processing | Draft |
| 9 | [`09-processes-and-jobs.md`](pwn-college/linux-luminarium/09-processes-and-jobs.md) | Processes and Jobs (10/10) | `ps`, `kill`, signals (`SIGINT`/`SIGKILL`), `fg`/`bg` | Draft |
| 10 | [`10-untangling-users.md`](pwn-college/linux-luminarium/10-untangling-users.md) | Untangling Users (4/4) | `whoami`, `id`, `su`, `sudo`, `/etc/passwd` | Draft |
| 11 | [`11-perceiving-permissions.md`](pwn-college/linux-luminarium/11-perceiving-permissions.md) | Perceiving Permissions (8/8) | `chmod`, `chown`, octal, `setuid`/`setgid`/sticky | Draft |
| 12 | [`12-chaining-commands.md`](pwn-college/linux-luminarium/12-chaining-commands.md) | Chaining Commands (12/12) | `;`, `&&`, `\|\|`, exit codes (`$?`) | Draft |
| 13 | [`13-terminal-multiplexing.md`](pwn-college/linux-luminarium/13-terminal-multiplexing.md) | Terminal Multiplexing (6/6) | `tmux` sessions, detach/attach, SSH persistence | Draft |
| 14 | [`14-pondering-path.md`](pwn-college/linux-luminarium/14-pondering-path.md) | Pondering PATH (5/5) | `$PATH` resolution, `which`/`type`, PATH hijacking | Draft |
| 15 | [`15-silly-shenanigans.md`](pwn-college/linux-luminarium/15-silly-shenanigans.md) | Silly Shenanigans (6/6) | `.bashrc` backdoor, symlink attack, `/proc` args, sticky bit | Draft |
| 16 | [`16-daring-destruction.md`](pwn-college/linux-luminarium/16-daring-destruction.md) | Daring Destruction (5/5) | `rm -rf` safety, `chattr +i` immutable files | Draft |

### Computing 101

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
| 13 | [`13-numbers-as-strings-pt3.md`](pwn-college/computing-101/13-numbers-as-strings-pt3.md) | Numbers as Strings (Part 3 — Custom printf) | format parsing, `\n`/`\\`/`%%`/`%d`/`%s`/`\xHH`, stack offsets | Ready |

> **Status key:** `Ready` = reviewed, can be published. `Draft` = contains `[TODO / CHECK]` markers that need verification.

## Progress

- ✅ Linux Luminarium — 100% complete (16/16 modules, 128/128 challenges)
- 🔄 Computing 101 — 11/13 modules complete (Numbers as Strings 24/24 done)
- ⬜ Playing With Programs — not started
- ⬜ Intro to Cybersecurity — not started
- ⬜ Program Security — not started
