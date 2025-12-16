# Finding C2 with jitter analysis (2025-12-16)

import statistics as st

def jitter_score(times):
    gaps = [b - a for a, b in zip(times, times[1:])]
    if len(gaps) < 5:
        return 0.0
    mean = st.mean(gaps)
    return 1.0 - min(1.0, st.pstdev(gaps) / mean)   # ~1.0 == mechanical

# 60s +/- 0.5s -> ~0.99   (beacon)
# 60s +/- 45s  -> ~0.25   (human-ish)
