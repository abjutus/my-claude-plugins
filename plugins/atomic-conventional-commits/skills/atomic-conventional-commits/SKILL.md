---
name: atomic-conventional-commits
description: PROACTIVE SKILL — After completing each independent logical change (creating files, implementing features, fixing bugs, refactoring, updating docs, adding tests), IMMEDIATELY stage relevant files and create an atomic commit. Do NOT accumulate changes or wait until the end. Also use when deciding how to split changes into commits, or when a commit is too large or mixes unrelated changes.
---

# 原子化 Conventional Commits

## 核心行為（必須遵守）

**每完成一個獨立的邏輯變更，立即 commit。不要累積變更。**

工作節奏應為：修改 → commit → 修改 → commit，而非：修改 → 修改 → 修改 → 最後才 commit。

### 何時 commit

- 建立新檔案後
- 完成一個功能後
- 修復一個 bug 後
- 完成一次重構後
- 更新文件後
- 新增或修改測試後
- 修改設定檔後

### 何時不 commit

- 變更尚未完成（半成品不 commit）
- 連續修改同一個邏輯單元中（等到該單元完成再 commit）

## Commit 訊息格式

```
<type>(<scope>): <description>

[optional body]

[optional footer(s)]
```

**type（必填）：**

| type       | 用途               | SemVer |
| ---------- | ------------------ | ------ |
| `feat`     | 新功能             | MINOR  |
| `fix`      | 修復錯誤           | PATCH  |
| `refactor` | 重構（不改行為）   | —      |
| `docs`     | 文件               | —      |
| `style`    | 格式（不影響邏輯） | —      |
| `test`     | 測試               | —      |
| `perf`     | 效能改善           | —      |
| `build`    | 建置系統 / 依賴    | —      |
| `ci`       | CI 設定            | —      |
| `chore`    | 雜項維護           | —      |

**破壞性變更：** 在 type 後加驚嘆號（如 feat!:）或在 footer 加上 BREAKING CHANGE: 描述，對應 SemVer MAJOR。

**scope（選填）：** 影響範圍，如 `feat(auth):`、`fix(parser):`

**description（必填）：** 祈使句、小寫開頭、不加句號

## 原子化原則

**一個 commit = 一個邏輯變更，不可再分割。**

### 判斷標準

問自己：「這個 commit 能不能用一句話描述？」如果需要用「和」連接兩件事，就該拆。

| 情境                  | 拆法                                 |
| --------------------- | ------------------------------------ |
| 新功能 + 修復無關 bug | 分成 `feat` + `fix` 兩個 commit      |
| 重構 + 行為變更       | 先 `refactor`，再 `feat` 或 `fix`    |
| 格式調整 + 邏輯修改   | 先 `style`，再對應 type              |
| 多個獨立 bug 修復     | 每個 bug 一個 `fix` commit           |
| 新功能 + 對應測試     | 同一個 `feat` commit（測試跟隨功能） |

### 好的拆分

```
feat(cart): add coupon code input field
fix(email): correct broken template links
refactor(scheduler): extract email queue logic
```

### 不好的拆分

```
# ❌ 混合多個不相關變更
feat: add coupons, fix email links, refactor scheduler

# ❌ 過度細碎，失去脈絡
style: add space after if
style: add space after for
style: add space after while
```

## Staging 策略

- 使用 `git add <specific-files>` 只加入與當前邏輯變更相關的檔案
- 不要使用 `git add -A` 或 `git add .`，避免混入無關變更
- 如果同一檔案包含多個邏輯變更，使用 `git add -p` 互動式暫存

## 自我檢查

提交前確認：

1. 能用一句話描述這個 commit 嗎？
2. 所有變更都指向同一個目的嗎？
3. 有沒有混入不相關的修改？
4. commit 後專案能正常建置嗎？
5. 訊息是否符合 `type(scope): description` 格式？

完整 Conventional Commits 規格：見 [references/conventional-commits-spec.md](references/conventional-commits-spec.md)
