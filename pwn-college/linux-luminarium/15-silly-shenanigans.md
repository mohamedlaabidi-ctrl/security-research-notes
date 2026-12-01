# pwn.college — Linux Luminarium: Silly Shenanigans

**Date:** Completed prior to Computing 101 *(retroactive light writeup)*
**Time spent:** `[TODO / CHECK]`
**Module challenges completed:** 6 / 6

---

## 1. Core Concept

> This module covers real multi-user local attack surfaces on Linux—how one user on a shared system can compromise another purely through default permissions and shell behavior: writable `.bashrc` backdoors, PATH hijacking to sniff input, overshared directories, symlink attacks, process-argument leakage, and world-readable config files.

---

## 2. Key Insight / "Aha!" Moment

> Every one of these attacks is a consequence of an ordinary Linux default (writable directories, visible process lists, shared temp space) being trusted by something that shouldn't trust it—and the sticky bit (`chmod +t`) shows the fix is usually just as ordinary. This is the exact mindset shift from "using Linux" to "auditing Linux."

---

## 3. Hardest Challenge & How I Solved It

> The core security takeaways from these challenges were chaining directory permissions into arbitrary writes (replacing a shared file with a symlink to `~victim/.bashrc` when a directory is world-writable without the sticky bit) and testing `.bashrc` payloads directly in Privileged Mode using `sudo su --login victim` before relying on them. `[TODO / CHECK: note which specific Shenanigans challenge tripped you up most, if you remember.]`

---

## 4. One Thing to Revisit

> Revisit all six local attack vectors and translate them into a bash local-security-auditor script (checking world-writable dirs missing the sticky bit, writable dotfiles, SUID/SGID binaries, leaked process args, and readable configs).

---

## 5. Cheat Sheet

| Technique | How it actually works | Why it matters |
| --- | --- | --- |
| `.bashrc` backdoor | `echo 'cat /flag' >> ~victim/.bashrc` | `~/.bashrc` runs on every new interactive shell—classic persistence if writable |
| Debugging tip | `sudo su --login victim` | Drop into the victim's own session in Privileged Mode to test payloads |
| Sniffing input (PATH hijack) | Place a fake program earlier in `PATH` with the same name as one the victim runs (e.g. fake `flag_checker`) | Prints the expected prompt and captures whatever the victim types |
| Overshared directories | `chmod a+w some_dir` | Write access to a directory lets you delete/replace any file inside it regardless of file ownership |
| Tricky linking (symlink attack) | `rm shared-file; ln -s ~victim/.bashrc shared-file` | Turns a victim's write to a shared file into an arbitrary-file write |
| Defense: sticky bit | `chmod +t dir` (`drwxrwxrwt`, e.g. `/tmp`) | Restricts renaming/deleting inside a world-writable directory to each file's owner |
| Sniffing process arguments | `ps aux` or `cat /proc/<PID>/cmdline` | Full command-line arguments are visible to all users while the process runs |
| Snooping on configurations | `find / -readable -iname "*.cnf" -o -iname ".env" 2>/dev/null` | World-readable config/dotfiles routinely leak plaintext credentials |

---

## Tags

`pwn.college` `linux-luminarium` `silly-shenanigans` `linux` `local-attack-surface` `path-hijacking` `symlink-attack` `sticky-bit` `privilege-escalation`

---

*Published as part of Pillar 5 portfolio — AI Security Engineer roadmap.*
