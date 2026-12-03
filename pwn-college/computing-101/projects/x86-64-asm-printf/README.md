# x86-64 Assembly Custom `printf`

A standalone Linux x86-64 `printf` implementation written in pure Intel-syntax assembly (no `libc`), built as part of **pwn.college — Computing 101 (Numbers as Strings)**.

## Supported Specifiers & Escapes

| Sequence | Behavior |
| --- | --- |
| `\n` | Newline (`0x0a`) |
| `\\` | Literal backslash |
| `\xHH` | Raw hex byte (supports `0-9`, `a-f`, `A-F`, including `\x00`) |
| `%%` | Literal percent sign |
| `%d` | Signed 64-bit integer from next `argv` (via `atoi` + `itoa`) |
| `%s` | Null-terminated string from next `argv` |

## Files

| File | Role |
| --- | --- |
| [`printf.s`](printf.s) | Entry point (`_start`), format-string parser, escape & specifier handlers, raw `sys_write` / `sys_exit` |
| [`dig_to_str.s`](dig_to_str.s) | `atoi` and `atoi_digit` — ASCII string to signed 64-bit integer |
| [`str_to_dig.s`](str_to_dig.s) | `itoa` and `itoa_digit` — signed 64-bit integer to ASCII string |

## Build & Run (Linux x86-64)

```bash
as -o dig_to_str.o dig_to_str.s
as -o str_to_dig.o str_to_dig.s
as -o printf.o printf.s
ld -o my_printf printf.o dig_to_str.o str_to_dig.o
```

### Examples

```bash
./my_printf 'Hello %s, value = %d (100%%)\n' world -42
./my_printf 'Raw bytes: \x41\x00\x42\n'
```

## Related Writeup

- [Numbers as Strings (Part 3 — Custom printf)](../../13-numbers-as-strings-pt3.md)
