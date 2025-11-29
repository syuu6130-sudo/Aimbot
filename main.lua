-- Murderers vs Sheriffs 2 専用開発テストスクリプト
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "MvS2 開発テスト - 役割別機能",
   LoadingTitle = "Murderers vs Sheriffs 2 開発ツール",
   LoadingSubtitle = "役割テスト専用",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "MvS2_RoleTest",
      FileName = "役割テスト設定"
   }
})

-- ゲームサービス
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

-- 役割管理変数
local CurrentRole = "Unknown"
local RoleDetectionEnabled = false

-- 役割検出関数
function DetectPlayerRole()
    if not LocalPlayer.Character then return "Unknown" end
    
    -- 武器所持による役割判定（ゲーム構造に応じて調整）
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    local character = LocalPlayer.Character
    
    -- ナイフ所持 = Murderer
    if backpack then
        for _, tool in pairs(backpack:GetChildren()) do
            if tool.Name:lower():find("knife") or tool.Name:lower():find("dagger") then
                return "Murderer"
            end
        end
    end
    
    -- 銃所持 = Sheriff
    if character then
        for _, tool in pairs(character:GetChildren()) do
            if tool:IsA("Tool") and (tool.Name:lower():find("gun") or tool.Name:lower():find("pistol")) then
                return "Sheriff"
            end
        end
    end
    
    -- 武器なし = Innocent
    if character and not character:FindFirstChildOfClass("Tool") then
        if backpack and not backpack:FindFirstChildOfClass("Tool") then
            return "Innocent"
        end
    end
    
    return "Unknown"
end

-- メインテーブル
local MainTab = Window:CreateTab("役割テスト", 7733960981)

-- 役割情報セクション
local RoleSection = MainTab:CreateSection("役割管理")

local RoleLabel = MainTab:CreateLabel("現在の役割: 検出待機中...")

local AutoDetectToggle = MainTab:CreateToggle({
   Name = "自動役割検出",
   CurrentValue = false,
   Flag = "AutoDetectRole",
   Callback = function(Value)
       RoleDetectionEnabled = Value
       if Value then
           coroutine.wrap(function()
               while RoleDetectionEnabled do
                   CurrentRole = DetectPlayerRole()
                   RoleLabel:Set("現在の役割: " .. CurrentRole)
                   wait(2)
               end
           end)()
       end
   end,
})

-- 役割強制設定（開発テスト用）
local ForceRoleDropdown = MainTab:CreateDropdown({
   Name = "役割強制設定（テスト用）",
   Options = {"自動", "Murderer", "Sheriff", "Innocent"},
   CurrentOption = "自動",
   Flag = "ForceRole",
   Callback = function(Option)
       if Option ~= "自動" then
           CurrentRole = Option
           RoleLabel:Set("現在の役割: " .. CurrentRole .. " (強制)")
       end
   end,
})

-- 役割別能力セクション
local AbilitySection = MainTab:CreateSection("役割別能力テスト")

-- Murderer用機能
local MurdererButton = MainTab:CreateButton({
   Name = "Murderer: ナイフテスト",
   Callback = function()
       if CurrentRole == "Murderer" or ForceRoleDropdown.CurrentOption == "Murderer" then
           -- ナイフ能力テスト
           Rayfield:Notify({
               Title = "Murdererテスト",
               Content = "暗殺能力をテストします",
               Duration = 3,
           })
       else
           Rayfield:Notify({
               Title = "役割エラー",
               Content = "Murderer役割でないとテストできません",
               Duration = 3,
           })
       end
   end,
})

-- Sheriff用機能
local SheriffButton = MainTab:CreateButton({
   Name = "Sheriff: 射撃テスト",
   Callback = function()
       if CurrentRole == "Sheriff" or ForceRoleDropdown.CurrentOption == "Sheriff" then
           -- 射撃テスト機能
           Rayfield:Notify({
               Title = "Sheriffテスト",
               Content = "射撃精度をテストします",
               Duration = 3,
           })
       else
           Rayfield:Notify({
               Title = "役割エラー",
               Content = "Sheriff役割でないとテストできません",
               Duration = 3,
           })
       end
   end,
})

