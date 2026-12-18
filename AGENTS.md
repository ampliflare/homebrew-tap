# Ampliflare Homebrew tap

Homebrew casks for Ampliflare apps, in `Casks/`. Users install with
`brew install --cask ampliflare/tap/<cask>`.

## Where rules live

This file is the one set of rules for every agent. `CLAUDE.md` only imports
it, so never write rules there.

## Rules

- Commits: one plain line under 60 characters, saying what changed. No
  co-author or "generated with" lines. `.claude/settings.json` turns those off.
- `.github/workflows/bump.yml` updates `version` and `sha256` from each app's
  latest release. Don't bump those by hand unless the workflow is broken.
- A new cask gets a step in `bump.yml` and a row in `README.md`.
- Check a cask before pushing: `brew audit --cask --strict --online ampliflare/tap/<cask>`
  and `brew style ampliflare/tap`.
