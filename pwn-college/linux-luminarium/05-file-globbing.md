# pwn.college — Linux Luminarium: File Globbing

**Date:** Completed prior to Computing 101 *(retroactive light writeup)*
**Time spent:** `[TODO / CHECK]`
**Module challenges completed:** 10 / 10

---

## 1. Core Concept

> This module teaches shell wildcard patterns (`*`, `?`, character sets `[...]`, and brace alternatives `{...}`) for matching multiple filenames concisely on the command line.

---

## 2. Key Insight / "Aha!" Moment

> Globbing is expanded by the shell before the command ever sees it—the command just receives a plain list of matching filenames as arguments.

---

## 3. Hardest Challenge & How I Solved It

> Completed months ago across all 10 challenges. `[TODO / CHECK: add a specific globbing challenge if you want to highlight one.]`

---

## 4. One Thing to Revisit

> Remember to quote glob characters when a pattern should be passed literally to a tool (like `find` or `grep`) instead of expanded by the shell first.

---

## 5. Cheat Sheet

| Pattern | Example | Matches |
| --- | --- | --- |
| Any characters | `*.txt` | Any filename ending in `.txt` |
| Single character | `file?.txt` | `file1.txt`, `fileA.txt`, not `file10.txt` |
| Character set | `file[1-3].txt` | `file1.txt`, `file2.txt`, `file3.txt` |
| Alternatives | `file.{jpg,png}` | `file.jpg` or `file.png` |

---

## Tags

`pwn.college` `linux-luminarium` `file-globbing` `linux` `bash` `wildcards`

---

*Published as part of Pillar 5 portfolio — AI Security Engineer roadmap.*
