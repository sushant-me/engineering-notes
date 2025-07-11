# Minimizing a crashing input with afl-tmin (2025-07-11)

afl-tmin -i crashes/id:000000 -o crash.min -- ./parse_fuzz @@
./parse_fuzz crash.min     # still crashes, with the same stack
