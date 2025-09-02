-- GG Hub - Script Único Final
-- Feito para Gui ✨

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

-------------------------------------------------
-- INTRO (Tela inicial GG Hub)
-------------------------------------------------
local introGui = Instance.new("ScreenGui")
introGui.IgnoreGuiInset = true
introGui.ResetOnSpawn = false
introGui.Parent = game:GetService("CoreGui")

local blackFrame = Instance.new("Frame")
blackFrame.Size = UDim2.new(1,0,1,0)
blackFrame.BackgroundColor3 = Color3.new(0,0,0)
blackFrame.Parent = introGui

local logoText = Instance.new("TextLabel")
logoText.Size = UDim2.new(1,0,1,0)
logoText.Text = "GG Hub"
logoText.Font = Enum.Font.GothamBlack
logoText.TextColor3 = Color3.fromRGB(0,255,0)
logoText.TextScaled = true
logoText.BackgroundTransparency = 1
logoText.Parent = blackFrame
logoText.TextTransparency = 1

for i=1,20 do
    logoText.TextTransparency = 1-(i/20)
    task.wait(0.05)
end
task.wait(2.5)
for i=1,20 do
    logoText.TextTransparency = i/20
    task.wait(0.05)
end
if introGui and introGui.Parent then
    introGui:Destroy()
end

-------------------------------------------------
-- GG HUB PRINCIPAL
-------------------------------------------------
local hubGui = Instance.new("ScreenGui")
hubGui.Name = "GGHub"
hubGui.ResetOnSpawn = false
hubGui.Parent = game:GetService("CoreGui")

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0,300,0,240)
mainFrame.Position = UDim2.new(0.3,0,0.3,0)
mainFrame.BackgroundColor3 = Color3.fromRGB(0,255,0)
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = hubGui

-- Título GGHub sempre visível
local title = Instance.new("TextButton")
title.Size = UDim2.new(1,0,0,40)
title.Text = "GGHub"
title.Font = Enum.Font.GothamBold
title.TextColor3 = Color3.new(0,0,0)
title.TextScaled = true
title.BackgroundColor3 = Color3.fromRGB(0,255,0)
title.Parent = mainFrame

local contentFrame = Instance.new("Frame")
contentFrame.Size = UDim2.new(1,0,1,-40)
contentFrame.Position = UDim2.new(0,0,0,40)
contentFrame.BackgroundTransparency = 1
contentFrame.Parent = mainFrame

local isOpen = true
title.MouseButton1Click:Connect(function()
    isOpen = not isOpen
    contentFrame.Visible = isOpen
end)

-------------------------------------------------
-- ABA CIRCULAR GG HUB
-------------------------------------------------
local hubOpen = true -- controla se o hub está aberto

-- Criar botão circular
local ggButton = Instance.new("ImageButton")
ggButton.Size = UDim2.new(0,60,0,60)
ggButton.Position = UDim2.new(0.05,0,0.05,0)
ggButton.Image = "rbxassetid://<ID_DA_SUA_IMAGEM>" -- coloque sua imagem GG Hub preto com verde
ggButton.BackgroundTransparency = 1
ggButton.Parent = game:GetService("CoreGui")

-- Criar efeito de brilho
local glow = Instance.new("UIStroke")
glow.Color = Color3.fromRGB(0,255,0)
glow.Thickness = 3
glow.Transparency = 0.3
glow.Parent = ggButton

-- Animação de brilho pulsante
task.spawn(function()
    while true do
        for i=0,1,0.02 do
            glow.Transparency = 0.3 + 0.2*math.sin(i*math.pi*2)
            task.wait(0.02)
        end
    end
end)

-- Função para mostrar/ocultar o hub
local function toggleHub()
    hubOpen = not hubOpen
    mainFrame.Visible = hubOpen
end

ggButton.MouseButton1Click:Connect(toggleHub)

-------------------------------------------------
-- SUPER PULO
-------------------------------------------------
local superJumpBtn = Instance.new("TextButton")
superJumpBtn.Size = UDim2.new(0,120,0,40)
superJumpBtn.Position = UDim2.new(0,10,0,10)
superJumpBtn.Text = "Super Pulo"
superJumpBtn.BackgroundColor3 = Color3.fromRGB(0,150,0)
superJumpBtn.TextColor3 = Color3.new(1,1,1)
superJumpBtn.Parent = contentFrame