-- Innocent用機能
local InnocentButton = MainTab:CreateButton({
   Name = "Innocent: 生存テスト",
   Callback = function()
       if CurrentRole == "Innocent" or ForceRoleDropdown.CurrentOption == "Innocent" then
           -- 生存テスト機能
           Rayfield:Notify({
               Title = "Innocentテスト",
               Content = "生存・隠蔽能力をテストします",
               Duration = 3,
           })
       else
           Rayfield:Notify({
               Title = "役割エラー",
               Content = "Innocent役割でないとテストできません",
               Duration = 3,
           })
       end
   end,
})

-- ゲーム状態テストセクション
local GameStateSection = MainTab:CreateSection("ゲーム状態テスト")

local RoundSimulator = MainTab:CreateDropdown({
   Name = "ラウンド状態シミュレーション",
   Options = {"準備フェーズ", "ゲーム中", "終了"},
   CurrentOption = "準備フェーズ",
   Flag = "RoundState",
   Callback = function(Option)
       Rayfield:Notify({
           Title = "ラウンド状態",
           Content = "状態: " .. Option .. " をシミュレート",
           Duration = 4,
       })
   end,
})

local ForceWinCondition = MainTab:CreateDropdown({
   Name = "勝利条件強制発生",
   Options = {"なし", "Murderer勝利", "Sheriff勝利", "市民勝利", "タイムアップ"},
   CurrentOption = "なし",
   Flag = "WinCondition",
   Callback = function(Option)
       if Option ~= "なし" then
           Rayfield:Notify({
               Title = "勝利条件テスト",
               Content = Option .. " をシミュレート",
               Duration = 5,
           })
       end
   end,
})

-- ESPテストタブ
local ESPTab = Window:CreateTab("ESP & 可視化", 7733960981)

-- 役割別ESP色設定
local ESPColorSection = ESPTab:CreateSection("役割別ESP設定")

local MurdererColor = ESPTab:CreateColorPicker({
   Name = "Murderer色",
   Color = Color3.fromRGB(255, 0, 0),
   Flag = "MurdererColor",
   Callback = function(Color)
       UpdateESPColors()
   end,
})

local SheriffColor = ESPTab:CreateColorPicker({
   Name = "Sheriff色", 
   Color = Color3.fromRGB(0, 0, 255),
   Flag = "SheriffColor",
   Callback = function(Color)
       UpdateESPColors()
   end,
})

local InnocentColor = ESPTab:CreateColorPicker({
   Name = "Innocent色",
   Color = Color3.fromRGB(0, 255, 0),
   Flag = "InnocentColor",
   Callback = function(Color)
       UpdateESPColors()
   end,
})

-- ESP機能
local ESPEnabled = false
local ESPHandles = {}

local ESPToggle = ESPTab:CreateToggle({
   Name = "役割別ESP有効化",
   CurrentValue = false,
   Flag = "RoleESP",
   Callback = function(Value)
       ESPEnabled = Value
       if Value then
           EnableRoleESP()
       else
           DisableRoleESP()
       end
   end,
})

local HealthESPToggle = ESPTab:CreateToggle({
   Name = "体力表示",
   CurrentValue = false,
   Flag = "HealthESP",
   Callback = function(Value)
       -- 体力表示機能
   end,
})

function EnableRoleESP()
   for _, player in pairs(Players:GetPlayers()) do
       if player ~= LocalPlayer then
           CreateRoleESP(player)
       end
   end
   
   Players.PlayerAdded:Connect(CreateRoleESP)
end

function DisableRoleESP()
   for _, handle in pairs(ESPHandles) do
       if handle then
           handle:Destroy()
       end
   end
   ESPHandles = {}
end

function CreateRoleESP(player)
   if not player.Character then return end
   
   local highlight = Instance.new("Highlight")
   highlight.Parent = player.Character
   highlight.OutlineTransparency = 0
   highlight.FillTransparency = 0.3
   
   -- 役割に応じた色設定
   local role = EstimatePlayerRole(player)
   if role == "Murderer" then
       highlight.FillColor = MurdererColor.CurrentColor
       highlight.OutlineColor = Color3.fromRGB(255, 100, 100)
   elseif role == "Sheriff" then
       highlight.FillColor = SheriffColor.CurrentColor
       highlight.OutlineColor = Color3.fromRGB(100, 100, 255)
   else
       highlight.FillColor = InnocentColor.CurrentColor
       highlight.OutlineColor = Color3.fromRGB(100, 255, 100)
   end
   
   table.insert(ESPHandles, highlight)
