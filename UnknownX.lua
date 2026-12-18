
-- UnknownX v1.0
-- Black & White Edition
-- Roblox Studio LocalScript

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")

local player = Players.LocalPlayer
local started = os.clock()

local gui = Instance.new("ScreenGui")
gui.Name = "UnknownX"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(570, 420)
main.Position = UDim2.new(0.5,-285,0.5,-210)
main.BackgroundColor3 = Color3.fromRGB(15,15,15)
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner",main).CornerRadius = UDim.new(0,12)

local stroke = Instance.new("UIStroke",main)
stroke.Color = Color3.new(1,1,1)
stroke.Thickness = 1.5

local header = Instance.new("TextLabel")
header.Size = UDim2.new(1,0,0,55)
header.BackgroundColor3 = Color3.new(1,1,1)
header.Text = "UnknownX"
header.TextColor3 = Color3.new(0,0,0)
header.Font = Enum.Font.GothamBold
header.TextSize = 22
header.Parent = main

local content = Instance.new("TextLabel")
content.Position = UDim2.fromOffset(165,70)
content.Size = UDim2.fromOffset(390,335)
content.BackgroundColor3 = Color3.fromRGB(25,25,25)
content.TextColor3 = Color3.new(1,1,1)
content.Font = Enum.Font.Gotham
content.TextSize = 16
content.TextXAlignment = Enum.TextXAlignment.Left
content.TextYAlignment = Enum.TextYAlignment.Top
content.TextWrapped = true
content.Text = "Welcome to UnknownX"
content.Parent = main

Instance.new("UICorner",content).CornerRadius = UDim.new(0,8)

local pages = {
    Dashboard = "DASHBOARD\n\nFPS: --\nPING: --\nUPTIME: --",
    Farm = "FARM TRACKER\n\nTheo doi Level va EXP.",
    Fruit = "FRUIT TRACKER\n\nThong tin Devil Fruits.",
    Boss = "BOSS TRACKER\n\nTheo doi Boss.",
    Sea = "SEA TRACKER\n\nSea Beast\nLeviathan\nSea Events\nShark",
    Ship = "SHIP TRACKER\n\nThong tin tau.",
    Map = "MAP TRACKER\n\nThong tin khu vuc.",
    Settings = "SETTINGS\n\nTheme: Black & White\nToggle: Right Control"
}

local names = {
    "Dashboard","Farm","Fruit","Boss",
    "Sea","Ship","Map","Settings"
}

for i,name in ipairs(names) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(140,38)
    button.Position = UDim2.fromOffset(12,65+(i-1)*43)
    button.BackgroundColor3 = Color3.new(1,1,1)
    button.TextColor3 = Color3.new(0,0,0)
    button.Text = name
    button.Font = Enum.Font.GothamBold
    button.TextSize = 14
    button.Parent = main

    Instance.new("UICorner",button).CornerRadius = UDim.new(0,7)

    button.MouseButton1Click:Connect(function()
        content.Text = pages[name]
    end)
end

local visible = true

UIS.InputBegan:Connect(function(input,processed)
    if processed then return end

    if input.KeyCode == Enum.KeyCode.RightControl then
        visible = not visible
        main.Visible = visible
    end
end)

local elapsed = 0
local fps = 0

RunService.RenderStepped:Connect(function(dt)
    fps = math.floor(1/math.max(dt,0.001))
    elapsed += dt

    if elapsed >= 1 then
        elapsed = 0

        local ping = "--"
        pcall(function()
            ping = math.floor(
                Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
            )
        end)

        local seconds = math.floor(os.clock()-started)
        local h = math.floor(seconds/3600)
        local m = math.floor(seconds%3600/60)
        local s = seconds%60

        pages.Dashboard =
            "DASHBOARD\n\nFPS: "..fps..
            "\nPING: "..ping.." ms"..
            "\nUPTIME: "..string.format("%02d:%02d:%02d",h,m,s)

        if content.Text:find("DASHBOARD") then
            content.Text = pages.Dashboard
        end
    end
end)

content.Text = pages.Dashboard

print("UnknownX loaded!")
