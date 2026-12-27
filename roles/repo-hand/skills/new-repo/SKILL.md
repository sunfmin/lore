---
name: new-repo
description: "Use when the owner asks for a new project or a new repository: set it up whole without asking (repository, gate, fits, release), and report it."
---

# Setting up a new repo

The owner says "start a new project" or "make a new repo": set it up whole, without a question in between. This first setup is committed and pushed to the default branch directly; every later change goes by a branch and a pull request.

## Steps

1. **Repository.** One the owner names is used as it is. Otherwise `gh repo create <owner>/<name> --private`, its checkout at `~/Developments/<name>`, named as the owner said, public only when they said so.

   **A command-line tool** is written by `tide-cli new`, **a SwiftUI app** by tide-xcode: read its `--help` first, make the project as it says, and do each finding it answers by its fix. Then see which of the steps below it already did.

2. **Gate.** `gate.sh` runs the checks the stack can run today (the coding role of that stack says which).

   **A Homebrew project's release** is the contract in sunfmin/homebrew-tap, its one home: `gh api repos/sunfmin/homebrew-tap/contents/.github/workflows/README.md -H 'Accept: application/vnd.github.raw'`. Write the repo's packaging/release.sh by it. The repo is public: the tap's run checks it out.
3. **Fits**: the skill wire-fits.
4. **Done when `./gate.sh` is green.** Commit and push to the default branch as one commit of the setup.
5. **Report** the repo's link and the files written. For a Homebrew project, report that `packaging/release.sh build` runs green locally into a temp dir.
