--[[
    RELGUI 6.1
    - Фон: Черный, Линии: Белые, Текст: Белый
    - TextureID: 104793804024326
    - 4 вкладки: Эффекты / Утилиты / Музыка / Арсенал
    - Музыка: 4 трека + кастом из строк
    - Версия: 6.1 (две цифры: 6.1 -> 6.2 -> ... -> 6.9 -> 7.0)
]]

pcall(function()
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "RELGUI 6.1",
        Text = "BY RELKORM636",
        Icon = "rbxassetid://104793804024326",
        Duration = 5
    })
end)

local TextureID = "rbxassetid://104793804024326"
local MusicID1 = "95156028272944"
local MusicID2 = "94795824357273"
local MusicID3 = "1839246711"
local MusicID4 = "139488665764275"

local container = nil
pcall(function() container = game:GetService("CoreGui") end)
if not container then pcall(function() container = game.CoreGui end) end
if not container then pcall(function() container = game.Players.LocalPlayer.PlayerGui end) end
if not container then return end

local gui = Instance.new("ScreenGui")
gui.Name = "RELGUI_6.1"
gui.ResetOnSpawn = false
gui.Parent = container

-- Главное окно
local outer = Instance.new("Frame")
outer.Size = UDim2.new(0, 374, 0, 540)
outer.Position = UDim2.new(0.5, -187, 0.5, -270)
outer.BackgroundTransparency = 1
outer.Parent = gui

-- Ручка
local handle = Instance.new("TextButton")
handle.Size = UDim2.new(0, 30, 1, 0)
handle.BackgroundColor3 = Color3.new(0, 0, 0)
handle.BorderColor3 = Color3.new(1, 1, 1)
handle.BorderSizePixel = 2
handle.Text = "⇅"
handle.TextColor3 = Color3.new(1, 1, 1)
handle.Font = Enum.Font.GothamBold
handle.TextSize = 16
handle.AutoButtonColor = false
handle.Parent = outer

-- Окно
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 340, 1, 0)
frame.Position = UDim2.new(0, 32, 0, 0)
frame.BackgroundColor3 = Color3.new(0, 0, 0)
frame.BorderColor3 = Color3.new(1, 1, 1)
frame.BorderSizePixel = 2
frame.Parent = outer

-- Заголовок
local titleBar = Instance.new("TextLabel")
titleBar.Size = UDim2.new(1, 0, 0, 30)
titleBar.BackgroundColor3 = Color3.new(0, 0, 0)
titleBar.BorderColor3 = Color3.new(1, 1, 1)
titleBar.Text = "RELGUI 6.1"
titleBar.TextColor3 = Color3.new(1, 1, 1)
titleBar.Font = Enum.Font.GothamBold
titleBar.TextSize = 14
titleBar.Parent = frame

-- Кнопки в заголовке
local clearBtn = Instance.new("TextButton")
clearBtn.Size = UDim2.new(0, 60, 0, 22)
clearBtn.Position = UDim2.new(0, 3, 0, 4)
clearBtn.BackgroundColor3 = Color3.new(0, 0, 0)
clearBtn.BorderColor3 = Color3.new(1, 1, 1)
clearBtn.Text = "Сброс"
clearBtn.TextColor3 = Color3.new(1, 1, 1)
clearBtn.Font = Enum.Font.GothamBold
clearBtn.TextSize = 10
clearBtn.Parent = titleBar

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 22, 0, 22)
minBtn.Position = UDim2.new(1, -70, 0, 4)
minBtn.BackgroundColor3 = Color3.new(0, 0, 0)
minBtn.BorderColor3 = Color3.new(1, 1, 1)
minBtn.Text = "—"
minBtn.TextColor3 = Color3.new(1, 1, 1)
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 16
minBtn.Parent = titleBar

local greenX = Instance.new("TextButton")
greenX.Size = UDim2.new(0, 22, 0, 22)
greenX.Position = UDim2.new(1, -46, 0, 4)
greenX.BackgroundColor3 = Color3.new(0, 0, 0)
greenX.BorderColor3 = Color3.new(1, 1, 1)
greenX.Text = "X"
greenX.TextColor3 = Color3.new(1, 1, 1)
greenX.Font = Enum.Font.GothamBold
greenX.TextSize = 12
greenX.Parent = titleBar

local redX = Instance.new("TextButton")
redX.Size = UDim2.new(0, 22, 0, 22)
redX.Position = UDim2.new(1, -22, 0, 4)
redX.BackgroundColor3 = Color3.new(0, 0, 0)
redX.BorderColor3 = Color3.new(1, 1, 1)
redX.Text = "X"
redX.TextColor3 = Color3.new(1, 1, 1)
redX.Font = Enum.Font.GothamBold
redX.TextSize = 12
redX.Parent = titleBar

-- Вкладки
local tabBar = Instance.new("Frame")
tabBar.Size = UDim2.new(1, 0, 0, 30)
tabBar.Position = UDim2.new(0, 0, 0, 30)
tabBar.BackgroundColor3 = Color3.new(0, 0, 0)
tabBar.BorderColor3 = Color3.new(1, 1, 1)
tabBar.BorderSizePixel = 1
tabBar.Parent = frame

