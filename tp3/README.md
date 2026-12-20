# TP3: Archiving, users and groups, scripts, processes

## Commands covered
| Command | Role |
|---|---|
| `tar`, `gzip`, `gunzip` | Archive and compress |
| `useradd`, `passwd`, `usermod`, `userdel` | Manage user accounts |
| `groupadd`, `groupmod`, `gpasswd` | Manage groups |
| `ps`, `kill`, `&` | Inspect and stop processes |
| `wc`, `head`, `tail`, `cut` | Process text in scripts |

## Exercise 1: archiving and compression
1. `tar -cvf universite.tar universite` creates the archive.
2. `tar -tvf universite.tar` lists it without extracting.
3. `mkdir restauration && cd ~/restauration` then `tar -xvf ~/universite.tar` restores it. `tree` shows 7 directories and 17 files.
4. `gzip universite.tar` replaces the `.tar` by `universite.tar.gz`. `gunzip -k` decompresses and **keeps** the `.gz`.
5. `tar -czvf universite.tar.gz universite` creates and compresses in one command. `tar -xzvf` extracts it.

| Option | Meaning |
|---|---|
| `-c` | Create an archive |
| `-x` | Extract an archive |
| `-t` | List the contents |
| `-z` | Compress/decompress with gzip |
| `-f` | Archive file name |
| `-v` | Verbose output |

What I observed:
- The `.tar` was 20K and the `.tar.gz` only 854 bytes: the files are almost all empty, so the archive is mostly blocks of zeros, which gzip compresses very well.
- tar stores a symbolic link as a link: `raccourci -> cours.txt` stays broken after restoring, because `cours.txt` was not in the archive.
- Cleanup: `rm -r ~/restauration ~/restauration2 ~/universite.tar.gz`.

## Exercise 2: users and groups
```bash
sudo useradd sara
sudo useradd -m -s /bin/bash youssef
```
| | `sara` | `youssef` |
|---|---|---|
| Home in `/home` | none | `/home/youssef` |
| Shell | `/bin/sh` (default) | `/bin/bash` |

`useradd` without `-m` only creates the account, not the home directory.

| Task | Command |
|---|---|
| Set a password | `sudo passwd sara` |
| Change shell | `sudo usermod -s /bin/bash sara` |
| Rename login | `sudo usermod -l sara2 sara` |
| Lock / unlock | `sudo usermod -L youssef` / `-U` |
| Create group | `sudo groupadd projet` |
| Add to group | `sudo gpasswd -a sara2 projet` |
| Remove from group | `sudo gpasswd -d youssef projet` |
| Rename group | `sudo groupmod -n projet_se projet` |
| Primary group | `sudo usermod -g projet_se sara2` |

What I observed:
- `usermod -l` only changes the **login name**. UID, GID, group name and home directory stayed the same (`id sara2` still showed `gid=1002(sara)`), because the system identifies a user by UID, not by name.
- `-L` puts a `!` before the password hash in `/etc/shadow`, `-U` removes it.
- `usermod -g` sets the primary group, `-G` sets secondary groups.

## Exercise 3: scripts
- [passwd.sh](../scripts/passwd.sh): line count, first 5 lines, last 3 lines and first 3 usernames of `/etc/passwd`, using `wc -l`, `head`, `tail` and `cut -d: -f1`.
- [rapport.sh](../scripts/rapport.sh): writes date, current directory and file count to `rapport.txt` (`>` overwrites, `>>` appends), then displays it with `cat`.

Errors I hit and fixed:
- `echo"text"` instead of `echo "text"`: bash reads `echo5` as a command name.
- `wc -1` (digit one) instead of `wc -l` (letter L).

## Exercise 4: processes
- `yes > /dev/null &` runs a never-ending command in the **background** (`&`).
- `ps -C yes -o pid=` shows its PID, `ps -p PID -o pid,comm` shows PID and name. `PID` must be replaced by the real number.
- `kill PID` sends SIGTERM (polite stop). After it, `ps -p PID` shows only the header. `kill -9 PID` (SIGKILL) forces the stop.
- [arreter.sh](../scripts/arreter.sh) takes a PID and behaves like this:

| Case | Output | Exit code |
|---|---|---|
| No argument | Usage message | 1 |
| PID does not exist | `Le processus ... n'existe pas` | 2 |
| Valid PID | PID, name, `kill`, confirmation | 0 |
