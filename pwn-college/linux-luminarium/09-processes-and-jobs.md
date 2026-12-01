# pwn.college — Linux Luminarium: Processes and Jobs

**Date:** Completed prior to Computing 101 *(retroactive light writeup)*
**Time spent:** `[TODO / CHECK]`
**Module challenges completed:** 10 / 10

---

## 1. Core Concept

> This module covers inspecting running processes (`ps -ef`, `ps aux`), sending signals (`kill`, `kill -9`, `Ctrl+C`, `Ctrl+Z`), and managing foreground and background shell jobs (`fg`, `bg`, `&`, `jobs`).

---

## 2. Key Insight / "Aha!" Moment

> `Ctrl+C` ends a process (`SIGINT`) while `Ctrl+Z` pauses it (`SIGTSTP`), `fg`/`bg` control where a paused or backgrounded job runs next, and `kill` sends a signal—`SIGTERM` by default, whereas `-9` (`SIGKILL`) cannot be ignored and skips cleanup.

---

## 3. Hardest Challenge & How I Solved It

> Completed months ago across all 10 challenges. `[TODO / CHECK: add a specific process/signal challenge if one stood out.]`

---

## 4. One Thing to Revisit

> Remember job numbers (`jobs`, `fg %1`) and the difference between polite termination (`SIGTERM`) and forced termination (`SIGKILL`).

---

## 5. Cheat Sheet

| Task | Command | Notes |
| --- | --- | --- |
| List running processes | `ps -ef` | Full-format listing, all users |
| List running processes (BSD) | `ps aux` | Shows `%CPU` / `%MEM` |
| Kill a process | `kill <PID>` | Sends `SIGTERM` (polite stop request) |
| Force-kill a process | `kill -9 <PID>` | Sends `SIGKILL` — cannot be ignored, no cleanup |
| Interrupt a foreground process | `Ctrl+C` | Sends `SIGINT` |
| Suspend a foreground process | `Ctrl+Z` | Sends `SIGTSTP`, pauses it (not killed) |
| Resume in foreground | `fg` | Brings suspended/background job back |
| Resume in background | `bg` | Resumes a suspended job, keeps it in background |
| Start directly in background | `command &` | Trailing `&` backgrounds it immediately |
| List background/suspended jobs | `jobs` | Shows job numbers used by `fg`/`bg` (e.g. `fg %1`) |

---

## Tags

`pwn.college` `linux-luminarium` `processes-and-jobs` `linux` `signals` `ps` `kill` `jobs`

---

*Published as part of Pillar 5 portfolio — AI Security Engineer roadmap.*
