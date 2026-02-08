# Author 指南 — 詳細版

## 撰寫好的 CL 描述

CL 描述是版本控制歷史的永久紀錄，未來可能被數百人閱讀。

### 結構

**第一行：** 簡短摘要，祈使句，後接空行

```
Delete the FizzBuzz RPC and replace it with the new system.
```

不要用進行式：
- ❌ Deleting the FizzBuzz RPC and replacing it...
- ✅ Delete the FizzBuzz RPC and replace it...

**本文：**
- 說明要解決的問題
- 為什麼這個方案最好
- 已知的限制
- 背景：bug 編號、基準測試結果、設計文件連結
- 外部連結可能因權限或保留政策而失效，重要資訊要寫在描述中

### 不及格範例

- 「Fix bug」
- 「Fix build」
- 「Add patch」
- 「Moving code from A to B」
- 「Phase 1」
- 「Add convenience functions」
- 「kill weird URLs」

### 好的範例

**功能變更：**
> RPC: Remove size limit on RPC server message freelist.
>
> Servers like FizzBuzz have very large messages and would benefit from reuse. Make the freelist larger, and add a goroutine that frees the freelist entries slowly over time, so that idle servers eventually release all freelist entries.

**重構：**
> Construct a Task with a TimeKeeper to use its TimeStr and Now methods.
>
> Add a Now method to Task, so the borglet() getter method can be removed (which was only used by OOM498 to call borglet's Now method). This replaces the methods on Borglet that delegate to a TimeKeeper.
>
> Allowing Tasks to supply Now is a step toward eliminating the dependency on Borglet. Eventually, collaborators that depend on borglet's Now method will be changed to use a Task instead.

**小 CL 的脈絡補充：**
> Create a Python3 build rule for status.py.
>
> This allows consumers who are already using this as in Python3 to depend on a rule that is next to the original status build rule instead of somewhere in their own tree. It encourages new consumers to use Python3 if they can, instead of Python2, and significantly simplifies some automated build file refactoring tools being worked on currently.

### 標籤

標籤是選擇性的分類標記，格式如 `[tag]`、`#tag`、`tag:`。不要讓標籤佔據第一行太多空間。

### 提交前檢查

CL 在審查過程中常有變動，提交前重新檢查描述是否仍然準確。

---

## 小 CL 原則

### 為什麼要小

- **審查更快：** reviewer 找 5 分鐘看小 CL 比找 30 分鐘看大 CL 容易
- **審查更仔細：** 大 CL 容易讓 reviewer 疲勞、遺漏重點
- **更不容易出錯：** 變更少 → 更容易推理影響範圍
- **被拒絕時浪費少：** 小 CL 被拒比大 CL 被拒損失小得多
- **更容易合併：** 大 CL 在開發期間累積合併衝突
- **更容易做好設計：** 打磨小變更比打磨大修改簡單
- **減少阻塞：** 獨立部分可以在等審查時繼續其他工作
- **更容易回滾：** 大 CL 因中間檔案更新讓回滾變得複雜

**Reviewer 有權僅因為太大就拒絕你的 CL。**

### 多大算小？

一個 CL = **一個獨立的變更（one self-contained change）**

- 只做一件事 — 通常是一個功能的一部分，不是整個功能
- 包含相關測試
- 提交後系統對使用者和開發者仍然正常運作
- 不能小到意義不清

**參考數字：100 行通常合理，1000 行通常太大。** 分布也很重要 — 同樣 200 行，在 1 個檔案和分散在 50 個檔案感受不同。

### 什麼時候大 CL 可以

- 刪除整個檔案（算作單行變更）
- 由可信工具自動生成的重構

### 拆分技巧

**堆疊（Stacking）：** 寫完一個小 CL 送審，馬上基於它寫下一個。

**按檔案分：** 分開需要不同 reviewer 的檔案群組。例如：
- Protocol buffer 修改和使用該 proto 的程式碼分開
- 程式碼變更和使用該程式碼的設定/實驗分開

**水平拆分：** 先建立共用程式碼或 stub，隔離不同技術層之間的變更。

**垂直拆分：** 把功能拆成更小的全端獨立實作路徑。

**混合拆分：** 結合水平和垂直，規劃實作矩陣，每格是一個獨立 CL。

### 重構獨立提交

重構和功能變更分開，reviewer 更容易理解每個 CL 的變更。小的清理可以包含在功能 CL 中，由開發者和 reviewer 自行判斷。

### 測試放同一個 CL

- 新增/修改邏輯的 CL 需包含新的或更新的測試
- 純重構的 CL 需要測試覆蓋
- 獨立的測試修改可以分開提交（驗證既有程式碼、重構測試程式碼、引入測試框架）

### 不要破壞建置

相依的 CL 要確保每個提交後系統都能正常運作。

### 真的拆不了？

這種情況非常少見。考慮先提交純重構的 CL。諮詢隊友的拆分策略。如果真的不行，提前告知 reviewer 要審查大 CL。

---

## 處理 Reviewer 的留言

### 不要往心裡去

審查是為了維護程式碼庫和產品品質，不是人身攻擊。感覺 reviewer 的留言令人不快時，反問自己：「reviewer 想表達什麼建設性的觀點？」

**絕對不要在生氣時回覆。** 這違反專業標準，而且留言是永久紀錄。生氣時先離開，冷靜後再回覆。

如果 reviewer 持續以非建設性的方式留言：
1. 先面對面或視訊討論
2. 如果不方便，私下寄一封友善的信說明你的感受
3. 如果仍然沒改善，升級至管理層

### 先改程式碼

reviewer 看不懂你的程式碼時，第一步是讓程式碼本身更清楚。加上程式碼註解也好過在審查工具中寫長篇解釋。未來的讀者受益於更清楚的程式碼和註解，不是審查工具中的對話串。

只有留言真的沒意義時，才在審查工具中回覆解釋。

### 合作思維

收到修改要求時容易感到挫折，尤其在你不同意的時候。

先問自己：「我理解 reviewer 在要求什麼嗎？」 不確定就請 reviewer 釐清。

- ❌「不，我不要那樣做。」
- ✅ 解釋你的理由、承認取捨、一起探討為什麼 reviewer 偏好另一個方案

你可能有 reviewer 不知道的脈絡知識。策略是：該改的就改，有實質分歧時進行有建設性的討論。

### 解決衝突

1. 先嘗試與 reviewer 達成共識
2. 如果失敗，參考「審查標準」（The Standard of Code Review）的指導原則
