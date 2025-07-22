1. Reading the run count as a count of successful runs: the loader writes the prefetch file when the image is mapped, so a binary that crashed on start still increments it.
   Symptom: a run count of 12 for a tool whose own logs show no successful run that day.
2. Assuming the file is keyed by executable name: the suffix is a hash of the full path, so the same binary copied to `%TEMP%` and run again gets a second file with its own count.
   Symptom: two prefetch entries for one tool, with different paths and unrelated run counts.
3. Treating absence as proof of non-execution: prefetch is off by default on server editions, can be disabled by policy through `EnablePrefetcher`, and is deleted by cleaning tools.
   Symptom: a `Prefetch` directory holding only `Layout.ini`, or a host with no such directory at all.
4. Reading the referenced paths as files the process used: they are what it loaded or looked for during its first seconds, including DLL search paths that never existed.
   Symptom: a path in the listing that no file-system query can find, quoted as evidence of a file the program never opened.
