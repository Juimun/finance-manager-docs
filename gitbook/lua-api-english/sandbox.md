# Sandbox

The local engine uses GopherLua compiled to WebAssembly inside a fresh Web Worker. Execution stops after 5 seconds. Linear WebAssembly memory is bounded at 128 MiB. The server runs built-in scripts separately with its own process limits.

Use base functions, `string`, `table`, `math` and the supplied parser helpers. There is no JavaScript bridge, network, filesystem, `os`, `io`, `package` or `debug` library. Dynamic loading, `require`, `dofile`, `loadfile`, `load`, `loadstring`, `pcall`, `xpcall`, metatable changes and bytecode dumps are unavailable.

A script reads the statement text and can put text into result fields. Inspect the preview before importing. Keep only trusted scripts in your folder.

[Lua API · English](README.md)