local function createTabBtn(text, xOffset, width)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, width, 1, 0)
    b.Position = UDim2.new(0, xOffset, 0, 0)
    b.BackgroundColor3 = Color3.new(0, 0, 0)
    b.BorderColor3 = Color3.new(1, 1, 1)
    b.BorderSizePixel = 1
    b.Text = text
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 11
    b.Parent = tabBar
    return b
end

local tab1 = createTabBtn("Эффекты", 0, 85)
local tab2 = createTabBtn("Утилиты", 85, 85)
local tab3 = createTabBtn("Музыка", 170, 85)
local tab4 = createTabBtn("Арсенал", 255, 85)

local content = Instance.new("Frame")
content.Size = UDim2.new(1, 0, 1, -60)
content.Position = UDim2.new(0, 0, 0, 60)
content.BackgroundTransparency = 1
content.Parent = frame

local function createPage()
    local p = Instance.new("ScrollingFrame")
    p.Size = UDim2.new(1, 0, 1, 0)
    p.BackgroundTransparency = 1
    p.BorderSizePixel = 0
    p.CanvasSize = UDim2.new(0, 0, 0, 800)
    p.ScrollBarThickness = 5
    p.ScrollBarImageColor3 = Color3.new(1, 1, 1)
    p.ScrollBarImageTransparency = 0.5
    p.Visible = false
    p.Parent = content
    return p
end

local page1 = createPage()
local page2 = createPage()
local page3 = createPage()
local page4 = createPage()

local function switchTab(page, tabBtn)
    page1.Visible = false; page2.Visible = false; page3.Visible = false; page4.Visible = false
    tab1.BackgroundColor3 = Color3.new(0, 0, 0); tab2.BackgroundColor3 = Color3.new(0, 0, 0)
    tab3.BackgroundColor3 = Color3.new(0, 0, 0); tab4.BackgroundColor3 = Color3.new(0, 0, 0)
    page.Visible = true
    tabBtn.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
end

local function btn(parent, text, yPos, color)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -12, 0, 30)
    b.Position = UDim2.new(0, 6, 0, yPos)
    b.BackgroundColor3 = color or Color3.new(0, 0, 0)
    b.BorderColor3 = Color3.new(1, 1, 1)
    b.Text = text
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 12
    b.Parent = parent
    return b
end

-- Вкладка 1: Эффекты
local skyBtn = btn(page1, "Сменить Скайбокс", 5); local decalBtn = btn(page1, "Спам Декаль", 41)
local partBtn = btn(page1, "Частицы на всё", 77); local fireBtn = btn(page1, "Огонь на всё", 113)
local boomBtn = btn(page1, "Взорвать всех", 149); local killBtn = btn(page1, "Убить всех", 185); local detachBtn = btn(page1, "Отсоединить всё", 221)

-- Вкладка 2: Утилиты
local platBtn = btn(page2, "Зелёная платформа", 5); local removePlatBtn = btn(page2, "Убрать платформу", 41)
local tpBtn = btn(page2, "Телепорт к платформе", 77); local flingBtn = btn(page2, "Fling All", 113)
local frzBtn = btn(page2, "Freeze All", 149); local godBtn = btn(page2, "God Mode", 185); local lagBtn = btn(page2, "Lag Switch", 221)

-- Вкладка 3: Музыка
local function createInput(parent, labelText, defaultText, xPos, yPos, width)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0, 60, 0, 25); lbl.Position = UDim2.new(0, xPos, 0, yPos)
    lbl.BackgroundTransparency = 1; lbl.Text = labelText; lbl.TextColor3 = Color3.new(1, 1, 1)
    lbl.Font = Enum.Font.GothamBold; lbl.TextSize = 12; lbl.TextXAlignment = Enum.TextXAlignment.Left; lbl.Parent = parent
    local box = Instance.new("TextBox")
    box.Size = UDim2.new(0, width, 0, 25); box.Position = UDim2.new(0, xPos + 85, 0, yPos)
    box.BackgroundColor3 = Color3.new(0, 0, 0); box.BorderColor3 = Color3.new(1, 1, 1); box.BorderSizePixel = 2
    box.Text = defaultText; box.TextColor3 = Color3.new(1, 1, 1); box.Font = Enum.Font.GothamBold; box.TextSize = 12; box.Parent = parent
    return box
end

local musicIDBox = createInput(page3, "ID:", "94795824357273", 10, 5, 110)
local musicSpdBox = createInput(page3, "Speed:", "0.143", 10, 35, 110)
local musicVolBox = createInput(page3, "Vol:", "100", 10, 65, 110)

