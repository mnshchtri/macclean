# macclean

An interactive command-line tool that frees up disk space on macOS by removing junk, caches and duplicate files.

- **Live scanning**: every category is measured in parallel, with a checklist that fills in as results arrive.
- **Interactive checklists**: tick what to remove with the arrow keys and space, with size bars and a running total.
- **Progress display** while cleaning, then a summary of the space freed.
- **Finds large files and duplicates**, and lets you pick which ones go to the Trash.
- **Scheduled cleanups**: weekly or monthly in the background, with a macOS notification.
- **History**: how much space it has freed over time.

A single bash file with no dependencies. It runs with the bash that ships with macOS.

## Install

```bash
git clone https://github.com/mnshchtri/macclean.git ~/projects/macclean
~/projects/macclean/install.sh
```

This links `macclean` into `~/.local/bin`. For tab completion, add to `~/.zshrc`:

```bash
eval "$(macclean completion zsh)"
```

## Usage

```bash
macclean scan                      # measure what can be cleaned (deletes nothing)
macclean clean                     # pick what to remove in a checklist, then clean
macclean clean -n                  # rehearse: same flow, nothing deleted
macclean clean -y --only sound     # no questions, just this category
macclean big --trash               # pick large files to move to the Trash
macclean dupes --trash             # pick duplicate copies to move to the Trash
macclean status                    # disk usage, biggest folders, tips
macclean history                   # space freed so far
macclean schedule on --weekly      # clean automatically every Sunday at 11:00
macclean --help                    # all commands; `macclean help <command>` for details
```

Checklist keys: `↑`/`↓` (or `j`/`k`) to move, `space` to toggle, `a` to select all, `n` to select none, `Enter` to confirm, `q` to cancel.
You're asked once more before anything is deleted.

## What it cleans

Items marked **●** are ticked by default. Items marked **○** are opt-in: tick them in the checklist, or use `--only` or `--projects`.

| | Category | What |
|---|---|---|
| ● | `trash` | Empties the Trash |
| ● | `sound` | Leftover GarageBand/Logic sound-library installer `.pkg` files (often 20 GB+) |
| ● | `caches` | `~/Library/Caches` |
| ● | `appcache` | Chrome, Brave, Discord, VS Code and other Electron app caches |
| ● | `logs` | User logs and crash reports |
| ● | `mail` | Copies Mail saved when you opened attachments |
| ● | `installers` | `.dmg`/`.pkg`/`.iso` in Downloads older than `--age` days (moved to the Trash) |
| ● | `brew`, `node`, `pip`, `go`, `cargo`, `gradle` | Package-manager caches (npm, yarn, pnpm and bun count as `node`) |
| ● | `xcode` | DerivedData, device support files, simulator caches, unavailable simulators |
| ● | `docker` | Build cache and untagged images (volumes and containers are kept) |
| ○ | `projects` | `node_modules`, Rust `target/`, `.next`, `__pycache__` in projects idle for `--age` days |
| ○ | `downloads` | Anything in Downloads untouched for `--age` days (moved to the Trash) |
| ○ | `screenshots` | Screenshots and recordings older than `--age` days (moved to the Trash) |

## Safety

- `scan` and `--dry-run` never delete anything. `clean` shows a checklist and asks before it deletes anything, unless you pass `-y`.
- Never touches your documents, Photos library, Xcode archives, or Docker volumes and containers.
- Large files, duplicates, old downloads and screenshots are moved to the Trash, not deleted.
- Scheduled cleanups only clean safe, rebuildable categories: `sound logs brew node pip xcode docker`.

## Configuration

Put your own settings in `~/.config/macclean/config` (a bash file). For example:

```bash
PROJECT_DIRS=("$HOME/projects" "$HOME/clients")
DUP_DIRS=("$HOME/Downloads" "$HOME/Desktop")
SCHEDULE_CATS="sound,logs,brew,node,xcode,docker"
```

The settings you can change (defaults are at the top of `macclean`):

- `PROJECT_DIRS`: where to look for project build output
- `DUP_DIRS`: the default folders for `dupes`
- `SCHEDULE_CATS`: what scheduled cleanups remove

History and the schedule's log are kept in `~/.local/state/macclean/`.
