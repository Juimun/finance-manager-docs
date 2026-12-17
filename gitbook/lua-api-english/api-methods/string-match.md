# string.match

Use Lua patterns. Return captures or nil. Byte-oriented indexes may split UTF-8 characters.

```lua
local day, month = string.match("01.12", "^(%d%d)%.(%d%d)$")
assert(day == "01" and month == "12")
```

[Lua API · English](../README.md)
