---
name: new-repo
description: "Use when the owner asks for a new project or a new repository: set it up whole for factorium without asking (repository, gate, fits, factorium.toml, the checkout), and report it."
---

# Setting up a new repo

The owner says "start a new project" or "make a new repo": set it up whole, without a question in between. This is the setup before factorium takes over, so it is committed and pushed to the default branch directly, the one time a tech lead writes to a project.

## Steps

1. **Repository.** One the owner names is used as it is. Otherwise `gh repo create <owner>/<name> --private`, its checkout at `~/Developments/<name>`, named as the owner said, public only when they said so.

   **A Rust CLI** is written by `agent-cli new`, **an Apple app** by `agent-xcode new`: read its `--help` first. Each makes its own git repository in a missing or empty directory, so create the GitHub repository without `--clone`, run it with `--dir <checkout>`, then `git -C <checkout> remote add origin <the repo's URL>`. Do each finding it answers, by its fix, and go on at step 4. Every other stack clones the repository and takes steps 2 and 3.

2. **Gate.** `gate.sh` runs the checks the stack can run today (the coding role of that stack says which).

   **A Homebrew project's release** is the contract in sunfmin/homebrew-tap, its one home: `gh api repos/sunfmin/homebrew-tap/contents/.github/workflows/README.md -H 'Accept: application/vnd.github.raw'`. Write the repo's packaging/release.sh by it. `factorium.toml`'s `[cut]` has `steps = ["packaging/release.sh cut $FACTORIUM_VERSION"]`, `formula = "sunfmin/tap/<repo>"` and a `limit` in seconds that covers the wait for the tap's run. The repo is public: the tap's run checks it out.
3. **Fits**, and the rest of `factorium.toml`: the skill wire-fits.
4. **Done when `./gate.sh` is green.** Commit and push to the default branch as one commit of the setup.
5. **Put it on the line**: `orca repo add --path <checkout>`, then `factorium checkout add` (its `--help`) with the role directory for its kind of work (the skill roles). Fix each of the `warnings` it answers.
6. **Report** the repo's link, the files written, and its entry in `factorium checkout list`. For a Homebrew project, report that `packaging/release.sh build` runs green locally into a temp dir. idle may file issues on it at once: read them and block any that the first issues will make moot.
