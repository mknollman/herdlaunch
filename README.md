# herdlaunch

Omarchy menu picker that launches [Herdr](https://herdr.dev) rooted in the
right project directory. Search `herdlaunch` with SUPER + SPACE.

- Lists folders in `~/Work` with live git sync state
  (`clean · up to date`, `↓3 behind — will pull`, `↑1 ahead — push me`, …).
- `Clone from GitHub…` lists your repos via `gh` and clones into `~/Work/<name>`.
- Launches Herdr with `--working-directory` set, so the workspace, splits
  (`new_cwd = "follow"`), and titles all agree on the project.

## Multi-machine convention

Each machine holds an independent clone; git is the sync protocol.

- Launch `fetch`es first and shows ahead/behind/dirty up front.
- Clean + behind → automatic `git pull --ff-only` with a notification.
- Dirty or diverged → launches as-is, never touches your tree.
- Switching PCs mid-task: commit + push (even a `wip` commit), then pull
  on the other side.

## Install

```bash
gh repo clone mknollman/herdlaunch ~/Work/herdlaunch
~/Work/herdlaunch/install.sh
```

Requires: Omarchy (`omarchy-menu-select`, `uwsm-app`, `xdg-terminal-exec`),
`herdr`, `gh` (authenticated), `git`, `notify-send` (optional).
