# lore

Felix's roles for coding agents: a [rolesmith](https://github.com/sunfmin/rolesmith) library.

```sh
rolesmith source add felix https://github.com/sunfmin/lore
rolesmith list
rolesmith use ios-app-coder --into claude-code
```

`rolesmith check` validates it. Roles came from Guild's lore (sunfminforge/lore), which Guild still reads in its own layout.

After a merge to `main`, each host takes it with `rolesmith source update && rolesmith update --global`; a project takes it with `rolesmith update` in a commit of its own.

How a command-line tool is made is not kept here: it is the help of [agent-cli](https://github.com/sunfmin/agent-cli), which the role rust-cli-coder runs and reads, and for one in MoonBit of [tide-cli](https://github.com/sunfmin/tide-cli), which the role moonbit-cli-coder runs and reads.
