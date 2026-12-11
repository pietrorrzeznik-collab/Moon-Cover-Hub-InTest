local P = game:GetService("Players")
local R = game:GetService("RunService")
local H = game:GetService("HttpService")
local T = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local LP = P.LocalPlayer
repeat task.wait() until game:IsLoaded()
repeat task.wait() until LP
local ScriptAtivo = true
local function obterMapa() for _id, obj in ipairs(workspace:GetChildren()) do if obj:FindFirstChild("CoinContainer") and obj:FindFirstChild("Spawns") then return obj end end
return nil end

local function acharMurderer() for _id, p in ipairs(P:GetPlayers()) do if p.Backpack:FindFirstChild("Knife") or (p.Character and p.Character:FindFirstChild("Knife")) then return p end end
return nil end

local function acharSheriff() for _id, p in ipairs(P:GetPlayers()) do if p.Backpack:FindFirstChild("Gun") or (p.Character and p.Character:FindFirstChild("Gun")) then return p end end
return nil end

local ConexoesGlobais = {}
local EspAtivo = false
local SpeedHackAtivo = false
local CoinFarmAtivo = false
local WalkSpeedInjetado = 16
local JumpPowerInjetado = 50
local AutoCollectGun = false
local AutoFlingMurd = false
local AutoFlingSher = false
local AutoKillAura = false
local FlingEmExecucao = false
local playerData = {}
local currentAba = "Auto"
local Paginas = {}
local BotoesAbas = {}
local tweenAtual = nil
local function TrackConnection(conn) table.insert(ConexoesGlobais, conn) return conn end
local function StopFling() if LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then LP.Character.HumanoidRootPart.AssemblyLinearVelocity = Vector3.zero
LP.Character.HumanoidRootPart.AssemblyAngularVelocity = Vector3.zero
local oldVel = LP.Character.HumanoidRootPart:FindFirstChild("EpixVel")
local oldGyro = LP.Character.HumanoidRootPart:FindFirstChild("EpixGyro")
if oldVel then oldVel:Destroy() end
if oldGyro then oldGyro:Destroy() end end end
local parentUI = LP:WaitForChild("PlayerGui")

local SG = Instance.new("ScreenGui")
SG.Name = "MoonblanketGui_Protected"
SG.ResetOnSpawn = false
pcall(function() if syn and syn.protect_gui then syn.protect_gui(SG) end end)


SG.Parent = parentUI
local MainFrame = Instance.new("Frame", SG)
MainFrame.Size = UDim2.fromOffset(500, 320)
MainFrame.Position = UDim2.new(0.5, -250, 0.4, -160)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
MainFrame.Active = true
MainFrame.Draggable = true
local asset = getcustomasset("Moonblanket.png")

MainFrame.Visible = false

local Background = Instance.new("Frame")

Background.Name = "Background"

Background.Size = UDim2.new(1, 0, 1, 0)

Background.BackgroundColor3 = Color3.fromRGB(8, 8, 15)

Background.BackgroundTransparency = 1

Background.BorderSizePixel = 0

Background.Parent = SG

for i = 1, 80 do
    local star = Instance.new("Frame")

    star.Name = "ShootingStar"

    star.Position = UDim2.new(math.random(), 0, math.random(), 0)

    local size = math.random(1, 3)

    star.Size = UDim2.new(0, size, 0, size)

    star.BackgroundColor3 = Color3.fromRGB(245, 248, 255)

    star.BackgroundTransparency = math.random(0.4, 0.7)

    star.BorderSizePixel = 0

    star.Parent = Background

    local corner = Instance.new("UICorner")

    corner.CornerRadius = UDim.new(1, 0)

    corner.Parent = star

    task.spawn(function()
        local speedX = 0.008 + (math.random() * 0.012)

        local speedY = 0.006 + (math.random() * 0.010)

        while star and star.Parent and ScriptAtivo do
            local nextX = star.Position.X.Scale + speedX

            local nextY = star.Position.Y.Scale + speedY

            if nextX > 1 or nextY > 1 then
                if math.random() > 0.5 then
                    nextX = math.random()

                    nextY = 0

                else
                    nextX = 0

                    nextY = math.random()

                end

                speedX = 0.008 + (math.random() * 0.012)

                speedY = 0.006 + (math.random() * 0.010)

                star.BackgroundTransparency = 1

                T:Create(star, TweenInfo.new(0.3), {BackgroundTransparency = math.random(0.3, 0.6)}):Play()

            end

            star.Position = UDim2.new(nextX, 0, nextY, 0)

            if math.random() > 0.9 then
                star.BackgroundTransparency = math.random(0.2, 0.6)

            end

            task.wait(0.02)

        end

    end)


end

local CenterFrame = Instance.new("Frame")

