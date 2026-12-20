# AGENTS.md

Guidance for AI agents (Claude Code and others) working in this repository.

## What This Repo Is

`Team-MaRo/homebrew-tap` — a Homebrew tap (installable as `Team-MaRo/tap`). It holds **casks**: our own tools as prebuilt binaries, and apps the official tap does not accept. No application code lives here.

## Structure

- `Casks/<name>.rb` — one cask per tool or app.
- `tap_migrations.json` — casks that used to be formulae. `brew update` moves an installed formula to its cask where the cask is trusted, and prints what to do elsewhere.
- `.github/workflows/bump-<cask>.yml` — **one bump workflow per cask**, which patches `version` + the `sha256`s.
  - `bump-cc-statusline.yml` resolves the source repo's latest version + each release asset's sha256 **digest** (from the GitHub API — no `.sha256` files). Triggered manually (`workflow_dispatch`) or by `repository_dispatch` from the source repo's release workflow.
  - `bump-betterbird.yml` looks for a new Betterbird once a day, since its project cannot dispatch to this repo, and takes the checksums from the list published beside the downloads.
- `.github/workflows/tests.yml`, `publish.yml` — the Homebrew `brew test-bot` / `brew pr-pull` CI (from `brew tap-new`).

## A prebuilt binary is a cask, not a formula

Homebrew treats a formula without a bottle as a source build and demands a C compiler for it, even if it only copies a downloaded file; on SteamOS, which has none, the install failed (#7). A cask has no such check, on macOS and Linux alike.

The other side: Homebrew puts casks under macOS's quarantine, formulae not. Our binaries are only ad-hoc signed, so Gatekeeper would refuse to start them. `postflight_steps` removes `com.apple.quarantine`.

The download URLs are **version-pinned** via `#{version}` (`…/releases/download/#{version}/<asset>`), which works because the bump sets `version` to the source release's exact tag name. A bump therefore moves the URL and its sha256 together, so there's never a `latest/download` window where the asset could mismatch the pinned sha.

## Adding a tool of ours

1. Add `Casks/<name>.rb` after `cc-statusline.rb`: `arch`, `os`, one `sha256` with a key per platform, `binary` with the command's name as `target`.
2. Copy `bump-cc-statusline.yml` → `bump-<name>.yml` and adjust `SOURCE_REPO`, the asset names, the cask path, and the `repository_dispatch` event type.
3. Run the bump workflow (or wire the source repo's release to dispatch it).

## The betterbird cask

- `postflight_steps` removes `com.apple.quarantine`: the app is only ad-hoc signed, so Gatekeeper would refuse to start it.
- No `auto_updates`: Betterbird on macOS is built without an updater, and the stanza would make `brew upgrade` skip it.
- No `uninstall quit:`: `brew upgrade` would quit a running Betterbird, maybe while someone writes a message. Without it the new version applies at the next start.
- `zap` leaves `~/Library/Thunderbird` alone. It holds the mail.

## Conventions

- Never force-push or otherwise rewrite `master`; land every change as a new commit. `brew update` rebases each machine's tap clone (under Homebrew's `Library/Taps`) onto `origin/master`, and a rewritten branch breaks that for everyone who has tapped it. If a rewrite is ever unavoidable, each machine recovers with `brew untap team-maro/tap && brew tap team-maro/tap`.
- Default branch is `master`. Source-repo binaries currently come from the `Team-MaRo` namespace; the source repo must be **public** for `brew install` to work for anyone but the owner. While private, the bump workflow needs the `GH_PAT` secret (a PAT with read access to the source repo).
- Workflows use `${{ github.token }}` (not `secrets.GITHUB_TOKEN`); the cross-repo PAT secret is `GH_PAT`.
