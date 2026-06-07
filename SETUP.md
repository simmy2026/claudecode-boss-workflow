# 部署指南

## 前置条件

- Windows 10/11（PowerShell 5.1+）
- [Node.js](https://nodejs.org) 18+
- [Git Bash](https://git-scm.com)（Claude Code 默认 shell）
- [Claude Code](https://claude.ai/code) 已安装

## Step 1：克隆仓库

```bash
git clone <your-repo-url>
cd boss-daily-brief
```

## Step 2：安装 CLI 工具

```bash
npm install -g @joohw/boss-cli
npm install -g @larksuite/cli
```

验证安装：

```bash
boss --version
lark-cli --version
node --version
```

## Step 3：配置 Claude Code

### 3.1 复制配置文件

```bash
cp .claude/settings.json ~/.claude/settings.json
```

### 3.2 填入 API 密钥

编辑 `~/.claude/settings.json`，替换以下占位符：

| 占位符 | 获取方式 |
|--------|----------|
| `YOUR_DEEPSEEK_API_KEY_HERE` | [DeepSeek 开放平台](https://platform.deepseek.com) → API Keys |
| `YOUR_BAIDU_OCR_API_KEY_HERE` | [百度智能云](https://console.bce.baidu.com/ai/#/ai/ocr/overview/index) → 创建应用 → 文字识别 |
| `YOUR_BAIDU_OCR_SECRET_KEY_HERE` | 同上 |

> 百度 OCR 每天 500 次免费额度，足够日常使用。

### 3.3 验证配置

打开 Claude Code，运行：

```
echo "配置完成"
```

如果没有异常提示，说明配置正确。

## Step 4：安装 Skill

```bash
mkdir -p ~/.claude/skills
cp -r skills/boss-daily-brief ~/.claude/skills/boss-daily-brief
```

## Step 5：初始化

在 Claude Code 中说：

```
boss init
```

按提示完成：

1. **Boss直聘登录** — CLI 会打开浏览器，扫码/账号登录
2. **飞书授权** — 打开授权链接，确认权限
3. **飞书资源配置** — 自动创建云文档文件夹、多维表格
4. **筛选标准** — 按提示输入

## Step 6：首次使用

在 Claude Code 中说：

```
帮我筛选岗位
```

Claude 会：
1. 询问要筛选哪个岗位（如果是新岗位，会记录你的筛选标准）
2. 请你在 Boss 页面设置筛选条件（年龄/时间等）
3. 读取候选人列表，逐个评估
4. 合适的自动打招呼，不合适的跳过

说「停」即可终止并输出简报。

## 权限说明

`~/.claude/settings.json` 中的关键配置：

```json
{
  "permissions": {
    "allow": [
      "Bash(boss *)",       // 允许 boss CLI 命令
      "Bash(powershell *)", // 允许 PowerShell 翻页脚本
      "Bash(sleep *)",      // 允许等待计时
      "Bash(echo *)",
      "Bash(grep *)",
      "Bash(head *)",
      "Bash(wc *)"
    ],
    "defaultMode": "bypassPermissions"  // 免逐条审批
  }
}
```

> ⚠️ `bypassPermissions` 会跳过所有权限提示。仅在你信任的仓库中使用。

## 常见问题

| 问题 | 解决 |
|------|------|
| boss login 后仍提示未登录 | 确保登录的浏览器窗口是 boss CLI 打开的（不是手动打开的 Chrome） |
| OCR 不识别 | 检查百度 OCR 密钥是否正确，免费额度是否用完 |
| 飞书授权过期 | 运行 `lark-cli auth login --domain all` 重新授权 |
| PowerShell 脚本被拦截 | 运行 `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned` |

## 更新筛选标准

编辑 `~/.claude/skills/boss-daily-brief/screening-criteria.json`，添加新岗位或修改现有标准。

格式：

```json
{
  "新岗位名": {
    "age_limit": 45,
    "must_have": ["要求1", "要求2"],
    "prefer": ["加分项1"],
    "skip": ["排除项1"],
    "location": "不限"
  }
}
```
