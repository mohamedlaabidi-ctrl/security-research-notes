# pwn.college — Linux Luminarium: Pondering PATH

**Date:** Completed prior to Computing 101 *(retroactive light writeup)*
**Time spent:** `[TODO / CHECK]`
**Module challenges completed:** 5 / 5

---

## 1. Core Concept

> This module explains how the shell resolves bare command names by scanning the colon-separated directories in `$PATH` from left to right, how to locate the exact executable (`which`, `type`), and how to modify `$PATH`.

---

## 2. Key Insight / "Aha!" Moment

> The shell runs the first matching binary it finds while scanning `PATH` left to right—if an earlier writable directory contains a malicious file with the same name as a trusted command, it runs instead (PATH hijacking), which is a real privilege-escalation technique, not just trivia.

---

## 3. Hardest Challenge & How I Solved It

> Completed months ago across all 5 challenges. `[TODO / CHECK: add a specific PATH challenge if one stood out.]`

---

## 4. One Thing to Revisit

> Always check `$PATH` order and look for relative command invocations inside privileged scripts or binaries during local audits.

---

## 5. Cheat Sheet

| Task | Command | Notes |
| --- | --- | --- |
| Show `PATH` | `echo $PATH` | Colon-separated list of directories, searched in order |
| Find where a command lives | `which cmd` / `type cmd` | Shows the exact binary that will run |
| Add a directory to `PATH` | `export PATH=$PATH:/dir` | Appends — order matters, first match wins |

---

## Tags

`pwn.college` `linux-luminarium` `pondering-path` `linux` `path-hijacking` `privilege-escalation`

---

*Published as part of Pillar 5 portfolio — AI Security Engineer roadmap.*
