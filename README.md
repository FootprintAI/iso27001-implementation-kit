<p align="center"><img src="assets/logo.png" alt="Footprint-AI" width="420"></p>

# ISO/IEC 27001:2022 導入輔導教材包（8 週制度建立 + 內部稽核員）

> 由 Footprint-AI 資安顧問團隊整理的公開教材。以 **8 週** 協助中小型組織完成 ISMS **制度建立**，並培訓、實際執行 **第一次內部稽核**，為後續外部驗證（Stage 1 / Stage 2）做好準備。

## 這份教材包是什麼

- 全部為 Markdown，且每份簡報檔皆採 [Marp](https://marp.app/) 相容格式（`---` 分頁），可一行指令轉成投影片（見下方「轉成簡報」）。
- 以 **ISO/IEC 27001:2022（含 Amd 1:2024）** 為準；Annex A 為 2022 版 93 項控制措施。
- 內容為通用方法論與空白範本，**不含任何客戶資料或內部實際文件**。

## 重要界線（請先讀）

| 8 週內可完成 | 8 週內**無法**完成 |
|---|---|
| 範圍、政策、風險評鑑、風險處理、SoA | 取得 ISO 27001 證書 |
| 一～三階文件建立並發行 | 累積足夠的「制度運作紀錄」（建議至少 2–3 個月） |
| 控制措施落地的第一輪證據 | 外部驗證機構的 Stage 1 / Stage 2 稽核 |
| 內部稽核員培訓 + 第一次內部稽核 + 管理審查 | |

驗證機構通常要求在 Stage 2 前，內部稽核與管理審查都已**實際執行並留有紀錄**，且 ISMS 已運作一段時間。本教材的 Week 8 輸出即為此做準備。詳見 [`reference/certification-roadmap.md`](reference/certification-roadmap.md)。

另有高密度的精簡版，見 [`condensed-track/`](condensed-track/)；同樣的界線仍然適用，只是每階段工作量加倍。

## 目錄

| 路徑 | 內容 |
|---|---|
| [`00-engagement-overview.md`](00-engagement-overview.md) | 專案總覽：目標、角色、8 週甘特、交付物、成功條件、風險 |
| [`weeks/week-01.md` … `week-08.md`](weeks/) | 每週一份簡報：目標、議程、作業、交付物、完成標準、稽核員提醒 |
| [`reference/coverage-checklist.md`](reference/coverage-checklist.md) | 導入觀念盤點表：條文 4–10、Annex A 93 項與稽核觀念的教材涵蓋與客戶確認 |
| [`reference/clauses-4-10.md`](reference/clauses-4-10.md) | 條文 4–10 要求與必備文件化資訊對照 |
| [`reference/annex-a-2022.md`](reference/annex-a-2022.md) | Annex A 四大主題 93 項控制措施導覽、11 項新增控制 |
| [`reference/document-hierarchy.md`](reference/document-hierarchy.md) | 四階文件架構與命名/編號建議 |
| [`reference/risk-assessment-method.md`](reference/risk-assessment-method.md) | 風險評鑑方法（資產/情境/可能性×衝擊） |
| [`reference/certification-roadmap.md`](reference/certification-roadmap.md) | 8 週之後：運作期、Stage 1/2、證書維持 |
| [`internal-auditor/`](internal-auditor/) | 內部稽核員培訓教材（2 天課程）與稽核實務 |
| [`electives/`](electives/) | 選修簡報：網路與端點安全、安全開發（依客戶範圍加開） |
| [`templates/`](templates/) | 空白範本：SoA、風險登記表、稽核計畫、查檢表、矯正措施單、管審議程等 |
| [`condensed-track/`](condensed-track/) | 精簡版：節奏總覽、實體安全宣導、滾動式內部稽核 |

## 轉成簡報

```bash
# 需要 Node.js；單檔
npx @marp-team/marp-cli weeks/week-01.md --pptx --allow-local-files
# 全部輸出成 PDF（與 CI 相同）
./scripts/build-slides.sh
```

## 使用建議

1. 先讀 [`00-engagement-overview.md`](00-engagement-overview.md)，與客戶高階主管對齊期望（尤其是上面的「重要界線」）。
2. 每週開會前，用對應 `weeks/week-0X.md` 當簡報；會後把「交付物」清單逐項打勾。
3. 範本請複製後填寫，**勿**把客戶真實資料提交回本公開 repo。

## 版權與免責

- 本教材為作者自行撰寫的方法與範本，條文內容皆為**改寫摘要**，不重製 ISO 標準原文。請向 ISO / BSI / CNS 取得正式版標準。
- 本教材不構成法律意見，亦不保證通過任何驗證機構之稽核。
- 授權條款：[CC BY 4.0](LICENSE)（可自由使用、修改、商用，需標示來源 Footprint-AI）。Footprint-AI 名稱與標誌不在此授權範圍內。
