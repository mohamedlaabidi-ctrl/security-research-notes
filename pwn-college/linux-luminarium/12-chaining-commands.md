# pwn.college — Linux Luminarium: Chaining Commands

**Date:** Completed prior to Computing 101 *(retroactive light writeup)*
**Time spent:** `[TODO / CHECK]`
**Module challenges completed:** 12 / 12

---

## 1. Core Concept

> This module explains how to combine multiple commands on one line using sequential execution (`;`), conditional AND (`&&`), conditional OR (`||`), and checking exit statuses with `$?`.

---

## 2. Key Insight / "Aha!" Moment

> `&&` and `||` read like normal logic operators, but they're driven entirely by exit codes (`0` = success, non-zero = failure), not by output content—a command can print nothing and still succeed, or print a full report and still fail.

---

## 3. Hardest Challenge & How I Solved It

> Completed months ago across all 12 challenges. `[TODO / CHECK: add a specific chaining/exit-code challenge if one stood out.]`

---

## 4. One Thing to Revisit

> Always check `$?` immediately after the command of interest, since any subsequent command overwrites it.

---

## 5. Cheat Sheet

| Task | Syntax | Notes |
| --- | --- | --- |
| Run sequentially, regardless of result | `cmd1 ; cmd2` | `cmd2` runs no matter what `cmd1` did |
| Run second only if first succeeds | `cmd1 && cmd2` | Short-circuits on failure |
| Run second only if first fails | `cmd1 \|\| cmd2` | Common for fallback/error handling |
| Check the last exit code | `echo $?` | `0` = success, non-zero = failure, by convention |

---

## Tags

`pwn.college` `linux-luminarium` `chaining-commands` `linux` `bash` `exit-codes`

---

*Published as part of Pillar 5 portfolio — AI Security Engineer roadmap.*
