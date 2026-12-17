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
