# Lab 1: Package management (apt and dpkg)

Self-made practice lab to master `apt` and `dpkg`.

## Commands covered
| Command | Role |
|---|---|
| `apt update` | Refresh the package lists |
| `apt upgrade` | Install newer versions of installed packages |
| `apt search` / `apt show` | Search a package / show its details |
| `apt install` | Install a package |
| `apt remove` | Remove the program, keep the configuration |
| `apt purge` | Remove the program and its configuration |
| `apt autoremove` | Remove unused dependencies |
| `dpkg -l` / `-L` / `-S` / `-s` | List packages / files of a package / owner of a file / status |

## Exercise 1: update and search
- `sudo apt update` downloads the package lists from the repositories. It installs nothing: it printed `240 packages can be upgraded`. A second run only showed `Hit:` lines, meaning nothing new.
- `apt search cowsay` found 4 packages: `cowsay`, `cowsay-off`, `presentty`, `xcowsay`.
- `apt show cowsay`: version `3.03+dfsg2-8build1`, download size 18.1 kB, installed size 89.1 kB, depends on `libtext-charwidth-perl` and `perl:any`.
- `apt list --upgradable | head` lists installed packages with a newer version available, in the format `name/repo new_version arch [upgradable from: old_version]`.
- **`update` vs `upgrade`**: `update` refreshes the list of available packages. `upgrade` installs the newer versions of installed packages.

## Exercise 2: install and inspect
- `which cowsay` printed nothing before the install. After `sudo apt install cowsay` it prints `/usr/games/cowsay`.
- The install summary: `Installing: 1`, download 18.1 kB, 89.1 kB of disk space. Its dependencies were already installed, and the suggested packages (`filters`, `cowsay-off`) were not.
- `cowsay "Hello Linux"` draws a cow saying the text.
- `dpkg -L cowsay | head` lists the files installed by the package: `/usr/games/cowsay` and the cow models in `/usr/share/cowsay/cows/`.
- `dpkg -S /usr/bin/ls` finds the package that owns a file (the reverse of `-L`): (à compléter: the package shown on your screen).
- `dpkg -l | grep cowsay` shows `ii`: first `i` = desired state "install", second `i` = current state "installed".
- `dpkg -s cowsay | head -n 5` shows the status, priority, section and installed size.

## Exercise 3: remove cleanly
- `sudo apt remove cowsay` removes the program (89.1 kB freed). `cowsay test` then printed `No such file or directory` because bash remembered the old path (`hash -r` gives `command not found`).
- `dpkg -l | grep cowsay` printed nothing.
- `sudo apt purge cowsay` said `not installed, so not removed`: cowsay has no configuration file, so `remove` already deleted everything.
- `sudo apt autoremove` removed nothing: the dependencies of cowsay are used by other packages.
- **remove vs purge vs autoremove**: `remove` deletes the program and keeps the configuration, `purge` deletes both, `autoremove` deletes unused automatic dependencies.

### Going further: nginx
- `sudo apt install -y nginx` installed 2 packages: `nginx` and `nginx-common`.
- After `sudo apt remove nginx`, only `ii nginx-common` remained in `dpkg -l`, and `/etc/nginx` still existed: the configuration files belong to `nginx-common`, not to `nginx`.
- `sudo apt purge nginx` did nothing (`nginx` was already removed).
- Later, `sudo apt autoremove` removed `nginx-common` (234 kB freed). State of `/etc/nginx` afterwards: (à compléter after `ls /etc/nginx`).

## Exercise 4: history and repositories
- `/var/log/apt/history.log` records each apt command with its start/end date, the command line, who requested it (`Byterame (1001)`) and the packages changed (`Remove: nginx:amd64 ...`).
- `/var/log/dpkg.log` records every package state change (`half-installed`, `not-installed`, `installed`). Using `grep " install "` keeps only the real installations.
- `/etc/apt/sources.list.d/ubuntu.sources` defines the repositories: `URIs` (server), `Suites` (`resolute`, `-updates`, `-backports`, `-security`), `Components` (`main universe restricted multiverse`) and `Signed-By` (the GPG key).
- A **repository** is a server of signed packages. It is safer than downloading a program from a random site because packages are signed and checked by the distribution, security fixes are provided, and apt manages dependencies and history.

## Exercise 5: installer.sh
[installer.sh](../../scripts/installer.sh) takes a package name:

| Test | Output | Exit code |
|---|---|---|
| No argument | `Usage : ./installer.sh NOM_DU_PAQUET` | 1 |
| `tree` (already installed) | `Le paquet tree est déjà installé` | 2 |
| `cowsay` (not installed) | installs it, then `Paquet cowsay installé` | 0 |
| `cowsay` again | `Le paquet cowsay est déjà installé` | 2 |

- The test is `dpkg -s package > /dev/null 2>&1`: exit code 0 means installed. The output is hidden because only the exit code matters.
- The second run with `cowsay` gives 2 because the package is now installed, so nothing is reinstalled.

## Exercise 6: cleanup
- `sudo apt purge cowsay` removed the package with its configuration (`cowsay*`).
- `sudo apt autoremove` removed `nginx-common`, a dependency left over from nginx.
- `dpkg -l | grep cowsay` prints nothing: no trace of the package remains.

## What I learned
- `apt` talks to repositories, `dpkg` works on the installed packages.
- `update` refreshes the list, `upgrade` installs.
- `remove` keeps the configuration, `purge` deletes it, `autoremove` cleans unused dependencies.
- A configuration folder can belong to a different package than the program (`nginx-common`).
- Exit code 0 from `dpkg -s` means installed, which makes it easy to use in a script.
