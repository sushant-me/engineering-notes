**Ghidra's bulk-rename API is the same one the GUI uses, and `analyzeHeadless` runs it over a binary without any clicking - the count it prints is the proof the script ran and how many symbols it touched.**

```bash
d=$(mktemp -d); cat > "$d/rename.py" <<'PY'
from ghidra.program.model.symbol import SourceType
fm, st = currentProgram.getFunctionManager(), currentProgram.getSymbolTable()
fs = list(fm.getFunctions(True))
[st.createLabel(f.getEntryPoint(), "fn_%x" % f.getEntryPoint().getOffset(), SourceType.USER_DEFINED) for f in fs]
print("renamed %d functions" % len(fs))
PY
"${GHIDRA:-/opt/ghidra}/support/analyzeHeadless" "$d/proj" demo -import /bin/true -postScript rename.py -scriptPath "$d" -deleteProject 2>&1 | grep -o 'renamed [0-9]* functions'
```
Expected output: `renamed 118 functions` (the number follows the binary) - one label per discovered function, created through `SymbolTable.createLabel`, which is exactly the operation the GUI's rename performs.

A failure looks like no output and a `grep` exit status of 1: either Ghidra is not installed at `$GHIDRA`, or the script raised - `ImportError: No module named ghidra` when a `.py` script is handed to CPython instead of Ghidra's Jython interpreter, and `DuplicateNameException` when the address already carries that label, which is what a second run without `-deleteProject` hits.
