-- Saber Simulator God Hatch GUI
-- Interface sofisticada para controlar hatch, luck, speed, raridade, e ganho simulado de coroas

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RS = game:GetService("ReplicatedStorage")
local WS = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")

-- Configurações iniciais
local config = {
    eggName = "Basic Egg",
    amount = 100,
    hatchSpeed = 0.1,
    luck = 1.0,
    rarity = "Legendary",
    refundCrown = true
}

-- Criação da interface
local ScreenGui = Instance.new("ScreenGui", CoreGui)
ScreenGui.Name = "GodHatchUI"
local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0, 300, 0, 260)
Frame.Position = UDim2.new(0.5, -150, 0.5, -130)
Frame.BackgroundColor3 = Color3.fromRGB(20,20,20)

-- Título
local title = Instance.new("TextLabel", Frame)
title.Size = UDim2.new(1,0,0,30)
title.Text = "God Hatch Panel"
title.TextColor3 = Color3.fromRGB(255,255,255)
title.BackgroundColor3 = Color3.fromRGB(40,40,40)
title.Font = Enum.Font.GothamBold
title.TextSize = 16

-- Função utilitária para slider e dropdown
local function addLabel(text, y)
    local l = Instance.new("TextLabel", Frame)
    l.Size = UDim2.new(1, -20, 0, 20)
    l.Position = UDim2.new(0,10,0,y)
    l.Text = text
    l.TextColor3 = Color3.new(1,1,1)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.Gotham
    l.TextSize = 14
    return l
end

-- Dropdown: Escolher ovo
addLabel("Egg:", 40)
local eggInput = Instance.new("TextBox", Frame)
eggInput.Size = UDim2.new(0.6,0,0,25)
eggInput.Position = UDim2.new(0.35,0,0,40)
eggInput.Text = config.eggName
eggInput.TextColor3 = Color3.new(1,1,1)
eggInput.BackgroundColor3 = Color3.fromRGB(50,50,50)

-- Slider de quantidade
addLabel("Quantidade de ovos:", 75)
local amtBox = Instance.new("TextBox", Frame)
amtBox.Size = UDim2.new(0.6,0,0,25)
amtBox.Position = UDim2.new(0.35,0,0,75)
amtBox.Text = tostring(config.amount)
amtBox.TextColor3 = Color3.new(1,1,1)
amtBox.BackgroundColor3 = Color3.fromRGB(50,50,50)

-- Hatch Speed
addLabel("Velocidade (seg):", 110)
local speedBox = Instance.new("TextBox", Frame)
speedBox.Size = UDim2.new(0.6,0,0,25)
speedBox.Position = UDim2.new(0.35,0,0,110)
speedBox.Text = tostring(config.hatchSpeed)
speedBox.TextColor3 = Color3.new(1,1,1)
speedBox.BackgroundColor3 = Color3.fromRGB(50,50,50)

-- Luck
addLabel("Lucky multiplier:", 145)
local luckBox = Instance.new("TextBox", Frame)
luckBox.Size = UDim2.new(0.6,0,0,25)
luckBox.Position = UDim2.new(0.35,0,0,145)
luckBox.Text = tostring(config.luck)
luckBox.TextColor3 = Color3.new(1,1,1)
luckBox.BackgroundColor3 = Color3.fromRGB(50,50,50)

-- Raridade
addLabel("Raridade (Common, Rare...):", 180)
local rareBox = Instance.new("TextBox", Frame)
rareBox.Size = UDim2.new(0.6,0,0,25)
rareBox.Position = UDim2.new(0.35,0,0,180)
rareBox.Text = config.rarity
rareBox.TextColor3 = Color3.new(1,1,1)
rareBox.BackgroundColor3 = Color3.fromRGB(50,50,50)

-- Botão de executar hatch
local goButton = Instance.new("TextButton", Frame)
goButton.Size = UDim2.new(1, -20, 0, 30)
goButton.Position = UDim2.new(0,10,0,215)
goButton.Text = "Iniciar Hatch"
goButton.BackgroundColor3 = Color3.fromRGB(34,197,94)
goButton.TextColor3 = Color3.new(1,1,1)
goButton.Font = Enum.Font.GothamSemibold
goButton.TextSize = 14

-- Função principal
goButton.MouseButton1Click:Connect(function()
    config.eggName = eggInput.Text
    config.amount = tonumber(amtBox.Text) or config.amount
    config.hatchSpeed = tonumber(speedBox.Text) or config.hatchSpeed
    config.luck = tonumber(luckBox.Text) or config.luck
    config.rarity = rareBox.Text

    for i = 1, config.amount do
        -- Simula chamada de servidor para hatch/eggs
        local remote = RS:FindFirstChild("BuyEgg")
        if remote and remote:IsA("RemoteEvent") then
            remote:FireServer(config.eggName, config.luck)
        end
        -- Se refund ativado, concede coroas manualmente
        if config.refundCrown then
            -- Adiciona no leaderboard do jogador
            local stats = LocalPlayer:FindFirstChild("leaderstats")
            if stats and stats:FindFirstChild("Crown") then
                stats.Crown.Value = stats.Crown.Value + (remote.Price or 1)
            end
        end
        wait(config.hatchSpeed)
    end
end)
