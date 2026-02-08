---
name: google-eng-practices
description: Use when doing code review, writing PR descriptions, reviewing pull requests, handling review feedback, deciding CL/PR size, or resolving code review disagreements. Based on Google's Engineering Practices documentation covering reviewer standards, review comments, CL descriptions, small CLs, and emergency reviews.
---

# Google 工程實踐 — Code Review 指南

基於 [Google Engineering Practices](https://google.github.io/eng-practices/) 整理，涵蓋 reviewer 與 author 兩個角色的最佳實踐。

## 術語

**CL（Changelist）：** 一個獨立的、可審查的變更單位，等同於 GitHub 的 **pull request**。一個 CL 可包含多個 commit，但代表一次完整的程式碼審查。其他常見名稱：change、patch、PR。

**LGTM（Looks Good to Me）：** Reviewer 核准 CL 時的用語。

## 核心原則

**審查的黃金準則：** 只要 CL 確實改善了整體程式碼健康度，就應該核准，即使它不完美。不存在完美的程式碼，只有更好的程式碼。

**技術事實優先於個人偏好。** 當多種方案都有充分依據時，尊重作者的選擇。

## Reviewer 速查

| 面向   | 重點                               |
| ------ | ---------------------------------- |
| 設計   | 架構合理？功能放對位置？           |
| 功能   | 符合意圖？邊界情況？並行安全？     |
| 複雜度 | 讀者能快速理解？避免過度工程       |
| 測試   | 正確、有意義、程式壞了會失敗       |
| 命名   | 清楚傳達意圖，不過長               |
| 註解   | 說明「為什麼」而非「做什麼」       |
| 風格   | 遵循 style guide，非必要標「Nit:」 |
| 文件   | 影響使用方式時更新文件             |

**審查步驟：** 先看全貌（CL 是否該做）→ 看主要邏輯 → 逐行看其餘檔案

**回應速度：** 最長一個工作天內回應。快速回應減少開發者挫折感，嚴格但一致的標準長期反而加速審查。

**留言原則：** 對事不對人、說明理由、標示嚴重程度（Nit/Optional/FYI）、鼓勵好的做法

詳細指南：見 [references/reviewer-guide.md](references/reviewer-guide.md)

## Author 速查

### CL 描述

- 第一行：祈使句簡述做了什麼，後接空行
- 本文：說明為什麼、背景、限制、相關連結
- 不及格範例：「Fix bug」「Add patch」「Phase 1」

### 小 CL 原則

- 一個 CL 只做一件事（一個功能的一部分，非整個功能）
- **100 行通常合理，1000 行通常太大**
- 重構與功能變更分開提交
- 測試與對應的程式碼放同一個 CL

### 處理審查意見

- 不要往心裡去 — 審查針對程式碼，不是針對人
- 先改程式碼本身，而非在留言區解釋
- 合作思維：理解 reviewer 的意圖，提供你的脈絡
- 生氣時先離開，冷靜後再回覆

詳細指南：見 [references/author-guide.md](references/author-guide.md)

## 緊急情況

**符合緊急條件：** 重大上線回滾、影響使用者的正式環境錯誤、重大安全漏洞、法律問題

**不算緊急：** 想在本週而非下週上線、開發者想結束長期工作、reviewer 不在線、經理的軟性截止日

緊急 CL 優先審查速度和正確性，但事後必須進行完整審查。

## 衝突解決

1. 先嘗試達成共識
2. 面對面或視訊討論（結果記錄下來）
3. 升級至團隊討論、Tech Lead、或管理層
4. 不要讓 CL 因為分歧而擱置
