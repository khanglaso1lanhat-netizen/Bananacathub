-- BANANA CAT HUB - SEA 2 TEST
-- Samsung A12 / Delta Android
-- No Fast Attack

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "BananaCatHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(300, 340)
main.Position = UDim2.new(0.5, -150, 0.5, -170)
main.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
main.Active = true
main.Draggable = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -45, 0, 42)
title.Position = UDim2.fromOffset(10, 0)
title.BackgroundTransparency = 1
title.Text = "BANANA CAT HUB"
title.TextColor3 = Color3.fromRGB(100, 255, 120)
title.Font = Enum.Font.GothamBold
title.TextSize = 17
title.Parent = main

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(32, 32)
close.Position = UDim2.new(1, -37, 0, 5)
close.Text = "X"
close.Parent = main

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

local function makeButton(text, y, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -20, 0, 36)
    b.Position = UDim2.fromOffset(10, y)
    b.BackgroundColor3 = Color3.fromRGB(43, 43, 52)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Text = text
    b.Font = Enum.Font.Gotham
    b.TextSize = 13
    b.Parent = main
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
    b.MouseButton1Click:Connect(callback)
    return b
end

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 35)
status.Position = UDim2.fromOffset(10, 285)
status.BackgroundTransparency = 1
status.Text = "Status: Ready"
status.TextColor3 = Color3.fromRGB(100, 255, 120)
status.Font = Enum.Font.GothamBold
status.TextSize = 12
status.Parent = main

local islands = {
    "Kingdom of Rose",
    "Green Zone",
    "Graveyard",
    "Snow Mountain",
    "Hot and Cold"
}

local mobs = {
    ["Kingdom of Rose"] = {"Raider", "Mercenary"},
    ["Green Zone"] = {"Marine Captain", "Zombie"},
    ["Graveyard"] = {"Zombie", "Vampire"},
    ["Snow Mountain"] = {"Snow Trooper", "Winter Warrior"},
    ["Hot and Cold"] = {"Lab Subordinate", "Magma Ninja", "Lava Pirate"}
}

local selectedIsland = islands[1]
local selectedMob = mobs[selectedIsland][1]

local islandButton
islandButton = makeButton("Island: " .. selectedIsland, 55, function()
    local index = table.find(islands, selectedIsland) or 1
    index = index % #islands + 1
    selectedIsland = islands[index]
    selectedMob = mobs[selectedIsland][1]
    islandButton.Text = "Island: " .. selectedIsland
    status.Text = "Island selected!"
end)

local mobButton
mobButton = makeButton("Mob: " .. selectedMob, 100, function()
    local list = mobs[selectedIsland]
    local index = table.find(list, selectedMob) or 1
    index = index % #list + 1
    selectedMob = list[index]
    mobButton.Text = "Mob: " .. selectedMob
    status.Text = "Mob selected!"
end)

local farmEnabled = false
local farmButton
farmButton = makeButton("Auto Farm: OFF", 145, function()
    farmEnabled = not farmEnabled
    farmButton.Text = "Auto Farm: " .. (farmEnabled and "ON" or "OFF")
    status.Text = farmEnabled and "Farm demo enabled" or "Farm stopped"
end)

local questEnabled = false
local questButton
questButton = makeButton("Auto Quest: OFF", 190, function()
    questEnabled = not questEnabled
    questButton.Text = "Auto Quest: " .. (questEnabled and "ON" or "OFF")
    status.Text = questEnabled and "Quest demo enabled" or "Quest stopped"
end)

makeButton("Save Current Position", 235, function()
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if root then
        _G.BananaSavedPosition = root.CFrame
        status.Text = "Position saved!"
    end
end)

print("Banana Cat Hub loaded!")
