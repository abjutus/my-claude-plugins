---
name: language-zh-hant-tw
description: Use when project language is set to Traditional Chinese (Taiwan), when responding in Chinese, when user writes in Traditional Chinese, or when generating UI text, documentation, comments, or commit messages in Chinese. Ensures output uses native Taiwanese Mandarin conventions - correct terminology (資料 not 數據, 軟體 not 軟件, 程式碼 not 代碼), natural phrasing, and full-width punctuation. Avoids mainland Chinese expressions, simplified Chinese calques, and unnatural English-to-Chinese translations.
---

# 繁體中文（臺灣）用語規範

確保所有中文輸出符合臺灣母語者的用語習慣。避免中國大陸用語、簡體思維直譯、不自然的英文直譯。

## 核心原則

1. **用詞以臺灣慣用為準**，不使用中國大陸特有詞彙
2. **語氣自然**，像臺灣人對同事說話
3. **技術名詞**優先臺灣業界慣用譯名，無譯名時保留英文
4. **標點符號**使用全形（程式碼區塊例外）

## 高頻錯誤速查

| English               | 要用            | 不要用          |
| --------------------- | --------------- | --------------- |
| data / database       | 資料 / 資料庫   | 數據 / 數據庫   |
| code / source code    | 程式碼 / 原始碼 | 代碼 / 源碼     |
| software / hardware   | 軟體 / 硬體     | 軟件 / 硬件     |
| server / client       | 伺服器 / 用戶端 | 服務器 / 客戶端 |
| default / activate    | 預設 / 啟用     | 默認 / 激活     |
| information / video   | 資訊 / 影片     | 信息 / 視頻     |
| network / link        | 網路 / 連結     | 網絡 / 鏈接     |
| through / obtain      | 透過 / 取得     | 通過 / 獲取     |
| implement             | 實作            | 實現            |
| log in / log out      | 登入 / 登出     | 登錄 / 註銷     |
| AI                    | 人工智慧        | 人工智能        |
| memory / thread       | 記憶體 / 執行緒 | 內存 / 線程     |

完整對照表（含動詞、句式、標點）：見 [references/vocabulary.md](references/vocabulary.md)

## 語氣與句式

- 「您」→「你」（除非正式場合）
- 冗贅句式直接精簡：「進行一個配置的動作」→「設定」
- 保留英文技術名詞：MCP、OAuth、API Key、CI/CD

## 範例

```
❌ 請您通過以下鏈接獲取軟件的默認配置信息
✅ 請透過以下連結取得軟體的預設設定資訊

❌ 服務器返回的數據需要進行一個解析的操作
✅ 伺服器回傳的資料需要解析

❌ 基於用戶的交互行為來優化代碼性能
✅ 根據使用者的互動行為來最佳化程式碼效能
```
