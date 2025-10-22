`context.Context` is the first argument of anything that can block; it flows down the call stack, is never stored in a struct, and is never passed as `nil`.

| Need | Call |
|---|---|
| Root context | `context.Background()` in `main`/tests, `context.TODO()` as a placeholder |
| Cancelable | `ctx, cancel := context.WithCancel(parent)` then `defer cancel()` |
| Timeout | `ctx, cancel := context.WithTimeout(parent, 3*time.Second)` then `defer cancel()` |
| Absolute deadline | `context.WithDeadline(parent, t)` |
| Why it ended | `ctx.Err()` → `context.Canceled` or `context.DeadlineExceeded` (test with `errors.Is`) |
| Request-scoped value | `context.WithValue(ctx, key, val)` - metadata only, never an optional parameter |
| HTTP | `http.NewRequestWithContext(ctx, method, url, body)` then `client.Do(req)` |
| Database / exec | `db.QueryContext(ctx, ...)`, `exec.CommandContext(ctx, ...)` |
| Early exit | `select { case <-ctx.Done(): return ctx.Err(); case r := <-ch: ... }` |
| Cancellation cause | `context.Cause(ctx)`, `context.WithCancelCause` (Go 1.20+) |

- Always `defer cancel()`, including for `WithTimeout`: it releases the timer and removes the child from the parent's bookkeeping, and `go vet`'s `lostcancel` check reports paths that skip it as a possible context leak.
- A child derived from an already-cancelled parent is immediately done with the parent's error, and `context.Background()` deep in a request path silently detaches the work from the caller's deadline - pass the context down instead.