CenterFrame.Size = UDim2.new(0, 400, 0, 350)

CenterFrame.Position = UDim2.new(0.5, -200, 0.4, -175)

CenterFrame.BackgroundTransparency = 1

CenterFrame.Parent = Background

local Moon = Instance.new("ImageLabel")

Moon.Name = "MoonImage"

Moon.AnchorPoint = Vector2.new(0.5, 0.5)

Moon.Position = UDim2.new(0.5, 0, 0.25, 0)

Moon.Size = UDim2.fromOffset(200, 200)

Moon.BackgroundTransparency = 1

Moon.ImageTransparency = 1

Moon.Image = asset

Moon.ScaleType = Enum.ScaleType.Fit

Moon.Parent = CenterFrame

local Title = Instance.new("TextLabel")

Title.Text = "Moonblanket Hub"

Title.Font = Enum.Font.FredokaOne

Title.TextSize = 34

Title.TextColor3 = Color3.fromRGB(235, 240, 255)

Title.TextTransparency = 1

Title.Position = UDim2.new(0.5, -200, 0.65, 0)

Title.Size = UDim2.new(0, 400, 0, 40)

Title.BackgroundTransparency = 1

Title.Parent = CenterFrame

local Status = Instance.new("TextLabel")

Status.Text = "Aligning stars..."

Status.Font = Enum.Font.SourceSansItalic

Status.TextSize = 16

Status.TextColor3 = Color3.fromRGB(140, 150, 180)

Status.TextTransparency = 1

Status.Position = UDim2.new(0.5, -200, 0.78, 0)

Status.Size = UDim2.new(0, 400, 0, 20)

Status.BackgroundTransparency = 1

Status.Parent = CenterFrame

local BarBackground = Instance.new("Frame")

BarBackground.Size = UDim2.new(0, 260, 0, 4)

BarBackground.Position = UDim2.new(0.5, -130, 0.89, 0)

BarBackground.BackgroundColor3 = Color3.fromRGB(30, 30, 50)

BarBackground.BackgroundTransparency = 1

BarBackground.BorderSizePixel = 0

BarBackground.Parent = CenterFrame

local BarCorner = Instance.new("UICorner")

BarCorner.CornerRadius = UDim.new(1, 0)

BarCorner.Parent = BarBackground

local BarFill = Instance.new("Frame")

BarFill.Size = UDim2.new(0, 0, 1, 0)

BarFill.BackgroundColor3 = Color3.fromRGB(120, 140, 255)

BarFill.BorderSizePixel = 0

BarFill.Parent = BarBackground

local FillCorner = Instance.new("UICorner")

FillCorner.CornerRadius = UDim.new(1, 0)

FillCorner.Parent = BarFill

T:Create(Background, TweenInfo.new(1.2), {BackgroundTransparency = 0}):Play()

task.wait(0.5)

T:Create(Moon, TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {ImageTransparency = 0}):Play()

T:Create(Title, TweenInfo.new(1.5), {TextTransparency = 0}):Play()

T:Create(Status, TweenInfo.new(1.5), {TextTransparency = 0}):Play()

T:Create(BarBackground, TweenInfo.new(1.5), {BackgroundTransparency = 0}):Play()

task.wait(1.5)

local stages = {
    {time = 1.0, text = "Connecting to cosmic database..."},
    {time = 1.2, text = "Validating credentials via FlowAuth..."},
    {time = 0.8, text = "Injecting modules into memory..."},
    {time = 0.5, text = "Ready! Welcome aboard."}
}

local totalBarWidth = 1

