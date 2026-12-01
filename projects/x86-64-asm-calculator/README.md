# x86-64 Assembly CLI Calculator

A standalone Linux x86-64 command-line calculator written in pure Intel-syntax assembly (no `libc`), built as part of **pwn.college — Computing 101 (Numbers as Strings)**.

## Files

| File | Role |
| --- | --- |
| [`cal.s`](cal.s) | Entry point (`_start`), `argv` parsing, operator dispatch, `sys_write` / `sys_exit` |
| [`dig_to_str.s`](dig_to_str.s) | `atoi` and `atoi_digit` — ASCII string to signed 64-bit integer |
| [`str_to_dig.s`](str_to_dig.s) | `itoa` and `itoa_digit` — signed 64-bit integer to ASCII string |

## Build & Run (Linux x86-64)

```bash
as -o dig_to_str.o dig_to_str.s
as -o str_to_dig.o str_to_dig.s
as -o cal.o cal.s
ld -o cal cal.o dig_to_str.o str_to_dig.o
```

### Examples

```bash
# Binary arithmetic & bitwise operations
./cal 6 + 7
./cal 20 - 8
./cal 4 '*' 5
./cal 12 '^' 5
./cal 12 '&' 5
./cal 12 '|' 5

# Unary operations
./cal - 5
./cal '~' 5
```

Unsupported operators exit with status `1`.

## Related Writeups

- [Numbers as Strings (Part 1)](../../pwn-college/computing-101/11-numbers-as-strings-pt1.md) — `atoi`, `itoa`, and multi-file linking
- [Numbers as Strings (Part 2 — Calculator)](../../pwn-college/computing-101/12-numbers-as-strings-pt2.md) — `argv` pointers, operator dispatch, and unary operators
