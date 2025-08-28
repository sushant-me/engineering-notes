**Correlation is arithmetic on timestamps, so a host whose clock is offset by seconds or minutes writes records that sort outside the window they belong to.**

```bash
chronyc tracking | awk -F': *' '/System time|Last offset|RMS offset|Leap status/{print $1": "$2}'
timedatectl show-timesync --all 2>/dev/null | grep -E 'ServerName|NTPMessage|PollInterval'
```

The output that confirms it: `Leap status : Normal` together with a `System time` offset in the microsecond to low-millisecond range shows the host is disciplined by NTP and its timestamps can be joined against another host's.

What failure looks like: `Leap status : Not synchronised`, an offset measured in seconds, or `506 Cannot talk to daemon` from chronyc, each of which means every timestamp from that host needs correcting before it is correlated.
