local a = game:GetService("Players")
local b = game:GetService("RunService")
local c = game:GetService("UserInputService")
local d = workspace.CurrentCamera
local e = a.LocalPlayer

if not e then return end

local f = false
local g = 5000
local h = {}

local i = Instance.new("ScreenGui")
i.Name = "RKH"
i.ResetOnSpawn = false
i.Parent = e:WaitForChild("PlayerGui")

local j = Instance.new("Frame")
j.Size = UDim2.new(0, 280, 0, 190)
j.Position = UDim2.new(0.5, -140, 0.25, 0)
j.BackgroundColor3 = Color3.fromRGB(20,20,20)
j.Parent = i
Instance.new("UICorner", j).CornerRadius = UDim.new(0,10)

local k = Instance.new("TextLabel")
k.Size = UDim2.new(1,0,0,40)
k.BackgroundTransparency = 1
k.Text = "Rivals Keyhook"
k.TextColor3 = Color3.fromRGB(0,255,120)
k.TextScaled = true
k.Font = Enum.Font.GothamBold
k.Parent = j

local l = Instance.new("TextButton")
l.Size = UDim2.new(0.85,0,0,55)
l.Position = UDim2.new(0.075,0,0.32,0)
l.BackgroundColor3 = Color3.fromRGB(200,0,0)
l.Text = "OFF"
l.TextColor3 = Color3.fromRGB(255,255,255)
l.TextScaled = true
l.Font = Enum.Font.GothamSemibold
l.Parent = j
Instance.new("UICorner", l).CornerRadius = UDim.new(0,8)

local m = Instance.new("TextLabel")
m.Size = UDim2.new(1,0,0,35)
m.Position = UDim2.new(0,0,0.72,0)
m.BackgroundTransparency = 1
m.Text = "Wallbang ON | Range 5000"
m.TextColor3 = Color3.fromRGB(180,180,180)
m.TextScaled = true
m.Font = Enum.Font.Gotham
m.Parent = j

local function n()
    if f then
        l.BackgroundColor3 = Color3.fromRGB(0,200,0)
        l.Text = "ON (발사시)"
    else
        l.BackgroundColor3 = Color3.fromRGB(200,0,0)
        l.Text = "OFF"
    end
end

l.MouseButton1Click:Connect(function()
    f = not f
    n()
end)

-- 드래그
local o, p, q
j.InputBegan:Connect(function(r)
    if r.UserInputType == Enum.UserInputType.MouseButton1 or r.UserInputType == Enum.UserInputType.Touch then
        o = true
        p = r.Position
        q = j.Position
    end
end)

j.InputEnded:Connect(function(r)
    if r.UserInputType == Enum.UserInputType.MouseButton1 or r.UserInputType == Enum.UserInputType.Touch then
        o = false
    end
end)

j.InputChanged:Connect(function(r)
    if o and (r.UserInputType == Enum.UserInputType.MouseMovement or r.UserInputType == Enum.UserInputType.Touch) then
        local s = r.Position - p
        j.Position = UDim2.new(q.X.Scale, q.X.Offset + s.X, q.Y.Scale, q.Y.Offset + s.Y)
    end
end)

local function t()
    local u = nil
    local v = math.huge
    local w = d.CFrame.Position
    local x = e.Team
    
    for _, y in ipairs(a:GetPlayers()) do
        if y ~= e and y.Character and y.Team ~= x then
            local z = y.Character:FindFirstChild("HumanoidRootPart")
            if z then
                local aa = (z.Position - w).Magnitude
                if aa < v and aa < g then
                    u = z
                    v = aa
                end
            end
        end
    end
    return u
end

local ab = nil

table.insert(h, b.Heartbeat:Connect(function()
    if not f then ab = nil return end
    ab = t()
end))

local function ac()
    if not ab then return end
    local ad = ab.Position + Vector3.new(0,2.8,0)
    local ae = d.CFrame
    d.CFrame = CFrame.lookAt(ae.Position, ad)
    task.delay(0.016, function()
        if d.CFrame.Position == ae.Position then
            d.CFrame = ae
        end
    end)
end

c.InputBegan:Connect(function(af, ag)
    if ag or not f then return end
    if af.UserInputType == Enum.UserInputType.MouseButton1 or af.KeyCode == Enum.KeyCode.ButtonR2 then
        ac()
    end
end)

-- Namecall Hook
pcall(function()
    local ah = getrawmetatable(game)
    setreadonly(ah, false)
    local ai = ah.__namecall
    ah.__namecall = newcclosure(function(aj, ...)
        local ak = {...}
        local al = getnamecallmethod()
        
        if f and al == "FireServer" then
            local am = tostring(aj.Name):lower()
            if am:find("bullet") or am:find("shoot") or am:find("fire") then
                if ab and ak[1] and typeof(ak[1]) == "Vector3" then
                    ak[1] = ak[1] + Vector3.new(math.random(-0.4,0.4), math.random(-0.2,0.2), 0)
                end
            end
        end
        return ai(aj, unpack(ak))
    end)
    setreadonly(ah, true)
end)

print("✅ Rivals Keyhook 로드됨")
n()
