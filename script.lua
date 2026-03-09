---

-- SERVICES

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local Stats = game:GetService("Stats")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local mouse = player:GetMouse()


---

-- CHARACTER

local char
local humanoid
local root

local function getCharacter()

char = player.Character or player.CharacterAdded:Wait()  
humanoid = char:WaitForChild("Humanoid")  
root = char:WaitForChild("HumanoidRootPart")

end

getCharacter()

player.CharacterAdded:Connect(function()
task.wait(0.5)
getCharacter()
end)


---

-- TELEPORT AURA

local function teleportAura(pos)

local sphere = Instance.new("Part")  
sphere.Shape = Enum.PartType.Ball  
sphere.Material = Enum.Material.Neon  
sphere.Color = Color3.fromRGB(0,170,255)  
sphere.Anchored = true  
sphere.CanCollide = false  
sphere.Size = Vector3.new(2,2,2)  
sphere.Position = pos  
sphere.Parent = workspace  

local tween = TweenService:Create(  
	sphere,  
	TweenInfo.new(0.6),  
	{Size = Vector3.new(8,8,8),Transparency = 1}  
)  

tween:Play()  

tween.Completed:Connect(function()  
	sphere:Destroy()  
end)

end


---

-- GUI

local gui = Instance.new("ScreenGui")
gui.ResetOnSpawn = false
gui.Parent = player.PlayerGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0,380,0,320)
main.Position = UDim2.new(0.5,-190,0.5,-160)
main.BackgroundColor3 = Color3.fromRGB(30,30,30)
main.Active = true
main.Draggable = true
main.Parent = gui


---

-- MINIMIZE

local minimized = false

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0,30,0,30)
minBtn.Position = UDim2.new(1,-30,0,0)
minBtn.Text = "-"
minBtn.Parent = main

minBtn.MouseButton1Click:Connect(function()

minimized = not minimized  

if minimized then  
	main.Size = UDim2.new(0,200,0,30)  
else  
	main.Size = UDim2.new(0,380,0,320)  
end

end)


---

-- TABS

local tabBar = Instance.new("Frame")
tabBar.Size = UDim2.new(1,0,0,30)
tabBar.BackgroundColor3 = Color3.fromRGB(20,20,20)
tabBar.Parent = main

local tabs = {"Movement","Teleport","Server","Visual"}
local pages = {}

for i,name in ipairs(tabs) do

local btn = Instance.new("TextButton")  
btn.Size = UDim2.new(0.25,0,1,0)  
btn.Position = UDim2.new((i-1)*0.25,0,0,0)  
btn.Text = name  
btn.Parent = tabBar  

local page = Instance.new("Frame")  
page.Size = UDim2.new(1,0,1,-30)  
page.Position = UDim2.new(0,0,0,30)  
page.BackgroundTransparency = 1  
page.Visible = false  
page.Parent = main  

pages[name] = page  

btn.MouseButton1Click:Connect(function()  

	for _,p in pairs(pages) do  
		p.Visible = false  
	end  

	page.Visible = true  

end)

end

pages["Movement"].Visible = true


---

-- BUTTON CREATOR

local function button(parent,text,y)

local b = Instance.new("TextButton")  
b.Size = UDim2.new(0,160,0,35)  
b.Position = UDim2.new(0,10,0,y)  
b.Text = text  
b.Parent = parent  

return b

end


---

-- MOVEMENT

local fly = false
local flySpeed = 60
local flyVel

local walkSpeed = 16
local noclip = false
local infiniteJump = false

local flyBtn = button(pages.Movement,"Fly ON/OFF",10)
local flyPlus = button(pages.Movement,"Fly Speed +",50)
local flyMinus = button(pages.Movement,"Fly Speed -",90)

local speedPlus = button(pages.Movement,"Speed +",130)
local speedMinus = button(pages.Movement,"Speed -",170)

local noclipBtn = button(pages.Movement,"NoClip",210)
local jumpBtn = button(pages.Movement,"Infinite Jump",250)


---

-- WALK SPEED

speedPlus.MouseButton1Click:Connect(function()
walkSpeed += 5
humanoid.WalkSpeed = walkSpeed
end)

speedMinus.MouseButton1Click:Connect(function()
walkSpeed -= 5
if walkSpeed < 16 then walkSpeed = 16 end
humanoid.WalkSpeed = walkSpeed
end)


---

-- NOCLIP

noclipBtn.MouseButton1Click:Connect(function()
noclip = not noclip
end)

