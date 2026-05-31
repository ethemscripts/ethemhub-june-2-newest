-- =========================================
--   ETHEM HUB  |  ethemhubs.netlify.app
--   LocalScript -> StarterPlayerScripts
-- =========================================
 
local Players       = game:GetService("Players")
local RunService    = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService  = game:GetService("TweenService")
local Lighting      = game:GetService("Lighting")
local Workspace     = game:GetService("Workspace")
 
local player    = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local character = player.Character or player.CharacterAdded:Wait()
local camera    = Workspace.CurrentCamera
 
-- =========================================
--   THEME  (Crimson Red)
-- =========================================
local C = {
	bg       = Color3.fromRGB(7,  6,  8),
	surface  = Color3.fromRGB(13, 12, 14),
	elevated = Color3.fromRGB(18, 16, 20),
	border   = Color3.fromRGB(160, 10, 30),
	borderDim= Color3.fromRGB(60,  8,  14),
	accent   = Color3.fromRGB(200, 15, 35),
	accentHi = Color3.fromRGB(255, 40, 60),
	accentLo = Color3.fromRGB(100,  5, 18),
	text     = Color3.fromRGB(230, 220, 222),
	textDim  = Color3.fromRGB(110, 95, 100),
	textFade = Color3.fromRGB(55,  48,  52),
	dot      = Color3.fromRGB(210, 15, 35),
	green    = Color3.fromRGB(50, 220, 90),
}
local FONT = Enum.Font.Code   -- closest to monospace/hacker
 
-- =========================================
--   SCREEN GUIS
-- =========================================
local introGui = Instance.new("ScreenGui")
introGui.Name = "EthemIntro"
introGui.IgnoreGuiInset = true
introGui.ResetOnSpawn = false
introGui.DisplayOrder = 1000
introGui.Parent = playerGui
 
local SGui = Instance.new("ScreenGui")
SGui.Name = "EthemHub"
SGui.ResetOnSpawn = false
SGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
SGui.DisplayOrder = 999
SGui.Parent = playerGui
 
-- =========================================
--   INTRO SCREEN
-- =========================================
local blackBg = Instance.new("Frame")
blackBg.Size = UDim2.new(1,0,1,0)
blackBg.BackgroundColor3 = Color3.fromRGB(0,0,0)
blackBg.BorderSizePixel = 0
blackBg.ZIndex = 100
blackBg.Parent = introGui
 
-- Hacker number rain canvas
local rainCanvas = Instance.new("Frame")
rainCanvas.Size = UDim2.new(1,0,1,0)
rainCanvas.BackgroundTransparency = 1
rainCanvas.BorderSizePixel = 0
rainCanvas.ZIndex = 101
rainCanvas.ClipsDescendants = true
rainCanvas.Parent = blackBg
 
local COLS = 72
local rainLabels = {}
for i = 1, COLS do
	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1 / COLS, 0, 1, 0)
	lbl.Position = UDim2.new((i - 1) / COLS, 0, 0, 0)
	lbl.BackgroundTransparency = 1
	lbl.TextColor3 = C.accentLo
	lbl.TextSize = 14
	lbl.Font = FONT
	lbl.TextYAlignment = Enum.TextYAlignment.Top
	lbl.Text = ""
	lbl.TextXAlignment = Enum.TextXAlignment.Center
	lbl.ZIndex = 101
	lbl.Parent = rainCanvas
	rainLabels[i] = lbl
end
 
-- Animate rain
local function randomChar()
	local chars = "010101110010101101001101011001"
	local n = math.random(1, utf8.len(chars))
	local i = 0
	for _, c in utf8.graphemes(chars) do
		i += 1
		if i == n then return c end
	end
	return "1"
end
 
task.spawn(function()
	while blackBg.Parent do
		for i, lbl in ipairs(rainLabels) do
			task.spawn(function()
				local delay = math.random(0, 200)/100
				task.wait(delay)
				local lines = math.random(8, 22)
				local text = ""
				for _ = 1, lines do text = text .. randomChar() .. "\n" end
				lbl.Text = text
				local brightness = math.random(30, 80)/100
				lbl.TextColor3 = Color3.fromRGB(
					math.floor(C.accent.R*255*brightness),
					math.floor(C.accent.G*255*brightness*0.3),
					math.floor(C.accent.B*255*brightness*0.3)
				)
				local scrollPos = -math.random(0, 60)/100
				lbl.Position = UDim2.new((i - 1) / COLS, 0, scrollPos, 0)
				TweenService:Create(lbl, TweenInfo.new(math.random(15,35)/10, Enum.EasingStyle.Linear), {
					Position = UDim2.new((i - 1) / COLS, 0, 1.1, 0)
				}):Play()
			end)
		end
		task.wait(0.4)
	end
end)
 
-- Center content â€” ZIndex 110+ so it always sits above the rain
local introCtr = Instance.new("Frame")
introCtr.Size = UDim2.new(0, 440, 0, 200)
introCtr.Position = UDim2.new(0.5, -220, 0.5, -100)
introCtr.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
introCtr.BackgroundTransparency = 0.2
introCtr.BorderSizePixel = 0
introCtr.ZIndex = 110
introCtr.Parent = blackBg
local introCtrC = Instance.new("UICorner"); introCtrC.CornerRadius = UDim.new(0, 16); introCtrC.Parent = introCtr
local introCtrS = Instance.new("UIStroke"); introCtrS.Color = C.accent; introCtrS.Thickness = 1; introCtrS.Transparency = 0.4; introCtrS.Parent = introCtr
 
local introLine = Instance.new("Frame")
introLine.Size = UDim2.new(0, 0, 0, 1)
introLine.Position = UDim2.new(0.5, 0, 0, 0)
introLine.BackgroundColor3 = C.accent
introLine.BorderSizePixel = 0
introLine.ZIndex = 111
introLine.Parent = introCtr
 
local introTitle = Instance.new("TextLabel")
introTitle.Size = UDim2.new(1, -40, 0, 44)
introTitle.Position = UDim2.new(0, 20, 0, 14)
introTitle.BackgroundTransparency = 1
introTitle.Text = "ETHEM HUB"
introTitle.TextColor3 = C.text
introTitle.TextSize = 28
introTitle.Font = FONT
introTitle.TextTransparency = 1
introTitle.TextXAlignment = Enum.TextXAlignment.Center
introTitle.ZIndex = 112
introTitle.Parent = introCtr
 
local introSub = Instance.new("TextLabel")
introSub.Size = UDim2.new(1, -40, 0, 20)
introSub.Position = UDim2.new(0, 20, 0, 62)
introSub.BackgroundTransparency = 1
introSub.Text = "made and coded by ethem"
introSub.TextColor3 = C.accent
introSub.TextSize = 13
introSub.Font = FONT
introSub.TextTransparency = 1
introSub.TextXAlignment = Enum.TextXAlignment.Center
introSub.ZIndex = 112
introSub.Parent = introCtr
 
local introUrl = Instance.new("TextLabel")
introUrl.Size = UDim2.new(1, -40, 0, 16)
introUrl.Position = UDim2.new(0, 20, 0, 86)
introUrl.BackgroundTransparency = 1
introUrl.Text = "ethemhubs.netlify.app"
introUrl.TextColor3 = C.textDim
introUrl.TextSize = 11
introUrl.Font = FONT
introUrl.TextTransparency = 1
introUrl.TextXAlignment = Enum.TextXAlignment.Center
introUrl.ZIndex = 112
introUrl.Parent = introCtr
 
