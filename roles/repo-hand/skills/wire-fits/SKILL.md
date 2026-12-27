---
name: wire-fits
description: "Use when setting up a repo, or when a repo's gate lacks slimfit, truefit or docfit: put each fit in the stage it belongs to, adopted as its own help says, so the repo needs no sibling read for how."
---

# Wiring the fits into a repo

`tide-cli new` (a command-line tool) writes a new repo with its fits wired; these steps are for a repo made any other way. Every repo of the owner's has all three fits. How each is adopted is its own help's to say; this skill says how they sit together.

## The stages

A check goes in the cheapest stage that still catches what it guards before it can do harm.

| Stage | What goes there | The fits' part |
|---|---|---|
| **Fast gate**: `gate.sh`, before every push to the default branch or merge | what neither may break, in seconds to a minute or two | `docfit check`, `truefit check`, and `slimfit check` in place of the repo's test command |
| **Slow gate**: a script of its own, before a merge or a release | what takes minutes, such as release builds | `truefit model`, even where its help would allow the fast gate |

Debt the fits hold at a baseline is paid when the owner asks: each fit's `next --all` lists it.

## Steps

1. **slimfit**: `slimfit doctor`, then set it up as `slimfit help factorium` says of the gate (its worker, promotion and idle steps have nothing to run them here), with the mutants owed by the slow gate (its `mutants_target`). Where slimfit has no preset for the language, leave it out of the gate and say so in your hand-in.
2. **truefit**: the fast gate runs `truefit check`, and `truefit check --help` is how to adopt it: where stand-ins are looked for and where a new one goes, and what each `failing` kind owes. Write its configuration as `truefit --help` says, with `[promises] sources` naming the files where the repo keeps its decisions (`CLAUDE.md`, and `docs/adr/*.md` where it has them): a promise is a decision. Mark every candidate and register each promise with its check, and declare each stand-in the repo drives another program through, until `truefit check` passes.
   - **A gate that runs `truefit contract`** (or `truefit promise`) moves onto `truefit check` as that help says under "From `contract` and `next` in a gate", each `failing` done by its `fix`.
   - **A real run** (`truefit contract --real`, `truefit contract --help`) runs on a host where the real program's `ready` passes, never in a gate. Its record, `.truefit/<name>.json`, is written only by that run; never write or edit one by hand.
3. **docfit**: adopt it as `docfit init --help` says, and review each file and glob it answers, as that help says; `docfit help local-refs` says what to do with a name that is no tracker.
4. **CI**, only where a workflow runs `./gate.sh` off the host. Beside the stack's own tools, it first installs each fit the gate runs:
   - on a macOS runner (`macos-15`): the fits ship for macOS only;
   - from the tap pinned at one commit, `TAP_REV` in `env`, the one place the fits' versions move (to start, this host's: `git -C "$(brew --repo sunfmin/tap)" rev-parse HEAD`): with `HOMEBREW_NO_AUTO_UPDATE=1` and `HOMEBREW_NO_INSTALL_FROM_API=1`, `brew tap sunfmin/tap`, `git -C "$(brew --repo sunfmin/tap)" fetch -q origin "$TAP_REV"` and `checkout -q "$TAP_REV"`, then `brew install sunfmin/tap/<fit>`;
   - on the checkout `slimfit check --help` asks for under "In CI".
5. **Done**: `./gate.sh` is green with `truefit check` in it, `slimfit doctor` has no finding but `host_busy` and what it asks about factorium, and each fit's configuration and records are committed with the gate change.
