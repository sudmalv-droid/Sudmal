-- Находим локального игрока (вас)
local player = game.Players.LocalPlayer

-- Создаем главное невидимое полотно для интерфейса
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "GodModeUI"
screenGui.ResetOnSpawn = false -- Интерфейс не пропадет после смерти

-- Защита для инжекторов: пытаемся скрыть GUI в CoreGui, если это возможно, 
-- иначе используем стандартный PlayerGui
local success, err = pcall(function()
    screenGui.Parent = game:GetService("CoreGui")
end)
if not success then
    screenGui.Parent = player:WaitForChild("PlayerGui")
end

-- Создаем само окошко (Frame)
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 200, 0, 100) -- Ширина 200, Высота 100
frame.Position = UDim2.new(0.5, -100, 0.5, -50) -- По центру экрана
frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40) -- Темно-серый цвет
frame.BorderSizePixel = 2
frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
frame.Active = true
frame.Draggable = true -- Делает окошко перемещаемым по экрану!
frame.Parent = screenGui

-- Создаем кнопку внутри окошка
local button = Instance.new("TextButton")
button.Size = UDim2.new(1, -20, 1, -20) -- Немного меньше окна
button.Position = UDim2.new(0, 10, 0, 10) -- Отступы от краев
button.BackgroundColor3 = Color3.fromRGB(200, 50, 50) -- Красный цвет изначально
button.Text = "Включить Бессмертие"
button.TextColor3 = Color3.fromRGB(255, 255, 255)
button.TextScaled = true
button.Font = Enum.Font.SourceSansBold
button.Parent = frame

-- Функция, которая сработает при нажатии на кнопку
button.MouseButton1Click:Connect(function()
    -- Получаем вашего персонажа
    local character = player.Character
    if character then
        local humanoid = character:FindFirstChild("Humanoid")
        if humanoid then
            -- Делаем здоровье бесконечным
            humanoid.MaxHealth = math.huge
            humanoid.Health = math.huge
            
            -- Визуально меняем кнопку, чтобы было понятно, что скрипт сработал
            button.Text = "АКТИВИРОВАНО"
            button.BackgroundColor3 = Color3.fromRGB(50, 200, 50) -- Меняем цвет на зеленый
        end
    end
end)

-- Создаем маленькую кнопку для закрытия меню (крестик)
local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 25, 0, 25)
closeButton.Position = UDim2.new(1, -25, 0, 0)
closeButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
closeButton.Text = "X"
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.Font = Enum.Font.SourceSansBold
closeButton.TextScaled = true
closeButton.Parent = frame

-- Функция закрытия (удаляет интерфейс)
closeButton.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)
