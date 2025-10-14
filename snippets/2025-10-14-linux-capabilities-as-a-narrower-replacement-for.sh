# Linux capabilities as a narrower replacement for setuid-root (2025-10-14)

getcap -r / 2>/dev/null
grep -E 'Cap(Inh|Prm|Eff|Bnd)' /proc/self/status

# grant one capability instead of setuid-root
sudo setcap cap_net_raw+ep ./ping-wrapper
