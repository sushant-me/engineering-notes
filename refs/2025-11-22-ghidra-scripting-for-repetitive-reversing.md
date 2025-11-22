Where this is settled: the scripting API a Ghidra script is handed, the headless entry point, and where scripts are loaded from.

- Ghidra API documentation (GhidraAPI Javadoc) for `GhidraScript`, `FunctionManager`, `SymbolTable` and `DecompInterface` — the objects the note names and the methods used to walk them.
- Ghidra documentation, *Headless Analyzer* (`support/analyzeHeadless`) — `-import`, `-process`, `-preScript`, `-postScript`, `-scriptPath` and `-deleteProject`.
- Ghidra Installation Guide — the Python provider that supplies the Jython interpreter, and the `GHIDRA_HOME` layout the launcher scripts expect.
- Ghidra documentation, *Scripting* / the `ghidra_scripts` directory convention — where scripts are discovered, and how the interpreter is chosen for a `.py` versus a `.java` script.
- Ghidra documentation on project management — the project directory and `-deleteProject`, which is what keeps a headless run from accumulating state in `/tmp`.
