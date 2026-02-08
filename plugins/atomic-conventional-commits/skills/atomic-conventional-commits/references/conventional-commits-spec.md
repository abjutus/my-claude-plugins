# Conventional Commits 1.0.0 完整規格

來源：[conventionalcommits.org](https://www.conventionalcommits.org/en/v1.0.0/)

## 結構

```
<type>[optional scope]: <description>

[optional body]

[optional footer(s)]
```

## 16 條規則

1. commit 必須以 type 開頭（名詞），可選 scope、可選 `!`，必須接冒號和空格
2. `feat` 用於新功能
3. `fix` 用於修復錯誤
4. scope 放在 type 後的括號中，如 `fix(parser):`
5. description 緊接在冒號空格之後
6. body 在 description 之後空一行開始
7. body 格式自由，可有多段落
8. footer 在 body 之後空一行；格式為 `word-token: value` 或 `word-token #value`
9. footer token 用連字號替代空格，如 `Acked-by`（例外：`BREAKING CHANGE`）
10. footer value 可含空格和換行，遇到下一個 footer token 時結束
11. 破壞性變更在 type/scope 前綴或 footer 中標示
12. footer 格式：`BREAKING CHANGE: description`
13. 前綴格式：type 後加 `!`，此時 footer 非必要
14. 允許 `feat` 和 `fix` 以外的 type
15. 除了 `BREAKING CHANGE` 必須大寫外，其餘不區分大小寫
16. footer 中 `BREAKING-CHANGE` 等同 `BREAKING CHANGE`

## 範例

### 基本 commit

```
feat: allow provided config object to extend other configs
```

### 帶 scope

```
feat(lang): add Polish language
```

### 帶破壞性變更（`!` 標記）

```
feat!: send an email to the customer when a product is shipped
```

### 帶 scope + 破壞性變更

```
feat(api)!: send an email to the customer when a product is shipped
```

### 帶 body 和多個 footer

```
fix: prevent racing of requests

Introduce a request id and a reference to latest request. Dismiss
incoming responses other than from latest request.

Remove timeouts which were used to mitigate the racing issue but are
obsolete now.

Reviewed-by: Z
Refs: #123
```

### 帶 BREAKING CHANGE footer

```
feat: allow provided config object to extend other configs

BREAKING CHANGE: `extends` key in config file is now used for
extending other config files
```

### 同時用 `!` 和 BREAKING CHANGE footer

```
chore!: drop support for Node 6

BREAKING CHANGE: use JavaScript features not available in Node 6.
```

## SemVer 對應

| Commit 內容       | SemVer 版號    |
| ----------------- | -------------- |
| `fix` type        | PATCH（0.0.x） |
| `feat` type       | MINOR（0.x.0） |
| `BREAKING CHANGE` | MAJOR（x.0.0） |

## 為什麼使用 Conventional Commits

- 自動產生 CHANGELOG
- 自動決定語意版號升級
- 向團隊和利害關係人傳達變更性質
- 觸發建置和發布流程
- 結構化的 commit 歷史方便探索

## 常見問題

- **大小寫**：建議團隊統一，如 type 全小寫、description 小寫開頭
- **拼錯 type**：提交前修正；已提交可用 `git rebase -i` 修改
- **與 SemVer 的關係**：commit 應描述程式碼變更對消費者的影響
- **Revert**：建議使用 `revert` type，body 引用被還原的 commit SHA
