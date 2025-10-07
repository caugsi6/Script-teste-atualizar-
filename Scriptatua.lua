--// 🔹 EXPLORER PRO + Pesquisa + Movimento + Efeito de Spawn e Borda Roxa
--// Autor: MN & ChatGPT 😎

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Criar GUI principal
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ExplorerPro"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Frame principal
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 500, 0, 600)
mainFrame.Position = UDim2.new(0.25, 0, 0.15, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
mainFrame.BorderSizePixel = 0
mainFrame.Visible = false
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

-- Sombra
local shadow = Instance.new("ImageLabel")
shadow.Image = "rbxassetid://5554236805"
shadow.ImageTransparency = 0.3
shadow.ScaleType = Enum.ScaleType.Slice
shadow.SliceCenter = Rect.new(23, 23, 277, 277)
shadow.Size = UDim2.new(1, 60, 1, 60)
shadow.Position = UDim2.new(0, -30, 0, -30)
shadow.BackgroundTransparency = 1
shadow.ZIndex = 0
shadow.Parent = mainFrame

-- Barra superior
local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 40)
topBar.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
topBar.BorderSizePixel = 0
topBar.Parent = mainFrame

local title = Instance.new("TextLabel")
title.Text = "🌌 Explorer Pro"
title.Size = UDim2.new(1, -100, 1, 0)
title.Position = UDim2.new(0, 10, 0, 0)
title.Font = Enum.Font.GothamBold
title.TextSize = 20
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextXAlignment = Enum.TextXAlignment.Left
title.BackgroundTransparency = 1
title.Parent = topBar

local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 80, 1, 0)
closeButton.Position = UDim2.new(1, -80, 0, 0)
closeButton.Text = "Fechar"
closeButton.Font = Enum.Font.GothamBold
closeButton.TextSize = 16
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
closeButton.BorderSizePixel = 0
closeButton.Parent = topBar

-- Conteúdo
local content = Instance.new("Frame")
content.Size = UDim2.new(1, 0, 1, -40)
content.Position = UDim2.new(0, 0, 0, 40)
content.BackgroundTransparency = 1
content.Parent = mainFrame

-- Abas
local tabBar = Instance.new("Frame")
tabBar.Size = UDim2.new(1, 0, 0, 40)
tabBar.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
tabBar.BorderSizePixel = 0
tabBar.Parent = content

local uiList = Instance.new("UIListLayout")
uiList.FillDirection = Enum.FillDirection.Horizontal
uiList.Padding = UDim.new(0, 5)
uiList.HorizontalAlignment = Enum.HorizontalAlignment.Center
uiList.VerticalAlignment = Enum.VerticalAlignment.Center
uiList.Parent = tabBar

local function criarAba(nome)
	local aba = Instance.new("TextButton")
	aba.Text = nome
	aba.Size = UDim2.new(0, 150, 0, 30)
	aba.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
	aba.TextColor3 = Color3.fromRGB(255, 255, 255)
	aba.Font = Enum.Font.Gotham
	aba.TextSize = 16
	aba.BorderSizePixel = 0
	aba.AutoButtonColor = false

	aba.MouseEnter:Connect(function()
		TweenService:Create(aba, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(60, 60, 80)}):Play()
	end)
	aba.MouseLeave:Connect(function()
		TweenService:Create(aba, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(45, 45, 60)}):Play()
	end)

	return aba
end

local workspaceAba = criarAba("Workspace")
workspaceAba.Parent = tabBar
local replicatedAba = criarAba("ReplicatedStorage")
replicatedAba.Parent = tabBar

-- 🔍 Campo de pesquisa
local searchBox = Instance.new("TextBox")
searchBox.Size = UDim2.new(1, -20, 0, 30)
searchBox.Position = UDim2.new(0, 10, 0, 50)
searchBox.PlaceholderText = "🔎 Pesquisar..."
searchBox.Font = Enum.Font.Gotham
searchBox.TextSize = 16
searchBox.TextColor3 = Color3.fromRGB(255, 255, 255)
searchBox.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
searchBox.BorderSizePixel = 0
searchBox.ClearTextOnFocus = false
searchBox.Parent = content

-- Lista
local listFrame = Instance.new("ScrollingFrame")
listFrame.Size = UDim2.new(1, -20, 1, -90)
listFrame.Position = UDim2.new(0, 10, 0, 90)
listFrame.BackgroundTransparency = 1
listFrame.ScrollBarThickness = 8
listFrame.Parent = content

local uiList2 = Instance.new("UIListLayout")
uiList2.SortOrder = Enum.SortOrder.LayoutOrder
uiList2.Padding = UDim.new(0, 4)
uiList2.Parent = listFrame

local function limpar()
	for _, v in ipairs(listFrame:GetChildren()) do
		if v:IsA("TextButton") then v:Destroy() end
	end
end