for i, stage in ipairs(stages) do
    Status.Text = stage.text

    local targetProgress = UDim2.new((i / #stages) * totalBarWidth, 0, 1, 0)

    local tweenInfo = TweenInfo.new(stage.time, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)

    local barTween = T:Create(BarFill, tweenInfo, {Size = targetProgress})

    barTween:Play()

    T:Create(Moon, TweenInfo.new(0.2), {ImageTransparency = 0.3}):Play()

    task.wait(0.2)

    T:Create(Moon, TweenInfo.new(0.2), {ImageTransparency = 0}):Play()

    barTween.Completed:Wait()

end

task.wait(0.4)

Status.Text = "Successfully loaded!"

local fadeOutInfo = TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

T:Create(Moon, fadeOutInfo, {ImageTransparency = 1, Size = UDim2.new(0, 0, 0, 0)}):Play()

T:Create(Title, fadeOutInfo, {TextTransparency = 1}):Play()

T:Create(Status, fadeOutInfo, {TextTransparency = 1}):Play()

T:Create(BarBackground, fadeOutInfo, {BackgroundTransparency = 1}):Play()

T:Create(BarFill, fadeOutInfo, {BackgroundTransparency = 1}):Play()

local fadeBg = T:Create(Background, TweenInfo.new(1), {BackgroundTransparency = 1})

fadeBg:Play()

fadeBg.Completed:Connect(function()
    Background:Destroy()

    MainFrame.Visible = true

end)


Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)
local st = Instance.new("UIStroke", MainFrame)
st.Thickness = 1.5
st.Color = Color3.fromRGB(255, 255, 255)
st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
local Sidebar = Instance.new("Frame", MainFrame)
Sidebar.Size = UDim2.new(0, 130, 1, 0)
Sidebar.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
Sidebar.BorderSizePixel = 0
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 10)
local SidebarList = Instance.new("UIListLayout", Sidebar)
SidebarList.Padding = UDim.new(0, 4)
SidebarList.HorizontalAlignment = Enum.HorizontalAlignment.Center
local SidebarPadding = Instance.new("UIPadding", Sidebar)
SidebarPadding.PaddingTop = UDim.new(0, 35)
local Container = Instance.new("Frame", MainFrame)
Container.Size = UDim2.new(1, -145, 1, -40)
Container.Position = UDim2.new(0, 135, 0, 30)
Container.BackgroundTransparency = 1
local MenuButton = Instance.new("ImageButton", SG)
MenuButton.Size = UDim2.fromOffset(55, 55)
MenuButton.Position = UDim2.new(0.1, 0, 0.1, 0)
MenuButton.BackgroundTransparency = 1
MenuButton.Image = "rbxassetid://9013498676"
MenuButton.Visible = false
MenuButton.Active = true
MenuButton.Draggable = true
MenuButton.MouseButton1Click:Connect(function() MainFrame.Visible = true
MenuButton.Visible = false end)

local TitleLabel = Instance.new("TextLabel", MainFrame)
TitleLabel.Size = UDim2.fromOffset(200, 20)
TitleLabel.Position = UDim2.new(0, 10, 0, 8)
TitleLabel.Text = "Moonblanket Hub"
TitleLabel.TextColor3 = Color3.new(1, 1, 1)
TitleLabel.Font = Enum.Font.MontserratBold
TitleLabel.TextSize = 11
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.BackgroundTransparency = 1
local MinimizeButton = Instance.new("TextButton", MainFrame)
MinimizeButton.Size = UDim2.fromOffset(20, 20)
MinimizeButton.Position = UDim2.new(1, -30, 0, 8)
MinimizeButton.Text = "-"
MinimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeButton.Font = Enum.Font.MontserratBold
MinimizeButton.TextSize = 18
MinimizeButton.BackgroundTransparency = 1
MinimizeButton.Active = true
MinimizeButton.MouseButton1Click:Connect(function() MainFrame.Visible = false
MenuButton.Visible = true end)

local function avisoHub(msg) game:GetService("StarterGui"):SetCore("SendNotification", {Title = "[Moonblanket]", Text = msg, Duration = 3}) end
local function criarBotaoAcao(parentPage, texto, cb) local b = Instance.new("TextButton", parentPage)
b.Size = UDim2.new(0.95, 0, 0, 32)
b.BackgroundColor3 = Color3.fromRGB(30, 30, 31)
b.Font = Enum.Font.MontserratBold
b.Text = texto
b.TextColor3 = Color3.new(0.8, 0.8, 0.8)
b.TextSize = 11
b.BorderSizePixel = 0
Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
local s = Instance.new("UIStroke", b)
s.Color = Color3.fromRGB(50, 50, 50)
b.MouseButton1Click:Connect(function() cb(b, s) end)

return b end
local function criarAba(nome) local btnAba = Instance.new("TextButton", Sidebar)
btnAba.Size = UDim2.new(0.9, 0, 0, 20)
btnAba.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
btnAba.Font = Enum.Font.MontserratBold
btnAba.Text = nome
btnAba.TextColor3 = Color3.fromRGB(150, 150, 150)
btnAba.TextSize = 9
btnAba.BorderSizePixel = 0
Instance.new("UICorner", btnAba).CornerRadius = UDim.new(0, 5)
local pg = Instance.new("Frame", Container)
pg.Size = UDim2.new(1, 0, 1, 0)
pg.BackgroundTransparency = 1
pg.Visible = false
local pl = Instance.new("UIListLayout", pg)
pl.Padding = UDim.new(0, 6)
pl.HorizontalAlignment = Enum.HorizontalAlignment.Center
Paginas[nome] = pg
BotoesAbas[nome] = btnAba
btnAba.MouseButton1Click:Connect(function() currentAba = nome
for id, p in pairs(Paginas) do p.Visible = false end
for id, b in pairs(BotoesAbas) do b.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
b.TextColor3 = Color3.fromRGB(150, 150, 150) end
pg.Visible = true
btnAba.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
btnAba.TextColor3 = Color3.new(1, 1, 1) end)

