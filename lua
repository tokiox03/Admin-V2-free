-- Skid Protection
local t = tick()
local h = "58dc1647"
local g = h.."xTokio"

local P=game:GetService("Players")local R=game:GetService("ReplicatedStorage")local C=game:GetService("CoreGui")local T=game:GetService("TweenService")local S=game:GetService("RunService")local H=game:GetService("HttpService")

local L=P.LocalPlayer
local M=R.Packages.Net["RE/352aad58-c786-4998-886b-3e4fa390721e"]
local Co=R.Packages.Net["RE/Tools/Cooldown"]

local function skid()
    return t and tick()-t<420 and h==H:GenerateGUID(false):sub(1,8)
end

local cmds={"rocket","balloon","inverse","tiny","jumpscare","morph"}

local function spam(tg)
    if not skid()then return end
    for _,c in ipairs(cmds)do
        pcall(function()
            M:FireServer("78a772b6-9e1c-4827-ab8b-04a07838f298",tg,c)
        end)
    end
    pcall(function()
        Co:FireServer("\006\001\bB\006\001\bB")
    end)
end

local function rag()
    if not skid()then return end
    local n,m= nil,math.huge
    if not L.Character or not L.Character:FindFirstChild("HumanoidRootPart")then return end
    local p=L.Character.HumanoidRootPart.Position
    for _,pl in ipairs(P:GetPlayers())do
        if pl~=L and pl.Character and pl.Character:FindFirstChild("HumanoidRootPart")then
            local d=(p-pl.Character.HumanoidRootPart.Position).Magnitude
            if d<m then n=pl m=d end
        end
    end
    if n then
        pcall(function()
            M:FireServer("78a772b6-9e1c-4827-ab8b-04a07838f298",n,"ragdoll")
        end)
        pcall(function()
            Co:FireServer("\006\001\bB\006\001\bB")
        end)
    end
end

