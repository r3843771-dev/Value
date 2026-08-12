-- MM2 Value Checker
-- Локальный калькулятор

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "MM2ValueChecker"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(300, 260)
frame.Position = UDim2.new(0.5, -150, 0.5, -130)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
frame.BorderSizePixel = 0
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundTransparency = 1
title.Text = "MM2 VALUE CHECKER"
title.TextColor3 = Color3.new(1,1,1)
title.TextSize = 20
title.Parent = frame

local your = Instance.new("TextBox")
your.Size = UDim2.new(1, -30, 0, 40)
your.Position = UDim2.fromOffset(15, 55)
your.PlaceholderText = "Твоя сумма Value"
your.Text = ""
your.TextSize = 17
your.Parent = frame

local their = Instance.new("TextBox")
their.Size = UDim2.new(1, -30, 0, 40)
their.Position = UDim2.fromOffset(15, 105)
their.PlaceholderText = "Их сумма Value"
their.Text = ""
their.TextSize = 17
their.Parent = frame

local result = Instance.new("TextLabel")
result.Size = UDim2.new(1, -30, 0, 55)
result.Position = UDim2.fromOffset(15, 155)
result.BackgroundTransparency = 1
result.Text = "YOUR: 0\nTHEIR: 0\nDIFF: 0"
result.TextColor3 = Color3.new(1,1,1)
result.TextSize = 17
result.Parent = frame

local button = Instance.new("TextButton")
button.Size = UDim2.new(1, -30, 0, 35)
button.Position = UDim2.fromOffset(15, 215)
button.Text = "CHECK"
button.TextSize = 17
button.Parent = frame

button.MouseButton1Click:Connect(function()
    local a = tonumber(your.Text) or 0
    local b = tonumber(their.Text) or 0

    result.Text =
        "YOUR: " .. a ..
        "\nTHEIR: " .. b ..
        "\nDIFF: " .. (b - a)
end)
