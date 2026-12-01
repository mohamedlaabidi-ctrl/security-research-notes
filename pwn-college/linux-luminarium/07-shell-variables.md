# pwn.college — Linux Luminarium: Shell Variables

**Date:** Completed prior to Computing 101 *(retroactive light writeup)*
**Time spent:** `[TODO / CHECK]`
**Module challenges completed:** 8 / 8

---

## 1. Core Concept

> This module explains local shell variables vs. exported environment variables (`export`, `env`), capturing command output via command substitution (`$(...)`), and reading input into variables with `read`.

---

## 2. Key Insight / "Aha!" Moment

> A plain assignment (`VAR=100`) stays local to the current shell session; `export` promotes it into the environment so child processes and subshells can see it too.

---

## 3. Hardest Challenge & How I Solved It

> Completed months ago across all 8 challenges. `[TODO / CHECK: add a specific challenge if one stood out.]`

---

## 4. One Thing to Revisit

> Remember that `read VAR < file.txt` reads only the first line of the file, not the entire file.

---

## 5. Cheat Sheet

| Task | Syntax / Example | Notes |
| --- | --- | --- |
| Set a local variable | `VAR=100` | Only visible in the current shell session |
| Set a global (exported) variable | `export VAR=100` | Also visible to child processes/subshells |
| List exported variables | `env` | Prints every currently exported variable |
| Capture a command's output | `OUT=$(command)` | Command substitution — captures stdout |
| Prompt for user input | `read -p "msg" VAR` | Prints `msg`, stores typed response in `VAR` |
| Read from a file | `read VAR < file.txt` | `VAR` gets the first line only |

---

## Tags

`pwn.college` `linux-luminarium` `shell-variables` `linux` `bash` `environment-variables`

---

*Published as part of Pillar 5 portfolio — AI Security Engineer roadmap.*
