**Rebinding is a TOCTOU because the name is resolved twice: the address that passed validation is not necessarily the address the connection is made to, so the guard must pin and connect to the validated IP.**

```python
python3 - <<'PY'
import ipaddress
check, use = "93.184.216.34", "127.0.0.1"     # two answers for one hostname
for label, ip in (("check", check), ("use", use)):
    a = ipaddress.ip_address(ip)
    print(label, ip, "is_global=", a.is_global, "is_loopback=", a.is_loopback)
print("second answer would be refused if re-validated:", ipaddress.ip_address(use).is_global)
PY
```
The check row prints `is_global= True` and the use row prints `127.0.0.1 is_global= False is_loopback= True` with a final `False`, so one hostname produced a routable and a loopback address and only the second re-validation would have caught it.
Failure looks like a fetcher that validates the first resolution and then hands the hostname to `connect()` or to a new `urllib` call, which re-resolves and reaches loopback, RFC1918, link-local or `169.254.169.254` with the check already passed.
