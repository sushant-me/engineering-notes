The classic desyncs, which parser believes what, and the fields that make a probe conclusive.

| form | front-end uses | back-end uses | what happens |
|---|---|---|---|
| CL.TE | `Content-Length` | `Transfer-Encoding: chunked` | the body tail becomes the next request |
| TE.CL | `Transfer-Encoding` | `Content-Length` | the chunk header is read as a request line |
| TE.TE | chunked (obfuscated) | chunked (different obfuscation) | one side disables chunking and passes the body through |

```http
POST / HTTP/1.1
Host: target
Content-Length: 6
Transfer-Encoding: chunked

0

G
```

- The proof is a second response on the same connection, not a payload echoed once. Keep the connection alive and send a normal request immediately after the ambiguous one.
- Disable the tool's automatic `Content-Length` recalculation; a client that recomputes framing hides exactly the disagreement you are testing.
- The fix belongs at the edge: reject any request carrying both framing headers, or normalise to one before forwarding. Application-level validation leaves every other route exposed.
