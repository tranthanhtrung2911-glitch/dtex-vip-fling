-- SCRIPT DTEX FLING VIP - TÂN TRANG GIAO DIỆN + NÚT ANTI FLING + FIXED FLING CỌ SÁT
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DTEX_FlingGui_V3"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- Hàm kéo UI mượt mà
local function makeDraggable(gui)
	local dragging, dragInput, dragStart, startPos
	local function update(input)
		local delta = input.Position - dragStart
		gui.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end
	gui.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true; dragStart = input.Position; startPos = gui.Position
			input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
		end
	end)
	gui.InputChanged:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end end)
	UserInputService.InputChanged:Connect(function(input) if input == dragInput and dragging then update(input) end end)
end

-- 1. NÚT MỞ MENU GỐC
local MenuButton = Instance.new("TextButton", ScreenGui)
MenuButton.Size = UDim2.fromScale(0.14, 0.05)
MenuButton.Position = UDim2.new(0.02, 0, 0.22, 0)
MenuButton.BackgroundColor3 = Color3.fromRGB(35, 15, 15)
MenuButton.Text = "Mở Fling"
MenuButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MenuButton.Font = Enum.Font.GothamBold
MenuButton.TextSize = 14
Instance.new("UICorner", MenuButton).CornerRadius = UDim.new(0, 10)
local BtnStroke = Instance.new("UIStroke", MenuButton)
BtnStroke.Color = Color3.fromRGB(255, 60, 60)
BtnStroke.Thickness = 1.8
makeDraggable(MenuButton)

-- 2. KHUNG CHÍNH (Đã tăng kích thước để chứa thêm nút mới)
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.fromScale(0.3, 0.48)
MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 12, 12)
MainFrame.Visible = false
MainFrame.ClipsDescendants = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 16)
local MainStroke = Instance.new("UIStroke", MainFrame)
MainStroke.Color = Color3.fromRGB(255, 50, 50)
MainStroke.Thickness = 2.5
makeDraggable(MainFrame)

local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.fromScale(1, 0.18)
Title.BackgroundTransparency = 1
Title.Text = "DTEX FLING VIP"
Title.TextColor3 = Color3.fromRGB(255, 60, 60)
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 22

local Line = Instance.new("Frame", MainFrame)
Line.Size = UDim2.new(0.8, 0, 0, 2)
Line.Position = UDim2.new(0.1, 0, 0.18, 0)
Line.BackgroundColor3 = Color3.fromRGB(80, 30, 30)

local Content = Instance.new("Frame", MainFrame)
Content.Size = UDim2.fromScale(0.86, 0.75)
Content.Position = UDim2.fromScale(0.07, 0.22)
Content.BackgroundTransparency = 1
local ListLayout = Instance.new("UIListLayout", Content)
ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
ListLayout.Padding = UDim.new(0, 14)

-------------------------------------------------------------------------------
-- NÚT KÍCH HOẠT FLING CỌ SÁT
-------------------------------------------------------------------------------
local ToggleRow = Instance.new("Frame", Content)
ToggleRow.Size = UDim2.fromScale(1, 0.2)
ToggleRow.BackgroundTransparency = 1

local ToggleLabel = Instance.new("TextLabel", ToggleRow)
ToggleLabel.Size = UDim2.fromScale(0.6, 1)
ToggleLabel.BackgroundTransparency = 1
ToggleLabel.Text = "Kích Hoạt Fling"
ToggleLabel.TextColor3 = Color3.fromRGB(235, 235, 235)
ToggleLabel.Font = Enum.Font.GothamMedium
ToggleLabel.TextSize = 14
ToggleLabel.TextXAlignment = Enum.TextXAlignment.Left

local ToggleBtn = Instance.new("TextButton", ToggleRow)
ToggleBtn.Size = UDim2.fromScale(0.35, 0.9)
ToggleBtn.Position = UDim2.fromScale(0.65, 0.05)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
ToggleBtn.Text = "OFF"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.Font = Enum.Font.GothamBlack
ToggleBtn.TextSize = 13
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 8)
local TglStroke = Instance.new("UIStroke", ToggleBtn)
TglStroke.Color = Color3.fromRGB(255, 60, 60)

-------------------------------------------------------------------------------
-- NÚT KÍCH HOẠT ANTI-FLING (MỚI THÊM)
-------------------------------------------------------------------------------
local AntiRow = Instance.new("Frame", Content)
AntiRow.Size = UDim2.fromScale(1, 0.2)
AntiRow.BackgroundTransparency = 1