local introDivider = Instance.new("Frame")
introDivider.Size = UDim2.new(0.7, 0, 0, 1)
introDivider.Position = UDim2.new(0.15, 0, 0, 118)
introDivider.BackgroundColor3 = C.borderDim
introDivider.BackgroundTransparency = 0.4
introDivider.BorderSizePixel = 0
introDivider.ZIndex = 111
introDivider.Parent = introCtr
 
-- "I Understand" button â€” fully visible, ZIndex on top
local understandBtn = Instance.new("TextButton")
understandBtn.Size = UDim2.new(0, 200, 0, 40)
understandBtn.Position = UDim2.new(0.5, -100, 0, 132)
understandBtn.BackgroundColor3 = C.accentLo
understandBtn.Text = "[ I UNDERSTAND ]"
understandBtn.TextColor3 = C.text
understandBtn.TextSize = 13
understandBtn.Font = FONT
understandBtn.BorderSizePixel = 0
understandBtn.BackgroundTransparency = 0
understandBtn.ZIndex = 120
understandBtn.Parent = introCtr
local ubc = Instance.new("UICorner"); ubc.CornerRadius = UDim.new(0, 8); ubc.Parent = understandBtn
local ubs = Instance.new("UIStroke"); ubs.Color = C.accentHi; ubs.Thickness = 1; ubs.Transparency = 0; ubs.Parent = understandBtn
 
understandBtn.MouseEnter:Connect(function()
	TweenService:Create(understandBtn, TweenInfo.new(0.15), {BackgroundColor3 = C.accent}):Play()
end)
understandBtn.MouseLeave:Connect(function()
	TweenService:Create(understandBtn, TweenInfo.new(0.15), {BackgroundColor3 = C.accentLo}):Play()
end)
 
-- =========================================
--   MAIN FRAME  (hidden at start)
-- =========================================
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 420, 0, 560)
MainFrame.Position = UDim2.new(0.5,-210,0.5,-280)
MainFrame.BackgroundColor3 = C.bg
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Visible = false
MainFrame.Parent = SGui
 
local mainCorner = Instance.new("UICorner"); mainCorner.CornerRadius = UDim.new(0,14); mainCorner.Parent = MainFrame
local mainStroke = Instance.new("UIStroke"); mainStroke.Color = C.border; mainStroke.Thickness = 1; mainStroke.Parent = MainFrame
 
-- Glow pulse
task.spawn(function()
	while MainFrame.Parent do
		TweenService:Create(mainStroke, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Transparency=0.6}):Play()
		task.wait(2)
		TweenService:Create(mainStroke, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Transparency=0}):Play()
		task.wait(2)
	end
end)
 
-- Outer soft glow frame (decorative)
local outerGlow = Instance.new("Frame")
outerGlow.Size = UDim2.new(1,16,1,16)
outerGlow.Position = UDim2.new(0,-8,0,-8)
outerGlow.BackgroundColor3 = C.accentLo
outerGlow.BackgroundTransparency = 0.82
outerGlow.BorderSizePixel = 0
outerGlow.ZIndex = 0
outerGlow.Parent = MainFrame
local ogc = Instance.new("UICorner"); ogc.CornerRadius = UDim.new(0,20); ogc.Parent = outerGlow
 
-- =========================================
--   TITLE BAR
-- =========================================
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1,0,0,52)
TitleBar.BackgroundColor3 = C.surface
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame
 
local tbc = Instance.new("UICorner"); tbc.CornerRadius = UDim.new(0,14); tbc.Parent = TitleBar
local tbFix = Instance.new("Frame"); tbFix.Size = UDim2.new(1,0,0.5,0); tbFix.Position = UDim2.new(0,0,0.5,0); tbFix.BackgroundColor3 = C.surface; tbFix.BorderSizePixel = 0; tbFix.Parent = TitleBar
 
-- Accent underline
local accentLine = Instance.new("Frame")
accentLine.Size = UDim2.new(1,0,0,1)
accentLine.Position = UDim2.new(0,0,1,-1)
accentLine.BackgroundColor3 = C.accent
accentLine.BorderSizePixel = 0
accentLine.Parent = TitleBar
local alg = Instance.new("UIGradient")
alg.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.new(0,0,0)),
	ColorSequenceKeypoint.new(0.25, C.accent),
	ColorSequenceKeypoint.new(0.75, C.accent),
	ColorSequenceKeypoint.new(1, Color3.new(0,0,0)),
})
alg.Parent = accentLine
 
-- Logo dot
local logoDot = Instance.new("Frame"); logoDot.Size = UDim2.new(0,7,0,7); logoDot.Position = UDim2.new(0,14,0.5,-3)
logoDot.BackgroundColor3 = C.accent; logoDot.BorderSizePixel = 0; logoDot.Parent = TitleBar
local ldc = Instance.new("UICorner"); ldc.CornerRadius = UDim.new(1,0); ldc.Parent = logoDot
 
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(0,120,0,22)
TitleLabel.Position = UDim2.new(0,28,0,8)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "ETHEM HUB"
TitleLabel.TextColor3 = C.text
TitleLabel.TextSize = 15
TitleLabel.Font = FONT
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = TitleBar
 
local urlLabel = Instance.new("TextLabel")
urlLabel.Size = UDim2.new(0,200,0,14)
urlLabel.Position = UDim2.new(0,28,0,30)
urlLabel.BackgroundTransparency = 1
urlLabel.Text = "ethemhubs.netlify.app"
urlLabel.TextColor3 = C.textFade
urlLabel.TextSize = 10
urlLabel.Font = FONT
urlLabel.TextXAlignment = Enum.TextXAlignment.Left
urlLabel.Parent = TitleBar
 
-- Status indicator
local statusDot = Instance.new("Frame"); statusDot.Size = UDim2.new(0,7,0,7); statusDot.Position = UDim2.new(1,-120,0.5,-3)
statusDot.BackgroundColor3 = C.green; statusDot.BorderSizePixel = 0; statusDot.Parent = TitleBar
local sdc2 = Instance.new("UICorner"); sdc2.CornerRadius = UDim.new(1,0); sdc2.Parent = statusDot
 
-- Status dot pulse
task.spawn(function()
	while statusDot.Parent do
		TweenService:Create(statusDot, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {BackgroundTransparency=0.5}):Play()
		task.wait(1)
		TweenService:Create(statusDot, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {BackgroundTransparency=0}):Play()
		task.wait(1)
	end
end)
 
local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(0,60,0,16); statusLabel.Position = UDim2.new(1,-110,0.5,-8)
statusLabel.BackgroundTransparency = 1; statusLabel.Text = "Status"
statusLabel.TextColor3 = C.textDim; statusLabel.TextSize = 11; statusLabel.Font = FONT
statusLabel.TextXAlignment = Enum.TextXAlignment.Left; statusLabel.Parent = TitleBar
 
-- Minimize button
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0,28,0,28); CloseBtn.Position = UDim2.new(1,-40,0.5,-14)
CloseBtn.BackgroundColor3 = C.elevated; CloseBtn.Text = "âˆ’"; CloseBtn.TextColor3 = C.accent
CloseBtn.TextSize = 20; CloseBtn.Font = FONT; CloseBtn.BorderSizePixel = 0; CloseBtn.Parent = TitleBar
local closec = Instance.new("UICorner"); closec.CornerRadius = UDim.new(0,7); closec.Parent = CloseBtn
local closes = Instance.new("UIStroke"); closes.Color = C.borderDim; closes.Thickness = 1; closes.Parent = CloseBtn
CloseBtn.MouseEnter:Connect(function() TweenService:Create(CloseBtn,TweenInfo.new(0.12),{BackgroundColor3=C.accentLo}):Play() end)
CloseBtn.MouseLeave:Connect(function() TweenService:Create(CloseBtn,TweenInfo.new(0.12),{BackgroundColor3=C.elevated}):Play() end)
 
