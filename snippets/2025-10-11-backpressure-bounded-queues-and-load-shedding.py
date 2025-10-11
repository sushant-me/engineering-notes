# Backpressure: bounded queues and load shedding (2025-10-11)

from queue import Queue, Full

q = Queue(maxsize=1000)          # bounded on purpose

def submit(job):
    try:
        q.put_nowait(job)
    except Full:
        raise ServiceUnavailable("queue full")   # shed, do not block