local music1Btn = btn(page3, "Включить 1 (ID: 951...)", 100, Color3.new(0, 0.2, 0))
local music2Btn = btn(page3, "Включить 2 (ID: 947...)", 135, Color3.new(0, 0.2, 0))
local music3Btn = btn(page3, "Включить 3 (ID: 183...)", 170, Color3.new(0, 0.2, 0))
local music4Btn = btn(page3, "Включить 4 (ID: 139...)", 205, Color3.new(0, 0.2, 0))
local playCustomBtn = btn(page3, "Включить из строк", 240, Color3.new(0.2, 0.2, 0))
local stopAllBtn = btn(page3, "Выключить всю музыку", 275, Color3.new(0.2, 0, 0))
page3.CanvasSize = UDim2.new(0, 0, 0, 320)

-- Вкладка 4: АРСЕНАЛ
local y4 = 5
local function createPairBtn(parent, name, y)
    local on = btn(parent, name .. " [ВКЛ]", y)
    local off = btn(parent, name .. " [ВЫКЛ]", y + 30)
    return on, off
end

local hBox = createInput(page4, "Рост:", "2", 10, 5, 80)
local wBox = createInput(page4, "Ширина:", "2", 10, 35, 80)
local spdBox = createInput(page4, "Скорость:", "16", 10, 65, 80)
local jmpBox = createInput(page4, "Прыжок:", "50", 10, 95, 80)
y4 = 130

local szOn, szOff = createPairBtn(page4, "Stretcher (Размер)", y4); y4 = y4 + 65
local jumpOn, jumpOff = createPairBtn(page4, "Вечный прыжок", y4); y4 = y4 + 65
local sOn, sOff = createPairBtn(page4, "Sound Troller", y4); y4 = y4 + 65
local rOn, rOff = createPairBtn(page4, "Rainbow Skin", y4); y4 = y4 + 65
local fOn, fOff = createPairBtn(page4, "Fire Aura", y4); y4 = y4 + 65
local pOn, pOff = createPairBtn(page4, "Char Particles", y4); y4 = y4 + 65
local bOn, bOff = createPairBtn(page4, "Bender (Изгиб)", y4); y4 = y4 + 65
local flySpeedBox = createInput(page4, "Скор. флая:", "1", 10, y4, 80); y4 = y4 + 35
local flyOn, flyOff = createPairBtn(page4, "Fly (Полёт)", y4); y4 = y4 + 65

local tpToolBtn = btn(page4, "Получить Teleport Tool", y4)
y4 = y4 + 35
local npcKillBtn = btn(page4, "NPC Killer (Убить)", y4, Color3.new(0.2, 0, 0))

page4.CanvasSize = UDim2.new(0, 0, 0, y4 + 40)

tab1.MouseButton1Click:Connect(function() switchTab(page1, tab1) end)
tab2.MouseButton1Click:Connect(function() switchTab(page2, tab2) end)
tab3.MouseButton1Click:Connect(function() switchTab(page3, tab3) end)
tab4.MouseButton1Click:Connect(function() switchTab(page4, tab4) end)
switchTab(page1, tab1)

-- Перетаскивание
local drag, start, orig = false, nil, nil
handle.InputBegan:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then drag = true; start = input.Position; orig = outer.Position end end)
handle.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then drag = false end end)
game:GetService("UserInputService").InputChanged:Connect(function(input) if drag and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then local delta = input.Position - start; outer.Position = UDim2.new(orig.X.Scale, orig.X.Offset + delta.X, orig.Y.Scale, orig.Y.Offset + delta.Y) end end)

-- Сворачивание
local isMinimized = false
minBtn.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    if isMinimized then outer.Size = UDim2.new(0, 374, 0, 30); frame.Size = UDim2.new(0, 340, 0, 30); tabBar.Visible = false; content.Visible = false; minBtn.Text = "+"
    else outer.Size = UDim2.new(0, 374, 0, 540); frame.Size = UDim2.new(0, 340, 1, 0); tabBar.Visible = true; content.Visible = true; minBtn.Text = "—" end
end)

-- ПЕРЕМЕННЫЕ
local parts, atts, fires = {}, {}, {}
local skyObj, plat = nil, nil
local godConn, lagConn, lagOn = nil, nil, false
local currentMusic = nil
local arsenalSounds, rainbowConn, arsenalFires, arsenalParticles = {}, nil, {}, {}
local benderConn, benderOriginals, isBending = nil, {}, false
local jumpConn, jumpActive = nil, false
local flyActive, flyConn, flySpeed = false, nil, 1
local flyTpWalking = false
local flyBg, flyBv = nil, nil
local dayLoopConn = nil

-- ЛОГИКА МУЗЫКИ
local function playMusic(id, spd, vol)
    if currentMusic then currentMusic:Destroy(); currentMusic = nil end
    local cleanId = tostring(id):gsub("%D", "")
    if cleanId == "" then return end
    currentMusic = Instance.new("Sound")
    currentMusic.SoundId = "rbxassetid://" .. cleanId
    currentMusic.Volume = tonumber(vol) or 11
    currentMusic.PlaybackSpeed = tonumber(spd) or 1
    currentMusic.Looped = true
    currentMusic.Parent = workspace
    currentMusic:Play()
end

