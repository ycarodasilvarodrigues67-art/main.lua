local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local ScrollingFrame = Instance.new("ScrollingFrame")
local UIListLayout = Instance.new("UIListLayout")
local OpenBtn = Instance.new("TextButton")

ScreenGui.Parent = game.CoreGui

-- BOTÃO ABRIR/FECHAR
OpenBtn.Name = "OpenBtn"
OpenBtn.Parent = ScreenGui
OpenBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
OpenBtn.Position = UDim2.new(0, 10, 0.5, 0)
OpenBtn.Size = UDim2.new(0, 60, 0, 30)
OpenBtn.Text = "HACK"
OpenBtn.Font = Enum.Font.Code
OpenBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

-- PAINEL PRINCIPAL
MainFrame.Name = "HackMain"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
MainFrame.BorderSizePixel = 2
MainFrame.BorderColor3 = Color3.fromRGB(0, 255, 0)
MainFrame.Position = UDim2.new(0.5, -150, 0.5, -200)
MainFrame.Size = UDim2.new(0, 320, 0, 450)
MainFrame.Active = true
MainFrame.Draggable = true

Title.Parent = MainFrame
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Text = "SYSTEM CORRUPTED v6.1"
Title.TextColor3 = Color3.fromRGB(0, 255, 0)
Title.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Title.Font = Enum.Font.Code

ScrollingFrame.Parent = MainFrame
ScrollingFrame.Size = UDim2.new(1, -10, 1, -50)
ScrollingFrame.Position = UDim2.new(0, 5, 0, 45)
ScrollingFrame.CanvasSize = UDim2.new(0, 0, 11, 0) -- Espaço extra pra rolar
ScrollingFrame.BackgroundTransparency = 1

UIListLayout.Parent = ScrollingFrame
UIListLayout.Padding = UDim.new(0, 8)

local function AddButton(txt, callback)
    local btn = Instance.new("TextButton")
    btn.Parent = ScrollingFrame
    btn.Size = UDim2.new(1, -10, 0, 35)
    btn.Text = "> " .. txt
    btn.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    btn.TextColor3 = Color3.fromRGB(0, 255, 0)
    btn.Font = Enum.Font.Code
    btn.MouseButton1Click:Connect(callback)
end

local function AddInput(placeholder, color)
    local box = Instance.new("TextBox")
    box.Parent = ScrollingFrame
    box.Size = UDim2.new(1, -10, 0, 35)
    box.PlaceholderText = placeholder
    box.Text = ""
    box.BackgroundColor3 = color or Color3.fromRGB(255, 255, 255)
    box.TextColor3 = Color3.fromRGB(0, 0, 0)
    box.Font = Enum.Font.Code
    return box
end

-- --- CAMPO DE ALVO ---
local inputTarget = AddInput("@all, @me, @others ou NOME", Color3.fromRGB(0, 255, 0))

-- --- COMANDOS ---
AddButton("EXECUTAR KICK", function()
    game.ReplicatedStorage.ExecutorReplicado:FireServer("kick", inputTarget.Text, "Hacker Te Expulsou")
end)

local inputMsg = AddInput("Texto da Mensagem")
AddButton("ENVIAR MENSAGEM", function()
    game.ReplicatedStorage.ExecutorReplicado:FireServer("msg", inputTarget.Text, inputMsg.Text)
end)

local inputSize = AddInput("Tamanho (ex: 10)")
AddButton("APLICAR TAMANHO", function()
    game.ReplicatedStorage.ExecutorReplicado:FireServer("size", inputTarget.Text, tonumber(inputSize.Text) or 5)
end)

local inputSpeed = AddInput("Velocidade (ex: 200)")
AddButton("APLICAR VELOCIDADE", function()
    game.ReplicatedStorage.ExecutorReplicado:FireServer("speed", inputTarget.Text, tonumber(inputSpeed.Text) or 100)
end)

AddButton("MATAR (KILL)", function()
    game.ReplicatedStorage.ExecutorReplicado:FireServer("kill", inputTarget.Text)
end)

-- --- IDS E AMBIENTE ---

-- CAIXA E BOTÃO DO CHÃO
local inputChao = AddInput("ID DA IMAGEM PRO CHÃO")
AddButton("APLICAR CHÃO", function()
    game.ReplicatedStorage.ExecutorReplicado:FireServer("chao", "@all", tonumber(inputChao.Text))
end)

local inputSky = AddInput("ID do SKYBOX")
AddButton("APLICAR SKYBOX", function()
    game.ReplicatedStorage.ExecutorReplicado:FireServer("sky", "@all", tonumber(inputSky.Text))
end)

local inputSom = AddInput("ID do SOM")
AddButton("TOCAR SOM", function()
    game.ReplicatedStorage.ExecutorReplicado:FireServer("som", "@all", tonumber(inputSom.Text))
end)

-- GERAL
AddButton("TRANSFORMAR TODOS (SKIN)", function() game.ReplicatedStorage.TransformarTodos:FireServer() end)
AddButton("PEGAR ESPADA", function() game.ReplicatedStorage.ExecutorGive:FireServer("Sword") end)
AddButton("PEGAR ARMA", function() game.ReplicatedStorage.ExecutorGive:FireServer("Arma") end)
AddButton("TRAZER TODOS (BRING)", function() game.ReplicatedStorage.BringEvent:FireServer() end)
