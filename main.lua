-- [[ QOTI HUB V15 | THE PERFECT EDITION - حقوق قوطي ]] --

local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "QotiHub_V15_Final"

local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local root = char:WaitForChild("HumanoidRootPart")
local hum = char:WaitForChild("Humanoid")
local camera = workspace.CurrentCamera
local mouse = player:GetMouse()

-- متغيرات التحكم
local noclip = false
local infJump = false
local aimAssist = false
local flySpeed = 70
local flying = false

-- الإطار الرئيسي
local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 520, 0, 500)
Main.Position = UDim2.new(0.5, -260, 0.5, -250)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
Main.Active = true
Main.Draggable = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 15)
local StrokeMain = Instance.new("UIStroke", Main)
StrokeMain.Color = Color3.fromRGB(0, 255, 150) -- لون أخضر نيون فخم
StrokeMain.Thickness = 2

-- زر قوطي الصغير
local MiniBtn = Instance.new("TextButton", ScreenGui)
MiniBtn.Size = UDim2.new(0, 60, 0, 60); MiniBtn.Position = UDim2.new(0.02, 0, 0.5, 0)
MiniBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25); MiniBtn.Text = "قوطي"
MiniBtn.TextColor3 = Color3.fromRGB(0, 255, 150); MiniBtn.Visible = false
Instance.new("UICorner", MiniBtn).CornerRadius = UDim.new(1, 0)
Instance.new("UIStroke", MiniBtn).Color = Color3.fromRGB(0, 255, 150)

-- العنوان
local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1, 0, 0, 50); Title.Text = "QOTI HUB V15 | الإصدار المتكامل"
Title.TextColor3 = Color3.fromRGB(255, 255, 255); Title.Font = Enum.Font.GothamBold; Title.TextSize = 18; Title.BackgroundTransparency = 1

-- زر الإخفاء
local Close = Instance.new("TextButton", Main)
Close.Size = UDim2.new(0, 35, 0, 35); Close.Position = UDim2.new(1, -45, 0, 10); Close.Text = "—"
Close.TextColor3 = Color3.fromRGB(255, 255, 255); Close.BackgroundTransparency = 1
Close.MouseButton1Click:Connect(function() Main.Visible = false MiniBtn.Visible = true end)
MiniBtn.MouseButton1Click:Connect(function() Main.Visible = true MiniBtn.Visible = false end)

-- حاوية الميزات
local Scroll = Instance.new("ScrollingFrame", Main)
Scroll.Size = UDim2.new(1, -20, 1, -70); Scroll.Position = UDim2.new(0, 10, 0, 60)
Scroll.BackgroundTransparency = 1; Scroll.CanvasSize = UDim2.new(0, 0, 0, 1400); Scroll.ScrollBarThickness = 2
local List = Instance.new("UIListLayout", Scroll); List.Padding = UDim.new(0, 10)

function createSection(name)
    local L = Instance.new("TextLabel", Scroll)
    L.Size = UDim2.new(1, 0, 0, 35); L.Text = "── " .. name .. " ──"; L.TextColor3 = Color3.fromRGB(0, 255, 150); L.Font = Enum.Font.GothamBold; L.BackgroundTransparency = 1
end

function addToggle(text, callback)
    local B = Instance.new("TextButton", Scroll)
    B.Size = UDim2.new(1, -10, 0, 45); B.BackgroundColor3 = Color3.fromRGB(30, 30, 30); B.Text = " " .. text
    B.TextColor3 = Color3.fromRGB(255, 255, 255); B.Font = Enum.Font.Gotham; B.TextSize = 14; B.TextXAlignment = Enum.TextXAlignment.Left
    Instance.new("UICorner", B)
    local state = false
    B.MouseButton1Click:Connect(function()
        state = not state
        B.BackgroundColor3 = state and Color3.fromRGB(0, 255, 150) or Color3.fromRGB(30, 30, 30)
        B.TextColor3 = state and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(255, 255, 255)
        callback(state)
    end)
end