return pg end
local abaAuto = criarAba("Auto")
local abaFling = criarAba("Fling")
local abaEsp = criarAba("Esp")
local abaFarm = criarAba("Farm")
local abaMoviment = criarAba("Moviment")
local abaMurder = criarAba("Murder")
local abaXerife = criarAba("Xerife")
local abaInnocent = criarAba("Innocent")
local abaTools = criarAba("Tools")
local abaSettings = criarAba("Settings")
local BotaoAtirarFlutuante = nil
criarBotaoAcao(abaTools, "Mobile Shoot Screen Button", function(btn, stroke) if not BotaoAtirarFlutuante then BotaoAtirarFlutuante = Instance.new("TextButton", SG)
BotaoAtirarFlutuante.Size = UDim2.fromOffset(65, 65)
BotaoAtirarFlutuante.Position = UDim2.new(0.75, 0, 0.6, 0)
BotaoAtirarFlutuante.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
BotaoAtirarFlutuante.Text = "SHOOT"
BotaoAtirarFlutuante.TextColor3 = Color3.new(1, 1, 1)
BotaoAtirarFlutuante.Font = Enum.Font.MontserratBold
BotaoAtirarFlutuante.TextSize = 14
BotaoAtirarFlutuante.Active = true
BotaoAtirarFlutuante.Draggable = true
Instance.new("UICorner", BotaoAtirarFlutuante).CornerRadius = UDim.new(1, 0)
local bSt = Instance.new("UIStroke", BotaoAtirarFlutuante)
bSt.Thickness = 2
bSt.Color = Color3.new(1, 1, 1)
stroke.Color = Color3.fromRGB(0, 255, 120)
btn.TextColor3 = Color3.fromRGB(0, 255, 120)
BotaoAtirarFlutuante.MouseButton1Click:Connect(function() local m = acharMurderer()
local char = LP.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
if m and m.Character and m.Character:FindFirstChild("HumanoidRootPart") and hum then local gunInBackpack = LP.Backpack:FindFirstChild("Gun")
local gunInCharacter = char:FindFirstChild("Gun")
local ferramentaAnterior = char:FindFirstChildOfClass("Tool")
if gunInBackpack and not gunInCharacter then if ferramentaAnterior then hum:UnequipTools() task.wait(0.05) end
hum:EquipTool(gunInBackpack)
task.wait(0.05) end
local activeGun = char:FindFirstChild("Gun")
if activeGun and activeGun:FindFirstChild("Shoot") then local mRoot = m.Character.HumanoidRootPart
local predPos = mRoot.Position + (mRoot.AssemblyLinearVelocity * Vector3.new(0.75, 0, 0.75)) * 0.18 + m.Character.Humanoid.MoveDirection * 2.8
activeGun.Shoot:FireServer(CFrame.new(char.RightHand.Position), CFrame.new(predPos))
task.wait(0.1)
hum:UnequipTools()
if ferramentaAnterior then task.wait(0.05)
hum:EquipTool(ferramentaAnterior) end end else avisoHub("Sem pistola ou Assassino oculto.") end end)
 else BotaoAtirarFlutuante:Destroy()
BotaoAtirarFlutuante = nil
stroke.Color = Color3.fromRGB(50, 50, 50)
btn.TextColor3 = Color3.fromRGB(220, 220, 220) end end)

local CaçaEmCadeiaAtiva = false
criarBotaoAcao(abaMurder, "Chain Target Kill", function(btn, stroke) CaçaEmCadeiaAtiva = not CaçaEmCadeiaAtiva
stroke.Color = CaçaEmCadeiaAtiva and Color3.fromRGB(0, 255, 120) or Color3.fromRGB(50, 50, 50)
btn.TextColor3 = CaçaEmCadeiaAtiva and Color3.fromRGB(0, 255, 120) or Color3.fromRGB(220, 220, 220)
if CaçaEmCadeiaAtiva then task.spawn(function() while CaçaEmCadeiaAtiva and ScriptAtivo do local char = LP.Character
local root = char and char:FindFirstChild("HumanoidRootPart")
local knife = char and char:FindFirstChild("Knife") or LP.Backpack:FindFirstChild("Knife")
if root and knife then if knife.Parent == LP.Backpack then LP.Character.Humanoid:EquipTool(knife) end
local alvoEncontrado = false
for _, p in ipairs(P:GetPlayers()) do if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character:FindFirstChildOfClass("Humanoid") and p.Character:FindFirstChildOfClass("Humanoid").Health > 0 then alvoEncontrado = true
local tRoot = p.Character.HumanoidRootPart
local cam = workspace.CurrentCamera
cam.CameraSubject = p.Character:FindFirstChild("Head") or tRoot
root.CFrame = tRoot.CFrame * CFrame.new(0, 0, 3e6)
task.wait(2.0)
if p.Parent == P and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character:FindFirstChildOfClass("Humanoid").Health > 0 and CaçaEmCadeiaAtiva then root.CFrame = tRoot.CFrame
local stab = knife:FindFirstChild("Stab") or knife:FindFirstChild("Events") and knife.Events:FindFirstChild("Stab")
if stab then stab:FireServer("Slash") end
repeat task.wait() until not p.Character or not p.Character:FindFirstChild("Humanoid") or p.Character:FindFirstChildOfClass("Humanoid").Health <= 0 or not CaçaEmCadeiaAtiva end end end
if not alvoEncontrado then break end else task.wait(0.5) end end
local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
if hum then cam.CameraSubject = hum end end)
 end end)

