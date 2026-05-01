--// SETTINGS
local link = "https://work.ink/23kL/feddyhub-24h-key"
local correctKey = "X7A2-91BC-44FF-EE82-73D1-9C55-AB10-FF29-6D38-71AE-5C92ad" 

setclipboard(link)

local player = game.Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")

--// ================= HUB =================
local function openHub()
	local Hub = Instance.new("ScreenGui", player.PlayerGui)
	Hub.ResetOnSpawn = false

	local Frame = Instance.new("Frame", Hub)
	Frame.Size = UDim2.new(0,0,0,0)
	Frame.Position = UDim2.new(0.5,0,0.5,0)
	Frame.AnchorPoint = Vector2.new(0.5,0.5)
	Frame.BackgroundColor3 = Color3.fromRGB(20,20,25)
	Frame.Active = true
	Frame.Draggable = true
	Instance.new("UICorner", Frame).CornerRadius = UDim.new(0,14)

	local Stroke = Instance.new("UIStroke", Frame)
	Stroke.Thickness = 2

	TweenService:Create(Frame,TweenInfo.new(.6,Enum.EasingStyle.Back),{
		Size = UDim2.new(0,420,0,320)
	}):Play()

	-- rainbow
	local hue = 0
	RunService.RenderStepped:Connect(function()
		hue += 0.002
		if hue > 1 then hue = 0 end
		Stroke.Color = Color3.fromHSV(hue,1,1)
	end)

	-- LOGO
	local Logo = Instance.new("ImageLabel", Frame)
	Logo.Size = UDim2.new(0,50,0,50)
	Logo.Position = UDim2.new(0,10,0,5)
	Logo.BackgroundTransparency = 1
	Logo.Image = "rbxassetid://127817598484803"

	-- TITLE
	local Title = Instance.new("TextLabel", Frame)
	Title.Size = UDim2.new(1,0,0,55)
	Title.BackgroundTransparency = 1
	Title.Text = "Feddy Hub"
	Title.Font = Enum.Font.Arcade
	Title.TextSize = 30
	Title.TextColor3 = Color3.new(1,1,1)

	local grad = Instance.new("UIGradient", Title)
	grad.Color = ColorSequence.new{
		ColorSequenceKeypoint.new(0, Color3.fromRGB(120,200,255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(200,120,255))
	}

	-- CLOSE
	local Close = Instance.new("TextButton", Frame)
	Close.Size = UDim2.new(0,30,0,30)
	Close.Position = UDim2.new(1,-35,0,5)
	Close.Text = "X"
	Close.BackgroundColor3 = Color3.fromRGB(255,60,60)
	Close.TextColor3 = Color3.new(1,1,1)
	Instance.new("UICorner", Close)

	Close.MouseButton1Click:Connect(function()
		Hub:Destroy()
	end)

	-- SEARCH (FIXED TEXT)
	local Search = Instance.new("TextBox", Frame)
	Search.Size = UDim2.new(0.9,0,0,35)
	Search.Position = UDim2.new(0.05,0,0.18,0)
	Search.Text = ""
	Search.PlaceholderText = "Search..."
	Search.BackgroundColor3 = Color3.fromRGB(30,30,35)
	Search.TextColor3 = Color3.new(1,1,1)
	Search.ClearTextOnFocus = false
	Instance.new("UICorner", Search)

	-- SCROLL
	local Scroll = Instance.new("ScrollingFrame", Frame)
	Scroll.Size = UDim2.new(0.9,0,0.6,0)
	Scroll.Position = UDim2.new(0.05,0,0.32,0)
	Scroll.BackgroundTransparency = 1
	Scroll.ScrollBarThickness = 4

	local Layout = Instance.new("UIListLayout", Scroll)
	Layout.Padding = UDim.new(0,6)

	local buttons = {}

	local function createButton(name, func)
		local b = Instance.new("TextButton", Scroll)
		b.Size = UDim2.new(1,0,0,40)
		b.Text = name
		b.Font = Enum.Font.GothamBold
		b.TextSize = 14
		b.BackgroundColor3 = Color3.fromRGB(30,30,35)
		b.TextColor3 = Color3.new(1,1,1)
		Instance.new("UICorner", b)

		b.MouseButton1Click:Connect(func)
		table.insert(buttons, b)
	end

	-- scripts
	createButton("Navy Tycoon", function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/gumanba/Scripts/main/NavyTycoon"))()
	end)

	createButton("Murder Mystery 2", function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/PhantomHub-ui/MM2-ScriptVault/refs/heads/main/lua"))()
	end)

createButton("Forsaken", function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/PhantomHub-ui/MM2-ScriptVault/refs/heads/main/lua"))()
	end)

	createButton("Grand Piece Online", function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/MaybeNotMandy/GPO/refs/heads/main/Candy"))()
	end)

	createButton("Project Delta", function()
		getgenv().SCRIPT_KEY = "KEYLESS"
		loadstring(game:HttpGet("https://api.jnkie.com/api/v1/luascripts/public/9ec4bee83ef29fe06d7bac76abfd41421f433c6eb40b19f7af37604572faa5f0/download"))()
	end)

	createButton("The Armory", function()
		getgenv().SCRIPT_KEY = "KEYLESS"
		loadstring(game:HttpGet("https://api.jnkie.com/api/v1/luascripts/public/9ec4bee83ef29fe06d7bac76abfd41421f433c6eb40b19f7af37604572faa5f0/download"))()
	end)

	createButton("Rob It", function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/sneekygoober/Rob-It-Autofarm-Script/refs/heads/main/main.luau"))()(false)
	end)

	createButton("Blox Fruit", function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/littlelinkyy/bloxfruit/refs/heads/main/bloxfruit"))()
	end)

	Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		Scroll.CanvasSize = UDim2.new(0,0,0,Layout.AbsoluteContentSize.Y)
	end)

	Search:GetPropertyChangedSignal("Text"):Connect(function()
		local txt = string.lower(Search.Text)
		for _,b in pairs(buttons) do
			b.Visible = string.find(string.lower(b.Text), txt) ~= nil
		end
	end)
