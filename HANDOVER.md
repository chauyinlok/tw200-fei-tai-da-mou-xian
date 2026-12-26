# TW200 肥胎大冒險 — Alpha 交接（俾枝豆創作 / Godot Beta）

版本：v0.1.1-alpha · Technical Testing（2026-12-26）
狀態：Alpha = 玩法/手感凍結驗證版。Beta 計劃用 Godot 重構；本 repo 係規格同可玩參考，唔係要逐行移植 JS。
v0.1.1 新增：幽靈車（Ghost Bike）——最佳完成路線半透明重播 + ACT 分段時間差。玩法/物理/賽道冇改。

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
- 遊戲內 `TW200_GAME.config()` 可匯出完整 JSON：物理、判定、兩車參數、五條賽道幾何（segments/loops/hooks/pickups/hazards）同 `ghost` 規格，Godot 可直接讀 JSON 重建賽道。

## 幽靈車 Ghost Bike（v0.1.1-alpha 新增，Godot Beta 照用格式）
- 行為：每條賽道 × 每架車（TW200/TW225 分開）× 每個難度（A/B/C）各自保留最快一次完成路線；下一局以半透明同款車/車手 + 青色虛線輪廓 + 👻 標籤同玩家一齊出發。冇碰撞、唔拾道具、唔影響物理/計時/道具。慢過或等於舊幽靈唔覆蓋；破紀錄先更新。設定可開關顯示（關閉仍會記錄新最佳）；歩萌圖鑑有解釋；最佳時間旁有 👻 表示該組合已有幽靈。
- 分段時間差：賽道 `acts[1..]` 做檢查點，玩家過點時顯示 `👻 ACTn ±x.xs 快過/慢過幽靈` 約 2.4 秒（差 <0.05s 唔顯示，避免閃爍）。
- 錄影方式：量化狀態採樣，唔係 input replay，避免物理微差 desync。20Hz 採樣，t=0 起點同衝線各一格；重播時 x/y/angle/wheelie 線性插值，mode/flags 取較近嗰格。幽靈衝線後淡出；玩家衝線慶祝期間幽靈未到會照跑埋入嚟。
- 儲存：獨立 localStorage key `tw200-fat-tire-ghosts-v1`，內容 `{v:1, physics:"tw200-physics-alpha-1", ghosts:{...}}`；key = `trackId:bikeId:difficulty`（同最佳時間同一 key 格式，例如 `1:tw200:A`）。
- 單隻幽靈格式（formatVersion 1）：
  ```json
  {"v":1,"physics":"tw200-physics-alpha-1","track":1,"bike":"tw200","difficulty":"A",
   "trackHash":"<賽道幾何 hash>","time":87.654,"sampleHz":20,
   "samples":[[xPx,yPx,angleMilliRad,wheelieMilliRad,flags], ...],
   "splits":[[checkpointXPx,elapsedMs], ...]}
  ```
  - `samples[i]` 對應時間 `i/20` 秒；座標世界 px（x 右、y 下）；角度 milli-rad，正數車頭向下；`flags` 低 3 bits = mode（0 ground / 1 air / 2 loop / 3 hook / 4 crash），bit3=boost、bit4=JET、bit5=R 抓地。
  - `splits` 係 `acts[1..]` 檢查點嘅 `[xPx, elapsedMs]`，用嚟計分段差。
- 驗證/丟棄：格式版本、物理版本、賽道 hash、sampleHz、樣本數（≈ time×20+1）、座標/角度/flags 範圍、splits 單調性任一唔啱，該隻幽靈丟棄（唔拖冧其他）；儲存失敗（空間不足）回滾，唔扮成功。Beta 改物理或賽道幾何時要 bump `physicsVersion` 或靠 trackHash 自動令舊幽靈失效。
- 未來分享：格式本身可序列化做檔案/雲端分享俾朋友挑戰，Alpha 未做分享 UI。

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
