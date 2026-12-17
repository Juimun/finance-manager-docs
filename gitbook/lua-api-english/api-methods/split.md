# split

Split on a literal delimiter. Indexing starts at 1. Empty cells survive.

```lua
local a = split("A||B", "|")
assert(#a == 3 and a[2] == "")
```

[Lua API · English](../README.md)