Paginas[currentAba].Visible = true
BotoesAbas[currentAba].BackgroundColor3 = Color3.fromRGB(45, 45, 45)
BotoesAbas[currentAba].TextColor3 = Color3.new(1, 1, 1)
local ESP = { Indicators = {}, ScreenGui = nil }
function ESP:Init() local espParent = nil
pcall(function() if gethui then espParent = gethui() elseif game:GetService("CoreGui") then espParent = game:GetService("CoreGui") end end)

if not espParent then espParent = LP:WaitForChild("PlayerGui") end
self.ScreenGui = Instance.new("ScreenGui", espParent)
self.ScreenGui.IgnoreGuiInset = true end
function ESP:Add(id, target, color, text) if not target or not ScriptAtivo then return end
self:Remove(id)
local rootPart = target:FindFirstChild("HumanoidRootPart")
if not rootPart then return end
local box = Instance.new("BoxHandleAdornment", self.ScreenGui)
box.Name = "ESP_Box" .. tostring(id)
box.Size = target:GetScale() * Vector3.new(4, 6, 4)
box.Color3 = color
box.Transparency = 0.6
box.AlwaysOnTop = true
box.ZIndex = 5
box.Adornee = rootPart
local label
if text then label = Instance.new("BillboardGui", self.ScreenGui)
label.Name = "ESP_Label_" .. tostring(id)
label.AlwaysOnTop = true
label.Size = UDim2.new(0, 100, 0, 40)
label.StudsOffset = Vector3.new(0, 3, 0)
label.Adornee = rootPart
local txt = Instance.new("TextLabel", label)
txt.Size = UDim2.new(1, 0, 1, 0)
txt.BackgroundTransparency = 1
txt.Font = Enum.Font.MontserratBold
txt.TextScaled = true
txt.TextColor3 = color
txt.Text = text
Instance.new("UIStroke", txt) end
self.Indicators[id] = { Box = box, Label = label } end
function ESP:Remove(id) if self.Indicators[id] then if self.Indicators[id].Box then pcall(function() self.Indicators[id].Box:Destroy() end)
 end
if self.Indicators[id].Label then pcall(function() self.Indicators[id].Label:Destroy() end)
 end
self.Indicators[id] = nil end
local oldBox = self.ScreenGui:FindFirstChild("ESP_Box" .. tostring(id))
local oldLabel = self.ScreenGui:FindFirstChild("ESP_Label_" .. tostring(id))
if oldBox then pcall(function() oldBox:Destroy() end)
 end
if oldLabel then pcall(function() oldLabel:Destroy() end)
 end end
function ESP:Clear() for id, v in pairs(self.Indicators) do self:Remove(id) end
for id, child in ipairs(self.ScreenGui:GetChildren()) do if child.Name:sub(1, 7) == "ESP_Box" or child.Name:sub(1, 10) == "ESP_Label_" then pcall(function() child:Destroy() end)
 end end
self.Indicators = {} end
ESP:Init()
-- Old "obtermapa", "acharMurderer", "acharSheriff"
local function subFling(tPlayer) local char = LP.Character
local root = char and char:FindFirstChild("HumanoidRootPart")
local hum = char and char:FindFirstChildOfClass("Humanoid")
local tChar = tPlayer and tPlayer.Character
local tRoot = tChar and tChar:FindFirstChild("HumanoidRootPart")
local tHead = tChar and tChar:FindFirstChild("Head")
if root and tRoot and hum and hum.Health > 0 and not FlingEmExecucao then FlingEmExecucao = true
local posOrig = root.CFrame
local fpdh = workspace.FallenPartsDestroyHeight
workspace.FallenPartsDestroyHeight = 0/0
local cam = workspace.CurrentCamera
cam.CameraSubject = tHead or tRoot
hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
hum:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
local oldVel = root:FindFirstChild("EpixVel")
local oldGyro = root:FindFirstChild("EpixGyro")
if oldVel then oldVel:Destroy() end
if oldGyro then oldGyro:Destroy() end
local T_Part = Instance.new("Part", char)
T_Part.Transparency = 1
T_Part.CanCollide = false
T_Part.Anchored = true
local BV = Instance.new("BodyVelocity")
BV.Name = "EpixVel"
BV.Parent = root
BV.Velocity = Vector3.new(9e8, 9e8, 9e8)
BV.MaxForce = Vector3.new(1/0, 1/0, 1/0)
local BG = Instance.new("BodyGyro")
BG.Name = "EpixGyro"
BG.Parent = root
BG.MaxTorque = Vector3.new(1/0, 1/0, 1/0)
BG.P = 9e7
local tm = tick()
local ang = 0
local conexaoParada
conexaoParada = R.Heartbeat:Connect(function() if not AutoFlingMurd and not AutoFlingSher and currentAba ~= "Fling" then tm = 0 end end)

