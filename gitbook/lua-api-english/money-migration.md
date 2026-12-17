# Lua API · Migrating monetary amounts

**Pass the original amount text to `amount_parts`.** Keep `parse_decimal` if your script only needs a decimal string. Its return type has changed from a number to a string. Remove `tonumber`, arithmetic and `%f` formatting from the path between the statement and the result. If the value has already passed through a Lua number, read it again from the statement. Converting it back to a string cannot recover lost digits.

Both representations below preserve the sign and the two decimal places in `-1 250,40`.

```lua
local raw = "-1 250,40"
local a = amount_parts(raw)
assert(a and a.unscaled == "125040" and a.scale == 2 and a.sign == "-")
assert(parse_decimal(raw) == "-1250.40")
```

## 1. Find code that expects numbers

Check downstream functions too, including category and direction logic. If `parse_decimal` already feeds a field directly, check how the script handles `nil` and run your test cases.

**Example change inside a function that parses one transaction.** Here `raw` already contains the sign from the statement.

```diff
- local value = tonumber((raw:gsub(",", "."))) or 0
- local debit = value < 0
+ local value = amount_parts(raw)
+ if not value then
+     skip_transaction()
+     return nil
+ end
+ local debit = value.sign == "-"
```

The outer loop appends only the rows returned by this function. If it returns `nil`, do not call `skip_transaction()` again. Assign `value` directly to `amount`.

| Previous code or assumption | Migration |
| --- | --- |
| `parse_decimal(raw)` returned a `number` | It returns a `string` or `nil`. Use `amount_parts(raw)` to inspect digits, scale and sign. |
| `tonumber(raw)` or `string.format("%.2f", x)` | Pass the source text directly to either helper. Both require a string. |
| `x < 0`, `x > 0`, `x == 0` | After checking that `a` exists, use `a.sign == "-"`, `a.sign == "+" and a.unscaled ~= "0"` and `a.unscaled == "0"` respectively. |
| `-x` or `math.abs(x)` on a signed field | Keep the original sign. Unary minus can silently reintroduce floating-point arithmetic. |
| `amount = parse_decimal(raw) or 0` | Call `skip_transaction()` once for an invalid candidate and omit it from the array. |
| `balance_after = balance or 0` | Return `""` for an unknown balance. Handle malformed nonempty text separately. |

Do not compare amounts as strings. Lexicographical ordering puts `"10"` before `"2"`. Comparing two tables with `==` also fails to compare their monetary values. Leave exact arithmetic and comparisons across scales to code that supports decimal operations.

**Separate credit and debit columns** sometimes contain unsigned values. This example assumes that the inactive column contains zero. It rejects two active columns, two zeroes and values that already have a negative sign.

```lua
local function from_columns(credit, debit)
    local c, d = amount_parts(credit), amount_parts(debit)
    if not c or not d or c.sign == "-" or d.sign == "-" then return nil end
    if (c.unscaled == "0") == (d.unscaled == "0") then return nil end
    if c.unscaled ~= "0" then return c end
    return {unscaled = d.unscaled, scale = d.scale, sign = "-"}
end

assert(from_columns("0", "12,30").sign == "-")
assert(from_columns("5.00", "0").sign == "+")
assert(from_columns("5.00", "12,30") == nil)
```

If a bank leaves the inactive field empty, handle that convention only for that specific format. A blanket zero fallback hides corrupt data.

## 2. Check all four fields

| Constructor | Fields | Missing or malformed input |
| --- | --- | --- |
| `make_transaction` | `amount` | Required. Skip the candidate if its amount is missing or invalid. |
| `make_transaction` | `balance_after` | Use `""` for an unknown balance. If a supplied balance is unreadable, skip the row and investigate. |
| `make_metadata` | `start_balance`, `end_balance` | Use `""` for each unknown balance. Stop parsing if a supplied balance is malformed. |

