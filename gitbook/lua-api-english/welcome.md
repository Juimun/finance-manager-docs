# Connect your Scripts folder

A parser reads statement text and returns a bank header and transactions. You can use local parsers with developer mode turned off. Turn it on to run one specific script and inspect its output.

## Choose a folder

**Windows app.** Open `%LocalAppData%\FinanceManager\Scripts` in Explorer. Open automatic import once to create the directory if needed. The app reads this folder on the current device.

**Web.** In statement import, choose automatic matching and select **Connect Scripts**. Grant read access to a folder named `Scripts` on this device. The browser remembers its handle for your account when permitted. If access expires, choose the folder again. A browser without a directory picker can still use server parsers.

Keep UTF-8 `.lua` files directly inside the folder. Nested folders and other extensions are ignored. Limit each file to 256 KiB and the whole set to 256 scripts and 8 MiB. The visible page checks for updates about once a second. Each run reads a fresh snapshot. A detected change clears an earlier local preview.

## Try it

1. In Settings → Developer, enable developer mode. Settings apply to this account on this device.
2. Save the [sample parser](welcome/basic-script.md) as `Scripts/demo.lua`.
3. In Import statement → Automatic matching, choose `demo.lua` under Developer tools. Paste the sample and run the check.
4. Verify the signs, amounts, row count and skipped rows. Change the script and rerun. No restart is required.
5. Continue to import only if the preview is correct. Select a RUB account, review potential duplicates and confirm the save.

Use synthetic data while developing. A parser can produce valid-looking transactions that do not match the statement.

* [A working parser](welcome/basic-script.md)
* [Logging without statement data](welcome/basic-logging.md)

[Lua API · English](README.md)