-- =========================================
--   STAR REOPEN BUTTON
-- =========================================
local StarBtn = Instance.new("TextButton")
StarBtn.Size = UDim2.new(0,50,0,50); StarBtn.Position = UDim2.new(0,20,0.5,-25)
StarBtn.BackgroundColor3 = C.surface; StarBtn.Text = "[E]"; StarBtn.TextColor3 = C.accent
StarBtn.TextSize = 14; StarBtn.Font = FONT; StarBtn.BorderSizePixel = 0
StarBtn.Visible = false; StarBtn.Active = true; StarBtn.ZIndex = 10; StarBtn.Parent = SGui
local starc = Instance.new("UICorner"); starc.CornerRadius = UDim.new(0,12); starc.Parent = StarBtn
local stars = Instance.new("UIStroke"); stars.Color = C.border; stars.Thickness = 1; stars.Parent = StarBtn
 
task.spawn(function()
	while StarBtn.Parent do
		if StarBtn.Visible then
			TweenService:Create(stars,TweenInfo.new(1,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{Transparency=0.7}):Play()
			task.wait(1)
			TweenService:Create(stars,TweenInfo.new(1,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{Transparency=0}):Play()
			task.wait(1)
		else task.wait(0.3) end
	end
end)
 
StarBtn.MouseEnter:Connect(function() TweenService:Create(StarBtn,TweenInfo.new(0.12),{BackgroundColor3=C.accentLo}):Play() end)
StarBtn.MouseLeave:Connect(function() TweenService:Create(StarBtn,TweenInfo.new(0.12),{BackgroundColor3=C.surface}):Play() end)
 
local starDrag=false; local starDragStart,starStartPos
StarBtn.InputBegan:Connect(function(i)
	if i.UserInputType==Enum.UserInputType.MouseButton1 then
		starDrag=false; starDragStart=i.Position; starStartPos=StarBtn.Position end end)
StarBtn.InputChanged:Connect(function(i)
	if i.UserInputType==Enum.UserInputType.MouseMovement and starDragStart then
		local d=i.Position-starDragStart
		if d.Magnitude>5 then starDrag=true
			StarBtn.Position=UDim2.new(starStartPos.X.Scale,starStartPos.X.Offset+d.X,starStartPos.Y.Scale,starStartPos.Y.Offset+d.Y) end end end)
StarBtn.InputEnded:Connect(function(i)
	if i.UserInputType==Enum.UserInputType.MouseButton1 then
		if not starDrag then
			StarBtn.Visible=false
			MainFrame.Size=UDim2.new(0,420,0,0); MainFrame.Position=UDim2.new(0.5,-210,0.5,-280); MainFrame.Visible=true
			TweenService:Create(MainFrame,TweenInfo.new(0.4,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=UDim2.new(0,420,0,560)}):Play()
		end
		starDrag=false; starDragStart=nil end end)
 
local function closeGUI()
	TweenService:Create(MainFrame,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{Size=UDim2.new(0,420,0,0)}):Play()
	task.delay(0.27,function() MainFrame.Visible=false; StarBtn.Visible=true end)
end
local function openGUI()
	StarBtn.Visible=false
	MainFrame.Size=UDim2.new(0,420,0,0); MainFrame.Visible=true
	TweenService:Create(MainFrame,TweenInfo.new(0.4,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=UDim2.new(0,420,0,560)}):Play()
end
CloseBtn.MouseButton1Click:Connect(closeGUI)
 
-- =========================================
--   SCROLL FRAME
-- =========================================
local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Size = UDim2.new(1,-20,1,-58); ScrollFrame.Position = UDim2.new(0,10,0,54)
ScrollFrame.BackgroundTransparency = 1; ScrollFrame.BorderSizePixel = 0
ScrollFrame.ScrollBarThickness = 2; ScrollFrame.ScrollBarImageColor3 = C.accent
ScrollFrame.CanvasSize = UDim2.new(0,0,0,0); ScrollFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
ScrollFrame.Parent = MainFrame
 
local UIList = Instance.new("UIListLayout"); UIList.Padding = UDim.new(0,5); UIList.Parent = ScrollFrame
local UIPad = Instance.new("UIPadding"); UIPad.PaddingBottom = UDim.new(0,10); UIPad.Parent = ScrollFrame
 
-- =========================================
--   DRAG MAIN FRAME
-- =========================================
local dragging,dragInput,dragStart,startPos
TitleBar.InputBegan:Connect(function(i)
	if i.UserInputType==Enum.UserInputType.MouseButton1 then
		dragging=true; dragStart=i.Position; startPos=MainFrame.Position
		i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then dragging=false end end) end end)
TitleBar.InputChanged:Connect(function(i)
	if i.UserInputType==Enum.UserInputType.MouseMovement then dragInput=i end end)
UserInputService.InputChanged:Connect(function(i)
	if i==dragInput and dragging then
		local d=i.Position-dragStart
		MainFrame.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y) end end)
 
