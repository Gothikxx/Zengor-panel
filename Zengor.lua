local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local MarketplaceService = game:GetService("MarketplaceService")
local CoreGui = game:GetService("CoreGui")

local Player = Players.LocalPlayer

local success, gameInfo = pcall(function()
	return MarketplaceService:GetProductInfo(game.PlaceId)
end)

local gameName = success and gameInfo.Name or game.Name

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ZengorPanel"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.BackgroundColor3 = Color3.fromRGB(30,30,35)
MainFrame.BackgroundTransparency = 0.4
MainFrame.BorderSizePixel = 0
MainFrame.Size = UDim2.new(0,300,0,38)
MainFrame.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0,12)
Corner.Parent = MainFrame

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(90,90,100)
Stroke.Thickness = 1.5
Stroke.Transparency = 0.15
Stroke.Parent = MainFrame

local Gradient = Instance.new("UIGradient")
Gradient.Rotation = 90
Gradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(42,42,48)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(22,22,26))
})
Gradient.Parent = MainFrame

local InfoLabel = Instance.new("TextLabel")
InfoLabel.BackgroundTransparency = 1
InfoLabel.Position = UDim2.new(0,10,0,0)
InfoLabel.Size = UDim2.new(1,-40,1,0)
InfoLabel.Font = Enum.Font.GothamSemibold
InfoLabel.TextSize = 14
InfoLabel.TextXAlignment = Enum.TextXAlignment.Left
InfoLabel.TextYAlignment = Enum.TextYAlignment.Center
InfoLabel.RichText = true
InfoLabel.Parent = MainFrame

local ToggleButton = Instance.new("TextButton")
ToggleButton.BackgroundTransparency = 1
ToggleButton.Size = UDim2.new(0,24,0,24)
ToggleButton.AnchorPoint = Vector2.new(0.5,0.5)
ToggleButton.Position = UDim2.new(1,-18,0.5,0)
ToggleButton.Text = "▼"
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.TextSize = 18
ToggleButton.TextColor3 = Color3.fromRGB(230,230,230)
ToggleButton.Parent = MainFrame

local fps = 0
local frames = 0
local lastTick = tick()

local minimized = false
local expandedPos
local collapsedPos

local MARGIN = 8

local function UpdatePanelSize()
	local width = InfoLabel.TextBounds.X + 60

	if width < 260 then
		width = 260
	end

	MainFrame.Size = UDim2.new(0,width,0,38)

	expandedPos = UDim2.new(
		1,
		-(width + MARGIN),
		0,
		MARGIN
	)

	collapsedPos = UDim2.new(
		1,
		-(width + MARGIN),
		1,
		-(38 + MARGIN)
	)
end

ToggleButton.MouseEnter:Connect(function()
	TweenService:Create(
		ToggleButton,
		TweenInfo.new(0.15),
		{
			TextColor3 = Color3.fromRGB(255,255,255)
		}
	):Play()
end)

ToggleButton.MouseLeave:Connect(function()
	TweenService:Create(
		ToggleButton,
		TweenInfo.new(0.15),
		{
			TextColor3 = Color3.fromRGB(230,230,230)
		}
	):Play()
end)

RunService.RenderStepped:Connect(function()

	frames += 1

	if tick() - lastTick >= 1 then
		fps = frames
		frames = 0
		lastTick = tick()
	end

	InfoLabel.Text =
		'<font color="rgb(245,245,245)">Zengor</font>' ..
		' | <font color="rgb(165,165,165)">Fps:</font>' ..
		'<font color="rgb(80,170,255)">' .. fps .. '</font>' ..
		' | <font color="rgb(165,165,165)">User:</font>' ..
		'<font color="rgb(245,245,245)">' .. Player.Name .. '</font>' ..
		' | <font color="rgb(165,165,165)">Game:</font>' ..
		'<font color="rgb(100,255,170)">' .. gameName .. '</font>'

	UpdatePanelSize()

	if not minimized then
		MainFrame.Position = expandedPos
	end
end)

task.wait(0.25)
UpdatePanelSize()
MainFrame.Position = expandedPos

ToggleButton.MouseButton1Click:Connect(function()

	minimized = not minimized

	if minimized then

		ToggleButton.Text = "▲"

		TweenService:Create(
			MainFrame,
			TweenInfo.new(
				0.55,
				Enum.EasingStyle.Quint,
				Enum.EasingDirection.Out
			),
			{
				Position = collapsedPos
			}
		):Play()

	else

		ToggleButton.Text = "▼"

		TweenService:Create(
			MainFrame,
			TweenInfo.new(
				0.55,
				Enum.EasingStyle.Quint,
				Enum.EasingDirection.Out
			),
			{
				Position = expandedPos
			}
		):Play()

	end
end)
