# Parser order and data flow

Settings → Developer → Parser order controls automatic matching. The default is **Server first**. Scores are compared inside one set at a time.

| Choice | First step | When the first set has no match |
| --- | --- | --- |
| Server first | Send the statement for server matching | Run local Scripts on the returned text |
| Local first | Run Scripts on device | Send text to the server parser |
| Server only | Use built-in server parsers | Stop |
| Selected file in developer mode | Test only that file | Stop |

An empty local set also permits the next step. A positive match with skipped rows is still a match. A tie, runtime error, timeout, invalid result or transport failure stops the run. There is no automatic replacement of a failed result.

**What leaves your device.** Script files stay on the device. PDF, XLSX and CSV files go to the server for one text extraction even when testing a single local script. For a fully local test, select one script and use pasted text or TXT. Text must be UTF-8 and at most 4 MiB. Other input files may be up to 20 MiB.

A local preview shows 20 rows per page. Continue to import sends the header, all preview rows and the skipped count. The server validates fields, issues a temporary preview for your account and checks duplicates after account selection. It compares normalized results for local imports. You must still confirm saving. Duplicates are skipped by default.

[Lua API · English](README.md)
