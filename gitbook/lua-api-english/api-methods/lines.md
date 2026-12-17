# lines

Return a 1-based array. CRLF becomes LF. A final newline adds an empty row.

```lua
assert(#lines("a\r\nb\n") == 3)
```

[Lua API · English](../README.md)
