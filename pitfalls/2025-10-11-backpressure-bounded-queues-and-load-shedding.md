1. An unbounded queue in front of a slow dependency. Producers keep succeeding while consumers fall behind, so latency and memory both grow without limit. Symptom: heap growth, long GC pauses, and client timeouts that arrive after the caller's own deadline has already passed.

2. Blocking on a full queue. A synchronous `put()` makes the whole request path wait, so threads are consumed by work that will not start and the service stops answering anything, including health checks. Symptom: readiness probes failing while the queue is draining normally.

3. Retrying without a budget. A client that retries a `503` immediately multiplies load during the very outage that caused shedding. Symptom: admission counts rising while the success rate falls.

4. Shedding without telling the caller. Dropping work with no status and no `Retry-After` turns an overload signal into silent loss. Symptom: requests counted as successful upstream whose results never appear.

5. Sizing the queue by connection count instead of service time. Little's Law relates in-flight work to arrival rate times service time, and a queue sized without that number fills at traffic the service could have absorbed. Symptom: shedding at a load level previously sustained without difficulty.