-- =========================================
--   CURSOR SPARKLES (improved)
-- =========================================
local sparkHues = {0, 0.02, 0.95, 0.98}
local lastSparkle = 0
local function spawnSparkle(x,y)
	local s = Instance.new("Frame")
	local sz = math.random(2,6)
	s.Size = UDim2.new(0,sz,0,sz)
	s.Position = UDim2.new(0,x+math.random(-12,12),0,y+math.random(-12,12))
	local h = sparkHues[math.random(1,#sparkHues)]
	s.BackgroundColor3 = Color3.fromHSV(h, 0.9, math.random(70,100)/100)
	s.BorderSizePixel = 0; s.ZIndex = 200
	local sc = Instance.new("UICorner"); sc.CornerRadius = UDim.new(1,0); sc.Parent = s
	s.Parent = SGui
	local angle = math.random(0,360)
	local dist = math.random(20,45)
	local tx = x + math.cos(math.rad(angle))*dist
	local ty = y + math.sin(math.rad(angle))*dist
	TweenService:Create(s,TweenInfo.new(0.55,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
		Position=UDim2.new(0,tx,0,ty),
		BackgroundTransparency=1,
		Size=UDim2.new(0,1,0,1),
	}):Play()
	task.delay(0.55,function() s:Destroy() end)
 
	-- Trailing ember
	local e = Instance.new("Frame")
	e.Size = UDim2.new(0,2,0,2); e.Position = UDim2.new(0,x,0,y)
	e.BackgroundColor3 = C.accentHi; e.BorderSizePixel = 0; e.ZIndex = 199
	local ec = Instance.new("UICorner"); ec.CornerRadius = UDim.new(1,0); ec.Parent = e
	e.Parent = SGui
	TweenService:Create(e,TweenInfo.new(0.3,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
		BackgroundTransparency=1,
		Size=UDim2.new(0,0,0,0),
	}):Play()
	task.delay(0.3,function() e:Destroy() end)
end
MainFrame.MouseMoved:Connect(function(x,y)
	local now=tick()
	if now-lastSparkle>0.03 then
		lastSparkle=now
		for _=1,3 do spawnSparkle(x,y) end
	end
end)
 
-- =========================================
--   UI FACTORIES
-- =========================================
local function makeSection(parent, text)
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1,0,0,28)
	row.BackgroundTransparency = 1
	row.BorderSizePixel = 0
	row.Parent = parent
 
	local line = Instance.new("Frame")
	line.Size = UDim2.new(1,0,0,1)
	line.Position = UDim2.new(0,0,0.5,0)
	line.BackgroundColor3 = C.borderDim
	line.BorderSizePixel = 0
	line.Parent = row
 
	local badge = Instance.new("Frame")
	badge.Size = UDim2.new(0,0,0,20)
	badge.AutomaticSize = Enum.AutomaticSize.X
	badge.Position = UDim2.new(0,0,0.5,-10)
	badge.BackgroundColor3 = C.bg
	badge.BorderSizePixel = 0
	badge.Parent = row
 
	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(0,0,1,0)
	lbl.AutomaticSize = Enum.AutomaticSize.X
	lbl.BackgroundTransparency = 1
	lbl.Text = text
	lbl.TextColor3 = C.accent
	lbl.TextSize = 11
	lbl.Font = FONT
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.Parent = badge
 
	local dot = Instance.new("Frame")
	dot.Size = UDim2.new(0,4,0,4); dot.Position = UDim2.new(1,6,0.5,-2)
	dot.BackgroundColor3 = C.accent; dot.BorderSizePixel = 0; dot.Parent = badge
	local dc = Instance.new("UICorner"); dc.CornerRadius = UDim.new(1,0); dc.Parent = dot
 
	return row
end
 
local function makeToggle(label, parent)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1,0,0,40)
	btn.BackgroundColor3 = C.surface
	btn.BorderSizePixel = 0
	btn.Text = ""
	btn.Parent = parent
 
	local bc = Instance.new("UICorner"); bc.CornerRadius = UDim.new(0,8); bc.Parent = btn
	local bs = Instance.new("UIStroke"); bs.Color = C.borderDim; bs.Thickness = 1; bs.Parent = btn
 
	local accent = Instance.new("Frame")
	accent.Size = UDim2.new(0,2,0.5,0); accent.Position = UDim2.new(0,10,0.5,0)
	accent.AnchorPoint = Vector2.new(0,0.5); accent.BackgroundColor3 = C.textFade
	accent.BorderSizePixel = 0; accent.Parent = btn
	local ac = Instance.new("UICorner"); ac.CornerRadius = UDim.new(1,0); ac.Parent = accent
 
	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(0.75,0,1,0); lbl.Position = UDim2.new(0,22,0,0)
	lbl.BackgroundTransparency = 1; lbl.Text = label
	lbl.TextColor3 = C.textDim; lbl.TextSize = 14; lbl.Font = FONT
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.Parent = btn
 
	-- Toggle pill
	local pill = Instance.new("Frame")
	pill.Size = UDim2.new(0,34,0,18); pill.Position = UDim2.new(1,-46,0.5,-9)
	pill.BackgroundColor3 = C.elevated; pill.BorderSizePixel = 0; pill.Parent = btn
	local pilc = Instance.new("UICorner"); pilc.CornerRadius = UDim.new(1,0); pilc.Parent = pill
	local pills = Instance.new("UIStroke"); pills.Color = C.borderDim; pills.Thickness = 1; pills.Parent = pill
 
	local knob = Instance.new("Frame")
	knob.Size = UDim2.new(0,12,0,12); knob.Position = UDim2.new(0,3,0.5,-6)
	knob.BackgroundColor3 = C.textFade; knob.BorderSizePixel = 0; knob.Parent = pill
	local kc = Instance.new("UICorner"); kc.CornerRadius = UDim.new(1,0); kc.Parent = knob
 
	local enabled = false
	local function setVisual(on)
		if on then
			TweenService:Create(btn,TweenInfo.new(0.15),{BackgroundColor3=C.elevated}):Play()
			TweenService:Create(bs,TweenInfo.new(0.15),{Color=C.border}):Play()
			TweenService:Create(accent,TweenInfo.new(0.15),{BackgroundColor3=C.accent}):Play()
			TweenService:Create(lbl,TweenInfo.new(0.15),{TextColor3=C.text}):Play()
			TweenService:Create(pill,TweenInfo.new(0.15),{BackgroundColor3=C.accentLo}):Play()
			TweenService:Create(pills,TweenInfo.new(0.15),{Color=C.accent}):Play()
			TweenService:Create(knob,TweenInfo.new(0.2,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Position=UDim2.new(0,19,0.5,-6),BackgroundColor3=C.accentHi}):Play()
		else
			TweenService:Create(btn,TweenInfo.new(0.15),{BackgroundColor3=C.surface}):Play()
			TweenService:Create(bs,TweenInfo.new(0.15),{Color=C.borderDim}):Play()
			TweenService:Create(accent,TweenInfo.new(0.15),{BackgroundColor3=C.textFade}):Play()
			TweenService:Create(lbl,TweenInfo.new(0.15),{TextColor3=C.textDim}):Play()
			TweenService:Create(pill,TweenInfo.new(0.15),{BackgroundColor3=C.elevated}):Play()
			TweenService:Create(pills,TweenInfo.new(0.15),{Color=C.borderDim}):Play()
			TweenService:Create(knob,TweenInfo.new(0.2,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Position=UDim2.new(0,3,0.5,-6),BackgroundColor3=C.textFade}):Play()
		end
	end
 
	btn.MouseEnter:Connect(function() if not enabled then TweenService:Create(btn,TweenInfo.new(0.12),{BackgroundColor3=C.elevated}):Play() end end)
	btn.MouseLeave:Connect(function() if not enabled then TweenService:Create(btn,TweenInfo.new(0.12),{BackgroundColor3=C.surface}):Play() end end)
 
	return btn, function() return enabled end, function(v) enabled=v; setVisual(v) end
end
 
local function makeClickBtn(label, parent)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1,0,0,36)
	btn.BackgroundColor3 = C.accentLo
	btn.Text = label
	btn.TextColor3 = C.text
	btn.TextSize = 12
	btn.Font = FONT
	btn.BorderSizePixel = 0
	btn.Parent = parent
	local bc = Instance.new("UICorner"); bc.CornerRadius = UDim.new(0,8); bc.Parent = btn
	local bs = Instance.new("UIStroke"); bs.Color = C.border; bs.Thickness = 1; bs.Parent = btn
	btn.MouseEnter:Connect(function() TweenService:Create(btn,TweenInfo.new(0.12),{BackgroundColor3=C.accent}):Play() end)
	btn.MouseLeave:Connect(function() TweenService:Create(btn,TweenInfo.new(0.12),{BackgroundColor3=C.accentLo}):Play() end)
	return btn
end
 
