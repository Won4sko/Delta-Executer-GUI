-- Создаем главное окно
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

-- Главное окно
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 300, 0, 200)
mainFrame.Position = UDim2.new(0.5, -150, 0.5, -100) -- По центру
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainFrame.BackgroundTransparency = 0.1
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

-- Скругление углов
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = mainFrame

-- Заголовок
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.Position = UDim2.new(0, 0, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Delta Executor"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

-- Кнопка
local button = Instance.new("TextButton")
button.Size = UDim2.new(0, 150, 0, 50)
button.Position = UDim2.new(0.5, -75, 0.5, -25)
button.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
button.Text = "Execute Script"
button.TextColor3 = Color3.fromRGB(255, 255, 255)
button.TextScaled = true
button.Font = Enum.Font.GothamBold
button.Parent = mainFrame

-- Скругление кнопки
local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 8)
btnCorner.Parent = button

-- Анимация кнопки при наведении
button.MouseEnter:Connect(function()
    button.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
end)

button.MouseLeave:Connect(function()
    button.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
end)

-- Загрузочное окно
local loadingFrame = Instance.new("Frame")
loadingFrame.Size = UDim2.new(0, 200, 0, 120)
loadingFrame.Position = UDim2.new(0.5, -100, 0.5, -60)
loadingFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
loadingFrame.BackgroundTransparency = 0.8
loadingFrame.BorderSizePixel = 0
loadingFrame.Visible = false
loadingFrame.Parent = screenGui

local loadCorner = Instance.new("UICorner")
loadCorner.CornerRadius = UDim.new(0, 12)
loadCorner.Parent = loadingFrame

local loadingText = Instance.new("TextLabel")
loadingText.Size = UDim2.new(1, 0, 1, 0)
loadingText.BackgroundTransparency = 1
loadingText.Text = "Loading..."
loadingText.TextColor3 = Color3.fromRGB(255, 255, 255)
loadingText.TextScaled = true
loadingText.Font = Enum.Font.GothamBold
loadingText.Parent = loadingFrame

-- Индикатор загрузки (спиннер)
local spinner = Instance.new("Frame")
spinner.Size = UDim2.new(0, 30, 0, 30)
spinner.Position = UDim2.new(0.5, -15, 0.7, 0)
spinner.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
spinner.BackgroundTransparency = 0.5
spinner.BorderSizePixel = 0
spinner.Parent = loadingFrame

local spinCorner = Instance.new("UICorner")
spinCorner.CornerRadius = UDim.new(1, 0)
spinCorner.Parent = spinner

-- Окно результата
local resultFrame = Instance.new("Frame")
resultFrame.Size = UDim2.new(0, 250, 0, 100)
resultFrame.Position = UDim2.new(0.5, -125, 0.5, -50)
resultFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
resultFrame.BackgroundTransparency = 0.1
resultFrame.BorderSizePixel = 0
resultFrame.Visible = false
resultFrame.Parent = screenGui

local resultCorner = Instance.new("UICorner")
resultCorner.CornerRadius = UDim.new(0, 12)
resultCorner.Parent = resultFrame

local resultText = Instance.new("TextLabel")
resultText.Size = UDim2.new(1, 0, 1, 0)
resultText.BackgroundTransparency = 1
resultText.Text = "✅ Script Executed!\nDelta is ready"
resultText.TextColor3 = Color3.fromRGB(0, 255, 150)
resultText.TextScaled = true
resultText.Font = Enum.Font.GothamBold
resultText.Parent = resultFrame

-- Кнопка закрытия результата
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 60, 0, 30)
closeBtn.Position = UDim2.new(0.5, -30, 0.8, 0)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
closeBtn.Text = "Close"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextScaled = true
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = resultFrame

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 6)
closeCorner.Parent = closeBtn

-- Логика кнопки
button.MouseButton1Click:Connect(function()
    -- Показываем загрузку
    loadingFrame.Visible = true
    mainFrame.Visible = false
    
    -- Анимация спиннера
    local spinAngle = 0
    local spinConnection = game:GetService("RunService").Heartbeat:Connect(function()
        spinAngle = spinAngle + 5
        spinner.Rotation = spinAngle
    end)
    
    -- Имитация загрузки (3 секунды)
    task.wait(3)
    
    -- Скрываем загрузку
    loadingFrame.Visible = false
    spinConnection:Disconnect()
    
    -- Показываем результат
    resultFrame.Visible = true
end)

-- Закрытие окна результата
closeBtn.MouseButton1Click:Connect(function()
    resultFrame.Visible = false
    mainFrame.Visible = true
end)