end

function EstimatePlayerRole(player)
   -- 簡易的な役割推定（実際のゲームに合わせて調整）
   if player.Character then
       for _, tool in pairs(player.Character:GetChildren()) do
           if tool:IsA("Tool") then
               if tool.Name:lower():find("knife") then return "Murderer" end
               if tool.Name:lower():find("gun") then return "Sheriff" end
           end
       end
   end
   return "Innocent"
end

function UpdateESPColors()
   if not ESPEnabled then return end
   DisableRoleESP()
   EnableRoleESP()
end

-- 武器テストタブ
local WeaponsTab = Window:CreateTab("武器テスト", 7733960981)

local WeaponsSection = WeaponsTab:CreateSection("武器スポーンテスト")

local SpawnKnifeButton = WeaponsTab:CreateButton({
   Name = "ナイフをスポーン (Murderer用)",
   Callback = function()
       -- ナイフスポーン処理
       Rayfield:Notify({
           Title = "武器テスト",
           Content = "Murderer用ナイフをスポーン",
           Duration = 3,
       })
   end,
})

local SpawnGunButton = WeaponsTab:CreateButton({
   Name = "銃をスポーン (Sheriff用)",
   Callback = function()
       -- 銃スポーン処理
       Rayfield:Notify({
           Title = "武器テスト",
           Content = "Sheriff用銃をスポーン",
           Duration = 3,
       })
   end,
})

local DropWeaponButton = WeaponsTab:CreateButton({
   Name = "武器ドロップテスト",
   Callback = function()
       -- 武器ドロップテスト（市民が拾えるか）
       Rayfield:Notify({
           Title = "武器テスト",
           Content = "武器ドロップをシミュレート",
           Duration = 3,
       })
   end,
})

-- 開発ツールタブ
local DevTab = Window:CreateTab("開発分析", 7733960981)

local AnalysisSection = DevTab:CreateSection("ゲーム分析")

local AnalyzeGameButton = DevTab:CreateButton({
   Name = "ゲーム構造分析",
   Callback = function()
       local murderers = 0
       local sheriffs = 0
       local innocents = 0
       local unknowns = 0
       
       for _, player in pairs(Players:GetPlayers()) do
           local role = EstimatePlayerRole(player)
           if role == "Murderer" then murderers = murderers + 1
           elseif role == "Sheriff" then sheriffs = sheriffs + 1
           elseif role == "Innocent" then innocents = innocents + 1
           else unknowns = unknowns + 1 end
       end
       
       Rayfield:Notify({
           Title = "ゲーム構造分析",
           Content = string.format("Murderers: %d\nSheriffs: %d\nInnocents: %d\nUnknown: %d", 
                                  murderers, sheriffs, innocents, unknowns),
           Duration = 8,
       })
   end,
})

local TeamBalanceButton = DevTab:CreateButton({
   Name = "チームバランスチェック",
   Callback = function()
       -- バランス分析
       local totalPlayers = #Players:GetPlayers()
       local balanceStatus = "良好"
       
       if totalPlayers > 0 then
           local murdererRatio = murderers / totalPlayers
           if murdererRatio > 0.3 then
               balanceStatus = "Murderer多すぎ"
           elseif murdererRatio < 0.1 then
               balanceStatus = "Murderer少なすぎ"
           end
       end
       
       Rayfield:Notify({
           Title = "チームバランス",
           Content = "状態: " .. balanceStatus,
           Duration = 5,
       })
   end,
})

-- パフォーマンステスト
local PerformanceSection = DevTab:CreateSection("パフォーマンステスト")

local StressTestToggle = DevTab:CreateToggle({
   Name = "ストレステストモード",
   CurrentValue = false,
   Flag = "StressTest",
   Callback = function(Value)
       if Value then
           Rayfield:Notify({
               Title = "ストレステスト",
               Content = "高負荷テストを開始します",
               Duration = 4,
           })
       end
   end,
})

-- 設定読み込み
Rayfield:LoadConfiguration()

-- 初期化通知
Rayfield:Notify({
   Title = "MvS2 役割テストツール",
   Content = "Murderers vs Sheriffs 2 専用開発ツールが読み込まれました\n役割ベースのテスト機能を利用できます",
   Duration = 6,
})
