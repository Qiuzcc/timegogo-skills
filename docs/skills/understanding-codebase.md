# Understanding Codebase

[返回 Skills 索引](../../README.md)

[understanding-codebase](../../.agents/skills/understanding-codebase/SKILL.md) 是我为阅读已有代码库编写的独立技能。它默认以只读方式查看源码，结合文件路径和代码符号讲解，方便我回到源码核对结论。

## 使用模式

可以从项目全貌开始，也可以直接带着一个具体问题进入相应模式。

| 模式 | 示例问题 |
| --- | --- |
| [全局探索](../../.agents/skills/understanding-codebase/references/modes/explore.md) | 刚接手这个项目，应该先读哪几个入口文件？ |
| [模块深入](../../.agents/skills/understanding-codebase/references/modes/deep-dive.md) | 哪个模块负责维护登录状态？哪些组件依赖它？ |
| [流程追踪](../../.agents/skills/understanding-codebase/references/modes/trace.md) | 登录后的第一个请求是怎么带上身份信息的？ |
| [理解检验](../../.agents/skills/understanding-codebase/references/modes/teach-back.md) | 我来复述登录流程，你能对照源码指出我遗漏的环节吗？ |
