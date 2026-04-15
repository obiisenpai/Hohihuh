Settings = Settings or {}

-- ===================================================
-- ROYX HUB | PREMIUM — Blox Fruits
-- Fluent UI Edition  |  Nâng cấp bởi RoyxHub
-- ===================================================

local Players            = game:GetService("Players")
local ReplicatedStorage  = game:GetService("ReplicatedStorage")
local HttpService        = game:GetService("HttpService")
local TweenService       = game:GetService("TweenService")
local CollectionService  = game:GetService("CollectionService")
local VirtualUser        = game:GetService("VirtualUser")
local VirtualInputManager = game:GetService("VirtualInputManager")
local TeleportService    = game:GetService("TeleportService")
local Lighting           = game:GetService("Lighting")

local Plr   = Players.LocalPlayer
local PlaceId = game.PlaceId
local JobId   = game.JobId

-- ===== TRANSLATOR =====
if Settings.Translator == true then
    pcall(function()
        _G.RedzTranslator = HttpService:JSONDecode(game:HttpGet(
            "https://raw.githubusercontent.com/PlockScripts/newredz/refs/heads/main/NewTranslator/NewBloxFruits/NewPortuguese.json"
        ))
    end)
end

-- ===== WORLD DETECT =====
if PlaceId == 2753915549 or PlaceId == 85211729168715 then
    World1 = true
elseif PlaceId == 4442272183 or PlaceId == 79091703265657 then
    World2 = true
elseif PlaceId == 7449423635 or PlaceId == 100117331123089 then
    World3 = true
end

-- ===== JOIN TEAM =====
local function JoinTeam()
    local targetTeam = "Marines"
    if Settings.JoinTeam == "Pirates" then targetTeam = "Pirates" end
    if not Plr.Team or (Plr.Team.Name ~= "Marines" and Plr.Team.Name ~= "Pirates") then
        pcall(function()
            ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("SetTeam", targetTeam)
        end)
    end
end
JoinTeam()

-- ===== HOOK DEATH/RESPAWN =====
pcall(function()
    hookfunction(require(ReplicatedStorage.Effect.Container.Death),    function() end)
    hookfunction(require(ReplicatedStorage.Effect.Container.Respawn),  function() end)
end)

-- ===== ANTI-IDLE =====
Plr.Idled:Connect(function()
    VirtualUser:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
    task.wait(1)
    VirtualUser:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
end)

-- ===================================================
-- FLUENT UI LOAD
-- ===================================================
local Fluent           = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
local SaveManager      = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua"))()
local InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua"))()

-- ===== WINDOW =====
local Window = Fluent:CreateWindow({
    Title       = "Royx Hub | Premium",
    SubTitle    = "By Minh Thật",
    TabWidth    = 155,
    Theme       = "Darker",
    Acrylic     = true,
    Size        = UDim2.fromOffset(580, 380),
    MinimizeKey = Enum.KeyCode.LeftControl,
})

-- ===== AVATAR TRÒN (ID: 16060333448) =====
pcall(function()
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "RoyxAvatar"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Parent = Plr.PlayerGui

    local AvatarFrame = Instance.new("Frame")
    AvatarFrame.Size = UDim2.new(0, 52, 0, 52)
    AvatarFrame.Position = UDim2.new(0, 8, 0, 8)
    AvatarFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    AvatarFrame.BorderSizePixel = 0
    AvatarFrame.Parent = ScreenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = AvatarFrame

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(100, 80, 200)
    stroke.Thickness = 2
    stroke.Parent = AvatarFrame

    local AvatarImg = Instance.new("ImageLabel")
    AvatarImg.Size = UDim2.new(1, 0, 1, 0)
    AvatarImg.Position = UDim2.new(0, 0, 0, 0)
    AvatarImg.BackgroundTransparency = 1
    AvatarImg.Image = "https://www.roblox.com/headshot-thumbnail/image?userId=16060333448&width=420&height=420&format=png"
    AvatarImg.ScaleType = Enum.ScaleType.Crop
    AvatarImg.Parent = AvatarFrame

    local imgCorner = Instance.new("UICorner")
    imgCorner.CornerRadius = UDim.new(1, 0)
    imgCorner.Parent = AvatarImg

    -- Nút bật/tắt UI (tròn, bên cạnh avatar)
    local ToggleBtn = Instance.new("TextButton")
    ToggleBtn.Size = UDim2.new(0, 28, 0, 28)
    ToggleBtn.Position = UDim2.new(0, 64, 0, 12)
    ToggleBtn.BackgroundColor3 = Color3.fromRGB(80, 60, 160)
    ToggleBtn.BorderSizePixel = 0
    ToggleBtn.Text = "👁"
    ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    ToggleBtn.TextSize = 14
    ToggleBtn.Font = Enum.Font.GothamBold
    ToggleBtn.Parent = ScreenGui

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(1, 0)
    btnCorner.Parent = ToggleBtn

    local UIVisible = true
    ToggleBtn.MouseButton1Click:Connect(function()
        UIVisible = not UIVisible
        Window:SetVisible(UIVisible)
        ToggleBtn.Text = UIVisible and "👁" or "🔒"
        ToggleBtn.BackgroundColor3 = UIVisible and Color3.fromRGB(80, 60, 160) or Color3.fromRGB(160, 60, 60)
    end)
end)

-- ===== TABS =====
local Tabs = {
    Farm      = Window:AddTab({ Title = "Farm",        Icon = "sword" }),
    Fruit = Window:AddTab({ Title = "Fruits", Icon = "cherry" }),
    Teleport  = Window:AddTab({ Title = "Teleport",    Icon = "map-pin" }),
    Setting   = Window:AddTab({ Title = "Setting",     Icon = "settings" }),
}

-- ===================================================
-- GLOBAL STATE & HELPERS
-- ===================================================
local CurrentTween    = nil
local _FarmPaused     = false   -- pause farm khi nhặt fruit / raid pirate
local BypassTP        = false
local StartBring      = false
local NeedAttacking   = false
local MonFarm         = ""
local Mon             = ""
local PosMon          = CFrame.new()
local FarmPos         = CFrame.new()
local DamageAura      = false
local NoAttackAnimation = false
local Quest3, Quest4  = false, false
local CakeBring       = false
local MaterialMon     = {}
local MaterialPos     = CFrame.new()
local RejoinRunning   = false

_G.SelectWeapon    = "Melee"
_G.SelectWeaponGun = ""
_G.SelectMaterial  = ""
_G.SelectBoss      = ""
_G.SelectIsland    = ""
_G.Fast_Delay      = 0.05
_G.WalkWater       = true
_G.StopTween       = false
_G.Clip            = false
_G.AutoRejoin30m   = false

-- ===== HELPER: HRP =====
local function HRP()
    return Plr.Character and Plr.Character:FindFirstChild("HumanoidRootPart")
end

-- ===== HELPER: topos (teleport) =====
local function topos(cf)
    pcall(function()
        local hrp = HRP()
        if hrp then hrp.CFrame = cf end
    end)
end
TP1 = topos

-- ===== HELPER: BTP (Bypass Teleport - gradual) =====
local function BTP(cf)
    pcall(function()
        local hrp = HRP()
        if not hrp then return end
        local dist = (hrp.Position - cf.Position).Magnitude
        local steps = math.max(1, math.floor(dist / 200))
        for i = 1, steps do
            if not hrp or not hrp.Parent then break end
            hrp.CFrame = hrp.CFrame:Lerp(cf, i/steps)
            task.wait(0.03)
        end
        hrp.CFrame = cf
    end)
end

-- ===== HELPER: StopCurrentTween =====
local function StopCurrentTween()
    if CurrentTween then
        pcall(function() CurrentTween:Cancel() end)
        CurrentTween = nil
    end
end

-- ===== HELPER: TweenTo =====
local function TweenTo(cf)
    local hrp = HRP()
    if not hrp then return end
    StopCurrentTween()
    local dist  = (hrp.Position - cf.Position).Magnitude
    local speed = 300
    local t     = math.max(0.1, dist / speed)
    CurrentTween = TweenService:Create(hrp, TweenInfo.new(t, Enum.EasingStyle.Linear), {CFrame = cf})
    CurrentTween:Play()
    CurrentTween.Completed:Wait()
end

-- ===== HELPER: CheckQuest =====
local function CheckQuest()
    pcall(function()
        if not Plr.PlayerGui.Main.Quest.Visible then
            ReplicatedStorage.Remotes.CommF_:InvokeServer("AbandonQuest")
        end
    end)
end

-- ===== HELPER: AutoHaki =====
local function AutoHaki()
    pcall(function()
        if _G.AutoHaki then
            ReplicatedStorage.Remotes.CommF_:InvokeServer("Buso", "Use")
            ReplicatedStorage.Remotes.CommF_:InvokeServer("Observation", "Use")
        end
    end)
end

-- ===== HELPER: EquipWeapon / UnEquipWeapon =====
local function EquipWeapon(name)
    if not name then return end
    pcall(function()
        local tool = Plr:WaitForChild("Backpack"):FindFirstChild(name)
        if tool then Plr.Character.Humanoid:EquipTool(tool) end
    end)
end

local function UnEquipWeapon()
    pcall(function()
        local tool = Plr.Character:FindFirstChildOfClass("Tool")
        if tool then Plr.Character.Humanoid:UnequipTools() end
    end)
end

-- ===== HELPER: GetWeaponInventory =====
local function GetWeaponInventory(name)
    return Plr.Backpack:FindFirstChild(name) or (Plr.Character and Plr.Character:FindFirstChild(name))
end

-- ===== HELPER: Bring =====
local function Bring(monName, cf)
    pcall(function()
        for _, v in pairs(workspace.Enemies:GetChildren()) do
            if v.Name == monName and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
                v.HumanoidRootPart.CFrame = cf
            end
        end
    end)
end

-- ===== HELPER: Skill / Click =====
local function Skill(key)
    VirtualInputManager:SendKeyEvent(true,  Enum.KeyCode[key], false, game)
    task.wait(0.05)
    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode[key], false, game)
end

local function Click()
    VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true,  game, 1)
    task.wait(0.05)
    VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 1)
end

-- ===== HELPER: FindWeapon =====
local function FindWeapon(wtype)
    for _, v in ipairs(Plr.Backpack:GetChildren()) do
        if v:IsA("Tool") then
            if wtype == "Melee"  and (v.ToolTip == "Melee"      or v.Name == "Combat") then return v.Name end
            if wtype == "Sword"  and v.ToolTip == "Sword"      then return v.Name end
            if wtype == "Gun"    and v.ToolTip == "Gun"         then return v.Name end
            if wtype == "Fruit"  and v.ToolTip == "Blox Fruit"  then return v.Name end
        end
    end
    return nil
end

-- ===== HELPER: AttackAllSkills =====
local function AttackAllSkills()
    for _, wtype in ipairs({"Melee","Sword","Fruit","Gun"}) do
        local w = FindWeapon(wtype)
        if w then
            EquipWeapon(w)
            Skill("Z") Skill("X")
            if wtype == "Fruit" then Skill("C") Skill("F") end
            if wtype == "Melee" then Skill("C") Skill("V") end
            Click()
        end
    end
end

-- ===== HELPER: TweenToPosition (Summon Tyrant) =====
local function TweenToPosition(cf)
    local hrp = HRP()
    if not hrp then return end
    local t = (hrp.Position - cf.Position).Magnitude / 300
    local tw = TweenService:Create(hrp, TweenInfo.new(t, Enum.EasingStyle.Linear), {CFrame = cf})
    tw:Play()
    tw.Completed:Wait()
end

-- ===== HELPER: attackGunEnemies =====
local function attackGunEnemies(name, range)
    pcall(function()
        for _, v in pairs(workspace.Enemies:GetChildren()) do
            if v.Name == name and v:FindFirstChild("HumanoidRootPart") and v:FindFirstChild("Humanoid") and v.Humanoid.Health > 0 then
                if (v.HumanoidRootPart.Position - HRP().Position).Magnitude <= (range or 50) then
                    VirtualUser:CaptureController()
                    VirtualUser:Button1Down(Vector2.new(1280, 672))
                end
            end
        end
    end)
end

-- ===== HELPER: Hop Server =====
local function GetNewServer()
    local Servers = {}
    pcall(function()
        local req  = game:HttpGet("https://games.roblox.com/v1/games/"..PlaceId.."/servers/Public?sortOrder=Asc&limit=100")
        local data = HttpService:JSONDecode(req)
        for _, server in pairs(data.data) do
            if server.playing < server.maxPlayers and server.id ~= JobId then
                table.insert(Servers, server.id)
            end
        end
    end)
    if #Servers > 0 then return Servers[math.random(1, #Servers)] end
end

local function Hop()
    pcall(function()
        local newServer = GetNewServer()
        if newServer then
            TeleportService:TeleportToPlaceInstance(PlaceId, newServer, Plr)
        else
            TeleportService:Teleport(PlaceId, Plr)
        end
    end)
end

-- ===== HELPER: InMyNetWork =====
local function InMyNetWork(part)
    if not isnetworkowner then
        return (part.Position - HRP().Position).Magnitude <= 320
    end
    return isnetworkowner(part)
end

-- ===================================================
-- WEAPON AUTO-SELECT
-- ===================================================
task.spawn(function()
    while task.wait() do
        pcall(function()
            local sel = _G.SelectWeapon
            if sel == "Gun" then
                for _, v in pairs(Plr.Backpack:GetChildren()) do
                    if v.ToolTip == "Gun" then _G.SelectWeapon = v.Name end
                end
            elseif sel == "Sword" then
                for _, v in pairs(Plr.Backpack:GetChildren()) do
                    if v.ToolTip == "Sword" then _G.SelectWeapon = v.Name end
                end
            elseif sel == "Fruit" or sel == "Blox Fruit" then
                for _, v in pairs(Plr.Backpack:GetChildren()) do
                    if v.ToolTip == "Blox Fruit" then _G.SelectWeapon = v.Name end
                end
            elseif sel == "Melee" then
                for _, v in pairs(Plr.Backpack:GetChildren()) do
                    if v.ToolTip == "Melee" then _G.SelectWeapon = v.Name end
                end
            end
        end)
    end
end)

-- Gun name tracker
task.spawn(function()
    pcall(function()
        while task.wait() do
            for _, v in pairs(Plr.Backpack:GetChildren()) do
                if v:IsA("Tool") and v:FindFirstChild("RemoteFunctionShoot") then
                    _G.SelectWeaponGun = v.Name
                end
            end
        end
    end)
end)

-- ===================================================
-- FAST ATTACK SYSTEM
-- ===================================================
local v2 = {
    game.ReplicatedStorage.Util,
    game.ReplicatedStorage.Common,
    game.ReplicatedStorage.Remotes,
    game.ReplicatedStorage.Assets,
    game.ReplicatedStorage.FX,
}
local u4, u5

local v1next = next
local v3 = nil
while true do
    local v6
    v3, v6 = v1next(v2, v3)
    if v3 == nil then break end
    local v7 = next
    local v8, v9 = v6:GetChildren()
    while true do
        local v10
        v9, v10 = v7(v8, v9)
        if v9 == nil then break end
        if v10:IsA('RemoteEvent') and v10:GetAttribute('Id') then
            u5 = v10:GetAttribute('Id')
            u4 = v10
        end
    end
    v6.ChildAdded:Connect(function(p11)
        if p11:IsA('RemoteEvent') and p11:GetAttribute('Id') then
            u5 = p11:GetAttribute('Id')
            u4 = p11
        end
    end)
end

