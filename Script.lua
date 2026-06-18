-- Создаем основные элементы интерфейса
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local UICorner = Instance.new("UICorner")
local TopBar = Instance.new("Frame")
local TopCorner = Instance.new("UICorner")
local Title = Instance.new("TextLabel")
local ToggleButton = Instance.new("TextButton")
local ToggleCorner = Instance.new("UICorner")
local ContentFrame = Instance.new("Frame")

-- ЭЛЕМЕНТЫ МЕНЮ: Кнопки
local ESPButton = Instance.new("TextButton")
local ESPCorner = Instance.new("UICorner")
local ESPStroke = Instance.new("UIStroke")

local StretchButton = Instance.new("TextButton")
local StretchCorner = Instance.new("UICorner")
local StretchStroke = Instance.new("UIStroke")

local SkyButton = Instance.new("TextButton")
local SkyCorner = Instance.new("UICorner")
local SkyStroke = Instance.new("UIStroke")

local FPSButton = Instance.new("TextButton")
local FPSCorner = Instance.new("UICorner")
local FPSStroke = Instance.new("UIStroke")

-- Настройки ScreenGui
ScreenGui.Name = "CustomMenuGui"
ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false

-- 1. Главная панель (высота 380, чтобы все 4 кнопки идеально влезли)
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
MainFrame.Position = UDim2.new(0.5, -150, 0.4, -190)
MainFrame.Size = UDim2.new(0, 300, 0, 380)
MainFrame.Active = true
MainFrame.Draggable = true

UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = MainFrame

-- 2. Верхняя шапка (TopBar)
TopBar.Name = "TopBar"
TopBar.Parent = MainFrame
TopBar.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
TopBar.Size = UDim2.new(1, 0, 0, 40)

TopCorner.CornerRadius = UDim.new(0, 12)
TopCorner.Parent = TopBar

Title.Name = "Title"
Title.Parent = TopBar
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 15, 0, 0)
Title.Size = UDim2.new(0, 180, 1, 0)
Title.Font = Enum.Font.GothamBold
Title.Text = "Fragment Menu"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left

-- 3. Кнопка сворачивания (ToggleButton)
ToggleButton.Name = "ToggleButton"
ToggleButton.Parent = TopBar
ToggleButton.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
ToggleButton.Position = UDim2.new(1, -45, 0, 7)
ToggleButton.Size = UDim2.new(0, 38, 0, 26)
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.Text = "−"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.TextSize = 18

ToggleCorner.CornerRadius = UDim.new(0, 6)
ToggleCorner.Parent = ToggleButton

-- 4. Контентная часть (ContentFrame)
ContentFrame.Name = "ContentFrame"
ContentFrame.Parent = MainFrame
ContentFrame.BackgroundTransparency = 1
ContentFrame.Position = UDim2.new(0, 0, 0, 40)
ContentFrame.Size = UDim2.new(1, 0, 1, -40)

-- Helper функция для быстрой стилизации кнопок
local function styleButton(btn, stroke, yPos, text)
	btn.Parent = ContentFrame
	btn.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
	btn.Position = UDim2.new(0, 20, 0, yPos)
	btn.Size = UDim2.new(1, -40, 0, 45)
	btn.Font = Enum.Font.GothamMedium
	btn.Text = text
	btn.TextColor3 = Color3.fromRGB(200, 200, 200)
	btn.TextSize = 14
	
	local corner = Instance.new("UICorner", btn)
	corner.CornerRadius = UDim.new(0, 8)
	
	stroke.Parent = btn
	stroke.Color = Color3.fromRGB(60, 60, 65)
	stroke.Thickness = 1
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
end

-- Инициализируем и расставляем кнопки по высоте
styleButton(ESPButton, ESPStroke, 20, "Wallhack (ESP): OFF")
styleButton(StretchButton, StretchStroke, 80, "4:3 Stretched: OFF")
styleButton(SkyButton, SkyStroke, 140, "Skybox: Default")
styleButton(FPSButton, FPSStroke, 200, "FPS Boost: OFF")


--------------------------------------------------------------------------
-- ЛОГИКА ИНТЕРФЕЙСА (Сворачивание)
--------------------------------------------------------------------------
local isMinimized = false
local originalSize = MainFrame.Size

