# Volatility 3: pslist versus psscan for hidden processes (2025-07-25)

vol -f memory.raw windows.psscan > scan.txt
vol -f memory.raw windows.pslist  > ps.txt
# a PID in scan.txt but absent from ps.txt deserves a look