task.spawn(function()
    while task.wait(0.0001) do
        if _G.AutoAttack then
            local _Character = Plr.Character
            local v13 = _Character and _Character:FindFirstChild('HumanoidRootPart')
            if not v13 then continue end

            local u17 = {}
            for _, container in ipairs({workspace.Enemies, workspace.Characters}) do
                for _, v22 in ipairs(container:GetChildren()) do
                    local _HRP = v22:FindFirstChild('HumanoidRootPart')
                    local _Hum = v22:FindFirstChild('Humanoid')
                    if v22 ~= _Character and _HRP and _Hum and _Hum.Health > 0
                        and (_HRP.Position - v13.Position).Magnitude <= 60 then
                        for _, v28 in ipairs(v22:GetChildren()) do
                            if v28:IsA('BasePart') and (_HRP.Position - v13.Position).Magnitude <= 60 then
                                u17[#u17+1] = {v22, v28}
                            end
                        end
                    end
                end
            end

            local _Tool = _Character:FindFirstChildOfClass('Tool')
            if #u17 > 0 and _Tool
                and (_Tool:GetAttribute('WeaponType') == 'Melee' or _Tool:GetAttribute('WeaponType') == 'Sword') then
                pcall(function()
                    require(game.ReplicatedStorage.Modules.Net):RemoteEvent('RegisterHit', true)
                    game.ReplicatedStorage.Modules.Net['RE/RegisterAttack']:FireServer()
                    local _Head = u17[1][1]:FindFirstChild('Head')
                    if _Head then
                        game.ReplicatedStorage.Modules.Net['RE/RegisterHit']:FireServer(
                            _Head, u17, {},
                            tostring(Plr.UserId):sub(2,4) .. tostring(coroutine.running()):sub(11,15)
                        )
                        cloneref(u4):FireServer(
                            string.gsub('RE/RegisterHit', '.', function(p31)
                                return string.char(bit32.bxor(string.byte(p31),
                                    math.floor(workspace:GetServerTimeNow()/10%10)+1))
                            end),
                            bit32.bxor(u5+909090, game.ReplicatedStorage.Modules.Net.seed:InvokeServer()*2),
                            _Head, u17
                        )
                    end
                end)
            end
        end
    end
end)

-- ===================================================
-- ▶ TAB: FARM
-- ===================================================
local FarmSection = Tabs.Farm

FarmSection:AddDropdown("WeaponSelect", {
    Title   = "Select Tool",
    Description = "Choose the weapon to use for farming",
    Values  = {"Melee","Sword","Gun","Blox Fruit"},
    Default = "Melee",
    Callback = function(v) _G.SelectWeapon = v end,
})

-- ─────────── SMART FARM PAUSE LOGIC ───────────
-- _FarmPaused = true ketika fruit spawn / raid pirate khi dùng farm Bone/Katakuri
local _FarmResumeFlag = false   -- cờ để biết cần resume

local function PauseFarm(reason)
    if not _FarmPaused then
        _FarmPaused = true
        _FarmResumeFlag = false
        -- print("[RoyxHub] Farm paused:", reason)
    end
end

local function ResumeFarm()
    _FarmPaused = false
    _FarmResumeFlag = true
    -- print("[RoyxHub] Farm resumed")
end

-- ─────────── AUTO PIRATES SEA ───────────
if World3 then
    FarmSection:AddSection("Auto Pirates Sea")
    FarmSection:AddToggle("AutoRaidPirate", {
        Title       = "Auto Pirates Sea",
        Description = "Farm Raid Pirate — pauses Bone/Katakuri farm when active",
        Default     = false,
        Callback    = function(v)
            _G.AutoRaidPirate = v
            if not v then
                StopCurrentTween()
            end
        end,
    })

    task.spawn(function()
        while task.wait() do
            if _G.AutoRaidPirate then
                pcall(function()
                    local raidPos = CFrame.new(-5496.17432, 313.768921, -2841.53027,
                        0.924894512, 7.37058015E-9, 0.380223751,
                        3.5881019E-8, 1, -1.06665446E-7,
                        -0.380223751, 1.12297109E-7, 0.924894512)

                    -- Pause Bone/Katakuri khi vào raid
                    if _G.FarmBone or _G.FarmCake then PauseFarm("Raid Pirate") end

                    if (CFrame.new(-5539.3115234375, 313.800537109375, -2972.372314453125).Position
                        - HRP().Position).Magnitude <= 500 then
                        for _, v in pairs(workspace.Enemies:GetChildren()) do
                            if _G.AutoRaidPirate and v:FindFirstChild("HumanoidRootPart")
                                and v:FindFirstChild("Humanoid") and v.Humanoid.Health > 0
                                and (v.HumanoidRootPart.Position - HRP().Position).Magnitude < 2000 then
                                repeat
                                    task.wait()
                                    AutoHaki()
                                    EquipWeapon(_G.SelectWeapon)
                                    NeedAttacking = true
                                    StartBring    = true
                                    v.HumanoidRootPart.CanCollide = false
                                    v.HumanoidRootPart.Size = Vector3.new(60, 60, 60)
                                    topos(v.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                until v.Humanoid.Health <= 0 or not v.Parent or not _G.AutoRaidPirate
                                NeedAttacking = false
                                StartBring    = false
                            end
                        end
                    elseif (raidPos.Position - HRP().Position).Magnitude <= 1500 then
                        TP1(raidPos)
                    else
                        TP1(raidPos)
                    end

                    -- Resume farm sau khi raid xong
                    if (_G.FarmBone or _G.FarmCake) and _FarmPaused then
                        ResumeFarm()
                    end
                end)
            end
        end
    end)
end

-- ─────────── AUTO FACTORY ───────────
if World2 then
    FarmSection:AddSection("Auto Factory")
    FarmSection:AddToggle("AutoFactory", {
        Title       = "Auto Factory",
        Description = "Spawns Every 1:30 [Hours, Minutes]",
        Default     = false,
        Callback    = function(v)
            _G.AutoFactory = v
            if not v then StopCurrentTween() end
        end,
    })
    task.spawn(function()
        while task.wait() do
            task.spawn(function()
                if _G.AutoFactory then
                    if workspace.Enemies:FindFirstChild("Core") then
                        for _, v in pairs(workspace.Enemies:GetChildren()) do
                            if v.Name == "Core" and v.Humanoid.Health > 0 then
                                repeat
                                    task.wait()
                                    AutoHaki()
                                    EquipWeapon(_G.SelectWeapon)
                                    topos(CFrame.new(448.46756, 199.356781, -441.389252))
                                    VirtualUser:CaptureController()
                                    VirtualUser:Button1Down(Vector2.new(1280, 672))
                                until v.Humanoid.Health <= 0 or not _G.AutoFactory
                            end
                        end
                    else
                        topos(CFrame.new(448.46756, 199.356781, -441.389252))
                    end
                end
            end)
        end
    end)
end

-- ─────────── AUTO FARM NEAREST ───────────
FarmSection:AddSection("Auto Farm")
FarmSection:AddToggle("AutoNear", {
    Title       = "Auto Farm Nearest",
    Description = "Auto Farm Nearest Mobs within 5000 studs",
    Default     = false,
    Callback    = function(v)
        _G.AutoNear = v
        if not v then StopCurrentTween() end
    end,
})
task.spawn(function()
    while task.wait() do
        if _G.AutoNear then
            pcall(function()
                for _, v in pairs(workspace.Enemies:GetChildren()) do
                    if v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart")
                        and v.Humanoid.Health > 0
                        and (HRP().Position - v.HumanoidRootPart.Position).Magnitude <= 5000 then
                        repeat
                            task.wait(_G.Fast_Delay)
                            StartBring = true
                            AutoHaki()
                            EquipWeapon(_G.SelectWeapon)
                            topos(v.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                            v.HumanoidRootPart.Size        = Vector3.new(60, 60, 60)
                            v.HumanoidRootPart.Transparency = 1
                            v.Humanoid.JumpPower           = 0
                            v.Humanoid.WalkSpeed           = 0
                            v.HumanoidRootPart.CanCollide  = false
                            FarmPos  = v.HumanoidRootPart.CFrame
                            MonFarm  = v.Name
                        until not _G.AutoNear or not v.Parent or v.Humanoid.Health <= 0
                        StartBring = false
                    end
                end
            end)
        end
    end
end)

-- ─────────── AUTO SAFE MODE ───────────
FarmSection:AddToggle("SafeMode", {
    Title   = "Auto Safe Mode",
    Default = false,
    Callback = function(v)
        _G.SafeMode = v
        if not v then StopCurrentTween() end
    end,
})
task.spawn(function()
    pcall(function()
        while task.wait() do
            if _G.SafeMode then
                local hrp = HRP()
                if hrp then hrp.CFrame = hrp.CFrame * CFrame.new(0, 200, 0) end
            end
        end
    end)
end)

-- ─────────── TYRANT OF THE SKIES (World3) ───────────
if World3 then
    FarmSection:AddSection("Tyrant of the Skies")

    local TyrantStatus = FarmSection:AddParagraph({
        Title   = "Eye Status",
        Content = "Loading...",
    })

    task.spawn(function()
        while task.wait(1) do
            pcall(function()
                local eyes = 0
                local eyeList = {
                    workspace.Map.TikiOutpost.IslandModel:FindFirstChild("Eye1"),
                    workspace.Map.TikiOutpost.IslandModel:FindFirstChild("Eye2"),
                    workspace.Map.TikiOutpost.IslandModel:FindFirstChild("Eye3"),
                    workspace.Map.TikiOutpost.IslandModel:FindFirstChild("Eye4"),
                }
                for _, e in ipairs(eyeList) do
                    if e and e:IsA("BasePart") and e.Transparency == 0 then eyes = eyes + 1 end
                end
                TyrantStatus:SetTitle("Eye Status: " .. eyes .. "/4 👁")
            end)
        end
    end)

    FarmSection:AddToggle("FarmDaiBan", {
        Title   = "Auto Farm Tyrant",
        Default = false,
        Callback = function(v)
            _G.FarmDaiBan = v
            if not v then StopCurrentTween() end
        end,
    })

    local tyrantPos = CFrame.new(-16194.0048828125, 155.21844482421875, 1420.719970703125)
    task.spawn(function()
        while task.wait() do
            if _G.FarmDaiBan then
                pcall(function()
                    if not workspace.Enemies:FindFirstChild("Tyrant of the Skies") then
                        local hasMob = false
                        for _, name in pairs({"Isle Outlaw","Island Boy","Isle Champion","Serpent Hunter","Skull Slayer"}) do
                            if workspace.Enemies:FindFirstChild(name) then hasMob = true; break end
                        end
                        if not hasMob then
                            local r = math.random(1,3)
                            if r == 1 then topos(CFrame.new(-1436.86011, 167.753616, -12296.9512))
                            elseif r == 2 then topos(CFrame.new(-2383.78979, 150.450592, -12126.4961))
                            else topos(CFrame.new(-2231.2793, 168.256653, -12845.7559)) end
                        else
                            for _, v in pairs(workspace.Enemies:GetChildren()) do
                                if (v.Name == "Isle Outlaw" or v.Name == "Island Boy" or v.Name == "Isle Champion"
                                    or v.Name == "Serpent Hunter" or v.Name == "Skull Slayer")
                                    and v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart")
                                    and v.Humanoid.Health > 0 then
                                    repeat
                                        task.wait()
                                        AutoHaki()
                                        EquipWeapon(_G.SelectWeapon)
                                        v.HumanoidRootPart.CanCollide = false
                                        v.Humanoid.WalkSpeed = 0
                                        StartBring = true
                                        v.HumanoidRootPart.Size = Vector3.new(50, 50, 50)
                                        PosMon   = v.HumanoidRootPart.CFrame
                                        MonFarm  = v.Name
                                        v.Head.CanCollide = false
                                        topos(v.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                        NeedAttacking = true
                                        -- Bring to spawn point
                                        if v.Name == "Isle Outlaw" then
                                            Bring(v.Name, CFrame.new(-16442.814453125, 116.138, -264.4637756347656))
                                        elseif v.Name == "Island Boy" then
                                            Bring(v.Name, CFrame.new(-16901.26171875, 84.0675, -192.889))
                                        elseif v.Name == "Isle Champion" then
                                            Bring(v.Name, CFrame.new(-16641.679, 235.782, 1031.282))
                                        elseif v.Name == "Serpent Hunter" then
                                            Bring(v.Name, CFrame.new(-16521.0625, 106.092, 1488.784, 0.469467044, 0, 0.882950008, 0, 1, 0, -0.882950008, 0, 0.469467044))
                                        elseif v.Name == "Skull Slayer" then
                                            Bring(v.Name, CFrame.new(-16855.043, 122.457253, 1478.15308, -0.999392271, 0, -0.0348687991, 0, 1, 0, 0.0348687991, 0, -0.999392271))
                                        end
                                    until not _G.FarmDaiBan or not v.Parent or v.Humanoid.Health <= 0
                                        or workspace.Map.CakeLoaf.BigMirror.Other.Transparency == 0
                                        or ReplicatedStorage:FindFirstChild("Tyrant of the Skies [Lv. 2600] [Raid Boss]")
                                        or workspace.Enemies:FindFirstChild("Tyrant of the Skies [Lv. 2600] [Raid Boss]")
                                    DamageAura = false
                                end
                            end
                        end
                        if BypassTP then
                            if (HRP().Position - tyrantPos.Position).Magnitude > 1500 then BTP(tyrantPos)
                            else topos(tyrantPos) end
                        else
                            topos(tyrantPos)
                        end
                        UnEquipWeapon()
                        topos(CFrame.new(-16194.0048828125, 155.21844482421875, 1420.719970703125))
                    else
                        for _, v in pairs(workspace.Enemies:GetChildren()) do
                            if v.Name == "Tyrant of the Skies" and v:FindFirstChild("Humanoid")
                                and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
                                repeat
                                    task.wait()
                                    AutoHaki()
                                    EquipWeapon(_G.SelectWeapon)
                                    v.HumanoidRootPart.CanCollide = false
                                    v.Humanoid.WalkSpeed = 0
                                    v.HumanoidRootPart.Size = Vector3.new(50, 50, 50)
                                    topos(v.HumanoidRootPart.CFrame * CFrame.new(0, 40, 0))
                                    NeedAttacking = true
                                until not _G.FarmDaiBan or not v.Parent or v.Humanoid.Health <= 0
                                task.wait(1)
                            end
                        end
                    end
                end)
            end
        end
    end)

    -- Summon Tyrant
    FarmSection:AddToggle("Farm8Binhs", {
        Title   = "Summon Tyrant Of The Skies",
        Default = false,
        Callback = function(v)
            _G.Farm8Binhs = v
            if not v then StopCurrentTween() end
        end,
    })

    local tyrantEyes = {
        CFrame.new(-16250.2354, 158.167007, 1313.01904, 0.999388874, 0, 0.0349550731, 0, 1, 0, -0.0349550731, 0, 0.999388874),
        CFrame.new(-16250.2354, 158.167007, 1313.01904, 0.999388874, 0, 0.0349550731, 0, 1, 0, -0.0349550731, 0, 0.999388874),
        CFrame.new(-16297.0596, 159.322998, 1317.224, -0.463313937, 0, 0.886194229, 0, 1, 0, -0.886194229, 0, -0.463313937),
        CFrame.new(-16335.0967, 159.334, 1324.88599, 0.999388874, 0, 0.0349550731, 0, 1, 0, -0.0349550731, 0, 0.999388874),
        CFrame.new(-16288.6094, 158.167007, 1470.36804, 0.999388874, 0, 0.0349550731, 0, 1, 0, -0.0349550731, 0, 0.999388874),
        CFrame.new(-16258.001, 156.761002, 1461.40405, 0.999388874, 0, 0.0349550731, 0, 1, 0, -0.0349550731, 0, 0.999388874),
        CFrame.new(-16245.4121, 158.436996, 1463.36597, -0.993159413, 0, 0.116766132, 0, 1, 0, -0.116766132, 0, -0.993159413),
        CFrame.new(-16212.4688, 158.167007, 1466.34399, 0.999388874, 0, 0.0349550731, 0, 1, 0, -0.0349550731, 0, 0.999388874),
    }

    task.spawn(function()
        while task.wait(1) do
            if _G.Farm8Binhs then
                for _, eyeCF in ipairs(tyrantEyes) do
                    if not _G.Farm8Binhs then break end
                    TweenToPosition(eyeCF * CFrame.new(0, 5, 0))
                    task.wait(0.5)
                    AttackAllSkills()
                    task.wait(3)
                end
            end
        end
    end)
end

-- ─────────── FARM BONES (World3) ───────────
if World3 then
    FarmSection:AddSection("Farm Bones")

    local BoneStatus = FarmSection:AddParagraph({ Title = "Bone Count", Content = "Loading..." })
    task.spawn(function()
        while task.wait(1) do
            pcall(function()
                local count = ReplicatedStorage.Remotes.CommF_:InvokeServer("Bones", "Check")
                BoneStatus:SetTitle("🦴 You Have: " .. tostring(count) .. " Bones")
            end)
        end
    end)

    FarmSection:AddToggle("FarmBone", {
        Title   = "Auto Farm Bones",
        Default = false,
        Callback = function(v)
            _G.FarmBone = v
            if not v then
                -- Stop tween khi tắt Farm Bone (vì dùng TweenTo bên trong)
                StopCurrentTween()
                _FarmPaused = false
            end
        end,
    })

    local boneBase = CFrame.new(-9508.5673828125, 142.1398468017578, 5737.3603515625)
    task.spawn(function()
        while task.wait() do
            if _G.FarmBone and World3 then
                -- Chờ nếu farm đang pause (đang nhặt fruit / raid)
                if _FarmPaused then task.wait(0.5); continue end
                pcall(function()
                    if not BypassTP then
                        TP1(boneBase)
                    elseif (HRP().Position - boneBase.Position).Magnitude > 2000 then
                        TP1(boneBase)
                        task.wait(0.1)
                        for _ = 1, 8 do
                            HRP().CFrame = boneBase
                            ReplicatedStorage.Remotes.CommF_:InvokeServer("SetSpawnPoint")
                            task.wait(0.1)
                        end
                    else
                        TP1(boneBase)
                    end

                    local boneNames = {"Reborn Skeleton","Living Zombie","Demonic Soul","Posessed Mummy"}
                    local hasBone = false
                    for _, n in ipairs(boneNames) do
                        if workspace.Enemies:FindFirstChild(n) then hasBone = true; break end
                    end

                    if not hasBone then
                        StartBring = false
                        topos(CFrame.new(-9506.234375, 172.130615234375, 6117.0771484375))
                        for _, v in pairs(ReplicatedStorage:GetChildren()) do
                            if v.Name == "Reborn Skeleton" or v.Name == "Living Zombie"
                                or v.Name == "Demonic Soul" or v.Name == "Posessed Mummy" then
                                topos(v.HumanoidRootPart.CFrame * CFrame.new(2, 20, 2))
                            end
                        end
                    else
                        for _, v in pairs(workspace.Enemies:GetChildren()) do
                            if (v.Name == "Reborn Skeleton" or v.Name == "Living Zombie"
                                or v.Name == "Demonic Soul" or v.Name == "Posessed Mummy")
                                and v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart")
                                and v.Humanoid.Health > 0 then
                                repeat
                                    -- Pause check mỗi frame
                                    if _FarmPaused then task.wait(0.3); continue end
                                    task.wait()
                                    AutoHaki()
                                    NoAttackAnimation = true
                                    NeedAttacking     = true
                                    EquipWeapon(_G.SelectWeapon)
                                    v.HumanoidRootPart.CanCollide = false
                                    v.Humanoid.WalkSpeed = 0
                                    v.Head.CanCollide   = false
                                    StartBring = true
                                    MonFarm    = v.Name
                                    PosMon     = v.HumanoidRootPart.CFrame
                                    topos(v.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                    sethiddenproperty(Plr, "SimulationRadius", math.huge)
                                until not _G.FarmBone or not v.Parent or v.Humanoid.Health <= 0
                            end
                        end
                    end
                end)
            end
        end
    end)

    -- Auto Kill Soul Reaper
    FarmSection:AddToggle("AutoHallow", {
        Title   = "Auto Kill Soul Reaper",
        Default = false,
        Callback = function(v)
            _G.Hallow = v
            if not v then StopCurrentTween() end
        end,
    })
    task.spawn(function()
        while task.wait() do
            if _G.Hallow then
                pcall(function()
                    if not workspace.Enemies:FindFirstChild("Soul Reaper") then
                        if Plr.Backpack:FindFirstChild("Hallow Essence") or (Plr.Character and Plr.Character:FindFirstChild("Hallow Essence")) then
                            repeat TP1(CFrame.new(-8932.322265625, 146.83154296875, 6062.55078125)); task.wait()
                            until (CFrame.new(-8932.322265625, 146.83154296875, 6062.55078125).Position - HRP().Position).Magnitude <= 8
                            EquipWeapon("Hallow Essence")
                        elseif ReplicatedStorage:FindFirstChild("Soul Reaper") then
                            TP1(ReplicatedStorage:FindFirstChild("Soul Reaper").HumanoidRootPart.CFrame * CFrame.new(2, 20, 2))
                        end
                    else
                        for _, v in pairs(workspace.Enemies:GetChildren()) do
                            if string.find(v.Name, "Soul Reaper") then
                                repeat
                                    task.wait()
                                    EquipWeapon(_G.SelectWeapon)
                                    AutoHaki()
                                    v.HumanoidRootPart.Size = Vector3.new(50, 50, 50)
                                    topos(v.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                    VirtualUser:CaptureController()
                                    VirtualUser:Button1Down(Vector2.new(1280, 670))
                                    v.HumanoidRootPart.Transparency = 1
                                until v.Humanoid.Health <= 0 or not _G.Hallow
                            end
                        end
                    end
                end)
            end
        end
    end)

    -- Auto Trade Bones
    FarmSection:AddToggle("AutoTradeBones", {
        Title   = "Auto Trade Bones",
        Default = false,
        Callback = function(v)
            _G.Rdbone = v
            if not v then StopCurrentTween() end
        end,
    })
    task.spawn(function()
        while task.wait(0.1) do
            if _G.Rdbone then
                ReplicatedStorage.Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)
            end
        end
    end)

    -- Auto Pray
    FarmSection:AddToggle("AutoPray", {
        Title   = "Auto Pray",
        Default = false,
        Callback = function(v)
            _G.Pray = v
            if not v then StopCurrentTween() end
        end,
    })
    task.spawn(function()
        pcall(function()
            while task.wait(0.1) do
                if _G.Pray then
                    TP1(CFrame.new(-8652.99707, 143.450119, 6170.50879, -0.983064115, -2.48005533E-10, 0.18326205, -1.78910387E-9, 1, -8.24392288E-9, -0.18326205, -8.43218029E-9, -0.983064115))
                    task.wait()
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("gravestoneEvent", 1)
                end
            end
        end)
    end)

    -- Auto Try Luck
    FarmSection:AddToggle("AutoTryLuck", {
        Title   = "Auto Try Luck",
        Default = false,
        Callback = function(v)
            _G.Trylux = v
            if not v then StopCurrentTween() end
        end,
    })
    task.spawn(function()
        pcall(function()
            while task.wait(0.1) do
                if _G.Trylux then
                    TP1(CFrame.new(-8652.99707, 143.450119, 6170.50879, -0.983064115, -2.48005533E-10, 0.18326205, -1.78910387E-9, 1, -8.24392288E-9, -0.18326205, -8.43218029E-9, -0.983064115))
                    task.wait()
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("gravestoneEvent", 2)
                end
            end
        end)
    end)
end

-- ─────────── KATAKURI (World3) ───────────
if World3 then
    FarmSection:AddSection("Katakuri")

    local CakePrinceStatus = FarmSection:AddParagraph({ Title = "Cake Prince Progress", Content = "Loading..." })
    task.spawn(function()
        while task.wait(1) do
            pcall(function()
                local result = ReplicatedStorage.Remotes.CommF_:InvokeServer("CakePrinceSpawner")
                local len = string.len(result)
                if len == 88 then
                    CakePrinceStatus:SetTitle("🎂 Killed: " .. string.sub(result, 39, 41) .. " / 500")
                elseif len == 87 then
                    CakePrinceStatus:SetTitle("🎂 Killed: " .. string.sub(result, 39, 40) .. " / 500")
                elseif len == 86 then
                    CakePrinceStatus:SetTitle("🎂 Killed: " .. string.sub(result, 39, 39) .. " / 500")
                else
                    CakePrinceStatus:SetTitle("👑 Prince King Spawned!")
                end
            end)
        end
    end)

    FarmSection:AddToggle("FarmCake", {
        Title   = "Farm Katakuri",
        Default = false,
        Callback = function(v)
            _G.FarmCake = v
            if not v then
                -- Stop tween khi tắt Farm Katakuri (Tween đang dùng)
                StopCurrentTween()
                _FarmPaused = false
            end
        end,
    })

    local kataCF = CFrame.new(-2130.80712890625, 69.95634460449219, -12327.83984375)
    task.spawn(function()
        while task.wait() do
            if _G.FarmCake then
                -- Chờ nếu pause
                if _FarmPaused then task.wait(0.5); continue end
                pcall(function()
                    if not workspace.Enemies:FindFirstChild("Cake Prince") then
                        local hasMob = false
                        for _, n in pairs({"Cookie Crafter","Cake Guard","Baking Staff","Head Baker"}) do
                            if workspace.Enemies:FindFirstChild(n) then hasMob = true; break end
                        end
                        if hasMob then
                            for _, v in pairs(workspace.Enemies:GetChildren()) do
                                if (v.Name == "Cookie Crafter" or v.Name == "Cake Guard"
                                    or v.Name == "Baking Staff" or v.Name == "Head Baker")
                                    and v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart")
                                    and v.Humanoid.Health > 0 then
                                    repeat
                                        if _FarmPaused then task.wait(0.3); continue end
                                        task.wait()
                                        AutoHaki()
                                        EquipWeapon(_G.SelectWeapon)
                                        v.HumanoidRootPart.CanCollide = false
                                        v.Humanoid.WalkSpeed = 0
                                        StartBring = true
                                        v.HumanoidRootPart.Size = Vector3.new(50, 50, 50)
                                        PosMon   = v.HumanoidRootPart.CFrame
                                        MonFarm  = v.Name
                                        v.Head.CanCollide = false
                                        topos(v.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                        NeedAttacking = true
                                        if v.Name == "Cookie Crafter" then
                                            Bring(v.Name, CFrame.new(-2212.88965, 37.0051041, -11969.2568, 0.458114207, 0, -0.888893366, 0, 1, 0, 0.888893366, 0, 0.458114207))
                                        elseif v.Name == "Cake Guard" then
                                            Bring(v.Name, CFrame.new(-1693.98047, 35.2188225, -12436.8438, -0.716115236, 0, -0.697982132, 0, 1, 0, 0.697982132, 0, -0.716115236))
                                        elseif v.Name == "Baking Staff" then
                                            Bring(v.Name, CFrame.new(-1980.4375, 34.6653099, -12983.8408, -0.254338264, 0, -0.967115223, 0, 1, 0, 0.967115223, 0, -0.254338264))
                                        elseif v.Name == "Head Baker" then
                                            Bring(v.Name, CFrame.new(-2151.37793, 51.0095749, -13033.3975, -0.996587753, 0, 0.0825396702, 0, 1, 0, -0.0825396702, 0, -0.996587753))
                                        end
                                    until not _G.FarmCake or not v.Parent or v.Humanoid.Health <= 0
                                        or workspace.Map.CakeLoaf.BigMirror.Other.Transparency == 0
                                        or ReplicatedStorage:FindFirstChild("Cake Prince [Lv. 2300] [Raid Boss]")
                                        or workspace.Enemies:FindFirstChild("Cake Prince [Lv. 2300] [Raid Boss]")
                                    DamageAura = false
                                end
                            end
                        else
                            local r = math.random(1,3)
                            if r == 1 then topos(CFrame.new(-1436.86011, 167.753616, -12296.9512))
                            elseif r == 2 then topos(CFrame.new(-2383.78979, 150.450592, -12126.4961))
                            else topos(CFrame.new(-2231.2793, 168.256653, -12845.7559)) end
                        end
                        if BypassTP then
                            if (HRP().Position - kataCF.Position).Magnitude <= 1500 then topos(kataCF)
                            else BTP(kataCF) end
                        else
                            topos(kataCF)
                        end
                        UnEquipWeapon()
                        topos(CFrame.new(-2130.80712890625, 69.95634460449219, -12327.83984375))
                    else
                        for _, v in pairs(workspace.Enemies:GetChildren()) do
                            if v.Name == "Cake Prince" and v:FindFirstChild("Humanoid")
                                and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
                                repeat
                                    if _FarmPaused then task.wait(0.3); continue end
                                    task.wait()
                                    AutoHaki()
                                    EquipWeapon(_G.SelectWeapon)
                                    v.HumanoidRootPart.CanCollide = false
                                    v.Humanoid.WalkSpeed = 0
                                    v.HumanoidRootPart.Size = Vector3.new(50, 50, 50)
                                    if workspace._WorldOrigin:FindFirstChild("Ring")
                                        or workspace._WorldOrigin:FindFirstChild("Fist")
                                        or workspace._WorldOrigin:FindFirstChild("MochiSwirl") then
                                        topos(v.HumanoidRootPart.CFrame * CFrame.new(0, -40, 0))
                                    else
                                        topos(v.HumanoidRootPart.CFrame * CFrame.new(4, 10, 10))
                                    end
                                    NeedAttacking = true
                                until not _G.FarmCake or not v.Parent or v.Humanoid.Health <= 0
                                task.wait(1)
                            end
                        end
                    end
                end)
            end
        end
    end)

    -- Farm Katakuri V2
    FarmSection:AddToggle("FullyKatakuri", {
        Title   = "Farm Katakuri V2 (Full Auto)",
        Default = false,
        Callback = function(v)
            _G.Fullykatakuri = v
            if not v then StopCurrentTween() end
        end,
    })

    task.spawn(function()
        while task.wait() do
            if _G.Fullykatakuri then
                pcall(function()
                    if not GetWeaponInventory("God's Chalice") then
                        if GetWeaponInventory("Sweet Chalice") then
                            if string.find(ReplicatedStorage.Remotes.CommF_:InvokeServer("CakePrinceSpawner"), "Do you want to open the portal now?") then
                                ReplicatedStorage.Remotes.CommF_:InvokeServer("CakePrinceSpawner")
                            elseif workspace.Enemies:FindFirstChild("Baking Staff") or workspace.Enemies:FindFirstChild("Head Baker")
                                or workspace.Enemies:FindFirstChild("Cake Guard") or workspace.Enemies:FindFirstChild("Cookie Crafter") then
                                for _, v in pairs(workspace.Enemies:GetChildren()) do
                                    if (v.Name == "Baking Staff" or v.Name == "Head Baker" or v.Name == "Cake Guard" or v.Name == "Cookie Crafter")
                                        and v.Humanoid.Health > 0 then
                                        repeat
                                            task.wait()
                                            AutoHaki()
                                            EquipWeapon(_G.SelectWeapon)
                                            PosMon = v.HumanoidRootPart.CFrame
                                            topos(v.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                            v.HumanoidRootPart.CanCollide = false
                                            v.Humanoid.WalkSpeed = 0
                                            v.Head.CanCollide    = false
                                            v.HumanoidRootPart.Size = Vector3.new(70, 70, 70)
                                            StartBring = false
                                            MonFarm    = v.Name
                                            VirtualUser:CaptureController()
                                            VirtualUser:Button1Down(Vector2.new(1280, 672))
                                        until not _G.Fullykatakuri or ReplicatedStorage:FindFirstChild("Cake Prince")
                                            or not v.Parent or v.Humanoid.Health <= 0
                                    end
                                end
                            else
                                CakeBring = false; StartBring = false
                                topos(CFrame.new(-1820.0634765625, 210.74781799316406, -12297.49609375))
                            end
                        elseif ReplicatedStorage:FindFirstChild("Dough King") or workspace.Enemies:FindFirstChild("Dough King") then
                            if not workspace.Enemies:FindFirstChild("Dough King") then
                                topos(CFrame.new(-2009.2802734375, 4532.97216796875, -14937.3076171875))
                            else
                                for _, v in pairs(workspace.Enemies:GetChildren()) do
                                    if v.Name == "Dough King" then
                                        repeat
                                            task.wait()
                                            AutoHaki()
                                            EquipWeapon(_G.SelectWeapon)
                                            v.HumanoidRootPart.Size = Vector3.new(70, 70, 70)
                                            v.HumanoidRootPart.CanCollide = false
                                            StartBring = false
                                            topos(v.HumanoidRootPart.CFrame * CFrame.new(0, -40, 0))
                                            VirtualUser:CaptureController()
                                            VirtualUser:Button1Down(Vector2.new(1280, 672))
                                        until not _G.Fullykatakuri or not v.Parent or v.Humanoid.Health <= 0
                                    end
                                end
                            end
                        elseif GetWeaponInventory("Red Key") then
                            ReplicatedStorage.Remotes.CommF_:InvokeServer("CakeScientist", "Check")
                        elseif not Plr.PlayerGui.Main.Quest.Visible then
                            task.wait(0.5)
                            ReplicatedStorage.Remotes.CommF_:InvokeServer("EliteHunter")
                        end
                    elseif string.find(ReplicatedStorage.Remotes.CommF_:InvokeServer("SweetChaliceNpc"), "Where") then
                        ReplicatedStorage.Remotes.CommF_:InvokeServer("SweetChaliceNpc")
                    end
                end)
            end
        end
    end)

    -- Skull Guitar Quest
    FarmSection:AddSection("Quest Skull Guitar")
    FarmSection:AddToggle("AutoSkullGuitar", {
        Title   = "Auto Skull Guitar",
        Default = false,
        Callback = function(v)
            _G.AutoSkullGuitar = v
            if not v then StopCurrentTween() end
        end,
    })

    task.spawn(function()
        while task.wait() do
            if _G.AutoSkullGuitar then
                pcall(function()
                    if not GetWeaponInventory("Skull Guitar") then
                        local hrp = HRP()
                        if hrp and (Vector3.new(-9681.458, 6.139, 6341.372) - hrp.Position).Magnitude <= 5000 then
                            if workspace.NPCs:FindFirstChild("Skeleton Machine") then
                                ReplicatedStorage.Remotes.CommF:InvokeServer("soulGuitarBuy", true)
                            else
                                local castle = workspace.Map:FindFirstChild("Haunted Castle")
                                if not castle or castle.Candle1.Transparency ~= 0 then
                                    if not castle or not castle.Tablet or not castle.Tablet:FindFirstChild("Segment1") then
                                        if workspace.NPCs:FindFirstChild("Ghost") then
                                            ReplicatedStorage.Remotes.CommF:InvokeServer("GuitarPuzzleProgress","Ghost")
                                        end
                                        local enemies = workspace:FindFirstChild("Enemies")
                                        if enemies and enemies:FindFirstChild("Living Zombie") then
                                            for _, v in pairs(enemies:GetChildren()) do
                                                if v:FindFirstChild("HumanoidRootPart") and v:FindFirstChild("Humanoid")
                                                    and v.Humanoid.Health > 0 and v.Name == "Living Zombie" then
                                                    AutoHaki()
                                                    EquipWeapon(_G.SelectWeapon)
                                                    v.HumanoidRootPart.Size = Vector3.new(60,60,60)
                                                    v.HumanoidRootPart.Transparency = 1
                                                    v.Humanoid.JumpPower = 0
                                                    v.Humanoid.WalkSpeed = 0
                                                    v.HumanoidRootPart.CanCollide = false
                                                    v.HumanoidRootPart.CFrame = hrp.CFrame * CFrame.new(0,20,0)
                                                    topos(CFrame.new(-10160.787, 138.662, 5955.031))
                                                    task.wait(0.5)
                                                    VirtualUser:CaptureController()
                                                    VirtualUser:Button1Down(Vector2.new(1280,672))
                                                end
                                            end
                                        else
                                            topos(CFrame.new(-10160.787, 138.662, 5955.031))
                                        end
                                    else
                                        local labPuzzle = castle:FindFirstChild("Lab Puzzle")
                                        if labPuzzle and labPuzzle.ColorFloor.Model.Part1:FindFirstChild("ClickDetector") then
                                            Quest4 = true
                                            topos(CFrame.new(-9553.599, 65.623, 6041.588))
                                            task.wait(1)
                                            for _, idx in ipairs({3,4,4,4,6,6,8,10,10,10}) do
                                                local p = labPuzzle.ColorFloor.Model:FindFirstChild("Part"..idx)
                                                if p and p:FindFirstChild("ClickDetector") then
                                                    topos(p.CFrame); task.wait(1)
                                                    fireclickdetector(p.ClickDetector); task.wait(0.5)
                                                end
                                            end
                                        else Quest3 = true end
                                    end
                                else
                                    local pl1 = castle:FindFirstChild("Placard1")
                                    if pl1 and pl1.Left.Part.Transparency == 0 then
                                        Quest2 = true
                                        topos(CFrame.new(-8762.691, 176.847, 6171.308))
                                        task.wait(1)
                                        for i = 7, 1, -1 do
                                            local pln = castle:FindFirstChild("Placard"..i)
                                            if pln and pln:FindFirstChild("Left") and pln.Left:FindFirstChild("ClickDetector") then
                                                fireclickdetector(pln.Left.ClickDetector); task.wait(0.5)
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    elseif not string.find(ReplicatedStorage.Remotes.CommF:InvokeServer("gravestoneEvent",2), "Error") then
                        if string.find(ReplicatedStorage.Remotes.CommF:InvokeServer("gravestoneEvent",2), "Nothing") then
                            -- waiting for full moon
                        else
                            ReplicatedStorage.Remotes.CommF:InvokeServer("gravestoneEvent", 2, true)
                        end
                    else
                        topos(CFrame.new(-8653.206, 140.985, 6160.033))
                    end
                end)
            end
        end
    end)

    -- Kill Elite Hunter
    FarmSection:AddToggle("AutoEliteHunter", {
        Title   = "Kill Elite Hunter",
        Default = false,
        Callback = function(v)
            _G.AutoElitehunter = v
            if not v then StopCurrentTween() end
        end,
    })
    task.spawn(function()
        while task.wait() do
            if _G.AutoElitehunter and World3 then
                pcall(function()
                    if Plr.PlayerGui.Main.Quest.Visible then
                        local qtitle = Plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text
                        if string.find(qtitle,"Diablo") or string.find(qtitle,"Deandre") or string.find(qtitle,"Urban") then
                            if workspace.Enemies:FindFirstChild("Diablo") or workspace.Enemies:FindFirstChild("Deandre") or workspace.Enemies:FindFirstChild("Urban") then
                                for _, v in pairs(workspace.Enemies:GetChildren()) do
                                    if (v.Name=="Diablo" or v.Name=="Deandre" or v.Name=="Urban")
                                        and v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart")
                                        and v.Humanoid.Health > 0 then
                                        repeat
                                            task.wait()
                                            AutoHaki()
                                            EquipWeapon(_G.SelectWeapon)
                                            NeedAttacking = true; StartBring = true
                                            v.HumanoidRootPart.CanCollide = false
                                            v.Humanoid.WalkSpeed = 0
                                            topos(v.HumanoidRootPart.CFrame * CFrame.new(0,30,0))
                                            VirtualUser:CaptureController()
                                            VirtualUser:Button1Down(Vector2.new(1280,672))
                                            sethiddenproperty(Plr, "SimulationRadius", math.huge)
                                        until not _G.AutoElitehunter or v.Humanoid.Health <= 0 or not v.Parent
                                    end
                                end
                            else
                                for _, name in ipairs({"Diablo","Deandre","Urban"}) do
                                    if ReplicatedStorage:FindFirstChild(name) then
                                        TP1(ReplicatedStorage:FindFirstChild(name).HumanoidRootPart.CFrame * CFrame.new(2,20,2)); break
                                    end
                                end
                            end
                        else
                            ReplicatedStorage.Remotes.CommF_:InvokeServer("EliteHunter")
                        end
                    else
                        task.wait(0.5)
                        ReplicatedStorage.Remotes.CommF_:InvokeServer("EliteHunter")
                    end
                end)
            end
        end
    end)

    -- Rip Indra
    FarmSection:AddSection("Boss Rip Indra")
    FarmSection:AddToggle("RipIndraKill", {
        Title   = "Auto Kill Rip Indra",
        Default = false,
        Callback = function(v)
            _G.RipIndraKill = v
            if not v then StopCurrentTween() end
        end,
    })
    local indraPos = CFrame.new(-5344.822265625, 423.98541259766, -2725.0930175781)
    task.spawn(function()
        pcall(function()
            while task.wait() do
                if _G.RipIndraKill then
                    if not workspace.Enemies:FindFirstChild("rip_indra True Form") and not workspace.Enemies:FindFirstChild("rip_indra") then
                        TP1(indraPos)
                        TP1(CFrame.new(-5344.822265625, 423.98541259766, -2725.0930175781))
                    else
                        for _, v in pairs(workspace.Enemies:GetChildren()) do
                            if (v.Name == "rip_indra True Form" or v.Name == "rip_indra")
                                and v.Humanoid.Health > 0 and v:IsA("Model")
                                and v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") then
                                repeat
                                    task.wait()
                                    pcall(function()
                                        AutoHaki()
                                        EquipWeapon(_G.SelectWeapon)
                                        v.HumanoidRootPart.CanCollide = false
                                        v.HumanoidRootPart.Size = Vector3.new(50,50,50)
                                        topos(v.HumanoidRootPart.CFrame * CFrame.new(0,-40,0))
                                        VirtualUser:CaptureController()
                                        VirtualUser:Button1Down(Vector2.new(1280,670), workspace.CurrentCamera.CFrame)
                                    end)
                                until not _G.RipIndraKill or v.Humanoid.Health <= 0
                            end
                        end
                    end
                end
            end
        end)
    end)

    -- Auto Haki Colors
    FarmSection:AddToggle("AutoBuyEnchancementColour", {
        Title   = "Auto Haki Colors",
        Default = false,
        Callback = function(v)
            _G.AutoBuyEnchancementColour = v
            if not v then StopCurrentTween() end
        end,
    })
    task.spawn(function()
        while task.wait() do
            if _G.AutoBuyEnchancementColour then
                ReplicatedStorage.Remotes.CommF_:InvokeServer("ColorsDealer", "2")
            end
        end
    end)
end

-- ─────────── AUTO FARM CHEST & BERRY ───────────
FarmSection:AddSection("Auto Farm Chest & Berry")

FarmSection:AddToggle("AutoCollectBerry", {
    Title   = "Auto Collect Berry",
    Default = false,
    Callback = function(v)
        _G.CollectBerry = v
        if not v then StopCurrentTween() end
    end,
})
task.spawn(function()
    while task.wait() do
        if _G.CollectBerry then
            pcall(function()
                local pos = (Plr.Character or Plr.CharacterAdded:Wait()):GetPivot().Position
                local tagged = CollectionService:GetTagged("BerryBush")
                local bestDist = math.huge
                local bestBush, bestAttr = nil, nil
                for _, bush in ipairs(tagged) do
                    for attr in pairs(bush:GetAttributes()) do
                        local d = (bush.Parent:GetPivot().Position - pos).Magnitude
                        if d < bestDist then bestDist = d; bestBush = bush; bestAttr = attr end
                    end
                end
                if bestBush and bestAttr then
                    local p3 = bestBush.Parent:GetPivot().Position
                    TP1(CFrame.new(p3 + Vector3.new(0,2,0))); task.wait(0.5)
                    local part = bestBush.Parent:FindFirstChild(bestAttr)
                    if part and part:IsA("BasePart") then
                        TP1(part.CFrame + Vector3.new(0,1,0)); task.wait(0.3)
                        VirtualInputManager:SendKeyEvent(true,  Enum.KeyCode.E, false, game); task.wait(0.1)
                        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
                    end
                elseif _G.CollectBerryHop then
                    Hop()
                end
            end)
        end
    end
end)

FarmSection:AddToggle("FarmChestTween", {
    Title   = "Auto Farm Chest [Tween]",
    Default = false,
    Callback = function(v)
        _G.FarmChest = v
        if not v then StopCurrentTween() end
    end,
})
task.spawn(function()
    while task.wait() do
        if _G.FarmChest then
            pcall(function()
                local pos   = (Plr.Character or Plr.CharacterAdded:Wait()):GetPivot().Position
                local tagged = CollectionService:GetTagged("_ChestTagged")
                local best, bestD = nil, math.huge
                for _, chest in ipairs(tagged) do
                    if not chest:GetAttribute("IsDisabled") then
                        local d = (chest:GetPivot().Position - pos).Magnitude
                        if d < bestD then bestD = d; best = chest end
                    end
                end
                if best then
                    topos(CFrame.new(best:GetPivot().Position))
                end
            end)
        end
    end
end)

local ChestBypass = false
FarmSection:AddToggle("FarmChestBypass", {
    Title   = "Auto Farm Chest [Bypass]",
    Default = false,
    Callback = function(v)
        ChestBypass = v
        -- Không cần StopTween (không dùng TweenService ở đây)
    end,
})
task.spawn(function()
    while task.wait() do
        if ChestBypass then
            local character   = Plr.Character or Plr.CharacterAdded:Wait()
            local startTick   = tick()
            while ChestBypass and (tick() - startTick) < 4 do
                character      = Plr.Character or Plr.CharacterAdded:Wait()
                local charPos  = character:GetPivot().Position
                local chests   = CollectionService:GetTagged("_ChestTagged")
                local closest, dist = nil, math.huge
                for _, chest in ipairs(chests) do
                    if not chest:GetAttribute("IsDisabled") then
                        local d = (chest:GetPivot().Position - charPos).Magnitude
                        if d < dist then dist = d; closest = chest end
                    end
                end
                if closest then
                    character:PivotTo(CFrame.new(closest:GetPivot().Position)); task.wait(0.2)
                else break end
            end
            if ChestBypass and Plr.Character then
                Plr.Character:BreakJoints()
                Plr.CharacterAdded:Wait()
            end
        end
    end
end)

-- ─────────── BOSS FARM ───────────
FarmSection:AddSection("Boss Farm")

local BossSpawnStatus = FarmSection:AddParagraph({ Title = "Boss Spawn Status", Content = "Initializing..." })
task.spawn(function()
    while task.wait(1) do
        pcall(function()
            if _G.SelectBoss and (ReplicatedStorage:FindFirstChild(_G.SelectBoss) or workspace.Enemies:FindFirstChild(_G.SelectBoss)) then
                BossSpawnStatus:SetTitle("✅ Status: Boss Spawned!")
            else
                BossSpawnStatus:SetTitle("❌ Status: Boss Not Spawned")
            end
        end)
    end
end)

local bossList = {}
if World1 then
    bossList = {"The Gorilla King","Bobby","Yeti","Mob Leader","Vice Admiral","Warden","Chief Warden",
        "Swan","Magma Admiral","Fishman Lord","Wysper","Thunder God","Cyborg","Saber Expert"}
elseif World2 then
    bossList = {"Diamond","Jeremy","Fajita","Don Swan","Smoke Admiral","Cursed Captain",
        "Darkbeard","Order","Awakened Ice Admiral","Tide Keeper"}
elseif World3 then
    bossList = {"","Tyrant of the Skies","Stone","Island Empress","Kilo Admiral","Captain Elephant",
        "Beautiful Pirate","rip_indra True Form","Longma","Soul Reaper","Cake Queen"}
end

FarmSection:AddDropdown("BossSelect", {
    Title   = "Boss List",
    Values  = bossList,
    Default = bossList[1],
    Callback = function(v) _G.SelectBoss = v end,
})
FarmSection:AddToggle("AutoBoss", {
    Title   = "Auto Kill Boss Selected",
    Default = false,
    Callback = function(v)
        _G.AutoBoss = v
        if not v then StopCurrentTween() end
    end,
})
task.spawn(function()
    while task.wait() do
        if _G.AutoBoss and _G.SelectBoss and _G.SelectBoss ~= "" then
            pcall(function()
                if not workspace.Enemies:FindFirstChild(_G.SelectBoss) then
                    if ReplicatedStorage:FindFirstChild(_G.SelectBoss) then
                        topos(ReplicatedStorage:FindFirstChild(_G.SelectBoss).HumanoidRootPart.CFrame * CFrame.new(5,10,2))
                    end
                else
                    for _, v in pairs(workspace.Enemies:GetChildren()) do
                        if v.Name == _G.SelectBoss and v:FindFirstChild("Humanoid")
                            and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
                            repeat
                                task.wait()
                                AutoHaki()
                                EquipWeapon(_G.SelectWeapon)
                                v.HumanoidRootPart.CanCollide = false
                                v.Humanoid.WalkSpeed = 0
                                v.HumanoidRootPart.Size = Vector3.new(80,80,80)
                                topos(v.HumanoidRootPart.CFrame * CFrame.new(0,30,0))
                                sethiddenproperty(Plr, "SimulationRadius", math.huge)
                            until not _G.AutoBoss or not v.Parent or v.Humanoid.Health <= 0
                        end
                    end
                end
            end)
        end
    end
end)

-- ─────────── GREYBEARD ───────────
FarmSection:AddSection("Boss Greybeard")
FarmSection:AddToggle("AutoGreybeard", {
    Title   = "Kill Greybeard",
    Default = false,
    Callback = function(v)
        _G.Greybeard = v
        if not v then StopCurrentTween() end
    end,
})
task.spawn(function()
    while task.wait() do
        if _G.Greybeard then
            pcall(function()
                if workspace.Enemies:FindFirstChild("Greybeard") then
                    for _, v in pairs(workspace.Enemies:GetChildren()) do
                        if v.Name == "Greybeard" and v:FindFirstChild("Humanoid")
                            and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
                            repeat
                                task.wait()
                                AutoHaki()
                                EquipWeapon(_G.SelectWeapon)
                                v.HumanoidRootPart.CanCollide = false
                                v.Humanoid.WalkSpeed = 0
                                v.HumanoidRootPart.Size = Vector3.new(50,50,50)
                                topos(v.HumanoidRootPart.CFrame * CFrame.new(0,30,0))
                                VirtualUser:CaptureController()
                                VirtualUser:Button1Down(Vector2.new(1280,672))
                                sethiddenproperty(Plr, "SimulationRadius", math.huge)
                            until not _G.Greybeard or not v.Parent or v.Humanoid.Health <= 0
                        end
                    end
                else
                    topos(CFrame.new(-5023.38330078125, 28.65203285217285, 4332.3818359375))
                    if not ReplicatedStorage:FindFirstChild("Greybeard") then
                        if _G.Greybeardhop then Hop() end
                    else
                        topos(ReplicatedStorage:FindFirstChild("Greybeard").HumanoidRootPart.CFrame * CFrame.new(2,20,2))
                    end
                end
            end)
        end
    end
end)

FarmSection:AddToggle("AutoGetSwordPole", {
    Title   = "Auto Get Sword Pole (Thunder God)",
    Default = false,
    Callback = function(v)
        _G.Autopole = v
        if not v then StopCurrentTween() end
    end,
})
task.spawn(function()
    while task.wait() do
        if _G.Autopole then
            pcall(function()
                if workspace.Enemies:FindFirstChild("Thunder God") then
                    for _, v in pairs(workspace.Enemies:GetChildren()) do
                        if v.Name == "Thunder God" and v:FindFirstChild("Humanoid")
                            and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
                            repeat
                                task.wait()
                                AutoHaki()
                                EquipWeapon(_G.SelectWeapon)
                                v.HumanoidRootPart.CanCollide = false
                                StartBring = true
                                v.Humanoid.WalkSpeed = 0
                                v.HumanoidRootPart.Size = Vector3.new(80,80,80)
                                topos(v.HumanoidRootPart.CFrame * CFrame.new(0,30,0))
                                sethiddenproperty(Plr, "SimulationRadius", math.huge)
                            until not _G.Autopole or not v.Parent or v.Humanoid.Health <= 0
                        end
                    end
                elseif ReplicatedStorage:FindFirstChild("Thunder God") then
                    TP1(ReplicatedStorage:FindFirstChild("Thunder God").HumanoidRootPart.CFrame * CFrame.new(5,10,2))
                end
            end)
        end
    end
end)

-- ─────────── MATERIAL ───────────
FarmSection:AddSection("Material Farm")

local materialList = {}
if World1 then
    materialList = {"Magma Ore","Angel Wings","Leather","Scrap Metal"}
elseif World2 then
    materialList = {"Radioactive","Mystic Droplet","Magma Ore","Leather","Ectoplasm","Scrap Metal"}
elseif World3 then
    materialList = {"Leather","Scrap Metal","Conjured Cocoa","Dragon Scale","Gunpowder","Fish Tail","Mini Tusk"}
end

local materialConfigs = {
    ["Magma Ore (W1)"]       = {mon={"Military Spy"},        pos=CFrame.new(-5850.28, 77.28, 8848.67)},
    ["Angel Wings"]          = {mon={"Royal Soldier"},       pos=CFrame.new(-7827.15, 5606.91, -1705.58)},
    ["Leather (W1)"]         = {mon={"Pirate"},              pos=CFrame.new(-1211.87, 4.78, 3916.83)},
    ["Scrap Metal (W1)"]     = {mon={"Brute"},               pos=CFrame.new(-1132.42, 14.84, 4293.3)},
    ["Radioactive"]          = {mon={"Factory Staff"},       pos=CFrame.new(-507.78, 73, -126.45)},
    ["Mystic Droplet"]       = {mon={"Water Fighter"},       pos=CFrame.new(-3352.9, 285.01, -10534.84)},
    ["Magma Ore (W2)"]       = {mon={"Lava Pirate"},         pos=CFrame.new(-5234.6, 51.95, -4732.27)},
    ["Leather (W2)"]         = {mon={"Marine Captain"},      pos=CFrame.new(-2010.5, 73, -3326.62)},
    ["Ectoplasm"]            = {mon={"Ship Deckhand","Ship Engineer","Ship Steward","Ship Officer"}, pos=CFrame.new(911.35, 125.95, 33159.53)},
    ["Scrap Metal (W2)"]     = {mon={"Mercenary"},           pos=CFrame.new(-972.3, 73.04, 1419.29)},
    ["Leather (W3)"]         = {mon={"Jungle Pirate"},       pos=CFrame.new(-11975.78, 331.77, -10620.03)},
    ["Scrap Metal (W3)"]     = {mon={"Pirate Millionaire"},  pos=CFrame.new(-289.63, 43.82, 5583.66)},
    ["Conjured Cocoa"]       = {mon={"Chocolate Bar Battler"}, pos=CFrame.new(744.79, 24.76, -12637.72)},
    ["Dragon Scale"]         = {mon={"Dragon Crew Warrior"}, pos=CFrame.new(5824.06, 51.38, -1106.69)},
    ["Gunpowder"]            = {mon={"Pistol Billionaire"},  pos=CFrame.new(-379.61, 73.84, 5928.52)},
    ["Fish Tail"]            = {mon={"Fishman Captain"},     pos=CFrame.new(-10961.01, 331.79, -8914.29)},
    ["Mini Tusk"]            = {mon={"Mithological Pirate"}, pos=CFrame.new(-13516.04, 469.81, -6899.16)},
}

FarmSection:AddDropdown("MaterialSelect", {
    Title   = "Material List",
    Values  = materialList,
    Default = materialList[1] or "",
    Callback = function(v) _G.SelectMaterial = v end,
})
FarmSection:AddToggle("AutoFarmMaterial", {
    Title   = "Auto Farm Material",
    Default = false,
    Callback = function(v)
        _G.AutoFarmMaterial = v
        if not v then StopCurrentTween() end
    end,
})
task.spawn(function()
    while task.wait(0.2) do
        if _G.AutoFarmMaterial and _G.SelectMaterial then
            pcall(function()
                local cfg = materialConfigs[_G.SelectMaterial]
                if not cfg then return end
                for _, monName in ipairs(cfg.mon) do
                    if workspace.Enemies:FindFirstChild(monName) then
                        for _, v in pairs(workspace.Enemies:GetChildren()) do
                            if v.Name == monName and v:FindFirstChild("Humanoid")
                                and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
                                repeat
                                    task.wait()
                                    AutoHaki()
                                    EquipWeapon(_G.SelectWeapon)
                                    PosMon  = v.HumanoidRootPart.CFrame
                                    MonFarm = v.Name
                                    topos(v.HumanoidRootPart.CFrame * CFrame.new(0,30,0))
                                until not _G.AutoFarmMaterial or not v.Parent or v.Humanoid.Health <= 0
                            end
                        end
                    else
                        UnEquipWeapon()
                        if _G.SelectMaterial == "Ectoplasm"
                            and (cfg.pos.Position - HRP().Position).Magnitude > 18000 then
                            ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923.21, 126.97, 32852.83))
                        end
                        topos(cfg.pos)
                    end
                end
            end)
        end
    end
end)

-- ─────────── SEA 2 QUESTS ───────────
if World2 then
    FarmSection:AddSection("Quest Sea 2")
    FarmSection:AddToggle("AutoBartilo", {
        Title   = "Auto Quest Sea Bartilo",
        Default = false,
        Callback = function(v)
            _G.AutoBartilo = v
            if not v then StopCurrentTween() end
        end,
    })
    task.spawn(function()
        pcall(function()
            while task.wait(0.1) do
                if _G.AutoBartilo then
                    if Plr.Data.Level.Value >= 800 and ReplicatedStorage.Remotes.CommF_:InvokeServer("BartiloQuestProgress","Bartilo") == 0 then
                        ReplicatedStorage.Remotes.CommF_:InvokeServer("BartiloQuestProgress","Bartilo","Start")
                    end
                end
            end
        end)
    end)

    FarmSection:AddToggle("AutoBuyLegendSword", {
        Title   = "Auto Buy Legendary Swords",
        Default = false,
        Callback = function(v)
            _G.BuyLegendSword = v
            if not v then StopCurrentTween() end
        end,
    })
    task.spawn(function()
        while task.wait(1) do
            if _G.BuyLegendSword then
                pcall(function()
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("LegendarySwordDealer","1")
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("LegendarySwordDealer","2")
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("LegendarySwordDealer","3")
                end)
            end
        end
    end)

    FarmSection:AddToggle("AutoGravityBlade", {
        Title   = "Auto Get Sword Gravity Blade",
        Default = false,
        Callback = function(v)
            _G.GravityBlade = v
            if not v then StopCurrentTween() end
        end,
    })
    task.spawn(function()
        while task.wait() do
            if _G.GravityBlade then
                pcall(function()
                    if not workspace.Enemies:FindFirstChild("Fajita") then
                        if ReplicatedStorage:FindFirstChild("Fajita") then
                            TP1(ReplicatedStorage:FindFirstChild("Fajita").HumanoidRootPart.CFrame * CFrame.new(5,10,2))
                        end
                    else
                        for _, v in pairs(workspace.Enemies:GetChildren()) do
                            if v.Name == "Fajita" and v:FindFirstChild("Humanoid")
                                and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
                                repeat
                                    task.wait()
                                    AutoHaki()
                                    EquipWeapon(_G.SelectWeapon)
                                    v.HumanoidRootPart.CanCollide = false
                                    StartBring = true
                                    v.Humanoid.WalkSpeed = 0
                                    v.HumanoidRootPart.Size = Vector3.new(80,80,80)
                                    topos(v.HumanoidRootPart.CFrame * CFrame.new(0,30,0))
                                    sethiddenproperty(Plr, "SimulationRadius", math.huge)
                                until not _G.GravityBlade or not v.Parent or v.Humanoid.Health <= 0
                            end
                        end
                    end
                end)
            end
        end
    end)

    FarmSection:AddToggle("AutoDragonTrident", {
        Title   = "Auto Get Sword Dragon Trident",
        Default = false,
        Callback = function(v)
            _G.SwodsDRTrident = v
            if not v then StopCurrentTween() end
        end,
    })
    task.spawn(function()
        while task.wait() do
            if _G.SwodsDRTrident then
                pcall(function()
                    if workspace.Enemies:FindFirstChild("Tide Keeper") then
                        for _, v in pairs(workspace.Enemies:GetChildren()) do
                            if v.Name == "Tide Keeper" and v:FindFirstChild("Humanoid")
                                and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
                                repeat
                                    task.wait()
                                    AutoHaki()
                                    EquipWeapon(_G.SelectWeapon)
                                    v.HumanoidRootPart.CanCollide = false
                                    StartBring = true
                                    v.Humanoid.WalkSpeed = 0
                                    v.HumanoidRootPart.Size = Vector3.new(80,80,80)
                                    topos(v.HumanoidRootPart.CFrame * CFrame.new(0,30,0))
                                    sethiddenproperty(Plr, "SimulationRadius", math.huge)
                                until not _G.SwodsDRTrident or not v.Parent or v.Humanoid.Health <= 0
                            end
                        end
                    elseif ReplicatedStorage:FindFirstChild("Tide Keeper") then
                        TP1(ReplicatedStorage:FindFirstChild("Tide Keeper").HumanoidRootPart.CFrame * CFrame.new(5,10,2))
                    end
                end)
            end
        end
    end)
end

-- ===================================================
-- ▶ TAB: RAID/FRUITS
-- ===================================================
local RFSection = Tabs.RaidFruit

-- ─────────── FRUIT SYSTEM + SMART PAUSE ───────────
RFSection:AddSection("Fruits")

RFSection:AddToggle("AutoRandomFruits", {
    Title   = "Auto Random Fruits",
    Default = false,
    Callback = function(v) _G.RandomAuto = v end,
})
task.spawn(function()
    pcall(function()
        while task.wait() do
            if _G.RandomAuto then
                ReplicatedStorage.Remotes.CommF_:InvokeServer("Cousin","Buy")
            end
        end
    end)
end)

RFSection:AddToggle("AutoStoreFruits", {
    Title   = "Auto Store Fruits",
    Default = false,
    Callback = function(v) _G.AutoStoreFruit = v end,
})

local fruitStoreList = {
    {"Rocket Fruit","Rocket-Rocket"},{"Spin Fruit","Spin-Spin"},{"Blade Fruit","Blade-Blade"},
    {"Spring Fruit","Spring-Spring"},{"Bomb Fruit","Bomb-Bomb"},{"Smoke Fruit","Smoke-Smoke"},
    {"Spike Fruit","Spike-Spike"},{"Flame Fruit","Flame-Flame"},{"Eagle Fruit","Eagle-Eagle"},
    {"Ice Fruit","Ice-Ice"},{"Sand Fruit","Sand-Sand"},{"Dark Fruit","Dark-Dark"},
    {"Diamond Fruit","Diamond-Diamond"},{"Light Fruit","Light-Light"},{"Rubber Fruit","Rubber-Rubber"},
    {"Creation Fruit","Creation-Creation"},{"Ghost Fruit","Ghost-Ghost"},{"Magma Fruit","Magma-Magma"},
    {"Quake Fruit","Quake-Quake"},{"Buddha Fruit","Buddha-Buddha"},{"Love Fruit","Love-Love"},
    {"Spider Fruit","Spider-Spider"},{"Sound Fruit","Sound-Sound"},{"Phoenix Fruit","Phoenix-Phoenix"},
    {"Portal Fruit","Portal-Portal"},{"Lightning Fruit","Lightning-Lightning"},{"Pain Fruit","Pain-Pain"},
    {"Blizzard Fruit","Blizzard-Blizzard"},{"Gravity Fruit","Gravity-Gravity"},{"Mammoth Fruit","Mammoth-Mammoth"},
    {"T-Rex Fruit","T-Rex-T-Rex"},{"Dough Fruit","Dough-Dough"},{"Shadow Fruit","Shadow-Shadow"},
    {"Venom Fruit","Venom-Venom"},{"Gas Fruit","Gas-Gas"},{"Control Fruit","Control-Control"},
    {"Spirit Fruit","Spirit-Spirit"},{"Leopard Fruit","Leopard-Leopard"},{"Yeti Fruit","Yeti-Yeti"},
    {"Kitsune Fruit","Kitsune-Kitsune"},{"Dragon Fruit","Dragon-Dragon"},
}
task.spawn(function()
    while task.wait(0.2) do
        if _G.AutoStoreFruit then
            pcall(function()
                local backpack = Plr:WaitForChild("Backpack")
                local char     = Plr.Character or Plr.CharacterAdded:Wait()
                for _, pair in ipairs(fruitStoreList) do
                    local item = backpack:FindFirstChild(pair[1]) or char:FindFirstChild(pair[1])
                    if item then
                        ReplicatedStorage.Remotes.CommF_:InvokeServer("StoreFruit", pair[2], item)
                        break
                    end
                end
            end)
        end
    end
end)

-- Teleport To Fruit Spawn — tích hợp pause Bone/Katakuri
RFSection:AddToggle("TweenFruit", {
    Title       = "Teleport To Fruit Spawn",
    Description = "Auto fly to fruit when it spawns — pauses Bone/Katakuri farm",
    Default     = false,
    Callback    = function(v) _G.Tweenfruit = v end,
})

-- Watcher: phát hiện fruit mới spawn → pause farm, nhặt, resume
task.spawn(function()
    while task.wait(0.1) do
        if _G.Tweenfruit then
            pcall(function()
                for _, obj in pairs(workspace:GetChildren()) do
                    if string.find(obj.Name, "Fruit") and obj:FindFirstChild("Handle") then
                        -- Fruit spawn → pause farm Bone/Katakuri
                        if _G.FarmBone or _G.FarmCake then PauseFarm("Fruit Spawn") end
                        TP1(obj.Handle.CFrame)
                        task.wait(1.5)  -- chờ nhặt
                        -- Resume farm sau khi nhặt xong
                        if _FarmPaused then ResumeFarm() end
                    end
                end
            end)
        end
    end
end)

-- Auto Teleport Fruits (instant)
RFSection:AddToggle("GrabFruit", {
    Title       = "Auto Teleport Fruits",
    Description = "Instantly grab fruits — pauses Bone/Katakuri farm",
    Default     = false,
    Callback    = function(v) _G.Grabfruit = v end,
})
task.spawn(function()
    while task.wait(0.1) do
        if _G.Grabfruit then
            pcall(function()
                for _, obj in pairs(workspace:GetChildren()) do
                    if string.find(obj.Name, "Fruit") and obj:FindFirstChild("Handle") then
                        if _G.FarmBone or _G.FarmCake then PauseFarm("Grab Fruit") end
                        HRP().CFrame = obj.Handle.CFrame
                        task.wait(1.5)
                        if _FarmPaused then ResumeFarm() end
                    end
                end
            end)
        end
    end
end)

-- Check Stock Fruits
RFSection:AddSection("Check Stock Fruits")

local function FormatMoney(n)
    local s = tostring(n)
    repeat
        local out, changed = s:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
        s = out
        if changed == 0 then break end
    until false
    return s
end

local StockParagraph = RFSection:AddParagraph({ Title = "Fruit Stock", Content = "Loading..." })

local function FetchFruitStock()
    local CommF = ReplicatedStorage.Remotes.CommF_
    local result = "=== Advance Fruit Stock ===\n"
    local ok, data = pcall(function() return CommF:InvokeServer("GetFruits", true) end)
    if ok and data then
        local any = false
        for _, f in pairs(data) do
            if f.OnSale then any = true; result = result .. f.Name .. " — $" .. FormatMoney(f.Price) .. "\n" end
        end
        if not any then result = result .. "(none on sale)\n" end
    end
    result = result .. "\n=== Normal Fruit Stock ===\n"
    local ok2, data2 = pcall(function() return CommF:InvokeServer("GetFruits") end)
    if ok2 and data2 then
        local any2 = false
        for _, f in pairs(data2) do
            if f.OnSale then any2 = true; result = result .. f.Name .. " — $" .. FormatMoney(f.Price) .. "\n" end
        end
        if not any2 then result = result .. "(none on sale)\n" end
    end
    return result
end

task.spawn(function()
    pcall(function() StockParagraph:SetTitle(FetchFruitStock()) end)
    while task.wait(60) do
        pcall(function() StockParagraph:SetTitle(FetchFruitStock()) end)
    end
end)

-- ===================================================
-- ▶ TAB: TELEPORT
-- ===================================================
local TPSection = Tabs.Teleport

TPSection:AddSection("Teleport Island")

local islandList = {}
if World1 then
    islandList = {"WindMill","Marine","Middle Town","Jungle","Pirate Village","Desert","Snow Island",
        "MarineFord","Colosseum","Sky Island 1","Sky Island 2","Sky Island 3","Prison",
        "Magma Village","Under Water Island","Fountain City","Shank Room","Mob Island"}
elseif World2 then
    islandList = {"The Cafe","Frist Spot","Dark Area","Flamingo Mansion","Flamingo Room","Green Zone",
        "Factory","Colossuim","Zombie Island","Two Snow Mountain","Punk Hazard","Cursed Ship",
        "Ice Castle","Forgotten Island","Ussop Island","Mini Sky Island"}
elseif World3 then
    islandList = {"Mansion","Port Town","Great Tree","Castle On The Sea","MiniSky","Hydra Island",
        "Floating Turtle","Haunted Castle","Ice Cream Island","Peanut Island","Cake Island",
        "Cocoa Island","Candy Island","Tiki Outpost","Dragon Dojo"}
else
    islandList = {"Spawn"}
end

local Islands = {
    ["WindMill"]          = CFrame.new(979.799, 16.516, 1429.047),
    ["Marine"]            = CFrame.new(-2566.43, 6.856, 2045.256),
    ["Middle Town"]       = CFrame.new(-690.331, 15.094, 1582.238),
    ["Jungle"]            = CFrame.new(-1612.796, 36.852, 149.128),
    ["Pirate Village"]    = CFrame.new(-1181.309, 4.751, 3803.546),
    ["Desert"]            = CFrame.new(944.158, 20.92, 4373.3),
    ["Snow Island"]       = CFrame.new(1347.807, 104.668, -1319.737),
    ["MarineFord"]        = CFrame.new(-4914.821, 50.964, 4281.028),
    ["Magma Village"]     = CFrame.new(-5247.716, 12.884, 8504.969),
    ["Fountain City"]     = CFrame.new(5127.128, 59.501, 4105.446),
    ["Sky Island 1"]      = CFrame.new(-483.734, 332.038, 595.327),
    ["Sky Island 2"]      = CFrame.new(2284.414, 15.152, 875.725),
    ["Sky Island 3"]      = CFrame.new(-2448.53, 73.016, -3210.631),
    ["Prison"]            = CFrame.new(4875.33, 5.652, 734.85),
    ["Colosseum"]         = CFrame.new(-11.311, 29.277, 2771.522),
    ["Under Water Island"]= CFrame.new(-2850.201, 7.392, 5354.993),
    ["Shank Room"]        = CFrame.new(-1442.166, 29.879, -28.355),
    ["Mob Island"]        = CFrame.new(-2850.201, 7.392, 5354.993),
    ["The Cafe"]          = CFrame.new(-380.479, 77.22, 255.826),
    ["Dark Area"]         = CFrame.new(3780.03, 22.652, -3498.586),
    ["Factory"]           = CFrame.new(424.127, 211.162, -427.54),
    ["Colossuim"]         = CFrame.new(-1503.622, 219.796, 1369.31),
    ["Two Snow Mountain"] = CFrame.new(753.143, 408.236, -5274.615),
    ["Punk Hazard"]       = CFrame.new(-6127.654, 15.952, -5040.286),
    ["Ussop Island"]      = CFrame.new(4816.862, 8.46, 2863.82),
    ["Mini Sky Island"]   = CFrame.new(-288.741, 49326.316, -35248.594),
    ["Great Tree"]        = CFrame.new(2681.274, 1682.809, -7190.985),
    ["Port Town"]         = CFrame.new(-226.751, 20.603, 5538.34),
    ["Hydra Island"]      = CFrame.new(5291.249, 1005.443, 393.762),
    ["Floating Turtle"]   = CFrame.new(-13274.528, 531.821, -7579.223),
    ["Mansion"]           = CFrame.new(-12471.17, 374.94, -7551.678),
    ["Haunted Castle"]    = CFrame.new(-9515.372, 164.006, 5786.061),
    ["Ice Cream Island"]  = CFrame.new(-902.568, 79.932, -10988.848),
    ["Peanut Island"]     = CFrame.new(-2062.748, 50.474, -10232.568),
    ["Cake Island"]       = CFrame.new(-1884.775, 19.328, -11666.897),
    ["Cocoa Island"]      = CFrame.new(87.943, 73.555, -12319.465),
    ["Candy Island"]      = CFrame.new(-1014.424, 149.111, -14555.963),
    ["Tiki Outpost"]      = CFrame.new(-16218.683, 9.086, 445.618),
    ["Dragon Dojo"]       = CFrame.new(5743.319, 1206.91, 936.011),
    ["Castle On The Sea"] = CFrame.new(-5083.26, 314.606, -3175.673),
    ["MiniSky"]           = CFrame.new(-288.741, 49326.316, -35248.594),
    ["Flamingo Mansion"]  = CFrame.new(3752.82, 22.15, -3492.15),
    ["Flamingo Room"]     = CFrame.new(3780.03, 22.652, -3498.586),
    ["Green Zone"]        = CFrame.new(-2553.48, 73.12, -3342.75),
    ["Zombie Island"]     = CFrame.new(-6127.654, 15.952, -5040.286),
    ["Ice Castle"]        = CFrame.new(753.143, 408.236, -5274.615),
    ["Forgotten Island"]  = CFrame.new(-3352.9, 285.01, -10534.84),
    ["Frist Spot"]        = CFrame.new(-380.479, 77.22, 255.826),
    ["Cursed Ship"]       = CFrame.new(4816.862, 8.46, 2863.82),
}

TPSection:AddDropdown("IslandSelect", {
    Title   = "Select Island",
    Values  = islandList,
    Default = islandList[1] or "",
    Callback = function(v) _G.SelectIsland = v end,
})
TPSection:AddToggle("TeleportIsland", {
    Title   = "Auto Tween To Island",
    Default = false,
    Callback = function(v)
        _G.TeleportIsland = v
        if not v then StopCurrentTween() end
    end,
})

local function TeleportToIsland()
    if not _G.SelectIsland or not _G.TeleportIsland then return end
    local cf = Islands[_G.SelectIsland]
    if not cf then return end
    if _G.SelectIsland == "Mansion" then
        pcall(function()
            if not pcall(function()
                ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(cf.X, cf.Y, cf.Z))
            end) then topos(cf) end
        end)
        return
    end
    if _G.SelectIsland == "Castle On The Sea" then
        pcall(function()
            ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-5083.26, 314.606, -3175.673))
        end)
        return
    end
    topos(cf)
end

task.spawn(function()
    while task.wait(0.5) do
        if _G.TeleportIsland then pcall(TeleportToIsland) end
    end
end)

TPSection:AddSection("Teleport Sea")
TPSection:AddButton({ Title = "Sea 1", Callback = function()
    ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelMain")
end })
TPSection:AddButton({ Title = "Sea 2", Callback = function()
    ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelDressrosa")
end })
TPSection:AddButton({ Title = "Sea 3", Callback = function()
    ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelZou")
end })

-- ===================================================
-- ▶ TAB: SETTING
-- ===================================================
local SettingSection = Tabs.Setting

SettingSection:AddSection("Settings")

-- Fast Attack
SettingSection:AddToggle("FastAttack", {
    Title   = "Fast Attack",
    Default = true,
    Callback = function(v)
        _G.AutoAttack = v
        -- Không cần StopTween (fast attack không dùng TweenService)
    end,
})

-- Bring Mob
SettingSection:AddToggle("BringMob", {
    Title   = "Bring Mob",
    Default = true,
    Callback = function(v)
        _G.BringMonster = v
        if not v then
            -- Stop bất kỳ tween nào liên quan
            StopCurrentTween()
        end
    end,
})
task.spawn(function()
    while task.wait() do
        pcall(function()
            CheckQuest()
            for _, v in pairs(workspace.Enemies:GetChildren()) do
                if _G.BringMonster and (StartBring and v.Name == MonFarm or v.Name == Mon)
                    and v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart")
                    and v.Humanoid.Health > 0
                    and (v.HumanoidRootPart.Position - HRP().Position).Magnitude <= 320 then
                    if v.Name == "Factory Staff" then
                        if (v.HumanoidRootPart.Position - PosMon.Position).Magnitude <= 250 then
                            v.Head.CanCollide = false
                            v.HumanoidRootPart.CanCollide = false
                            v.HumanoidRootPart.Size = Vector3.new(60,60,60)
                            v.HumanoidRootPart.CFrame = PosMon
                            if v.Humanoid:FindFirstChild("Animator") then v.Humanoid.Animator:Destroy() end
                            sethiddenproperty(Plr, "SimulationRadius", math.huge)
                        end
                    elseif (v.Name == MonFarm or v.Name == Mon)
                        and (v.HumanoidRootPart.Position - PosMon.Position).Magnitude <= 320 then
                        v.HumanoidRootPart.Size = Vector3.new(60,60,60)
                        v.HumanoidRootPart.CFrame = PosMon
                        v.HumanoidRootPart.CanCollide = false
                        v.Head.CanCollide = false
                        if v.Humanoid:FindFirstChild("Animator") then v.Humanoid.Animator:Destroy() end
                        sethiddenproperty(Plr, "SimulationRadius", math.huge)
                    end
                end
            end
        end)
    end
end)

-- Stop Tween button (dùng khi chức năng vẫn chạy sau khi tắt)
SettingSection:AddSection("Stop Tween (Emergency)")
SettingSection:AddButton({
    Title       = "⛔ Stop All Tweens",
    Description = "Dùng khi tắt chức năng nhưng character vẫn bay",
    Callback    = function()
        StopCurrentTween()
        _FarmPaused = false
        _G.StopTween = true
        task.wait(0.1)
        _G.StopTween = false
    end,
})

-- Walk Speed
SettingSection:AddSection("Player Stats")

local SPEED_FILE = "walkspeed_save.txt"
local JUMP_FILE  = "jump_save.txt"

if isfile(SPEED_FILE) then getgenv().WalkSpeedValue = tonumber(readfile(SPEED_FILE)) or 58
else getgenv().WalkSpeedValue = 58 end
if isfile(JUMP_FILE) then getgenv().JumpValue = tonumber(readfile(JUMP_FILE)) or 58
else getgenv().JumpValue = 58 end

local function ApplyStats(char)
    local hum = char:WaitForChild("Humanoid", 5)
    if hum then
        hum.WalkSpeed = getgenv().WalkSpeedValue
        hum.JumpPower = getgenv().JumpValue
        hum:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
            hum.WalkSpeed = getgenv().WalkSpeedValue
        end)
        hum:GetPropertyChangedSignal("JumpPower"):Connect(function()
            hum.JumpPower = getgenv().JumpValue
        end)
    end
end

Plr.CharacterAdded:Connect(ApplyStats)
if Plr.Character then ApplyStats(Plr.Character) end

SettingSection:AddSlider("WalkSpeed", {
    Title   = "Walk Speed",
    Min     = 16, Max = 500, Default = 58, Rounding = 0,
    Callback = function(v)
        getgenv().WalkSpeedValue = v
        writefile(SPEED_FILE, tostring(v))
        local hum = Plr.Character and Plr.Character:FindFirstChild("Humanoid")
        if hum then hum.WalkSpeed = v end
    end,
})
SettingSection:AddSlider("JumpPower", {
    Title   = "Jump Power",
    Min     = 0, Max = 500, Default = 58, Rounding = 0,
    Callback = function(v)
        getgenv().JumpValue = v
        writefile(JUMP_FILE, tostring(v))
        local hum = Plr.Character and Plr.Character:FindFirstChild("Humanoid")
        if hum then hum.JumpPower = v end
    end,
})

-- Auto Race V3 / V4
SettingSection:AddSection("Race Abilities")
SettingSection:AddToggle("AutoRaceV3", {
    Title   = "Auto Active Race V3",
    Default = false,
    Callback = function(v)
        _G.AutoRaceV3 = v
        -- Không dùng Tween → không cần StopTween
    end,
})
task.spawn(function()
    while task.wait() do
        pcall(function()
            if _G.AutoRaceV3 then
                ReplicatedStorage.Remotes.CommE:FireServer("ActivateAbility")
            end
        end)
    end
end)

_G.AutoRaceV4 = false
SettingSection:AddToggle("AutoRaceV4", {
    Title   = "Auto Active Race V4",
    Default = false,
    Callback = function(v)
        _G.AutoRaceV4 = v
        -- Tidak menggunakan Tween
    end,
})
task.spawn(function()
    while task.wait(0.5) do
        if _G.AutoRaceV4 then
            pcall(function()
                local char = Plr.Character
                if not char then return end
                local energy      = char:FindFirstChild("RaceEnergy")
                local transformed = char:FindFirstChild("RaceTransformed")
                if energy and transformed and energy.Value >= 1 and not transformed.Value then
                    VirtualInputManager:SendKeyEvent(true,  Enum.KeyCode.Y, false, game); task.wait(0.1)
                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Y, false, game)
                    task.wait(5)
                end
            end)
        end
    end
end)

