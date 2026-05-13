# MCP 配置

这个模板包含一个空的 workspace 级 MCP 配置：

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

空配置不会启用任何 MCP server。即使公司暂时不允许 MCP，也可以保留这个文件，等安全策略明确后再添加 server。

## 什么时候添加 MCP

只添加公司批准、来源可信的 MCP server。尤其是本地 `stdio` 类型的 MCP server，通常可以在开发者机器上执行命令，所以共享配置前要检查：

- 使用的包或脚本来源是否可信。
- `command` 和 `args` 是否安全。
- 是否会读写敏感文件。
- 是否通过 `envFile` 或 `inputs` 管理密钥，而不是把密钥写死在配置里。

## 远程 MCP 示例

```json
{
  "servers": {
    "internalDocs": {
      "type": "http",
      "url": "https://example.internal/mcp"
    }
  },
  "inputs": []
}
```

## 本地 stdio MCP 示例

```json
{
  "servers": {
    "projectDocs": {
      "type": "stdio",
      "command": "python",
      "args": ["tools/mcp/project_docs_server.py"],
      "envFile": "${workspaceFolder}/.env"
    }
  },
  "inputs": []
}
```

不要硬编码 API key、password、token。优先使用 `inputs` 或 `envFile`。
