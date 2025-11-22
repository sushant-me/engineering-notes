Ghidra's script manager runs Java or Jython against the open program; headless scripts use the same API with `currentProgram` already set, so anything you do by clicking can be batched.

| Task | API |
|---|---|
| Current program and listing | `currentProgram`, `currentProgram.getListing()` |
| Iterate functions | `currentProgram.getFunctionManager().getFunctions(True)` |
| Symbols and labels | `currentProgram.getSymbolTable()`, `createLabel(addr, "name", SourceType.USER_DEFINED)` |
| References to an address | `getReferencesTo(addr)` |
| Decompiler | `DecompInterface().openProgram(currentProgram)`, `decompileFunction(f, 60, monitor)` |
| Instructions in a body | `listing.getInstructions(f.getBody(), True)` |
| Run headless | `$GHIDRA/support/analyzeHeadless /tmp/proj demo -import bin -postScript s.py -scriptPath . -deleteProject` |
| Export results | `println(...)` into the log, or write to the path in `getScriptArgs()[0]` |
| Script arguments | `analyzeHeadless ... -postScript s.py arg1 arg2` → `getScriptArgs()` |

- A `.py` script is Jython 2.7 inside Ghidra, so it cannot see the Java types from a plain CPython interpreter; Ghidra 11.3+ ships PyGhidra for CPython 3, and `.java` scripts need compiling through the same manager.
- `createLabel` throws `DuplicateNameException` when that name already exists at the address, and labels created as `SourceType.DEFAULT` are discarded on re-analysis; check `st.getSymbols(addr)` first and use `USER_DEFINED` for renames you want to keep.
