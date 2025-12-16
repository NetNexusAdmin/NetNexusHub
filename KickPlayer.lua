-- NetNexus | Full Rainbow Frame + Draggable | 100% LocalScript

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "NetNexusUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- MAIN FRAME
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.fromScale(0.36, 0.32)
frame.Position = UDim2.fromScale(0.32, 0.34)
frame.BackgroundTransparency = 0.1
frame.Active = true

local frameCorner = Instance.new("UICorner", frame)
frameCorner.CornerRadius = UDim.new(0, 22)

-- RAINBOW STROKE
local stroke = Instance.new("UIStroke", frame)
stroke.Thickness = 3
stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

-- TITLE
local title = Instance.new("TextLabel", frame)
title.Size = UDim2.fromScale(1, 0.22)
title.BackgroundTransparency = 1
title.Text = "NetNexus • Kick Player"
title.Font = Enum.Font.GothamMedium
title.TextColor3 = Color3.new(1,1,1)
title.TextScaled = true
title.Active = true

-- TEXTBOX
local box = Instance.new("TextBox", frame)
box.Size = UDim2.fromScale(0.82, 0.18)
box.Position = UDim2.fromScale(0.09, 0.38)
box.PlaceholderText = "Masukkan Username"
box.Font = Enum.Font.GothamMedium
box.TextScaled = true
box.Text = ""
box.TextColor3 = Color3.new(1,1,1)
box.BackgroundTransparency = 0.2

local boxCorner = Instance.new("UICorner", box)
boxCorner.CornerRadius = UDim.new(0, 14)

-- BUTTON
local btn = Instance.new("TextButton", frame)
btn.Size = UDim2.fromScale(0.82, 0.18)
btn.Position = UDim2.fromScale(0.09, 0.65)
btn.Text = "Kick Player"
btn.Font = Enum.Font.GothamMedium
btn.TextScaled = true
btn.TextColor3 = Color3.new(1,1,1)
btn.BackgroundColor3 = Color3.fromRGB(255,70,70)

local btnCorner = Instance.new("UICorner", btn)
btnCorner.CornerRadius = UDim.new(0, 14)

-- 🌈 FULL RAINBOW ANIMATION (FRAME + BORDER)
local hue = 0
RunService.RenderStepped:Connect(function()
	hue = (hue + 0.0025) % 1

	local rainbow = Color3.fromHSV(hue, 0.85, 1)

	frame.BackgroundColor3 = rainbow
	stroke.Color = Color3.fromHSV(hue, 1, 1)
end)

-- 🖱️ DRAG SYSTEM
local dragging = false
local dragStart
local startPos

local function update(input)
	local delta = input.Position - dragStart
	frame.Position = UDim2.new(
		startPos.X.Scale,
		startPos.X.Offset + delta.X,
		startPos.Y.Scale,
		startPos.Y.Offset + delta.Y
	)
end

title.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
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

UserInputService.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		update(input)
	end
end)

-- BUTTON ACTION (VISUAL ONLY)
btn.MouseButton1Click:Connect(function()
	if box.Text == "" then return end

	game.StarterGui:SetCore("SendNotification", {
		Title = "NetNexus",
		Text = box.Text .. " has been kicked",
		Duration = 3
	})

	if box.Text == player.Name then
		frame.Visible = false

		local black = Instance.new("Frame", gui)
		black.Size = UDim2.fromScale(1,1)
		black.BackgroundColor3 = Color3.new(0,0,0)
		black.BackgroundTransparency = 1

		for i = 1,10 do
			black.BackgroundTransparency -= 0.1
			task.wait(0.05)
		end

		local txt = Instance.new("TextLabel", black)
		txt.Size = UDim2.fromScale(1,0.3)
		txt.Position = UDim2.fromScale(0,0.35)
		txt.BackgroundTransparency = 1
		txt.Font = Enum.Font.GothamMedium
		txt.TextScaled = true
		txt.TextColor3 = Color3.new(1,1,1)
		txt.Text = "Disconnected\n\nNetNexus Security\nError Code: 267"
	end
end)
