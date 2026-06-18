local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

local farming = false
local targetTrophies = 250000

-- Простая GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "KeyboardTrophyFarm"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = player:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 280, 0, 180)
Frame.Position = UDim2.new(0.5, -140, 0.3, 0)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
Frame.BorderSizePixel = 0
Frame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = Frame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundTransparency = 1
Title.Text = "🏆 250K TROPHY FARM 🏆"
Title.TextColor3 = Color3.fromRGB(0, 255, 100)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.Parent = Frame

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, 0, 0, 30)
Status.Position = UDim2.new(0, 0, 0.3, 0)
Status.BackgroundTransparency = 1
Status.Text = "Статус: Ожидание..."
Status.TextColor3 = Color3.fromRGB(255, 255, 100)
Status.TextScaled = true
Status.Font = Enum.Font.Gotham
Status.Parent = Frame

local ToggleButton = Instance.new("TextButton")
ToggleButton.Size = UDim2.new(0.8, 0, 0, 50)
ToggleButton.Position = UDim2.new(0.1, 0, 0.6, 0)
ToggleButton.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
ToggleButton.Text = "🚀 СТАРТ ФАРМА"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.TextScaled = true
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.Parent = Frame

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 10)
ButtonCorner.Parent = ToggleButton

-- Функция телепорта (пример — меняй координаты под себя)
local function TeleportToSafePlace()
    if character and character:FindFirstChild("HumanoidRootPart") then
        character.HumanoidRootPart.CFrame = CFrame.new(0, 100, 0) -- ← замени на нужные координаты
        Status.Text = "🚀 ТЕЛЕПОРТ В БЕЗОПАСНОЕ МЕСТО!"
        wait(1)
    end
end

-- Основной цикл фарма
local function StartFarming()
    farming = true
    ToggleButton.Text = "⛔ СТОП"
    ToggleButton.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
    Status.Text = "Фармим трофеи... 🏃‍♂️💨"

    spawn(function()
        while farming do
            -- Здесь нужно адаптировать под механику игры
            -- Примеры типичных действий в +1 speed играх:
            
            -- 1. Быстрый бег / спам ходьбы
            if humanoid then
                humanoid.WalkSpeed = 1000
            end
            
            -- 2. Телепорт по чекпоинтам или трофеям (нужно найти нужные пути)
            if character:FindFirstChild("HumanoidRootPart") then
                -- Пример: летим вперёд
                character.HumanoidRootPart.CFrame = character.HumanoidRootPart.CFrame + character.HumanoidRootPart.CFrame.LookVector * 50
            end

            -- Проверка трофеев (пример — меняй на реальный путь к значению)
            local leaderstats = player:FindFirstChild("leaderstats")
            if leaderstats and leaderstats:FindFirstChild("Trophies") or leaderstats:FindFirstChild("Trophy") then
                local current = leaderstats.Trophies.Value or leaderstats.Trophy.Value
                Status.Text = "Трофеи: " .. current .. " / 250000"

                if current >= targetTrophies then
                    Status.Text = "🎉 250К ДОСТИГНУТО! УХОДИМ!"
                    wait(1)
                    TeleportToSafePlace()
                    farming = false
                    break
                end
            end

            wait(0.1) -- не спамим слишком сильно
        end
    end)
end

local function StopFarming()
    farming = false
    ToggleButton.Text = "🚀 СТАРТ ФАРМА"
    ToggleButton.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
    Status.Text = "Остановлено. Жду команды..."
    if humanoid then
        humanoid.WalkSpeed = 16
    end
end

-- Клик по кнопке
ToggleButton.MouseButton1Click:Connect(function()
    if not farming then
        StartFarming()
    else
        StopFarming()
    end
end)

-- Красивое уведомление при запуске
print("✅ Скрипт 250K Trophy Farm загружен! Нажимай кнопку и врывайся в топ 😂")
game.StarterGui:SetCore("SendNotification", {
    Title = "Keyboard Tower Farm";
    Text = "250К трофеев уже близко! Жми кнопку!";
    Duration = 5;
})
