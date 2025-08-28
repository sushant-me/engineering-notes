# Clock skew breaks log correlation (2025-08-28)

chronyc tracking | grep -E 'Last offset|System time|RMS offset'
timedatectl show-timesync --all | grep -E 'ServerName|PollInterval|NTPMessage'
