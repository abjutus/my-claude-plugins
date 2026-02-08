# My Claude Plugins

Personal plugin marketplace for Claude Code.

## Plugins

| Plugin                          | Description                                           |
| ------------------------------- | ----------------------------------------------------- |
| **language-zh-hant-tw**         | 繁體中文（臺灣）用語規範，確保輸出符合臺灣母語者習慣  |
| **google-eng-practices**        | Google 工程實踐 Code Review 指南（Reviewer + Author） |
| **atomic-conventional-commits** | 原子化 Conventional Commits 規範                      |
| **supermemory-mcp-setup**       | Supermemory MCP 與 Claude Code 整合設定指南           |
| **auto-formatter**              | 自動格式化檔案，未支援的檔案類型會提醒使用者實作       |

## Installation

```bash
# Add marketplace
/plugin marketplace add alanaudi/my-claude-plugins

# Install individual plugins
/plugin install language-zh-hant-tw@my-claude-plugins
/plugin install google-eng-practices@my-claude-plugins
/plugin install atomic-conventional-commits@my-claude-plugins
/plugin install supermemory-mcp-setup@my-claude-plugins
/plugin install auto-formatter@my-claude-plugins
```
