**Defanging is a documented, reversible rewrite - `hxxp` for the scheme and `[.]` for the dots in names - and the check is that the rendered indicator can no longer be clicked or resolved while the machine feed keeps the literal form.**

```bash
printf 'GET http://evil.example/a.b from 203.0.113.9\n' > /tmp/ioc.txt
sed -E 's#https?:#hxxp:#g; s#([[:alnum:]-]+)\.([a-z]{2,})#\1[.]\2#g' /tmp/ioc.txt
sed -E 's#\[\.\]#.#g; s#^hxxp#http#' /tmp/ioc.txt      # refang: the reverse of the same rule
```

Output is `GET hxxp://evil[.]example/a.b from 203.0.113.9`: the scheme and the host name are neutralised, while the path segment `a.b` is left alone because the pattern only rewrites a label followed by a two-or-more-letter TLD. The second command is the documented inverse and prints the original line back.

Failure looks like a bare `evil.example` surviving the rewrite (the pattern missed a punycode `xn--` label or a trailing dot), an untouched IP address that some renderers still linkify, or the same bracketed form being written into STIX, MISP or a blocklist, where it matches nothing and raises no error.
