# parse_date

Read a date with a .NET-style format. Return an ISO date or nil. Prefer four-digit years.

```lua
assert(parse_date("01.12.2026", "dd.MM.yyyy") == "2026-12-01")
assert(parse_date("31.02.2026", "dd.MM.yyyy") == nil)
```

[Lua API · English](../README.md)
