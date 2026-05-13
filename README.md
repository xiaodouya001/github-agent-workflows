# GitHub Agent 工作流模板

这是一个通用的 VS Code + GitHub Copilot 工作流模板。你可以把它安装到任意代码仓库，让团队拥有统一的 Copilot 使用方式：

- 仓库级规则：告诉 Copilot 这个项目该怎么写、怎么测、什么不能乱改。
- 常用 prompt：把重复任务做成 `/review-risk`、`/add-tests` 这类快捷命令。
- 自定义 agent：把 Copilot 切换成“架构师”“实现者”“测试员”“审查员”等不同角色。
- MCP 占位配置：公司允许 MCP 后，可以在 `.vscode/mcp.json` 里接入可信工具。

这不是 npm 包，也不是 Python 包。它本质上是一组 VS Code / GitHub Copilot 能识别的 Markdown 和 JSON 配置文件。

## 目录结构

模板主体就是根目录里的 `.github` 和 `.vscode`：

```text
.github/
  copilot-instructions.md
  prompts/
    review-risk.prompt.md
    add-tests.prompt.md
    pr-ready.prompt.md
    explain-module.prompt.md
    contract-impact.prompt.md
  agents/
    architect.agent.md
    implementer.agent.md
    reviewer.agent.md
    tester.agent.md
.vscode/
  settings.json
  mcp.json
docs/
  mcp.md
  rollout-plan.md
scripts/
  install.ps1
  install.sh
```

## 每个文件是干什么的

| 路径 | 作用 |
| --- | --- |
| `.github/copilot-instructions.md` | 仓库级 Copilot 规则。最重要，安装后建议先改它。 |
| `.github/prompts/*.prompt.md` | Copilot Chat 的快捷任务，可以用 `/xxx` 方式调用。 |
| `.github/agents/*.agent.md` | Copilot Chat 的自定义角色，例如 reviewer、tester。 |
| `.vscode/settings.json` | 打开 VS Code 对 Copilot customizations 的识别开关。 |
| `.vscode/mcp.json` | MCP 配置占位文件，默认不启用任何 server。 |
| `scripts/install.ps1` | Windows PowerShell 安装脚本。 |
| `scripts/install.sh` | Windows Git Bash / macOS 安装脚本。 |

## 你需要先准备什么

1. 安装 VS Code。
2. 安装并登录 GitHub Copilot / GitHub Copilot Chat。
3. 准备一个你要安装模板的目标仓库。
4. 确认你能在本机运行 PowerShell，或者能使用 Git Bash / macOS Terminal。

目标仓库可以是任意项目，例如：

```text
D:\work\my-service
/Users/you/work/my-service
```

## 第一步：打开这个模板目录

在终端进入本模板目录：

Windows PowerShell：

```powershell
cd D:\sandbox\github-agent-workflows
```

Git Bash / macOS：

```bash
cd /path/to/github-agent-workflows
```

如果你不知道当前目录在哪里，可以在 VS Code 里右键这个文件夹，选择在终端中打开。

## 第二步：先 dry run

dry run 只预览会复制哪些文件，不会真正改动目标仓库。

Windows PowerShell：

```powershell
.\scripts\install.ps1 -Destination D:\path\to\repo -DryRun
```

例子：

```powershell
.\scripts\install.ps1 -Destination D:\work\my-service -DryRun
```

Windows Git Bash / macOS：

```bash
bash scripts/install.sh --destination /path/to/repo --dry-run
```

例子：

```bash
bash scripts/install.sh --destination /Users/you/work/my-service --dry-run
```

看到 `将复制`、`跳过已有文件` 之类的输出，说明路径识别正常。

## 第三步：正式安装

确认 dry run 没问题后，再真正安装。

Windows PowerShell：

```powershell
.\scripts\install.ps1 -Destination D:\path\to\repo
```

Windows Git Bash / macOS：

```bash
bash scripts/install.sh --destination /path/to/repo
```

默认不会覆盖目标仓库里已经存在的同名文件。如果你看到 `跳过已有文件`，这是正常保护。

## 如果确实要覆盖已有文件

先确认目标仓库里已有文件可以被替换，再使用 force。

Windows PowerShell：

```powershell
.\scripts\install.ps1 -Destination D:\path\to\repo -Force
```

