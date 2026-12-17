# A working parser

Save this as `Scripts/demo.lua`. The first line must be `Demo`. Each subsequent nonempty line contains the date, amount and description separated by a vertical bar.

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

## Test input

```text
Demo
2026-12-01|-125,30|Coffee
2026-12-02|200.00|Refund
```

Expect two rows, −125.30 RUB and +200.00 RUB, with no skipped rows. The net change is +74.70 RUB. There is no closing balance. Add a line containing only `broken` and check for one skipped row. Change `Demo` to `Other` and verify that the parser declines the statement.

[Lua API · English](../README.md)
