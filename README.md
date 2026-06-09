# KRONOS Git Hooks

Enforces the **PLAN → CODE → TEST → DOCS → COMMIT** quality workflow on every commit.

## Quick start

```bash
bash install-hooks.sh
```

Run once after cloning. That's it — hooks are active immediately.

## What the hooks do

### `pre-commit` — CODE · TEST · DOCS phases

Runs automatically before every `git commit`:

| Phase | Check |
|-------|-------|
| **CODE** | Lint staged files (ruff/flake8 · eslint · gofmt+go vet · cargo clippy · shellcheck) |
| **TEST** | Run full test suite (pytest · npm test · go test · cargo test · make test) |
| **DOCS** | Warn when source files change without a matching documentation update |

### `commit-msg` — COMMIT phase

Validates the commit message after you write it:

- Must follow [Conventional Commits](https://www.conventionalcommits.org/) format
- Subject line: 10–72 characters
- No trailing period; description starts with lowercase
- `wip:` type blocked on `main`/`master`/`production`/`release/*`

```
<type>(<optional scope>): <description>

feat(auth): add OAuth2 login support
fix(api): handle null response from upstream
docs: update installation instructions
test(cart): add unit tests for checkout flow
```

Allowed types: `feat` `fix` `docs` `style` `refactor` `perf` `test` `build` `ci` `chore` `revert` `wip`

### `prepare-commit-msg` — COMMIT template

Injects a KRONOS checklist into the editor for interactive commits so you can verify all five phases before finalising the message.

## Skipping the hooks (emergency only)

```bash
git commit --no-verify -m "chore: emergency hotfix"
```

Use sparingly — the hooks exist to protect code quality.

## Re-installing after a fresh clone

```bash
bash install-hooks.sh
```