repeat if root and tRoot and hum.Health > 0 and (AutoFlingMurd or AutoFlingSher) and ScriptAtivo then ang = ang + 100
local tVel = tRoot.AssemblyLinearVelocity
local pPos = tRoot.Position + (tVel * 0.045)
root.CFrame = CFrame.new(pPos) * CFrame.new(0, 1.5, 0) * CFrame.Angles(math.rad(ang), 0, 0)
root.Velocity = Vector3.new(9e7, 9e7 * 10, 9e7)
root.RotVelocity = Vector3.new(9e8, 9e8, 9e8)
BG.CFrame = CFrame.new(root.Position, pPos)
task.wait()
root.CFrame = CFrame.new(pPos) * CFrame.new(2.25, 1.5, -2.25) * CFrame.Angles(math.rad(ang), math.rad(ang), 0)
task.wait()
root.CFrame = CFrame.new(pPos) * CFrame.new(-2.25, -1.5, 2.25) * CFrame.Angles(0, math.rad(ang), math.rad(ang))
task.wait() else break end until tRoot.Velocity.Magnitude > 500 or tPlayer.Parent ~= P or tick() - tm > 5.0 or not ScriptAtivo
conexaoParada:Disconnect()
BV:Destroy()
BG:Destroy()
T_Part:Destroy()
task.wait(0.05)
if root and hum and hum.Health > 0 then root.AssemblyLinearVelocity = Vector3.zero
root.AssemblyAngularVelocity = Vector3.zero
root.Anchored = true
task.wait(0.1)
root.CFrame = posOrig
root.Anchored = false
cam.CameraSubject = hum
hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
hum:SetStateEnabled(Enum.HumanoidStateType.Seated, true) end
workspace.FallenPartsDestroyHeight = fpdh
FlingEmExecucao = false end end
criarBotaoAcao(abaAuto, "Auto Collect Gun", function(btn, stroke) AutoCollectGun = not AutoCollectGun
stroke.Color = AutoCollectGun and Color3.fromRGB(0, 255, 120) or Color3.fromRGB(50, 50, 50)
btn.TextColor3 = AutoCollectGun and Color3.fromRGB(0, 255, 120) or Color3.fromRGB(220, 220, 220) end)

criarBotaoAcao(abaAuto, "Auto Fling Murder", function(btn, stroke) AutoFlingMurd = not AutoFlingMurd
if not AutoFlingMurd then StopFling() end
stroke.Color = AutoFlingMurd and Color3.fromRGB(0, 255, 120) or Color3.fromRGB(50, 50, 50)
btn.TextColor3 = AutoFlingMurd and Color3.fromRGB(0, 255, 120) or Color3.fromRGB(220, 220, 220) end)

criarBotaoAcao(abaAuto, "Auto Fling Sheriff", function(btn, stroke) AutoFlingSher = not AutoFlingSher
if not AutoFlingSher then StopFling() end
stroke.Color = AutoFlingSher and Color3.fromRGB(0, 255, 120) or Color3.fromRGB(50, 50, 50)
btn.TextColor3 = AutoFlingSher and Color3.fromRGB(0, 255, 120) or Color3.fromRGB(220, 220, 220) end)

criarBotaoAcao(abaAuto, "Auto Murder Kill Aura", function(btn, stroke) AutoKillAura = not AutoKillAura
stroke.Color = AutoKillAura and Color3.fromRGB(0, 255, 120) or Color3.fromRGB(50, 50, 50)
btn.TextColor3 = AutoKillAura and Color3.fromRGB(0, 255, 120) or Color3.fromRGB(220, 220, 220) end)

criarBotaoAcao(abaEsp, "Toggle Player Wallhack", function(btn, stroke) EspAtivo = not EspAtivo
if EspAtivo then stroke.Color = Color3.fromRGB(0, 255, 120)
btn.TextColor3 = Color3.fromRGB(0, 255, 120) else stroke.Color = Color3.fromRGB(50, 50, 50)
btn.TextColor3 = Color3.fromRGB(220, 220, 220)
ESP:Clear() end end)

