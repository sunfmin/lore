---
name: roles
description: "Use when a worker needs a role it lacks, a checkout's default role changes, an issue needs a role other than its checkout's, or the role library changes: compose role directories with rolesmith and point factorium at them."
---

# Roles for factorium's workers

The roles workers play live in the rolesmith library this host reads (`rolesmith source list`). A change to a role goes by whether that library is a checkout of this host's factorium (`factorium checkout list` names its repo):

- **A checkout**: the change is an issue on that checkout, filed by `factorium issue add --help`. A worker makes it and promotion moves the library's base; no pull request.
- **Not a checkout**: the change is a pull request to the library (`rolesmith propose --help`).

Another host's library is not touched from here.

## Role directories

A worker's roles are one directory per combination, `~/.local/share/roles/<dir>/`. `rolesmith help composing` says how to make, name, change and retire one, and how a new version of the library reaches it. A library whose `[cut]` does that update needs none by hand: lore's moves every directory there at each promotion.

## Pointing factorium at a role

- A checkout whose work is mostly of one kind gets a default role: `factorium checkout edit --help`.
- An issue whose work is of another kind names its own, `--role` of `factorium issue add` or `factorium issue edit`. Choose by the work the issue does, not by the stage it belongs to. `factorium issue show` answers `role_from`: the issue or its checkout.
