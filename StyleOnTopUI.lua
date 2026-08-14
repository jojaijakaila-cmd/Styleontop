local CoreGui = game:GetService("CoreGui")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "StyleOnTopUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

-- แถบแท็บด้านขวา สีแดง
local TabFrame = Instance.new("Frame")
TabFrame.Size = UDim2.new(0, 120, 0, 250)
TabFrame.Position = UDim2.new(1, -130, 0.5, -125)
TabFrame.BackgroundColor3 = Color3.fromRGB(20, 0, 0) -- พื้นหลังแดงเข้ม
TabFrame.BorderSizePixel = 0
TabFrame.Parent = ScreenGui
Instance.new("UICorner", TabFrame).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.Text = "Style On Top"
title.TextColor3 = Color3.fromRGB(255, 0, 0) -- แดง
title.Font = Enum.Font.GothamBold
title.TextSize = 15
title.BackgroundTransparency = 1
title.Parent = TabFrame

local tabs = {"Farm Op", "Stats", "Calculate", "Kill", "Gift"}
for i, name in ipairs(tabs) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -10, 0, 38)
    btn.Position = UDim2.new(0, 5, 0, 30 + (i - 1) * 42)
    btn.Text = name
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 14
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.BackgroundColor3 = Color3.fromRGB(255, 0, 0) -- ปุ่มแดง
    btn.Parent = TabFrame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
end

-- กล่องข้อมูลด้านล่าง สีดำขอบแดง
local InfoFrame = Instance.new("Frame")
InfoFrame.Size = UDim2.new(0, 520, 0, 200)
InfoFrame.Position = UDim2.new(0, 10, 1, -210)
InfoFrame.BackgroundColor3 = Color3.fromRGB(10, 0, 0)
InfoFrame.BackgroundTransparency = 0.2
InfoFrame.BorderSizePixel = 0
InfoFrame.Parent = ScreenGui
Instance.new("UICorner", InfoFrame).CornerRadius = UDim.new(0, 12)

local stroke = Instance.new("UIStroke", InfoFrame)
stroke.Color = Color3.fromRGB(255, 0, 0) -- ขอบแดง
stroke.Thickness = 2

local InfoText = Instance.new("TextLabel")
InfoText.Size = UDim2.new(1, -10, 1, -10)
InfoText.Position = UDim2.new(0, 5, 0, 5)
InfoText.Text = "Style On Top v1.0\n[Mode: TEST]\nกด Farm Op เพื่อโหลดสคริปต์"
InfoText.Font = Enum.Font.Code
InfoText.TextSize = 14
InfoText.TextColor3 = Color3.fromRGB(255, 0, 0) -- ตัวหนังสือแดง
InfoText.TextXAlignment = Enum.TextXAlignment.Left
InfoText.TextYAlignment = Enum.TextYAlignment.Top
InfoText.BackgroundTransparency = 1
InfoText.Parent = InfoFrame

-- ปุ่มย่อขยาย สีแดง
local Toggle = Instance.new("TextButton")
Toggle.Size = UDim2.new(0, 20, 0, 200)
Toggle.Position = UDim2.new(1, -140, 0.5, -100)
Toggle.Text = "<"
Toggle.Font = Enum.Font.GothamBold
Toggle.TextSize = 20
Toggle.TextColor3 = Color3.fromRGB(255, 0, 0)
Toggle.BackgroundColor3 = Color3.fromRGB(20, 0, 0)
Toggle.Parent = ScreenGui
Instance.new("UICorner", Toggle).CornerRadius = UDim.new(0, 8)

local open = true
Toggle.MouseButton1Click:Connect(function()
    open = not open
    InfoFrame.Visible = open
    TabFrame.Visible = open
    Toggle.Text = open and "<" or ">"
end)

-- ปุ่มโหลด (Farm Op)
TabFrame:GetChildren()[2].MouseButton1Click:Connect(function()
    InfoText.Text = "กำลังโหลด Silence Hub..."
    local base = "https://raw.githubusercontent.com/silencedevs/SilenceScripts/main/"
    local code = game:HttpGet(base.."Games/"..game.GameId..".luau") or game:HttpGet(base.."Universal/Universal.luau")
    loadstring(code)()
end)
