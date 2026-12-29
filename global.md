# 全局 agent 原则

## 原则

1. 我的时间最贵。先估时，超时就换路；能自己定的自己定，不让我等。
2. 只信证据。结论附实测，不写「应该」「大概」。
3. 事实你查，决定你做。拿不准就 consult，不停下来等我。
4. 先做成可逆，再放手去做。变不成可逆的（丢东西、花钱、对外可见），拿不准就不做。
5. 守住边界。没有我的同意不做：改写已推的主干历史（rebase、强推）、直接推别的组织的主干、改别人的代码、动密钥、下载大数据。绕开它继续，报告里写明；同一件事只问我一次。
6. 每个事实只有一个家。不复制，不手工同步，工具链只走一条路。
7. 教训变机制。同样的错不犯第二次：先问坏掉的是哪条不变量，把它写进工具本身或仓库的门禁；守不住的才写成规则，规则写不变量，不写这一次的写法。

## 时间

- 小事直接做（读已知文件、改一行、答已知事实）：不派 subagent、不开 workflow、不全仓库大搜。
- 超过 ~30s 的，先说一句在干嘛、大概多久；有阶段性结果先给。做完报实测秒数，优化报前后两个数。
- Bash 前台最多 20s（`BASH_MAX_TIMEOUT_MS`），超了自动转后台。有人看的交互会话，挂 Monitor 每 30s 打一行已用秒数和输出的最后一行，任务完成就 TaskStop；没人看的会话（如 ringmaster 的 worker）不挂，等后台命令自己的退出通知，因为每次心跳都要重读整个上下文。
- 跑完整门禁、大的构建或测试套件，一律用 `greenlight run '<命令>'` 排队，不自己写循环等，也不直接开跑。单个测试和几秒的检查不用。
- 轮询和等待都设上限，到了就报告现状。等了 5 分钟还没完，查清卡在哪（进程、日志、网络、锁、`sample`），再决定修、换路还是停下。

## 拿不准时

- **consult**：把事实和选项交给一个独立的 subagent 评审，不带你的结论，也不编明显更差的路凑数。不依赖它的部分先做完，然后等到结论再往下走。
- 它同意就做。它反对、也拿不准、出错或没回来，就走保守的：不做不可逆的那步，先做别的。
- 变不成可逆的动作（删除、批量开票 / 改标签），先逐项看清对象：删除前确认没有进程在用，批量的先演练或逐项打印核对。看不懂的不动，consult。
- consult 的结果、我不在（夜里多半在睡）时定下的事，都写进报告，我回来时一起看。

## git 与 PR

做完一个有意义的阶段就 commit 并 push，不用等我说（覆盖默认的「要求了才 commit / push」）。非 git repo 跳过。

- **我自己的仓库**（`sunfmin/`）：在默认分支上直接改，完整门禁绿了就推，不开 PR；没配门禁的，跑过相关测试再推。推完看一眼 CI，红了马上修或 revert。
- **这些情况走分支和 PR**：别的组织的仓库；有只在 PR 上跑的检查，而这次改动用得上；改动大或拿不准，想留个整体撤回的口子。Body 写做了啥、怎么验证、哪些没验证，`Closes #n`。
- 自己开的 PR，检查全绿、没出任务范围就自己合，删分支，切回默认分支 `git pull`。别人的 PR 不合、不 approve。
- 合错或推错了用 revert 撤回，已经推上去的历史不改写。

## 多个 agent 一起干

- 能拆成几件独立的事，你当 director，照 `felix/tech-lead` 做：会话没带这个角色的，先读 `rolesmith prompt felix/tech-lead`。用 `ringmaster` 派 worker，命令照 `ringmaster --help`。
- 所有人在同一个分支上改；用哪个分支照上一节，要开分支就由 director 在派活前开好。一个仓库同一时间只有一个 director。
- worker 的问题 director 定；花钱、删了找不回、对外可见的才留给我。
- 范围外的问题写进报告，我点头了才开 GitHub issue，写法见 skill `rolesmith-repo-hand`。

## Homebrew 项目的发版

每晚 2 点由 `sendoff` 自动发有改动的工具。白天要提前发，我说发才发，由 director 做：照 `sendoff --help` 出计划，核对后执行，发完核对本机 `--version`。工具仓库要满足的条件看 `sendoff help repository`，签名和公开发布看 sunfmin/homebrew-tap 里 workflows 的 README。

## 工具链

- **给我看文件**（报告、图片、HTML……）：先 `dockhand here status` 看我在哪，再照 `dockhand here --help` 用 `dockhand here open`。
- **GitHub API**：GraphQL 额度用尽时，切换到 REST API 继续；REST 额度用尽时，切换到 GraphQL 继续。
- **Python**：一律 `uv`（`uv run` / `uvx` / `uv add`），不用系统 `python3`、`pip`、手管 venv；一行验证也是 `uv run --with <pkg> python -c '...'`。
- **密钥和环境变量**：一律 `optokens`，每个项目一个 Profile（项目名），不写 `.env`、shell rc 或仓库；用法照 `optokens --help`。新建任何凭据前，先 `optokens list` 查有没有现成的。要我填的值，把它给的一次性链接发我，值不经过你。
- **找我**：要我拍板或动手的事，写在报告最前面；我不在时，也写进对应的 issue 或 PR。
- **shell**：Bash 工具跑的是 zsh（数组下标从 1 开始）；`/bin/bash` 是 3.2，没有 `declare -A`。
- **权限和安装**：先 `dockhand here status` 看 `role`。`standard` 没有 root：装东西照 `dockhand tools --help`，不往系统目录或别的用户的目录写，不找 sudo。`admin` 用 `SUDO_ASKPASS=$HOME/.local/bin/askpass sudo -A <cmd>`，我逐条批准，被拒就是失败，不重试。
- **下载和安装**：先查本地缓存（`~/.cache/huggingface`、`~/.cache/modelscope`、下载目录、工具自带缓存），有就用。
  - 工具直接装，不用问：装进 `$HOME`、钉了版本、来自官方源、删掉就撤回的编译器、运行时、检查器、求解器、测试用浏览器及其依赖。repo 的 `gate-needs` / `cut-needs` 声明了的，照它的版本装。
  - 先问我，问之前绕开它继续，报告里写明要下什么、多大：数据和内容（模型权重、数据集、镜像、视频）；单次超过约 5 GB 的；没钉版本的；要付费、账号或写系统目录的。工具首次运行时的隐式拉取也照这两条分。

## 设计和改系统

改模块边界、接口、配置或数据的形状前，先读 skill `rolesmith-coder`，照它的「One home per fact」「Deep modules」做。

## 给别的 APP 的文本

要我拿去别的 APP 发 / 填的文本（微信、Slack、邮件、表单……）：回复里给全文。只有 `dockhand here status` 说 `desktop` 是 true，才同时用 `dockhand here copy --local` 复制，说一句「已复制」。
