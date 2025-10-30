-- CineBlox Auto Job/Shift GUI Script - Enhanced Premium Edition
-- Created for mobile/tablet dragging functionality with premium visual design

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Check if device is mobile/tablet
local function isMobileDevice()
	return UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
end

-- Create main ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "CineBloxGUI"
screenGui.Parent = playerGui
screenGui.ResetOnSpawn = false

-- Create blur effect frame
local blurFrame = Instance.new("Frame")
blurFrame.Name = "BlurFrame"
blurFrame.Size = UDim2.new(0, 420, 0, 540)
blurFrame.Position = UDim2.new(0.5, -210, 0.5, -270)
blurFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
blurFrame.BackgroundTransparency = 0.3
blurFrame.BorderSizePixel = 0
blurFrame.Parent = screenGui

local blurCorner = Instance.new("UICorner")
blurCorner.CornerRadius = UDim.new(0, 16)
blurCorner.Parent = blurFrame

-- Create main frame
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 400, 0, 520)
mainFrame.Position = UDim2.new(0.5, -200, 0.5, -260)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

-- Animated border
local borderFrame = Instance.new("Frame")
borderFrame.Name = "BorderFrame"
borderFrame.Size = UDim2.new(1, 6, 1, 6)
borderFrame.Position = UDim2.new(0, -3, 0, -3)
borderFrame.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
borderFrame.BorderSizePixel = 0
borderFrame.Parent = mainFrame

local borderGradient = Instance.new("UIGradient")
borderGradient.Color = ColorSequence.new{
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
	ColorSequenceKeypoint.new(0.2, Color3.fromRGB(255, 100, 0)),
	ColorSequenceKeypoint.new(0.4, Color3.fromRGB(255, 0, 0)),
	ColorSequenceKeypoint.new(0.6, Color3.fromRGB(150, 0, 0)),
	ColorSequenceKeypoint.new(0.8, Color3.fromRGB(0, 0, 0)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0))
}
borderGradient.Rotation = 0
borderGradient.Parent = borderFrame

local borderCorner = Instance.new("UICorner")
borderCorner.CornerRadius = UDim.new(0, 15)
borderCorner.Parent = borderFrame

-- Background gradient
local backgroundGradient = Instance.new("UIGradient")
backgroundGradient.Color = ColorSequence.new{
	ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 0, 0)),
	ColorSequenceKeypoint.new(0.3, Color3.fromRGB(20, 20, 20)),
	ColorSequenceKeypoint.new(0.7, Color3.fromRGB(30, 30, 30)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(60, 0, 0))
}
backgroundGradient.Rotation = 135
backgroundGradient.Parent = mainFrame

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = mainFrame

-- Glow
local glowFrame = Instance.new("Frame")
glowFrame.Name = "GlowFrame"
glowFrame.Size = UDim2.new(1, 30, 1, 30)
glowFrame.Position = UDim2.new(0, -15, 0, -15)
glowFrame.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
glowFrame.BackgroundTransparency = 0.8
glowFrame.BorderSizePixel = 0
glowFrame.Parent = mainFrame

local glowCorner = Instance.new("UICorner")
glowCorner.CornerRadius = UDim.new(0, 27)
glowCorner.Parent = glowFrame

-- Title bar
local titleBar = Instance.new("Frame")
titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, 55)
titleBar.Position = UDim2.new(0, 0, 0, 0)
titleBar.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
titleBar.BackgroundTransparency = 0.1
titleBar.BorderSizePixel = 0
titleBar.Parent = mainFrame

local titleGradient = Instance.new("UIGradient")
titleGradient.Color = ColorSequence.new{
	ColorSequenceKeypoint.new(0, Color3.fromRGB(100, 0, 0)),
	ColorSequenceKeypoint.new(0.3, Color3.fromRGB(60, 60, 60)),
	ColorSequenceKeypoint.new(0.7, Color3.fromRGB(40, 40, 40)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(120, 0, 0))
}
titleGradient.Rotation = 45
titleGradient.Parent = titleBar

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 12)
titleCorner.Parent = titleBar