Windows Git Bash / macOS：

```bash
bash scripts/install.sh --destination /path/to/repo --force
```

建议团队第一次安装不要用 force。先 dry run，再手动看一下目标仓库已有的 `.github` 和 `.vscode`。

## 第四步：打开目标仓库

安装完成后，用 VS Code 打开目标仓库根目录，也就是包含 `.github` 的目录。

目标仓库里应该能看到：

```text
.github/
  copilot-instructions.md
  prompts/
  agents/
.vscode/
  settings.json
  mcp.json
```

如果你只打开了某个子目录，VS Code 可能找不到 `.github/agents`。这时请改为打开仓库根目录。

## 第五步：验证 VS Code 是否识别

在 VS Code 里：

1. 打开 Command Palette。
2. Windows/Linux 按 `Ctrl+Shift+P`，macOS 按 `Cmd+Shift+P`。
3. 输入并运行 `Chat: Open Customizations`。
4. 查看是否能看到 prompts 和 agents。

也可以在 Copilot Chat 输入框里输入：

```text
/agents
```

如果 VS Code 能识别 custom agents，你应该能看到类似这些角色：

```text
architect
implementer
reviewer
tester
```

## `.vscode/settings.json` 会不会覆盖我的个人设置

不会覆盖你的用户级 `settings.json` 文件。

VS Code 有多层设置。简单理解：

```text
用户 settings.json
= 你这个人所有 VS Code 项目默认都用的设置
```

```text
项目 .vscode/settings.json
= 只对当前仓库生效的设置
= 可以提交到 Git，让团队共享
```

它们是叠加生效，不是把用户设置文件整个覆盖掉。只有同一个 setting key 同时出现在用户设置和项目设置里时，当前项目里会以项目设置为准。

例如你的用户设置里是：

```json
{
  "chat.useCustomizationsInParentRepositories": false
}
```

但当前项目的 `.vscode/settings.json` 里是：

```json
{
  "chat.useCustomizationsInParentRepositories": true
}
```

那么打开这个项目时，这个 key 会按 `true` 生效；离开这个项目后，你的用户设置仍然是 `false`。

这个模板里的 `.vscode/settings.json` 只放 Copilot customizations 相关设置，不放主题、字体、缩放、个人快捷键这类个人偏好。文件里已经写了注释，说明每个配置是干什么的。

## 第六步：先改 copilot-instructions.md

安装后最应该先改的是目标仓库里的：

```text
.github/copilot-instructions.md
```

把里面的 TODO 换成真实项目规则，例如：

```md
- 主要语言 / runtime：Python 3.12
- 框架或核心库：FastAPI, SQLAlchemy
- 测试命令：poetry run pytest
- lint / typecheck 命令：poetry run ruff check .; npx pyright
- 部署目标：AWS ECS
```

你还可以补充：

- 代码分层规则。
- 测试要求。
- 不允许 Copilot 改动的目录。
- PR 前必须运行的命令。
- 业务或安全上的硬约束。

这一步很关键。`copilot-instructions.md` 写得越贴近项目，后面的 agents 和 prompts 越稳。

## 如何使用 prompt files

`prompts` 文件夹里的 `.prompt.md` 是 Copilot Chat 的快捷任务。

常用命令：

```text
/explain-module
/add-tests
/review-risk
/pr-ready
/contract-impact
```

例子：

```text
/explain-module 解释 src/auth 这个模块的职责和调用链
```

```text
/add-tests 为当前 diff 补最小回归测试
```

```text
/review-risk 审查当前改动，只列 bug、回归风险和缺失测试
```

```text
/pr-ready 帮我准备 PR 描述和验证清单
```

Prompt file 适合固定流程。你可以把团队每天都会问 Copilot 的任务沉淀进去。

## 如何使用 custom agents

`agents` 文件夹里的 `.agent.md` 是 Copilot Chat 的自定义角色。

当前模板包含：

| Agent | 适合做什么 |
| --- | --- |
| `architect` | 先读代码、分析影响、给方案，适合“先别改代码”。 |
| `implementer` | 按方案实现功能或修 bug，并运行相关验证。 |
| `tester` | 设计和补充聚焦测试、回归测试。 |
| `reviewer` | 审查 diff，优先找 bug、回归和缺失测试。 |

