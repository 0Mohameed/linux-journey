# Package Management (apt and dpkg)

| Command | What it does | Example |
|---|---|---|
| `apt update` | Refresh the package list | `sudo apt update` |
| `apt upgrade` | Install newer versions of installed packages | `sudo apt upgrade` |
| `apt search` | Search a package | `apt search cowsay` |
| `apt show` | Show package details and dependencies | `apt show cowsay` |
| `apt install` | Install a package | `sudo apt install cowsay` |
| `apt remove` | Remove the program, keep its configuration | `sudo apt remove cowsay` |
| `apt purge` | Remove the program and its configuration | `sudo apt purge cowsay` |
| `apt autoremove` | Remove unused dependencies | `sudo apt autoremove` |
| `dpkg -l` | List installed packages | `dpkg -l \| grep cowsay` |
| `dpkg -L` | List the files of a package | `dpkg -L cowsay` |
| `dpkg -S` | Find which package owns a file | `dpkg -S /usr/bin/ls` |
| `dpkg -s` | Show the status of a package | `dpkg -s cowsay` |

## Key ideas

- A **package** is software plus its metadata; `apt` resolves **dependencies** automatically.
- Packages come from **repositories**: signed servers listed in `/etc/apt/sources.list.d/`.
- `update` only refreshes the list. `upgrade` is what installs new versions.
- `ii` = installed, `rc` = removed but configuration kept.
- A configuration folder can belong to another package than the program (`nginx-common` owns `/etc/nginx`).
- History: `/var/log/apt/history.log` and `/var/log/dpkg.log`.
- `dpkg -s pkg > /dev/null 2>&1` returns exit code 0 if the package is installed.