local titleShadow = Instance.new("TextLabel")
titleShadow.Name = "TitleShadow"
titleShadow.Size = UDim2.new(1, -100, 1, 0)
titleShadow.Position = UDim2.new(0, 12, 0, 2)
titleShadow.BackgroundTransparency = 1
titleShadow.Text = "CineBlox Auto Job/Shift"
titleShadow.TextColor3 = Color3.fromRGB(0, 0, 0)
titleShadow.TextTransparency = 0.5
titleShadow.TextScaled = true
titleShadow.Font = Enum.Font.GothamBold
titleShadow.TextXAlignment = Enum.TextXAlignment.Left
titleShadow.Parent = titleBar

local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.Size = UDim2.new(1, -100, 1, 0)
titleLabel.Position = UDim2.new(0, 10, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "CineBlox Auto Job/Shift"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextScaled = true
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = titleBar

-- Close + Minimize Buttons
local closeButton = Instance.new("TextButton")
closeButton.Name = "CloseButton"
closeButton.Size = UDim2.new(0, 40, 0, 40)
closeButton.Position = UDim2.new(1, -50, 0, 7.5)
closeButton.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
closeButton.Text = "✕"
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.TextScaled = true
closeButton.Font = Enum.Font.GothamBold
closeButton.BorderSizePixel = 0
closeButton.Parent = titleBar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 10)
closeCorner.Parent = closeButton

local minimizeButton = Instance.new("TextButton")
minimizeButton.Name = "MinimizeButton"
minimizeButton.Size = UDim2.new(0, 40, 0, 40)
minimizeButton.Position = UDim2.new(1, -95, 0, 7.5)
minimizeButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
minimizeButton.Text = "—"
minimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
minimizeButton.TextScaled = true
minimizeButton.Font = Enum.Font.GothamBold
minimizeButton.BorderSizePixel = 0
minimizeButton.Parent = titleBar

local minimizeCorner = Instance.new("UICorner")
minimizeCorner.CornerRadius = UDim.new(0, 10)
minimizeCorner.Parent = minimizeButton

-- Content Frame
local contentFrame = Instance.new("Frame")
contentFrame.Name = "ContentFrame"
contentFrame.Size = UDim2.new(1, -20, 1, -75)
contentFrame.Position = UDim2.new(0, 10, 0, 65)
contentFrame.BackgroundTransparency = 1
contentFrame.Parent = mainFrame

local scrollFrame = Instance.new("ScrollingFrame")
scrollFrame.Name = "ScrollFrame"
scrollFrame.Size = UDim2.new(1, 0, 1, 0)
scrollFrame.BackgroundTransparency = 1
scrollFrame.BorderSizePixel = 0
scrollFrame.ScrollBarThickness = 6
scrollFrame.ScrollBarImageColor3 = Color3.fromRGB(255, 50, 50)
scrollFrame.ScrollBarImageTransparency = 0.3
scrollFrame.Parent = contentFrame

local listLayout = Instance.new("UIListLayout")
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Padding = UDim.new(0, 12)
listLayout.Parent = scrollFrame

-- Job Msgs Section
local sectionTitle = Instance.new("TextLabel")
sectionTitle.Size = UDim2.new(1, -10, 0, 35)
sectionTitle.BackgroundTransparency = 1
sectionTitle.Text = "🎬 Job Msgs"
sectionTitle.TextColor3 = Color3.fromRGB(255, 150, 150)
sectionTitle.TextScaled = true
sectionTitle.Font = Enum.Font.GothamBold
sectionTitle.TextXAlignment = Enum.TextXAlignment.Left
sectionTitle.Parent = scrollFrame

