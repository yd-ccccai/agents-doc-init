# agents-doc-init

独立发布的 `agents-doc-init` skill，用于为仓库建立并持续维护面向 AI coding agent 的文档体系。

[English README](README.md)

## Claude Code 安装

```bash
cp -r skills/agents-doc-init ~/.claude/skills/
```

## Agent Skills 安装

> 适用于 [agentskills.io](https://agentskills.io/home) 规范

```bash
npx skills add https://github.com/yd-ccccai/agents-doc-init.git
```

## 可用 skills

### agents-doc-init

用于为仓库建立并持续维护面向 AI coding agent 的文档体系。当用户需要初始化或刷新 AGENTS.md、README.md、docs/index.md、docs/log.md、就近 AGENTS.md 与对应的 `CLAUDE.md` 导入兼容文件，并为后续变更加入持续校验时使用。

## Skill 结构

每个 skill 包含：

- `SKILL.md` - Agent 操作指南
- `references/` - 额外的文档
- `scripts/` - 自动化脚本