local function makeStepper(parent, label, default, minV, maxV, step)
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(1,0,0,40); frame.BackgroundColor3 = C.surface
	frame.BorderSizePixel = 0; frame.Parent = parent
	local fc = Instance.new("UICorner"); fc.CornerRadius = UDim.new(0,8); fc.Parent = frame
	local fs = Instance.new("UIStroke"); fs.Color = C.borderDim; fs.Thickness = 1; fs.Parent = frame
 
	local acnt = Instance.new("Frame"); acnt.Size = UDim2.new(0,2,0.5,0); acnt.Position = UDim2.new(0,10,0.5,0)
	acnt.AnchorPoint = Vector2.new(0,0.5); acnt.BackgroundColor3 = C.accent; acnt.BorderSizePixel = 0; acnt.Parent = frame
	local acc = Instance.new("UICorner"); acc.CornerRadius = UDim.new(1,0); acc.Parent = acnt
 
	local lbl = Instance.new("TextLabel"); lbl.Size = UDim2.new(0.5,0,1,0); lbl.Position = UDim2.new(0,22,0,0)
	lbl.BackgroundTransparency = 1; lbl.Text = label.."  "..default
	lbl.TextColor3 = C.textDim; lbl.TextSize = 12; lbl.Font = FONT
	lbl.TextXAlignment = Enum.TextXAlignment.Left; lbl.Parent = frame
 
	local function makeStepBtn(sym, xOff)
		local b = Instance.new("TextButton")
		b.Size = UDim2.new(0,26,0,22); b.Position = UDim2.new(1,xOff,0.5,-11)
		b.BackgroundColor3 = C.elevated; b.Text = sym; b.TextColor3 = C.accent
		b.TextSize = 16; b.Font = FONT; b.BorderSizePixel = 0; b.Parent = frame
		local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0,6); c.Parent = b
		local s = Instance.new("UIStroke"); s.Color = C.borderDim; s.Thickness = 1; s.Parent = b
		b.MouseEnter:Connect(function() TweenService:Create(b,TweenInfo.new(0.1),{BackgroundColor3=C.accentLo}):Play() end)
		b.MouseLeave:Connect(function() TweenService:Create(b,TweenInfo.new(0.1),{BackgroundColor3=C.elevated}):Play() end)
		return b
	end
 
	local minus = makeStepBtn("âˆ’",-60)
	local plus  = makeStepBtn("+",-28)
	local value = default
	minus.MouseButton1Click:Connect(function() value=math.max(minV,value-step); lbl.Text=label.."  "..value end)
	plus.MouseButton1Click:Connect(function()  value=math.min(maxV,value+step); lbl.Text=label.."  "..value end)
	return frame, function() return value end
end
 
local function makeTextInput(parent, placeholder)
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(1,0,0,40); frame.BackgroundColor3 = C.surface
	frame.BorderSizePixel = 0; frame.Parent = parent
	local fc = Instance.new("UICorner"); fc.CornerRadius = UDim.new(0,8); fc.Parent = frame
	local fs = Instance.new("UIStroke"); fs.Color = C.borderDim; fs.Thickness = 1; fs.Parent = frame
 
	local acnt = Instance.new("Frame"); acnt.Size = UDim2.new(0,2,0.5,0); acnt.Position = UDim2.new(0,10,0.5,0)
	acnt.AnchorPoint = Vector2.new(0,0.5); acnt.BackgroundColor3 = C.accent; acnt.BorderSizePixel = 0; acnt.Parent = frame
	local acc = Instance.new("UICorner"); acc.CornerRadius = UDim.new(1,0); acc.Parent = acnt
 
	local input = Instance.new("TextBox")
	input.Size = UDim2.new(1,-80,0,26); input.Position = UDim2.new(0,22,0.5,-13)
	input.BackgroundColor3 = C.elevated; input.BorderSizePixel = 0
	input.Text = ""; input.PlaceholderText = placeholder
	input.PlaceholderColor3 = C.textFade; input.TextColor3 = C.text
	input.TextSize = 12; input.Font = FONT; input.ClearTextOnFocus = false; input.Parent = frame
	local ic = Instance.new("UICorner"); ic.CornerRadius = UDim.new(0,6); ic.Parent = input
	local is = Instance.new("UIStroke"); is.Color = C.borderDim; is.Thickness = 1; is.Parent = input
 
	local goBtn = Instance.new("TextButton")
	goBtn.Size = UDim2.new(0,48,0,26); goBtn.Position = UDim2.new(1,-56,0.5,-13)
	goBtn.BackgroundColor3 = C.accentLo; goBtn.Text = "GO"; goBtn.TextColor3 = C.text
	goBtn.TextSize = 11; goBtn.Font = FONT; goBtn.BorderSizePixel = 0; goBtn.Parent = frame
	local gc = Instance.new("UICorner"); gc.CornerRadius = UDim.new(0,6); gc.Parent = goBtn
	local gs = Instance.new("UIStroke"); gs.Color = C.border; gs.Thickness = 1; gs.Parent = goBtn
	goBtn.MouseEnter:Connect(function() TweenService:Create(goBtn,TweenInfo.new(0.1),{BackgroundColor3=C.accent}):Play() end)
	goBtn.MouseLeave:Connect(function() TweenService:Create(goBtn,TweenInfo.new(0.1),{BackgroundColor3=C.accentLo}):Play() end)
 
	return frame, input, goBtn
end
 
-- =========================================
--   FEATURE STATES
-- =========================================
local flyEnabled,noclipEnabled,espEnabled,godEnabled,aimbotEnabled = false,false,false,false,false
local lowGravEnabled,highGravEnabled,viewEnabled = false,false,false
local flyBV,flyBG
local espFolder = Instance.new("Folder"); espFolder.Name="ESPFolder"; espFolder.Parent=Workspace
local espConns = {}
local safePlatform = nil
 
-- =========================================
--   SECTION: PLAYER
-- =========================================
makeSection(ScrollFrame,"PLAYER")
 
-- Fly
local flyBtn,flyGet,flySet = makeToggle("FLY",ScrollFrame)
flyBtn.MouseButton1Click:Connect(function()
	flyEnabled=not flyEnabled; flySet(flyEnabled)
	if flyEnabled then
		character=player.Character
		local hrp=character and character:FindFirstChild("HumanoidRootPart")
		if hrp then
			flyBV=Instance.new("BodyVelocity"); flyBV.MaxForce=Vector3.new(100000,100000,100000); flyBV.Parent=hrp
			flyBG=Instance.new("BodyGyro"); flyBG.MaxTorque=Vector3.new(100000,100000,100000); flyBG.P=10000; flyBG.Parent=hrp
		end
	else
		if flyBV then flyBV:Destroy() end
		if flyBG then flyBG:Destroy() end
	end
end)
RunService.RenderStepped:Connect(function()
	if flyEnabled then
		character=player.Character
		local hrp=character and character:FindFirstChild("HumanoidRootPart")
		if hrp and flyBV and flyBG then
			local cf=camera.CFrame; local dir=Vector3.new(0,0,0)
			if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir+=cf.LookVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir-=cf.LookVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir-=cf.RightVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir+=cf.RightVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir+=Vector3.new(0,1,0) end
			if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then dir-=Vector3.new(0,1,0) end
			flyBV.Velocity=dir*55; flyBG.CFrame=cf
		end
	end
end)
 
-- Noclip
local noclipBtn,_,noclipSet = makeToggle("NOCLIP",ScrollFrame)
noclipBtn.MouseButton1Click:Connect(function()
	noclipEnabled=not noclipEnabled; noclipSet(noclipEnabled)
	if not noclipEnabled then
		character=player.Character
		if character then for _,v in ipairs(character:GetDescendants()) do if v:IsA("BasePart") then v.CanCollide=true end end end
	end
end)
RunService.Stepped:Connect(function()
	if noclipEnabled then
		character=player.Character
		if character then for _,v in ipairs(character:GetDescendants()) do if v:IsA("BasePart") then v.CanCollide=false end end end
	end
end)
 
-- Speed
local _,speedGet = makeStepper(ScrollFrame,"SPEED",16,1,300,4)
local speedApply = makeClickBtn("APPLY SPEED",ScrollFrame)
speedApply.MouseButton1Click:Connect(function()
	character=player.Character
	local hum=character and character:FindFirstChildOfClass("Humanoid")
	if hum then hum.WalkSpeed=speedGet() end
end)
 
-- Jump
local _,jumpGet = makeStepper(ScrollFrame,"JUMP POWER",50,0,500,10)
local jumpApply = makeClickBtn("APPLY JUMP POWER",ScrollFrame)
jumpApply.MouseButton1Click:Connect(function()
	character=player.Character
	local hum=character and character:FindFirstChildOfClass("Humanoid")
	if hum then hum.JumpPower=jumpGet() end
end)
 
