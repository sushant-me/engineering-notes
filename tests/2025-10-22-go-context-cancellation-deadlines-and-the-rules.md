Asserts that a cancelled context reports context.Canceled and an expired deadline reports context.DeadlineExceeded, which is what every caller selects on.

```bash
d=$(mktemp -d /tmp/ctx.XXXX); cd "$d"; cat > main.go <<'EOF'
package main
import ("context";"errors";"fmt";"os";"time")
func main() {
	c, cancel := context.WithCancel(context.Background()); cancel(); <-c.Done()
	t, stop := context.WithTimeout(context.Background(), -time.Second); defer stop(); <-t.Done()
	ok := errors.Is(c.Err(), context.Canceled) && errors.Is(t.Err(), context.DeadlineExceeded)
	if !ok { fmt.Println("FAIL: Canceled and DeadlineExceeded must both propagate"); os.Exit(1) }
}
EOF
go run main.go
```

Needs a Go toolchain (1.21 or later) with no module downloads, since the program imports only the standard library.
