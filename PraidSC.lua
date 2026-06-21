-- Проверка на повторный запуск скрипта
if _G.PraidSCHubLoaded then return end
_G.PraidSCHubLoaded = true

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

-- Создание ScreenGui в защищенной папке CoreGui (или PlayerGui, если CoreGui недоступен)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PraidSC_Hub"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function() ScreenGui.Parent = game:GetService("CoreGui") end)
if not ScreenGui.Parent then ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

-- Функция плавного и стабильного перетаскивания (Drag) для мобильных устройств и ПК
local function makeDraggable(gui)
    local dragging, dragInput, dragStart, startPos
    gui.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = gui.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    gui.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            gui.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

-- ====================================================================
-- ОКНО АВТОРИЗАЦИИ (ВВОД ПАРОЛЯ)
-- ====================================================================
local AuthFrame = Instance.new("Frame")
AuthFrame.Size = UDim2.new(0, 320, 0, 180)
AuthFrame.Position = UDim2.new(0.5, -160, 0.4, -90)
AuthFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
AuthFrame.BorderSizePixel = 0
AuthFrame.Parent = ScreenGui
makeDraggable(AuthFrame)

local AuthCorner = Instance.new("UICorner")
AuthCorner.CornerRadius = UDim.new(0, 12)
AuthCorner.Parent = AuthFrame

local AuthStroke = Instance.new("UIStroke")
AuthStroke.Color = Color3.fromRGB(0, 150, 255)
AuthStroke.Thickness = 2
AuthStroke.Parent = AuthFrame

local AuthTitle = Instance.new("TextLabel")
AuthTitle.Size = UDim2.new(1, 0, 0, 40)
AuthTitle.BackgroundTransparency = 1
AuthTitle.Text = "PraidSC | Введите Пароль"
AuthTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
AuthTitle.Font = Enum.Font.GothamBold
AuthTitle.TextSize = 16
AuthTitle.Parent = AuthFrame

local PasswordBox = Instance.new("TextBox")
PasswordBox.Size = UDim2.new(0, 260, 0, 35)
PasswordBox.Position = UDim2.new(0.5, -130, 0.4, -10)
PasswordBox.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
PasswordBox.Text = ""
PasswordBox.PlaceholderText = "Пароль тут..."
PasswordBox.TextColor3 = Color3.fromRGB(255, 255, 255)
PasswordBox.PlaceholderColor3 = Color3.fromRGB(120, 120, 120)
PasswordBox.Font = Enum.Font.Gotham
PasswordBox.TextSize = 14
PasswordBox.Parent = AuthFrame

local TextBoxCorner = Instance.new("UICorner")
TextBoxCorner.CornerRadius = UDim.new(0, 6)
TextBoxCorner.Parent = PasswordBox

local LoginBtn = Instance.new("TextButton")
LoginBtn.Size = UDim2.new(0, 140, 0, 35)
LoginBtn.Position = UDim2.new(0.5, -70, 0.7, 5)
LoginBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
LoginBtn.Text = "Войти"
LoginBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
LoginBtn.Font = Enum.Font.GothamBold
LoginBtn.TextSize = 14
LoginBtn.Parent = AuthFrame

local BtnCorner = Instance.new("UICorner")
BtnCorner.CornerRadius = UDim.new(0, 6)
BtnCorner.Parent = LoginBtn

-- ====================================================================
-- ГЛАВНОЕ МЕНЮ И КРУГЛАЯ КНОПКА-ИКОНКА
-- ====================================================================
local MainFrame = Instance.new("Frame")
local ToggleButton = Instance.new("ImageButton")

