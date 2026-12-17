# bank_table

Use this as the complete script for a simple table. The helper defines all three callbacks. Pass lowercase aliases. The text must be tab-separated. Headers must be unique. Required Russian headers are Банк, Дата, Описание and Сумма. Optional headers are Время, Категория, Остаток, Валюта and Код авторизации. Use one bank and RUB. A row from a different bank counts as a skip.

```lua
BANK_NAME = "Demo"
VERSION = "1.0"
PRIORITY = 10
bank_table({"demo", "demo bank"})
```

[Lua API · English](../README.md)
