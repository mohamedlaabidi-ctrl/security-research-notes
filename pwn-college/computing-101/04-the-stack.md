# pwn.college — Computing 101: The Stack (Week 2)

**Date:** 2026-11-24
**Time spent:** ~45 min
**Module challenges completed:** 4 / 4

---

## 1. Core Concept

> This module defines 'The Stack' and the `rsp` register, and how the stack contains useful data about how your program was launched and accumulates more data as the program executes.

---

## 2. Key Insight / "Aha!" Moment

> I learned a new assembly instruction: `pop`.

---

## 3. Hardest Challenge & How I Solved It

> Nothing significant; everything was understandable and fairly easy.

---

## 4. One Thing to Revisit

> I would revisit 'Piping from the Stack' to know what we could use it for.

---

## 5. Cheat Sheet

Before the `pop rdi`:

```text
    Address    │ Contents
  ┌───────────────────────┐
  │ ...        │ ...      │
  ├───────────────────────┤
┌▸│ 1337000    │ 3        │  ◀── the argument count
│ ├───────────────────────┤
│ │ 1337008    │ ???      │
│ └───────────────────────┘
│
└────────────────────────────┐
                             │
   Register │ Contents       │
  ┌────────────────────────┐ │
  │ rsp     │ 1337000      │─┘
  ├────────────────────────┤
  │ rdi     │ 0            │
  └────────────────────────┘
```

After the `pop rdi`:

```text
    Address    │ Contents
  ┌───────────────────────┐
  │ ...        │ ...      │
  ├───────────────────────┤
  │ 1337000    │ 3        │
  ├───────────────────────┤
┌▸│ 1337008    │ ???      │
│ └───────────────────────┘
│
└────────────────────────────┐
                             │
   Register │ Contents       │
  ┌────────────────────────┐ │
  │ rsp     │ 1337008      │─┘
  ├────────────────────────┤
  │ rdi     │ 3            │
  └────────────────────────┘
```

> [TODO / CHECK: The tag list below ended with a trailing comma (`[pop, ]`). Confirm whether you intended additional keywords after `pop` (e.g., `push`, `rsp`).]

---

## Tags

`pwn.college` `computing-101` `the-stack` `pop` `rsp`

---

*Published as part of Pillar 5 portfolio — AI Security Engineer roadmap.*
