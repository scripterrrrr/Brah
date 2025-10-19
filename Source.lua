local p = game.Players.LocalPlayer
local Pg = p:WaitForChild("PlayerGui")
local rs = game:GetService("RunService")
local A = "DStep"
local B = "GPlat"
local H = 200 
local S = nil
local U = nil
local D = false 
local h = 0 

local C = Instance.new("ScreenGui")
C.Name = ""
C.Parent = Pg

local T = Instance.new("TextButton")
T.Name = ""
T.Size = UDim2.new(0, 150, 0, 50)
T.Position = UDim2.new(0.8, -75, 0.9, -25) 
T.TextColor3 = Color3.fromRGB(255, 255, 255)
T.Text = "D" 
T.Font = Enum.Font.SourceSansBold
T.TextSize = 20
T.Parent = C

local function R(dt)
 h = h + dt * 0.1 
 if h >= 1 then
 h = 0
 end
 T.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
end

rs:BindToRenderStep("RStep", Enum.RenderPriority.Camera.Value + 1, R)

local function cln()
 local p = workspace:FindFirstChild(B)
 if p then
 p:Destroy()
 end
end

local function crt(pos)
 local p = Instance.new("Part")
 p.Name = B
 p.Size = Vector3.new(20, 1, 20)
 p.Position = pos
 p.Anchored = true
 p.CanCollide = true
 p.Transparency = 1 
 p.Parent = workspace
 return p
end

local function loop()
 if not D or not p.Character or not p.Character:FindFirstChild("HumanoidRootPart") then return end

 local HRP = p.Character.HumanoidRootPart
 if not HRP then return end

 pcall(function()
 HRP.CFrame = CFrame.new(U)
 end)

 HRP.CFrame = CFrame.new(S)
end

local function start(char)
 if D then return end 

 local HRP = char:WaitForChild("HumanoidRootPart", 5)
 if not HRP then return end

 cln()
 D = true 

 S = HRP.CFrame.Position
 U = S - Vector3.new(0, H, 0)

 crt(U) 

 T.Text = "1"
 wait(1)

 HRP.CFrame = CFrame.new(U) 
 T.Text = "..."

 rs:BindToRenderStep(A, Enum.RenderPriority.Heartbeat.Value, loop) 

 wait(1)

 HRP.CFrame = CFrame.new(S) 
 T.Text = "A"
end

T.MouseButton1Click:Connect(function()
 if not D then
 start(p.Character or p.CharacterAdded:Wait())
 end
end)

p.CharacterAdded:Connect(function(char)
 if D then
 if rs:IsBound(A) then
 rs:UnbindFromRenderStep(A)
 end
 cln()
 D = false
 T.Text = "D"

 wait(0.5) 
 start(char)
 end
end)