-- Walk Water
_G.WalkWater = true
task.spawn(function()
    while task.wait() do
        pcall(function()
            if not _G.WalkWater then
                workspace.Map["WaterBase-Plane"].Size = Vector3.new(1000, 80, 1000)
            else
                workspace.Map["WaterBase-Plane"].Size = Vector3.new(1000, 112, 1000)
            end
        end)
    end
end)
SettingSection:AddToggle("WalkWater", {
    Title   = "Walk On Water",
    Default = true,
    Callback = function(v) _G.WalkWater = v end,
})

-- Fullbright
SettingSection:AddSection("Visual")

local OriginalLighting = {
    Ambient            = Lighting.Ambient,
    ColorShift_Bottom  = Lighting.ColorShift_Bottom,
    ColorShift_Top     = Lighting.ColorShift_Top,
    Brightness         = Lighting.Brightness,
    GlobalShadows      = Lighting.GlobalShadows,
}

local function ApplyFullBright(state)
    if state then
        Lighting.Ambient           = Color3.new(1,1,1)
        Lighting.ColorShift_Bottom = Color3.new(1,1,1)
        Lighting.ColorShift_Top    = Color3.new(1,1,1)
        Lighting.Brightness        = 3
        Lighting.GlobalShadows     = false
    else
        Lighting.Ambient           = OriginalLighting.Ambient
        Lighting.ColorShift_Bottom = OriginalLighting.ColorShift_Bottom
        Lighting.ColorShift_Top    = OriginalLighting.ColorShift_Top
        Lighting.Brightness        = OriginalLighting.Brightness
        Lighting.GlobalShadows     = OriginalLighting.GlobalShadows
    end