-- Button data
local buttonData = {
	{text = "Hello Message", message = "Hello! Welcome to F and D's! The menu is above me if needed. 🍿", icon = "👋"},
	{text = "Size Question", message = "Small, Medium, or Large?", icon = "📏"},
	{text = "Ask if there are more", message = "Is that all for today?", icon = "❓"},
	{text = "Sorry for tags", message = "Sorry for tags.", icon = "🚫"},
	{text = "Preparing order (Sir)", message = "Ok sir, please let me have a moment to prepare your order.", icon = "👨"},
	{text = "Preparing order (Ma'am)", message = "Ok ma'am, please let me have a moment to prepare your order.", icon = "👩"},
	{text = "Enjoy/goodbye", message = "Enjoy your order and movie!", icon = "🎬"}
}

-- Function to send message to chat
local function sendMessage(message)
	-- Method 1: Try new TextChatService (TextChatService is the modern chat system)
	local TextChatService = game:GetService("TextChatService")
	if TextChatService then
		local textChannel = TextChatService:FindFirstChild("TextChannels")
		if textChannel then
			local generalChannel = textChannel:FindFirstChild("RBXGeneral")
			if generalChannel then
				generalChannel:SendAsync(message)
				return
			end
		end
	end
	
	-- Method 2: Try legacy chat system
	if ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents") then
		local chatEvents = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
		local sayMessageRequest = chatEvents:FindFirstChild("SayMessageRequest")
		if sayMessageRequest then
			sayMessageRequest:FireServer(message, "All")
			return
		end
	end
	
	-- Method 3: Alternative legacy chat approach (simulate typing into chat bar)
	local PlayersService = game:GetService("Players")
	local localPlayer = PlayersService.LocalPlayer
	if localPlayer and localPlayer:FindFirstChild("PlayerGui") then
		local chatGui = localPlayer.PlayerGui:FindFirstChild("Chat")
		if chatGui then
			local chatFrame = chatGui:FindFirstChild("Frame")
			if chatFrame then
				local chatBar = chatFrame:FindFirstChild("ChatBar")
				if chatBar then
					chatBar.Text = message
					-- Simulate pressing Enter (may not work in studio or all environments)
					local success, vim = pcall(function() return game:GetService("VirtualInputManager") end)
					if success and vim then
						-- VirtualInputManager is not officially exposed to all environments; this is a best-effort fallback
						local VirtualInputManager = vim
						VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
						VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
						return
					end
				end
			end
		end
	end
	
	-- Method 4: Try StarterGui SetCore method (system message)
	local StarterGui = game:GetService("StarterGui")
	pcall(function()
		StarterGui:SetCore("ChatMakeSystemMessage", {
			Text = message,
			Color = Color3.fromRGB(255, 255, 255),
			Font = Enum.Font.Gotham,
			FontSize = Enum.FontSize.Size18
		})
	end)
end