superJumpBtn.MouseButton1Click:Connect(function()
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.JumpPower = 100
        hum:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

-------------------------------------------------
-- PLATAFORMA ON/OFF
-------------------------------------------------
local platform
local followPlatform = false

local platformBtn = Instance.new("TextButton")
platformBtn.Size = UDim2.new(0,120,0,40)
platformBtn.Position = UDim2.new(0,150,0,10)
platformBtn.Text = "Ativar Plataforma"
platformBtn.BackgroundColor3 = Color3.fromRGB(0,150,0)
platformBtn.TextColor3 = Color3.new(1,1,1)
platformBtn.Parent = contentFrame

platformBtn.MouseButton1Click:Connect(function()
    if not platform then
        platform = Instance.new("Part")
        platform.Size = Vector3.new(6,1,6)
        platform.Anchored = true
        platform.Color = Color3.fromRGB(0,255,0)
        platform.Parent = workspace
        followPlatform = true
        platformBtn.Text = "Desativar Plataforma"

        task.spawn(function()
            while followPlatform and platform do
                local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if root then
                    platform.Position = root.Position - Vector3.new(0,4,0)
                end
                task.wait(0.05)
            end
        end)
    else
        followPlatform = false
        platform:Destroy()
        platform = nil
        platformBtn.Text = "Ativar Plataforma"
    end
end)

-------------------------------------------------
-- SUBIR PLATAFORMA
-------------------------------------------------
local subirBtn = Instance.new("TextButton")
subirBtn.Size = UDim2.new(0,120,0,40)
subirBtn.Position = UDim2.new(0,10,0,60)
subirBtn.Text = "Subir Plataforma"
subirBtn.BackgroundColor3 = Color3.fromRGB(0,150,0)
subirBtn.TextColor3 = Color3.new(1,1,1)
subirBtn.Parent = contentFrame

subirBtn.MouseButton1Click:Connect(function()
    if platform then
        for i=1,20 do
            platform.Position = platform.Position + Vector3.new(0,0.5,0)
            task.wait(0.05)
        end
    end
end)

-------------------------------------------------
-- SLIDER DE VELOCIDADE (PC + MOBILE)
-------------------------------------------------
local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(0,280,0,20)
speedLabel.Position = UDim2.new(0,10,0,110)
speedLabel.Text = "Velocidade: 16"
speedLabel.Font = Enum.Font.Gotham
speedLabel.TextScaled = true
speedLabel.BackgroundTransparency = 1
speedLabel.TextColor3 = Color3.new(0,0,0)
speedLabel.Parent = contentFrame

local slider = Instance.new("Frame")
slider.Size = UDim2.new(0,280,0,20)
slider.Position = UDim2.new(0,10,0,140)
slider.BackgroundColor3 = Color3.fromRGB(0,200,0)
slider.Parent = contentFrame

local sliderKnob = Instance.new("Frame")
sliderKnob.Size = UDim2.new(0,20,1,0)
sliderKnob.Position = UDim2.new(0,0,0,0)
sliderKnob.BackgroundColor3 = Color3.fromRGB(0,100,0)
sliderKnob.Parent = slider

local dragging = false

local function startDrag(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
    end
end
slider.InputBegan:Connect(startDrag)
sliderKnob.InputBegan:Connect(startDrag)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch) then
        local posX = math.clamp(input.Position.X - slider.AbsolutePosition.X,0,slider.AbsoluteSize.X)
        sliderKnob.Position = UDim2.new(0,posX,0,0)
        local speed = math.max(16, math.floor((posX/slider.AbsoluteSize.X)*250))
        speedLabel.Text = "Velocidade: "..speed
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.WalkSpeed = speed
        end
    end
end)

-------------------------------------------------
-- PERSONAGEM FORTE
-------------------------------------------------
local function setupChar(char)
    task.wait(1)
    local hum = char:FindFirstChildOfClass("Humanoid")
    if hum then
        hum:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,false)
    end
end

LocalPlayer.CharacterAdded:Connect(setupChar)
if LocalPlayer.Character then
    setupChar(LocalPlayer.Character)
end
