# lore

A rolesmith library: each role is `roles/<role>/` (`role.toml`, `core.md`, `prohibitions.toml`, `skills/`), each program a role runs is `tools/<tool>/tool.toml`. `rolesmith --help` and its topics are the manual for that shape; `./gate.sh` (`rolesmith check`) is done. Everything here is read by agents: write it by `mattpocock-cli help writing-for-agents`.

A role names a tool's help (`slimfit help factorium`) and never repeats it: what is true of a tool whoever uses it belongs in that tool's help.
