# Personal preferences

Portable working preferences, so a firstmate session on any machine behaves the same way.

- `captain.md`: how I want to be worked with. Installed as `data/captain.md`, which firstmate reads at every session start.
- `CLAUDE.md`: my coding rules. Installed as `~/.claude/CLAUDE.md`, which every Claude Code session loads, workers included.
- `brief-include.md`: standing rules added to every worker's instructions (a self-check against `CLAUDE.md`, refute before reporting, decide clear calls). Installed as `config/brief-include.md`.

## New machine

```sh
git clone https://github.com/stvnchng/firstmate.git && cd firstmate && personal/install.sh
```

Then start firstmate as usual. The script installs both files and repoints the checkout at upstream firstmate, so `/updatefirstmate` keeps working; this fork stays available as the `personal` remote. The `personal/` folder disappears from the checkout after that, which is expected.

## Refresh preferences on a machine that already has them

```sh
git fetch personal && git show personal/main:personal/install.sh | sh -s -- --update
```

`--update` saves each changed file as `<file>.bak-<time>` before replacing it. Without it, existing files are never touched.

## Changing a preference

Edit the file here and push to the fork with my personal account. Keep it free of anything internal: no company, people, vendors, tickets, hosts or secrets. Machine-specific or work-specific rules stay in that machine's `data/captain.md`.