music1Btn.MouseButton1Click:Connect(function() playMusic(MusicID1, 0.2, 11) end)
music2Btn.MouseButton1Click:Connect(function() playMusic(MusicID2, 0.143, 11) end)
music3Btn.MouseButton1Click:Connect(function() playMusic(MusicID3, 1, 11) end)
music4Btn.MouseButton1Click:Connect(function() playMusic(MusicID4, 1, 11) end)
playCustomBtn.MouseButton1Click:Connect(function()
    playMusic(musicIDBox.Text, musicSpdBox.Text, musicVolBox.Text)
end)
stopAllBtn.MouseButton1Click:Connect(function()
    if currentMusic then currentMusic:Destroy(); currentMusic = nil end
end)

-- TELEPORT TOOL
tpToolBtn.MouseButton1Click:Connect(function()
    local plr = game.Players.LocalPlayer
    local bp = plr:FindFirstChild("Backpack")
    if not bp then return end
    local oldTool = bp:FindFirstChild("Teleport Tool") or plr.Character:FindFirstChild("Teleport Tool")
    if oldTool then oldTool:Destroy() end
    local tool = Instance.new("Tool")
    tool.Name = "Teleport Tool"
    tool.RequiresHandle = false
    tool.CanBeDropped = false
    tool.Activated:Connect(function()
        local mouse = plr:GetMouse()
        local target = mouse.Target
        if target then
            local char = plr.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hrp then
                if target.Parent and target.Parent:FindFirstChild("Humanoid") then
                    hrp.CFrame = target.Parent.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
                else
                    hrp.CFrame = CFrame.new(target.Position + Vector3.new(0, 3, 0))
                end
            end
        end
    end)
    tool.Parent = bp
end)

-- ВЕЧНЫЙ ПРЫЖОК
local function applyInfiniteJump(char)
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if hum then hum.JumpPower = 100; hum.JumpHeight = 100; hum.UseJumpPower = true end
end
jumpOn.MouseButton1Click:Connect(function()
    if jumpActive then return end
    jumpActive = true
    local char = game.Players.LocalPlayer.Character
    if not char then return end
    applyInfiniteJump(char)
    jumpConn = game:GetService("UserInputService").JumpRequest:Connect(function()
        if jumpActive and char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
        end
    end)
    game.Players.LocalPlayer.CharacterAdded:Connect(function(newChar) if jumpActive then task.wait(0.5); applyInfiniteJump(newChar) end end)
end)
jumpOff.MouseButton1Click:Connect(function()
    jumpActive = false
    if jumpConn then jumpConn:Disconnect(); jumpConn = nil end
    local char = game.Players.LocalPlayer.Character
    if char then local hum = char:FindFirstChildOfClass("Humanoid"); if hum then hum.JumpPower = 50; hum.JumpHeight = 7.2 end end
end)

-- АРСЕНАЛ (Эффекты)
sOn.MouseButton1Click:Connect(function() for _, obj in ipairs(workspace:GetDescendants()) do if obj:IsA("Sound") and not obj.Name:lower():find("step") then pcall(function() obj.Volume = 10; obj.Looped = true; obj:Play(); table.insert(arsenalSounds, obj) end) end end end)
sOff.MouseButton1Click:Connect(function() for _, s in ipairs(arsenalSounds) do if s and s.Parent then s.Volume = 1; s.Looped = false end end; arsenalSounds = {} end)

rOn.MouseButton1Click:Connect(function() if rainbowConn then rainbowConn:Disconnect() end; local char = game.Players.LocalPlayer.Character; if not char then return end; rainbowConn = game:GetService("RunService").RenderStepped:Connect(function() local color = Color3.fromHSV(tick() % 1, 1, 1); for _, part in ipairs(char:GetDescendants()) do if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then part.Color = color end end end) end)
rOff.MouseButton1Click:Connect(function() if rainbowConn then rainbowConn:Disconnect(); rainbowConn = nil end; local char = game.Players.LocalPlayer.Character; if char then for _, part in ipairs(char:GetDescendants()) do if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then part.Color = Color3.fromRGB(255, 204, 153) end end end end)

fOn.MouseButton1Click:Connect(function() local char = game.Players.LocalPlayer.Character; if not char then return end; for _, part in ipairs(char:GetDescendants()) do if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then local f = Instance.new("Fire"); f.Size = 8; f.Heat = 20; f.Color = Color3.new(1, 0.3, 0); f.Parent = part; table.insert(arsenalFires, f) end end end)
fOff.MouseButton1Click:Connect(function() for _, f in ipairs(arsenalFires) do if f and f.Parent then f:Destroy() end end; arsenalFires = {} end)

pOn.MouseButton1Click:Connect(function() for _, p in ipairs(game.Players:GetPlayers()) do if p.Character then for _, part in ipairs(p.Character:GetDescendants()) do if part:IsA("BasePart") and not part:FindFirstChild("ArsPart") then local att = Instance.new("Attachment"); att.Name = "ArsPart"; att.Parent = part; local pe = Instance.new("ParticleEmitter"); pe.Texture = TextureID; pe.Rate = 50; pe.Parent = att; table.insert(arsenalParticles, att) end end end end end)
pOff.MouseButton1Click:Connect(function() for _, att in ipairs(arsenalParticles) do if att and att.Parent then att:Destroy() end end; arsenalParticles = {} end)

