# pwn.college — Computing 101: Software Introspection (Week 2)

**Date:** 2026-11-27
**Time spent:** ~45 min
**Module challenges completed:** 15 / 15

---

## 1. Core Concept

> This module focuses on debugging with GDB. It teaches how to disassemble a program, trace syscalls (`strace`), start and quit GDB, step through instructions, read and set register values, pop stack values, examine memory and stack pointers, and finally run a program with arguments and redirected input in GDB.

---

## 2. Key Insight / "Aha!" Moment

> All challenges in the module are fundamental and important, and I will reuse all of them all the time.

---

## 3. Hardest Challenge & How I Solved It

> In fact, this module was well-guided and kind of easy—there was no coding, just debugging.

---

## 4. One Thing to Revisit

> This module is kind of a single unit. If I re-study something, I will go back to all of the challenges and concepts in the module.

---

## 5. Cheat Sheet

```bash
# 1. Disassemble & trace syscalls outside GDB
objdump -d -M intel ./prog          # disassemble code (Intel syntax)
strace ./prog arg1 < input.txt     # trace syscalls, args, and return values

# 2. Start GDB & run with args / redirected input
gdb -q ./prog                      # start GDB quietly (quit with: q)
set disassembly-flavor intel       # match Intel syntax
starti arg1 < input.txt            # start at first instruction with args & stdin file
# or: run arg1 < input.txt         # run from entry / breakpoints

# 3. Disassemble & step through instructions
disassemble _start                 # disassemble function/label
x/10i $rip                         # show next 10 instructions at RIP
ni                                 # nexti: next instruction (step OVER calls)
si                                 # stepi: step instruction (step INTO calls)
c                                  # continue execution

# 4. Read & modify registers
info registers                     # dump main registers
p/x $rax                           # print RAX in hex (also p/d decimal, p/t binary)
set $rax = 0x1                     # set register value
set $rip = *0x401000               # jump RIP (carefully)

# 5. Inspect stack & memory
info frame                         # frame info
x/8gx $rsp                         # 8 quadwords (8-byte hex) starting at RSP
x/16bx $rsp                        # 16 single bytes in hex
x/s $rdi                           # print null-terminated string at address in RDI
x/4gx $rsp+16                      # inspect stack slots (e.g. pointers/argv)
pop                                # in assembly: pops top 8 bytes of stack into reg
```

> [TODO / CHECK: Verify `set $rip = *0x401000` — in GDB, `*0x401000` dereferences the address; to jump directly to `0x401000`, use `set $rip = 0x401000`.]

---

## Tags

`pwn.college` `computing-101` `software-introspection` `gdb` `objdump` `strace` `disassembly` `debugging`

---

*Published as part of Pillar 5 portfolio — AI Security Engineer roadmap.*
