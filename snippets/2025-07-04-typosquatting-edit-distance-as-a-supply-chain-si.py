# Typosquatting: edit distance as a supply-chain signal (2025-07-04)

import difflib

known = open("requirements.lock").read().split()
print(difflib.get_close_matches("reqeusts", known, n=3, cutoff=0.85))
# a hit means the candidate impersonates something you already depend on