bOn.MouseButton1Click:Connect(function()
    if isBending then return end
    local char = game.Players.LocalPlayer.Character
    if not char or not char:FindFirstChild("Torso") then return end
    isBending = true; benderOriginals = {}
    local torso = char.Torso
    local motors = {torso:FindFirstChild("Neck"), torso:FindFirstChild("Left Shoulder"), torso:FindFirstChild("Right Shoulder"), torso:FindFirstChild("Left Hip"), torso:FindFirstChild("Right Hip")}
    for _, m in ipairs(motors) do if m then benderOriginals[m] = m.C0 end end
    benderConn = game:GetService("RunService").RenderStepped:Connect(function()
        local t = tick() * 2; local bend = (math.sin(t) + 1) / 2
        if torso.Neck and benderOriginals[torso.Neck] then torso.Neck.C0 = benderOriginals[torso.Neck] * CFrame.Angles(0, 0, math.rad(-90 * bend)) end
        if torso["Left Shoulder"] and benderOriginals[torso["Left Shoulder"]] then torso["Left Shoulder"].C0 = benderOriginals[torso["Left Shoulder"]] * CFrame.Angles(0, 0, math.rad(-120 * bend)) end
        if torso["Right Shoulder"] and benderOriginals[torso["Right Shoulder"]] then torso["Right Shoulder"].C0 = benderOriginals[torso["Right Shoulder"]] * CFrame.Angles(0, 0, math.rad(120 * bend)) end
        if torso["Left Hip"] and benderOriginals[torso["Left Hip"]] then torso["Left Hip"].C0 = benderOriginals[torso["Left Hip"]] * CFrame.Angles(math.rad(60 * bend), 0, 0) end
        if torso["Right Hip"] and benderOriginals[torso["Right Hip"]] then torso["Right Hip"].C0 = benderOriginals[torso["Right Hip"]] * CFrame.Angles(math.rad(-60 * bend), 0, 0) end
    end)
end)
bOff.MouseButton1Click:Connect(function() isBending = false; if benderConn then benderConn:Disconnect(); benderConn = nil end; for m, orig in pairs(benderOriginals) do if m and m.Parent then m.C0 = orig end end; benderOriginals = {} end)

szOn.MouseButton1Click:Connect(function()
    local char = game.Players.LocalPlayer.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if hum then
        local s = tonumber(spdBox.Text); local j = tonumber(jmpBox.Text)
        if s then hum.WalkSpeed = s end
        if j then hum.JumpPower = j; hum.UseJumpPower = true end
    end
    if hum and hum.RigType == Enum.HumanoidRigType.R6 then
        local torso, hrp = char:FindFirstChild("Torso"), char:FindFirstChild("HumanoidRootPart")
        if not torso or not hrp then return end
        local h = tonumber(hBox.Text) or 1; local w = tonumber(wBox.Text) or 1
        local base = {Head = Vector3.new(2, 1, 1), Torso = Vector3.new(2, 2, 1), ["Left Arm"] = Vector3.new(1, 2, 1), ["Right Arm"] = Vector3.new(1, 2, 1), ["Left Leg"] = Vector3.new(1, 2, 1), ["Right Leg"] = Vector3.new(1, 2, 1)}
        for name, b in pairs(base) do local p = char:FindFirstChild(name); if p then p.Size = Vector3.new(b.X * w, b.Y * h, b.Z * w) end end
        hrp.Size = Vector3.new(2 * w, 2 * h, 1 * w)
        for _, m in ipairs(torso:GetChildren()) do if m:IsA("Motor6D") then if not m:GetAttribute("O") then m:SetAttribute("O", m.C0) end; m.C0 = CFrame.new(Vector3.new(m:GetAttribute("O").Position.X * w, m:GetAttribute("O").Position.Y * h, m:GetAttribute("O").Position.Z * w)) * m:GetAttribute("O").Rotation end end
    end
end)
szOff.MouseButton1Click:Connect(function()
    hBox.Text = "1"; wBox.Text = "1"; spdBox.Text = "16"; jmpBox.Text = "50"
    local char = game.Players.LocalPlayer.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 16; hum.JumpPower = 50; hum.JumpHeight = 7.2 end
        if char:FindFirstChild("Torso") then
            local base = {Head = Vector3.new(2, 1, 1), Torso = Vector3.new(2, 2, 1), ["Left Arm"] = Vector3.new(1, 2, 1), ["Right Arm"] = Vector3.new(1, 2, 1), ["Left Leg"] = Vector3.new(1, 2, 1), ["Right Leg"] = Vector3.new(1, 2, 1)}
            for name, b in pairs(base) do local p = char:FindFirstChild(name); if p then p.Size = b end end
            if char.HumanoidRootPart then char.HumanoidRootPart.Size = Vector3.new(2, 2, 1) end
        end
    end
end)