criarBotaoAcao(abaFarm, "Fly Coin Collector", function(btn, stroke) CoinFarmAtivo = not CoinFarmAtivo
stroke.Color = CoinFarmAtivo and Color3.fromRGB(0, 255, 120) or Color3.fromRGB(50, 50, 50)
btn.TextColor3 = CoinFarmAtivo and Color3.fromRGB(0, 255, 120) or Color3.fromRGB(220, 220, 220) end)

local speedToggle = criarBotaoAcao(abaMoviment, "Toggle Speed Hack", function(btn, stroke) SpeedHackAtivo = not SpeedHackAtivo
if SpeedHackAtivo then stroke.Color = Color3.fromRGB(0, 255, 120)
btn.TextColor3 = Color3.fromRGB(0, 255, 120) else stroke.Color = Color3.fromRGB(50, 50, 50)
btn.TextColor3 = Color3.fromRGB(220, 220, 220) end end)

local valBox = Instance.new("TextBox", abaMoviment)
valBox.Size = UDim2.new(0.95, 0, 0, 30)
valBox.BackgroundColor3 = Color3.fromRGB(30, 30, 31)
valBox.Font = Enum.Font.MontserratBold
valBox.PlaceholderText = "Digite a Velocidade (Ex: 24)"
valBox.Text = ""
valBox.TextColor3 = Color3.fromRGB(255, 255, 255)
valBox.TextSize = 11
Instance.new("UICorner", valBox).CornerRadius = UDim.new(0, 6)
local boxStroke = Instance.new("UIStroke", valBox)
boxStroke.Color = Color3.fromRGB(50, 50, 50)
valBox.FocusLost:Connect(function(enterPressed) if enterPressed then WalkSpeedInjetado = tonumber(valBox.Text) or 16 end end)

criarBotaoAcao(abaXerife, "Shoot Murderer", function() local m = acharMurderer()
local char = LP.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
if m and m.Character and m.Character:FindFirstChild("HumanoidRootPart") and hum then local gunInBackpack = LP.Backpack:FindFirstChild("Gun")
local gunInCharacter = char:FindFirstChild("Gun")
local ferramentaAnterior = char:FindFirstChildOfClass("Tool")
if gunInBackpack and not gunInCharacter then if ferramentaAnterior then hum:UnequipTools() task.wait(0.05) end
hum:EquipTool(gunInBackpack)
task.wait(0.05) end
local activeGun = char:FindFirstChild("Gun")
if activeGun and activeGun:FindFirstChild("Shoot") then local mRoot = m.Character.HumanoidRootPart
local predPos = mRoot.Position + (mRoot.AssemblyLinearVelocity * Vector3.new(0.75, 0, 0.75)) * 0.18 + m.Character.Humanoid.MoveDirection * 2.8
activeGun.Shoot:FireServer(CFrame.new(char.RightHand.Position), CFrame.new(predPos))
task.wait(0.1)
hum:UnequipTools()
if ferramentaAnterior then task.wait(0.05)
hum:EquipTool(ferramentaAnterior) end end else avisoHub("Sem pistola ou Assassino oculto.") end end)

criarBotaoAcao(abaSettings, "Destroy Menu UI", function() ScriptAtivo = false
SpeedHackAtivo = false
CoinFarmAtivo = false
EspAtivo = false
for _, conn in ipairs(ConexoesGlobais) do if conn then conn:Disconnect() end end
if tweenAtual then tweenAtual:Cancel() end
SG:Destroy()
if ESP.ScreenGui then ESP.ScreenGui:Destroy() end
ESP:Clear() end)

local function gerenciarAutoGetGun(item) if item.Name == "GunDrop" and AutoCollectGun and ScriptAtivo then local itemPivot = item:GetPivot()
local posicaoOriginal = itemPivot.Position
task.wait(0.1)
pcall(function() if LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then item:PivotTo(LP.Character.HumanoidRootPart.CFrame)
task.spawn(function() task.wait(4.0)
if item and item.Parent and item:IsDescendantOf(workspace) and ScriptAtivo then item:PivotTo(CFrame.new(posicaoOriginal)) end end)
 end end)
 end end
TrackConnection(workspace.DescendantAdded:Connect(gerenciarAutoGetGun))
task.spawn(function() while ScriptAtivo do local char = LP.Character
local root = char and char:FindFirstChild("HumanoidRootPart")
local hum = char and char:FindFirstChildOfClass("Humanoid")
if root and hum and hum.Health > 0 and SpeedHackAtivo and not FlingEmExecucao then if hum.MoveDirection.Magnitude > 0 then root.AssemblyLinearVelocity = Vector3.new(hum.MoveDirection.X * WalkSpeedInjetado, root.AssemblyLinearVelocity.Y, hum.MoveDirection.Z * WalkSpeedInjetado) end end
task.wait() end end)

