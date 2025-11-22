# Ghidra scripting for repetitive reversing (2025-11-22)

# Ghidra Jython: rename functions that reference a known string
fm = currentProgram.getFunctionManager()
st = currentProgram.getSymbolTable()
listing = currentProgram.getListing()

for f in fm.getFunctions(True):
    body = f.getBody()
    refs = getReferencesTo(body.getMinAddress())
    # ... walk references, match string content, then:
    # st.createLabel(f.getEntryPoint(), "handle_" + name, SourceType.USER_DEFINED)