function addInput(placeholder, callback)
    local I = Instance.new("TextBox", Scroll)
    I.Size = UDim2.new(1, -10, 0, 40); I.BackgroundColor3 = Color3.fromRGB(40, 40, 40); I.PlaceholderText = placeholder
    I.Text = ""; I.TextColor3 = Color3.fromRGB(255, 255, 255); I.Font = Enum.Font.Gotham; Instance.new("UICorner", I)
    I.FocusLost:Connect(function(enterPressed) if enterPressed then callback(I.Text) end end)
end

-- --- [ الميزات ] ---

createSection("المراقبة والتحول")
addInput("اسم اللاعب (أول حرفين) للمراقبة", function(txt)
    for _, p in pairs(game.Players:GetPlayers()) do
        if string.sub(p.Name:lower(), 1, #txt) == txt:lower() then
            camera.CameraSubject = p.Character.Humanoid; break
        end
    end
end)
addToggle("إيقاف المراقبة", function(v) if v then camera.CameraSubject = hum end end)

addInput("اسم اللاعب لنسخ السكن", function(txt)
    for _, p in pairs(game.Players:GetPlayers()) do
        if string.sub(p.Name:lower(), 1, #txt) == txt:lower() then
            for _, v in pairs(char:GetChildren()) do if v:IsA("Shirt") or v:IsA("Pants") or v:IsA("Accessory") then v:Destroy() end end
            for _, v in pairs(p.Character:GetChildren()) do if v:IsA("Shirt") or v:IsA("Pants") or v:IsA("Accessory") then v:Clone().Parent = char end end
            break
        end
    end
end)

createSection("القتال والحماية")
addToggle("خلود (God Mode)", function(v)
    _G.God = v
    task.spawn(function()
        while _G.God do
            hum.Health = 100
            if hum.Health == 0 then player:LoadCharacter() end -- إعادة تشغيل سريعة إذا مات
            task.wait(0.1)
        end
    end)
end)

addToggle("مساعد تصويب (Aim Assist)", function(v)
    aimAssist = v
    task.spawn(function()
        while aimAssist do
            local target = nil; local dist = math.huge
            for _, p in pairs(game.Players:GetPlayers()) do
                if p ~= player and p.Character and p.Character:FindFirstChild("Head") then
                    local mag = (root.Position - p.Character.Head.Position).Magnitude
                    if mag < dist then target = p.Character.Head; dist = mag end
                end
            end
            if target then camera.CFrame = CFrame.new(camera.CFrame.Position, target.Position) end
            task.wait()
        end
    end)
end)

createSection("الحركة والترول")
addToggle("طيران احترافي (Fly)", function(v)
    flying = v
    if v then
        local bv = Instance.new("BodyVelocity", root); bv.MaxForce = Vector3.new(1e6, 1e6, 1e6)
        task.spawn(function()
            while flying do
                bv.Velocity = camera.CFrame.LookVector * flySpeed
                task.wait()
            end
            bv:Destroy()
        end)
    end
end)

addToggle("تطير اللاعبين (Fling)", function(v)
    _G.Fling = v
    if v then
        local bva = Instance.new("BodyAngularVelocity", root)
        bva.AngularVelocity = Vector3.new(0, 99999, 0); bva.MaxTorque = Vector3.new(0, math.huge, 0)
        task.spawn(function() while _G.Fling do task.wait() end bva:Destroy() end)
    end
end)

addToggle("اختراق الجدران (Noclip)", function(v) noclip = v end)
addToggle("قفز لا نهائي (Inf Jump)", function(v) infJump = v end)

-- نظام التشغيل الخلفي
game:GetService("RunService").Stepped:Connect(function()
    if noclip and char then
        for _, p in pairs(char:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = false end end
    end
end)

game:GetService("UserInputService").JumpRequest:Connect(function()
    if infJump then hum:ChangeState("Jumping") end
end)

-- إعادة ربط الشخصية عند الموت
player.CharacterAdded:Connect(function(nc)
    char = nc; hum = nc:WaitForChild("Humanoid"); root = nc:WaitForChild("HumanoidRootPart")
end)

print("QOTI HUB V15: كل المميزات تعمل الآن بانسجام!")
