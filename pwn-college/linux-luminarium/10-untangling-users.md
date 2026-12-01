# pwn.college — Linux Luminarium: Untangling Users

**Date:** Completed prior to Computing 101 *(retroactive light writeup)*
**Time spent:** `[TODO / CHECK]`
**Module challenges completed:** 4 / 4

---

## 1. Core Concept

> This module introduces Linux multi-user identity—checking the current user and group memberships (`whoami`, `id`), switching users (`su`), running privileged commands (`sudo`), and inspecting `/etc/passwd` and `/etc/group`.

---

## 2. Key Insight / "Aha!" Moment

> `sudo` relies on your own sudo privileges (not root's password), while `su username` switches directly into another user's account using that user's password—and `/etc/passwd` and `/etc/group` are plain text and readable by everyone by design.

---

## 3. Hardest Challenge & How I Solved It

> Completed months ago across all 4 challenges. `[TODO / CHECK: add a specific user-switching challenge if one stood out.]`

---

## 4. One Thing to Revisit

> Revisit `id` output (`uid`, `gid`, supplementary groups) when auditing user privileges on a shared system.

---

## 5. Cheat Sheet

| Task | Command | Notes |
| --- | --- | --- |
| Who am I | `whoami` | Current username |
| My user/group IDs | `id` | Shows `uid`, `gid`, and group memberships |
| Switch user | `su username` | Needs that user's password |
| Run one command as root | `sudo command` | Needs sudo privileges, not root's password |
| User/group source files | `/etc/passwd`, `/etc/group` | Plain text, readable by everyone by design |

---

## Tags

`pwn.college` `linux-luminarium` `untangling-users` `linux` `users` `sudo` `su` `etc-passwd`

---

*Published as part of Pillar 5 portfolio — AI Security Engineer roadmap.*
