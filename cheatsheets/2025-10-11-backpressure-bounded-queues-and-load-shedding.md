Backpressure makes the limit explicit: a bounded queue refuses work at admission and tells the caller to retry, rather than accepting work that will time out anyway.

```python
from queue import Queue, Full
q = Queue(maxsize=1000)                     # Little's Law sizes this: L = lambda * W
def submit(job):
    try:
        q.put_nowait(job)
    except Full:
        raise ServiceUnavailable(retry_after=1)   # shed at admission, never block
```

| signal | meaning | caller action |
|---|---|---|
| `429 Too Many Requests` | rate limited | retry after `Retry-After` |
| `503 Service Unavailable` | overloaded or shedding | retry with jitter and a cap |

- Size the queue from service time: 500 rps at 200 ms is 100 requests in flight, so a queue of 1000 is roughly 10 s of latency if it fills; shed for latency-sensitive work and queue only work that can wait.

Gotcha: an unbounded queue turns overload into memory growth and unbounded latency, so the failure appears as an OOM kill instead of a timeout the caller can handle.
