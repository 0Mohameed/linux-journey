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
