# flines

`flines` is a small command-line utility that finds lines longer than a chosen
character limit in a file or recursively in a directory.

## Requirements

- Python 3.9+
- Bash for the installer (Fedora and other Linux distributions)

No third-party Python packages are required.

## Install

```bash
chmod +x install.sh
./install.sh
```

The default destination is `/usr/local/bin`, so use `sudo ./install.sh` if your
account cannot write there.

For a per-user install:

```bash
./install.sh --user
# Ensure ~/.local/bin is on PATH:
export PATH="$HOME/.local/bin:$PATH"
```

Or choose a custom prefix:

```bash
./install.sh --prefix "$HOME/.local"
```

## Usage

```bash
flines -n 10 src/userprog/
flines --number 80 src/main.c
```

The directory search is recursive and files are processed in sorted order.
Only lines longer than the limit are printed. Each matching line shows its
1-based line number and character count. The portion after the limit is red;
file headings are bold.

Color is automatic when writing to a terminal. Override it with:

```bash
flines -n 10 --color always src/
flines -n 10 --color never src/
```

`NO_COLOR` disables automatic color. Use `--color always` to override it.

Character counts are Unicode code points as measured by Python's `len()`.
Line-ending characters are excluded. Files are read as UTF-8; undecodable bytes
are replaced for display. Symbolic links are not followed when walking a
directory. Unreadable files are reported to standard error.

## Uninstall

```bash
./uninstall.sh
# or:
./uninstall.sh --user
```

## Exit status

- `0`: scan completed
- `1`: one or more files could not be read
- `2`: invalid arguments or target path
