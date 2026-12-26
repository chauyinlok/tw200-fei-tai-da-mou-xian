# Physics / 手感參數（Alpha 凍結，Godot 對照）

版本：v0.1.1-alpha（幽靈車格式 v1；物理版本 `tw200-physics-alpha-1`，同 v0.1.0 凍結手感相同，幽靈車唔改物理）

座標：邏輯畫面 760×594，y 向下；速度 px/s；角度度。Godot 建議用 CharacterBody2D + 自訂狀態機（GROUND/AIR/LOOP/HOOK/CRASH/CELEBRATE），唔好用 RigidBody 硬碰——手感係運動學調出嚟嘅。

## 核心
- 油門加速：0.5s 到巡航，約 1s 到極速；巡航 ~340，極速 ~385-443（視路面/車款）
- 路面極速：石板 420 / 泥 400 / 草 368 / 碎石 336 / 沙 255（TW200 泥草沙 +3%，TW225 石板 +5.5%，碎石同速）
- 空中旋轉：200°/s 定速，接觸即停；落地容差 ±32°，後輪 snap 至 45°
- 跳躍：標準約 581px / 1.77s，落地 vx ~295；爆發後空中拖力 210-250 px/s² 減速降落；apex 懸停窗 + 落下重力 0.78×
- 翹頭：後輪接觸點做支點；平路前傾無反應，高速落斜前傾以前輪做支點（上限 22°）
- 切線：翹頭中前輪帶車入上層（HI 牌），唔起頭行下路無懲罰
- 扭氮氣：按住油門向下拉 ≥38px，一拉一罐；氮氣加速唔綁油門掣
- 大回環：一定要氮氣（入環漏斗或爬升時扭）；冇氮氣爬升衰減、環頂 vx=0 上下反轉垂直跌，靠前/後傾轉正（±32°內救車，否則反車）；環直徑 356px，入口高出地面 3×車高，鏡頭鎖環
- 倒勾：後傾入弧、切線鎖定過垂直、-125° 向後飛出，前傾轉正落後方高台
- U 谷：壓車頭入谷，谷尾扭氮氣飛起攞高處 R；唔扭落接坡攞低處 N
- 障礙：水氹俾油反車（收油滑過）；碎石扭氮氣打滑反車（R 期間可扭且真加速）；石頭有實體面積，翹頭撞到低飛；沙減速至 62%
- 道具：N 氮氣 / T 時間 / S 加速（+20% 極速+速度線）/ R 抓地 12s（胎閃金，沙碎石唔跣）/ JET 連續翻騰
- 跌車：鏡頭即刻捕捉車喺畫面正中，重生安全位同層，倒數可見，連續跌減罰
- 衝線：4 秒慶祝（車手落車企車頭前，V 字+叉腰）先出成績
- 判定：兩車 hitbox 完全相同（共用），sprite 同比例 1.12×

## 賽道
01 肥胎山道（原創）/ 02 GB全景一（三層地標：倒勾繞高山上凌空台）/ 03 GB全景二（環上環上凌空台大滑翔）/ 04-05 後備高密度道。每條約 90 秒。幾何全喺 config() JSON。

## 幽靈車（v0.1.1-alpha，格式 v1，唔入物理）
- 錄影：20Hz 量化狀態採樣（唔錄 input）：`samples[i]=[xPx,yPx,angleMilliRad,wheelieMilliRad,flags]`，`i/20` 秒一格，t=0 同衝線各一格；flags 低 3 bits mode（0 ground/1 air/2 loop/3 hook/4 crash），bit3 boost、bit4 JET、bit5 R。
- 重播：x/y/angle/wheelie 線性插值，mode/flags 取較近格；半透明 + 青色虛線 + 👻，冇碰撞/唔拾道具/唔改任何凍結參數；衝線後淡出。
- 分段：`splits=[[checkpointXPx,elapsedMs],...]` 取賽道 `acts[1..]`；玩家過點顯示 ±秒差（負數=快過幽靈），<0.05s 唔顯示，顯示 2.4s。
- 保留規則：key `trackId:bikeId:difficulty`（TW200/TW225 分開），只留最快完成嗰隻；慢/等唔覆蓋。localStorage `tw200-fat-tire-ghosts-v1` = `{v:1,physics:"tw200-physics-alpha-1",ghosts:{...}}`，單隻含 track/bike/difficulty/trackHash/time/sampleHz/samples/splits。
- 失效：format/physics 版本、trackHash、sampleHz、樣本數（≈time×20+1）或數值範圍唔啱就逐隻丟棄；Godot 改物理/賽道要 bump physicsVersion，舊幽靈自動失效。完整規格亦喺 `TW200_GAME.config().ghost`。
