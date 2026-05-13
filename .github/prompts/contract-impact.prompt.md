---
name: contract-impact
description: 修改前分析 API、数据、行为和兼容性影响。
agent: architect
---

请在实现前分析这次请求对契约和兼容性的影响。

回答：

- 哪个 source of truth 控制这个行为。
- 哪些模块、测试、文档、配置文件可能需要修改。
- 这是向后兼容变更，还是 breaking change。
- 是否影响数据、API、认证、权限或部署行为。
- 应该用哪些测试保护这次变更。
- 需要说明哪些 rollout 或 rollback 风险。

除非用户明确要求实现，否则不要编辑文件。