-- 🔥 Efeito de borda roxa
local function efeitoBordaRoxa()
    local borda = Instance.new("Frame")
    borda.Size = UDim2.new(1, 0, 1, 0)
    borda.Position = UDim2.new(0, 0, 0, 0)
    borda.BackgroundColor3 = Color3.fromRGB(180, 0, 255)
    borda.BorderSizePixel = 0
    borda.ZIndex = 10
    borda.BackgroundTransparency = 1
    borda.Parent = screenGui

    local top = borda:Clone()
    top.Size = UDim2.new(1, 0, 0, 10)
    top.Position = UDim2.new(0, 0, 0, 0)
    top.Parent = borda

    local bottom = top:Clone()
    bottom.Position = UDim2.new(0, 0, 1, -10)
    bottom.Parent = borda

    local left = top:Clone()
    left.Size = UDim2.new(0, 10, 1, 0)
    left.Position = UDim2.new(0, 0, 0, 0)
    left.Parent = borda

    local right = left:Clone()
    right.Position = UDim2.new(1, -10, 0, 0)
    right.Parent = borda

    local tweenInfo = TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
    for _, frame in pairs({top, bottom, left, right}) do
        TweenService:Create(frame, tweenInfo, {BackgroundTransparency = 0.3}):Play()
    end

    task.delay(1.2, function()
        borda:Destroy()
    end)
end

-- 💥 Efeito de flash azul
local function efeitoSpawn()
	local flash = Instance.new("Frame")
	flash.Size = UDim2.new(1, 0, 1, 0)
	flash.BackgroundColor3 = Color3.fromRGB(100, 150, 255)
	flash.BackgroundTransparency = 0.6
	flash.ZIndex = 10
	flash.Parent = screenGui

	TweenService:Create(flash, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		BackgroundTransparency = 1
	}):Play()
	task.delay(0.6, function()
		flash:Destroy()
	end)
end

-- 🔹 Função de movimento
local function moverAteEnd(model)
    efeitoBordaRoxa() -- borda roxa
    efeitoSpawn() -- flash azul

	local road = Workspace:FindFirstChild("Road")
	if not road then return end
	local startPart = road:FindFirstChild("Start")
	local endPart = road:FindFirstChild("End")
	if not (startPart and endPart) then return end

	model:PivotTo(startPart.CFrame + Vector3.new(0, 2, 0))
	local distancia = (endPart.Position - startPart.Position).Magnitude
	local tempo = distancia / 10

	local prim = model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart")
	if not prim then return end

	local tween = TweenService:Create(prim, TweenInfo.new(tempo, Enum.EasingStyle.Linear), {
		CFrame = endPart.CFrame + Vector3.new(0, 2, 0)
	})
	tween:Play()

	-- efeito de "andar" suave
	local rodando = true
	task.spawn(function()
		while rodando and prim and prim.Parent do
			prim.CFrame *= CFrame.new(0, math.sin(tick()*4)/100, 0)
			task.wait(0.05)
		end
	end)

	tween.Completed:Connect(function()
		rodando = false
		model:Destroy()
	end)
end

-- Criar item
local pastaAtual = Workspace
local function criarItem(obj)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, -10, 0, 32)
	btn.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
	btn.TextColor3 = Color3.fromRGB(230, 230, 230)
	btn.Font = Enum.Font.Gotham
	btn.TextSize = 15
	btn.Text = obj.Name .. " (" .. obj.ClassName .. ")"
	btn.BorderSizePixel = 0
	btn.AutoButtonColor = false
	btn.Parent = listFrame

	btn.MouseEnter:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(70, 70, 90)}):Play()
	end)
	btn.MouseLeave:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(50, 50, 65)}):Play()
	end)

	btn.MouseButton1Click:Connect(function()
		if obj:IsA("Model") or obj:IsA("BasePart") then
			local clone = obj:Clone()
			clone.Parent = Workspace
			moverAteEnd(clone)
		elseif obj:IsA("Tool") then
			obj:Clone().Parent = player.Backpack
		elseif obj:IsA("Sound") then
			local sound = obj:Clone()
			sound.Parent = playerGui
			sound:Play()
			sound.Ended:Connect(function() sound:Destroy() end)
		elseif obj:IsA("Folder") then
			listar(obj)
		end
	end)
end

-- Listar objetos
function listar(pasta)
	pastaAtual = pasta
	limpar()
	for _, item in ipairs(pasta:GetChildren()) do
		criarItem(item)
	end
end

-- 🔎 Pesquisa dentro da pasta atual
searchBox:GetPropertyChangedSignal("Text"):Connect(function()
	local texto = string.lower(searchBox.Text)
	limpar()
	for _, item in ipairs(pastaAtual:GetChildren()) do
		if texto == "" or string.find(string.lower(item.Name), texto) then
			criarItem(item)
		end
	end
end)

workspaceAba.MouseButton1Click:Connect(function() listar(Workspace) end)
replicatedAba.MouseButton1Click:Connect(function() listar(ReplicatedStorage) end)

-- Botão para abrir GUI
local openButton = Instance.new("TextButton")
openButton.Text = "📦 Abrir Explorer"
openButton.Size = UDim2.new(0, 180, 0, 50)
openButton.Position = UDim2.new(0.02, 0, 0.8, 0)
openButton.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
openButton.TextColor3 = Color3.fromRGB(255, 255, 255)
openButton.Font = Enum.Font.GothamBold
openButton.TextSize = 18
openButton.BorderSizePixel = 0
openButton.Parent = screenGui

openButton.MouseEnter:Connect(function()
	TweenService:Create(openButton, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(70, 70, 100)}):Play()
end)
openButton.MouseLeave:Connect(function()
	TweenService:Create(openButton, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(45, 45, 60)}):Play()
end)

openButton.MouseButton1Click:Connect(function()
	mainFrame.Visible = not mainFrame.Visible
end)

closeButton.MouseButton1Click:Connect(function()
	mainFrame.Visible = false
end)

-- Iniciar com Workspace
listar(Workspace)
