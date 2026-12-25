# Lab 2: Network basics

Self-made practice lab to master the basic network commands on Ubuntu (WSL).

## Commands covered
| Command | Role |
|---|---|
| `hostname` | Show the machine name |
| `ip addr` / `ip -br addr` | Show IP addresses of interfaces |
| `ip route` | Show routes and the default gateway |
| `ping` | Test if a host answers |
| `nslookup` / `dig` | Resolve a name with the DNS |
| `getent hosts` | Resolve a name like the system does |
| `ss -tuln` | List listening TCP/UDP ports |
| `curl` | Make HTTP requests |
| `traceroute` | Show the routers on the way to a host |

## Exercise 1: machine identity
- `hostname` printed the machine name: `DESKTOP-380MC27`.
- `ip addr` shows two interfaces: `lo` (loopback) and `eth0` (main interface, state `UP`). `ip -br addr` gives the same information in a short table.
- The IP address of `eth0` is `172.25.56.179/20`.
- **`/20`** is the netmask in CIDR notation: the first 20 bits identify the network and the last 12 bits identify the machine. It equals `255.255.240.0`, so the network goes from `172.25.48.0` to `172.25.63.255` (the broadcast address).
- **`lo`** is the loopback interface, `127.0.0.1` (`localhost`): the machine talks to itself without using the network. Its state `UNKNOWN` is normal because it has no physical link.
- `ip route` shows `default via 172.25.48.1 dev eth0`: the **default gateway** is `172.25.48.1`. Traffic for anything outside the local network `172.25.48.0/20` goes through it. Under WSL it is the virtual router of Windows.
- `eth0` has a MAC address starting with `00:15:5d`, typical of a virtual Hyper-V network card, and an IPv6 link-local address (`fe80::...`).

## Exercise 2: test the connection
- `ping -c 4 127.0.0.1`: 4 packets sent, 4 received, 0% loss, average 0.046 ms. The packets never leave the machine.
- `ping -c 4 172.25.48.1` (the gateway): (à compléter: result of your ping).
- `ping -c 4 8.8.8.8`: 4 received, 0% loss, average 41.3 ms. The Internet connection works.
- `ping -c 4 google.com`: 4 received, 0% loss, average 47.2 ms. The name was resolved to `172.217.20.238`, so the DNS works.
- **`-c 4`** sends 4 packets and stops. Without it, `ping` runs until `Ctrl+C`.
- **`time=`** is the round-trip time of one packet, in milliseconds. The last line `rtt min/avg/max/mdev` summarizes it.
- **TTL** is decreased by 1 at each router: `ttl=64` locally (no router), `ttl=115` for remote hosts.
- If `8.8.8.8` answers but `google.com` does not, the **DNS** is the problem: the connection works, but names cannot be translated to IP addresses.
- Mistake made: `ping -c 4` without an address printed `Destination address required`.

## Exercise 3: names and DNS
- `/etc/resolv.conf` contains the DNS server to use: `nameserver 10.255.255.254`. This address is the DNS relay of WSL (it is also assigned to the `lo` interface). The file is generated automatically by WSL.
- `/etc/hosts` is a local table that maps names to IP addresses, read without using the network: `127.0.0.1 localhost`, `127.0.1.1 DESKTOP-380MC27` for the machine name, plus IPv6 entries.
- `sudo apt install -y dnsutils traceroute` selected `bind9-dnsutils` (`dnsutils` is a transitional package) and installed 7 packages.
- `nslookup google.com` asked the server `10.255.255.254#53` (port 53 is DNS) and returned `216.58.204.206` (IPv4) and `2a00:1450:4003:805::200e` (IPv6). `Non-authoritative answer` means the answer came from a cache, not from the domain's own server.
- `dig +short google.com` printed only the IPv4 address: `216.58.204.206`.
- Google has many servers, so the DNS can return a different address each time (`ping` showed `172.217.20.238`).
- `getent hosts localhost` printed `::1 localhost`: the name was resolved locally, not by the DNS server. (à compléter: result of `getent hosts DESKTOP-380MC27` and the `hosts:` line of `/etc/nsswitch.conf`.)

