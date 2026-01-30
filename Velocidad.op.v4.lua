-- JAV!!X!? Speed Control - Script LIMPIO y SIMPLE 2026
-- Botones grandes + y - , menú arrastrable

print("JAV!!X!? Speed Control cargando...")

local player = game.Players.LocalPlayer
local UIS = game:GetService("UserInputService")

task.wait(2)  -- Espera para que cargue bien en Delta

local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

local currentSpeed = 16
local minSpeed = 16
local maxSpeed = 700
local step = 10

-- ScreenGui
local sg = Instance.new("ScreenGui")
sg.Name = "JAVSpeedSimple"
sg.ResetOnSpawn = false
sg.Parent = game:GetService("CoreGui")

-- Frame principal (arriba centrado)
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 340, 0, 180)
frame.Position = UDim2.new(0.5, -170, 0.05, 0)  -- Arriba en pantalla
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
frame.BorderSizePixel = 0
frame.Active = true  -- Necesario para drag y toques
frame.Parent = sg

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

-- Título
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.BackgroundTransparency = 1
title.Text = "CREADO POR: JAV!!X!?"
title.TextColor3 = Color3.fromRGB(255, 100, 100)
title.Font = Enum.Font.GothamBold
title.TextSize = 26
title.TextStrokeTransparency = 0.8
title.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
title.Parent = frame

-- Velocidad actual
local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(1, 0, 0, 50)
speedLabel.Position = UDim2.new(0, 0, 0, 40)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "Velocidad: 16 (máx 700)"
speedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
speedLabel.Font = Enum.Font.GothamSemibold
speedLabel.TextSize = 30
speedLabel.Parent = frame

-- Botón +
local plus = Instance.new("TextButton")
plus.Size = UDim2.new(0, 100, 0, 70)
plus.Position = UDim2.new(0.25, -50, 0, 90)
plus.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
plus.Text = "+"
plus.TextColor3 = Color3.fromRGB(255, 255, 255)
plus.Font = Enum.Font.GothamBold
plus.TextSize = 48
plus.BorderSizePixel = 0
plus.Active = true
plus.Parent = frame

local plusCorner = Instance.new("UICorner")
plusCorner.CornerRadius = UDim.new(0, 10)
plusCorner.Parent = plus

-- Botón -
local minus = Instance.new("TextButton")
minus.Size = UDim2.new(0, 100, 0, 70)
minus.Position = UDim2.new(0.75, -50, 0, 90)
minus.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
minus.Text = "-"
minus.TextColor3 = Color3.fromRGB(255, 255, 255)
minus.Font = Enum.Font.GothamBold
minus.TextSize = 48
minus.BorderSizePixel = 0
minus.Active = true
minus.Parent = frame

local minusCorner = Instance.new("UICorner")
minusCorner.CornerRadius = UDim.new(0, 10)
minusCorner.Parent = minus

-- Función actualizar velocidad
local function updateSpeed()
    humanoid.WalkSpeed = currentSpeed
    speedLabel.Text = "Velocidad: " .. currentSpeed .. " (máx 700)"
end

-- Eventos para botones (reforzados para Delta móvil)
local function increase()
    if currentSpeed < maxSpeed then
        currentSpeed = currentSpeed + step
        updateSpeed()
        print("JAV!!X!? + → " .. currentSpeed)
    end
end

local function decrease()
    if currentSpeed > minSpeed then
        currentSpeed = currentSpeed - step
        updateSpeed()
        print("JAV!!X!? - → " .. currentSpeed)
    end
end

plus.Activated:Connect(increase)
plus.MouseButton1Down:Connect(increase)
plus.TouchTap:Connect(increase)

minus.Activated:Connect(decrease)
minus.MouseButton1Down:Connect(decrease)
minus.TouchTap:Connect(decrease)

-- Drag del menú (agarra cualquier parte del frame)
local dragging = false
local dragStart, startPos

frame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- Actualizar al respawnear
player.CharacterAdded:Connect(function(newChar)
    character = newChar
    humanoid = newChar:WaitForChild("Humanoid")
    task.wait(0.5)
    updateSpeed()
end)

updateSpeed()

print("JAV!!X!? Speed ULTRA FIX cargado.")
print("Botones + y - deben aparecer y responder al tocar.")
print("Arrastra el rectángulo entero para moverlo.")
print("Si no aparecen, reinstala Delta o dime los logs de consola.")
