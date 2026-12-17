# make_metadata

Укажите шесть полей. Название банка должно совпадать с BANK_NAME. Если данных нет, передайте пустую строку. Неизвестный баланс отличается от нулевого. Период указывайте датами ISO.

```lua
local meta = make_metadata({
    bank_name = BANK_NAME, account_number = "DEMO",
    period_from = "2026-12-01", period_to = "2026-12-02",
    start_balance = "0.00", end_balance = "74.70"
})
```

[Lua API · Русский](../README.md)
