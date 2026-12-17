# make_transaction

Обязательны date, description, amount и balance_after. Для неизвестного остатка используйте пустую строку. Дата имеет формат YYYY-MM-DD, год от 1900 до 2200. Необязательное время указывается как HH:mm или HH:mm:ss. Описание ограничено 300 единицами UTF-16. Необязательные category и auth_code ограничены 256 и 128 байтами UTF-8. Валюта по умолчанию RUB.

```lua
local row = make_transaction({
    date = "2026-12-01", time = "10:12", description = "Coffee",
    amount = amount_parts("-125,30"), balance_after = "",
    category = "Cafe", auth_code = "0012", currency = "RUB"
})
```

[Lua API · Русский](../README.md)