-- FLY
local function stopFly()
    flyActive = false; flyTpWalking = false
    if flyBg then pcall(function() flyBg:Destroy() end); flyBg = nil end
    if flyBv then pcall(function() flyBv:Destroy() end); flyBv = nil end
    local char = game.Players.LocalPlayer.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.PlatformStand = false end
        if char:FindFirstChild("Animate") then char.Animate.Disabled = false end
        for _, v in ipairs(char:GetDescendants()) do if v:IsA("AnimationTrack") then pcall(function() v:AdjustSpeed(1) end) end end
    end
    if flyConn then flyConn:Disconnect(); flyConn = nil end
end

local function startFly()
    if flyActive then return end
    local plr = game.Players.LocalPlayer
    local char = plr.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local basePart = char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso")
    if not basePart then return end
    flyActive = true; flySpeed = 1; flyTpWalking = true
    task.spawn(function()
        local hb = game:GetService("RunService").Heartbeat
        while flyTpWalking and flyActive do
            hb:Wait()
            local c = plr.Character
            if not c then break end
            local h = c:FindFirstChildOfClass("Humanoid")
            if not h or not h.Parent then break end
            if h.MoveDirection.Magnitude > 0 then pcall(function() c:TranslateBy(h.MoveDirection) end) end
        end
    end)
    if char:FindFirstChild("Animate") then char.Animate.Disabled = true end
    for _, v in ipairs(hum:GetPlayingAnimationTracks()) do pcall(function() v:AdjustSpeed(0) end) end
    hum.PlatformStand = true
    local ctrl = {f = 0, b = 0, l = 0, r = 0}
    local lastctrl = {f = 0, b = 0, l = 0, r = 0}
    local maxspeed = 50
    local speedVal = 0
    flyBg = Instance.new("BodyGyro"); flyBg.P = 9e4; flyBg.MaxTorque = Vector3.new(9e9, 9e9, 9e9); flyBg.CFrame = basePart.CFrame; flyBg.Parent = basePart
    flyBv = Instance.new("BodyVelocity"); flyBv.Velocity = Vector3.new(0, 0.1, 0); flyBv.MaxForce = Vector3.new(9e9, 9e9, 9e9); flyBv.Parent = basePart
    local UIS = game:GetService("UserInputService")
    local cam = workspace.CurrentCamera
    flyConn = game:GetService("RunService").RenderStepped:Connect(function()
        if not flyActive then return end
        local c = plr.Character
        if not c or not c.Parent then stopFly(); return end
        local h = c:FindFirstChildOfClass("Humanoid")
        if not h or h.Health <= 0 then stopFly(); return end
        ctrl.f = (UIS:IsKeyDown(Enum.KeyCode.W) and 1 or 0)
        ctrl.b = (UIS:IsKeyDown(Enum.KeyCode.S) and 1 or 0)
        ctrl.l = (UIS:IsKeyDown(Enum.KeyCode.A) and 1 or 0)
        ctrl.r = (UIS:IsKeyDown(Enum.KeyCode.D) and 1 or 0)
        local upDown = 0
        if UIS:IsKeyDown(Enum.KeyCode.Space) then upDown = upDown + 1 end
        if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then upDown = upDown - 1 end
        local spd = tonumber(flySpeedBox.Text) or 1
        if spd < 1 then spd = 1 end
        if spd > maxspeed then spd = maxspeed end
        flySpeed = spd
        if ctrl.l + ctrl.r ~= 0 or ctrl.f + ctrl.b ~= 0 then
            speedVal = speedVal + 0.5 + (speedVal / maxspeed)
            if speedVal > maxspeed then speedVal = maxspeed end
        elseif not (ctrl.l + ctrl.r ~= 0 or ctrl.f + ctrl.b ~= 0) and speedVal ~= 0 then
            speedVal = speedVal - 1
            if speedVal < 0 then speedVal = 0 end
        end
        local moveVec
        if (ctrl.l + ctrl.r) ~= 0 or (ctrl.f + ctrl.b) ~= 0 then
            moveVec = ((cam.CoordinateFrame.LookVector * (ctrl.f - ctrl.b)) + ((cam.CoordinateFrame * CFrame.new(ctrl.r - ctrl.l, (ctrl.f - ctrl.b) * 0.2, 0).p) - cam.CoordinateFrame.p)) * speedVal
            lastctrl = {f = ctrl.f, b = ctrl.b, l = ctrl.l, r = ctrl.r}
        elseif (ctrl.l + ctrl.r) == 0 and (ctrl.f + ctrl.b) == 0 and speedVal ~= 0 then
            moveVec = ((cam.CoordinateFrame.LookVector * (lastctrl.f - lastctrl.b)) + ((cam.CoordinateFrame * CFrame.new(lastctrl.r - lastctrl.l, (lastctrl.f - lastctrl.b) * 0.2, 0).p) - cam.CoordinateFrame.p)) * speedVal
        else
            moveVec = Vector3.new(0, 0, 0)
        end
        moveVec = moveVec + Vector3.new(0, upDown * spd, 0)
        flyBv.Velocity = moveVec
        flyBg.CFrame = cam.CoordinateFrame * CFrame.Angles(-math.rad((ctrl.f - ctrl.b) * 50 * speedVal / maxspeed), 0, 0)
    end)
