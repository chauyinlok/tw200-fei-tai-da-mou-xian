# TW200 肥胎大冒險 — Alpha 交接（俾枝豆創作 / Godot Beta）

版本：v0.1.0-alpha · Technical Testing（2026-12-26）
狀態：Alpha = 玩法/手感凍結驗證版。Beta 計劃用 Godot 重構；本 repo 係規格同可玩參考，唔係要逐行移植 JS。

## 點交俾朋友（GitHub 協作）
只需要朋友嘅 GitHub username（唔使密碼；電郵只係邀請未註冊者時先用）。
1. Repo owner（chauyinlok）去 GitHub repo → Settings → Collaborators → Add people → 入朋友 username → 揀 Write。
2. 朋友收到邀請接受後，就可以 clone、開 branch、push、開 Pull Request。
3. 建議工作流：main 受保護（Settings → Branches → require PR）；每人開 feature branch；Beta Godot 工程放 `godot/` 資料夾，Alpha 單檔保留根目錄做參考。
4. 長遠兩人工作室「納豆」：可開 GitHub Organization（免費），將 repo transfer 入 org，兩人做 owner，權限同品牌都乾淨啲。Transfer 前先傾好 repo 名同 Pages 網址會變。
5. 唔好交出帳戶密碼/Token；協作者權限隨時可撤銷。

## 檔案
- `index.html` — Alpha 單檔遊戲（無外部請求，開檔即玩；GitHub Pages 直接發佈）
- `PHYSICS.md` — 手感參數同規則（Godot 重構對照表）
- `supabase-setup.sql` — 排行榜資料表（未接駁雲端，遊戲有本機 fallback）
- 遊戲內 `TW200_GAME.config()` 可匯出完整 JSON：物理、判定、兩車參數、五條賽道幾何（segments/loops/hooks/pickups/hazards），Godot 可直接讀 JSON 重建賽道。

## 設計精髓（唔好改走）
- 原作節奏：平路蓄勢 → 一個大標點（環/跳台/勾台）→ 平路。唔好塞密到每秒有嘢。
- 三層上下線：地面 / 中層木台 / 凌空高台，起頭切線入上層。
- 大回環一定要氮氣；冇氮氣環頂動力歸零垂直跌，靠平衡轉正救車。
- 水氹俾油反車、碎石扭氮氣打滑（有 R 例外）、沙最慢石板最快。
- TW200 泥草沙快少少，TW225 石板平均快；判定面積兩車相同。
- 歩萌（Ayumo）圖鑑解釋一切；主畫面文字極少。

## Beta 發行與廣告（枝豆創作 / App Store / AdMob）
- Beta 用 Godot 重構，目標上 Apple App Store；先經 TestFlight 俾 Chris 試玩。
- 計劃加入 AdMob 廣告收入，使用枝豆創作現有 AdMob 帳戶嘅 App ID / ad unit ID；收入入該帳戶。
- 授權 Chris 睇報表：AdMob 管理員 Settings → Users → Add user，邀請 Chris 嘅 Google 電郵；建議 custom role，只開 Reports and performance data = View，並限定只存取本遊戲 app；邀請 20 日內接受；接受帳戶唔可已連另一 active AdMob。
- AdMob 唔會自動拆分同一廣告位收入俾兩人：分成比例、結算周期、稅務責任須事前書面協議，由帳戶持有人結算。
- App Store Connect 建議邀請 Chris 做 Tester（TestFlight），需要時 App Manager 睇下載/崩潰報告。
- 唔好分享任何帳戶密碼；所有權限用正式邀請，可隨時撤銷。