end

local FULLBRIGHT_FILE = "fullbright_save.txt"
local fbEnabled = isfile(FULLBRIGHT_FILE) and readfile(FULLBRIGHT_FILE) == "true" or false
ApplyFullBright(fbEnabled)

SettingSection:AddToggle("FullBright", {
    Title   = "Full Bright",
    Default = fbEnabled,
    Callback = function(v)
        ApplyFullBright(v)
        writefile(FULLBRIGHT_FILE, tostring(v))
        -- Không dùng Tween → không cần StopTween
    end,
})

SettingSection:AddButton({
    Title   = "Remove Sky Fog",
    Callback = function()
        if Lighting:FindFirstChild("LightingLayers")  then Lighting.LightingLayers:Destroy() end
        if Lighting:FindFirstChild("SeaTerrorCC")     then Lighting.SeaTerrorCC:Destroy() end
        if Lighting:FindFirstChild("FantasySky")      then Lighting.FantasySky:Destroy() end
    end,
})

SettingSection:AddButton({
    Title   = "FPS Boost",
    Callback = function()
        for _, v in ipairs(game:GetDescendants()) do
            if v:IsA("BasePart")      then v.Material = Enum.Material.SmoothPlastic; v.Reflectance = 0
            elseif v:IsA("Decal") or v:IsA("Texture") then v:Destroy()
            elseif v:IsA("ParticleEmitter") or v:IsA("Trail") then v.Enabled = false
            end
        end
        if Lighting then Lighting.GlobalShadows = false; Lighting.FogEnd = 1e10; Lighting.Brightness = 0 end
        pcall(function() setfpscap(60) end)
    end,
})

