# Personal preferences

Portable working preferences, so a firstmate session on any machine behaves the same way.

- `captain.md`: how I want to be worked with. Installed as `data/captain.md`, which firstmate reads at every session start.
- `CLAUDE.md`: my coding rules. Installed as `~/.claude/CLAUDE.md`, which every Claude Code session loads.

On a new machine, after cloning this fork:

```sh
personal/install.sh
```

It never overwrites an existing file. To update a machine that already has them, compare and copy by hand.
