1. Counting a sanitizer that does not constrain the sink's grammar. `html.escape` makes a value safe for HTML and does nothing for SQL, a shell or a filesystem path. Symptom: the rule reports the flow as sanitized and the finding is closed while the injection remains.

2. Missing an entry point. Taint begins at sources the model knows: request parameters, headers, files, environment variables, message bodies, tool output. Symptom: no findings on a handler whose input arrives as a deserialized object or a protocol field the model does not recognize.

3. Treating validation as sanitization. A length check or an allow-list membership test does constrain some sinks, but a `startswith` check does not stop `../`. Symptom: a flow marked clean whose value still reaches `open()`.

4. Ignoring second-order flows. A value written in one request and read back in another is untrusted at the read, while intra-procedural taint ends at the store. Symptom: no finding on stored cross-site scripting or a second-order injection.

5. Assuming a sink is safe because the framework escapes. Auto-escaping templates, ORM parameter binding and exec argument lists all cut the flow, but only for the API actually used. Symptom: a rule that trusts a parameterized call while the code concatenates an identifier, which cannot be parameterized at all.
