local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local pgui = CoreGui:FindFirstChild("RobloxGui") or CoreGui

if pgui:FindFirstChild("LightMarkerManager") then
    pgui.LightMarkerManager:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "LightMarkerManager"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = pgui

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 300, 0, 390)
mainFrame.Position = UDim2.new(0.5, -150, 0.4, -195)
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 6)
corner.Parent = mainFrame

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 35)
header.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
header.BorderSizePixel = 0
header.Parent = mainFrame

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 6)
headerCorner.Parent = header

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -40, 1, 0)
title.Position = UDim2.new(0, 10, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Marker Manager"
title.TextColor3 = Color3.fromRGB(230, 230, 230)
title.TextSize = 14
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -35, 0, 2.5)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "×"
closeBtn.TextColor3 = Color3.fromRGB(150, 150, 150)
closeBtn.TextSize = 20
closeBtn.Font = Enum.Font.Gotham
closeBtn.Parent = header

local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -20, 1, -135)
scroll.Position = UDim2.new(0, 10, 0, 45)
scroll.BackgroundTransparency = 1
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.ScrollBarThickness = 4
scroll.ScrollBarImageColor3 = Color3.fromRGB(60, 60, 60)
scroll.Parent = mainFrame

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 5)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = scroll

local addBtn = Instance.new("TextButton")
addBtn.Size = UDim2.new(1, -20, 0, 35)
addBtn.Position = UDim2.new(0, 10, 1, -85)
addBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
addBtn.BorderSizePixel = 0
addBtn.Text = "Добавить текущую позицию"
addBtn.TextColor3 = Color3.fromRGB(230, 230, 230)
addBtn.TextSize = 12
addBtn.Font = Enum.Font.GothamMedium
addBtn.Parent = mainFrame

local addCorner = Instance.new("UICorner")
addCorner.CornerRadius = UDim.new(0, 4)
addCorner.Parent = addBtn

local copyAllBtn = Instance.new("TextButton")
copyAllBtn.Size = UDim2.new(1, -20, 0, 35)
copyAllBtn.Position = UDim2.new(0, 10, 1, -40)
copyAllBtn.BackgroundColor3 = Color3.fromRGB(35, 55, 35)
copyAllBtn.BorderSizePixel = 0
copyAllBtn.Text = "Скопировать все метки"
copyAllBtn.TextColor3 = Color3.fromRGB(230, 230, 230)
copyAllBtn.TextSize = 12
copyAllBtn.Font = Enum.Font.GothamMedium
copyAllBtn.Parent = mainFrame

local copyAllCorner = Instance.new("UICorner")
copyAllCorner.CornerRadius = UDim.new(0, 4)
copyAllCorner.Parent = copyAllBtn

local markerCount = 0
local savedPositions = {}

local function updateScroll()
    scroll.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y)
end

layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(updateScroll)

local function createMarkerItem(pos)
    markerCount = markerCount + 1
    local id = markerCount
    local formattedPos = string.format("%.1f, %.1f, %.1f", pos.X, pos.Y, pos.Z)
    
    savedPositions[id] = formattedPos
    
    local item = Instance.new("Frame")
    item.Size = UDim2.new(1, -6, 0, 35)
    item.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    item.BorderSizePixel = 0
    item.Parent = scroll
    
    local itemCorner = Instance.new("UICorner")
    itemCorner.CornerRadius = UDim.new(0, 4)
    itemCorner.Parent = item
    
    local posLabel = Instance.new("TextLabel")
    posLabel.Size = UDim2.new(1, -70, 1, 0)
    posLabel.Position = UDim2.new(0, 8, 0, 0)
    posLabel.BackgroundTransparency = 1
    posLabel.Text = "Метка " .. id .. ": [" .. formattedPos .. "]"
    posLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
    posLabel.TextSize = 11
    posLabel.Font = Enum.Font.Gotham
    posLabel.TextXAlignment = Enum.TextXAlignment.Left
    posLabel.Parent = item
    
    local copyBtn = Instance.new("TextButton")
    copyBtn.Size = UDim2.new(0, 25, 0, 25)
    copyBtn.Position = UDim2.new(1, -60, 0, 5)
    copyBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    copyBtn.BorderSizePixel = 0
    copyBtn.Text = "📋"
    copyBtn.TextSize = 12
    copyBtn.Parent = item
    
    local copyCorner = Instance.new("UICorner")
    copyCorner.CornerRadius = UDim.new(0, 4)
    copyCorner.Parent = copyBtn
    
    local delBtn = Instance.new("TextButton")
    delBtn.Size = UDim2.new(0, 25, 0, 25)
    delBtn.Position = UDim2.new(1, -30, 0, 5)
    delBtn.BackgroundColor3 = Color3.fromRGB(70, 40, 40)
    delBtn.BorderSizePixel = 0
    delBtn.Text = "✕"
    delBtn.TextColor3 = Color3.fromRGB(230, 150, 150)
    delBtn.TextSize = 12
    delBtn.Font = Enum.Font.GothamBold
    delBtn.Parent = item
    
    local delCorner = Instance.new("UICorner")
    delCorner.CornerRadius = UDim.new(0, 4)
    delCorner.Parent = delBtn
    
    copyBtn.MouseButton1Click:Connect(function()
        if setclipboard then
            setclipboard(formattedPos)
            copyBtn.Text = "✓"
            task.wait(0.8)
            copyBtn.Text = "📋"
        end
    end)
    
    delBtn.MouseButton1Click:Connect(function()
        savedPositions[id] = nil
        item:Destroy()
        updateScroll()
    end)
end

addBtn.MouseButton1Click:Connect(function()
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if root then
        createMarkerItem(root.Position)
    end
end)

copyAllBtn.MouseButton1Click:Connect(function()
    local output = {}
    for _, item in ipairs(scroll:GetChildren()) do
        if item:IsA("Frame") then
            local label = item:FindFirstChildOfClass("TextLabel")
            if label then
                local coord = string.match(label.Text, "%[(.-)%]")
                if coord then
                    table.insert(output, coord)
                end
            end
        end
    end
    
    if #output > 0 and setclipboard then
        local resultString = table.concat(output, "   ")
        setclipboard(resultString)
        
        copyAllBtn.Text = "Скопировано!"
        task.wait(1)
        copyAllBtn.Text = "Скопировать все метки"
    end
end)

closeBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)
