# ReDoS: catastrophic backtracking in regular expressions (2025-10-18)

import re, time

evil = re.compile(r'^(a+)+$')
for n in (20, 22, 24):
    s = 'a' * n + '!'
    t = time.perf_counter()
    try:
        evil.match(s)
    except Exception:
        pass
    print(n, round(time.perf_counter() - t, 3), 's')
# 20 ~0.01s  22 ~0.05s  24 ~0.2s  -> exponential
