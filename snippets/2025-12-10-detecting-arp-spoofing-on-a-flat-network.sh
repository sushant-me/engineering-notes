# Detecting ARP spoofing on a flat network (2025-12-10)

# watch for repeated gateway binding changes
sudo arpwatch -i eth0 -f /var/lib/arpwatch/arp.dat
arp -an | awk '$1=="? (192.168.1.1)" {print}'

# inspect ARP traffic live
sudo tcpdump -n -i eth0 arp | grep -i 'reply 192.168.1.1'
