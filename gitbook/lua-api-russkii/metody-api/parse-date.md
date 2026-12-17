# parse_date

Читает дату по формату .NET. Возвращает дату ISO или nil. Указывайте год четырьмя цифрами.

```lua
assert(parse_date("01.12.2026", "dd.MM.yyyy") == "2026-12-01")
assert(parse_date("31.02.2026", "dd.MM.yyyy") == nil)
```

[Lua API · Русский](../README.md)
