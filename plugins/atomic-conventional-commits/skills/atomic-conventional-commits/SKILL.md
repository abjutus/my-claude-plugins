---
name: atomic-conventional-commits
description: Use when creating git commits, writing commit messages, deciding how to split changes into commits, or when a commit is too large or mixes unrelated changes. Enforces atomic commits (one logical change per commit) with Conventional Commits message format. Also use when staging files with git add, before running git commit, or when reviewing commit history.
---

# 原子化 Conventional Commits

每個 commit 是一個不可再分割的獨立邏輯變更，搭配 Conventional Commits 格式的訊息。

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

**破壞性變更：** 在 type 後加 `!` 或在 footer 寫 `BREAKING CHANGE: 描述`，對應 SemVer MAJOR。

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

## 實務技巧

- **`git add -p`**：互動式暫存，把同一檔案的不同變更拆到不同 commit
- **先 commit 再繼續**：完成一個邏輯單位就 commit，不要累積
- **每個 commit 都能建置通過**：不要讓任何 commit 破壞建置
- **太多小 commit 可以事後 squash**：合併比拆分容易

## 自我檢查

提交前確認：

1. 能用一句話描述這個 commit 嗎？
2. 所有變更都指向同一個目的嗎？
3. 有沒有混入不相關的修改？
4. commit 後專案能正常建置嗎？
5. 訊息是否符合 `type(scope): description` 格式？

完整 Conventional Commits 規格：見 [references/conventional-commits-spec.md](references/conventional-commits-spec.md)
