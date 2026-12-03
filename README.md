# macclean

A command-line tool that frees up disk space on macOS by removing junk and duplicate files.

## Install

```bash
git clone https://github.com/mnshchtri/macclean.git
cd macclean && ./install.sh
```

This links `macclean` into `~/.local/bin`. Requires macOS; uses only built-in tools (bash, find, du, shasum).

## Usage

```bash
macclean status              # disk usage and biggest folders
macclean scan                # what can be cleaned and how much space it frees (deletes nothing)
macclean clean               # clean, asking before each category
macclean clean -y --only sound,caches
macclean clean --projects --age 60
macclean dupes --trash       # move duplicate files to the Trash (oldest copy kept)
macclean list                # all categories
macclean --help              # full help; `macclean help <command>` for details
```

## What it cleans

| Category | What |
|---|---|
| `trash` | Empties the Trash |
| `sound` | Leftover GarageBand/Logic sound-library installer `.pkg` files (often 20 GB+) |
| `caches` | `~/Library/Caches` |
| `logs` | User logs and crash reports |
| `installers` | `.dmg`/`.pkg`/`.iso` in Downloads older than `--age` days (moved to Trash) |
| `brew`, `npm`, `pip`, `go`, `cargo`, `gradle` | Package-manager caches |
| `xcode` | DerivedData, device support files, unavailable simulators |
| `docker` | Build cache and untagged images (volumes and containers are kept) |
| `projects` | *Opt-in.* `node_modules`, Rust `target/`, `.next`, `__pycache__` in projects idle for `--age` days |

## Safety

- `scan` and `clean -n` never delete anything; `clean` asks before every category unless `-y`.
- Never touches documents, the Photos library, Xcode archives, or Docker volumes/containers.
- Old installers and duplicates are moved to the Trash, not deleted.

## Configuration

Edit the top of `macclean` to change which folders are searched:

- `PROJECT_DIRS` — where `--projects` looks for build output
- `DUP_DIRS` — default folders for `dupes`
