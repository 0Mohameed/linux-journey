# Network Basics

| Command | What it does | Example |
|---|---|---|
| `hostname` | Show the machine name | `hostname` |
| `ip addr` | Show IP addresses of interfaces | `ip -br addr` |
| `ip route` | Show routes and the default gateway | `ip route` |
| `ping` | Test if a host answers | `ping -c 4 8.8.8.8` |
| `nslookup` / `dig` | Resolve a name with the DNS | `dig +short google.com` |
| `getent hosts` | Resolve a name like the system does | `getent hosts localhost` |
| `ss -tuln` | List listening TCP/UDP ports | `ss -tuln` |
| `curl -I` | Show the HTTP headers of a site | `curl -I https://example.com` |
| `curl -s` | Silent mode (no progress bar) | `curl -s URL \| head -n 5` |
| `curl -o` | Download into a file | `curl -o page.html URL` |
| `traceroute` | Show the path to a host | `traceroute google.com` |

## Key ideas

- An **IP address** identifies a machine, the **gateway** is the router to the outside, the **DNS** translates names to IP addresses.
- `127.0.0.1` / `localhost` is the machine itself (interface `lo`).
- `/20` or `/24` after an address is the netmask (CIDR): the number of bits that identify the network.
- If the IP works but the name fails, the problem is the DNS. If both fail, the problem is the connection or the gateway.
- A **port** identifies a service on a machine: SSH 22, HTTP 80, HTTPS 443, DNS 53.
- HTTP codes: 200 OK, 301 redirect, 404 not found, 500 server error.
- `traceroute` uses the TTL to discover each router. `* * *` means the router did not answer, not necessarily a failure.
- Useful files: `/etc/resolv.conf` (DNS server), `/etc/hosts` (local names).