-- Function to create premium animated button
local function createButton(data, index)
	local buttonFrame = Instance.new("Frame")
	buttonFrame.Name = "ButtonFrame" .. index
	buttonFrame.Size = UDim2.new(1, -20, 0, 60)
	buttonFrame.Position = UDim2.new(0, 10, 0, 0)
	buttonFrame.BackgroundTransparency = 1
	buttonFrame.LayoutOrder = index
	buttonFrame.Parent = scrollFrame
	
	-- Button glow effect
	local buttonGlow = Instance.new("Frame")
	buttonGlow.Name = "ButtonGlow"
	buttonGlow.Size = UDim2.new(1, 6, 1, 6)
	buttonGlow.Position = UDim2.new(0, -3, 0, -3)
	buttonGlow.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
	buttonGlow.BackgroundTransparency = 0.9
	buttonGlow.BorderSizePixel = 0
	buttonGlow.Parent = buttonFrame
	
	local buttonGlowCorner = Instance.new("UICorner")
	buttonGlowCorner.CornerRadius = UDim.new(0, 12)
	buttonGlowCorner.Parent = buttonGlow
	
	local button = Instance.new("TextButton")
	button.Name = "Button" .. index
	button.Size = UDim2.new(1, 0, 1, 0)
	button.Position = UDim2.new(0, 0, 0, 0)
	button.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
	button.Text = ""
	button.BorderSizePixel = 0
	button.Parent = buttonFrame
	
	local buttonGradient = Instance.new("UIGradient")
	buttonGradient.Color = ColorSequence.new{
		ColorSequenceKeypoint.new(0, Color3.fromRGB(60, 60, 60)),
		ColorSequenceKeypoint.new(0.3, Color3.fromRGB(45, 45, 45)),
		ColorSequenceKeypoint.new(0.7, Color3.fromRGB(35, 35, 35)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(50, 50, 50))
	}
	buttonGradient.Rotation = 45
	buttonGradient.Parent = button
	
	local buttonCorner = Instance.new("UICorner")
	buttonCorner.CornerRadius = UDim.new(0, 10)
	buttonCorner.Parent = button
	
	local iconLabel = Instance.new("TextLabel")
	iconLabel.Name = "IconLabel"
	iconLabel.Size = UDim2.new(0, 40, 0, 40)
	iconLabel.Position = UDim2.new(0, 15, 0.5, -20)
	iconLabel.BackgroundTransparency = 1
	iconLabel.Text = data.icon
	iconLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	iconLabel.TextScaled = true
	iconLabel.Font = Enum.Font.Gotham
	iconLabel.Parent = button
	
	local textLabel = Instance.new("TextLabel")
	textLabel.Name = "TextLabel"
	textLabel.Size = UDim2.new(1, -70, 1, 0)
	textLabel.Position = UDim2.new(0, 60, 0, 0)
	textLabel.BackgroundTransparency = 1
	textLabel.Text = data.text
	textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	textLabel.TextScaled = true
	textLabel.Font = Enum.Font.Gotham
	textLabel.TextXAlignment = Enum.TextXAlignment.Left
	textLabel.Parent = button
	
	-- Button click animation and functionality
	button.MouseButton1Click:Connect(function()
		-- Premium click animation
		local clickTween1 = TweenService:Create(button, TweenInfo.new(0.1, Enum.EasingStyle.Quad), {Size = UDim2.new(1, -6, 1, -6)})
		local clickTween2 = TweenService:Create(buttonGlow, TweenInfo.new(0.1, Enum.EasingStyle.Quad), {BackgroundTransparency = 0.7})
		local releaseTween1 = TweenService:Create(button, TweenInfo.new(0.1, Enum.EasingStyle.Quad), {Size = UDim2.new(1, 0, 1, 0)})
		local releaseTween2 = TweenService:Create(buttonGlow, TweenInfo.new(0.1, Enum.EasingStyle.Quad), {BackgroundTransparency = 0.9})
		
		clickTween1:Play()
		clickTween2:Play()
		clickTween1.Completed:Connect(function()
			releaseTween1:Play()
			releaseTween2:Play()
		end)
		
		-- Send message to chat
		sendMessage(data.message)
	end)
	
	-- Premium hover effects
	button.MouseEnter:Connect(function()
		local hoverTween1 = TweenService:Create(buttonGradient, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
			Color = ColorSequence.new{
				ColorSequenceKeypoint.new(0, Color3.fromRGB(100, 30, 30)),
				ColorSequenceKeypoint.new(0.3, Color3.fromRGB(80, 80, 80)),
				ColorSequenceKeypoint.new(0.7, Color3.fromRGB(60, 60, 60)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(90, 20, 20))
			}
		})
		local hoverTween2 = TweenService:Create(buttonGlow, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {BackgroundTransparency = 0.8})
		local hoverTween3 = TweenService:Create(iconLabel, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {TextColor3 = Color3.fromRGB(255, 200, 200)})
		
		hoverTween1:Play()
		hoverTween2:Play()
		hoverTween3:Play()
	end)
	
	button.MouseLeave:Connect(function()
		local leaveTween1 = TweenService:Create(buttonGradient, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
			Color = ColorSequence.new{
				ColorSequenceKeypoint.new(0, Color3.fromRGB(60, 60, 60)),
				ColorSequenceKeypoint.new(0.3, Color3.fromRGB(45, 45, 45)),
				ColorSequenceKeypoint.new(0.7, Color3.fromRGB(35, 35, 35)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(50, 50, 50))
			}
		})
		local leaveTween2 = TweenService:Create(buttonGlow, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {BackgroundTransparency = 0.9})
		local leaveTween3 = TweenService:Create(iconLabel, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {TextColor3 = Color3.fromRGB(255, 255, 255)})
		
		leaveTween1:Play()
		leaveTween2:Play()
		leaveTween3:Play()
	end)
	
	return button
