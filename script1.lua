local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local player = Players.LocalPlayer

local speedValue = 16
local jumpValue = 50
local isGodMode = false
local isNoclip = false

pcall(function()
    local mt = getrawmetatable(game)
    local oldIndex = mt.__index
    setreadonly(mt, false)
    mt.__index = newcclosure(function(t, k)
        if isGodMode and t:IsA("Humanoid") and (k == "Health" or k == "MaxHealth") then
            return math.huge
        end
        return oldIndex(t, k)
    end)
    setreadonly(mt, true)
end)

pcall(function()
    local oldUserOwnsGamePassAsync
    oldUserOwnsGamePassAsync = hookfunction(game:GetService("MarketplaceService").UserOwnsGamePassAsync, function(self, userId, gamepassId)
        if userId == player.UserId then
            return true
        end
        return oldUserOwnsGamePassAsync(self, userId, gamepassId)
    end)
end)

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ThanhPhucAdminGui"
ScreenGui.ResetOnSpawn = false
if getgui then ScreenGui.Parent = getgui()
elseif syn and syn.protect_gui then syn.protect_gui(ScreenGui); ScreenGui.Parent = CoreGui
else ScreenGui.Parent = CoreGui or player:WaitForChild("PlayerGui") end

local Bubble = Instance.new("TextButton")
Bubble.Name = "BubbleButton"
Bubble.Size = UDim2.new(0, 50, 0, 50)
Bubble.Position = UDim2.new(0.1, 0, 0.2, 0)
Bubble.BackgroundColor3 = Color3.fromRGB(240, 240, 240)
Bubble.Text = "P"
Bubble.TextColor3 = Color3.fromRGB(20, 20, 20)
Bubble.TextSize = 24
Bubble.Font = Enum.Font.SourceSansBold
Bubble.Active = true
Bubble.Draggable = true
Bubble.Parent = ScreenGui

local UICornerBubble = Instance.new("UICorner")
UICornerBubble.CornerRadius = UDim.new(1, 0)
UICornerBubble.Parent = Bubble

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 320, 0, 260)
MainFrame.Position = UDim2.new(0.3, 0, 0.3, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local UICornerMain = Instance.new("UICorner")
UICornerMain.CornerRadius = UDim.new(0, 8)
UICornerMain.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Title.Text = "ThanhPhuc Hub"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 18
Title.Font = Enum.Font.SourceSansBold
Title.Parent = MainFrame

local UICornerTitle = Instance.new("UICorner")
UICornerTitle.CornerRadius = UDim.new(0, 8)
UICornerTitle.Parent = Title

Bubble.MouseButton1Click:Connect(function()
	MainFrame.Visible = not MainFrame.Visible
	if MainFrame.Visible then
		MainFrame.Position = UDim2.new(0, Bubble.AbsolutePosition.X + 60, 0, Bubble.AbsolutePosition.Y)
	end
end)

local function createMenuButton(name, text, posy, callback)
	local Button = Instance.new("TextButton")
	Button.Name = name
	Button.Size = UDim2.new(0.9, 0, 0, 40)
	Button.Position = UDim2.new(0.05, 0, 0, posy)
	Button.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
	Button.Text = text
	Button.TextColor3 = Color3.fromRGB(255, 255, 255)
	Button.TextSize = 15
	Button.Font = Enum.Font.SourceSansSemibold
	Button.MouseButton1Click:Connect(callback)
	Button.Parent = MainFrame
	local UICornerBtn = Instance.new("UICorner")
	UICornerBtn.CornerRadius = UDim.new(0, 6)
	UICornerBtn.Parent = Button
	return Button
end

local btnSpeed = createMenuButton("BtnSpeed", "Speed: OFF", 55, function()
	if speedValue == 16 then speedValue = 150
		MainFrame.BtnSpeed.Text = "Speed: ON (150)"
		MainFrame.BtnSpeed.BackgroundColor3 = Color3.fromRGB(40, 160, 80)
	else speedValue = 16
		MainFrame.BtnSpeed.Text = "Speed: OFF"
		MainFrame.BtnSpeed.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
	end
end)

local btnJump = createMenuButton("BtnJump", "Jump: OFF", 105, function()
	if jumpValue == 50 then jumpValue = 150
		MainFrame.BtnJump.Text = "Jump: ON (150)"
		MainFrame.BtnJump.BackgroundColor3 = Color3.fromRGB(40, 160, 80)
	else jumpValue = 50
		MainFrame.BtnJump.Text = "Jump: OFF"
		MainFrame.BtnJump.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
	end
end)

local btnGod = createMenuButton("BtnGod", "God Mode: OFF", 155, function()
	isGodMode = not isGodMode
	if isGodMode then
		MainFrame.BtnGod.Text = "God Mode: ON"
		MainFrame.BtnGod.BackgroundColor3 = Color3.fromRGB(40, 160, 80)
	else
		MainFrame.BtnGod.Text = "God Mode: OFF"
		MainFrame.BtnGod.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
	end
end)

local btnNoclip = createMenuButton("BtnNoclip", "Noclip: OFF", 205, function()
	isNoclip = not isNoclip
	if isNoclip then
		MainFrame.BtnNoclip.Text = "Noclip: ON"
		MainFrame.BtnNoclip.BackgroundColor3 = Color3.fromRGB(40, 160, 80)
	else
		MainFrame.BtnNoclip.Text = "Noclip: OFF"
		MainFrame.BtnNoclip.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
	end
end)

RunService.Stepped:Connect(function()
	local character = player.Character
	if character then
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if humanoid then
			if speedValue > 16 then
				humanoid.WalkSpeed = speedValue
			end
			if jumpValue > 50 then
				humanoid.JumpPower = jumpValue
			end
			if isGodMode then
				humanoid.MaxHealth = math.huge
				humanoid.Health = math.huge
			end
		end
		if isNoclip then
			for _, part in pairs(character:GetChildren()) do
				if part:IsA("BasePart") and part.CanCollide == true then
					if part.Name ~= "UpperTorso" and part.Name ~= "LowerTorso" and part.Name ~= "HumanoidRootPart" then
						part.CanCollide = false
					end
				end
			end
		end
	end
end)

