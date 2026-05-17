local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local pgui = CoreGui:FindFirstChild("RobloxGui") or CoreGui

if pgui:FindFirstChild("LightMarkerManager") then
    pgui.LightMarkerManager:Destroy()
end

if Workspace:FindFirstChild("LightVisualMarkers") then
    Workspace.LightVisualMarkers:Destroy()
end

local markerFolder = Instance.new("Folder")
markerFolder.Name = "LightVisualMarkers"
markerFolder.Parent = Workspace

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "LightMarkerManager"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = pgui

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 320, 0, 430)
mainFrame.Position = UDim2.new(0.5, -160, 0.4, -215)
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
title.Text = "Marker Manager Pro"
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

local configFrame = Instance.new("Frame")
configFrame.Size = UDim2.new(1, -20, 0, 40)
configFrame.Position = UDim2.new(0, 10, 0, 45)
configFrame.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
configFrame.BorderSizePixel = 0
configFrame.Parent = mainFrame

local configCorner = Instance.new("UICorner")
configCorner.CornerRadius = UDim.new(0, 4)
configCorner.Parent = configFrame

local shapeBtn = Instance.new("TextButton")
shapeBtn.Size = UDim2.new(0, 135, 1, -10)
shapeBtn.Position = UDim2.new(0, 5, 0, 5)
shapeBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
shapeBtn.BorderSizePixel = 0
shapeBtn.Text = "Форма: Сфера"
shapeBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
shapeBtn.TextSize = 11
shapeBtn.Font = Enum.Font.GothamMedium
shapeBtn.Parent = configFrame

local shapeCorner = Instance.new("UICorner")
shapeCorner.CornerRadius = UDim.new(0, 4)
shapeCorner.Parent = shapeBtn

local colorBtn = Instance.new("TextButton")
colorBtn.Size = UDim2.new(0, 145, 1, -10)
colorBtn.Position = UDim2.new(1, -150, 0, 5)
colorBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
colorBtn.BorderSizePixel = 0
colorBtn.Text = "Цвет: Красный"
colorBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
colorBtn.TextSize = 11
colorBtn.Font = Enum.Font.GothamMedium
colorBtn.Parent = configFrame

local colorCorner = Instance.new("UICorner")
colorCorner.CornerRadius = UDim.new(0, 4)
colorCorner.Parent = colorBtn

local shapes = {Enum.PartType.Ball, Enum.PartType.Block, Enum.PartType.Cylinder}
local shapeNames = {"Сфера", "Куб", "Цилиндр"}
local currentShapeIndex = 1

local colors = {Color3.fromRGB(255, 50, 50), Color3.fromRGB(50, 255, 50), Color3.fromRGB(50, 150, 255), Color3.fromRGB(255, 200, 50), Color3.fromRGB(200, 50, 255)}
local colorNames = {"Красный", "Зеленый", "Синий", "Желтый", "Фиолетовый"}
local currentColorIndex = 1

shapeBtn.MouseButton1Click:Connect(function()
    currentShapeIndex = currentShapeIndex % #shapes + 1
    shapeBtn.Text = "Форма: " .. shapeNames[currentShapeIndex]
end)

colorBtn.MouseButton1Click:Connect(function()
    currentColorIndex = currentColorIndex % #colors + 1
    colorBtn.Text = "Цвет: " .. colorNames[currentColorIndex]
    colorBtn.TextColor3 = colors[currentColorIndex]
end)

local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -20, 1, -180)
scroll.Position = UDim2.new(0, 10, 0, 95)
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
addBtn.Text = "Добавить позицию"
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
copyAllBtn.Text = "Скопировать все"
copyAllBtn.TextColor3 = Color3.fromRGB(230, 230, 230)
copyAllBtn.TextSize = 12
copyAllBtn.Font = Enum.Font.GothamMedium
copyAllBtn.Parent = mainFrame

local copyAllCorner = Instance.new("UICorner")
copyAllCorner.CornerRadius = UDim.new(0, 4)
copyAllCorner.Parent = copyAllBtn

local markerCount = 0

local function updateScroll()
    scroll.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y)
end

layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(updateScroll)

local function createMarkerItem(pos, shapeType, markerColor)
    markerCount = markerCount + 1
    local id = markerCount
    local formattedPos = string.format("%.1f, %.1f, %.1f", pos.X, pos.Y, pos.Z)
    
    local worldMarker = Instance.new("Part")
    worldMarker.Name = "Marker_" .. id
    worldMarker.Shape = shapeType
    worldMarker.Size = Vector3.new(2, 2, 2)
    worldMarker.Position = pos
    worldMarker.Color = markerColor
    worldMarker.Material = Enum.Material.Neon
    worldMarker.Anchored = true
    worldMarker.CanCollide = false
    worldMarker.Parent = markerFolder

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
    posLabel.Text = "[" .. formattedPos .. "]"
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
        if worldMarker then worldMarker:Destroy() end
        item:Destroy()
        updateScroll()
    end)
end

addBtn.MouseButton1Click:Connect(function()
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if root then
        createMarkerItem(root.Position, shapes[currentShapeIndex], colors[currentColorIndex])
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
        setclipboard(table.concat(output, "   "))
        copyAllBtn.Text = "Скопировано!"
        task.wait(1)
        copyAllBtn.Text = "Скопировать все"
    end
end)

closeBtn.MouseButton1Click:Connect(function()
    if markerFolder then markerFolder:Destroy() end
    screenGui:Destroy()
end)
