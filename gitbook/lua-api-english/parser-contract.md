# Parser contract

Declare all three globals. `BANK_NAME` is a nonempty string, normalized for whitespace, up to 128 UTF-8 bytes. `VERSION` is a nonempty string up to 128 bytes. `PRIORITY` is a finite number. Keep it for compatibility. It does not break ties or control local versus server order.

| Function | Return value |
| --- | --- |
| `match(text)` | A number from 0 to 1. Zero means no match. A positive maximum wins. Equal positive maxima are ambiguous. |
| `parse_metadata(text)` | One table with the six [metadata fields](api-methods/make-metadata.md) |
| `parse_transactions(text)` | An array of [transactions](api-methods/make-transaction.md) indexed from 1 |

The engine creates a fresh Lua state after matching. Do not rely on globals set in `match`. Both parsing functions receive the complete normalized text. Keep matching cheap and return 0 for empty or unrelated input. Avoid keyed arrays and gaps. Invalid rows can increase the skipped count. Use `skip_transaction()` once per deliberately discarded candidate. Do not also return that row.

At most 20,000 returned and skipped candidates combined, and at most 8 MiB of local result JSON. No valid rows means no import.

[Lua API · English](README.md)
