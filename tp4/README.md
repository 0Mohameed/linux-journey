# TP4: nano, redirections, find, grep and text filters

## Commands covered
| Command | Role |
|---|---|
| `nano` | Text editor in the terminal |
| `>`, `>>`, `<`, `2>` | Redirect output, append, input, errors |
| `find` | Search files by type, size or name |
| `grep` | Search text inside files |
| `wc`, `tr`, `cut`, `sort`, `uniq`, `sed` | Filter and transform text |
| `\|` | Pipe: send the output of a command to another |

## Exercise 1: nano
- `nano -l etudiants.txt` opens the editor with line numbers.
- `^O` then Enter saves, `^X` quits.
- `^K` cuts a line, `^U` pastes it, `^G` shows the help.
- Quitting with `^X` and answering `N` discards the changes, so `cat` shows the file unchanged.

## Exercise 2: redirections
- `ls ~ > liste_home.txt` prints nothing on screen: the output goes into the file.
- Running `ls ~/universite > liste_home.txt` afterwards **overwrites** the old content.
- `>` creates or overwrites a file, `>>` appends to the end.
- `cat < linux.txt` and `cat linux.txt` give the same result, but with `<` the shell opens the file and feeds it to `cat` on its standard input, while with an argument `cat` opens the file itself.
- `ls ./dossier_inexistant` prints the error on screen. With `2> erreur.txt` nothing is printed and the error is saved in the file.
- `ls ~ ./dossier_inexistant > sortie.txt 2> erreur2.txt`: nothing on screen. `sortie.txt` contains the listing of `~`, `erreur2.txt` contains the error. Standard output (1) and standard error (2) are two separate streams.
- `ls ~ ~/universite > sortie.txt 2> erreur2.txt`: nothing on screen. `sortie.txt` contains both listings (each preceded by its folder name), `erreur2.txt` is now **empty** because there was no error. Both files were overwritten.

| Symbol | Meaning |
|---|---|
| `>` | Redirect standard output (overwrite) |
| `>>` | Redirect standard output (append) |
| `<` | Take standard input from a file |
| `2>` | Redirect standard error |

## Exercise 3: find
- `find ~/universite -type d` lists directories, `-type f` lists regular files.
- `-size +10k` means bigger than 10 KB, `-type f` means regular files only. Errors are redirected (`2>`) because `/etc` contains folders we cannot read, and the "Permission denied" messages would hide the real results.

| Command (in `~/universite/master`) | Finds |
|---|---|
| `find . -name '*.txt'` | all names ending in `.txt` (`tp1`, `tp2`, `tp10`, `rapport`, `c`) |
| `find . -name 'tp?.txt'` | `tp1.txt`, `tp2.txt` (`?` is exactly one character) |
| `find . -name 'tp*'` | `tp1.txt`, `tp2.txt`, `tp10.txt` |
| `find . -name 'data[0-9].csv'` | `data1.csv`, `data2.csv` (one digit only) |
| `find . -name '[Rr]*'` | `rapport.txt`, `Rapport.doc` |

- `tp10.txt` does not match `tp?.txt` because `10` is two characters.
- `TP3.pdf` does not match `tp*` because the search is **case-sensitive** (`TP` is not `tp`).
- `find . -name *.txt` without quotes: the **shell** expands `*.txt` before `find` runs. If several `.txt` files exist in the current folder, `find` receives several names and fails ("paths must precede expression"). Quotes protect the wildcard so that `find` interprets it.

## Exercise 4: grep
1. `grep Linux linux.txt` shows the lines containing `Linux`. With `linux` in lowercase nothing is found because `grep` is case-sensitive. Option `-i` ignores case and also finds `LINUX`.
2. `-v` lines that do **not** match, `-n` with line numbers, `-c` only the count.
3. `^Les` lines starting with `Les`, `source$` lines ending with `source`, and `.` replaces any single character (`l.nux`).
4. `grep Sara etudiants.txt` shows the Sara lines, and `grep -c Taroudant etudiants.txt` gives **4** students from Taroudant.

## Exercise 5: filters
- `wc -l` counts lines, `-w` words, `-c` bytes.
- `ls /etc | wc -l` counts the entries in `/etc`. The pipe `|` sends the output of the left command to the input of the right one.
- `tr 'a-z' 'A-Z' < linux.txt > linux_maj.txt` converts to upper case. Accented letters (`é`) stay unchanged because the range `a-z` only covers unaccented letters. `linux.txt` is not modified: the result goes to another file.
- `cut -c 1-4` selects characters by position, `-d ' '` sets the delimiter, `-f 2` selects the field number. `cut -d ' ' -f 3` extracts the cities.
- `sort -r` sorts in reverse order, `sort -u` sorts and removes duplicates.
- `sort nombres.txt` sorts as text: `10`, `100`, `9`. `sort -n` sorts as numbers: `9`, `10`, `100`.
- `uniq villes.txt` removes only **adjacent** duplicates, so it gives 6 lines, not 3. `sort villes.txt | uniq -c` sorts first, then counts each city: `Agadir` 2, `Casablanca` 1, `Taroudant` 4.
- `echo 'Bonjour' | sed 's/Bonjour/Bonsoir/g'` prints `Bonsoir`: `sed` replaced the text (`g` = every occurrence on the line).
