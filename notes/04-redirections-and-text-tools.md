# Redirections, find, grep and Text Filters

| Command | What it does | Example |
|---|---|---|
| `>` | Send output to a file (overwrite) | `ls > list.txt` |
| `>>` | Append output to a file | `echo hi >> list.txt` |
| `<` | Read input from a file | `cat < list.txt` |
| `2>` | Send errors to a file | `ls nothing 2> err.txt` |
| `\|` | Pipe output to another command | `ls /etc \| wc -l` |
| `find -type` | Search by type (`f`, `d`) | `find . -type f` |
| `find -name` | Search by name (use quotes) | `find . -name '*.txt'` |
| `grep` | Search text in a file | `grep Linux linux.txt` |
| `grep -i / -v / -n / -c` | Ignore case / invert / numbers / count | `grep -c Sara etudiants.txt` |
| `wc -l / -w / -c` | Count lines / words / bytes | `wc -l linux.txt` |
| `tr` | Replace characters | `tr 'a-z' 'A-Z' < f` |
| `cut -d -f` | Extract a field | `cut -d ' ' -f 2 f` |
| `sort -n / -r / -u` | Sort numeric / reverse / unique | `sort -n nombres.txt` |
| `uniq -c` | Count adjacent duplicates | `sort f \| uniq -c` |
| `sed 's/a/b/g'` | Replace text | `echo hi \| sed 's/hi/yo/g'` |

## Key ideas

- A command has three streams: input (0), output (1) and errors (2).
- `uniq` only removes adjacent duplicates: use `sort` first.
- Quote wildcards in `find -name`, otherwise the shell expands them first.
- `grep` and `find -name` are case-sensitive.
