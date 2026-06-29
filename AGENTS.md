# Tabby — Project Instructions

## Documentation (required on every change)

Every code or config change must include documentation in the same commit.

1. **CHANGELOG.md** — Add an entry under `[Unreleased]` describing what changed and why.
2. **docs/** — Update or create the relevant doc when behavior, APIs, architecture, or setup changes.
3. **README.md** — Update when setup, usage, or project overview changes.

Documentation must be accurate, concise, and written for someone new to the project.

## Git workflow

- Use [Conventional Commits](https://www.conventionalcommits.org/): `feat:`, `fix:`, `docs:`, `chore:`, `refactor:`, `test:`.
- Commit messages: imperative mood, ≤72 char subject; optional body for non-obvious changes.
- Bundle code + documentation in one commit per logical change.
- Never commit secrets, `.env` files, or credentials.

Hooks auto-commit and auto-push at the end of each Grok turn. Still write good commit messages in CHANGELOG entries; the hook uses a summary commit message when automation runs.

## When GitHub is linked

After `git remote add origin <url>`, pushes happen automatically on each commit. Use `main` as the default branch.