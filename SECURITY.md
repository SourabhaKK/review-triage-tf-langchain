# Security

This repo was created from the hardened project template. This file records what is switched on.

## Reporting a problem

Open a private security advisory if the repo offers it, or contact the owner directly. Never paste a secret
into an issue.

## What is on

- **CI** (`.github/workflows/ci.yml`) runs on every pull request, every push to `main` and on manual dispatch:
  `lint` (ruff), `typecheck` (mypy), `test` (pytest), `secrets` (gitleaks over the full history) and `audit`
  (pip-audit on the runtime lock). Every action is pinned to a full commit hash, the workflow token is
  read-only, installs use hashed lock files and wheels only, and no secret is used beyond `GITHUB_TOKEN`.
- **Release workflow** (`.github/workflows/release.yml`): job-level permissions, no pull request trigger. It
  creates tags and releases from the rules in `.github/versioning.yml`. Tags are never created by hand.
- **Lock files**: `requirements.txt` and `requirements-dev.txt` are compiled with
  `uv pip compile --universal --generate-hashes`, using only packages at least 14 days old.
- **Dependabot** (`.github/dependabot.yml`): weekly GitHub Actions updates, proposed 14 days after release.
  Pip version pull requests are off because Dependabot cannot regenerate the hashed locks. Security alerts stay on.
- **Pre-commit hook** (`.pre-commit-config.yaml`): gitleaks and ruff. Run `pre-commit install` once per clone.
- **Branch ruleset on `main`**, set by the scaffold: pull request required, force pushes and deletion blocked,
  `lint`, `typecheck` and `test` required.

## Limits on a private repo on the free plan

Secret scanning, push protection, private vulnerability reporting and CodeQL are not offered on private repos
on the GitHub Free plan (D-005 in agent-ops: repos are public by default). On a private repo the CI `secrets`
job and the pre-commit hook cover secrets.

## Known audit warnings

None recorded yet.

## Owner's account

Two-factor sign-in, authorized apps, tokens and SSH keys cannot be read from the command line. Check them in
GitHub's account settings.