-- Low Gravity
local lowGravBtn,_,lowGravSet = makeToggle("LOW GRAVITY",ScrollFrame)
lowGravBtn.MouseButton1Click:Connect(function()
	lowGravEnabled=not lowGravEnabled; lowGravSet(lowGravEnabled)
	if lowGravEnabled then
		highGravEnabled=false; highGravSet(false)
		Workspace.Gravity=20
	else
		Workspace.Gravity=196.2
	end
end)
 
-- High Gravity (defined after so lowGravBtn can ref highGravSet)
local highGravBtn,_,highGravSet = makeToggle("HIGH GRAVITY",ScrollFrame)
highGravBtn.MouseButton1Click:Connect(function()
	highGravEnabled=not highGravEnabled; highGravSet(highGravEnabled)
	if highGravEnabled then
		lowGravEnabled=false; lowGravSet(false)
		Workspace.Gravity=600
	else
		Workspace.Gravity=196.2
	end
end)
 
-- View Player
local viewFrame,viewInput,viewGo = makeTextInput(ScrollFrame,"View player username...")
viewGo.MouseButton1Click:Connect(function()
	local target=Players:FindFirstChild(viewInput.Text)
	if target and target.Character then
		local hrp=target.Character:FindFirstChild("HumanoidRootPart")
		if hrp then
			viewEnabled=true
			camera.CameraType=Enum.CameraType.Scriptable
		end
	end
end)
-- Stop viewing when field cleared
viewInput:GetPropertyChangedSignal("Text"):Connect(function()
	if viewInput.Text=="" and viewEnabled then
		viewEnabled=false
		camera.CameraType=Enum.CameraType.Custom
	end
end)
RunService.RenderStepped:Connect(function()
	if viewEnabled then
		local target=Players:FindFirstChild(viewInput.Text)
		if target and target.Character then
			local hrp=target.Character:FindFirstChild("HumanoidRootPart")
			if hrp then
				camera.CFrame=CFrame.new(hrp.Position+Vector3.new(0,4,-8),hrp.Position)
			end
		else
			viewEnabled=false; camera.CameraType=Enum.CameraType.Custom
		end
	end
end)
 
-- =========================================
--   SECTION: COMBAT
-- =========================================
makeSection(ScrollFrame,"COMBAT")
 
-- Hitbox Expander
local _,hitboxGet = makeStepper(ScrollFrame,"HITBOX",4,1,30,1)
local hitApply = makeClickBtn("APPLY HITBOX",ScrollFrame)
hitApply.MouseButton1Click:Connect(function()
	character=player.Character
	local hrp=character and character:FindFirstChild("HumanoidRootPart")
	if hrp then
		local s=hitboxGet()
		hrp.Size=Vector3.new(s,s,s)
		-- Invisible damage box that registers hits
		local hb=Instance.new("Part")
		hb.Name="EthemHitbox"; hb.Size=Vector3.new(s,s,s)
		hb.Transparency=0.85; hb.BrickColor=BrickColor.new("Bright red")
		hb.CanCollide=false; hb.Anchored=false; hb.Parent=Workspace
		local weld=Instance.new("WeldConstraint"); weld.Part0=hrp; weld.Part1=hb; weld.Parent=hb
		hb.Touched:Connect(function(hit)
			local otherChar=hit.Parent
			local otherHum=otherChar and otherChar:FindFirstChildOfClass("Humanoid")
			local otherP=Players:GetPlayerFromCharacter(otherChar)
			if otherHum and otherP and otherP~=player then
				otherHum:TakeDamage(10)
			end
		end)
	end
end)
 
-- Godmode
local godBtn,_,godSet = makeToggle("GODMODE",ScrollFrame)
godBtn.MouseButton1Click:Connect(function()
	godEnabled=not godEnabled; godSet(godEnabled)
	character=player.Character
	local hum=character and character:FindFirstChildOfClass("Humanoid")
	if hum then hum.MaxHealth=godEnabled and math.huge or 100; if godEnabled then hum.Health=math.huge end end
end)
RunService.Heartbeat:Connect(function()
	if godEnabled then
		character=player.Character
		local hum=character and character:FindFirstChildOfClass("Humanoid")
		if hum and hum.Health<hum.MaxHealth then hum.Health=hum.MaxHealth end
	end
end)
 
-- Aimbot
local aimbotBtn,_,aimbotSet = makeToggle("AIMBOT",ScrollFrame)
 
local aimbotWidget = Instance.new("Frame")
aimbotWidget.Size=UDim2.new(0,130,0,52); aimbotWidget.Position=UDim2.new(0,24,0.5,0)
aimbotWidget.BackgroundColor3=C.surface; aimbotWidget.BorderSizePixel=0
aimbotWidget.Visible=false; aimbotWidget.Active=true; aimbotWidget.Parent=SGui
local awc=Instance.new("UICorner"); awc.CornerRadius=UDim.new(0,10); awc.Parent=aimbotWidget
local awS=Instance.new("UIStroke"); awS.Color=C.border; awS.Thickness=1; awS.Parent=aimbotWidget
local awDot=Instance.new("Frame"); awDot.Size=UDim2.new(0,6,0,6); awDot.Position=UDim2.new(0,12,0.5,-3)
awDot.BackgroundColor3=C.accent; awDot.BorderSizePixel=0; awDot.Parent=aimbotWidget
local awdc=Instance.new("UICorner"); awdc.CornerRadius=UDim.new(1,0); awdc.Parent=awDot
local awL=Instance.new("TextLabel"); awL.Size=UDim2.new(1,-24,0.55,0); awL.Position=UDim2.new(0,26,0,4)
awL.BackgroundTransparency=1; awL.Text="AIMBOT"; awL.TextColor3=C.text; awL.TextSize=12; awL.Font=FONT
awL.TextXAlignment=Enum.TextXAlignment.Left; awL.Parent=aimbotWidget
local awSub=Instance.new("TextLabel"); awSub.Size=UDim2.new(1,-24,0.45,0); awSub.Position=UDim2.new(0,26,0.55,-2)
awSub.BackgroundTransparency=1; awSub.Text="by ethem"; awSub.TextColor3=C.textFade; awSub.TextSize=9; awSub.Font=FONT
awSub.TextXAlignment=Enum.TextXAlignment.Left; awSub.Parent=aimbotWidget
 
task.spawn(function() while true do
	TweenService:Create(awS,TweenInfo.new(1.5,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{Transparency=0.7}):Play(); task.wait(1.5)
	TweenService:Create(awS,TweenInfo.new(1.5,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{Transparency=0}):Play(); task.wait(1.5)
end end)
 
local awDrag=false; local awDS,awSP
aimbotWidget.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then awDrag=true; awDS=i.Position; awSP=aimbotWidget.Position; i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then awDrag=false end end) end end)
aimbotWidget.InputChanged:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseMovement and awDrag then local d=i.Position-awDS; aimbotWidget.Position=UDim2.new(awSP.X.Scale,awSP.X.Offset+d.X,awSP.Y.Scale,awSP.Y.Offset+d.Y) end end)
 
local function getNearestPlayer()
	local nearest,dist=nil,math.huge
	local myHRP=player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if not myHRP then return nil end
	for _,p in ipairs(Players:GetPlayers()) do
		if p~=player and p.Character then
			local hrp=p.Character:FindFirstChild("HumanoidRootPart")
			if hrp then local d=(hrp.Position-myHRP.Position).Magnitude; if d<dist then dist=d; nearest=p end end
		end
	end
	return nearest
