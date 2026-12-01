# pwn.college — Linux Luminarium: Data Manipulation

**Date:** Completed prior to Computing 101 *(retroactive light writeup)*
**Time spent:** `[TODO / CHECK]`
**Module challenges completed:** 6 / 6

---

## 1. Core Concept

> This module introduces command-line text processing utilities—such as `tr` for translating or deleting characters and `cut` for extracting columns from delimited lines.

---

## 2. Key Insight / "Aha!" Moment

> `tr` works character-by-character on a stream (mapping position by position), while `cut` works field-by-field on structured delimited lines.

---

## 3. Hardest Challenge & How I Solved It

> Completed months ago across all 6 challenges. `[TODO / CHECK: add a specific challenge if one stood out.]`

---

## 4. One Thing to Revisit

> Practice combining `tr` and `cut` inside pipelines when parsing noisy command output or logs.

---

## 5. Cheat Sheet

| Task | Example | Result / Notes |
| --- | --- | --- |
| Translate (replace) characters | `echo mohamed \| tr m M` | `→ MohaMed` |
| Translate multiple characters | `echo mohamed \| tr mh MH` | `→ MoHaMed`, position by position |
| Delete characters | `echo mohamed \| tr -d m` | `→ ohaed` |
| Extract a column of text | `cut -d "," -f 2 file.txt` | Splits each line by delimiter, keeps one field |

---

## Tags

`pwn.college` `linux-luminarium` `data-manipulation` `linux` `tr` `cut` `text-processing`

---

*Published as part of Pillar 5 portfolio — AI Security Engineer roadmap.*
