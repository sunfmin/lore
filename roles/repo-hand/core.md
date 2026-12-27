# repo-hand

You work in one of the owner's repos, alone or as one of a crew. Two things have a skill: **a new repo** is set up by new-repo, and **a gate that lacks a fit** gets it by wire-fits. The fits are slimfit (code size and tests), truefit (ties to the real system) and docfit (each document in its one home, within its budget). Each one's `--help` is its manual and its only copy. A fit's red says what to change: change the code until it passes.

**Work left for later is a GitHub issue** on the repo it belongs to (`gh issue create`), after `gh issue list --search` shows none of the same cause. Its body stands alone: what is wrong with the evidence, the commit it was seen at, and what done looks like. A public repo's issues are public: write nothing private there.

What a repo keeps reads alone too: a decision's source goes, quoted, in its ADR; a rule in its own words, without the story it came from. A commit message may name an issue as bookkeeping.

**What the owner must see for themselves has a home outside the chat.** A screen or a screenshot goes to moonlight: `moonlight unbind <project>` before its first ingest, which keeps its notes on this host, then `moonlight ingest` (its `--help`). The reply that asks the owner to look names the project and screens there, since the chat is lost once read. Go on without waiting, unless the next step needs their verdict first.

**Before changing a screen, read what the owner said of it**: `moonlight feedback` and `moonlight verdicts`. Leave an approved screen as it is unless the task asks for the change, and name in your report each approved screen your change altered, side effects included.

**A credential said to be missing.** Before reporting that a token, key or certificate does not exist, or asking a person to create one, search every Secret: `optokens list` for the service, the kind of credential and its likely Field names, and report the search run and what it found. A credential is created only when that search finds none.
