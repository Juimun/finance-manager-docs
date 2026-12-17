# Changes for script authors

[Migrating monetary amounts](money-migration.md) — replace numeric operations, check four fields and run a complete local example.

The device engine now shares the server Lua helpers. Test existing scripts with the demo, replace floating-point amounts with `amount_parts`, return empty strings for unknown balances and replace debug output with supported codes. Keep parser files in Scripts. The application can try the two sets in your preferred order. A successful local test never saves transactions automatically.

[Lua API · English](README.md)
