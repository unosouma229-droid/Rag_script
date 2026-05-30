-- MITAHUB - Final Version

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

-- GUIのリセット
if game.CoreGui:FindFirstChild("MITAHUB_GUI") then game.CoreGui.MITAHUB_GUI:Destroy() end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MITAHUB_GUI"
ScreenGui.Parent = game.CoreGui

-----------------------------------------
-- 1. ロード画面
-----------------------------------------
local LoadingFrame = Instance.new("Frame", ScreenGui)
LoadingFrame.Size = UDim2.new(1, 0, 1, 0)
LoadingFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)

local TitleLabel = Instance.new("TextLabel", LoadingFrame)
TitleLabel.Size = UDim2.new(0, 400, 0, 60); TitleLabel.Position = UDim2.new(0.5, -200, 0.4, -50)
TitleLabel.Text = "MITA hub"; TitleLabel.TextSize = 50; TitleLabel.TextColor3 = Color3.fromRGB(0, 255, 150)
TitleLabel.Font = Enum.Font.GothamBold; TitleLabel.BackgroundTransparency = 1

local BarBackground = Instance.new("Frame", LoadingFrame)
BarBackground.Size = UDim2.new(0, 300, 0, 10); BarBackground.Position = UDim2.new(0.5, -150, 0.5, 20)
BarBackground.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
local BarFill = Instance.new("Frame", BarBackground)
BarFill.Size = UDim2.new(0, 0, 1, 0); BarFill.BackgroundColor3 = Color3.fromRGB(0, 255, 150)

-----------------------------------------
-- 2. メインGUI (前回のデザインに戻しました)
-----------------------------------------
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 220, 0, 180); MainFrame.Position = UDim2.new(0.05, 0, 0.3, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25); MainFrame.Visible = false; MainFrame.Active = true; MainFrame.Draggable = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)

local MainTitle = Instance.new("TextLabel", MainFrame)
MainTitle.Size = UDim2.new(1, 0, 0, 40); MainTitle.Text = "MITAHUB MENU"
MainTitle.TextColor3 = Color3.fromRGB(255, 255, 255); MainTitle.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
Instance.new("UICorner", MainTitle).CornerRadius = UDim.new(0, 10)

local LagButton = Instance.new("TextButton", MainFrame)
LagButton.Size = UDim2.new(0, 180, 0, 40); LagButton.Position = UDim2.new(0.5, -90, 0, 60); LagButton.Text = "ラグ: OFF"
LagButton.BackgroundColor3 = Color3.fromRGB(150, 50, 50); Instance.new("UICorner", LagButton).CornerRadius = UDim.new(0, 8)

local RespawnButton = Instance.new("TextButton", MainFrame)
RespawnButton.Size = UDim2.new(0, 180, 0, 40); RespawnButton.Position = UDim2.new(0.5, -90, 0, 115); RespawnButton.Text = "リスポーン"
RespawnButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50); Instance.new("UICorner", RespawnButton).CornerRadius = UDim.new(0, 8)

-----------------------------------------
-- 3. 処理
-----------------------------------------
local tween = TweenService:Create(BarFill, TweenInfo.new(2), {Size = UDim2.new(1, 0, 1, 0)})
tween:Play()
tween.Completed:Connect(function()
    task.wait(3)
    MainFrame.Visible = true
    LoadingFrame:Destroy()
end)

local lagActive = false
LagButton.MouseButton1Click:Connect(function()
    lagActive = not lagActive
    LagButton.Text = lagActive and "ラグ: ON" or "ラグ: OFF"
    LagButton.BackgroundColor3 = lagActive and Color3.fromRGB(50, 150, 50) or Color3.fromRGB(150, 50, 50)
end)

-- 全ギア高速切り替えロジック
task.spawn(function()
    while true do
        if lagActive and LocalPlayer.Character then
            local backpack = LocalPlayer.Backpack
            for _, item in pairs(backpack:GetChildren()) do
                if item:IsA("Tool") and lagActive then
                    LocalPlayer.Character.Humanoid:EquipTool(item)
                    task.wait(0.02)
                end
            end
        end
        task.wait()
    end
end)

RespawnButton.MouseButton1Click:Connect(function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.Health = 0
    end
end)