RunService.Stepped:Connect(function()

if noclip and char then  
	for _,v in pairs(char:GetDescendants()) do  
		if v:IsA("BasePart") then  
			v.CanCollide = false  
		end  
	end  
end

end)


---

-- INFINITE JUMP

jumpBtn.MouseButton1Click:Connect(function()
infiniteJump = not infiniteJump
end)

UIS.JumpRequest:Connect(function()
if infiniteJump then
humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
end
end)


---

-- FLY

local up = Instance.new("TextButton")
up.Size = UDim2.new(0,60,0,60)
up.Position = UDim2.new(1,-80,1,-160)
up.Text = "⬆"
up.Visible = false
up.Parent = gui

local down = Instance.new("TextButton")
down.Size = UDim2.new(0,60,0,60)
down.Position = UDim2.new(1,-80,1,-90)
down.Text = "⬇"
down.Visible = false
down.Parent = gui

local flyUp = false
local flyDown = false

up.MouseButton1Down:Connect(function() flyUp = true end)
up.MouseButton1Up:Connect(function() flyUp = false end)

down.MouseButton1Down:Connect(function() flyDown = true end)
down.MouseButton1Up:Connect(function() flyDown = false end)

flyBtn.MouseButton1Click:Connect(function()

fly = not fly  

if fly then  
	flyVel = Instance.new("BodyVelocity")  
	flyVel.MaxForce = Vector3.new(9e9,9e9,9e9)  
	flyVel.Parent = root  
	up.Visible = true  
	down.Visible = true  
else  
	if flyVel then flyVel:Destroy() end  
	up.Visible = false  
	down.Visible = false  
end

end)

flyPlus.MouseButton1Click:Connect(function()
flySpeed += 10
end)

flyMinus.MouseButton1Click:Connect(function()
flySpeed -= 10
if flySpeed < 10 then flySpeed = 10 end
end)

RunService.RenderStepped:Connect(function()

if fly and flyVel then  

	local y = 0  
	if flyUp then y = flySpeed end  
	if flyDown then y = -flySpeed end  

	flyVel.Velocity =  
		humanoid.MoveDirection * flySpeed  
		+ Vector3.new(0,y,0)  

end

end)


---

-- TELEPORT TOUCH

local tpTouch = false
local tpTouchBtn = button(pages.Teleport,"TP Touch + Aura",10)

tpTouchBtn.MouseButton1Click:Connect(function()
tpTouch = not tpTouch
end)

mouse.Button1Down:Connect(function()

if tpTouch and root then  
	local pos = mouse.Hit.Position  
	root.CFrame = CFrame.new(pos + Vector3.new(0,3,0))  
	teleportAura(pos)  
end

end)


---

-- TELEPORT MENU

local tpMenuBtn = button(pages.Teleport,"Teleport Menu",50)

local tpMenu
local tpMenuEnabled = false

tpMenuBtn.MouseButton1Click:Connect(function()

tpMenuEnabled = not tpMenuEnabled  

if not tpMenuEnabled then  
	if tpMenu then  
		tpMenu:Destroy()  
		tpMenu = nil  
	end  
	return  
end  

tpMenu = Instance.new("Frame")  
tpMenu.Size = UDim2.new(0,200,0,220)  
tpMenu.Position = UDim2.new(0.5,-100,0.5,-110)  
tpMenu.BackgroundColor3 = Color3.fromRGB(40,40,40)  
tpMenu.Parent = gui  

local y = 0  

for _,p in pairs(Players:GetPlayers()) do  

	if p ~= player then  

		local b = Instance.new("TextButton")  
		b.Size = UDim2.new(1,0,0,30)  
		b.Position = UDim2.new(0,0,0,y)  
		b.Text = p.Name  
		b.Parent = tpMenu  

		y += 30  

		b.MouseButton1Click:Connect(function()  

			if p.Character and p.Character:FindFirstChild("HumanoidRootPart") then  
				local pos = p.Character.HumanoidRootPart.Position  
				root.CFrame = CFrame.new(pos + Vector3.new(0,3,0))  
				teleportAura(pos)  
			end  

		end)  

	end  

end

end)


---

-- SERVER INFO (DENTRO DO PAINEL)

local infoLabel = Instance.new("TextLabel")
infoLabel.Size = UDim2.new(1,-20,1,-20)
infoLabel.Position = UDim2.new(0,10,0,10)
infoLabel.BackgroundTransparency = 1
infoLabel.TextColor3 = Color3.new(1,1,1)
infoLabel.TextScaled = true
infoLabel.Parent = pages.Server

