# AGENTS.md - herdlaunch

Omarchy menu picker that launches [Herdr](https://herdr.dev) rooted in the right project directory. Search `herdlaunch` with SUPER + SPACE.

Project-specific guidance for coding agents. The global rules in
`~/.config/opencode/AGENTS.md` also apply; this file adds to them.

## Stack

- Shell
- Default branch: main

## Commands

```bash
./install.sh
```

## Conventions

- Match the existing style and structure; prefer edits over rewrites.
- Keep changes scoped to the request; add tests for behavior changes.
- Never commit secrets; document required variables in `.env.example`.
- Run the checks above locally before pushing.

## Workflow

- Branch from `main`; open a PR; do not commit directly to it.
- Use Conventional Commits (`feat:`, `fix:`, `chore:`, `docs:` ...).

## Do not

- TODO: list files/areas that are off-limits or generated.