# Volatility 3 malfind: pages that should not be executable (2025-07-27)

vol -f memory.raw windows.malfind --pid 4321
vol -f memory.raw windows.malfind | grep -B1 -A4 PAGE_EXECUTE_READWRITE