task.spawn(function() while ScriptAtivo do if CoinFarmAtivo and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") and LP.Character:FindFirstChildOfClass("Humanoid") and LP.Character:FindFirstChildOfClass("Humanoid").Health > 0 then local mapa = obterMapa()
local container = mapa and mapa:FindFirstChild("CoinContainer")
if container then local moedas = container:GetChildren()
for _idx, c in ipairs(moedas) do if not CoinFarmAtivo or not ScriptAtivo then break end
if (c:IsA("BasePart") or c:IsA("Model")) and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then local targetPos = c:GetPivot().Position
local distance = (LP.Character.HumanoidRootPart.Position - targetPos).Magnitude
tweenAtual = T:Create(LP.Character.HumanoidRootPart, TweenInfo.new(distance * 0.04, Enum.EasingStyle.Linear), {CFrame = CFrame.new(targetPos)})
tweenAtual:Play()
tweenAtual.Completed:Wait()
task.wait(0.05) end end end end
task.wait(0.5) end end)

task.spawn(function() while ScriptAtivo do pcall(function() if AutoFlingMurd and not FlingEmExecucao then local m = acharMurderer()
if m and m ~= LP then if m.Character and m.Character:FindFirstChild("HumanoidRootPart") and m.Character:FindFirstChildOfClass("Humanoid") and m.Character:FindFirstChildOfClass("Humanoid").Health > 0 then subFling(m) end end end
if AutoFlingSher and not FlingEmExecucao then local s = acharSheriff()
if s and s ~= LP and s.Character and s.Character:FindFirstChild("HumanoidRootPart") and s.Character:FindFirstChildOfClass("Humanoid") and s.Character:FindFirstChildOfClass("Humanoid").Health > 0 then subFling(s) end end end)

if AutoKillAura and acharMurderer() == LP and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then local root = LP.Character.HumanoidRootPart
for _idx, p in ipairs(P:GetPlayers()) do if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character:FindFirstChildOfClass("Humanoid") and p.Character:FindFirstChildOfClass("Humanoid").Health > 0 then local pRoot = p.Character.HumanoidRootPart
if (pRoot.Position - root.Position).Magnitude < 8 and LP.Character:FindFirstChild("Knife") then local stab = LP.Character.Knife:FindFirstChild("Stab") or LP.Character.Knife:FindFirstChild("Events") and LP.Character.Knife.Events:FindFirstChild("Stab")
if stab then pRoot.CFrame = root.CFrame
stab:FireServer("Slash") end end end end end
task.wait(0.2) end end)

local function escutarJogador(player) TrackConnection(player.CharacterAdded:Connect(function(char) if EspAtivo and ScriptAtivo then task.wait(0.3)
local m = acharMurderer()
local s = acharSheriff()
if player == m then ESP:Add(player.Name, char, Color3.fromRGB(255, 0, 50), "Murder") elseif player == s then ESP:Add(player.Name, char, Color3.fromRGB(0, 160, 255), nil) else ESP:Add(player.Name, char, Color3.fromRGB(0, 255, 100), nil) end end end)
)
TrackConnection(player.CharacterRemoving:Connect(function() ESP:Remove(player.Name) end)
) end
for _idx, player in ipairs(P:GetPlayers()) do escutarJogador(player) end
TrackConnection(P.PlayerAdded:Connect(escutarJogador))
TrackConnection(P.PlayerRemoving:Connect(function(player) ESP:Remove(player.Name) end)
)
task.spawn(function() while ScriptAtivo do if EspAtivo and obterMapa() then local m = acharMurderer()
local s = acharSheriff()
for _idx, p in ipairs(P:GetPlayers()) do local pChar = p.Character
if p ~= LP and pChar and pChar:FindFirstChild("HumanoidRootPart") and pChar:FindFirstChildOfClass("Humanoid") and pChar:FindFirstChildOfClass("Humanoid").Health > 0 then if p == m then ESP:Add(p.Name, pChar, Color3.fromRGB(255, 0, 50), "Murder") elseif p == s then ESP:Add(p.Name, pChar, Color3.fromRGB(0, 160, 255), nil) else ESP:Add(p.Name, pChar, Color3.fromRGB(0, 255, 100), nil) end end end end elseif not EspAtivo then ESP:Clear() end
task.wait(0.5) end end)

TrackConnection(LP.CharacterAdded:Connect(function() task.wait(1)
StopFling()
FlingEmExecucao = false end)
)
avisoHub("Hub Inicializado com Sucesso!")
avisoHub("Aproveite o Hub!")
avisoHub("Caso você esteja no PC algumas funções não funcionaram.")
