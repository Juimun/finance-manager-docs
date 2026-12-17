# Troubleshooting

| Symptom | Next check |
| --- | --- |
| No scripts | Select Scripts, renew browser permission and check file size and extension. |
| Invalid script | Check syntax, UTF-8, globals and function names. |
| No match | Test the header against `match`. A score of 0 declines the document. |
| Ambiguous | Narrow the match or choose one file in developer mode. |
| Invalid metadata | Compare bank names, required fields and balances. |
| Invalid transactions | Return a 1-based array and inspect dates, signs and decimal strings. |
| Skips | Check malformed candidates. Rows that your parser never detects cannot be counted. |
| Timeout | Bound loops and avoid rescanning the entire document per row. |
| Old preview | Run again after changing files or after the 15-minute server preview expires. |

For a bug report, include the stage, script version and a synthetic reproducer. Exclude real statements and personal identifiers.

[Lua API · English](README.md)
