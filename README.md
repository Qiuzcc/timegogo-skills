# timegogo-skills

我日常使用、维护和迭代的 Agent Skills 集合。

## Skills

### 01 · Superpowers

**软件开发工作流技能包**

从澄清需求、设计方案到编写代码、验证结果和交付，按任务选择合适的开发步骤。

- **来源**　社区开源项目，个人定制
- **适用场景**　功能开发、方案设计、故障排查、代码审查
- **包含技能**　15 个

[查看技能包介绍](docs/skills/superpowers.md) · [查看入口技能](.agents/skills/using-superpowers/SKILL.md) · [上游项目](https://github.com/obra/superpowers)

### 02 · Understanding Codebase

**代码库理解与学习技能**

从项目全貌或具体问题出发，结合源码理解模块如何协作、数据如何流转，并检验自己的理解。

- **来源**　个人原创
- **适用场景**　接手项目、学习架构、追踪源码、检验理解
- **包含技能**　1 个

[查看技能介绍](docs/skills/understanding-codebase.md) · [查看入口技能](.agents/skills/understanding-codebase/SKILL.md)

## 使用 npx skills

以下命令以 Codex 为例，使用 Node.js 22.20.0 或更高版本。先查看仓库中可安装的技能，下面这条命令只列出技能，不会安装。

```sh
npx skills add Qiuzcc/timegogo-skills --list
```

### 安装

按需选择一个范围和一条安装命令。CLI 按单个技能识别仓库内容，单独安装 `using-superpowers` 只会安装入口。按当前仓库结构，排除 `understanding-codebase` 即可安装整套 Superpowers。

**项目级** · 在目标项目根目录运行，安装到该项目的 `.agents/skills/`。请在使用技能的项目中执行，避免覆盖本仓库的技能源码。

```sh
# 全部技能
npx skills add Qiuzcc/timegogo-skills -a codex -p --skill '*'

# 仅 Superpowers
npx skills add Qiuzcc/timegogo-skills -a codex -p --skill '*' --exclude understanding-codebase

# 仅 Understanding Codebase
npx skills add Qiuzcc/timegogo-skills -a codex -p --skill understanding-codebase
```

**全局** · 在任意目录运行，安装到当前用户的 `~/.agents/skills/`，供多个项目使用。

```sh
# 全部技能
npx skills add Qiuzcc/timegogo-skills -a codex -g --skill '*'

# 仅 Superpowers
npx skills add Qiuzcc/timegogo-skills -a codex -g --skill '*' --exclude understanding-codebase

# 仅 Understanding Codebase
npx skills add Qiuzcc/timegogo-skills -a codex -g --skill understanding-codebase
```

### 更新与卸载

项目级命令在目标项目根目录运行。更新时省略技能名会更新该范围内由 CLI 管理的所有技能，包括其他仓库的技能。

| 操作 | 项目级 | 全局 |
| --- | --- | --- |
| 查看已安装技能 | `npx skills list` | `npx skills list -g` |
| 更新全部技能 | `npx skills update -p` | `npx skills update -g` |
| 更新单个技能 | `npx skills update understanding-codebase -p` | `npx skills update understanding-codebase -g` |
| 卸载单个技能 | `npx skills remove understanding-codebase -a codex` | `npx skills remove understanding-codebase -a codex -g` |
| 交互选择要卸载的技能 | `npx skills remove -a codex` | `npx skills remove -a codex -g` |

卸载整套 Superpowers 时，可在交互列表中选择[技能包索引](docs/skills/superpowers.md)中的所有技能。更多选项见 [skills CLI 命令文档](https://github.com/vercel-labs/skills/blob/main/docs/commands.md)。

## 本地校验

在仓库根目录运行以下命令，需要 Ruby 2.6 或更高版本及其标准库。

```sh
./scripts/validate.sh
```

脚本检查每个技能目录下的 `SKILL.md`，要求 YAML 中的 `name` 和 `description` 是非空字符串，且名称唯一、与目录名一致。README 应链接到每个技能详情页，所有详情页合起来应覆盖全部技能入口。

脚本还检查 README、详情页和技能文档中的单行 Markdown 本地链接，以及技能文档中用反引号标注的 `references/`、`scripts/` 和 `assets/` 文件路径。它跳过围栏代码块、外部网址和页内锚点。

校验通过时退出码为 `0`，发现问题时列出位置并返回 `1`。

## 许可证

本仓库的原创内容及有权授权的修改采用 [MIT 许可证](LICENSE)。Superpowers 保留上游的 MIT 许可证和版权声明。详见[第三方内容与许可声明](THIRD_PARTY_NOTICES.md)。
