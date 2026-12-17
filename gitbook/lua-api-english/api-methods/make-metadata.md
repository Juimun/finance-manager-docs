# make_metadata

Provide all six fields. The bank name must agree with BANK_NAME. Use an empty string for unknown values. A blank balance is different from zero. Use ISO dates for the statement period.

```lua
local meta = make_metadata({
    bank_name = BANK_NAME, account_number = "DEMO",
    period_from = "2026-12-01", period_to = "2026-12-02",
    start_balance = "0.00", end_balance = "74.70"
})
```

[Lua API · English](../README.md)