RunService.RenderStepped:Connect(function()

local playersCount = #Players:GetPlayers()  

local ping = 0  
pcall(function()  
	ping = Stats.Network.ServerStatsItem["Data Ping"]:GetValue()  
end)  

infoLabel.Text =  
"Players: "..playersCount..  
"\nPing: "..math.floor(ping)..  
"\nServer ID:\n"..game.JobId

end)


---

-- ESP

local espBtn = button(pages.Visual,"ESP",10)

local espEnabled = false
local espFolder = Instance.new("Folder")
espFolder.Parent = workspace

local function addESP(plr)

if plr == player then return end  

local function create(character)  

	local highlight = Instance.new("Highlight")  
	highlight.FillColor = Color3.fromRGB(255,0,0)  
	highlight.OutlineColor = Color3.fromRGB(255,255,255)  
	highlight.FillTransparency = 0.5  
	highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop  
	highlight.Adornee = character  
	highlight.Parent = espFolder  

end  

if plr.Character then  
	create(plr.Character)  
end  

plr.CharacterAdded:Connect(function(char)  
	if espEnabled then  
		create(char)  
	end  
end)

end

espBtn.MouseButton1Click:Connect(function()

espEnabled = not espEnabled  
espFolder:ClearAllChildren()  

if espEnabled then  
	for _,p in pairs(Players:GetPlayers()) do  
		addESP(p)  
	end  
end

end)


---

-- FULLBRIGHT

local brightBtn = button(pages.Visual,"FullBright",50)

local bright = false

brightBtn.MouseButton1Click:Connect(function()

bright = not bright  

if bright then  
	Lighting.Brightness = 5  
	Lighting.ClockTime = 14  
	Lighting.FogEnd = 100000  
else  
	Lighting.Brightness = 1  
end

end)


---

-- ANTI VOID

RunService.RenderStepped:Connect(function()

if root and root.Position.Y < -60 then  
	root.CFrame = CFrame.new(0,100,0)  
end

end)

--------------------------------------------------
-- ESP MELHORADO (HIGHLIGHT + NOME + DISTÂNCIA)

local espBtn = button(pages.Visual,"ESP PRO",10)

local espEnabled = false
local espFolder = Instance.new("Folder")
espFolder.Name = "ESP_FOLDER"
espFolder.Parent = workspace

local function createESP(plr,character)

	if not character then return end
	if plr == player then return end

	local rootPart = character:FindFirstChild("HumanoidRootPart")
	if not rootPart then return end

	-- Highlight
	local highlight = Instance.new("Highlight")
	highlight.FillColor = Color3.fromRGB(255,0,0)
	highlight.OutlineColor = Color3.fromRGB(255,255,255)
	highlight.FillTransparency = 0.5
	highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	highlight.Adornee = character
	highlight.Parent = espFolder

	-- Billboard (nome + distância)
	local bill = Instance.new("BillboardGui")
	bill.Size = UDim2.new(0,200,0,50)
	bill.AlwaysOnTop = true
	bill.StudsOffset = Vector3.new(0,3,0)
	bill.Parent = rootPart

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1,0,1,0)
	label.BackgroundTransparency = 1
	label.TextColor3 = Color3.new(1,1,1)
	label.TextStrokeTransparency = 0
	label.TextScaled = true
	label.Font = Enum.Font.SourceSansBold
	label.Parent = bill

	-- atualizar distância
	RunService.RenderStepped:Connect(function()

		if not espEnabled then
			bill:Destroy()
			return
		end

		if root and rootPart then

			local dist = (root.Position - rootPart.Position).Magnitude
			label.Text = plr.Name.." ["..math.floor(dist).."]"

		end

	end)

end

local function setupPlayer(plr)

	if plr == player then return end

	if plr.Character then
		createESP(plr,plr.Character)
	end

	plr.CharacterAdded:Connect(function(char)

		if espEnabled then
			task.wait(0.5)
			createESP(plr,char)
		end

	end)

end

-- botão
espBtn.MouseButton1Click:Connect(function()

	espEnabled = not espEnabled
	espFolder:ClearAllChildren()

	-- remover nomes antigos
	for _,v in pairs(workspace:GetDescendants()) do
		if v:IsA("BillboardGui") then
			v:Destroy()
		end
	end

	if espEnabled then

		for _,p in pairs(Players:GetPlayers()) do
			setupPlayer(p)
		end

	end

end)

-- quando alguém entra
Players.PlayerAdded:Connect(function(plr)

	if espEnabled then
		setupPlayer(plr)
	end

end)