local function BuildMainHub()
    -- Создание круглой плавающей кнопки меню
    ToggleButton.Size = UDim2.new(0, 60, 0, 60)
    ToggleButton.Position = UDim2.new(0.05, 0, 0.2, 0)
    ToggleButton.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
    ToggleButton.Image = "rbxassetid://107233890209229" -- Твой логотип PraidSC
    ToggleButton.Parent = ScreenGui
    makeDraggable(ToggleButton)

    local RoundCorner = Instance.new("UICorner")
    RoundCorner.CornerRadius = UDim.new(1, 0) -- Делает кнопку круглой
    RoundCorner.Parent = ToggleButton

    local RoundStroke = Instance.new("UIStroke")
    RoundStroke.Color = Color3.fromRGB(0, 150, 255)
    RoundStroke.Thickness = 2
    RoundStroke.Parent = ToggleButton

    -- Главное окно скрипта
    MainFrame.Size = UDim2.new(0, 360, 0, 280)
    MainFrame.Position = UDim2.new(0.5, -180, 0.5, -140)
    MainFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 15)
    MainFrame.BorderSizePixel = 0
    MainFrame.Visible = false
    MainFrame.Parent = ScreenGui
    makeDraggable(MainFrame)

    local MainCorner = Instance.new("UICorner")
    MainCorner.CornerRadius = UDim.new(0, 10)
    MainCorner.Parent = MainFrame

    local MainStroke = Instance.new("UIStroke")
    MainStroke.Color = Color3.fromRGB(0, 150, 255)
    MainStroke.Thickness = 1.5
    MainStroke.Parent = MainFrame

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, 0, 0, 40)
    Title.BackgroundTransparency = 1
    Title.Text = "PraidSC Hub — +1 Strong Every Second"
    Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 14
    Title.Parent = MainFrame

    -- Скролл-контейнер для списка функций
    local Scroll = Instance.new("ScrollingFrame")
    Scroll.Size = UDim2.new(1, -20, 1, -50)
    Scroll.Position = UDim2.new(0, 10, 0, 45)
    Scroll.BackgroundTransparency = 1
    Scroll.BorderSizePixel = 0
    Scroll.CanvasSize = UDim2.new(0, 0, 0, 320)
    Scroll.ScrollBarThickness = 4
    Scroll.Parent = MainFrame

    local ListLayout = Instance.new("UIListLayout")
    ListLayout.Padding = UDim.new(0, 8)
    ListLayout.Parent = Scroll

    -- Конструктор для создания красивых переключателей (Toggles)
    local function createToggle(name, callback)
        local active = false
        local Btn = Instance.new("TextButton")
        Btn.Size = UDim2.new(1, -5, 0, 40)
        Btn.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
        Btn.Text = "  " .. name .. ": ВЫКЛ"
        Btn.TextColor3 = Color3.fromRGB(200, 50, 50)
        Btn.Font = Enum.Font.GothamMedium
        Btn.TextSize = 14
        Btn.TextXAlignment = Enum.TextXAlignment.Left
        Btn.Parent = Scroll
        
        local Corner = Instance.new("UICorner")
        Corner.CornerRadius = UDim.new(0, 6)
        Corner.Parent = Btn

        Btn.MouseButton1Click:Connect(function()
            active = not active
            if active then
                Btn.BackgroundColor3 = Color3.fromRGB(28, 35, 28)
                Btn.Text = "  " .. name .. ": ВКЛ"
                Btn.TextColor3 = Color3.fromRGB(50, 220, 50)
            else
                Btn.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
                Btn.Text = "  " .. name .. ": ВЫКЛ"
                Btn.TextColor3 = Color3.fromRGB(200, 50, 50)
            end
            task.spawn(callback, active)
        end)
    end

    -- ====================================================================
    -- ЛОГИКА ФУНКЦИЙ СКРИПТА
    -- ====================================================================

    -- 1. Новая качалка с пачками кликов (дает эффект получения +10 за раз)
    createToggle("Супер Авто-Качалка (Пачками по +10)", function(state)
        _G.AutoFarm = state
        while _G.AutoFarm do
            -- Поиск сетевого пульта игры для прокачки
            local remote = game:GetService("ReplicatedStorage"):FindFirstChild("ClickRemote") 
                        or game:GetService("ReplicatedStorage"):FindFirstChild("Remotes") and game:GetService("ReplicatedStorage").Remotes:FindFirstChild("Lift")
            
            -- Выполняем пачку из 10 запросов одновременно
            for i = 1, 10 do
                if not _G.AutoFarm then break end
                if remote then
                    remote:FireServer("Click")
                else
                    pcall(function() game:GetService("ReplicatedStorage").Click:FireServer() end)
                end
            end
            
            task.wait(0.1) -- Пауза между пачками, чтобы сервер успевал их зачесть без вылета
        end
    end)

    -- 2. Kill Aura (Убийство игроков на сервере)
    createToggle("Убить Весь Сервер (Kill Aura)", function(state)
        _G.KillAura = state
        while _G.KillAura do
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                        local oldCF = LocalPlayer.Character.HumanoidRootPart.CFrame
                        -- Моментально перемещаемся к игроку для нанесения урона
                        LocalPlayer.Character.HumanoidRootPart.CFrame = plr.Character.HumanoidRootPart.CFrame
                        task.wait(0.05)
                        LocalPlayer.Character.HumanoidRootPart.CFrame = oldCF
                    end
                end
            end
            task.wait(0.5)
        end
    end)

    -- 3. Spam Tool Lite (Шуточный лаггер предметов)
    createToggle("Spam Tool Lite (Шутка)", function(state)
        _G.ToolSpam = state
        while _G.ToolSpam do
            local backpack = LocalPlayer:FindFirstChild("Backpack")
            local character = LocalPlayer.Character
            if backpack and character then
                for _, tool in ipairs(backpack:GetChildren()) do
                    if tool:IsA("Tool") then
                        tool.Parent = character
                        tool:Activate()
                        task.wait()
                        tool.Parent = backpack
                    end
                end
            end
            task.wait(0.05)
        end
    end)

    -- 4. Кнопка для перехода в Telegram-канал
    local TgBtn = Instance.new("TextButton")
    TgBtn.Size = UDim2.new(1, -5, 0, 40)
    TgBtn.BackgroundColor3 = Color3.fromRGB(0, 136, 204)
    TgBtn.Text = "✈️ Мой Telegram Канал (Нажми)"
    TgBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    TgBtn.Font = Enum.Font.GothamBold
    TgBtn.TextSize = 13
    TgBtn.Parent = Scroll
    
    local TgCorner = Instance.new("UICorner")
    TgCorner.CornerRadius = UDim.new(0, 6)
    TgCorner.Parent = TgBtn

    TgBtn.MouseButton1Click:Connect(function()
        -- Копирование ссылки в буфер обмена устройства
        setclipboard("https://t.me/VadereyFlow")
        
        -- Попытка автоматического открытия ссылки в браузере (для поддерживаемых эксплоитов)
        local req = (syn and syn.request) or (http and http.request) or http_request
        if req then
            req({ Url = "http://localhost:44445/openprofile?username=VadereyFlow", Method = "GET" })
        end
        
        -- Вывод сообщения на экран
        local Notif = Instance.new("Message")
        Notif.Text = "Ссылка на канал скопирована в буфер обмена! Открой свой Телеграм."
        Notif.Parent = workspace
        task.wait(2)
        Notif:Destroy()
    end)

    -- Нажатие на круглую иконку открывает/закрывает панель
    ToggleButton.MouseButton1Click:Connect(function()
        MainFrame.Visible = not MainFrame.Visible
    end)
end

-- ====================================================================
-- ЛОГИКА ПРОВЕРКИ ПАРОЛЯ
-- ====================================================================
LoginBtn.MouseButton1Click:Connect(function()
    if PasswordBox.Text == "vadereybystit0" then
        AuthFrame:Destroy() -- Удаляем окно входа
        BuildMainHub()       -- Инициализируем и запускаем сам хаб
    else
        PasswordBox.Text = ""
        PasswordBox.PlaceholderText = "НЕВЕРНЫЙ ПАРОЛЬ!"
        PasswordBox.PlaceholderColor3 = Color3.fromRGB(255, 50, 50)
    end
end)
