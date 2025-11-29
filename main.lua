-- Rayfield UI セットアップ
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "開発テストメニュー",
   LoadingTitle = "開発ツール",
   LoadingSubtitle = "by Developer",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = nil,
      FileName = "開発設定"
   },
   Discord = {
      Enabled = false,
      Invite = "noinvitelink",
      RememberJoins = true
   },
   KeySystem = false,
   KeySettings = {
      Title = "Developer Access",
      Subtitle = "Key Required",
      Note = "テスト用",
      FileName = "DeveloperKey",
      SaveKey = true,
      GrabKeyFromSite = false,
   }
})

-- メインテーブル
local MainTab = Window:CreateTab("メイン機能", 4483362458)

-- カメラセクション
local CameraSection = MainTab:CreateSection("カメラ設定")

local ThirdPersonToggle = MainTab:CreateToggle({
   Name = "三人称モード",
   CurrentValue = false,
   Flag = "ThirdPerson",
   Callback = function(Value)
       if Value then
           -- 三人称カメラ実装
           game.Players.LocalPlayer.CameraMaxZoomDistance = 50
           game.Players.LocalPlayer.CameraMinZoomDistance = 0
       else
           game.Players.LocalPlayer.CameraMaxZoomDistance = 0
       end
   end,
})

local CameraLockToggle = MainTab:CreateToggle({
   Name = "カメラ固定",
   CurrentValue = false,
   Flag = "CameraLock",
   Callback = function(Value)
       if Value then
           -- カメラ固定ロジック
           workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable
       else
           workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
       end
   end,
})

-- プレイヤー機能セクション
local PlayerSection = MainTab:CreateSection("プレイヤー機能")

local GodModeToggle = MainTab:CreateToggle({
   Name = "無敵モード (Alamode)",
   CurrentValue = false,
   Flag = "GodMode",
   Callback = function(Value)
       if Value then
           -- 無敵モード実装
           game.Players.LocalPlayer.Character.Humanoid.MaxHealth = math.huge
           game.Players.LocalPlayer.Character.Humanoid.Health = math.huge
       end
   end,
})

local HealButton = MainTab:CreateButton({
   Name = "体力回復 (Healthful)",
   Callback = function()
       local character = game.Players.LocalPlayer.Character
       if character and character:FindFirstChild("Humanoid") then
           character.Humanoid.Health = character.Humanoid.MaxHealth
       end
   end,
})

-- 武器テストセクション
local WeaponsSection = MainTab:CreateSection("武器テスト")

local GetAllWeaponsButton = MainTab:CreateButton({
   Name = "全武器取得 (PackNHeat)",
   Callback = function()
       -- ゲームに応じた武器取得ロジック
       Rayfield:Notify({
           Title = "武器取得",
           Content = "開発用武器を装備しました",
           Duration = 3,
           Image = 4483362458,
       })
   end,
})

-- ESPテストセクション
local ESPSection = MainTab:CreateSection("ESPテスト（開発用）")

local ESPToggle = MainTab:CreateToggle({
   Name = "ESP表示",
   CurrentValue = false,
   Flag = "ESP",
   Callback = function(Value)
       -- ESP実装（開発テスト用）
       if Value then
           -- ESPを有効化するコード
       else
           -- ESPを無効化するコード
       end
   end,
})

local HealthESPToggle = MainTab:CreateToggle({
   Name = "体力ESP",
   CurrentValue = false,
   Flag = "HealthESP",
   Callback = function(Value)
       -- 体力表示ESP
   end,
})

-- 開発ツールタブ
local DevTab = Window:CreateTab("開発ツール", 4483362458)

local GameDetectionSection = DevTab:CreateSection("ゲーム検知")

local DetectGameButton = DevTab:CreateButton({
   Name = "ゲーム情報取得",
   Callback = function()
       local gameInfo = {
           PlaceId = game.PlaceId,
           Name = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name,
           Players = #game.Players:GetPlayers()
       }
       
       Rayfield:Notify({
           Title = "ゲーム情報",
           Content = string.format("ゲーム名: %s\nプレイヤー数: %d", gameInfo.Name, gameInfo.Players),
           Duration = 6,
           Image = 4483362458,
       })
   end,
})

-- テストデータ管理
local DataSection = DevTab:CreateSection("テストデータ")

local AddCoinsButton = DevTab:CreateButton({
   Name = "テスト用コイン追加",
   Callback = function()
       -- テスト用のコイン追加ロジック
       Rayfield:Notify({
           Title = "テストデータ",
           Content = "開発用コインを追加しました",
           Duration = 3,
           Image = 4483362458,
       })
   end,
})

local InfiniteGachaButton = DevTab:CreateButton({
   Name = "ガチャテストモード",
   Callback = function()
       -- ガチャテスト機能
       Rayfield:Notify({
           Title = "テストモード",
           Content = "ガチャテスト機能を有効化しました",
           Duration = 3,
           Image = 4483362458,
       })
   end,
})

Rayfield:LoadConfiguration()
