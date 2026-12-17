# Logging without statement data

Use `log("warning")` or `log("error")`. The `print` alias uses the same filter. Free text is ignored. Messages are rate-limited per Lua state. In a successful local preview the warning indicator is informational. To exclude a row, call `skip_transaction()` explicitly. Never insert sensitive data into descriptions for debugging.

[Lua API · English](../README.md)
