---
name: wire-fits
description: "Use when setting up a repo factorium runs, or when a repo's gate or [idle] lacks slimfit, truefit, docfit or lightbox: put each fit in the stage it belongs to, adopted as its own help says, so the repo needs no sibling read for how."
---

# Wiring the fits into a repo

`agent-cli new` (a Rust CLI) and `agent-xcode new` (an Apple app) write a new repo with its fits wired; these steps are for every other repo. Every repo factorium runs has all three fits. How each is adopted is its own help's to say; this skill says how they sit together.

## The stages

A check goes in the cheapest stage that still catches what it guards before it can do harm.

| Stage | What goes there | The fits' part |
|---|---|---|
| **Fast gate**: `gate.sh`, every landing | what no landing may break, in seconds to a minute or two | `docfit check`, `truefit check`, and `slimfit check` in place of the repo's test command |
| **Promotion**: the script `[gate] slow` names | what takes minutes and guards only the base, such as release builds | `truefit model`, even where its help would allow the fast gate |
| **Idle**: `[idle] tasks` | what finds debt, not regressions | each fit's `next --all` (truefit's runs a stale contract's real run where it can), and lightbox's in a repo with screens |

## Steps

1. **slimfit**: `slimfit doctor`, then set it up as `slimfit help factorium` says, with the mutants at promotion (its `mutants_target`). Where slimfit has no preset for the language, leave it out of the gate and say so in your hand-in.
2. **truefit**: the fast gate runs `truefit check`, and `truefit check --help` is how to adopt it: where stand-ins are looked for and where a new one goes, and what each `failing` kind owes. Write `truefit.toml` as `truefit --help` says, with `[promises] sources` naming the files where the repo keeps its decisions (`CLAUDE.md`, and `docs/adr/*.md` where it has them): a promise is a decision. Mark every candidate and register each promise with its check, and declare each stand-in the repo drives another program through, until `truefit check` passes.
   - **A gate that runs `truefit contract`** (or `truefit promise`) moves onto `truefit check` as that help says under "From `contract` and `next` in a gate", each `failing` done by its `fix`.
   - **A real run** (`truefit contract --real`, `truefit contract --help`) runs on a host where the real program's `ready` passes, never in a gate a landing runs. Its record, `.truefit/<name>.json`, is written only by that run; never write or edit one by hand.
3. **docfit**: adopt it as `docfit init --help` says, and review each file and glob it answers, as that help says; `docfit help local-refs` says what to do with a name that is no tracker.
4. **`factorium.toml`**: write it as `factorium help factorium-toml` says, with `fast = "./gate.sh"`. `agent-cli help gate` says how to set `fast_limit`. `regenerated` lists the records each fit the repo has names for it: `slimfit help factorium`, `docfit init --help`, `truefit --help` under "Its files". The tasks line of `[idle]` is the one in `docfit next --help`.
5. **lightbox**, in a repo with screens (an app, web pages, generated pictures): after its screenshot or render tests draw, the gate adds their directory, the tests writing the manifest beside the pictures (`lightbox add --help`). Without lightbox on the PATH, or when it refuses, the gate prints one line and goes on, its exit unchanged. A repo with screens and no screenshot test gets one first. Then declare the product's flows as `lightbox help flows` says, and put `lightbox next --all` on the `[idle]` tasks line as `lightbox next --help` says.
6. **CI**, only where a workflow runs `./gate.sh` off the host. Beside the stack's own tools, it first installs each fit the gate runs:
   - on a macOS runner (`macos-15`): the fits ship for macOS only;
   - from the tap pinned at one commit, `TAP_REV` in `env`, the one place the fits' versions move (to start, this host's: `git -C "$(brew --repo sunfmin/tap)" rev-parse HEAD`): with `HOMEBREW_NO_AUTO_UPDATE=1` and `HOMEBREW_NO_INSTALL_FROM_API=1`, `brew tap sunfmin/tap`, `git -C "$(brew --repo sunfmin/tap)" fetch -q origin "$TAP_REV"` and `checkout -q "$TAP_REV"`, then `brew install sunfmin/tap/<fit>`;
   - on the checkout `slimfit check --help` asks for under "In CI".
7. **Done**: `./gate.sh` is green with `truefit check` in it, `slimfit doctor`, run again now that `factorium.toml` is there, has no finding but `host_busy`, each fit's `next --all` answers, a repo with screens hands its pictures to lightbox, has its flows declared, done by the measure of `lightbox help flows`, and has `lightbox next --all` on its `[idle]` tasks line, and each fit's configuration and records are committed with the gate change.
