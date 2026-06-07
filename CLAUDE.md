# Boss直聘招聘简报工作流

## 项目概述

这是一个基于 Claude Code 的 Boss直聘招聘自动化工具。通过 boss CLI 和飞书 lark-cli，实现：
- 推荐牛人库的智能化筛选和打招呼
- 候选人简历自动 OCR 识别和评估
- 招聘简报生成和飞书推送

## 核心工具

| 工具 | 用途 |
|------|------|
| `boss` CLI (`@joohw/boss-cli`) | Boss直聘浏览器自动化 |
| `lark-cli` (`@larksuite/cli`) | 飞书云文档/多维表格/机器人 |
| `node` | 飞书消息发送脚本依赖 |
| PowerShell | 浏览器翻页/滚动模拟 |

## 工作流

1. **确认岗位** — 询问要筛选哪个岗位，读取或记录筛选标准
2. **读取列表** — `boss recommend <岗位>` 获取过滤后的候选人
3. **逐个评估** — 每个候选人点开在线简历 → OCR 读取 → 随机 30-60s 阅读 → 决策
4. **打招呼/跳过** — 合适的 `boss greet`，不合适的跳过不操作
5. **终止简报** — 用户说「停」时输出汇总

## 安全规则

- 不合适的人选只跳过，不点"不合适"按钮
- 工作 15 分钟休息 5 分钟
- 任何异常（登录失效、验证码）立即停止
- 每天打招呼控制在合理范围内

## 相关文件

- `skills/boss-daily-brief/SKILL.md` — 完整 Skill 定义
- `skills/boss-daily-brief/screening-criteria.json` — 各岗位筛选标准
- `.claude/settings.json` — Claude Code 权限和安全配置