使用方式：

1. 打开 Copilot Chat。
2. 在 agent 下拉菜单里选择 `architect`、`implementer`、`tester` 或 `reviewer`。
3. 输入任务。

例子：

```text
选 architect：
分析这个支付模块的重构方案，先不要改文件。
```

```text
选 implementer：
按刚才方案实现，并运行相关测试。
```

```text
选 tester：
为当前改动补最小回归测试。
```

```text
选 reviewer：
审查当前 diff，只输出 findings。
```

## 推荐工作流

一个比较稳的日常流程是：

1. 用 `/explain-module` 先理解模块。
2. 用 `architect` 规划变更。
3. 用 `implementer` 实现。
4. 用 `tester` 补测试。
5. 用 `/review-risk` 或 `reviewer` 做风险审查。
6. 用 `/pr-ready` 准备 PR。

对应 Copilot Chat 输入可以是：

```text
/explain-module 解释订单创建流程
```

```text
使用 architect：分析我要新增优惠券校验的影响，先不要改代码
```

```text
使用 implementer：按方案实现优惠券校验，并运行相关测试
```

```text
/review-risk
```

```text
/pr-ready
```

## MCP 文件怎么处理

模板会安装：

```text
.vscode/mcp.json
```

默认内容是：

```json
{
  "servers": {},
  "inputs": []
}
```

这表示没有启用任何 MCP server，所以是安全的占位文件。

只有在公司明确允许 MCP，并且你知道 server 来源可信时，才往这里添加配置。更多说明见 [docs/mcp.md](docs/mcp.md)。

## 多项目 workspace 怎么办

如果一个 VS Code workspace 里有多个独立 Git 仓库，建议每个仓库各自安装一份：

```text
project-a/
  .github/
  .vscode/
project-b/
  .github/
  .vscode/
```

不要指望 workspace 外层的 `.github` 自动作用到所有仓库。

如果是 monorepo，建议把模板放在 monorepo 根目录：

```text
repo-root/
  .github/
  .vscode/
  apps/
  services/
  packages/
```

然后用 `copilot-instructions.md` 描述整体规则。后续如果需要更细，可以再加更具体的 instructions 文件。

## 常见问题

### 1. 为什么我在 VS Code 里看不到 agents？

先检查这几个点：

- VS Code 打开的是目标仓库根目录。
- 目标仓库里存在 `.github/agents/*.agent.md`。
- GitHub Copilot Chat 已安装并登录。
- 运行过 `Chat: Open Customizations`。
- 必要时重启 VS Code。

### 2. prompts 和 agents 有什么区别？

`prompts` 是快捷任务，例如 `/review-risk`。

`agents` 是角色，例如 `reviewer`。

简单说：

```text
prompt = 让 Copilot 做什么任务
agent = 让 Copilot 用什么角色做事
```

### 3. 这个模板会影响 GitHub Actions 吗？

不会。安装脚本不会复制 `.github/workflows`，所以不会改 CI/CD。

### 4. 安装脚本会覆盖我的文件吗？

默认不会。已有文件会显示 `跳过已有文件`。

只有传入 `-Force` 或 `--force` 才会覆盖。

### 5. Windows 上 Git Bash 和 PowerShell 选哪个？

都可以。

如果你在 PowerShell 里工作，用：

```powershell
.\scripts\install.ps1 -Destination D:\path\to\repo
```

如果你在 Git Bash 里工作，用：

```bash
bash scripts/install.sh --destination /d/path/to/repo
```

Windows 上建议从 Git Bash 终端里运行 `install.sh`，不要在普通 PowerShell 里直接运行 `bash`，因为它可能指向 WSL 或 Windows 的 bash shim。

### 6. 我应该把这个模板提交到每个业务仓库吗？

安装后的 `.github` 和 `.vscode` 可以提交到业务仓库，这样团队成员能共享同一套 Copilot 规则。

这个模板仓库本身也可以放到公司内部 GitHub，作为统一源头维护。

## 升级建议

建议团队采用这个节奏：

1. 模板仓库维护通用 prompts 和 agents。
2. 业务仓库维护自己的 `copilot-instructions.md`。
3. 更新模板后，先对目标仓库执行 dry run。
4. 确认差异后再安装。
5. 需要覆盖时才使用 force。
