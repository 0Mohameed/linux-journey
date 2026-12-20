# Archiving, Users, Groups and Processes

## Archives

| Command | What it does | Example |
|---|---|---|
| `tar -cvf` | Create an archive | `tar -cvf a.tar dir` |
| `tar -tvf` | List an archive | `tar -tvf a.tar` |
| `tar -xvf` | Extract an archive | `tar -xvf a.tar` |
| `tar -czvf` | Create and compress | `tar -czvf a.tar.gz dir` |
| `gzip` | Compress (replaces the file) | `gzip a.tar` |
| `gunzip -k` | Decompress and keep the `.gz` | `gunzip -k a.tar.gz` |

## Users and groups

| Command | What it does | Example |
|---|---|---|
| `useradd -m -s` | Create a user with home and shell | `sudo useradd -m -s /bin/bash youssef` |
| `passwd` | Set a password | `sudo passwd youssef` |
| `usermod -l` | Rename the login | `sudo usermod -l sara2 sara` |
| `usermod -L / -U` | Lock / unlock | `sudo usermod -L youssef` |
| `usermod -g` | Set primary group | `sudo usermod -g projet sara2` |
| `groupadd` | Create a group | `sudo groupadd projet` |
| `gpasswd -a / -d` | Add / remove a member | `sudo gpasswd -a sara2 projet` |
| `groupmod -n` | Rename a group | `sudo groupmod -n new old` |
| `userdel -r` | Delete a user and home | `sudo userdel -r name` |

## Processes

| Command | What it does | Example |
|---|---|---|
| `cmd &` | Run in the background | `yes > /dev/null &` |
| `ps -p` | Show one process | `ps -p 873 -o pid,comm` |
| `kill` | Ask a process to stop | `kill 873` |
| `kill -9` | Force the stop | `kill -9 873` |

## Key ideas

- A user is identified by its **UID**, not by its name.
- `-m` is what creates the home directory with `useradd`.
- `>` overwrites a file, `>>` appends to it.
- A script returns an exit code with `exit N`; read it with `$?` right after the command.
- Never kill a PID without checking it exists: it may be reused by another process.