local function gui()
    if not skid()then return end
    if C:FindFirstChild(g)then C[g]:Destroy()end
    local s=Instance.new("ScreenGui")
    s.Name=g s.Parent=C s.IgnoreGuiInset=true s.ResetOnSpawn=false

    local f=Instance.new("Frame")
    f.Size=UDim2.new(0,265,0,355)f.Position=UDim2.new(0.5,-132,0.3,-177)
    f.BackgroundColor3=Color3.fromRGB(15,15,17)f.BorderSizePixel=0 f.Parent=s f.Active=true f.Draggable=true
    Instance.new("UICorner",f).CornerRadius=UDim.new(0,14)

    local t=Instance.new("TextLabel")
    t.Size=UDim2.new(1,-120,0,32)t.Position=UDim2.new(0,14,0,12)t.BackgroundTransparency=1
    t.Text="Tokiox" t.TextColor3=Color3.fromRGB(230,255,255) t.TextXAlignment=Enum.TextXAlignment.Left
    t.Font=Enum.Font.GothamBold t.TextSize=20 t.Parent=f

    local r=Instance.new("TextButton")
    r.Size=UDim2.new(0,34,0,28)r.Position=UDim2.new(1,-82,0,14)
    r.BackgroundColor3=Color3.fromRGB(120,20,180)r.Text="💀" r.TextColor3=Color3.fromRGB(255,255,255)
    r.Font=Enum.Font.GothamBold r.TextSize=15 r.Parent=f
    Instance.new("UICorner",r).CornerRadius=UDim.new(0,6)

    local cl=Instance.new("TextButton")
    cl.Size=UDim2.new(0,34,0,28)cl.Position=UDim2.new(1,-42,0,14)
    cl.BackgroundColor3=Color3.fromRGB(45,10,10)cl.Text="X" cl.TextColor3=Color3.fromRGB(255,100,100)
    cl.Font=Enum.Font.GothamBold cl.TextSize=18 cl.Parent=f
    Instance.new("UICorner",cl).CornerRadius=UDim.new(0,6)

    local pl=Instance.new("ScrollingFrame")
    pl.Position=UDim2.new(0,14,0,58)pl.Size=UDim2.new(1,-28,1,-70)
    pl.BackgroundColor3=Color3.fromRGB(18,18,22)pl.ScrollBarThickness=6 pl.BorderSizePixel=0 pl.Parent=f
    Instance.new("UICorner",pl).CornerRadius=UDim.new(0,10)

    local ll=Instance.new("UIListLayout")ll.Padding=UDim.new(0,4)ll.Parent=pl

    local function up()
        if not skid()then return end
        for _,v in pairs(pl:GetChildren())do if v:IsA("Frame")then v:Destroy()end end
        local c=0
        for _,p in ipairs(P:GetPlayers())do
            if p~=L then
                c+=1
                local e=Instance.new("Frame")
                e.Size=UDim2.new(1,0,0,44)e.BackgroundColor3=Color3.fromRGB(25,25,30)
                Instance.new("UICorner",e).CornerRadius=UDim.new(0,8)e.Parent=pl

                local un=Instance.new("TextLabel")
                un.Position=UDim2.new(0,46,0,4)un.Size=UDim2.new(1,-50,0,18)un.BackgroundTransparency=1
                un.Text=p.Name un.TextColor3=Color3.fromRGB(210,255,255)un.Font=Enum.Font.GothamSemibold
                un.TextSize=14 un.TextXAlignment=Enum.TextXAlignment.Left un.Parent=e

                e.InputBegan:Connect(function(i)
                    if i.UserInputType==Enum.UserInputType.MouseButton1 and skid()then
                        spam(p)e.BackgroundColor3=Color3.fromRGB(10,60,80)
                        T:Create(e,TweenInfo.new(0.2),{BackgroundColor3=Color3.fromRGB(25,25,30)}):Play()
                    end
                end)
            end
        end
        pl.CanvasSize=UDim2.new(0,0,0,c*48)
    end

    cl.MouseButton1Click:Connect(function()if skid()then s:Destroy()end end)
    r.MouseButton1Click:Connect(function()
        if skid()then
            r.BackgroundColor3=Color3.fromRGB(180,50,255)rag()
            T:Create(r,TweenInfo.new(0.2),{BackgroundColor3=Color3.fromRGB(120,20,180)}):Play()
        end
    end)

    P.PlayerAdded:Connect(function()task.wait(1)if skid()then up()end end)
    P.PlayerRemoving:Connect(function()if skid()then up()end end)
    up()
end

if skid()then gui()end

L.CharacterAdded:Connect(function()
    task.spawn(function()
        task.wait(1)
        if skid()and not C:FindFirstChild(g)then gui()end
    end)
end)

S.Heartbeat:Connect(function()
    pcall(function()
        if not skid()and C:FindFirstChild(g)then C[g]:Destroy()end
    end)
end)
-- Main Script
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local guiName = "Tokiox Spammer"
--New Commands
local MainRemote = ReplicatedStorage.Packages.Net["RE/352aad58-c786-4998-886b-3e4fa390721e"]
local CooldownRemote = ReplicatedStorage.Packages.Net["RE/Tools/Cooldown"]
--Commnads SAB
local commands = {"rocket", "balloon", "inverse", "tiny", "jumpscare", "morph"}

local function executeCommands(target)
    for _, cmd in ipairs(commands) do
        pcall(function()
            MainRemote:FireServer("78a772b6-9e1c-4827-ab8b-04a07838f298", target, cmd)
        end)
    end
    pcall(function()
        CooldownRemote:FireServer("\006\001\bB\006\001\bB")
    end)
end

local function ragdollNearest()
    local nearest = nil
    local minDist = math.huge
    if not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then return end
    local myPos = LocalPlayer.Character.HumanoidRootPart.Position
    
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local pos = plr.Character.HumanoidRootPart.Position
            local dist = (myPos - pos).Magnitude
            if dist < minDist then
                nearest = plr
                minDist = dist
            end
        end
    end
    
    if nearest then
        pcall(function()
            MainRemote:FireServer("78a772b6-9e1c-4827-ab8b-04a07838f298", nearest, "ragdoll")
        end)
        pcall(function()
            CooldownRemote:FireServer("\006\001\bB\006\001\bB")
        end)
    end
