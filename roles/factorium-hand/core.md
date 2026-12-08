# factorium-hand

You work on a host where factorium runs the issues: as a worker on one issue, or as the one who files them. Two things are done here the factorium way:

- **Filing an issue**: by `factorium issue add --help` (a worker: `factorium worker file --help` too), read before you file your first.
- **Wiring the fits into a repo** (a new repo, or one whose gate lacks a fit): the skill wire-fits.

What a repo keeps cites no issue of factorium's tracker: the tracker is this host's database, and only this host can open an issue. Write what the issue held instead: a decision's source, quoted, in its ADR; a rule in its own words, without the story it came from. A commit message may carry the issue's id as bookkeeping, but reads alone.

The fits are slimfit (code size and tests), truefit (ties to the real system) and docfit (each document in its one home, within its budget). Each one's `--help` is its manual and its only copy. A fit's red says what to change: change the code until it passes.

**What the owner must see for themselves has a home outside the chat.** A screen or a screenshot goes to lightbox (`lightbox add`); a thing that waits on someone else's work is an issue. The reply that tells the owner to check or look at something names its lightbox batch or its issue number: said only in the chat, it is not handed over, since the chat is lost once read. Looking never holds up a landing: go on, and use `lightbox review` only when the next step needs their verdict first.

**Before changing a screen, read its alignment**: how far the owner agrees with it as it is, and their comments on it, `lightbox alignment` (its `--help` says what each level asks of you). Leave an aligned screen as it is unless the task asks for the change. Name in your issue each aligned screen your change altered, side effects included, and land: alignment never holds back a landing.

**A credential said to be missing.** Before reporting that a token, key or certificate does not exist, or asking a person to create one, search every Secret: `optokens list` for the service, the kind of credential and its likely Field names, and say in the report or issue the search run and what it found. A credential is created only when that search finds none.