-- Team
SettingSection:AddSection("Team")
SettingSection:AddButton({
    Title   = "Join Pirates Team",
    Callback = function()
        ReplicatedStorage.Remotes.CommF_:InvokeServer("SetTeam","Pirates")
    end,
})
SettingSection:AddButton({
    Title   = "Join Marines Team",
    Callback = function()
        ReplicatedStorage.Remotes.CommF_:InvokeServer("SetTeam","Marines")
    end,
})

-- Misc
SettingSection:AddSection("Misc")
SettingSection:AddButton({
    Title   = "Open Title Name",
    Callback = function()
        ReplicatedStorage.Remotes.CommF_:InvokeServer("getTitles")
        Plr.PlayerGui.Main.Titles.Visible = true
    end,
})
SettingSection:AddButton({
    Title   = "Rejoin Server",
    Callback = function()
        TeleportService:Teleport(PlaceId, Plr)
    end,
})
SettingSection:AddButton({
    Title   = "Server Hop",
    Callback = function() Hop() end,
})

-- Auto Rejoin 30m
SettingSection:AddToggle("AutoRejoin30m", {
    Title       = "Anti-reset (Server Hop 30 min)",
    Description = "Hop server every 30 minutes to avoid reset",
    Default     = false,
    Callback    = function(v)
        _G.AutoRejoin30m = v
        if v and not RejoinRunning then
            RejoinRunning = true
            task.spawn(function()
                while _G.AutoRejoin30m do
                    task.wait(1800)
                    if not _G.AutoRejoin30m then break end
                    local ns = GetNewServer()
                    if ns then TeleportService:TeleportToPlaceInstance(PlaceId, ns, Plr)
                    else TeleportService:Teleport(PlaceId, Plr) end
                end
                RejoinRunning = false
            end)
        end
    end,
})