end

flyOn.MouseButton1Click:Connect(function() startFly() end)
flyOff.MouseButton1Click:Connect(function() stopFly(); flySpeedBox.Text = "1" end)

game:GetService("Players").LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(0.7)
    if char then
        local h = char:FindFirstChildOfClass("Humanoid")
        if h then h.PlatformStand = false end
        local anim = char:FindFirstChild("Animate")
        if anim then anim.Disabled = false end
    end
end)

npcKillBtn.MouseButton1Click:Connect(function()
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("Humanoid") and obj.Parent then
            local isP = false; for _, p in ipairs(game.Players:GetPlayers()) do if p.Character == obj.Parent then isP = true break end end
            if not isP then obj.Health = 0; task.wait(0.01) end
        end
    end
end)

-- ФУНКЦИИ ПЕРВЫХ ДВУХ ВКЛАДОК
function changeSky()
    if skyObj then skyObj:Destroy() end
    skyObj = Instance.new("Sky")
    skyObj.SkyboxBk = TextureID
    skyObj.SkyboxDn = TextureID
    skyObj.SkyboxFt = TextureID
    skyObj.SkyboxLf = TextureID
    skyObj.SkyboxRt = TextureID
    skyObj.SkyboxUp = TextureID
    skyObj.Parent = game:GetService("Lighting")

    local Lighting = game:GetService("Lighting")
    if dayLoopConn then dayLoopConn:Disconnect() end
    dayLoopConn = game:GetService("RunService").Heartbeat:Connect(function()
        pcall(function()
            Lighting.ClockTime = 14
            Lighting.Brightness = 2
            Lighting.FogEnd = 100000
            Lighting.GlobalShadows = false
        end)
    end)
end

function spamDecals() for _, x in ipairs(workspace:GetDescendants()) do if x:IsA("BasePart") then for _, f in ipairs({"Front","Back","Left","Right","Top","Bottom"}) do local d = Instance.new("Decal"); d.Texture = TextureID; d.Face = Enum.NormalId[f]; d.Parent = x end end end end
function toggleParts() if #parts > 0 then for _, x in ipairs(parts) do if x and x.Parent then x:Destroy() end end; for _, x in ipairs(atts) do if x and x.Parent then x:Destroy() end end; parts = {}; atts = {}; return end; for _, x in ipairs(workspace:GetDescendants()) do if x:IsA("BasePart") then local a = Instance.new("Attachment"); a.Parent = x; local e = Instance.new("ParticleEmitter"); e.Texture = TextureID; e.Rate = 40; e.Parent = a; table.insert(atts, a); table.insert(parts, e) end end end
function toggleFires() if #fires > 0 then for _, x in ipairs(fires) do if x and x.Parent then x:Destroy() end end; fires = {}; return end; for _, x in ipairs(workspace:GetDescendants()) do if x:IsA("BasePart") then local f = Instance.new("Fire"); f.Size = 12; f.Heat = 20; f.Parent = x; table.insert(fires, f) end end end
function explodeAll() for _, p in ipairs(game.Players:GetPlayers()) do if p ~= game.Players.LocalPlayer and p.Character then local r = p.Character:FindFirstChild("HumanoidRootPart"); if r then local e = Instance.new("Explosion"); e.BlastRadius = 15; e.Position = r.Position; e.Parent = workspace end end end end
function killAll() for _, p in ipairs(game.Players:GetPlayers()) do if p ~= game.Players.LocalPlayer and p.Character then local h = p.Character:FindFirstChildOfClass("Humanoid"); if h then h.Health = 0 end end end end
function detachAll() for _, x in ipairs(workspace:GetDescendants()) do if x:IsA("JointInstance") then x:Destroy() elseif x:IsA("BasePart") and x.Anchored then x.Anchored = false end end end
function makePlatform() if plat then return end; plat = Instance.new("Part"); plat.Size = Vector3.new(3000, 10, 3000); plat.Position = Vector3.new(0, -50, 0); plat.Anchored = true; plat.BrickColor = BrickColor.new("Lime green"); plat.Parent = workspace end
function removePlatform() if plat then plat:Destroy(); plat = nil end end
function teleportToPlatform() local hrp = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart"); if hrp and plat then hrp.CFrame = CFrame.new(0, -35, 0) end end
function flingAll() for _, p in ipairs(game.Players:GetPlayers()) do if p ~= game.Players.LocalPlayer and p.Character then local r = p.Character:FindFirstChild("HumanoidRootPart"); if r then local bv = Instance.new("BodyVelocity"); bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge); bv.Velocity = Vector3.new(math.random(-500, 500), 800, math.random(-500, 500)); bv.Parent = r; game:GetService("Debris"):AddItem(bv, 1) end end end end
function freezeAll() for _, p in ipairs(game.Players:GetPlayers()) do if p.Character then for _, x in ipairs(p.Character:GetDescendants()) do if x:IsA("BasePart") then x.Anchored = true end end end end end
function toggleGod() local c = game.Players.LocalPlayer.Character; if not c then return end; local h = c:FindFirstChildOfClass("Humanoid"); if not h then return end; if godConn then godConn:Disconnect(); godConn = nil; godBtn.Text = "God Mode" else godConn = h.HealthChanged:Connect(function(hp) if hp < h.MaxHealth then h.Health = h.MaxHealth end end); h.Health = h.MaxHealth; godBtn.Text = "God Mode (ON)" end end
function toggleLag() if lagOn then if lagConn then lagConn:Disconnect() end; lagOn = false; lagBtn.Text = "Lag Switch" else lagOn = true; lagBtn.Text = "Lag Switch (ON)"; lagConn = game:GetService("RunService").Heartbeat:Connect(function() for i = 1, 10 do local p = Instance.new("Part"); p.Size = Vector3.new(1,1,1); p.Position = Vector3.new(math.random(-20,20), math.random(-20,20), math.random(-20,20)); p.Parent = workspace; game:GetService("Debris"):AddItem(p, 0.1) end end) end end

