**A bounded queue only bounds anything if the admission path refuses work — watch for memory that plateaus and rejections that actually appear.**

```bash
# resident memory of the worker while a load generator is running
pid=$(pgrep -f 'my-service' | head -1)
while :; do
  printf '%s %s KB\n' "$(date +%T)" "$(awk '/VmRSS/{print $2}' /proc/$pid/status)"
  sleep 5
done

# is the full-queue path returning a rejection, or blocking?
curl -s -o /dev/null -w '%{http_code}\n' -X POST http://localhost:8080/jobs -d '{}'
```

Confirmed when `VmRSS` plateaus and the service returns `503` with `Retry-After` under sustained overload, while latency stays bounded.

Failure looks like RSS climbing linearly with request rate, or `200` on every submission while latency grows without limit — both mean the queue is absorbing the overload instead of shedding it. Size the bound from Little's Law (`L = λ × W`): 500 req/s at 200 ms of work needs about 100 requests in flight.
