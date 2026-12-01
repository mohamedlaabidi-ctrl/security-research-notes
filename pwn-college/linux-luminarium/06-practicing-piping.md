# pwn.college — Linux Luminarium: Practicing Piping

**Date:** Completed prior to Computing 101 *(retroactive light writeup)*
**Time spent:** `[TODO / CHECK]`
**Module challenges completed:** 15 / 15

---

## 1. Core Concept

> This module covers Unix standard streams (`stdin`, `stdout`, `stderr`), file redirection (`>`, `>>`, `2>`, `<`), pipes (`|`), stream merging (`2>&1`), and process substitution (`<(cmd)`).

---

## 2. Key Insight / "Aha!" Moment

> File descriptors are just numbers (`0` = stdin, `1` = stdout, `2` = stderr): `>` and `<` move whole streams to/from files, while `|` connects two commands directly—and redirection order matters when using `2>&1`.

---

## 3. Hardest Challenge & How I Solved It

> Completed months ago across all 15 challenges. `[TODO / CHECK: add a specific piping/redirection challenge if one stood out.]`

---

## 4. One Thing to Revisit

> Double-check redirection ordering with `2>&1` and when process substitution (`<(cmd)`) is cleaner than temporary files.

---

## 5. Cheat Sheet

| Task | Syntax / Example | Notes |
| --- | --- | --- |
| Redirect stdout (overwrite) | `echo "hi" > out.txt` | Erases the file first, then writes |
| Redirect stdout (append) | `echo "hi" >> out.txt` | Adds to the end, keeps existing content |
| Redirect stderr | `cmd 2> err.log` | Only error output goes to the file |
| Redirect input | `cmd < input.txt` | Command reads from the file instead of the keyboard |
| Pipe | `cat names.txt \| grep -i "mo"` | First command's output becomes second command's input |
| Merge stderr into stdout | `cmd 2>&1 \| grep err` | Sends stderr down the same pipe as stdout |
| Process substitution | `cat <(echo hi)` | Treats a command's output as if it were a temp file |

---

## Tags

`pwn.college` `linux-luminarium` `practicing-piping` `linux` `redirection` `pipes` `file-descriptors`

---

*Published as part of Pillar 5 portfolio — AI Security Engineer roadmap.*
