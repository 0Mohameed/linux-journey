# TP2: Linux OS (file management and permissions)

## Commands covered
| Command | Role |
|---|---|
| `basename` / `dirname` | Last part / parent part of a path |
| `cat`, `head`, `tail` | Display a whole file, its first or last lines |
| `more`, `less` | Page through a file |
| `cp`, `mv`, `rm`, `rmdir` | Copy, move/rename, delete |
| `ln`, `ln -s` | Hard link, symbolic link |
| `chmod`, `umask` | Change permissions, default permission mask |

## Exercise 1: path and display commands
- `basename /etc/passwd` returns `passwd`, and `dirname /etc/passwd` returns `/etc`.
- `head /etc/passwd` without option shows **10 lines** (default).
- **more vs less**: `more` mainly goes forward and is limited. `less` can go backward (`b`, arrows), search (`/word`), and does not load the whole file first.

## Exercise 2: cp, mv, rm
- `cp notes.txt notes_copie.txt`: creates a copy, the original stays.
- `cp fichier1.txt licence/S3/SE` failed: Linux is **case-sensitive**, the real path is `licence/s3/se`.
- `cp -v`: verbose, prints each copy made (`'a' -> 'b'`).
- `cp -i`: asks before overwriting. `n` cancels, `y` overwrites.
- `cp fichier1.txt dossier_inexistant/` fails with "Not a directory". Check that the destination exists first (`ls -d dir` or `[ -d dir ]`).
- `mv` renames (same folder) or moves (other folder). `mv a b c dir` moves several files at once.
- `rm -i` asks confirmation for each file.
- `rm master/archive` fails ("Is a directory") and `rmdir` fails ("Directory not empty"). The right option is **`rm -r`** (recursive).

## Exercise 3: links
- `copie_cours` (hard link) and `cours.txt` share the **same inode (45042)**.
- The 2nd column of `ls -li` for `cours.txt` is **2**: the number of hard links to the inode.
- `raccourci` starts with **`l`** (symbolic link) and `ls -l` shows `-> cours.txt` after its name. Its size is 9 bytes (the length of the target name).
- After `rm cours.txt`: `head -n 2 copie_cours` still works, `head -n 2 raccourci` fails (broken link).
- **Difference**: a hard link is another name for the same data (same inode), so the data survives until the last name is removed. A symbolic link is a small file containing a path, so it breaks when the target is deleted.

## Exercise 4: permissions
- `ls -l`: `fic1.txt` is `-rw-r--r--` (file, owner rw, group r, others r), `rep1` is `drwxr-xr-x`, owner and group `Byterame`.
- Default `umask` is `0022`: files 666 - 022 = **644**, directories 777 - 022 = **755**.
- `chmod u-x rep1` then `cd rep1`: **Permission denied**. The `x` right on a directory is what allows entering it. Restored with `chmod u+x rep1`.
- `chmod 640 fic1.txt` gives `-rw-r-----`.
- Owner read, group read+execute, others none: `chmod 450` gives `-r--r-x---`.
- `r--r--r--`: `chmod 444`.
- `umask 077`: new file `-rw-------` (600), new directory `drwx------` (700). Restored with `umask 022`.