local AntiLabel = Instance.new("TextLabel", AntiRow)
AntiLabel.Size = UDim2.fromScale(0.6, 1)
AntiLabel.BackgroundTransparency = 1
AntiLabel.Text = "Chống Fling (Anti)"
AntiLabel.TextColor3 = Color3.fromRGB(235, 235, 235)
AntiLabel.Font = Enum.Font.GothamMedium
AntiLabel.TextSize = 14
AntiLabel.TextXAlignment = Enum.TextXAlignment.Left

local AntiBtn = Instance.new("TextButton", AntiRow)
AntiBtn.Size = UDim2.fromScale(0.35, 0.9)
AntiBtn.Position = UDim2.fromScale(0.65, 0.05)
AntiBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
AntiBtn.Text = "OFF"
AntiBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AntiBtn.Font = Enum.Font.GothamBlack
AntiBtn.TextSize = 13
Instance.new("UICorner", AntiBtn).CornerRadius = UDim.new(0, 8)
local AntiStroke = Instance.new("UIStroke", AntiBtn)
AntiStroke.Color = Color3.fromRGB(255, 60, 60)

-------------------------------------------------------------------------------
-- THANH KÉO THANH LỰC POWER
-------------------------------------------------------------------------------
local SliderRow = Instance.new("Frame", Content)
SliderRow.Size = UDim2.fromScale(1, 0.35)
SliderRow.BackgroundTransparency = 1
local SliderLabel = Instance.new("TextLabel", SliderRow)
SliderLabel.Size = UDim2.fromScale(1, 0.4)
SliderLabel.BackgroundTransparency = 1
SliderLabel.Text = "Fling Power: 25000"
SliderLabel.TextColor3 = Color3.fromRGB(255, 140, 140)
SliderLabel.Font = Enum.Font.GothamBold
SliderLabel.TextSize = 12
SliderLabel.TextXAlignment = Enum.TextXAlignment.Left
local SliderTrack = Instance.new("Frame", SliderRow)
SliderTrack.Size = UDim2.fromScale(1, 0.22)
SliderTrack.Position = UDim2.fromScale(0, 0.55)
SliderTrack.BackgroundColor3 = Color3.fromRGB(45, 25, 25)
Instance.new("UICorner", SliderTrack).CornerRadius = UDim.new(1, 0)
local SliderFill = Instance.new("Frame", SliderTrack)
SliderFill.Size = UDim2.fromScale(0.55, 1)
SliderFill.BackgroundColor3 = Color3.fromRGB(255, 55, 55)
Instance.new("UICorner", SliderFill).CornerRadius = UDim.new(1, 0)
local SliderButton = Instance.new("TextButton", SliderTrack)
SliderButton.Size = UDim2.fromOffset(16, 16)
SliderButton.Position = UDim2.new(0.55, -8, 0.5, -8)
SliderButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
SliderButton.Text = ""
Instance.new("UICorner", SliderButton).CornerRadius = UDim.new(1, 0)

local minPower, maxPower, currentPower = 5000, 100000, 25000
local function updateSlider(input)
	local percent = math.clamp((input.Position.X - SliderTrack.AbsolutePosition.X) / SliderTrack.AbsoluteSize.X, 0, 1)
	SliderFill.Size = UDim2.fromScale(percent, 1)
	SliderButton.Position = UDim2.new(percent, -8, 0.5, -8)
	currentPower = math.floor(minPower + (percent * (maxPower - minPower)))
	SliderLabel.Text = "Fling Power: " .. currentPower
end
local isSliding = false
SliderButton.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then isSliding = true end
end)
UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then isSliding = false end
end)
UserInputService.InputChanged:Connect(function(input)
	if isSliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then updateSlider(input) end
end)

-------------------------------------------------------------------------------
-- CORE LOGIC 1: SILENT FLING CỌ XÁT THỰC SỰ VĂNG (MÀN HÌNH KHÔNG XOAY)
-------------------------------------------------------------------------------
local flingActive = false
local flingConnection = nil

