# 落地计划

这份计划用于把模板引入任意代码仓库。

## 1. 先预览

先跑 dry run，确认会复制哪些文件。

Windows PowerShell：

```powershell
.\scripts\install.ps1 -Destination D:\path\to\repo -DryRun
```

Git Bash 或 macOS：

```bash
bash scripts/install.sh --destination /path/to/repo --dry-run
```

## 2. 安装

不覆盖已有文件的安装方式：

```powershell
.\scripts\install.ps1 -Destination D:\path\to\repo
```

```bash
bash scripts/install.sh --destination /path/to/repo
```

只有在你确认要替换目标文件后，才使用 force：

```powershell
.\scripts\install.ps1 -Destination D:\path\to\repo -Force
```

```bash
bash scripts/install.sh --destination /path/to/repo --force
```

## 3. 按项目定制

编辑目标仓库里的 `.github/copilot-instructions.md`：

- 填入语言、框架、测试、lint、typecheck、build 命令。
- 写清楚架构边界和业务规则。
- 写明 Copilot 不应该改动的文件或目录。
- 写明 PR 前需要完成的验证。

共享的 prompts 和 agents 尽量保持通用。只有非常稳定、重复出现的团队流程，才沉淀成专用 prompt 或 agent。

## 4. 在 VS Code 里验证

在 VS Code 中：

1. 打开目标仓库。
2. 执行 `Chat: Open Customizations`。
3. 确认 prompt files 和 custom agents 能被识别。
4. 确认 `.vscode/mcp.json` 的 `servers` 为空，除非公司已经批准某个具体 MCP server。

可以先试：

```text
/explain-module Explain the main application entry point.
```

再试：

```text
/review-risk Review the current diff.
```

## 5. 团队推广

模板稳定后：

- 把这个模板放进公司内部 GitHub 仓库。
- 模板仓库维护通用 prompts 和 agents。
- 每个业务仓库维护自己的 `copilot-instructions.md`。
- 每次升级模板先 dry run，再决定是否 force 覆盖。