end

--// ================= KEY SYSTEM (STYLED FIXED) =================

local blur = Instance.new("BlurEffect", Lighting)
blur.Size = 18

local ScreenGui = Instance.new("ScreenGui", player.PlayerGui)
ScreenGui.ResetOnSpawn = false

local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0,420,0,240)
Frame.Position = UDim2.new(0.5,0,0.5,0)
Frame.AnchorPoint = Vector2.new(0.5,0.5)
Frame.BackgroundColor3 = Color3.fromRGB(20,20,25)
Frame.Active = true
Frame.Draggable = true
Instance.new("UICorner", Frame)

local Stroke = Instance.new("UIStroke", Frame)
Stroke.Thickness = 2

-- rainbow
local hue = 0
RunService.RenderStepped:Connect(function()
	hue += 0.002
	if hue > 1 then hue = 0 end
	Stroke.Color = Color3.fromHSV(hue,1,1)
end)

-- title
local Title = Instance.new("TextLabel", Frame)
Title.Size = UDim2.new(1,0,0,55)
Title.BackgroundTransparency = 1
Title.Text = "Feddy Hub"
Title.Font = Enum.Font.Arcade
Title.TextSize = 30
Title.TextColor3 = Color3.new(1,1,1)

local grad = Instance.new("UIGradient", Title)
grad.Color = ColorSequence.new{
	ColorSequenceKeypoint.new(0, Color3.fromRGB(120,200,255)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(200,120,255))
}

-- key box FIXED
local KeyBox = Instance.new("TextBox", Frame)
KeyBox.Size = UDim2.new(0.7,0,0,40)
KeyBox.Position = UDim2.new(0.05,0,0.4,0)
KeyBox.Text = ""
KeyBox.PlaceholderText = "Input Key"
KeyBox.ClearTextOnFocus = true
KeyBox.TextScaled = true
Instance.new("UICorner", KeyBox)

-- copy
local Copy = Instance.new("TextButton", Frame)
Copy.Size = UDim2.new(0.2,0,0,40)
Copy.Position = UDim2.new(0.77,0,0.4,0)
Copy.Text = "Copy"
Instance.new("UICorner", Copy)

Copy.MouseButton1Click:Connect(function()
	setclipboard(link)
end)

-- submit
local Submit = Instance.new("TextButton", Frame)
Submit.Size = UDim2.new(0.9,0,0,40)
Submit.Position = UDim2.new(0.05,0,0.65,0)
Submit.Text = "Submit Key"
Instance.new("UICorner", Submit)

Submit.MouseButton1Click:Connect(function()
	if KeyBox.Text == correctKey then
		ScreenGui:Destroy()
		blur:Destroy()
		openHub()
	end
end)
