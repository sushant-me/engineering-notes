A span is one unit of work with a start, an end, a status and attributes; a trace is the tree of spans sharing a trace id, joined across processes by the W3C `traceparent` header.

| item | detail |
|---|---|
| span context | trace id (16 bytes), span id (8 bytes), trace flags, optional `trace_state` |
| root span | has an invalid, all-zero parent span id |
| span kind | `SERVER`, `CLIENT`, `PRODUCER`, `CONSUMER`, `INTERNAL` |
| header | `traceparent: 00-<32 hex trace id>-<16 hex span id>-<2 hex flags>` |
| baggage | the `baggage:` header carries cross-cutting values; never put secrets there |
| propagation | inject on the client, extract on the server (`TraceContextTextMapPropagator`) |
| attributes | low-cardinality keys such as `payment.provider`, `http.response.status_code` |
| status | `UNSET` is normal; set `ERROR` explicitly and call `record_exception` |
| sampling | `ParentBased` at the edge, or a tail sampler in the collector - never independent per service |

Gotchas: a service that starts a new root span because it did not extract `traceparent` produces two complete-looking traces that cannot be joined. Sampling decided independently in each service fragments the trace, because a child span can be recorded while its parent is dropped.
