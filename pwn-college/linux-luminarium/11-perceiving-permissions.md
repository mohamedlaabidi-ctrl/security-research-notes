# pwn.college — Linux Luminarium: Perceiving Permissions

**Date:** Completed prior to Computing 101 *(retroactive light writeup)*
**Time spent:** `[TODO / CHECK]`
**Module challenges completed:** 8 / 8

---

## 1. Core Concept

> This module covers Linux file and directory permissions (`rwx` for owner/group/others), changing modes symbolically and in octal (`chmod`), changing ownership (`chown`), and special permission bits (`setuid`, `setgid`, and the sticky bit).

---

## 2. Key Insight / "Aha!" Moment

> `setuid` (`chmod 4xxx`) makes a program run with its owner's privileges instead of the caller's—the classic mechanism behind a huge share of real privilege-escalation bugs—while the sticky bit (`1xxx`, seen on `/tmp`) stops users from deleting files they don't own even inside a writable directory.

---

## 3. Hardest Challenge & How I Solved It

> Completed months ago across all 8 challenges. `[TODO / CHECK: add a specific permissions/SUID challenge if one stood out.]`

---

## 4. One Thing to Revisit

> Keep octal permission math (`read=4`, `write=2`, `execute=1`, plus `4xxx`/`2xxx`/`1xxx` special bits) sharp for quick security audits.

---

## 5. Cheat Sheet

| Task | Command | Notes |
| --- | --- | --- |
| View permissions | `ls -l` | Shows `rwx` for owner/group/others |
| Change permissions (symbolic) | `chmod u+x file` | Adds execute for the owner (`u`/`g`/`o`, `+`/`-`, `rwx`) |
| Change permissions (octal) | `chmod 755 file` | `rwxr-xr-x` — read=4, write=2, execute=1, summed per group |
| Change owner | `chown user:group file` | Needs root/sudo unless you own the file already |
| Special bits | `4xxx` / `2xxx` / `1xxx` | `setuid` (owner privs), `setgid` (group privs), sticky bit (owner-only delete in shared dirs) |

---

## Tags

`pwn.college` `linux-luminarium` `perceiving-permissions` `linux` `chmod` `chown` `setuid` `sticky-bit`

---

*Published as part of Pillar 5 portfolio — AI Security Engineer roadmap.*
