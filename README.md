
# 🐧 Linux Learning Journey

I'm a Computer Science student at Ibn Zohr University learning Linux step by step.
This repo is where I document what I learn: notes, commands, and shell scripts.


## 📚 What's inside

- `notes/`: my notes on each topic
- `scripts/`: small shell scripts I write while practicing
- `labs/` : practice exercises I wrote myself
- `cheatsheet.md`: commands I want to remember


## ⚡ Quick Reference

The commands I use most. Full list in [cheatsheet.md](cheatsheet.md).

| Topic | Commands |
|---|---|
| Navigation | `pwd` `cd` `ls -la` `tree` |
| Files | `cp -i` `mv` `rm -r` `touch` `mkdir -p` |
| Links | `ln` `ln -s` `ls -li` |
| Permissions | `chmod 640 f` `umask` |
| Redirections | `>` `>>` `<` `2>` `\|` |
| Search | `find . -name '*.txt'` `grep -i -n word f` |
| Text filters | `wc -l` `cut -d ' ' -f 2` `sort -n` `uniq -c` `sed 's/a/b/g'` |
| Archives | `tar -czvf a.tar.gz dir` `tar -xzvf a.tar.gz` |
| Users | `useradd -m -s /bin/bash` `usermod` `gpasswd -a` |
| Processes | `cmd &` `ps -p PID` `kill PID` |
| Packages | `apt update` `apt install` `apt purge` `dpkg -l` |
| Network | `ip -br addr` `ping -c 4` `dig +short` `ss -tuln` `curl -I` |


## 🗺️ Roadmap

- [x] Set up Linux (VM or dual boot)
- [x] Basic commands (`ls`, `cd`, `cp`, `mv`, `rm`)
- [x] File permissions (`chmod`, `umask`)
- [x] Package management (`apt`, `dpkg`)
- [x] Users and groups
- [x] Processes (`ps`, `kill`)
- [ ] Services (`systemctl`)
- [x] Shell scripting (bash)
- [x] Networking basics


## 📚 TPs

- [TP1](tp1/): navigation, ls, date, history, rmdir
- [TP2](tp2/): file management, links and permissions
- [TP3](tp3/): archiving, users and groups, scripts, processes
- [TP4](tp4/): nano, redirections, find, grep, text filters


## 🧪 Labs

Practice exercises I wrote myself to master topics not covered in class.

- [Lab 1](labs/lab1-package-management/): package management (apt, dpkg)
- [Lab 2](labs/lab2-network-basics/): network basics (ip, ping, DNS, ports, curl, traceroute)


## 📝 Log

| Date | What I learned |
|------|----------------|
| 2026-12-17 | Started this repo |
| 2026-12-17 | TP1: navigation, ls, date, history, rmdir |
| 2026-12-18 | TP2: file permissions, cp, mv, rm, links, chmod, umask |
| 2026-12-20 | TP3: tar, gzip, users and groups, bash scripts, ps, kill |
| 2026-12-20 | TP4: nano, redirections, find, grep, wc, cut, sort, sed |
| 2026-12-21 | Lab 1: apt, dpkg, install, remove, purge, installer.sh |
| 2026-12-25 | Lab 2: ip, ping, dig, ss, curl, traceroute, testreseau.sh |

## 🛠️ Tools
Linux · Bash · Git
