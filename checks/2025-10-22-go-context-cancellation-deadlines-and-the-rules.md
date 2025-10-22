**A context carries exactly one cancellation cause: after the deadline fires `ctx.Err()` reports `context.DeadlineExceeded`, and a child derived from that already-expired context inherits the same error rather than a fresh one.**

```bash
cat > /tmp/ctxcheck.go <<'GO'
package main; import ("context";"fmt";"time")
func main(){ ctx,cancel := context.WithTimeout(context.Background(), 20*time.Millisecond); defer cancel()
<-ctx.Done(); c,cc := context.WithCancel(ctx); defer cc(); fmt.Println(ctx.Err(), c.Err()) }
GO
go run /tmp/ctxcheck.go
```

Expected output: `context deadline exceeded context deadline exceeded` after the 20 ms deadline - `<-ctx.Done()` unblocks, `ctx.Err()` names the cause, and the child created afterwards is immediately done with the parent's error, which is what `errors.Is(err, context.DeadlineExceeded)` matches on without string comparison.

A failure looks like `context deadline exceeded <nil>` (the child was derived from a different parent, so it is still live and the caller keeps waiting) or a program that never prints because `Done()` never closed; `go vet` also flags a `cancel` that is not deferred on every path as `the cancel function is not used on all paths (possible context leak)`.
