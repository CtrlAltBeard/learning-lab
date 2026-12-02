# Networking 🌐

The ground floor of everything else in this repo — and the topic I'm
deliberately leveling up, because security people who don't understand
networking are just people with badges.

## Roadmap & progress

- [x] TCP/IP basics, the OSI/TCP-IP models as *organizing ideas*, not exams
- [x] DNS beyond "it resolves names": record types, dig, resolution chain
- [x] Common ports/protocols and how `ss`/`nmap` see them
- [ ] Subnetting without crying (CIDR fluency)
- [ ] Firewall rules (iptables/nftables) hands-on
- [ ] Packet capture basics with Wireshark/tcpdump
- [ ] VLANs and home-network segmentation

## Tools so far

- `dig +short`, `ping -c`, `ss -tulpn`, `nmap -sV`, `curl -I`
- Python's `socket` module for scripting the basics
- A DNS checker script (see [`../projects/README.md`](../projects/README.md))
  — now the standard pre-flight before blaming "the network".

## Lessons that stuck

- 90% of "the internet is down" is DNS. Check DNS first, always.
- Models (OSI etc.) matter only as vocabulary masks: they let you say
  "this is a layer-3 problem" instead of grunting.
- Listening ports are the map of a machine's attack surface — `ss -tulpn`
  is a security tool wearing casual clothes.
