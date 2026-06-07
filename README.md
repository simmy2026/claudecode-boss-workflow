# Boss直聘 · Claude Code 招聘自动化工作流

基于 [Claude Code](https://claude.ai/code) 的 Boss直聘招聘智能筛选工具。模拟真人 HR 操作——逐个浏览在线简历、自动评估匹配度、合适人选一键打招呼。

## 功能

- **推荐牛人库智能筛选** — 按岗位自定义标准，逐人 OCR 评估
- **真人仿真浏览** — 随机 30-60s 阅读停留、箭头翻页、鼠标滚轮加载
- **飞书集成**（可选）— 简历简报自动写入云文档 + 多维表格 + 机器人推送
- **多岗位支持** — 筛选标准持久化，切换岗位自动匹配规则

## 快速开始

> 详细部署步骤见 **[SETUP.md](SETUP.md)**

### 1. 克隆仓库

```bash
git clone <your-repo-url>
cd boss-daily-brief
```

### 2. 安装依赖

```bash
npm install -g @joohw/boss-cli @larksuite/cli
```

### 3. 配置 Claude Code

将 `.claude/settings.json` 复制到 `~/.claude/settings.json`：

```bash
cp .claude/settings.json ~/.claude/settings.json
```

然后编辑 `~/.claude/settings.json`，替换所有 `YOUR_*_HERE` 占位符：

| 占位符 | 说明 |
|--------|------|
| `YOUR_DEEPSEEK_API_KEY_HERE` | DeepSeek API Key |
| `YOUR_BAIDU_OCR_API_KEY_HERE` | 百度 OCR API Key（免费 500次/天） |
| `YOUR_BAIDU_OCR_SECRET_KEY_HERE` | 百度 OCR Secret Key |

### 4. 安装 Skill

将 skill 目录链接到 Claude Code：

```bash
cp -r skills/boss-daily-brief ~/.claude/skills/boss-daily-brief
```

### 5. 登录

启动 Claude Code，说：

```
boss init
```

按提示完成 Boss直聘登录、飞书授权、筛选标准配置。

### 6. 开始使用

```
帮我筛选岗位
```

Claude 会问你筛选哪个岗位、确认标准，然后自动开始。

## 项目结构

```
.
├── CLAUDE.md                     # Claude 项目指引
├── README.md
├── SETUP.md                      # 详细部署指南
├── .claude/
│   └── settings.json             # Claude Code 配置模板
└── skills/
    └── boss-daily-brief/
        ├── SKILL.md              # Skill 完整定义
        ├── screening-criteria.json # 岗位筛选标准
        ├── config.example.json   # 飞书配置模板
        ├── scripts/
        │   ├── send-feishu-msg.js  # 飞书消息发送
        │   ├── scroll-next.ps1     # 简历翻页
        │   ├── scroll-mouse.ps1    # 列表滚动
        │   └── scroll-list.ps1     # 列表翻页
        └── references/
            └── table-field-options.md
```

## 安全

- 全程模拟真人操作节奏
- 不合适人选不点"不合适"按钮
- 工作 15 分钟，休息 5 分钟
- 任何异常立即停止

## License

MIT