## Exercise 4: ports and connections
- `ss -tuln`: `-t` TCP, `-u` UDP, `-l` listening sockets only, `-n` numeric output. `Local Address:Port` is the address and port the machine listens on. `Peer Address:Port` is the remote side (`0.0.0.0:*` = no connection yet).
- Before the server, the listening ports were the WSL DNS relay (`10.255.255.254:53`, UDP and TCP) and a local service on port 323 (`127.0.0.1` and `::1`).
- `python3 -m http.server 8080 &` started a web server in the background. `ss -tuln | grep 8080` showed `tcp LISTEN ... 0.0.0.0:8080`: it listens on all interfaces.
- `curl -I http://localhost:8080` returned `HTTP/1.0 200 OK`, `Server: SimpleHTTP/0.6 Python/3.14.4`, `Content-type: text/html` and `Content-Length: 256`. The server also printed its own log line (`"HEAD / HTTP/1.1" 200`) in the terminal because it runs in the background of the same window.
- `kill 492` sent SIGTERM and the shell printed `[1]+ Terminated python3 -m http.server 8080`: the server is stopped and the port is free again.
- Usual ports: SSH 22, HTTP 80, HTTPS 443, DNS 53.
- Mistakes made: `echo$!` instead of `echo $!` (a space is needed after `echo`), `http:localhost` instead of `http://localhost`, and several commands pasted at once: `curl` ran before the server was listening (`Failed to connect`) and `kill 418` used the PID of the previous server (`No such process`). A background server needs a moment to start, and its PID changes every time.

## Exercise 5: HTTP with curl
- `curl -I https://example.com` printed only the headers: `HTTP/2 200`, `content-type: text/html; charset=utf-8`, `server: cloudflare`, `last-modified`, `allow: GET, HEAD`, `cf-cache-status: HIT`.
- `curl -s https://example.com | head -n 5`: (à compléter: first 5 lines of the page).
- `curl -o page.html https://example.com` saved the page in a file. `wc -c page.html`: (à compléter: size in bytes).
- `curl -I https://example.com/page-inexistante`: (à compléter: status code received).
- **`200`** means OK (the page was found and sent). **`404`** means Not Found (the server does not have this page).
- **`-I`** shows only the response headers, **`-s`** is silent mode (no progress bar), **`-o file`** writes the response into a file.
- Mistakes made: I typed `-I` instead of `-s` with `head`, forgot the URL after `-o`, and wrote `exemple.com` instead of `example.com`, so the download failed (`HTTP/2 stream 1 was not closed cleanly`) and `wc -c page.html` found no file.

## Exercise 6: path of the packets
- `traceroute -m 8 google.com` shows the routers crossed on the way to `216.58.206.14` (a Google server), with a limit of 8 hops.
- Each line is one **hop** (one router): its number, its name and IP address, then three round-trip times (three probes per hop).
- Hop 1 is the WSL gateway `172.25.48.1` (~1 ms), hop 2 is a private address `192.168.100.1` (my router, ~14.5 ms), hops 4 to 6 belong to my provider's network (`iam.net.ma`, 20 to 27 ms), and hop 8 is the Google server (~40.5 ms).
- Some lines show several names (hops 4 to 6): the three probes were answered by different routers, because traffic is spread over several devices.
- **`* * *`** (hop 7) means the router did not answer in time. Many routers filter these probes (firewall). It is not a failure: the packets went through, since hop 8 answers.
- How it works: `traceroute` sends packets with a TTL of 1, 2, 3... Each router decreases the TTL by 1, and when it reaches 0 the router sends back an error message, which reveals the router.

## Exercise 7: testreseau.sh
[testreseau.sh](../../scripts/testreseau.sh) tests three targets with `ping -c 1 -W 2`:

| Test | Output | Exit code |
|---|---|---|
| All targets answer | `OK` for `127.0.0.1`, `8.8.8.8`, `google.com` | 0 |
| An unknown target added (`inexistant.invalid`) | `inexistant.invalid : ECHEC` | 1 |

- `for` loops over the list of targets. A flag `ECHEC` starts at 0 and becomes 1 as soon as one ping fails, and `exit $ECHEC` returns it.
- `ping -c 1 -W 2` sends one packet and waits at most 2 seconds. The output is hidden because only the exit code matters.
- (à compléter: confirm both tests with your captures.)

## What I learned
- An **IP address** identifies a machine, the **gateway** is the router to the outside, the **DNS** translates names to IP addresses.
- `127.0.0.1` / `localhost` is the machine itself (interface `lo`).
- If an IP works but the name fails, the problem is the DNS.
- A **port** identifies a service: SSH 22, HTTP 80, HTTPS 443, DNS 53.
- `traceroute` reveals each router thanks to the TTL, and `* * *` is not always a failure.
- A background server needs a moment to start, and its PID changes at every launch.
