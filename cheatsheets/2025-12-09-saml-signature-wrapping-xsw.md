XSW works because the signature covers one assertion element while the SP's XPath evaluates a different one, so a valid signature and attacker-controlled data coexist in a single Response.

| variant | shape | why naive code accepts it |
|---|---|---|
| XSW1 | signature copied into the attacker's assertion, original wrapped inside it | code finds a `Signature` and reads the first assertion |
| XSW2 | attacker assertion first, signed original as a sibling | the element evaluated is not the element signed |
| XSW3 | signed assertion wrapped inside the attacker's | `//Assertion[1]` resolves to the wrong node |
| XSW4 | wrapping plus a copy of the signature inside the wrapper | a "is there a Signature?" check passes |
| XSW5-8 | comment, namespace and `Reference`-URI tricks, plus re-insertion of the original | assumptions about document order |
| resolve by ID | locate the assertion whose ID is named in the signature's `Reference` URI, then verify it | the only check that survives wrapping |
| reject duplicates | refuse a document in which two elements share an ID | stops the wrapping family |
| hardened library | `python3-saml` with `strict=True`, or `pysaml2` with signature verification on | do not hand-roll XML-DSig |

Gotchas: rejecting a `Response` that contains more than one `Assertion` is not the control - variant 8 keeps exactly one `Signature` and re-inserts the original signed assertion as a sibling, so the document looks well formed. The control is verifying the element named by the signature's `Reference` and refusing duplicate IDs.
