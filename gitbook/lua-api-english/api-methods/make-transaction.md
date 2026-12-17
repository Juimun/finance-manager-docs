# make_transaction

Required fields are date, description, amount and balance_after. Use an empty string for an unknown balance. The date must be YYYY-MM-DD, year 1900–2200. Optional time uses HH:mm or HH:mm:ss. Description is limited to 300 UTF-16 units. Optional category and auth_code are limited to 256 and 128 UTF-8 bytes. Currency defaults to RUB.

```lua
local row = make_transaction({
    date = "2026-12-01", time = "10:12", description = "Coffee",
    amount = amount_parts("-125,30"), balance_after = "",
    category = "Cafe", auth_code = "0012", currency = "RUB"
})
```

[Lua API · English](../README.md)