end
 
aimbotBtn.MouseButton1Click:Connect(function()
	aimbotEnabled=not aimbotEnabled; aimbotSet(aimbotEnabled); aimbotWidget.Visible=aimbotEnabled
end)
RunService.RenderStepped:Connect(function()
	if aimbotEnabled then
		local t=getNearestPlayer()
		if t and t.Character then
			local hrp=t.Character:FindFirstChild("HumanoidRootPart")
			if hrp then camera.CFrame=CFrame.new(camera.CFrame.Position,hrp.Position) end
		end
	end
end)
 
-- ESP
local espBtn,_,espSet = makeToggle("ESP",ScrollFrame)
local function clearESP() for _,v in ipairs(espFolder:GetChildren()) do v:Destroy() end end
local function createESP(tgt)
	local tChar=tgt.Character; if not tChar then return end
	local hrp=tChar:FindFirstChild("HumanoidRootPart"); if not hrp then return end
	local hum=tChar:FindFirstChildOfClass("Humanoid")
 
	local bb=Instance.new("BillboardGui"); bb.Name=tgt.Name.."_ESP"; bb.Adornee=hrp
	bb.Size=UDim2.new(0,140,0,200); bb.AlwaysOnTop=true; bb.StudsOffset=Vector3.new(0,3,0); bb.Parent=espFolder
 
	-- Box
	local box=Instance.new("Frame"); box.Size=UDim2.new(1,0,0.7,0); box.Position=UDim2.new(0,0,0.3,0)
	box.BackgroundTransparency=1; box.BorderSizePixel=0; box.Parent=bb
	local bStroke=Instance.new("UIStroke"); bStroke.Color=C.accent; bStroke.Thickness=1.5; bStroke.Parent=box
 
	-- Name
	local nl=Instance.new("TextLabel"); nl.Size=UDim2.new(1,0,0,16); nl.Position=UDim2.new(0,0,0,0)
	nl.BackgroundTransparency=1; nl.Text=tgt.Name; nl.TextColor3=C.text; nl.TextSize=11; nl.Font=FONT; nl.Parent=bb
 
	-- Health bar bg
	local hbg=Instance.new("Frame"); hbg.Size=UDim2.new(1,0,0,4); hbg.Position=UDim2.new(0,0,0,18)
	hbg.BackgroundColor3=C.elevated; hbg.BorderSizePixel=0; hbg.Parent=bb
	local hbgc=Instance.new("UICorner"); hbgc.CornerRadius=UDim.new(1,0); hbgc.Parent=hbg
 
	local hbar=Instance.new("Frame"); hbar.Size=UDim2.new(1,0,1,0); hbar.BackgroundColor3=C.green; hbar.BorderSizePixel=0; hbar.Parent=hbg
	local hbarc=Instance.new("UICorner"); hbarc.CornerRadius=UDim.new(1,0); hbarc.Parent=hbar
 
	local hpLbl=Instance.new("TextLabel"); hpLbl.Size=UDim2.new(1,0,0,12); hpLbl.Position=UDim2.new(0,0,0,23)
	hpLbl.BackgroundTransparency=1; hpLbl.TextColor3=C.textDim; hpLbl.TextSize=9; hpLbl.Font=FONT; hpLbl.Parent=bb
 
	-- Skeleton (accurate limb lines)
	local function skelLine(parent, xs,ys,xp,yp, clr)
		local f=Instance.new("Frame"); f.BorderSizePixel=0; f.BackgroundColor3=clr or C.accentHi
		f.Size=UDim2.new(xs,0,ys,0); f.Position=UDim2.new(xp,0,yp,0); f.Parent=parent
		return f
	end
	-- Head
	local head=Instance.new("Frame"); head.Size=UDim2.new(0,10,0,10); head.Position=UDim2.new(0.5,-5,0.3,-5)
	head.BackgroundColor3=C.accentHi; head.BorderSizePixel=0; head.Parent=bb
	local hc=Instance.new("UICorner"); hc.CornerRadius=UDim.new(1,0); hc.Parent=head
	-- Spine
	skelLine(bb, 0,0.22, 0.5,0.35)
	-- Shoulders
	skelLine(bb, 0.3,0,0.2,0.38)
	skelLine(bb, 0.3,0,0.5,0.38)
	-- Left arm
	skelLine(bb, 0,0.12, 0.2,0.38)
	-- Right arm
	skelLine(bb, 0,0.12, 0.8,0.38)
	-- Hips
	skelLine(bb, 0.3,0,0.2,0.57)
	skelLine(bb, 0.3,0,0.5,0.57)
	-- Left leg
	skelLine(bb, 0,0.2, 0.2,0.57)
	-- Right leg
	skelLine(bb, 0,0.2, 0.8,0.57)
 
	-- Update health live
	task.spawn(function()
		while bb.Parent do
			if hum then
				local pct = math.clamp(hum.Health/hum.MaxHealth, 0, 1)
				hbar.Size = UDim2.new(pct, 0, 1, 0)
				hbar.BackgroundColor3 = Color3.fromRGB(
					math.floor((1-pct)*220), math.floor(pct*200), 50)
				hpLbl.Text = math.floor(hum.Health).."/"..math.floor(hum.MaxHealth).." HP"
			end
			task.wait(0.15)
		end
	end)
end
 
espBtn.MouseButton1Click:Connect(function()
	espEnabled=not espEnabled; espSet(espEnabled)
	if espEnabled then
		for _,p in ipairs(Players:GetPlayers()) do if p~=player then createESP(p) end end
		table.insert(espConns, Players.PlayerAdded:Connect(function(p) if p~=player then createESP(p) end end))
		table.insert(espConns, Players.PlayerRemoving:Connect(function(p) local e=espFolder:FindFirstChild(p.Name.."_ESP"); if e then e:Destroy() end end))
	else clearESP(); for _,c in ipairs(espConns) do c:Disconnect() end; espConns={} end
end)
 
-- Safe Place
local safePlaceBtn = makeClickBtn("CREATE SAFE PLACE",ScrollFrame)
local tpSafeBtn = makeClickBtn("TELEPORT TO SAFE PLACE",ScrollFrame)
 
safePlaceBtn.MouseButton1Click:Connect(function()
	if safePlatform then safePlatform:Destroy() end
	local plat=Instance.new("Part")
	plat.Name="EthemSafePlatform"
	plat.Size=Vector3.new(40,2,40)
	plat.Position=Vector3.new(0, 800, 0)
	plat.Anchored=true
	plat.CanCollide=true
	plat.Transparency=0.6
	plat.BrickColor=BrickColor.new("Dark red")
	plat.Material=Enum.Material.SmoothPlastic
	plat.CastShadow=false
	plat.Parent=Workspace
	safePlatform=plat
 
	-- Invisible walls so others fall off
	local function wall(sz, pos)
		local w=Instance.new("Part"); w.Size=sz; w.Position=pos; w.Anchored=true
		w.CanCollide=true; w.Transparency=1; w.Parent=plat
	end
	wall(Vector3.new(40,20,1), Vector3.new(0,810,20))
	wall(Vector3.new(40,20,1), Vector3.new(0,810,-20))
	wall(Vector3.new(1,20,40), Vector3.new(20,810,0))
	wall(Vector3.new(1,20,40), Vector3.new(-20,810,0))
 
	safePlaceBtn.Text = "SAFE PLACE CREATED"
end)
 
