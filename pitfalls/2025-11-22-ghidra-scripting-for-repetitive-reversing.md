1. **Assuming `currentProgram` is the binary on screen.** It is the active program in the tool, which is null in headless runs and can be a different binary when several are open.
   Symptom: renames land in the wrong program, or the script fails with a null-program error.
2. **Editing without a transaction.** Program modifications have to run inside a transaction or they are discarded when it ends.
   Symptom: the script reports success, and the labels and comments are gone after the program is reopened.
3. **Keeping the results only in the GUI.** Labels, comments and decompiled text that were never exported cannot be reviewed, diffed or replayed.
   Symptom: a second analyst repeats the same work, and the symbol map cannot be compared between runs.
4. **Caching addresses across a re-analysis.** Re-disassembly and re-basing change addresses, so a saved address-to-name map lands on unrelated functions.
   Symptom: labels appear on the wrong functions after the database is analysed again.
5. **Assuming an architecture.** The script reads whatever language and pointer size the open program has, so a 32-bit assumption on a 64-bit binary misreads base offsets and calling conventions.
   Symptom: decoded offsets are half-width, and string pointers resolve into the middle of unrelated data.
