- `go doc context` (Go standard library)
  Settles the API contract: a CancelFunc must be called, contexts are immutable, and a nil Context is never passed.

- Go documentation, "Go Concurrency Patterns: Context" (go.dev/blog/context)
  Settles the convention that the context is the first parameter of anything that blocks and is not stored in a struct.

- Go documentation, "Contexts and structs" (go.dev/blog/context-and-structs)
  Settles the narrow cases where a struct field is acceptable and why the request-scoped case is not one of them.

- Go standard library documentation, net/http Request.WithContext
  Settles how cancellation reaches the transport: an in-flight request is aborted once the context is done.

- Go standard library documentation, os/exec CommandContext
  Settles the same rule for subprocesses, where the child process is killed when the context is cancelled.