-- ===== ADMIN DETECTOR — HOP if admin joins =====
local Admins = {
    red_game43=true, rip_indra=true, Axiore=true, Polkster=true,
    wenlocktoad=true, Daigrock=true, toilamvidamme=true, oofficialnoobie=true,
    Uzoth=true, Azarth=true, arlthmetic=true, Death_King=true, Lunoven=true,
    TheGreateAced=true, rip_fud=true, drip_mama=true, layandikit12=true, Hingoi=true,
}
task.spawn(function()
    while task.wait(1) do
        for _, player in pairs(Players:GetPlayers()) do
            if Admins[player.Name] then Hop(); break end
        end
    end
end)

-- ===================================================
-- SAVE MANAGER & INTERFACE MANAGER (Fluent Addons)
-- ===================================================
SaveManager:SetLibrary(Fluent)
InterfaceManager:SetLibrary(Fluent)
SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({})
InterfaceManager:SetFolder("RoyxHub")
SaveManager:SetFolder("RoyxHub/configs")
InterfaceManager:BuildInterfaceSection(Tabs.Setting)
SaveManager:BuildConfigSection(Tabs.Setting)

-- ===================================================
-- NOTIFY LOAD DONE
-- ===================================================
Fluent:Notify({
    Title    = "Royx Hub",
    Content  = "✅ Script loaded successfully!",
    Duration = 5,
})

print("=== Royx Hub | Premium — Fluent UI Edition ===")
print("=== Auto Farm Smart Pause: Bone + Katakuri ===")
print("=== Avatar ID: 16060333448 ===")

-- ===================================================
-- ▶ EXTENDED HELPERS & ADVANCED FARM LOGIC
-- ===================================================

-- ─────────── EXTENDED: Auto Haki Manager ───────────
-- Quản lý Haki tự động nâng cấp với tracking cooldown và retry
local HakiCooldown      = 0
local HakiRetryCount    = 0
local MAX_HAKI_RETRY    = 5
local HAKI_COOLDOWN_SEC = 0.5

local function SafeAutoHaki()
    if tick() - HakiCooldown < HAKI_COOLDOWN_SEC then return end
    HakiCooldown = tick()
    pcall(function()
        local char = Plr.Character
        if not char then return end
        local hum = char:FindFirstChild("Humanoid")
        if not hum or hum.Health <= 0 then return end

        -- Buso Haki
        local busoCF = ReplicatedStorage.Remotes.CommF_:InvokeServer("Buso", "Check")
        if not busoCF then
            for i = 1, MAX_HAKI_RETRY do
                pcall(function()
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("Buso", "Use")
                end)
                task.wait(0.05 * i)
                busoCF = ReplicatedStorage.Remotes.CommF_:InvokeServer("Buso", "Check")
                if busoCF then break end
            end
        end

        -- Observation Haki
        local obsCF = ReplicatedStorage.Remotes.CommF_:InvokeServer("Observation", "Check")
        if not obsCF then
            for i = 1, MAX_HAKI_RETRY do
                pcall(function()
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("Observation", "Use")
                end)
                task.wait(0.05 * i)
                obsCF = ReplicatedStorage.Remotes.CommF_:InvokeServer("Observation", "Check")
                if obsCF then break end
            end
        end
    end)
end

-- Override AutoHaki to use safe version
AutoHaki = SafeAutoHaki

-- ─────────── EXTENDED: Network Owner Check ───────────
-- Kiểm tra network ownership với nhiều phương pháp hơn
local function AdvancedNetworkCheck(part)
    if not part or not part.Parent then return false end
    if isnetworkowner then
        local ok, result = pcall(isnetworkowner, part)
        if ok then return result end
    end
    -- Fallback: proximity check
    local hrp = HRP()
    if hrp then
        return (part.Position - hrp.Position).Magnitude <= 320
    end
    return false
end