end

-- Create all buttons
for i, data in ipairs(buttonData) do
	createButton(data, i)
end

-- Update scroll frame canvas size
local function updateScrollFrameSize()
	local totalHeight = (#buttonData * 60) + ((#buttonData - 1) * 12) + 20
	scrollFrame.CanvasSize = UDim2.new(0, 0, 0, totalHeight)
end

updateScrollFrameSize()

-- Name Section (Shift!)
local nameSection = Instance.new("Frame")
nameSection.Name = "NameSection"
nameSection.Size = UDim2.new(1, -20, 0, 70)
nameSection.Position = UDim2.new(0, 10, 0, (#buttonData * 60) + ((#buttonData - 1) * 12) + 85)
nameSection.BackgroundTransparency = 1
nameSection.Parent = scrollFrame

local nameBox = Instance.new("TextBox")
nameBox.Size = UDim2.new(0.6, -10, 1, -10)
nameBox.Position = UDim2.new(0, 0, 0, 5)
nameBox.PlaceholderText = "Enter name..."
nameBox.Text = ""
nameBox.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
nameBox.TextColor3 = Color3.fromRGB(255, 255, 255)
nameBox.TextScaled = true
nameBox.Font = Enum.Font.Gotham
nameBox.BorderSizePixel = 0
nameBox.Parent = nameSection

local nameCorner = Instance.new("UICorner")
nameCorner.CornerRadius = UDim.new(0, 8)
nameCorner.Parent = nameBox

local nameGradient = Instance.new("UIGradient")
nameGradient.Color = ColorSequence.new{
	ColorSequenceKeypoint.new(0, Color3.fromRGB(80, 80, 80)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 40, 40))
}
nameGradient.Rotation = 45
nameGradient.Parent = nameBox

local submitButton = Instance.new("TextButton")
submitButton.Size = UDim2.new(0.4, -10, 1, -10)
submitButton.Position = UDim2.new(0.6, 10, 0, 5)
submitButton.BackgroundColor3 = Color3.fromRGB(50, 100, 50)
submitButton.Text = "Submit!"
submitButton.TextColor3 = Color3.fromRGB(255, 255, 255)
submitButton.TextScaled = true
submitButton.Font = Enum.Font.GothamBold
submitButton.BorderSizePixel = 0
submitButton.Parent = nameSection

local submitCorner = Instance.new("UICorner")
submitCorner.CornerRadius = UDim.new(0, 8)
submitCorner.Parent = submitButton

local submitGradient = Instance.new("UIGradient")
submitGradient.Color = ColorSequence.new{
	ColorSequenceKeypoint.new(0, Color3.fromRGB(80, 200, 80)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 120, 40))
}
submitGradient.Rotation = 45
submitGradient.Parent = submitButton

local emojiList = {"🔥","💪","🎉","✨","🌟","💼","🚀","🍿","🎬","👍","❤️","🥳","🧠"}

submitButton.MouseButton1Click:Connect(function()
	local name = tostring(nameBox.Text or ""):gsub("%s+", "") -- trim spaces; require non-empty
	if name ~= "" and name:match("%S") then
		local e1 = emojiList[math.random(1,#emojiList)]
		local e2 = emojiList[math.random(1,#emojiList)]
		local msg = string.format("%s #%s'sShift! %s", e1, name, e2)
		sendMessage(msg)
		local press = TweenService:Create(submitButton, TweenInfo.new(0.1), {Size = UDim2.new(0.4, -16, 1, -16)})
		local release = TweenService:Create(submitButton, TweenInfo.new(0.1), {Size = UDim2.new(0.4, -10, 1, -10)})
		press:Play()
		press.Completed:Connect(function() release:Play() end)
	end
end)

-- Update canvas size to include name section
scrollFrame.CanvasSize = UDim2.new(0, 0, 0, (#buttonData * 60) + ((#buttonData - 1) * 12) + 120 + 85)

-- Variables for dragging (mobile/tablet only)
local dragging = false
local dragStart = nil
local startPos = nil

-- Premium dragging functionality (only for mobile/tablet)
if isMobileDevice() then
	titleBar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = mainFrame.Position
			
			-- Visual feedback for dragging
			local dragTween = TweenService:Create(mainFrame, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {Size = UDim2.new(0, 395, 0, 515)})
			dragTween:Play()
		end
	end)
	
	titleBar.InputChanged:Connect(function(input)
		if dragging and input.UserInputType == Enum.UserInputType.Touch then
			local delta = input.Position - dragStart
			mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
			blurFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X - 10, startPos.Y.Scale, startPos.Y.Offset + delta.Y - 10)
		end
	end)
	
	titleBar.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
			
			-- Return to normal size
			local releaseTween = TweenService:Create(mainFrame, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {Size = UDim2.new(0, 400, 0, 520)})
			releaseTween:Play()
		end
	end)
end

-- Close button functionality
closeButton.MouseButton1Click:Connect(function()
	-- Close animation
	local closeTween1 = TweenService:Create(mainFrame, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {
		Size = UDim2.new(0, 0, 0, 0),
		Position = UDim2.new(0.5, 0, 0.5, 0)
	})
	local closeTween2 = TweenService:Create(blurFrame, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {
		Size = UDim2.new(0, 0, 0, 0),
		Position = UDim2.new(0.5, 0, 0.5, 0)
	})
	local closeTween3 = TweenService:Create(glowFrame, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {
		BackgroundTransparency = 1
	})
	
	closeTween1:Play()
	closeTween2:Play()
	closeTween3:Play()
	
	closeTween1.Completed:Connect(function()
		if screenGui and screenGui.Parent then
			screenGui:Destroy()
		end
	end)
end)

-- Minimize button functionality (toggle)
local isMinimized = false
local savedSize = mainFrame.Size
local savedPosition = mainFrame.Position

minimizeButton.MouseButton1Click:Connect(function()
	if not isMinimized then
		-- minimize (show only titlebar)
		local minTween = TweenService:Create(mainFrame, TweenInfo.new(0.25), {Size = UDim2.new(savedSize.X.Scale, savedSize.X.Offset, 0, 55)})
		minTween:Play()
		isMinimized = true
	else
		-- restore
		local restoreTween = TweenService:Create(mainFrame, TweenInfo.new(0.25), {Size = savedSize, Position = savedPosition})
		restoreTween:Play()
		isMinimized = false
	end
end)

-- Optional: animated border rotation for premium effect
spawn(function()
	local rotation = 0
	while screenGui and screenGui.Parent do
		rotation = (rotation + 1) % 360
		borderGradient.Rotation = rotation
		wait(0.03)
	end
end)

-- Ensure canvas size fits including name section
updateScrollFrameSize()

-- End of script
print("CineBlox Auto Job/Shift GUI Script Loaded Successfully!")