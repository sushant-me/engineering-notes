**Where this is settled**

- **RFC 9112, "HTTP/1.1"** (June 2022, obsoletes RFC 7230), §6.3 "Message Body Length".
  Settles the rule at the centre of the bug: when both framing headers are present, `Transfer-Encoding` overrides `Content-Length` and the message is to be treated as suspect.

- **RFC 9112, "HTTP/1.1"**, §6.1 "Transfer-Encoding" and §7.1 "Chunked Transfer Coding".
  Settles chunked framing itself and what a recipient must parse in order to know where a body ends.

- **RFC 9112, "HTTP/1.1"**, §11.2 "Request Smuggling".
  Settles the security framing: two recipients on one connection disagreeing about message framing is the vulnerability, and rejecting or closing the connection is a valid answer to ambiguity.

- **CWE-444, "Inconsistent Interpretation of HTTP Requests ('HTTP Request/Response Smuggling')"**.
  Settles the weakness class and its published mapping, which is the category a finding cites when a reviewer asks what class of bug this is.
