# amount_parts / parse_decimal

[Migrating monetary amounts](../money-migration.md)

Pass a decimal **string**. Decimal comma or dot and correctly grouped thousands are allowed. Invalid input returns nil. `parse_decimal` returns a normalized string. `amount_parts` returns exactly three fields. `unscaled` contains unsigned digits without leading zeros, `scale` counts digits after the decimal separator and `sign` is `+` or `-`. Zero is positive.

For statement import, use up to 16 integer and 8 fractional digits. Prefer these values or decimal strings. Do not convert through `tonumber`. Only exactly representable legacy numbers may pass. Do arithmetic outside Lua if you need exact decimal operations.

```lua
local n = amount_parts("-1 250,40")
assert(n.unscaled == "125040" and n.scale == 2 and n.sign == "-")
assert(parse_decimal("12,30") == "12.30")
assert(amount_parts("12 34,50") == nil)
```

[Lua API · English](../README.md)