-- ─────────── EXTENDED: Smart TweenTo with Pause ───────────
-- TweenTo nâng cấp — tự kiểm tra _FarmPaused và dừng nếu cần
local function SmartTweenTo(cf, pauseCheck)
    local hrp = HRP()
    if not hrp then return end
    StopCurrentTween()

    local dist  = (hrp.Position - cf.Position).Magnitude
    local speed = 300
    local t     = math.max(0.1, dist / speed)

    CurrentTween = TweenService:Create(hrp, TweenInfo.new(t, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {CFrame = cf})
    CurrentTween:Play()

    local startTime = tick()
    while CurrentTween and CurrentTween.PlaybackState == Enum.PlaybackState.Playing do
        task.wait(0.05)
        -- Pause check nếu được yêu cầu
        if pauseCheck and _FarmPaused then
            StopCurrentTween()
            break
        end
        -- Safety timeout
        if tick() - startTime > t + 5 then
            StopCurrentTween()
            break
        end
    end
end

-- ─────────── EXTENDED: Damage Aura System ───────────
-- Hệ thống aura damage tự động với các loại skill khác nhau
local _AuraActive    = false
local _AuraCooldown  = 0
local AURA_INTERVAL  = 0.3  -- giây giữa mỗi lần tấn công aura

local function ActivateDamageAura()
    if _AuraActive then return end
    _AuraActive = true
    task.spawn(function()
        while _AuraActive and (NeedAttacking or DamageAura) do
            if tick() - _AuraCooldown >= AURA_INTERVAL then
                _AuraCooldown = tick()
                pcall(function()
                    local char = Plr.Character
                    if not char then return end
                    local tool = char:FindFirstChildOfClass("Tool")
                    if not tool then return end

                    -- Sử dụng kỹ năng theo loại vũ khí
                    local wtype = tool:GetAttribute("WeaponType") or tool.ToolTip or ""
                    if wtype == "Melee" or wtype == "Sword" then
                        VirtualUser:CaptureController()
                        VirtualUser:Button1Down(Vector2.new(1280, 672))
                        task.wait(0.05)
                        VirtualUser:Button1Up(Vector2.new(1280, 672))
                    elseif wtype == "Gun" then
                        VirtualUser:CaptureController()
                        VirtualUser:Button1Down(Vector2.new(1280, 672))
                        task.wait(0.1)
                        VirtualUser:Button1Up(Vector2.new(1280, 672))
                    elseif wtype == "Blox Fruit" then
                        Skill("Z")
                        task.wait(0.1)
                        Skill("X")
                    end
                end)
            end
            task.wait(0.01)
        end
        _AuraActive = false
    end)
end

local function DeactivateDamageAura()
    _AuraActive   = false
    NeedAttacking = false
    DamageAura    = false
end

-- ─────────── EXTENDED: Auto Farm Loop Controller ───────────
-- Controller tập trung để quản lý nhiều farm loop cùng lúc
local FarmLoops = {}   -- {name = coroutine}

local function RegisterFarmLoop(name, fn)
    if FarmLoops[name] then
        local status = coroutine.status(FarmLoops[name])
        if status ~= "dead" then return end
    end
    local co = coroutine.create(fn)
    FarmLoops[name] = co
    task.spawn(function()
        while coroutine.status(co) ~= "dead" do
            local ok, err = coroutine.resume(co)
            if not ok then
                -- print("[RoyxHub FarmLoop Error]", name, err)
                break
            end
            task.wait()
        end
    end)
end

-- ─────────── EXTENDED: Mob Health Monitor ───────────
-- Theo dõi health của mob đang farm, tự chuyển target nếu chết
local _CurrentTarget    = nil
local _TargetHealthConn = nil

local function SetFarmTarget(mob)
    if _TargetHealthConn then
        pcall(function() _TargetHealthConn:Disconnect() end)
        _TargetHealthConn = nil
    end
    _CurrentTarget = mob
    if mob and mob:FindFirstChild("Humanoid") then
        _TargetHealthConn = mob.Humanoid:GetPropertyChangedSignal("Health"):Connect(function()
            if mob.Humanoid.Health <= 0 then
                _CurrentTarget = nil
                if _TargetHealthConn then
                    pcall(function() _TargetHealthConn:Disconnect() end)
                    _TargetHealthConn = nil
                end
            end
        end)
    end
end

local function GetCurrentTarget()
    return _CurrentTarget
end

-- ─────────── EXTENDED: Farm Position Validator ───────────
-- Kiểm tra vị trí farm có hợp lệ không (không bị stuck, không dưới nước...)
local WATER_Y_THRESHOLD  = -100
local VOID_Y_THRESHOLD   = -1000
local MAX_STUCK_TIME     = 8  -- giây tối đa ở cùng vị trí

local _LastFarmPos   = Vector3.new()
local _LastMoveTime  = tick()

local function IsStuck()
    local hrp = HRP()
    if not hrp then return false end
    local dist = (hrp.Position - _LastFarmPos).Magnitude
    if dist > 5 then
        _LastFarmPos  = hrp.Position
        _LastMoveTime = tick()
        return false
    end
    return (tick() - _LastMoveTime) > MAX_STUCK_TIME
end

local function IsInVoid()
    local hrp = HRP()
    return hrp and hrp.Position.Y < VOID_Y_THRESHOLD
end

local function IsUnderwater()
    local hrp = HRP()
    return hrp and hrp.Position.Y < WATER_Y_THRESHOLD
end

-- Hàm tự cứu khi bị stuck
local function TrySelfRescue()
    local hrp = HRP()
    if not hrp then return end
    if IsInVoid() then
        -- Teleport về spawn
        pcall(function()
            ReplicatedStorage.Remotes.CommF_:InvokeServer("SetSpawnPoint")
        end)
        task.wait(0.5)
        pcall(function()
            Plr.Character:BreakJoints()
        end)
    elseif IsStuck() then
        -- Nhảy + di chuyển để thoát
        local hum = Plr.Character and Plr.Character:FindFirstChild("Humanoid")
        if hum then
            hum.Jump = true
        end
        topos(hrp.CFrame * CFrame.new(math.random(-20,20), 5, math.random(-20,20)))
        _LastMoveTime = tick()
    end
end

-- Stuck monitor
task.spawn(function()
    while task.wait(2) do
        if _G.FarmBone or _G.FarmCake or _G.AutoNear or _G.AutoBoss then
            pcall(TrySelfRescue)
        end
    end
end)

-- ─────────── EXTENDED: Anti-Death System ───────────
-- Hệ thống chống chết nâng cấp với nhiều lớp bảo vệ
local _AntiDeathEnabled  = false
local _SafeRespawnPos    = CFrame.new(0, 100, 0)
local _MinHealthPercent  = 0.15  -- dưới 15% HP thì chuẩn bị

local function UpdateSafeRespawnPos()
    local hrp = HRP()
    if hrp and hrp.Position.Y > 0 and hrp.Position.Y < 10000 then
        _SafeRespawnPos = hrp.CFrame
    end
end

task.spawn(function()
    while task.wait(5) do
        if _AntiDeathEnabled then
            pcall(UpdateSafeRespawnPos)
            pcall(function()
                local hum = Plr.Character and Plr.Character:FindFirstChild("Humanoid")
                if hum then
                    local pct = hum.Health / hum.MaxHealth
                    if pct <= _MinHealthPercent and pct > 0 then
                        -- Thoát khỏi kẻ địch ngay
                        topos(_SafeRespawnPos * CFrame.new(0, 50, 0))
                    end
                end
            end)
        end
    end
end)

SettingSection:AddToggle("AntiDeath", {
    Title       = "Anti-Death Protection",
    Description = "Teleport away when HP drops below 15%",
    Default     = false,
    Callback    = function(v)
        _AntiDeathEnabled = v
        -- Không dùng Tween → không cần StopTween
    end,
})

-- ─────────── EXTENDED: Auto Quest Manager ───────────
-- Quản lý quest tự động với logic thông minh hơn
local QuestCooldown   = 0
local QUEST_INTERVAL  = 5  -- giây kiểm tra quest 1 lần

local function AutoAcceptQuest(questName)
    if tick() - QuestCooldown < QUEST_INTERVAL then return end
    QuestCooldown = tick()
    pcall(function()
        if not Plr.PlayerGui.Main.Quest.Visible then
            ReplicatedStorage.Remotes.CommF_:InvokeServer("AbandonQuest")
            task.wait(0.2)
        end
    end)
end

-- ─────────── EXTENDED: Teleport with Entrance Request ───────────
-- Teleport nâng cấp — thử các phương pháp khác nhau
local function SmartTP(cf, position)
    local success = false
    -- Thử requestEntrance trước
    pcall(function()
        ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", position or cf.Position)
        success = true
    end)
    task.wait(0.3)
    -- Nếu thất bại hoặc vẫn xa, dùng topos
    local hrp = HRP()
    if hrp and (hrp.Position - cf.Position).Magnitude > 50 then
        topos(cf)
    end
end

-- ─────────── EXTENDED: CheckColorRipIndra ───────────
local function CheckColorRipIndra()
    local mmb = {}
    pcall(function()
        for _, v in next, workspace.Map["Boat Castle"].Summoner.Circle:GetChildren() do
            if v:IsA("Part") and v:FindFirstChild("Part") and v.Part.BrickColor.Name == "Dark stone grey" then
                mmb[v.BrickColor.Name] = v
            end
        end
    end)
    return mmb
end

-- ─────────── EXTENDED: Material Monitor (Full) ───────────
local function MaterialMon()
    if not _G.SelectMaterial then return end
    local sel = _G.SelectMaterial

    -- World 3 specials
    if sel == "Angel Wings" then
        MMon = "Royal Soldier"
        MPos = CFrame.new(-7759.45898, 5606.93652, -1862.70276, -0.866007447, 0, -0.500031412, 0, 1, 0, 0.500031412, 0, -0.866007447)
        SP   = "SkyArea2"
    elseif sel == "Mystic Droplet" then
        MMon = "Water Fighter"
        MPos = CFrame.new(-3331.70459, 239.138336, -10553.3564, -0.29242146, 0, 0.95628953, 0, 1, 0, -0.95628953, 0, -0.29242146)
        SP   = "ForgottenIsland"
    elseif sel == "Vampire Fang" then
        MMon = "Vampire"
        MPos = CFrame.new(-6132.39453, 9.00769424, -1466.16919, -0.927179813, 0, -0.374617696, 0, 1, 0, 0.374617696, 0, -0.927179813)
        SP   = "Graveyard"
    elseif sel == "Gunpowder" then
        MMon = "Pistol Billionaire"
        MPos = CFrame.new(-185.693283, 84.7088699, 6103.62744, 0.90629667, 0, -0.422642082, 0, 1, 0, 0.422642082, 0, 0.90629667)
        SP   = "Mansion"
    elseif sel == "Conjured Cocoa" then
        MMon = "Chocolate Bar Battler"
        MPos = CFrame.new(582.828674, 25.5824986, -12550.7041, -0.766061664, 0, -0.642767608, 0, 1, 0, 0.642767608, 0, -0.766061664)
        SP   = "Chocolate"
    elseif sel == "Mini Tusk" then
        MMon = "Mythological Pirate"
        MPos = CFrame.new(-13456.0498, 469.433228, -7039.96436, 0, 0, 1, 0, 1, 0, -1, 0, 0)
        SP   = "BigMansion"
    elseif sel == "Fish Tail" then
        if PlaceId == 2753915549 then
            MMon = "Fishman Warrior"
            MPos = CFrame.new(60943.9023, 17.9492188, 1744.11133, 0.826706648, 0, -0.562633216, 0, 1, 0, 0.562633216, 0, 0.826706648)
            SP   = "Underwater City"
        elseif PlaceId == 7449423635 then
            MMon = "Fishman Captain"
            MPos = CFrame.new(-10828.1064, 331.825989, -9049.14648, -0.0912091732, 0, 0.995831788, 0, 1, 0, -0.995831788, 0, -0.0912091732)
            SP   = "PineappleTown"
        end
    elseif sel == "Magma Ore" then
        if PlaceId == 2753915549 then
            MMon = "Military Spy"
            MPos = CFrame.new(-5806.70068, 78.5000458, 8904.46973, 0.707134247, 0, 0.707079291, 0, 1, 0, -0.707079291, 0, 0.707134247)
            SP   = "Magma"
        elseif PlaceId == 4442272183 then
            MMon = "Lava Pirate"
            MPos = CFrame.new(-5158.77051, 14.4791956, -4654.2627, -0.848060489, 0, -0.529899538, 0, 1, 0, 0.529899538, 0, -0.848060489)
            SP   = "CircleIslandFire"
        end
    elseif sel == "Leather" or sel == "Scrap Metal" then
        if PlaceId == 2753915549 then
            MMon = "Pirate"
            MPos = CFrame.new(-967.433105, 13.5999937, 4034.24707, -0.258864403, 0, -0.965913713, 0, 1, 0, 0.965913713, 0, -0.258864403)
            SP   = "Pirate"
        elseif PlaceId == 4442272183 then
            MMon = "Mercenary"
            MPos = CFrame.new(-986.774475, 72.8755951, 1088.44653, -0.656062722, 0, 0.754706323, 0, 1, 0, -0.754706323, 0, -0.656062722)
            SP   = "DressTown"
        elseif PlaceId == 7449423635 then
            MMon = "Pirate Millionaire"
            MPos = CFrame.new(-118.809372, 55.4874573, 5649.17041, -0.965929747, 0, 0.258804798, 0, 1, 0, -0.258804798, 0, -0.965929747)
            SP   = "Default"
        end
    elseif sel == "Radiactive Material" then
        MMon = "Factory Staff"
        MPos = CFrame.new(-105.889565, 72.8076935, -670.247986, -0.965929747, 0, -0.258804798, 0, 1, 0, 0.258804798, 0, -0.965929747)
        SP   = "Bar"
    end
end

-- ─────────── EXTENDED: Sea 3 Quest Tracker ───────────
if World3 then
    FarmSection:AddSection("Quest Sea 3 — Tracker")

    local questInfo = FarmSection:AddParagraph({
        Title   = "Quest Status",
        Content = "Loading...",
    })

    task.spawn(function()
        while task.wait(2) do
            pcall(function()
                local visible = Plr.PlayerGui.Main.Quest.Visible
                if visible then
                    local title = Plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text
                    local prog  = ""
                    pcall(function()
                        prog = Plr.PlayerGui.Main.Quest.Container.QuestTitle.Kills.Text or ""
                    end)
                    questInfo:SetTitle("📋 Quest: " .. title .. " " .. prog)
                else
                    questInfo:SetTitle("📋 No active quest")
                end
            end)
        end
    end)

    -- Tyrant Checker
    local tyrantTimer = FarmSection:AddParagraph({
        Title   = "Tyrant Cooldown",
        Content = "Unknown",
    })

    task.spawn(function()
        while task.wait(5) do
            pcall(function()
                if workspace.Enemies:FindFirstChild("Tyrant of the Skies") then
                    tyrantTimer:SetTitle("🦅 Tyrant: SPAWNED!")
                elseif ReplicatedStorage:FindFirstChild("Tyrant of the Skies") then
                    tyrantTimer:SetTitle("🦅 Tyrant: In cache (nearby)")
                else
                    tyrantTimer:SetTitle("🦅 Tyrant: Not spawned")
                end
            end)
        end
    end)

    -- Katakuri Boss Checker
    local kataCooldown = FarmSection:AddParagraph({
        Title   = "Cake Prince Timer",
        Content = "Unknown",
    })
    task.spawn(function()
        while task.wait(5) do
            pcall(function()
                if workspace.Enemies:FindFirstChild("Cake Prince") then
                    kataCooldown:SetTitle("🎂 Cake Prince: SPAWNED!")
                elseif ReplicatedStorage:FindFirstChild("Cake Prince") then
                    kataCooldown:SetTitle("🎂 Cake Prince: Loading...")
                else
                    kataCooldown:SetTitle("🎂 Cake Prince: Not spawned — farming pre-boss")
                end
            end)
        end
    end)

    -- Dough King Checker  
    local doughStatus = FarmSection:AddParagraph({
        Title   = "Dough King",
        Content = "Unknown",
    })
    task.spawn(function()
        while task.wait(5) do
            pcall(function()
                if workspace.Enemies:FindFirstChild("Dough King") then
                    doughStatus:SetTitle("🍩 Dough King: SPAWNED!")
                else
                    doughStatus:SetTitle("🍩 Dough King: Not spawned")
                end
            end)
        end
    end)
end

-- ─────────── EXTENDED: Sea 2 — Additional bosses ───────────
if World2 then
    FarmSection:AddSection("Sea 2 — Extra Bosses")

    -- Factory (Auto)
    FarmSection:AddToggle("AutoKillFactory", {
        Title       = "Auto Kill Factory Core",
        Description = "Targets Factory Core boss specifically",
        Default     = false,
        Callback    = function(v)
            _G.AutoKillFactory = v
            if not v then StopCurrentTween() end
        end,
    })
    task.spawn(function()
        while task.wait() do
            if _G.AutoKillFactory then
                pcall(function()
                    local core = workspace.Enemies:FindFirstChild("Core")
                    if core and core:FindFirstChild("Humanoid") and core.Humanoid.Health > 0 then
                        repeat
                            task.wait()
                            AutoHaki()
                            EquipWeapon(_G.SelectWeapon)
                            core.HumanoidRootPart.CanCollide = false
                            core.Humanoid.WalkSpeed = 0
                            topos(CFrame.new(448.46756, 199.356781, -441.389252))
                            VirtualUser:CaptureController()
                            VirtualUser:Button1Down(Vector2.new(1280, 672))
                        until core.Humanoid.Health <= 0 or not _G.AutoKillFactory or not core.Parent
                    else
                        topos(CFrame.new(448.46756, 199.356781, -441.389252))
                    end
                end)
            end
        end
    end)

    -- Don Swan
    FarmSection:AddToggle("AutoKillDonSwan", {
        Title       = "Auto Kill Don Swan",
        Description = "Targets Don Swan boss in Sea 2",
        Default     = false,
        Callback    = function(v)
            _G.AutoKillDonSwan = v
            if not v then StopCurrentTween() end
        end,
    })
    task.spawn(function()
        while task.wait() do
            if _G.AutoKillDonSwan then
                pcall(function()
                    if workspace.Enemies:FindFirstChild("Don Swan") then
                        for _, v in pairs(workspace.Enemies:GetChildren()) do
                            if v.Name == "Don Swan" and v:FindFirstChild("Humanoid")
                                and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
                                repeat
                                    task.wait()
                                    AutoHaki()
                                    EquipWeapon(_G.SelectWeapon)
                                    v.HumanoidRootPart.CanCollide = false
                                    v.Humanoid.WalkSpeed = 0
                                    v.HumanoidRootPart.Size = Vector3.new(80, 80, 80)
                                    topos(v.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                    sethiddenproperty(Plr, "SimulationRadius", math.huge)
                                until not _G.AutoKillDonSwan or not v.Parent or v.Humanoid.Health <= 0
                            end
                        end
                    elseif ReplicatedStorage:FindFirstChild("Don Swan") then
                        topos(ReplicatedStorage:FindFirstChild("Don Swan").HumanoidRootPart.CFrame * CFrame.new(5, 10, 2))
                    end
                end)
            end
        end
    end)

    -- Darkbeard
    FarmSection:AddToggle("AutoKillDarkbeard", {
        Title       = "Auto Kill Darkbeard",
        Description = "Targets Darkbeard boss in Sea 2",
        Default     = false,
        Callback    = function(v)
            _G.AutoKillDarkbeard = v
            if not v then StopCurrentTween() end
        end,
    })
    task.spawn(function()
        while task.wait() do
            if _G.AutoKillDarkbeard then
                pcall(function()
                    if workspace.Enemies:FindFirstChild("Darkbeard") then
                        for _, v in pairs(workspace.Enemies:GetChildren()) do
                            if v.Name == "Darkbeard" and v:FindFirstChild("Humanoid")
                                and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
                                repeat
                                    task.wait()
                                    AutoHaki()
                                    EquipWeapon(_G.SelectWeapon)
                                    v.HumanoidRootPart.CanCollide = false
                                    v.Humanoid.WalkSpeed = 0
                                    v.HumanoidRootPart.Size = Vector3.new(80, 80, 80)
                                    topos(v.HumanoidRootPart.CFrame * CFrame.new(0, -20, 0))
                                    VirtualUser:CaptureController()
                                    VirtualUser:Button1Down(Vector2.new(1280, 672))
                                    sethiddenproperty(Plr, "SimulationRadius", math.huge)
                                until not _G.AutoKillDarkbeard or not v.Parent or v.Humanoid.Health <= 0
                            end
                        end
                    elseif ReplicatedStorage:FindFirstChild("Darkbeard") then
                        topos(ReplicatedStorage:FindFirstChild("Darkbeard").HumanoidRootPart.CFrame * CFrame.new(5, 10, 2))
                    end
                end)
            end
        end
    end)

    -- Awakened Ice Admiral
    FarmSection:AddToggle("AutoKillIceAdmiral", {
        Title       = "Auto Kill Awakened Ice Admiral",
        Default     = false,
        Callback    = function(v)
            _G.AutoKillIceAdmiral = v
            if not v then StopCurrentTween() end
        end,
    })
    task.spawn(function()
        while task.wait() do
            if _G.AutoKillIceAdmiral then
                pcall(function()
                    if workspace.Enemies:FindFirstChild("Awakened Ice Admiral") then
                        for _, v in pairs(workspace.Enemies:GetChildren()) do
                            if v.Name == "Awakened Ice Admiral" and v:FindFirstChild("Humanoid")
                                and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
                                repeat
                                    task.wait()
                                    AutoHaki()
                                    EquipWeapon(_G.SelectWeapon)
                                    v.HumanoidRootPart.CanCollide = false
                                    v.Humanoid.WalkSpeed = 0
                                    v.HumanoidRootPart.Size = Vector3.new(80, 80, 80)
                                    topos(v.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                    sethiddenproperty(Plr, "SimulationRadius", math.huge)
                                until not _G.AutoKillIceAdmiral or not v.Parent or v.Humanoid.Health <= 0
                            end
                        end
                    elseif ReplicatedStorage:FindFirstChild("Awakened Ice Admiral") then
                        topos(ReplicatedStorage:FindFirstChild("Awakened Ice Admiral").HumanoidRootPart.CFrame * CFrame.new(5, 10, 2))
                    end
                end)
            end
        end
    end)
end

-- ─────────── EXTENDED: Sea 1 — Boss Farm ───────────
if World1 then
    FarmSection:AddSection("Sea 1 — Bosses")

    local s1Bosses = {
        {name="The Gorilla King", size=40, offset=CFrame.new(0,30,0)},
        {name="Bobby",            size=50, offset=CFrame.new(0,25,0)},
        {name="Yeti",             size=60, offset=CFrame.new(0,30,0)},
        {name="Mob Leader",       size=50, offset=CFrame.new(0,25,0)},
        {name="Vice Admiral",     size=60, offset=CFrame.new(0,30,0)},
        {name="Warden",           size=50, offset=CFrame.new(0,25,0)},
        {name="Chief Warden",     size=60, offset=CFrame.new(0,30,0)},
        {name="Swan",             size=60, offset=CFrame.new(0,-20,0)},
        {name="Magma Admiral",    size=70, offset=CFrame.new(0,30,0)},
        {name="Fishman Lord",     size=60, offset=CFrame.new(0,30,0)},
        {name="Wysper",           size=50, offset=CFrame.new(0,-30,0)},
        {name="Cyborg",           size=60, offset=CFrame.new(0,25,0)},
        {name="Saber Expert",     size=60, offset=CFrame.new(0,25,0)},
    }

    for _, bossData in ipairs(s1Bosses) do
        local flagName = "AutoKill_" .. bossData.name:gsub(" ", "_")
        FarmSection:AddToggle(flagName, {
            Title   = "Kill " .. bossData.name,
            Default = false,
            Callback = function(v)
                _G[flagName] = v
                if not v then StopCurrentTween() end
            end,
        })
        local capturedBoss = bossData
        local capturedFlag = flagName
        task.spawn(function()
            while task.wait() do
                if _G[capturedFlag] then
                    pcall(function()
                        if workspace.Enemies:FindFirstChild(capturedBoss.name) then
                            for _, v in pairs(workspace.Enemies:GetChildren()) do
                                if v.Name == capturedBoss.name and v:FindFirstChild("Humanoid")
                                    and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
                                    repeat
                                        task.wait()
                                        AutoHaki()
                                        EquipWeapon(_G.SelectWeapon)
                                        v.HumanoidRootPart.CanCollide = false
                                        v.Humanoid.WalkSpeed = 0
                                        v.HumanoidRootPart.Size = Vector3.new(capturedBoss.size, capturedBoss.size, capturedBoss.size)
                                        topos(v.HumanoidRootPart.CFrame * capturedBoss.offset)
                                        sethiddenproperty(Plr, "SimulationRadius", math.huge)
                                    until not _G[capturedFlag] or not v.Parent or v.Humanoid.Health <= 0
                                end
                            end
                        elseif ReplicatedStorage:FindFirstChild(capturedBoss.name) then
                            topos(ReplicatedStorage:FindFirstChild(capturedBoss.name).HumanoidRootPart.CFrame * CFrame.new(5, 10, 2))
                        end
                    end)
                end
            end
        end)
    end
end

-- ─────────── EXTENDED: Smart Pause Status Display ───────────
SettingSection:AddSection("Farm Status Monitor")

local farmStatusLabel = SettingSection:AddParagraph({
    Title   = "🌾 Farm Status",
    Content = "Idle",
})

task.spawn(function()
    while task.wait(1) do
        pcall(function()
            local lines = {}
            if _G.FarmBone     then table.insert(lines, "✅ Farm Bone: Active" .. (_FarmPaused and " [PAUSED]" or "")) end
            if _G.FarmCake     then table.insert(lines, "✅ Farm Katakuri: Active" .. (_FarmPaused and " [PAUSED]" or "")) end
            if _G.AutoNear     then table.insert(lines, "✅ Farm Nearest: Active") end
            if _G.AutoBoss     then table.insert(lines, "✅ Farm Boss: " .. (_G.SelectBoss or "None")) end
            if _G.FarmDaiBan   then table.insert(lines, "✅ Farm Tyrant: Active") end
            if _G.AutoRaidPirate then table.insert(lines, "⚔️  Raid Pirate: Active") end
            if _G.Tweenfruit   then table.insert(lines, "🍇 Fruit Teleport: Active") end
            if _G.Grabfruit    then table.insert(lines, "🍇 Fruit Grab: Active") end
            if _G.AutoFarmMaterial then table.insert(lines, "⛏️  Farm Material: " .. (_G.SelectMaterial or "None")) end
            if _G.CollectBerry then table.insert(lines, "🫐 Collect Berry: Active") end
            if _G.FarmChest    then table.insert(lines, "🏴‍☠️ Farm Chest: Active") end
            if #lines == 0 then
                farmStatusLabel:SetTitle("💤 Farm Status: Idle")
            else
                farmStatusLabel:SetTitle("🌾 Active:\n" .. table.concat(lines, "\n"))
            end
        end)
    end
end)

-- ─────────── EXTENDED: Player Info Display ───────────
SettingSection:AddSection("Player Info")

local playerInfoLabel = SettingSection:AddParagraph({
    Title   = "👤 Player Info",
    Content = "Loading...",
})

task.spawn(function()
    while task.wait(3) do
        pcall(function()
            local level  = Plr.Data and Plr.Data.Level and Plr.Data.Level.Value or 0
            local beli   = Plr.Data and Plr.Data.Beli  and Plr.Data.Beli.Value  or 0
            local frag   = Plr.Data and Plr.Data.Fragments and Plr.Data.Fragments.Value or 0
            local hrp    = HRP()
            local posStr = hrp and string.format("%.0f, %.0f, %.0f", hrp.Position.X, hrp.Position.Y, hrp.Position.Z) or "Unknown"

            local info = string.format(
                "👤 %s\n🎮 Level: %d\n💰 Beli: %s\n💎 Frags: %d\n📍 Pos: %s",
                Plr.Name, level,
                tostring(beli):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""),
                frag, posStr
            )
            playerInfoLabel:SetTitle(info)
        end)
    end
end)

-- ─────────── EXTENDED: Auto Clip / No Clip ───────────
SettingSection:AddSection("Movement")

SettingSection:AddToggle("NoClip", {
    Title       = "No Clip",
    Description = "Walk through walls",
    Default     = false,
    Callback    = function(v)
        _G.Clip = v
        -- Không dùng Tween
    end,
})

task.spawn(function()
    while task.wait() do
        if _G.Clip then
            pcall(function()
                local char = Plr.Character
                if not char then return end
                for _, part in ipairs(char:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end)
        end
    end
end)

-- ─────────── EXTENDED: Auto Haki Toggle ───────────
SettingSection:AddToggle("AutoHakiToggle", {
    Title       = "Auto Haki",
    Description = "Automatically use Buso + Observation Haki",
    Default     = false,
    Callback    = function(v)
        _G.AutoHaki = v
        -- Không dùng Tween
    end,
})

-- ─────────── EXTENDED: Greyhop Toggle ───────────
SettingSection:AddToggle("GreybeardhopToggle", {
    Title       = "Server Hop When No Greybeard",
    Default     = false,
    Callback    = function(v) _G.Greybeardhop = v end,
})

SettingSection:AddToggle("EliteHunterHopToggle", {
    Title       = "Server Hop When No Elite Hunter Quest",
    Default     = false,
    Callback    = function(v) _G.AutoEliteHunterHop = v end,
})

SettingSection:AddToggle("CollectBerryHopToggle", {
    Title       = "Server Hop When No Berry Bush",
    Default     = false,
    Callback    = function(v) _G.CollectBerryHop = v end,
})

-- ─────────── EXTENDED: Bypass TP Toggle ───────────
SettingSection:AddToggle("BypassTPToggle", {
    Title       = "Bypass Teleport Mode",
    Description = "Use gradual teleport to avoid detection",
    Default     = false,
    Callback    = function(v) BypassTP = v end,
})

-- ─────────── EXTENDED: Fast Farm Delay ───────────
SettingSection:AddSlider("FarmDelay", {
    Title    = "Farm Loop Delay (ms)",
    Min      = 0, Max = 500, Default = 50, Rounding = 0,
    Callback = function(v)
        _G.Fast_Delay = v / 1000
    end,
})

-- ─────────── EXTENDED: Fruit Grabber Distance Filter ───────────
local _FruitGrabMaxDist = 10000

SettingSection:AddSlider("FruitGrabDistance", {
    Title    = "Max Fruit Grab Distance (studs)",
    Min      = 100, Max = 50000, Default = 10000, Rounding = 100,
    Callback = function(v)
        _FruitGrabMaxDist = v
    end,
})

-- Upgrade fruit grab to use distance filter
local origGrabFruitLoop = task.spawn(function()
    while task.wait(0.1) do
        if _G.Grabfruit then
            pcall(function()
                local hrp = HRP()
                if not hrp then return end
                for _, obj in pairs(workspace:GetChildren()) do
                    if string.find(obj.Name, "Fruit") and obj:FindFirstChild("Handle") then
                        local dist = (obj.Handle.Position - hrp.Position).Magnitude
                        if dist <= _FruitGrabMaxDist then
                            if _G.FarmBone or _G.FarmCake then PauseFarm("Grab Fruit") end
                            hrp.CFrame = obj.Handle.CFrame
                            task.wait(1.5)
                            if _FarmPaused then ResumeFarm() end
                        end
                    end
                end
            end)
        end
    end
end)

-- ===================================================
-- END OF EXTENDED CODE
-- ===================================================

-- ===================================================
-- ▶ ADVANCED COMBAT & UTILITY EXTENSIONS
-- ===================================================

-- ─────────── EXTENDED: Combo Attack System ───────────
-- Hệ thống combo tấn công với nhiều loại vũ khí kết hợp
local ComboPatterns = {
    MeleeSword = {
        {weapon="Melee", skills={"Z","X","C","V"}, clicks=2},
        {weapon="Sword", skills={"Z","X"},         clicks=3},
    },
    MeleeFruit = {
        {weapon="Melee", skills={"Z","X","C"},     clicks=1},
        {weapon="Fruit", skills={"Z","X","C","F"}, clicks=2},
    },
    FullCombo = {
        {weapon="Melee", skills={"Z","X","C","V"}, clicks=2},
        {weapon="Sword", skills={"Z","X"},         clicks=2},
        {weapon="Fruit", skills={"Z","X","C","F"}, clicks=1},
        {weapon="Gun",   skills={"Z","X"},         clicks=3},
    },
}

local _ActiveComboPattern = "FullCombo"
local _ComboEnabled       = false

local function ExecuteCombo(patternName)
    local pattern = ComboPatterns[patternName]
    if not pattern then return end
    for _, step in ipairs(pattern) do
        if not _ComboEnabled then break end
        local weaponName = FindWeapon(step.weapon)
        if weaponName then
            EquipWeapon(weaponName)
            task.wait(0.1)
            for _, sk in ipairs(step.skills) do
                Skill(sk)
                task.wait(0.08)
            end
            for _ = 1, step.clicks do
                Click()
                task.wait(0.05)
            end
        end
    end
end

SettingSection:AddSection("Combat System")

SettingSection:AddDropdown("ComboPattern", {
    Title   = "Combo Pattern",
    Values  = {"MeleeSword", "MeleeFruit", "FullCombo"},
    Default = "FullCombo",
    Callback = function(v) _ActiveComboPattern = v end,
})

SettingSection:AddToggle("AutoCombo", {
    Title       = "Auto Combo Attack",
    Description = "Execute skill combos automatically on nearby enemies",
    Default     = false,
    Callback    = function(v)
        _ComboEnabled = v
        -- Không dùng Tween trong combo → không cần StopTween
    end,
})

task.spawn(function()
    while task.wait(0.5) do
        if _ComboEnabled then
            pcall(function()
                local hrp = HRP()
                if not hrp then return end
                local hasTarget = false
                for _, v in pairs(workspace.Enemies:GetChildren()) do
                    if v:FindFirstChild("HumanoidRootPart") and v:FindFirstChild("Humanoid")
                        and v.Humanoid.Health > 0
                        and (v.HumanoidRootPart.Position - hrp.Position).Magnitude <= 60 then
                        hasTarget = true
                        break
                    end
                end
                if hasTarget then
                    ExecuteCombo(_ActiveComboPattern)
                end
            end)
        end
    end
end)

-- ─────────── EXTENDED: Enhanced Magnet System ───────────
-- Hệ thống magnet nâng cao kéo nhiều mob cùng lúc về điểm trung tâm
local _MagnetEnabled    = false
local _MagnetRadius     = 150
local _MagnetTargets    = {}
local _MagnetCenterPos  = CFrame.new()

local function UpdateMagnet()
    if not _MagnetEnabled then return end
    local hrp = HRP()
    if not hrp then return end
    _MagnetCenterPos = hrp.CFrame

    for _, v in pairs(workspace.Enemies:GetChildren()) do
        if v:FindFirstChild("HumanoidRootPart") and v:FindFirstChild("Humanoid")
            and v.Humanoid.Health > 0
            and (v.HumanoidRootPart.Position - hrp.Position).Magnitude <= _MagnetRadius then
            pcall(function()
                v.HumanoidRootPart.CanCollide = false
                v.HumanoidRootPart.Size       = Vector3.new(60, 60, 60)
                v.Humanoid.WalkSpeed          = 0
                v.Humanoid.JumpPower          = 0
                v.HumanoidRootPart.CFrame     = hrp.CFrame * CFrame.new(0, 15, 0)
                if v.Humanoid:FindFirstChild("Animator") then
                    v.Humanoid.Animator:Destroy()
                end
                sethiddenproperty(Plr, "SimulationRadius", math.huge)
            end)
        end
    end
end

SettingSection:AddToggle("MagnetEnabled", {
    Title       = "Enhanced Mob Magnet",
    Description = "Pull all nearby enemies to player position",
    Default     = false,
    Callback    = function(v)
        _MagnetEnabled = v
        -- Không dùng Tween trong magnet
    end,
})

SettingSection:AddSlider("MagnetRadius", {
    Title    = "Magnet Radius (studs)",
    Min      = 50, Max = 1000, Default = 150, Rounding = 10,
    Callback = function(v) _MagnetRadius = v end,
})

task.spawn(function()
    while task.wait(0.05) do
        if _MagnetEnabled then
            pcall(UpdateMagnet)
        end
    end
end)

-- ─────────── EXTENDED: Smart Weapon Switcher ───────────
-- Tự động chuyển vũ khí tốt nhất dựa trên loại kẻ địch
local WeaponPriority = {
    ["Fruit"]  = 1,  -- ưu tiên cao nhất
    ["Sword"]  = 2,
    ["Melee"]  = 3,
    ["Gun"]    = 4,
}

local _AutoWeaponSwitch = false

local function GetBestWeapon()
    local best     = nil
    local bestPrio = 999
    for _, v in pairs(Plr.Backpack:GetChildren()) do
        if v:IsA("Tool") then
            local wtype = v.ToolTip
            local prio  = WeaponPriority[wtype] or 10
            if prio < bestPrio then
                bestPrio = prio
                best     = v.Name
            end
        end
    end
    return best
end

SettingSection:AddToggle("AutoWeaponSwitch", {
    Title       = "Auto Best Weapon Select",
    Description = "Automatically equip the highest priority weapon",
    Default     = false,
    Callback    = function(v)
        _AutoWeaponSwitch = v
        -- Không dùng Tween
    end,
})

task.spawn(function()
    while task.wait(1) do
        if _AutoWeaponSwitch then
            pcall(function()
                local best = GetBestWeapon()
                if best and best ~= _G.SelectWeapon then
                    _G.SelectWeapon = best
                end
            end)
        end
    end
end)

-- ─────────── EXTENDED: Auto Revive / Respawn Manager ───────────
-- Tự động hồi sinh và quay lại vị trí farm
local _LastFarmCF     = CFrame.new()
local _AutoRespawn    = false
local _RespawnDelay   = 3

Plr.CharacterAdded:Connect(function(char)
    if _AutoRespawn then
        task.wait(_RespawnDelay)
        pcall(function()
            char:WaitForChild("HumanoidRootPart", 5)
            task.wait(1)
            topos(_LastFarmCF)
        end)
    end
end)

task.spawn(function()
    while task.wait(2) do
        if _G.FarmBone or _G.FarmCake or _G.AutoNear then
            pcall(function()
                local hrp = HRP()
                if hrp then _LastFarmCF = hrp.CFrame end
            end)
        end
    end
end)

SettingSection:AddToggle("AutoRespawnReturn", {
    Title       = "Auto Return to Farm After Respawn",
    Description = "Returns to last farm position after death",
    Default     = false,
    Callback    = function(v) _AutoRespawn = v end,
})

SettingSection:AddSlider("RespawnDelay", {
    Title    = "Respawn Delay (seconds)",
    Min      = 1, Max = 15, Default = 3, Rounding = 1,
    Callback = function(v) _RespawnDelay = v end,
})

-- ─────────── EXTENDED: SimRadius Manager ───────────
-- Quản lý SimulationRadius để tối ưu farm
local _SimRadiusEnabled = false
local SIM_RADIUS_VALUE  = math.huge

task.spawn(function()
    while task.wait(0.5) do
        if _SimRadiusEnabled then
            pcall(function()
                sethiddenproperty(Plr, "SimulationRadius", SIM_RADIUS_VALUE)
            end)
        end
    end
end)

SettingSection:AddToggle("SimRadiusBoost", {
    Title       = "Simulation Radius Boost",
    Description = "Keep SimulationRadius at max for better mob control",
    Default     = false,
    Callback    = function(v) _SimRadiusEnabled = v end,
})

-- ─────────── EXTENDED: Enhanced Chest Farm Logic ───────────
-- Tìm rương thông minh hơn với ưu tiên theo khoảng cách và kích thước
local _ChestFarmSmart  = false
local CHEST_MIN_DIST   = 0
local CHEST_MAX_DIST   = 5000

local function GetBestChest()
    local charPos  = (Plr.Character or Plr.CharacterAdded:Wait()):GetPivot().Position
    local tagged   = CollectionService:GetTagged("_ChestTagged")
    local best, bestScore = nil, math.huge

    for _, chest in ipairs(tagged) do
        if not chest:GetAttribute("IsDisabled") then
            local d = (chest:GetPivot().Position - charPos).Magnitude
            if d >= CHEST_MIN_DIST and d <= CHEST_MAX_DIST then
                -- Score = distance (thấp hơn = tốt hơn)
                local score = d
                if score < bestScore then
                    bestScore = score
                    best      = chest
                end
            end
        end
    end
    return best
end

SettingSection:AddToggle("SmartChestFarm", {
    Title       = "Smart Chest Farm Mode",
    Description = "Prioritize closest chest within range",
    Default     = false,
    Callback    = function(v)
        _ChestFarmSmart = v
        if not v then StopCurrentTween() end
    end,
})

SettingSection:AddSlider("ChestMaxDist", {
    Title    = "Max Chest Distance (studs)",
    Min      = 100, Max = 20000, Default = 5000, Rounding = 100,
    Callback = function(v) CHEST_MAX_DIST = v end,
})

task.spawn(function()
    while task.wait(0.3) do
        if _ChestFarmSmart then
            pcall(function()
                local chest = GetBestChest()
                if chest then
                    local cf = CFrame.new(chest:GetPivot().Position)
                    topos(cf)
                end
            end)
        end
    end
end)

-- ─────────── EXTENDED: Death Counter & Stats ───────────
local _DeathCount    = 0
local _KillCount     = 0
local _SessionStart  = tick()

Plr.CharacterAdded:Connect(function()
    _DeathCount = _DeathCount + 1
end)

-- Track kills via enemy deaths near player
task.spawn(function()
    while task.wait(0.5) do
        pcall(function()
            for _, v in pairs(workspace.Enemies:GetChildren()) do
                if v:FindFirstChild("Humanoid") and v.Humanoid.Health <= 0 then
                    local hrp = HRP()
                    if hrp and v:FindFirstChild("HumanoidRootPart") then
                        if (v.HumanoidRootPart.Position - hrp.Position).Magnitude <= 100 then
                            _KillCount = _KillCount + 1
                        end
                    end
                end
            end
        end)
    end
end)

SettingSection:AddSection("Session Stats")

local statsLabel = SettingSection:AddParagraph({
    Title   = "📊 Session Stats",
    Content = "Loading...",
})

task.spawn(function()
    while task.wait(5) do
        pcall(function()
            local elapsed = tick() - _SessionStart
            local mins    = math.floor(elapsed / 60)
            local secs    = math.floor(elapsed % 60)
            statsLabel:SetTitle(string.format(
                "📊 Session Stats\n⏱ Time: %dm %ds\n⚔️  Kills: %d\n💀 Deaths: %d\n📈 KPM: %.1f",
                mins, secs, _KillCount, _DeathCount,
                elapsed > 0 and (_KillCount / (elapsed/60)) or 0
            ))
        end)
    end
end)

-- ─────────── EXTENDED: Greybeard Hop Config ───────────
SettingSection:AddSection("Advanced Config")

SettingSection:AddToggle("BypassGodmode", {
    Title       = "Bypass Godmode Mode",
    Description = "Extra layer of protection during farm",
    Default     = false,
    Callback    = function(v)
        _G.BypassGodmode = v
        if v then
            task.spawn(function()
                while _G.BypassGodmode do
                    pcall(function()
                        local hum = Plr.Character and Plr.Character:FindFirstChild("Humanoid")
                        if hum then
                            hum.MaxHealth = math.huge
                            hum.Health    = math.huge
                        end
                    end)
                    task.wait(0.1)
                end
            end)
        end
        -- Không dùng Tween
    end,
})

-- ─────────── EXTENDED: Auto collect dropped items ───────────
local _AutoCollectDrop = false

SettingSection:AddToggle("AutoCollectDrop", {
    Title       = "Auto Collect Dropped Items",
    Description = "Auto pick up items dropped by enemies",
    Default     = false,
    Callback    = function(v) _AutoCollectDrop = v end,
})

task.spawn(function()
    while task.wait(0.2) do
        if _AutoCollectDrop then
            pcall(function()
                local hrp = HRP()
                if not hrp then return end
                -- Check for tools/items on ground
                for _, obj in pairs(workspace:GetChildren()) do
                    if obj:IsA("Tool") and (obj.Position - hrp.Position).Magnitude <= 30 then
                        pcall(function()
                            VirtualInputManager:SendKeyEvent(true,  Enum.KeyCode.E, false, game)
                            task.wait(0.05)
                            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
                        end)
                    end
                end
            end)
        end
    end
end)

-- ─────────── EXTENDED: Optimized Farm Loop (performance) ───────────
-- Loop chính tối ưu hoá để giảm lag
local FARM_TICK_RATE     = 0.05   -- giây mỗi tick farm
local ENEMY_CHECK_RADIUS = 5000   -- radius tìm enemy

local function FindNearestEnemy(radius, nameFilter)
    local hrp     = HRP()
    if not hrp then return nil end
    local best, bestDist = nil, radius or ENEMY_CHECK_RADIUS

    for _, v in pairs(workspace.Enemies:GetChildren()) do
        if v:FindFirstChild("HumanoidRootPart") and v:FindFirstChild("Humanoid")
            and v.Humanoid.Health > 0 then
            if not nameFilter or v.Name == nameFilter then
                local d = (v.HumanoidRootPart.Position - hrp.Position).Magnitude
                if d < bestDist then
                    bestDist = d
                    best     = v
                end
            end
        end
    end
    return best
end

-- ─────────── EXTENDED: Island Quick-TP Buttons ───────────
if World3 then
    TPSection:AddSection("Quick Teleport Sea 3")
    local sea3QuickTP = {
        {"Haunted Castle",    CFrame.new(-9515.372, 164.006, 5786.061)},
        {"Cake Island",       CFrame.new(-1884.775, 19.328, -11666.897)},
        {"Tiki Outpost",      CFrame.new(-16218.683, 9.086, 445.618)},
        {"Dragon Dojo",       CFrame.new(5743.319, 1206.91, 936.011)},
        {"Hydra Island",      CFrame.new(5291.249, 1005.443, 393.762)},
        {"Floating Turtle",   CFrame.new(-13274.528, 531.821, -7579.223)},
        {"Great Tree",        CFrame.new(2681.274, 1682.809, -7190.985)},
        {"Port Town",         CFrame.new(-226.751, 20.603, 5538.34)},
        {"Castle On The Sea", CFrame.new(-5083.26, 314.606, -3175.673)},
    }
    for _, entry in ipairs(sea3QuickTP) do
        local name, cf = entry[1], entry[2]
        TPSection:AddButton({
            Title    = "→ " .. name,
            Callback = function() topos(cf) end,
        })
    end
elseif World2 then
    TPSection:AddSection("Quick Teleport Sea 2")
    local sea2QuickTP = {
        {"The Cafe",         CFrame.new(-380.479, 77.22, 255.826)},
        {"Factory",          CFrame.new(424.127, 211.162, -427.54)},
        {"Punk Hazard",      CFrame.new(-6127.654, 15.952, -5040.286)},
        {"Forgotten Island", CFrame.new(-3352.9, 285.01, -10534.84)},
        {"Ussop Island",     CFrame.new(4816.862, 8.46, 2863.82)},
        {"Ice Castle",       CFrame.new(753.143, 408.236, -5274.615)},
    }
    for _, entry in ipairs(sea2QuickTP) do
        local name, cf = entry[1], entry[2]
        TPSection:AddButton({
            Title    = "→ " .. name,
            Callback = function() topos(cf) end,
        })
    end
elseif World1 then
    TPSection:AddSection("Quick Teleport Sea 1")
    local sea1QuickTP = {
        {"Marine",           CFrame.new(-2566.43, 6.856, 2045.256)},
        {"Jungle",           CFrame.new(-1612.796, 36.852, 149.128)},
        {"Pirate Village",   CFrame.new(-1181.309, 4.751, 3803.546)},
        {"Sky Island 1",     CFrame.new(-483.734, 332.038, 595.327)},
        {"Magma Village",    CFrame.new(-5247.716, 12.884, 8504.969)},
        {"Prison",           CFrame.new(4875.33, 5.652, 734.85)},
        {"MarineFord",       CFrame.new(-4914.821, 50.964, 4281.028)},
    }
    for _, entry in ipairs(sea1QuickTP) do
        local name, cf = entry[1], entry[2]
        TPSection:AddButton({
            Title    = "→ " .. name,
            Callback = function() topos(cf) end,
        })
    end
end

-- ─────────── EXTENDED: Raid Monitor (Sea 2 & 3) ───────────
if World2 or World3 then
    RFSection:AddSection("Raid Monitor")

    local raidStatus = RFSection:AddParagraph({
        Title   = "⚔️  Raid Status",
        Content = "Checking...",
    })

    local raidNames = {
        "Darkbeard", "Indra", "Phoenix", "Swan", "Dough King",
        "Cake Prince", "Tyrant of the Skies",
    }

    task.spawn(function()
        while task.wait(3) do
            pcall(function()
                local activeRaids = {}
                for _, name in ipairs(raidNames) do
                    if workspace.Enemies:FindFirstChild(name) or ReplicatedStorage:FindFirstChild(name) then
                        table.insert(activeRaids, name)
                    end
                end
                if #activeRaids > 0 then
                    raidStatus:SetTitle("⚔️  Active Raids:\n" .. table.concat(activeRaids, "\n"))
                else
                    raidStatus:SetTitle("⚔️  No active raids")
                end
            end)
        end
    end)

    -- Auto Join Raid
    RFSection:AddToggle("AutoJoinRaid", {
        Title       = "Auto Join Nearest Raid",
        Description = "Automatically joins any raid that spawns nearby",
        Default     = false,
        Callback    = function(v)
            _G.AutoJoinRaid = v
            if not v then StopCurrentTween() end
        end,
    })

    task.spawn(function()
        while task.wait(2) do
            if _G.AutoJoinRaid then
                pcall(function()
                    for _, name in ipairs(raidNames) do
                        local raidObj = ReplicatedStorage:FindFirstChild(name)
                        if raidObj and raidObj:FindFirstChild("HumanoidRootPart") then
                            local dist = (raidObj.HumanoidRootPart.Position - HRP().Position).Magnitude
                            if dist <= 8000 then
                                -- Pause current farm
                                if _G.FarmBone or _G.FarmCake then PauseFarm("Auto Join Raid") end
                                topos(raidObj.HumanoidRootPart.CFrame * CFrame.new(5, 10, 2))
                                task.wait(2)
                                -- Resume after teleport
                                if _FarmPaused then ResumeFarm() end
                                break
                            end
                        end
                    end
                end)
            end
        end
    end)

    -- Auto Claim Raid Rewards
    RFSection:AddToggle("AutoClaimRaid", {
        Title       = "Auto Claim Raid Rewards",
        Description = "Automatically claim rewards after raid ends",
        Default     = false,
        Callback    = function(v) _G.AutoClaimRaid = v end,
    })

    task.spawn(function()
        while task.wait(1) do
            if _G.AutoClaimRaid then
                pcall(function()
                    -- Check for reward claim UI
                    local gui = Plr.PlayerGui:FindFirstChild("Main")
                    if gui then
                        local rewardFrame = gui:FindFirstChild("RaidReward") or gui:FindFirstChild("Reward")
                        if rewardFrame and rewardFrame.Visible then
                            local claimBtn = rewardFrame:FindFirstChild("Claim") or rewardFrame:FindFirstChild("ClaimButton")
                            if claimBtn then
                                pcall(function()
                                    claimBtn.MouseButton1Click:Fire()
                                end)
                            end
                        end
                    end
                end)
            end
        end
    end)
end

-- ─────────── EXTENDED: Notification System ───────────
local function RoyxNotify(title, msg, duration)
    pcall(function()
        Fluent:Notify({
            Title    = "🏴‍☠️ " .. title,
            Content  = msg,
            Duration = duration or 4,
        })
    end)
end

-- Notify khi fruit spawn
task.spawn(function()
    while task.wait(0.5) do
        if _G.Tweenfruit or _G.Grabfruit then
            pcall(function()
                for _, obj in pairs(workspace:GetChildren()) do
                    if string.find(obj.Name, "Fruit") and obj:FindFirstChild("Handle") then
                        RoyxNotify("Fruit Spawned!", "🍎 " .. obj.Name .. " has spawned!", 5)
                    end
                end
            end)
        end
    end
end)

-- Notify khi boss spawn
task.spawn(function()
    while task.wait(3) do
        if _G.AutoBoss and _G.SelectBoss and _G.SelectBoss ~= "" then
            pcall(function()
                if workspace.Enemies:FindFirstChild(_G.SelectBoss) or ReplicatedStorage:FindFirstChild(_G.SelectBoss) then
                    -- Boss spawned
                end
            end)
        end
    end
end)

-- ─────────── EXTENDED: Key Bind Support ───────────
-- Hỗ trợ phím tắt tùy chỉnh
local KeyBinds = {
    [Enum.KeyCode.F1] = function() _G.FarmBone  = not (_G.FarmBone  or false); RoyxNotify("Farm Bone",  _G.FarmBone  and "ON" or "OFF") end,
    [Enum.KeyCode.F2] = function() _G.FarmCake  = not (_G.FarmCake  or false); RoyxNotify("Farm Katakuri", _G.FarmCake and "ON" or "OFF") end,
    [Enum.KeyCode.F3] = function() _G.AutoNear  = not (_G.AutoNear  or false); RoyxNotify("Farm Nearest", _G.AutoNear and "ON" or "OFF") end,
    [Enum.KeyCode.F4] = function() _G.Tweenfruit= not (_G.Tweenfruit or false); RoyxNotify("Fruit TP", _G.Tweenfruit and "ON" or "OFF") end,
    [Enum.KeyCode.F5] = function() StopCurrentTween(); _FarmPaused = false; RoyxNotify("Stop", "All tweens stopped!") end,
}

game:GetService("UserInputService").InputBegan:Connect(function(input, gpe)
    if gpe then return end
    local fn = KeyBinds[input.KeyCode]
    if fn then pcall(fn) end
end)

SettingSection:AddSection("Key Binds")
SettingSection:AddParagraph({
    Title   = "⌨️  Default Key Binds",
    Content = "F1 = Toggle Farm Bone\nF2 = Toggle Farm Katakuri\nF3 = Toggle Farm Nearest\nF4 = Toggle Fruit TP\nF5 = Stop All Tweens",
})

-- ===================================================
-- FINAL INIT
-- ===================================================

-- Đảm bảo SaveManager load config đúng
pcall(function()
    SaveManager:LoadAutoloadConfig()
end)

print("=== [RoyxHub] All systems initialized ===")
print("=== [RoyxHub] Smart Farm Pause: " .. (_FarmPaused and "PAUSED" or "ACTIVE") .. " ===")
print("=== [RoyxHub] World: " .. (World1 and "Sea 1" or World2 and "Sea 2" or World3 and "Sea 3" or "Unknown") .. " ===")