tpSafeBtn.MouseButton1Click:Connect(function()
	if not safePlatform then return end
	character=player.Character
	local hrp=character and character:FindFirstChild("HumanoidRootPart")
	if hrp then hrp.CFrame=CFrame.new(safePlatform.Position+Vector3.new(0,5,0)) end
end)
 
-- =========================================
--   SECTION: TELEPORT
-- =========================================
makeSection(ScrollFrame,"TELEPORT")
 
-- Teleport Tool
local teleToolBtn = makeClickBtn("GET TELEPORT TOOL",ScrollFrame)
teleToolBtn.MouseButton1Click:Connect(function()
	local old=player.Backpack:FindFirstChild("TeleportTool") or (player.Character and player.Character:FindFirstChild("TeleportTool"))
	if old then old:Destroy() end
	local tool=Instance.new("Tool"); tool.Name="TeleportTool"; tool.RequiresHandle=false; tool.ToolTip="Click anywhere to teleport"
	tool.Activated:Connect(function()
		local mouse = player:GetMouse()
		local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		if hrp and mouse.Target then
			hrp.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 3.5, 0))
		end
	end)
	tool.Parent=player.Backpack
	teleToolBtn.Text="TOOL ADDED"
end)
 
-- Teleport to username
local _,tpInput,tpGo = makeTextInput(ScrollFrame,"Username to teleport to...")
tpGo.MouseButton1Click:Connect(function()
	local target=Players:FindFirstChild(tpInput.Text)
	if target and target.Character then
		local hrp=target.Character:FindFirstChild("HumanoidRootPart")
		local myHRP=player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		if hrp and myHRP then myHRP.CFrame=hrp.CFrame+Vector3.new(3,0,0) end
	end
end)
 
-- =========================================
--   SECTION: NATURE
-- =========================================
makeSection(ScrollFrame,"NATURE")
 
local nightBtn = makeClickBtn("NIGHT",ScrollFrame)
nightBtn.MouseButton1Click:Connect(function()
	Lighting.TimeOfDay = "00:00:00"
	Lighting.Brightness = 0.5
	Lighting.Ambient = Color3.fromRGB(30,10,30)
	Lighting.OutdoorAmbient = Color3.fromRGB(20,5,20)
	Lighting.FogColor = Color3.fromRGB(5,0,15)
	Lighting.FogEnd = 400
end)
 
local morningBtn = makeClickBtn("MORNING",ScrollFrame)
morningBtn.MouseButton1Click:Connect(function()
	Lighting.TimeOfDay = "07:00:00"
	Lighting.Brightness = 2
	Lighting.Ambient = Color3.fromRGB(180,170,160)
	Lighting.OutdoorAmbient = Color3.fromRGB(160,145,130)
	Lighting.FogEnd = 100000
end)
 
local afternoonBtn = makeClickBtn("SUNSET",ScrollFrame)
afternoonBtn.MouseButton1Click:Connect(function()
	Lighting.TimeOfDay = "18:30:00"
	Lighting.Brightness = 1.5
	Lighting.Ambient = Color3.fromRGB(210,130,80)
	Lighting.OutdoorAmbient = Color3.fromRGB(220,110,60)
	Lighting.FogColor = Color3.fromRGB(200,100,50)
	Lighting.FogEnd = 800
end)
 
-- =========================================
--   SECTION: PREMIUM
-- =========================================
makeSection(ScrollFrame,"PREMIUM")
 
local premFrame = Instance.new("Frame")
premFrame.Size = UDim2.new(1,0,0,80); premFrame.BackgroundColor3 = C.surface
premFrame.BorderSizePixel = 0; premFrame.Parent = ScrollFrame
local pfc = Instance.new("UICorner"); pfc.CornerRadius = UDim.new(0,10); pfc.Parent = premFrame
local pfs = Instance.new("UIStroke"); pfs.Color = C.border; pfs.Thickness = 1; pfs.Parent = premFrame
 
local premAccent = Instance.new("Frame"); premAccent.Size = UDim2.new(0,2,0.5,0); premAccent.Position = UDim2.new(0,10,0.5,0)
premAccent.AnchorPoint = Vector2.new(0,0.5); premAccent.BackgroundColor3 = C.accent; premAccent.BorderSizePixel = 0; premAccent.Parent = premFrame
local pac = Instance.new("UICorner"); pac.CornerRadius = UDim.new(1,0); pac.Parent = premAccent
 
local premLbl = Instance.new("TextLabel"); premLbl.Size = UDim2.new(1,-24,0,24); premLbl.Position = UDim2.new(0,22,0,10)
premLbl.BackgroundTransparency = 1; premLbl.Text = "GET PREMIUM  -  $9.99"
premLbl.TextColor3 = C.text; premlbl.TextSize = 14; premLbl.Font = FONT
premLbl.TextXAlignment = Enum.TextXAlignment.Left; premLbl.Parent = premFrame
 
local premSub = Instance.new("TextLabel"); premSub.Size = UDim2.new(1,-24,0,32); premSub.Position = UDim2.new(0,22,0,34)
premSub.BackgroundTransparency = 1; premSub.Text = "Add ethemethemethemethem\non Discord for info"
premSub.TextColor3 = C.textDim; premSub.TextSize = 11; premSub.Font = FONT
premSub.TextXAlignment = Enum.TextXAlignment.Left; premSub.TextWrapped = true; premSub.Parent = premFrame
 
-- =========================================
--   RIGHT SHIFT TOGGLE
-- =========================================
UserInputService.InputBegan:Connect(function(i,gpe)
	if gpe then return end
	if i.KeyCode==Enum.KeyCode.RightShift then
		if MainFrame.Visible then closeGUI() else openGUI() end
	end
end)
 
-- =========================================
--   INTRO ANIMATION -> WAIT FOR CLICK
-- =========================================
task.spawn(function()
	-- Short wait for GUI to load
	task.wait(0.5)
 
	-- Expand the accent line across
	TweenService:Create(introLine, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {
		Size = UDim2.new(1, -40, 0, 1),
		Position = UDim2.new(0, 20, 0, 10),
	}):Play()
	task.wait(0.4)
 
	-- Fade in title
	TweenService:Create(introTitle, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {TextTransparency = 0}):Play()
	task.wait(0.25)
 
	-- Fade in subtitle
	TweenService:Create(introSub, TweenInfo.new(0.4, Enum.EasingStyle.Quint), {TextTransparency = 0}):Play()
	task.wait(0.2)
 
	-- Fade in url
	TweenService:Create(introUrl, TweenInfo.new(0.4, Enum.EasingStyle.Quint), {TextTransparency = 0}):Play()
 
	-- Button is already fully visible â€” just pulse it so user knows to click
	task.wait(0.3)
	TweenService:Create(understandBtn, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {BackgroundColor3 = C.accentHi}):Play()
	task.wait(0.5)
	TweenService:Create(understandBtn, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {BackgroundColor3 = C.accentLo}):Play()
 
	-- Wait for the user to click
	understandBtn.MouseButton1Click:Wait()
 
	-- Slide the whole intro up and away
	TweenService:Create(blackBg, TweenInfo.new(0.7, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
		Position = UDim2.new(0, 0, -1, 0)
	}):Play()
	task.wait(0.75)
	introGui:Destroy()
 
	-- Pop main GUI in with bounce
	MainFrame.Size = UDim2.new(0, 420, 0, 0)
	MainFrame.Position = UDim2.new(0.5, -210, 0.5, -280)
	MainFrame.Visible = true
	TweenService:Create(MainFrame, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Size = UDim2.new(0, 420, 0, 560)
	}):Play()
end)
 
print("Ethem Hub loaded. RightShift to toggle.")