ToggleButton.MouseButton1Click:Connect(function()
	if not isMinimized then
		ContentFrame.Visible = false
		MainFrame:TweenSize(UDim2.new(0, 300, 0, 40), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.3, true)
		ToggleButton.Text = "+"
		isMinimized = true
	else
		MainFrame:TweenSize(originalSize, Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.3, true)
		task.wait(0.15)
		ContentFrame.Visible = true
		ToggleButton.Text = "−"
		isMinimized = false
	end
end)


--------------------------------------------------------------------------
-- ФУНКЦИОНАЛ: ESP (Wallhack)
--------------------------------------------------------------------------
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local espEnabled = false
local highlights = {}

local function addHighlight(player)
	if player == LocalPlayer then return end
	local function apply(character)
		if not character then return end
		if character:FindFirstChild("ESPHighlight") then character.ESPHighlight:Destroy() end

		local highlight = Instance.new("Highlight")
		highlight.Name = "ESPHighlight"
		highlight.FillColor = Color3.fromRGB(255, 0, 100)
		highlight.FillTransparency = 0.5
		highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
		highlight.OutlineTransparency = 0
		highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		highlight.Parent = character
		highlights[player] = highlight
	end
	apply(player.Character)
	player.CharacterAdded:Connect(apply)
end

local function removeHighlight(player)
	if highlights[player] then highlights[player]:Destroy() end
	if player.Character and player.Character:FindFirstChild("ESPHighlight") then
		player.Character.ESPHighlight:Destroy()
	end
end

ESPButton.MouseButton1Click:Connect(function()
	espEnabled = not espEnabled
	if espEnabled then
		ESPButton.Text = "Wallhack (ESP): ON"
		ESPButton.TextColor3 = Color3.fromRGB(0, 255, 150)
		ESPStroke.Color = Color3.fromRGB(0, 255, 150)
		for _, player in ipairs(Players:GetPlayers()) do addHighlight(player) end
		Players.PlayerAdded:Connect(addHighlight)
		Players.PlayerRemoving:Connect(removeHighlight)
	else
		ESPButton.Text = "Wallhack (ESP): OFF"
		ESPButton.TextColor3 = Color3.fromRGB(200, 200, 200)
		ESPStroke.Color = Color3.fromRGB(60, 60, 65)
		for _, player in ipairs(Players:GetPlayers()) do removeHighlight(player) end
	end
end)


--------------------------------------------------------------------------
-- ФУНКЦИОНАЛ: 4:3 Stretched
--------------------------------------------------------------------------
local Camera = workspace.CurrentCamera
local TweenService = game:GetService("TweenService")
local stretchEnabled = false
local defaultFOV = Camera.FieldOfView 

StretchButton.MouseButton1Click:Connect(function()
	stretchEnabled = not stretchEnabled
	if stretchEnabled then
		StretchButton.Text = "4:3 Stretched: ON"
		StretchButton.TextColor3 = Color3.fromRGB(0, 255, 255)
		StretchStroke.Color = Color3.fromRGB(0, 255, 255)
		TweenService:Create(Camera, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {FieldOfView = 55}):Play()
	else
		StretchButton.Text = "4:3 Stretched: OFF"
		StretchButton.TextColor3 = Color3.fromRGB(200, 200, 200)
		StretchStroke.Color = Color3.fromRGB(60, 60, 65)
		TweenService:Create(Camera, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {FieldOfView = defaultFOV}):Play()
	end
end)


--------------------------------------------------------------------------
-- ФУНКЦИОНАЛ: Кастомные Скайбоксы (Skybox Changer)
--------------------------------------------------------------------------
local Lighting = game:GetService("Lighting")
local skyModes = {"Default", "Black", "Blue Neon", "Purple Nebula"}
local currentSkyIndex = 1

local originalSky = Lighting:FindFirstChildOfClass("Sky")
local originalSkyClone = originalSky and originalSky:Clone() or nil

local skies = {
	["Black"] = "rbxassetid://10023602568",
	["Blue Neon"] = "rbxassetid://13511743543",
	["Purple Nebula"] = "rbxassetid://134237194"
}

