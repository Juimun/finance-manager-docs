# Рабочий пример парсера

Сохраните код как `Scripts/demo.lua`. Первая строка выписки должна содержать `Demo`. В каждой следующей непустой строке дата, сумма и описание разделены вертикальной чертой.

```lua
BANK_NAME = "Demo"
VERSION = "1.0"
PRIORITY = 10

function match(text)
    return lines(text)[1] == "Demo" and 1 or 0
end

function parse_metadata(text)
    return make_metadata({
        bank_name = BANK_NAME, account_number = "",
        period_from = "", period_to = "",
        start_balance = "", end_balance = ""
    })
end

function parse_transactions(text)
    local result, rows = {}, lines(text)
    for i = 2, #rows do
        if trim(rows[i]) ~= "" then
            local fields = split(rows[i], "|")
            local date = parse_date(fields[1], "yyyy-MM-dd")
            local value = amount_parts(fields[2])
            if #fields == 3 and date and value and trim(fields[3]) ~= "" then
                result[#result + 1] = make_transaction({
                    date = date, amount = value, balance_after = "",
                    description = trim(fields[3]), currency = "RUB"
                })
            else
                skip_transaction()
            end
        end
    end
    return result
end
```

## Тестовый текст

```text
Demo
2026-12-01|-125,30|Coffee
2026-12-02|200.00|Refund
```

Ожидаются две операции, −125,30 ₽ и +200,00 ₽, без пропусков. Изменение баланса составит +74,70 ₽. Конечный остаток неизвестен. Допишите строку `broken` и проверьте, что появился один пропуск. Замените первую строку на `Other` и убедитесь, что парсер отказался от этой выписки.

[Lua API · Русский](../README.md)
