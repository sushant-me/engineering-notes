**Asserts that Ghidra's headless analyzer runs a Jython postScript with `currentProgram` injected, which is the entry point every script in the note relies on.**

```bash
set -eu
GH="${GHIDRA_HOME:?set GHIDRA_HOME to an unpacked Ghidra}"
[ -x "$GH/support/analyzeHeadless" ] || { echo "FAIL: no analyzeHeadless under $GH"; exit 1; }
rm -rf /tmp/ghidra-check && mkdir -p /tmp/ghidra-check
printf 'print("probe", currentProgram.getName(), currentProgram.getFunctionManager().getFunctionCount())\n' > /tmp/ghidra-check/probe.py
"$GH/support/analyzeHeadless" /tmp/ghidra-check proj -import /bin/true \
  -scriptPath /tmp/ghidra-check -postScript probe.py -deleteProject > /tmp/ghidra-check/log.txt 2>&1
grep -q 'probe true' /tmp/ghidra-check/log.txt || { echo "FAIL: postScript ran without currentProgram"; exit 1; }
echo "ok: analyzeHeadless ran a Jython script with currentProgram injected"
```

Environment: an unpacked Ghidra (10.x or later) with `GHIDRA_HOME` set and a JDK on PATH; the imported binary, the project and the log all stay under `/tmp`.
