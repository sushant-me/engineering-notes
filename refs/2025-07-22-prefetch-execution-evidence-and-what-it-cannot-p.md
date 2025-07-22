**Where this is settled**

- **libscca documentation, "Windows Prefetch File (PF) format"** (Joachim Metz, libyal).
  Settles the on-disk layout for the known format versions, the `<EXECUTABLE>-<HASH>.pf` naming, and that the hash is derived from the full path rather than the file contents.

- **PECmd project documentation** (Eric Zimmerman, the parser named in the note).
  Settles which fields a parser emits - run count, up to eight previous run times, volume information and referenced paths - and how they map onto the CSV columns.

- **Windows Internals, 7th edition** (Russinovich, Ionescu, Solomon), the cache manager chapters.
  Settles why the prefetcher writes those traces at all and which registry values configure it, which is the part a single `.pf` file cannot supply on its own.

- **NIST SP 800-86, "Guide to Integrating Forensic Techniques into Incident Response"**.
  Settles the discipline the note depends on: an artifact supports a hypothesis only when it is corroborated by an independent source.