function fullReset()
    if jumpConn then jumpConn:Disconnect() end; jumpActive = false
    for _, s in ipairs(arsenalSounds) do if s and s.Parent then s.Volume = 1; s.Looped = false end end; arsenalSounds = {}
    if rainbowConn then rainbowConn:Disconnect(); rainbowConn = nil end
    for _, f in ipairs(arsenalFires) do if f and f.Parent then f:Destroy() end end; arsenalFires = {}
    for _, att in ipairs(arsenalParticles) do if att and att.Parent then att:Destroy() end end; arsenalParticles = {}
    isBending = false; if benderConn then benderConn:Disconnect(); benderConn = nil end
    for m, orig in pairs(benderOriginals) do if m and m.Parent then m.C0 = orig end end; benderOriginals = {}
    stopFly()
    flySpeedBox.Text = "1"
    if currentMusic then currentMusic:Destroy(); currentMusic = nil end
    hBox.Text = "1"; wBox.Text = "1"; spdBox.Text = "16"; jmpBox.Text = "50"
    local char = game.Players.LocalPlayer.Character
    if char and char:FindFirstChild("Torso") then
        local base = {Head = Vector3.new(2, 1, 1), Torso = Vector3.new(2, 2, 1), ["Left Arm"] = Vector3.new(1, 2, 1), ["Right Arm"] = Vector3.new(1, 2, 1), ["Left Leg"] = Vector3.new(1, 2, 1), ["Right Leg"] = Vector3.new(1, 2, 1)}
        for name, b in pairs(base) do local p = char:FindFirstChild(name); if p then p.Size = b; p.Color = Color3.fromRGB(255, 204, 153) end end
        if char.HumanoidRootPart then char.HumanoidRootPart.Size = Vector3.new(2, 2, 1) end
        local hum = char:FindFirstChildOfClass("Humanoid"); if hum then hum.WalkSpeed = 16; hum.JumpPower = 50; hum.JumpHeight = 7.2 end
    end
    if lagConn then lagConn:Disconnect(); lagConn = nil end; lagOn = false; lagBtn.Text = "Lag Switch"
    if godConn then godConn:Disconnect(); godConn = nil end; godBtn.Text = "God Mode"
    if plat then plat:Destroy(); plat = nil end
    if skyObj then skyObj:Destroy(); skyObj = nil end
    if dayLoopConn then dayLoopConn:Disconnect(); dayLoopConn = nil end
    for _, x in ipairs(parts) do if x and x.Parent then x:Destroy() end end
    for _, x in ipairs(atts) do if x and x.Parent then x:Destroy() end end
    for _, x in ipairs(fires) do if x and x.Parent then x:Destroy() end end
    parts = {}; atts = {}; fires = {}
end

skyBtn.MouseButton1Click:Connect(changeSky); decalBtn.MouseButton1Click:Connect(spamDecals)
partBtn.MouseButton1Click:Connect(toggleParts); fireBtn.MouseButton1Click:Connect(toggleFires)
boomBtn.MouseButton1Click:Connect(explodeAll); killBtn.MouseButton1Click:Connect(killAll)
detachBtn.MouseButton1Click:Connect(detachAll); platBtn.MouseButton1Click:Connect(makePlatform)
removePlatBtn.MouseButton1Click:Connect(removePlatform); tpBtn.MouseButton1Click:Connect(teleportToPlatform)
flingBtn.MouseButton1Click:Connect(flingAll); frzBtn.MouseButton1Click:Connect(freezeAll)
godBtn.MouseButton1Click:Connect(toggleGod); lagBtn.MouseButton1Click:Connect(toggleLag)
clearBtn.MouseButton1Click:Connect(fullReset)
greenX.MouseButton1Click:Connect(function() gui:Destroy() end)
redX.MouseButton1Click:Connect(function() fullReset() gui:Destroy() end)