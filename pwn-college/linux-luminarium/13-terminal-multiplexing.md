# pwn.college — Linux Luminarium: Terminal Multiplexing

**Date:** Completed prior to Computing 101 *(retroactive light writeup)*
**Time spent:** `[TODO / CHECK]`
**Module challenges completed:** 6 / 6

---

## 1. Core Concept

> This module introduces terminal multiplexing with `tmux`—creating named sessions, detaching while processes continue running in the background, listing active sessions, and reattaching later.

---

## 2. Key Insight / "Aha!" Moment

> On a remote server over SSH, closing your terminal normally kills whatever was running; `tmux` keeps the session alive—genuinely important for long scans, long-running exploits, or anything you can't babysit.

---

## 3. Hardest Challenge & How I Solved It

> Completed months ago across all 6 challenges. `[TODO / CHECK: add a specific tmux challenge if one stood out.]`

---

## 4. One Thing to Revisit

> Practice `tmux` session and pane shortcuts so using it over SSH becomes automatic.

---

## 5. Cheat Sheet

| Task | Command | Notes |
| --- | --- | --- |
| Start a new session | `tmux new -s name` | Named sessions are easier to find later |
| Detach from a session | `Ctrl+b`, then `d` | Session keeps running in the background |
| List sessions | `tmux ls` | Shows all running sessions |
| Reattach | `tmux attach -t name` | Jumps back into a detached session |

---

## Tags

`pwn.college` `linux-luminarium` `terminal-multiplexing` `linux` `tmux` `ssh`

---

*Published as part of Pillar 5 portfolio — AI Security Engineer roadmap.*