local function applySkybox(modeName)
	local currentSky = Lighting:FindFirstChildOfClass("Sky")
	if currentSky then currentSky:Destroy() end

	if modeName == "Default" then
		if originalSkyClone then originalSkyClone:Clone().Parent = Lighting else Instance.new("Sky", Lighting) end
	else
		local newSky = Instance.new("Sky")
		local assetId = skies[modeName]
		newSky.SkyboxBk = assetId; newSky.SkyboxDn = assetId; newSky.SkyboxFt = assetId
		newSky.SkyboxLf = assetId; newSky.SkyboxRt = assetId; newSky.SkyboxUp = assetId
		newSky.CelestialBodiesShown = (modeName ~= "Black") 
		newSky.Parent = Lighting
	end
end

SkyButton.MouseButton1Click:Connect(function()
	currentSkyIndex = currentSkyIndex + 1
	if currentSkyIndex > #skyModes then currentSkyIndex = 1 end
	
	local activeMode = skyModes[currentSkyIndex]
	SkyButton.Text = "Skybox: " .. activeMode
	
	if activeMode == "Default" then
		SkyButton.TextColor3 = Color3.fromRGB(200, 200, 200); SkyStroke.Color = Color3.fromRGB(60, 60, 65)
	elseif activeMode == "Black" then
		SkyButton.TextColor3 = Color3.fromRGB(130, 130, 130); SkyStroke.Color = Color3.fromRGB(40, 40, 40)
	elseif activeMode == "Blue Neon" then
		SkyButton.TextColor3 = Color3.fromRGB(0, 170, 255); SkyStroke.Color = Color3.fromRGB(0, 170, 255)
	elseif activeMode == "Purple Nebula" then
		SkyButton.TextColor3 = Color3.fromRGB(190, 80, 255); SkyStroke.Color = Color3.fromRGB(190, 80, 255)
	end
	applySkybox(activeMode)
end)


--------------------------------------------------------------------------
-- ФУНКЦИОНАЛ: FPS Boost (Удаление материалов)
--------------------------------------------------------------------------
local fpsBoostEnabled = false
local originalMaterials = {} -- Сюда сохраняем исходные материалы, чтобы вернуть обратно

local function optimizePart(part)
	if part:IsA("BasePart") and not part:IsA("Terrain") then
		-- Запоминаем оригинальный материал, если его еще нет в базе
		if not originalMaterials[part] then
			originalMaterials[part] = part.Material
		end
		-- Превращаем в гладкий пластик (материалы исчезают, цвет остается)
		part.Material = Enum.Material.SmoothPlastic
		
		-- Дополнительно убираем текстуры и декали, если они налеплены на парт
		for _, child in ipairs(part:GetChildren()) do
			if child:IsA("Texture") or child:IsA("Decal") then
				child.Texture = "" -- Очищаем саму картинку, не ломая объект
			end
		end
	end
end

FPSButton.MouseButton1Click:Connect(function()
	fpsBoostEnabled = not fpsBoostEnabled
	
	if fpsBoostEnabled then
		FPSButton.Text = "FPS Boost: ON"
		FPSButton.TextColor3 = Color3.fromRGB(255, 185, 0) -- Желто-золотой цвет буста
		FPSStroke.Color = Color3.fromRGB(255, 185, 0)
		
		-- 1. Меняем глобальное качество рендеринга (снижаем нагрузку на 3D)
		settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
		
		-- 2. Проходимся по всей карте и убираем материалы
		for _, v in ipairs(workspace:GetDescendants()) do
			optimizePart(v)
		end
		
		-- 3. Следим за новыми объектами (например, если карта подгружается на ходу)
		workspace.DescendantAdded:Connect(function(descendant)
			if fpsBoostEnabled then
				optimizePart(descendant)
			end
		end)
	else
		FPSButton.Text = "FPS Boost: OFF"
		FPSButton.TextColor3 = Color3.fromRGB(200, 200, 200)
		FPSStroke.Color = Color3.fromRGB(60, 60, 65)
		
		-- Возвращаем настройки графики на авто
		settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic
		
		-- Возвращаем оригинальные материалы всем партам
		for part, material in pairs(originalMaterials) do
			if part and part.Parent then
				part.Material = material
			end
		end
		-- Очищаем таблицу памяти
		table.clear(originalMaterials)
	end
end)
