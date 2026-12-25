# Linux Cheatsheet

Commands I want to remember, grouped by topic.

## Navigation (TP1)
```bash
pwd                      # current directory
cd ~ / cd .. / cd -      # home / parent / previous directory
ls                       # list files
ls -l                    # long format (type, rights, owner, size, date)
ls -a                    # include hidden files
ls -lh                   # human-readable sizes
ls -li                   # show inode numbers
tree                     # directory tree
date                     # current date and time
history                  # list of previous commands
```

## Create and remove directories
```bash
mkdir dir                # create a directory
mkdir -p a/b/c           # create nested directories
rmdir dir                # remove an EMPTY directory only
touch f                  # create an empty file
```

## Path commands (TP2)
```bash
basename /etc/passwd     # passwd
dirname /etc/passwd      # /etc
```

## Display files (TP2)
```bash
cat f                    # whole file
head f                   # first 10 lines (default)
head -n 3 f              # first 3 lines
tail -n 3 f              # last 3 lines
more f                   # page forward (Space, Enter, q)
less f                   # forward and backward (Space, b, arrows, /word, q)
```

## Copy, move, delete (TP2)
```bash
cp src dst               # copy (original stays)
cp -v src dst            # verbose: show each copy
cp -i src dst            # ask before overwriting (y / n)
mv old new               # rename (same folder) or move (other folder)
mv a b c dir/            # move several files at once
rm f                     # delete a file
rm -i f                  # ask before deleting
rm -r dir                # delete a directory and its content
```

## Links (TP2)
```bash
ln f hard                # hard link: same inode, data survives rm of the original
ln -s f soft             # symbolic link: stores a path, breaks if target is deleted
ls -li                   # same inode number = hard link; 2nd column = link count
```
A symbolic link starts with `l` in `ls -l` and shows `-> target`.

## Permissions (TP2)
```bash
ls -l                    # -rw-r--r--  = type, user, group, others
chmod 640 f              # u=rw g=r o=-
chmod 450 f              # u=r g=rx o=-
chmod 444 f              # r--r--r--
chmod u-x dir / u+x dir  # remove / add execute for the owner
umask                    # default mask (0022)
umask 077                # new files 600, new dirs 700
umask 022                # restore default
```

| Digit | Rights |
|---|---|
| 4 | read (r) |
| 2 | write (w) |
| 1 | execute (x) |

- Default `umask 022`: files 644, directories 755.


## Archives and compression (TP3)
```bash
tar -cvf a.tar dir       # create
tar -tvf a.tar           # list
tar -xvf a.tar           # extract
tar -czvf a.tar.gz dir   # create + gzip
tar -xzvf a.tar.gz       # extract a .tar.gz
gzip f                   # compress (replaces the file)
gunzip -k f.gz           # decompress, keep the .gz
```
| Option | Meaning |
|---|---|
| `-c` | create |
| `-x` | extract |
| `-t` | list |
| `-z` | gzip |
| `-f` | archive file name |
| `-v` | verbose |

## Users and groups (TP3)
```bash
sudo useradd -m -s /bin/bash user    # with home and bash
sudo passwd user
sudo usermod -s /bin/bash user       # change shell
sudo usermod -l new old              # rename login only
sudo usermod -g group user           # primary group
sudo usermod -L user / -U user       # lock / unlock
sudo userdel -r user                 # delete user and home
sudo groupadd g
sudo groupmod -n new old
sudo gpasswd -a user g               # add to group
sudo gpasswd -d user g               # remove from group
id user
```

## Processes (TP3)
```bash
cmd &                    # run in background
ps -p PID -o pid,comm    # PID and name
ps -C name -o pid=       # PIDs of a given name
kill PID                 # SIGTERM (polite stop)
kill -9 PID              # SIGKILL (force)
kill -0 PID              # test if the process exists
$?                       # exit code of the last command
```

## Shell scripting (TP3)
```bash
#!/bin/bash
if [ $# -eq 0 ]; then
    echo "Usage: $0 PID"
    exit 1
fi
VAR="$1"                 # no spaces around =
echo "Today: $(date)"    # command substitution
cmd > f                  # overwrite
cmd >> f                 # append
chmod +x script.sh && ./script.sh
```
- a space after `echo`, spaces inside `[ ... ]`, and `wc -l` uses the letter L.

  
## Redirections and pipes (TP4)
```bash
cmd > f                  # output to file (overwrite)
cmd >> f                 # append
cmd < f                  # input from file
cmd 2> err.txt           # errors to file
cmd > out.txt 2> err.txt # separate output and errors
cmd1 | cmd2              # pipe
```

## find and grep (TP4)
```bash
find . -type f / -type d         # files / directories
find /etc -type f -size +10k     # bigger than 10 KB
find . -name '*.txt'             # always quote the pattern
grep word f                      # search
grep -i word f                   # ignore case
grep -v word f                   # lines without it
grep -n word f                   # with line numbers
grep -c word f                   # count
grep '^Les' f / grep 'source$' f # start / end of line
```

## Text filters (TP4)
```bash
wc -l / -w / -c f        # lines / words / bytes
tr 'a-z' 'A-Z' < f       # upper case
cut -d ' ' -f 2 f        # field 2, space-separated
sort -r / -u / -n f      # reverse / unique / numeric
sort f | uniq -c         # count each value
sed 's/old/new/g'        # replace
```


## Package management (Lab 1)
```bash
sudo apt update                 # refresh the package list
sudo apt upgrade                # upgrade installed packages
apt search word                 # search
apt show pkg                    # details and dependencies (q to quit)
apt list --upgradable           # packages with a newer version
sudo apt install pkg            # install
sudo apt remove pkg             # remove, keep configuration
sudo apt purge pkg              # remove with configuration
sudo apt autoremove             # remove unused dependencies
dpkg -l | grep pkg              # is it installed? (ii = yes)
dpkg -L pkg                     # files installed by a package
dpkg -S /path/file              # package owning a file
dpkg -s pkg > /dev/null 2>&1    # test: exit code 0 if installed
hash -r                         # forget remembered command paths
```
Logs: `/var/log/apt/history.log`, `/var/log/dpkg.log`. Repositories: `/etc/apt/sources.list.d/`.



## Network basics (Lab 2)
```bash
hostname                        # machine name
ip -br addr                     # IP addresses (short)
ip route                        # routes, default gateway
ping -c 4 host                  # connectivity test
ping -c 1 -W 2 host             # one packet, 2 s timeout
cat /etc/resolv.conf            # DNS server
cat /etc/hosts                  # local names
nslookup name / dig +short name # DNS lookup
getent hosts name               # resolve like the system
ss -tuln                        # listening ports
python3 -m http.server 8080 &   # small web server
curl -I URL                     # HTTP headers only
curl -s URL | head -n 5         # silent, first lines
curl -o file URL                # download to a file
traceroute -m 8 host            # path to a host
```
Ports: SSH 22, HTTP 80, HTTPS 443, DNS 53. HTTP codes: 200 OK, 404 not found.