local function startFling()
	flingConnection = RunService.RenderStepped:Connect(function()
		if not flingActive then return end
		local char = LocalPlayer.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		
		if root and hum then
			-- Ép góc quay CFrame của mắt nhìn bản thân đứng thẳng hoàn toàn (Fix lỗi nghiêng ảnh)
			local currentCFrame = root.CFrame
			local x, y, z = currentCFrame:ToEulerAnglesYXZ()
			root.CFrame = CFrame.new(currentCFrame.Position) * CFrame.fromEulerAnglesYXZ(0, y, 0)
			
			-- Tắt va chạm để cọ sát sâu xuyên qua tim đối thủ, phá nát kết cấu hitbox
			for _, part in pairs(char:GetChildren()) do
				if part:IsA("BasePart") then
					part.CanCollide = false
				end
			end
			
			-- Gán tốc độ xoay siêu lớn vào chính RootPart (Server đồng bộ lực văng cực mạnh)
			root.AssemblyAngularVelocity = Vector3.new(0, currentPower, 0)
			
			-- Tạo một xung lực tịnh tiến nhẹ để tăng độ nhạy khi chạm cọ xát
			local oldVelo = root.AssemblyLinearVelocity
			root.AssemblyLinearVelocity = Vector3.new(oldVelo.X, 0, oldVelo.Z) + Vector3.new(0, 2, 0)
			hum.PlatformStand = false
		end
	end)
end

local function stopFling()
	if flingConnection then flingConnection:Disconnect(); flingConnection = nil end
	local char = LocalPlayer.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if root then
		root.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
		root.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
	end
	if char then
		for _, part in pairs(char:GetChildren()) do
			if part:IsA("BasePart") then part.CanCollide = true end
		end
	end
end

ToggleBtn.MouseButton1Click:Connect(function()
	flingActive = not flingActive
	if flingActive then
		TweenService:Create(ToggleBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(45, 160, 45)}):Play()
		ToggleBtn.Text = "BẬT"
		startFling()
	else
		TweenService:Create(ToggleBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(180, 40, 40)}):Play()
		ToggleBtn.Text = "TẮT"
		stopFling()
	end
end)

-------------------------------------------------------------------------------
-- CORE LOGIC 2: CHỐNG BỊ NGƯỜI KHÁC FLING (ANTI-FLING KHÔNG BAO GIỜ BAY)
-------------------------------------------------------------------------------
local antiFlingActive = false
local antiConnection = nil

local function startAntiFling()
	antiConnection = RunService.Heartbeat:Connect(function()
		if not antiFlingActive then return end
		local char = LocalPlayer.Character
		if char then
			for _, part in pairs(char:GetChildren()) do
				if part:IsA("BasePart") then
					part.CanCollide = false -- Tắt va chạm để đối thủ đi xuyên qua, không truyền được lực đẩy
					-- Triệt tiêu mọi xung lực bên ngoài tác động vào cơ thể ông liên tục
					part.AssemblyLinearVelocity = Vector3.new(0, part.AssemblyLinearVelocity.Y, 0)
					part.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
				end
			end
		end
	end)
end

local function stopAntiFling()
	if antiConnection then antiConnection:Disconnect(); antiConnection = nil end
	local char = LocalPlayer.Character
	if char and not flingActive then
		for _, part in pairs(char:GetChildren()) do
			if part:IsA("BasePart") then part.CanCollide = true end
		end
	end
end

AntiBtn.MouseButton1Click:Connect(function()
	antiFlingActive = not antiFlingActive
	if antiFlingActive then
		TweenService:Create(AntiBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(45, 160, 45)}):Play()
		AntiBtn.Text = "BẬT"
		startAntiFling()
	else
		TweenService:Create(AntiBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(180, 40, 40)}):Play()
		AntiBtn.Text = "TẮT"
		stopAntiFling()
	end
end)

-- ANIMATION ĐÓNG MỞ GUI
local isOpen = false
MenuButton.MouseButton1Click:Connect(function()
	isOpen = not isOpen
	if isOpen then
		MenuButton.Text = "Ẩn Fling"; MainFrame.Visible = true; MainFrame.Size = UDim2.fromScale(0, 0); MainFrame.BackgroundTransparency = 1
		TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.fromScale(0.3, 0.48), BackgroundTransparency = 0}):Play()
	else
		MenuButton.Text = "Mở Fling"
		local closeTween = TweenService:Create(MainFrame, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Size = UDim2.fromScale(0, 0), BackgroundTransparency = 1})
		closeTween:Play()
		closeTween.Completed:Connect(function() if not isOpen then MainFrame.Visible = false end end)
	end
end)
