# pwn.college — Linux Luminarium: Pondering Paths

**Date:** Completed prior to Computing 101 *(retroactive light writeup)*
**Time spent:** `[TODO / CHECK]`
**Module challenges completed:** 8 / 8

---

## 1. Core Concept

> This module covers navigating the Linux filesystem using absolute and relative paths, parent directory references (`..`), home directory shortcuts (`~`), and checking the current working directory (`pwd`).

---

## 2. Key Insight / "Aha!" Moment

> Absolute paths start with `/` and always work regardless of where you are, whereas relative paths depend on your current working directory—making absolute paths safer inside scripts.

---

## 3. Hardest Challenge & How I Solved It

> Completed months ago as part of the full Linux Luminarium run; all 8 challenges were straightforward path-navigation exercises. `[TODO / CHECK: add a specific challenge if you want to highlight one.]`

---

## 4. One Thing to Revisit

> Always prefer explicit absolute paths inside scripts so execution never breaks when invoked from a different working directory.

---

## 5. Cheat Sheet

| Task | Command | Notes |
| --- | --- | --- |
| Move to a directory | `cd path` | Relative if no leading `/`, absolute if it has one |
| Move up one level | `cd ..` | Parent directory |
| Go to home directory | `cd` or `cd ~` | Both take you to your home directory |
| Go to previous directory | `cd -` | Toggles back to the last directory you were in |
| Print current directory | `pwd` | Always shows the absolute path |

---

## Tags

`pwn.college` `linux-luminarium` `pondering-paths` `linux` `filesystem` `paths`

---

*Published as part of Pillar 5 portfolio — AI Security Engineer roadmap.*
