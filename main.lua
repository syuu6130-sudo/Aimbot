-- Rayfield UI サービスの読み込み
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- メインウィンドウの作成
local Window = Rayfield:CreateWindow({
   Name = "🔒 LOCKED IN NETWORK | スナイパーデュエル",
   LoadingTitle = "LOCKED IN NETWORK",
   LoadingSubtitle = "スナイパーデュエル",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = nil, -- .json保存場所
      FileName = "LOCKED IN NETWORK"
   },
   Discord = {
      Enabled = false,
      Invite = "noinvitelink", -- Discord招待リンク
      RememberJoins = true
   },
   KeySystem = false, -- キーシステム（有効にする場合はtrue）
   KeySettings = {
      Title = "LOCKED IN NETWORK",
      Subtitle = "キーを入力",
      Note = "キーを連絡してください",
      FileName = "Key", -- .keyファイル名
      SaveKey = true,
      GrabKeyFromSite = false, -- サイトからキーを取得する場合はtrue
      Key = {"1234"} -- 有効なキー
   }
})

-- メインタブの作成
local MainTab = Window:CreateTab("メイン", nil) -- 画像IDを指定可能

-- 武器管理セクション
local WeaponsSection = MainTab:CreateSection("武器管理")

-- スナイパー装備トグル
local EquipSniperToggle = MainTab:CreateToggle({
   Name = "スナイパーを装備",
   CurrentValue = false,
   Flag = "EquipSniper", -- フラグ名
   Callback = function(Value)
      if Value then
          -- ここにスナイパー装備のコードを追加
          Rayfield:Notify({
             Title = "武器装備",
             Content = "スナイパーを装備しました",
             Duration = 6.5,
             Image = 4483362458,
             Actions = { -- 通知アクション
                Ignore = {
                   Name = "了解",
                   Callback = function()
                   print("ユーザーが通知を確認")
                end
             },
          },
       })
      else
          -- ここに武器解除のコードを追加
      end
   end,
})

-- 自動リロードトグル
local AutoReloadToggle = MainTab:CreateToggle({
   Name = "自動リロード",
   CurrentValue = false,
   Flag = "AutoReload",
   Callback = function(Value)
      if Value then
          Rayfield:Notify({
             Title = "自動リロード",
             Content = "自動リロードを有効にしました",
             Duration = 3,
             Image = 4483362458,
          })
      end
   end,
})

-- プレイヤー機能セクション
local PlayerSection = MainTab:CreateSection("プレイヤー機能")

-- スピード変更スライダー
local SpeedSlider = MainTab:CreateSlider({
   Name = "移動速度",
   Range = {16, 100},
   Increment = 1,
   Suffix = "studs",
   CurrentValue = 16,
   Flag = "PlayerSpeed", -- フラグ名
   Callback = function(Value)
      -- ここに移動速度変更のコードを追加
      Rayfield:Notify({
         Title = "移動速度変更",
         Content = "移動速度を " .. Value .. " に設定しました",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

-- ジャンプパワー変更スライダー
local JumpSlider = MainTab:CreateSlider({
   Name = "ジャンプパワー",
   Range = {50, 200},
   Increment = 1,
   Suffix = "power",
   CurrentValue = 50,
   Flag = "JumpPower",
   Callback = function(Value)
      -- ここにジャンプパワー変更のコードを追加
   end,
})

-- ゲーム機能セクション
local GameSection = MainTab:CreateSection("ゲーム機能")

-- ヒットボックス拡大スライダー
local HitboxSlider = MainTab:CreateSlider({
   Name = "ヒットボックスサイズ",
   Range = {1, 5},
   Increment = 0.1,
   Suffix = "x",
   CurrentValue = 1,
   Flag = "HitboxSize",
   Callback = function(Value)
      -- ここにヒットボックス変更のコードを追加
   end,
})

-- エイムアシストトグル
local AimAssistToggle = MainTab:CreateToggle({
   Name = "エイムアシスト",
   CurrentValue = false,
   Flag = "AimAssist",
   Callback = function(Value)
      if Value then
          Rayfield:Notify({
             Title = "エイムアシスト",
             Content = "エイムアシストを有効にしました",
             Duration = 3,
             Image = 4483362458,
          })
      end
   end,
})

-- 自動射撃トグル
local AutoShootToggle = MainTab:CreateToggle({
   Name = "自動射撃",
   CurrentValue = false,
   Flag = "AutoShoot",
   Callback = function(Value)
      -- 自動射撃機能のコード
   end,
})

-- 設定タブ
local SettingsTab = Window:CreateTab("設定", nil)

-- UI設定セクション
local UISection = SettingsTab:CreateSection("UI設定")

-- UIトグルボタン
local UIToggle = SettingsTab:CreateButton({
   Name = "UIを非表示",
   Callback = function()
      Rayfield:Notify({
         Title = "UI表示",
         Content = "UIを非表示にしました",
         Duration = 3,
         Image = 4483362458,
      })
      Rayfield:Destroy()
   end,
})

-- 設定保存ボタン
local SaveSettings = SettingsTab:CreateButton({
   Name = "設定を保存",
   Callback = function()
      Rayfield:Notify({
         Title = "設定保存",
         Content = "設定を保存しました",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

-- 設定読み込みボタン
local LoadSettings = SettingsTab:CreateButton({
   Name = "設定を読み込み",
   Callback = function()
      Rayfield:Notify({
         Title = "設定読み込み",
         Content = "設定を読み込みました",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

-- プレイヤー情報セクション
local PlayerInfoSection = SettingsTab:CreateSection("プレイヤー情報")

-- プレイヤー名表示ラベル
local PlayerLabel = SettingsTab:CreateLabel("プレイヤー名: " .. game.Players.LocalPlayer.Name)

-- アカウント年齢表示ラベル
local AgeLabel = SettingsTab:CreateLabel("アカウント年齢: " .. game.Players.LocalPlayer.AccountAge .. " 日")

-- キーバインドタブ
local KeybindTab = Window:CreateTab("キーバインド", nil)

-- キーバインドセクション
local KeybindSection = KeybindTab:CreateSection("キーバインド設定")

-- メニュー表示キーバインド
local MenuKeybind = KeybindTab:CreateKeybind({
   Name = "メニュー表示/非表示",
   CurrentKeybind = "RightControl",
   HoldToInteract = false,
   Flag = "MenuToggle", -- フラグ名
   Callback = function(Keybind)
      -- メニュー表示/非表示の処理
      Rayfield:Notify({
         Title = "キーバインド変更",
         Content = "メニュー表示キーを " .. Keybind .. " に変更しました",
         Duration = 3,
         Image = 4483362458,
      })
   end,
})

-- エイムアシストキーバインド
local AimKeybind = KeybindTab:CreateKeybind({
   Name = "エイムアシスト",
   CurrentKeybind = "Q",
   HoldToInteract = false,
   Flag = "AimToggle",
   Callback = function(Keybind)
      -- エイムアシストのオン/オフ
   end,
})

-- 初期化完了通知
Rayfield:Notify({
   Title = "LOCKED IN NETWORK",
   Content = "UIが正常に読み込まれました！",
   Duration = 6.5,
   Image = 4483362458,
})

-- ゲーム終了時の処理
game:GetService("Players").PlayerRemoving:Connect(function(player)
   if player == game.Players.LocalPlayer then
      Rayfield:Destroy()
   end
end)