All four keys must be present in their respective tables. In Lua, assigning `nil` removes the key. A missing required field can cause the constructor to abort the entire parse. Use `"0.00"` or `amount_parts("0,00")` for a known zero balance.

**The amount table has exactly three fields.** Its value is the signed integer represented by `unscaled` divided by 10 raised to `scale`. This describes the format. Avoid evaluating the expression in Lua.

| Key | Type | Rule |
| --- | --- | --- |
| `unscaled` | `string` | ASCII digits only. No sign, spaces, point or leading zeroes. Use `"0"` for zero. |
| `scale` | `number` | A nonnegative integer. Trailing fractional zeroes count. |
| `sign` | `string` | `"+"` or `"-"`. Zero must use `"+"`. |

Set `currency` on the transaction itself. Local import supports `RUB`. Keep currency and original text out of the amount table.

**Statement import accepts up to 16 integer digits and 8 fractional digits** after normalization. The parsing library can read longer inputs. A successful `amount_parts` call does not guarantee a successful import. Avoid rounding or truncating values to fit.

| Input text | `parse_decimal` | Check |
| --- | --- | --- |
| `"+1 250,40"` | `"1250.40"` | The thousands group is valid. The trailing zero is preserved. |
| `"-0,01"` | `"-0.01"` | `unscaled = "1"`, `scale = 2`, `sign = "-"` |
| `"-0,00"` | `"0.00"` | `unscaled = "0"`, `scale = 2`, `sign = "+"` |
| `"12 34,50"`, `"1e2"`, `"10 ₽"`, `""` | `nil` | Invalid format. Separate the currency symbol when extracting the field. |
| `"0.000000001"` | `"0.000000001"` | Nine decimal places exceed the import limit. |

The parser accepts a point or comma, a single sign immediately before the digits, and groups of three separated by a space, nonbreaking space or narrow nonbreaking space. It trims surrounding whitespace. Stripping every inner space can turn `"12 34,50"` into a plausible amount. For a known format such as `"- 125,30"`, remove only the expected space after the sign.

Some legacy numeric fields can still pass validation. For example, `0.5` passes and `0.1` fails. That compatibility applies only to returned fields. Calling `amount_parts(0.5)` still returns `nil`. Use `amount_parts("0.50")` to retain the scale.

## 3. Run a local check

Use a build with local Lua support. The server parsers share the same monetary contract. The device runs the script in a Web Worker using WebAssembly.

1. Keep the previous version outside `Scripts`. Two matching scripts with equal top scores are ambiguous. When migrating your own script, work on a copy and update its `VERSION`.
2. In Settings → Developer, turn on developer mode. In Import statement, open automatic matching. With the server-only preference, choose the Lua test button instead.
3. **On the web**, choose Connect Scripts and grant read access to a folder named `Scripts` in Edge or Chrome. **In the Windows app**, use `%LocalAppData%\FinanceManager\Scripts`. Open automatic matching once if the directory does not exist.
4. Save the example as `migration.lua` directly inside `Scripts`. Use UTF-8. Limits are 256 KiB per script, 256 files and 8 MiB total. Subfolders are ignored.
5. In the developer area, **select `migration.lua` explicitly**. Paste the sample text or choose a TXT file up to 4 MiB. Run the check. Editing the script clears the old preview, so check again after each change.

**Stop at the preview for a device-only test.** With one script selected, pasted text and TXT stay on the device. PDF, XLSX and CSV files up to 20 MiB go to the server for text extraction even in this mode. Lua source stays on the device. The server’s `ParseText` method accepts statement text and has no script parameter. Continuing to import sends the header, transactions from every page and the skipped count. To save, select a RUB account, review duplicates and confirm the import.

### Sample statement

The header contains the format name, opening balance and closing balance. Each row contains a date, amount, balance after the transaction and description. An empty third column means the balance is unknown.

```text
FM-Money|125,30|200.00
2026-12-01|-125,30|0,00|Coffee
2026-12-02|+200.00||Refund
```

