--[[ 
    Script Slap Battles: Auto-Farm Dual (Xeno Executor)
    Botón 1: Spam E (Guante Obby)
    Botón 2: Auto Click (Cualquier guante equipado)
]]

local Player = game.Players.LocalPlayer
local VIM = game:GetService("VirtualInputManager")
local RunService = game:GetService("RunService")

local autoObby = false
local autoSlap = false

-- --- CREACIÓN DE LA UI ---
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local ObbyBtn = Instance.new("TextButton")
local SlapBtn = Instance.new("TextButton")
local UIListLayout = Instance.new("UIListLayout")

ScreenGui.Name = "SlapFarmGui"
ScreenGui.Parent = game.CoreGui

-- Contenedor Principal
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.Position = UDim2.new(0.5, -75, 0.5, -50)
MainFrame.Size = UDim2.new(0, 160, 0, 110)
MainFrame.Active = true
MainFrame.Draggable = true -- Propiedad básica de arrastre compatible con Xeno

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

UIListLayout.Parent = MainFrame
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIListLayout.Padding = UDim.new(0, 10)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center

-- Función para estilo de botones
local function StyleButton(btn, text)
    btn.Size = UDim2.new(0, 140, 0, 40)
    btn.Font = Enum.Font.SourceSansBold
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 16
    btn.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = btn
end

StyleButton(ObbyBtn, "Auto Obby: OFF")
StyleButton(SlapBtn, "Auto Slap: OFF")
ObbyBtn.Parent = MainFrame
SlapBtn.Parent = MainFrame

-- --- LÓGICA DE BOTONES ---

ObbyBtn.MouseButton1Click:Connect(function()
    autoObby = not autoObby
    ObbyBtn.Text = autoObby and "Auto Obby: ON" or "Auto Obby: OFF"
    ObbyBtn.BackgroundColor3 = autoObby and Color3.fromRGB(0, 170, 0) or Color3.fromRGB(170, 0, 0)
end)

SlapBtn.MouseButton1Click:Connect(function()
    autoSlap = not autoSlap
    SlapBtn.Text = autoSlap and "Auto Slap: ON" or "Auto Slap: OFF"
    SlapBtn.BackgroundColor3 = autoSlap and Color3.fromRGB(0, 170, 0) or Color3.fromRGB(170, 0, 0)
end)

-- --- BUCLE DE EJECUCIÓN ---
RunService.Heartbeat:Connect(function()
    local Character = Player.Character
    if not Character then return end
    
    -- Lógica Auto Obby (Tecla E)
    if autoObby then
        local tool = Character:FindFirstChild("Obby")
        if tool then
            VIM:SendKeyEvent(true, Enum.KeyCode.E, false, game)
            task.wait(0.05)
            VIM:SendKeyEvent(false, Enum.KeyCode.E, false, game)
        end
    end

    -- Lógica Auto Slap (Clic Izquierdo)
    if autoSlap then
        local equippedTool = Character:FindFirstChildOfClass("Tool")
        if equippedTool then
            -- Simula el clic del mouse
            VIM:SendMouseButtonEvent(0, 0, 0, true, game, 0)
            task.wait(0.05)
            VIM:SendMouseButtonEvent(0, 0, 0, false, game, 0)
        end
    end
end)