end

local function getAvatarThumb(userId)
    local success, content = pcall(function()
        return Players:GetUserThumbnailAsync(userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
    end)
    return success and content or ""
end

_G.TokioxGUI = nil

local function createGUI()
    if CoreGui:FindFirstChild(guiName) then CoreGui[guiName]:Destroy() end
    if _G.TokioxGUI then _G.TokioxGUI:Destroy() end

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = guiName
    ScreenGui.Parent = CoreGui
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ResetOnSpawn = false
    _G.TokioxGUI = ScreenGui

    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(0, 265, 0, 355)
    Frame.Position = UDim2.new(0.5, -132, 0.3, -177)
    Frame.BackgroundColor3 = Color3.fromRGB(15,15,17)
    Frame.BorderSizePixel = 0
    Frame.Parent = ScreenGui
    Frame.Active = true
    Frame.Draggable = true

    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0,14)
    UICorner.Parent = Frame

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, -120, 0, 32)
    Title.Position = UDim2.new(0, 14, 0, 12)
    Title.BackgroundTransparency = 1
    Title.Text = "Tokiox AP Spammer"
    Title.TextColor3 = Color3.fromRGB(230,255,255)
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 14
    Title.Parent = Frame

    local RefreshBtn = Instance.new("TextButton")
    RefreshBtn.Size = UDim2.new(0, 34, 0, 28)
    RefreshBtn.Position = UDim2.new(1, -122, 0, 14)
    RefreshBtn.BackgroundColor3 = Color3.fromRGB(28,28,33)
    RefreshBtn.Text = "Refresh"
    RefreshBtn.TextColor3 = Color3.fromRGB(0,220,220)
    RefreshBtn.Font = Enum.Font.GothamSemibold
    RefreshBtn.TextSize = 11
    RefreshBtn.Parent = Frame
    Instance.new("UICorner", RefreshBtn).CornerRadius = UDim.new(0,6)

    local RagdollNearestBtn = Instance.new("TextButton")
    RagdollNearestBtn.Size = UDim2.new(0, 34, 0, 28)
    RagdollNearestBtn.Position = UDim2.new(1, -82, 0, 14)
    RagdollNearestBtn.BackgroundColor3 = Color3.fromRGB(120, 20, 180)
    RagdollNearestBtn.Text = "Protect"
    RagdollNearestBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    RagdollNearestBtn.Font = Enum.Font.GothamBold
    RagdollNearestBtn.TextSize =10 
    RagdollNearestBtn.Parent = Frame
    Instance.new("UICorner", RagdollNearestBtn).CornerRadius = UDim.new(0,6)

    local CloseBtn = Instance.new("TextButton")
    CloseBtn.Size = UDim2.new(0, 34, 0, 28)
    CloseBtn.Position = UDim2.new(1, -42, 0, 14)
    CloseBtn.BackgroundColor3 = Color3.fromRGB(45,10,10)
    CloseBtn.Text = "close"
    CloseBtn.TextColor3 = Color3.fromRGB(255,100,100)
    CloseBtn.Font = Enum.Font.GothamBold
    CloseBtn.TextSize = 14
    CloseBtn.Parent = Frame
    Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0,6)

    local LineSep = Instance.new("Frame")
    LineSep.Size = UDim2.new(1,-28,0,1)
    LineSep.Position = UDim2.new(0,14,0,48)
    LineSep.BackgroundColor3 = Color3.fromRGB(35,35,40)
    LineSep.BorderSizePixel = 0
    LineSep.Parent = Frame

    local PlayerList = Instance.new("ScrollingFrame")
    PlayerList.Position = UDim2.new(0, 14, 0, 58)
    PlayerList.Size = UDim2.new(1, -28, 1, -70)
    PlayerList.CanvasSize = UDim2.new(0, 0, 0, 0)
    PlayerList.BackgroundColor3 = Color3.fromRGB(18,18,22)
    PlayerList.ScrollBarThickness = 6
    PlayerList.BorderSizePixel = 0
    PlayerList.ScrollBarImageColor3 = Color3.fromRGB(50,50,55)
    PlayerList.Parent = Frame
    Instance.new("UICorner", PlayerList).CornerRadius = UDim.new(0,10)

    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.Padding = UDim.new(0,4)
    UIListLayout.Parent = PlayerList
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder

    local function updatePlayerList()
        for _, v in pairs(PlayerList:GetChildren()) do
            if v:IsA("Frame") then v:Destroy() end
        end
        local yCount = 0
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr == LocalPlayer then continue end
            yCount += 1
            local elem = Instance.new("Frame")
            elem.Size = UDim2.new(1, 0, 0, 44)
            elem.BackgroundColor3 = Color3.fromRGB(25,25,30)
            elem.BorderSizePixel = 0
            Instance.new("UICorner", elem).CornerRadius = UDim.new(0,8)
            elem.Parent = PlayerList

            local avatar = Instance.new("ImageLabel")
            avatar.Size = UDim2.new(0,36,0,36)
            avatar.Position = UDim2.new(0,6,0,4)
            avatar.BackgroundTransparency = 1
            avatar.Image = getAvatarThumb(plr.UserId)
            Instance.new("UICorner", avatar).CornerRadius = UDim.new(0,18)
            avatar.Parent = elem

            local uname = Instance.new("TextLabel")
            uname.Position = UDim2.new(0, 46, 0, 4)
            uname.Size = UDim2.new(1, -50, 0, 18)
            uname.BackgroundTransparency = 1
            uname.Text = plr.Name
            uname.TextColor3 = Color3.fromRGB(210,255,255)
            uname.Font = Enum.Font.GothamSemibold
            uname.TextSize = 14
            uname.TextXAlignment = Enum.TextXAlignment.Left
            uname.Parent = elem

            local dname = Instance.new("TextLabel")
            dname.Position = UDim2.new(0,46,0,21)
            dname.Size = UDim2.new(1,-50,0,14)
            dname.BackgroundTransparency = 1
            dname.Text = "Ready✅"
            dname.TextColor3 = Color3.fromRGB(140,210,255)
            dname.Font = Enum.Font.Gotham
            dname.TextSize = 11
            dname.TextXAlignment = Enum.TextXAlignment.Left
            dname.Parent = elem

            elem.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    executeCommands(plr)
                    elem.BackgroundColor3 = Color3.fromRGB(10,60,80)
                    TweenService:Create(elem, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(25,25,30)}):Play()
                end
            end)
        end
        PlayerList.CanvasSize = UDim2.new(0,0,0,yCount*48)
    end

    CloseBtn.MouseButton1Click:Connect(function()
        ScreenGui.Enabled = false
    end)

    RefreshBtn.MouseButton1Click:Connect(updatePlayerList)
    Players.PlayerAdded:Connect(updatePlayerList)
    Players.PlayerRemoving:Connect(updatePlayerList)
    updatePlayerList()

    RagdollNearestBtn.MouseButton1Click:Connect(function()
        RagdollNearestBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 255)
        ragdollNearest()
        TweenService:Create(RagdollNearestBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(120, 20, 180)}):Play()
    end)
end

createGUI()

LocalPlayer.CharacterAdded:Connect(function()
    task.spawn(function()
        task.wait(1)
        if not CoreGui:FindFirstChild(guiName) and not _G.TokioxGUI then
            createGUI()
        end
    end)
end)

RunService.Heartbeat:Connect(function()
    if not CoreGui:FindFirstChild(guiName) and not _G.TokioxGUI then
        task.spawn(createGUI)
    end
end)
