# Superpowers

[返回 Skills 索引](../../README.md)

从 [using-superpowers](../../.agents/skills/using-superpowers/SKILL.md) 进入。它会根据当前开发任务判断哪些技能适用。比如，修复缺陷时可以先定位根因，再用失败测试复现问题，最后运行验证命令确认修复效果。

## 子技能索引

| 场景 | 技能 | 用途 |
| --- | --- | --- |
| 入口 | [using-superpowers](../../.agents/skills/using-superpowers/SKILL.md) | 判断何时启用技能包及如何选择技能 |
| 设计 | [brainstorming](../../.agents/skills/brainstorming/SKILL.md) | 澄清需求、比较方案并确定设计 |
| 规划 | [writing-plans](../../.agents/skills/writing-plans/SKILL.md) | 将设计拆成可执行、可验证的任务 |
| 环境 | [using-git-worktrees](../../.agents/skills/using-git-worktrees/SKILL.md) | 为开发任务准备隔离的工作区 |
| 执行 | [executing-plans](../../.agents/skills/executing-plans/SKILL.md) | 在当前会话中直接执行计划 |
| 执行 | [subagent-driven-development](../../.agents/skills/subagent-driven-development/SKILL.md) | 将计划中的任务分配给子代理并审查结果 |
| 并行 | [dispatching-parallel-agents](../../.agents/skills/dispatching-parallel-agents/SKILL.md) | 并行处理互不依赖的任务 |
| 调试 | [systematic-debugging](../../.agents/skills/systematic-debugging/SKILL.md) | 复现问题、收集证据并定位根因 |
| 测试 | [test-driven-development](../../.agents/skills/test-driven-development/SKILL.md) | 先用失败测试描述预期行为，再实现或修复 |
| 审查 | [requesting-code-review](../../.agents/skills/requesting-code-review/SKILL.md) | 发起代码审查，核对实现与需求 |
| 审查 | [receiving-code-review](../../.agents/skills/receiving-code-review/SKILL.md) | 核实审查意见并处理反馈 |
| 验证 | [verification-before-completion](../../.agents/skills/verification-before-completion/SKILL.md) | 在声明完成前运行验证命令并检查结果 |
| 交付 | [finishing-a-development-branch](../../.agents/skills/finishing-a-development-branch/SKILL.md) | 选择开发分支的合并、提交 PR 或保留方式 |
| 维护 | [diagnosing-superpowers](../../.agents/skills/diagnosing-superpowers/SKILL.md) | 分析会话中技能未触发、重复工作等问题 |
| 维护 | [writing-skills](../../.agents/skills/writing-skills/SKILL.md) | 编写、修改和验证技能 |
