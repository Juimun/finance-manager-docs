# string.match

Используйте шаблоны Lua. Возвращаются захваченные части строки или nil. Индексы по байтам могут разрезать символ UTF-8.

```lua
local day, month = string.match("01.12", "^(%d%d)%.(%d%d)$")
assert(day == "01" and month == "12")
```

[Lua API · Русский](../README.md)
