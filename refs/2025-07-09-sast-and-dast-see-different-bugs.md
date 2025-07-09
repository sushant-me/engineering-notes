- OWASP Web Security Testing Guide (WSTG), owasp.org/www-project-web-security-testing-guide/
  Settles the black-box test cases a DAST scan automates, so a dynamic finding maps to a named WSTG case rather than a scanner's own severity label.

- OWASP Application Security Verification Standard (ASVS)
  Settles the requirement set both static and dynamic findings are judged against, separating verification level from tool output.

- OWASP ZAP documentation, zaproxy.org/docs/
  Settles the scanner's semantics: passive versus active rules, alert confidence, and which parts of a single-page application a spider never reaches.

- Semgrep documentation, semgrep.dev/docs/
  Settles rule syntax, taint mode, and the SARIF output that makes a static finding reviewable beside the diff that introduced it.

- NIST SP 800-218, Secure Software Development Framework (SSDF)
  Settles that reviewing code (PW.7) and testing executable code (PW.8) are separate practices with separate evidence.
