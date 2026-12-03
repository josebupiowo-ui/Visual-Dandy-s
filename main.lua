-- ==========================================
-- DW. XX (Ghost Menu - Visual Safe)
-- ==========================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Lighting = game:GetService("Lighting")

task.wait(3)

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DW_Menu_Mobile"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 40, 0, 40)
ToggleBtn.Position = UDim2.new(0, 20, 0, 100)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
ToggleBtn.Text = "M"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextSize = 20
ToggleBtn.Parent = ScreenGui
local ToggleCorner = Instance.new("UICorner"); ToggleCorner.CornerRadius = UDim.new(0, 8); ToggleCorner.Parent = ToggleBtn

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 350, 0, 220)
MainFrame.Position = UDim2.new(0.5, -175, 0.5, -110)
MainFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true 
MainFrame.Parent = ScreenGui
MainFrame.Visible = false
local MainCorner = Instance.new("UICorner"); MainCorner.CornerRadius = UDim.new(0, 12); MainCorner.Parent = MainFrame

ToggleBtn.MouseButton1Click:Connect(function() MainFrame.Visible = not MainFrame.Visible end)

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 70, 1, 0)
Sidebar.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = MainFrame
local SidebarCorner = Instance.new("UICorner"); SidebarCorner.CornerRadius = UDim.new(0, 12); SidebarCorner.Parent = Sidebar

local ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(1, -70, 1, 0)
ContentArea.Position = UDim2.new(0, 70, 0, 0)
ContentArea.BackgroundTransparency = 1
ContentArea.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -20, 0, 40)
Title.Position = UDim2.new(0, 10, 0, 10)
Title.BackgroundTransparency = 1
Title.Text = "DW. XX"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 20
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = ContentArea

local Line = Instance.new("Frame")
Line.Size = UDim2.new(1, -20, 0, 2)
Line.Position = UDim2.new(0, 10, 0, 50)
Line.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
Line.BorderSizePixel = 0
Line.Parent = ContentArea

-- Pestañas
local Tab1 = Instance.new("Frame"); Tab1.Size = UDim2.new(1, -20, 1, -60); Tab1.Position = UDim2.new(0, 10, 0, 60); Tab1.BackgroundTransparency = 1; Tab1.Parent = ContentArea; Tab1.Visible = true
local Tab2 = Instance.new("Frame"); Tab2.Size = UDim2.new(1, -20, 1, -60); Tab2.Position = UDim2.new(0, 10, 0, 60); Tab2.BackgroundTransparency = 1; Tab2.Parent = ContentArea; Tab2.Visible = false
local Tab3 = Instance.new("Frame"); Tab3.Size = UDim2.new(1, -20, 1, -60); Tab3.Position = UDim2.new(0, 10, 0, 60); Tab3.BackgroundTransparency = 1; Tab3.Parent = ContentArea; Tab3.Visible = false

local function createTabBtn(text, posY, tab)
    local btn = Instance.new("TextButton"); btn.Size = UDim2.new(0.8, 0, 0, 40); btn.Position = UDim2.new(0.1, 0, 0, posY)
    btn.BackgroundColor3 = Color3.fromRGB(55, 55, 55); btn.Text = text; btn.TextColor3 = Color3.fromRGB(255, 255, 255); btn.Font = Enum.Font.GothamSemibold; btn.TextSize = 14; btn.Parent = Sidebar
    local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 6); c.Parent = btn
    btn.MouseButton1Click:Connect(function() Tab1.Visible = false; Tab2.Visible = false; Tab3.Visible = false; tab.Visible = true end)
end
createTabBtn("1", 20, Tab1); createTabBtn("2", 70, Tab2); createTabBtn("3", 120, Tab3)

-- ==========================================
-- FUNCIONES (Solo visual - 100% seguro)
-- ==========================================
local espActive = false
local espObjects = {}

local function toggleESP()
    espActive = not espActive
    if not espActive then
        for _, v in pairs(espObjects) do if v then v:Destroy() end end
        espObjects = {}
    else
        task.spawn(function()
            while espActive do
                task.wait(1)
                for _, p in pairs(Players:GetPlayers()) do
                    if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                        local hrp = p.Character.HumanoidRootPart
                        if not hrp:FindFirstChild("ESPBox") then
                            local box = Instance.new("BoxHandleAdornment")
                            box.Name = "ESPBox"
                            box.Size = hrp.Size + Vector3.new(1,1,1)
                            box.Adornee = hrp
                            box.AlwaysOnTop = true
                            box.ZIndex = 5
                            box.Transparency = 0.5
                            box.Color3 = Color3.fromRGB(255, 0, 0) -- Rojo para todos
                            box.Parent = hrp
                            table.insert(espObjects, box)
                        end
                    end
                end
            end
        end)
    end
end

local function toggleFullbright()
    if Lighting.Brightness == 2 then
        Lighting.Brightness = 1
        Lighting.ClockTime = 14
        Lighting.FogEnd = 1000
    else
        Lighting.Brightness = 2
        Lighting.ClockTime = 12
        Lighting.FogEnd = 100000
        Lighting.GlobalShadows = false
    end
end

-- Botones
local function createFuncBtn(parent, text, posY, func)
    local btn = Instance.new("TextButton"); btn.Size = UDim2.new(1, 0, 0, 35); btn.Position = UDim2.new(0, 0, 0, posY)
    btn.BackgroundColor3 = Color3.fromRGB(60, 60, 60); btn.Text = text; btn.TextColor3 = Color3.fromRGB(255, 255, 255); btn.Font = Enum.Font.GothamSemibold; btn.TextSize = 14; btn.Parent = parent
    local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 6); c.Parent = btn
    btn.MouseButton1Click:Connect(func)
end

createFuncBtn(Tab1, "ESP Players", 10, toggleESP)
createFuncBtn(Tab2, "Fullbright", 10, toggleFullbright)
createFuncBtn(Tab3, "Coming Soon", 10, function() end)

print("DW. XX Visual Menu Loaded")
