-- LocalScript di StarterPlayerScripts

local player = game.Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

-- Cek platform / device
local platform = UserInputService:GetPlatform()
local supportedPlatforms = {
    [Enum.Platform.Windows] = true,
    [Enum.Platform.OSX] = true,
    [Enum.Platform.IOS] = true,
    [Enum.Platform.Android] = true,
}
local isSupported = supportedPlatforms[platform] or false

-- GUI minimalis
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "NetNexusFakeDisconnectRainbow"
screenGui.ResetOnSpawn = false
screenGui.Parent = PlayerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 250, 0, 150)
frame.Position = UDim2.new(0.5, -125, 0.5, -75)
frame.BackgroundColor3 = Color3.fromHSV(0,1,1) -- start rainbow
frame.BackgroundTransparency = 0.1
frame.Parent = screenGui

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0,15)
frameCorner.Parent = frame

-- Drag GUI
local dragging, dragInput, mousePos, framePos
local function update(input)
	local delta = input.Position - mousePos
	frame.Position = UDim2.new(framePos.X.Scale, framePos.X.Offset + delta.X,
		framePos.Y.Scale, framePos.Y.Offset + delta.Y)
end
frame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		mousePos = input.Position
		framePos = frame.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)
frame.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)
UserInputService.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		update(input)
	end
end)

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,25)
title.Position = UDim2.new(0,0,0,0)
title.BackgroundTransparency = 1
title.Text = "NetNexus Fake Disconnect"
title.TextColor3 = Color3.fromRGB(255,255,255)
title.Font = Enum.Font.GothamMedium
title.TextSize = 18
title.Parent = frame

-- Status label
local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1,0,0,25)
statusLabel.Position = UDim2.new(0,0,0,35)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = ""
statusLabel.TextColor3 = Color3.fromRGB(200,200,200)
statusLabel.Font = Enum.Font.GothamMedium
statusLabel.TextSize = 14
statusLabel.Parent = frame

-- Notifikasi OS tidak support
local notifLabel = Instance.new("TextLabel")
notifLabel.Size = UDim2.new(1,0,0,40)
notifLabel.Position = UDim2.new(0,0,0,60)
notifLabel.BackgroundTransparency = 1
notifLabel.TextColor3 = Color3.fromRGB(255,100,100)
notifLabel.Font = Enum.Font.GothamMedium
notifLabel.TextSize = 14
notifLabel.TextWrapped = true
notifLabel.Text = ""
notifLabel.Parent = frame

-- Tombol FAKE
local fakeButton = Instance.new("TextButton")
fakeButton.Size = UDim2.new(0,100,0,35)
fakeButton.Position = UDim2.new(0.5,-50,0,110)
fakeButton.Text = "FAKE OFF"
fakeButton.Font = Enum.Font.GothamMedium
fakeButton.TextSize = 16
fakeButton.BackgroundColor3 = Color3.fromRGB(70,70,70)
fakeButton.TextColor3 = Color3.fromRGB(255,255,255)
fakeButton.Parent = frame

local fakeCorner = Instance.new("UICorner")
fakeCorner.CornerRadius = UDim.new(0,10)
fakeCorner.Parent = fakeButton

-- Jika device tidak support
if not isSupported then
	fakeButton.Active = false
	fakeButton.AutoButtonColor = false
	notifLabel.Text = "NetNexus tidak support versi jadul - segera update Android, Windows, atau sistem lainnya untuk tetap menggunakan layanan kami"
end

-- Logic Fake Disconnect
local fakeFreeze = false
local dotsCount = 0
local dotSpeed = 0.3

local function updateStatus()
	if fakeFreeze then
		dotsCount = (dotsCount % 3) + 1
		statusLabel.Text = "NetNexus - Reconnecting" .. string.rep(".", dotsCount)
	else
		statusLabel.Text = ""
	end
end

fakeButton.MouseButton1Click:Connect(function()
	if not isSupported then return end

	local char = player.Character or player.CharacterAdded:Wait()
	local hrp = char:WaitForChild("HumanoidRootPart")
	local humanoid = char:WaitForChild("Humanoid")

	fakeFreeze = not fakeFreeze

	if fakeFreeze then
		fakeButton.Text = "FAKE ON"
		fakeButton.BackgroundColor3 = Color3.fromRGB(120,120,120)
		humanoid.PlatformStand = true
		hrp.Anchored = true
		hrp.AssemblyLinearVelocity = Vector3.zero
		hrp.AssemblyAngularVelocity = Vector3.zero

		-- GUI shake kecil
		spawn(function()
			while fakeFreeze do
				local offsetX = math.random(-2,2)
				local offsetY = math.random(-2,2)
				frame.Position = frame.Position + UDim2.new(0,offsetX,0,offsetY)
				wait(0.05)
			end
		end)
	else
		fakeButton.Text = "FAKE OFF"
		fakeButton.BackgroundColor3 = Color3.fromRGB(70,70,70)
		humanoid.PlatformStand = false
		hrp.Anchored = false
	end
end)

-- Hotkey toggle F
UserInputService.InputBegan:Connect(function(input, gp)
	if gp then return end
	if input.KeyCode == Enum.KeyCode.F then
		fakeButton:Activate()
	end
end)

-- Animate reconnecting dots
spawn(function()
	while true do
		if fakeFreeze then
			updateStatus()
		end
		wait(dotSpeed)
	end
end)

-- Rainbow background animasi
local hue = 0
RunService.RenderStepped:Connect(function()
	hue = (hue + 0.002) % 1 -- kecepatan berubah
	frame.BackgroundColor3 = Color3.fromHSV(hue,1,1)
end)

-- Respawn handling
player.CharacterAdded:Connect(function(char)
	local hrp = char:WaitForChild("HumanoidRootPart")
	local humanoid = char:WaitForChild("Humanoid")

	if fakeFreeze and isSupported then
		fakeButton.Text = "FAKE ON"
		fakeButton.BackgroundColor3 = Color3.fromRGB(120,120,120)
		humanoid.PlatformStand = true
		hrp.Anchored = true
	else
		fakeButton.Text = "FAKE OFF"
		fakeButton.BackgroundColor3 = Color3.fromRGB(70,70,70)
		humanoid.PlatformStand = false
		hrp.Anchored = false
	end

	if not isSupported then
		notifLabel.Text = "NetNexus tidak support versi jadul - segera update Android, Windows, atau sistem lainnya untuk tetap menggunakan layanan kami"
	end
end)
