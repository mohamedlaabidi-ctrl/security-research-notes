# pwn.college — Linux Luminarium: Daring Destruction

**Date:** Completed prior to Computing 101 *(retroactive light writeup)*
**Time spent:** `[TODO / CHECK]`
**Module challenges completed:** 5 / 5

---

## 1. Core Concept

> This module covers permanent file and directory deletion in Linux (`rm`, `rm -r`, `rm -rf`), the lack of a recycle bin on the CLI, and protecting files from modification or deletion with immutable attributes (`chattr +i`).

---

## 2. Key Insight / "Aha!" Moment

> Always `echo` a path before running `rm -rf` on it if it contains a variable—an empty variable can silently turn `rm -rf $DIR/` into `rm -rf /` with a trailing slash left over.

---

## 3. Hardest Challenge & How I Solved It

> Completed months ago across all 5 challenges. `[TODO / CHECK: add a specific challenge if one stood out.]`

---

## 4. One Thing to Revisit

> Remember `chattr +i` (immutable flag) both as a defense mechanism and as something to check (`lsattr`) when even `root` cannot delete or edit a file.

---

## 5. Cheat Sheet

| Task | Command | Notes |
| --- | --- | --- |
| Remove a file | `rm file` | No trash bin — this is permanent |
| Remove a directory recursively | `rm -r dir` | Deletes everything inside, no confirmation per file |
| Force remove, no prompts | `rm -rf dir` | The genuinely dangerous combo — double-check the path first |
| Make a file undeletable | `chattr +i file` | Immutable — blocks deletion/edits even for root until removed |

---

## Tags

`pwn.college` `linux-luminarium` `daring-destruction` `linux` `rm` `chattr` `safety`

---

*Published as part of Pillar 5 portfolio — AI Security Engineer roadmap.*