Expect **2 transactions and 0 skipped rows**. The opening balance is 125.30 RUB. The debit of 125.30 RUB leaves 0.00 RUB. The credit of 200.00 RUB has a dash for its unknown balance. The header reports a closing balance of 200.00 RUB. The net change is +74.70 RUB.

### Complete test parser

The `money` helper checks import limits before adding a row. The `balance` helper distinguishes missing balances from malformed ones. The `FM-Money` name and version belong to this sample parser.

```lua
BANK_NAME = "FM-Money"
VERSION = "1.1"
PRIORITY = 10

local function money(raw)
    local n = amount_parts(raw)
    if not n or n.scale > 8 or #n.unscaled > 16 + n.scale then
        return nil
    end
    return n
end

local function balance(raw)
    if raw == nil then return nil end
    if trim(raw) == "" then return "" end
    return money(raw)
end

function match(text)
    local header = split(lines(text)[1], "|")
    return header[1] == BANK_NAME and 1 or 0
end

function parse_metadata(text)
    local h = split(lines(text)[1], "|")
    local first, last = balance(h[2]), balance(h[3])
    if #h ~= 3 or not first or not last then
        error("invalid_metadata")
    end
    return make_metadata({
        bank_name = BANK_NAME, account_number = "",
        period_from = "", period_to = "",
        start_balance = first, end_balance = last
    })
end

function parse_transactions(text)
    local rows, result = lines(text), {}
    for i = 2, #rows do
        if trim(rows[i]) ~= "" then
            local f = split(rows[i], "|")
            local date = parse_date(f[1], "yyyy-MM-dd")
            local value, after = money(f[2]), balance(f[3])
            if #f == 4 and date and value and after and trim(f[4]) ~= "" then
                result[#result + 1] = make_transaction({
                    date = date, amount = value, balance_after = after,
                    description = trim(f[4]), currency = "RUB"
                })
            else
                skip_transaction()
            end
        end
    end
    return result
end
```

## 4. Check failures and automatic matching

Change one thing at a time, starting from the original three lines each time. There is no need to save test transactions.

| Change | Expected result |
| --- | --- |
| Append `2026-12-03\|-999999999999999,99\|\|Large` | 3 rows, 0 skipped. The last amount has `unscaled = "99999999999999999"`, `scale = 2`, `sign = "-"`. |
| Replace `-125,30` with `12 34,50` or `0.000000001` | 1 row, 1 skipped. The refund is still present. |
| Replace the purchase balance `0,00` with `oops` | 1 row, 1 skipped. The invalid balance does not turn into zero. |
| Replace the opening balance in the header with `oops` | Header error, `invalid_metadata`. |
| Remove both transaction amounts and keep the separators | No valid transactions, `no_transactions`. |
| Change `FM-Money` to `Other` with one script selected | `statement_not_recognized`. No other parser runs. |

For `invalid_transactions`, inspect the `make_transaction` calls and the dense array starting at index 1. An invalid row may increase the skipped count, while an exception in `parse_transactions` aborts the whole stage. Check the original statement manually. Rows that your parser never identified may be absent from the count.

Returned and skipped transactions together are limited to 20,000. Local JSON is limited to 8 MiB. The local script has 5 seconds to run once the module is ready.

**Automatic matching** tries the server first by default. Choose local first in the parser order settings to prefer your folder. Developer mode is optional for automatic matching. Only a missing match or an empty local set allows the next set to run. With local first, this can send text to the server. A partial result, a tie, an error or a timeout stops the search. Within a set, the highest positive `match` score in the 0 to 1 range wins. `PRIORITY` does not break ties.

**Before replacing the working file**, run your migrated script against an anonymized statement. Compare row counts, signs, all digits, known balances and skipped rows. Test single-file selection and then automatic matching. If results differ, stop before confirmation, restore the previous file and rerun the preview. Restoring a script cannot undo saved transactions.

[Amount format](api-methods/amounts.md) · [Matching order](matching.md) · [Troubleshooting](debugging.md) · [Lua API · English](README.md)
