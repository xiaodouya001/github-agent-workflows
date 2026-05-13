# 仓库级 Copilot Instructions

这份文件是 GitHub Copilot Chat、prompt files 和 custom agents 的仓库级基线。复制到目标仓库后，请把 TODO 部分替换成项目真实信息。

## 项目上下文

- 主要语言 / runtime：TODO
- 框架或核心库：TODO
- 包管理 / 构建工具：TODO
- 测试命令：TODO
- lint / typecheck 命令：TODO
- 部署目标：TODO

## 默认工作方式

- 改代码前先阅读相关源码、测试、文档和配置。
- 优先做小而聚焦的行为变更，避免顺手大重构。
- 遵循现有架构、命名、格式和测试风格。
- 除非任务明确要求 breaking change，否则保持公开 API、配置名、数据迁移和兼容行为稳定。
- 不要改动生成文件、本地密钥、虚拟环境、构建产物、缓存或依赖锁文件，除非任务明确需要。
- 行为变化时，同步更新测试和相关文档。

## 工程规则

- 优先使用仓库已有 helper、fixture、公共 API 和代码模式。
- 只有在能减少真实重复或澄清稳定流程时，才新增抽象。
- 测试优先保护用户可见行为和重要内部契约。
- 修 bug 时，尽量先补能复现问题的回归测试，再改实现。
- 高风险变更需要说明 rollout、rollback、数据、安全和兼容性影响。

## 验证

优先使用项目本地命令。把下面 TODO 替换成真实命令：

```bash
TODO: test command
TODO: lint command
TODO: typecheck command
TODO: build command
```

如果本地无法运行某个检查，需要说明原因，并给出下一步最接近的验证方式。
