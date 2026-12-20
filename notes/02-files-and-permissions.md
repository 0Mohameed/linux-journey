# Files, Links and Permissions

## Display commands

| Command | What it does | Example |
|---|---|---|
| `basename` | Show the last part of a path | `basename /etc/passwd` |
| `dirname` | Show the parent part of a path | `dirname /etc/passwd` |
| `cat` | Display a whole file | `cat /etc/hostname` |
| `head` | Show the first lines (10 by default) | `head -n 3 /etc/passwd` |
| `tail` | Show the last lines | `tail -n 3 /etc/passwd` |
| `more` | Page through a file (forward only) | `more /var/log/dpkg.log` |
| `less` | Page through a file (forward and backward) | `less /var/log/dpkg.log` |

## Copy, move, delete

| Command | What it does | Example |
|---|---|---|
| `cp` | Copy a file | `cp notes.txt copy.txt` |
| `cp -v` | Copy and show each file copied | `cp -v a.txt dir/` |
| `cp -i` | Ask before overwriting | `cp -i a.txt b.txt` |
| `mv` | Rename or move a file | `mv old.txt new.txt` |
| `rm` | Delete a file | `rm a.txt` |
| `rm -i` | Ask before deleting | `rm -i a.txt` |
| `rm -r` | Delete a folder and its content | `rm -r archive` |

## Links

| Command | What it does | Example |
|---|---|---|
| `ln` | Create a hard link (same inode) | `ln cours.txt copie_cours` |
| `ln -s` | Create a symbolic link (a shortcut to a path) | `ln -s cours.txt raccourci` |
| `ls -li` | Show inode numbers and link count | `ls -li` |

## Permissions

| Command | What it does | Example |
|---|---|---|
| `ls -l` | Show type, rights, owner and group | `ls -l` |
| `chmod` | Change rights (number or letters) | `chmod 640 file.txt` |
| `chmod u+x` | Add execute for the owner | `chmod u+x rep1` |
| `umask` | Show or set the default permission mask | `umask 022` |

## Key ideas

- Linux is **case-sensitive**: `S3` and `s3` are different folders.
- A **symbolic link** only stores a path. If you delete the target, the link is broken.
- Rights are read as three groups: owner, group, others (`rw-r--r--` = 644).
- `r` = 4, `w` = 2, `x` = 1, so `640` means owner `rw-`, group `r--`, others `---`.
- On a folder, `x` means permission to enter it with `cd`.
- With `umask 022`, new files get 644 and new folders get 755.
