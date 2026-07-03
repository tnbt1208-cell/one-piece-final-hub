-- SON HUB V4 - Phiên bản WindUI
-- Được tạo bởi SonDepTrai

Giao diện người dùng WindUI cục bộ
local cloneref = (cloneref or clonereference or function(instance) return instance end)
local ReplicatedStorage = cloneref(game:GetService("ReplicatedStorage"))
local RunService = cloneref(game:GetService("RunService"))

LÀM
    cục bộ ổn, kết quả = pcall(function()
        return require("./src/Init")
    kết thúc)
    nếu được thì
        WindUI = kết quả
    khác
        nếu RunService:IsStudio() hoặc không ghi tệp thì
            WindUI = require(ReplicatedStorage:WaitForChild("WindUI"):WaitForChild("Init"))
        khác
            WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"))()
        kết thúc
    kết thúc
kết thúc

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local VirtualInput = game:GetService("VirtualInputManager")
local VirtualUser = game:GetService("VirtualUser")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")
local Player = Players.LocalPlayer
local TeleportService = game:GetService("TeleportService")
local GuiService = game:GetService("GuiService")

local isMobile = UserInputService.TouchEnabled
Kích thước màn hình cục bộ = workspace.CurrentCamera.ViewportSize
local isSmallScreen = screenSize.X < 800 or screenSize.Y < 600 or isMobile

cục bộ FarmEnabled = false
local ChestEnabled = false
local SelectedWeapon = nil
local ForceEquip = false
local HakiQuestEnabled = false
local CollectedRings = {}
local CurrentTarget = nil
local AntiAFKEnabled = true
local KillActive = false
local CurrentKillTarget = nil
Chế độ nông trại cục bộ = "Dễ"
local AutoBringCompass = false
AutoBringOldBook cục bộ = false
cục bộ FlyEnabled = false
Tốc độ bay cục bộ = 200
local FlyConnection = nil
local NoclipEnabled = false
local NoclipConnection = nil
ESPEnabled cục bộ = false
local ESPFolder = nil
local ESPConnection = nil
local menuVisible = true
local AutoHakiEnabled = false
local TweenSpeed ​​= 1.0

local AutoSkillEnabled = false
local SelectedSkills = {}
local AvailableSkills = {"Z", "X", "C", "V", "B", "N", "Y", "G", "H", "J", "K", "L", "Q", "T", "F", "U", "P", "E", "R"}

-- BIẾN THÊM MỚI THEO YÊU CẦU
local AimEnabled = false
local HoldSkill7sEnabled = false
local IsHoldingScreen = false
local HoldStartTime = 0

AutoBringNormalFruit cục bộ = false
AutoBringDemonFruit cục bộ = false

local NormalFruitNames = {
    ["apple"]=true, ["banana"]=true, ["greenapple"]=true,
    ["dưa lưới"]=đúng, ["bí ngô"]=đúng,
    ["dưa lưới"]=đúng, ["lê gai"]=đúng
}

local RAYLEIGH_POSITION = Vector3.new(-1009.7536010742188, 4011.46484375, 10135.1171875)
local SHOP_EMOTES_POSITION = Vector3.new(1514.7469482421875, 260.38421630859375, 2163.8037109375)

local OldBookCollected = false
local AutoChestForOldBook = false
local IsSearchingOldBook = false
local OldBookMonitoringEnabled = false

local hardcoreMobs = {
    ["Cá Sấu Cấp 2000"] = true, ["Râu Trắng Cấp 20000"] = true,
    ["Lv2000 Vokun"] = đúng, ["Lv40 Cave Demon [Suy yếu]"] = đúng,
    ["Đội trưởng xạ thủ cấp 8000"] = đúng, ["Thủ lĩnh băng cướp"] = đúng,
    ["Bart Nospris"] = đúng, ["Thợ săn quỷ"] = đúng,
    ["Đại úy sa ngã"] = đúng, ["Rayleigh"] = đúng,
}

local easyMobs = {
    ["Lv1Crab"] = true, ["Lvl1 Boar"] = true, ["Lvl11 Boar"] = true, ["Lvl12 Boar"] = true,
    ["Lvl12 Thug"] = true, ["Lvl14 Bandit"] = true, ["Lvl14 Boar"] = true, ["Lvl15 Bandit"] = true,
    ["Lvl15 Boar"] = true, ["Lvl15 Thug"] = true, ["Lvl16 Boar"] = true, ["Lvl17 Thug"] = true,
    ["Cấp độ 186 Quỷ Hang Động"] = true, ["Cấp độ 188 Quỷ Hang Động"] = true, ["Cấp độ 198 Quỷ Hang Động"] = true,
    ["Lv20 Thief"] = true, ["Lv22 Thug"] = true, ["Lv23 Thug"] = true,
    ["Lv24 Thug"] = true, ["Lv24 Fred"] = true,
    ["Lv28 Fredde"] = true, ["Lv28 Freyd"] = true,
    ["Lv28 Friedrich"] = đúng, ["Lv29 Frued"] = đúng, ["Lv3 Crab"] = đúng,
    ["Lv30 Thug"] = true, ["Lv32 Fredric"] = true, ["Lv32 Thief"] = true,
    ["Lv34 Freddi"] = đúng, ["Lv360 Bruno"] = đúng,
    ["Lv4 Angry Freddy"] = true, ["Lv4 Boar"] = true, ["Lv4 Crab"] = true, ["Lv40 Thug"] = true,
    ["Lv440 Buster"] = true, ["Lv5 Crab"] = true, ["Lv500 Bucky"] = true, ["Lv9 Bandit Traitor"] = true,
}

local mediumMobs = {
    ["Lv219 Cave Demon"] = true, ["Lv2000 Vokun"] = true, ["Lv300 King Crab"] = true,
}

Tên các loại trái cây cục bộ = {
    "Trái cây chắn", "Trái cây bơi", "Trái cây mùa xuân", "Trái cây dây",
    "Trái cây quay", "Trái cây tan chảy", "Trái cây tuyết", "Trái cây trượt",
    "Trái cây chậm chạp", "Trái cây rung chuyển", "Trái cây cát", "Trái cây ầm ầm",
    "Trái cây huyết tương", "Trái cây phượng hoàng", "Trái cây bàn chân", "Trái cây trật tự",
    "Quả Magma", "Quả Ope", "Quả May Mắn", "Quả Tình Yêu",
    "Trái cây nhẹ", "Trái cây nóng", "Trái cây dẻo", "Trái cây trọng lực",
    "Trái cây khí", "Trái cây nổi", "Trái cây bùng cháy", "Trái cây kim cương",
    "Trái cây sẫm màu", "Trái cây nhân bản", "Trái cây trong suốt", "Trái cây cắt nhỏ",
    "Trái cây ớt", "Trái cây kẹo", "Trái cây bom", "Trái cây Phật"
}

local _old_getgc = getgc
nếu _old_getgc thì
    getgc = hàm(...)
        kết quả cục bộ = {_old_getgc(...)}
        trở lại {}
    kết thúc
kết thúc

local _old_getgenv = getgenv
nếu _old_getgenv thì
    getgenv = hàm(...)
        local env = _old_getgenv(...)
        local safe_env = {}
        for k, v in pairs(env) do
            safe_env[k] = v
        kết thúc
        trả về safe_env
    kết thúc
kết thúc

local _old_hookfunction = hookfunction
nếu _old_hookfunction thì
    hàm móc = hàm(...)
        trở lại ...
    kết thúc
kết thúc

local _old_RemoteEvent = Instance.new("RemoteEvent")
local protectedRemotes = {}

local _old_humanoid = Instance.new("Humanoid")
hàm cục bộ protectHumanoid(humanoid)
    nếu không phải hình người thì trả về kết thúc
    local oldWS = humanoid.WalkSpeed
    local oldJP = humanoid.JumpPower
    
    humanoid:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
        nếu humanoid.WalkSpeed ​​> 100 thì
            humanoid.WalkSpeed ​​= 16
        kết thúc
    kết thúc)
    
    humanoid:GetPropertyChangedSignal("JumpPower"):Connect(function()
        nếu humanoid.JumpPower > 100 thì
            humanoid.JumpPower = 50
        kết thúc
    kết thúc)
kết thúc

hàm cục bộ protectTeleport()
    hàm cục bộ onCFrameChange(root)
        nếu không phải là root thì trả về end
        local oldCF = root.CFrame
        root:GetPropertyChangedSignal("CFrame"):Connect(function()
            local newPos = root.Position
            local oldPos = oldCF.Position
            khoảng cách cục bộ = (vị trí mới - vị trí cũ).Độ lớn
            
            nếu khoảng cách > 500 và không phải root:GetAttribute("AllowTeleport") thì
                root.CFrame = oldCF
            kết thúc
            oldCF = root.CFrame
        kết thúc)
    kết thúc
kết thúc

hàm cục bộ protectEnvironment()
    local env = getfenv()
    cục bộ được bảo vệ = {
        "loadstring", "pcall", "xpcall", "task", "coroutine",
        "setfenv", "getfenv", "newproxy"
    }
    
    for _, name in ipairs(protected) do
        nếu env[name] thì
            env[name] = nil
        kết thúc
    kết thúc
kết thúc

hàm cục bộ protectHooks()
    mức độ nguy hiểm cục bộ = {
        "yêu cầu", "in", "cảnh báo", "lỗi",
        "tostring", "tonumber", "type", "typeof"
    }
    
    for _, name in ipairs(critical) do
        nếu _G[tên] thì
            cục bộ gốc = _G[tên]
            _G[name] = hàm(...)
                trả về bản gốc(...)
            kết thúc
        kết thúc
    kết thúc
kết thúc

hàm cục bộ protectMemory()
    hàm cục bộ randomizeTable(t)
        nếu kiểu dữ liệu (t) ~= "table" thì trả về kết thúc.
        for i = 1, 10 do
            khóa cục bộ = math.random(1, 1000000)
            t[key] = key
        kết thúc
    kết thúc
    
    local protectedTables = {
        _G, trò chơi, không gian làm việc, Người chơi, Lưu trữ sao chép
    }
    
    for _, tbl in ipairs(protectedTables) do
        randomizeTable(tbl)
    kết thúc
kết thúc

hàm cục bộ protectExecutor()
    người thực thi cục bộ = {
        "Synapse", "Krnl", "Scriptware", "Arceus", "Nova",
        "Fluxus", "Vega", "Azusa", "Crack", "Aegis"
    }
    
    for _, name in ipairs(executors) do
        nếu _G[tên] thì
            _G[name] = nil
        kết thúc
        nếu _G["_" .. tên] thì
            _G["_" .. tên] = nil
        kết thúc
    kết thúc
kết thúc

hàm cục bộ applyAntiCheat()
    pcall(function()
        bảo vệ môi trường()
        protectHooks()
        bảo vệ bộ nhớ()
        bảo vệ Executor()
        bảo vệ dịch chuyển tức thời()
    kết thúc)
kết thúc

hàm cục bộ monitorDetection()
    hàm cục bộ checkSuspicious()
        local gc = pcall(getgc)
        nếu gc thì
            nếu getgc thì
                getgc = nil
            kết thúc
        kết thúc
        
        local genv = pcall(getgenv)
        nếu genv thì
            nếu getgenv thì
                getgenv = nil
            kết thúc
        kết thúc
    kết thúc
    
    task.spawn(function()
        trong khi đúng vậy
            nhiệm vụ.chờ(5)
            pcall(checkSuspicious)
        kết thúc
    kết thúc)
kết thúc

applyAntiCheat()
monitorDetection()

Người chơi.Nhân vật được thêm vào:Kết nối(hàm(char)
    local hum = char:FindFirstChildOfClass("Humanoid")
    nếu tiếng vo ve thì
        bảo vệ Humanoid(hum)
    kết thúc
kết thúc)

hàm cục bộ getCharacter()
    Trả về Player.Character hoặc Player.CharacterAdded:Wait()
kết thúc

hàm cục bộ getLevelFromName(name)
    if type(name) ~= "string" then return 0 end
    cấp độ cục bộ = tên:match("Lv(%d+)")
    nếu level thì trả về tonumber(level) hoặc 0 end
    cấp độ = tên:match("Lvl(%d+)")
    nếu level thì trả về tonumber(level) hoặc 0 end
    trả về 0
kết thúc

hàm cục bộ isGunslinger(name)
    if type(name) ~= "string" then return false end
    return string.find(name, "Gunslinger") and true or false
kết thúc

hàm cục bộ IsValidMobForMode(mobName)
    if type(mobName) ~= "string" then return false end
    if isGunslinger(mobName) then return false end
    if FarmMode == "Easy" then return easyMobs[mobName] == true end
    nếu FarmMode == "Medium" thì
        nếu hardcoreMobs[mobName] thì trả về false
        cấp độ cục bộ = getLevelFromName(mobName)
        trả về level > 200 hoặc mediumMobs[mobName] == true
    kết thúc
    if FarmMode == "Hardcore" then return hardcoreMobs[mobName] == true end
    trả về false
kết thúc

local Remotes = ReplicatedStorage:FindFirstChild("Remotes")
local DamageEvent = Remotes and Remotes:FindFirstChild("DamageEvent")
local SkillsReceiverEvent = Remotes and Remotes:FindFirstChild("SkillsReceiverEvent")
local KeyBindEvent = Remotes and Remotes:FindFirstChild("KeyBindEvent")

hàm cục bộ getTableKick()
    local char = getCharacter()
    nếu không phải là ký tự thì trả về nil.
    công cụ cục bộ = char:FindFirstChild("Table Kick")
    nếu công cụ thì trả về công cụ kết thúc
    local backpack = Player:FindFirstChild("Backpack")
    nếu là ba lô thì
        công cụ = ba lô:TìmConĐầuTiên("Đá Bàn")
        nếu công cụ thì trả về công cụ kết thúc
    kết thúc
    trả về nil
kết thúc

hàm cục bộ getToolByName(toolName)
    nếu không phải là toolName thì trả về nil.
    local backpack = Player:FindFirstChild("Backpack")
    nếu là ba lô thì
        công cụ cục bộ = ba lô:TìmConĐầuTiên(tên công cụ)
        nếu công cụ và công cụ: Là một ("Công cụ") thì trả về công cụ.
    kết thúc
    local char = getCharacter()
    trả về char và char:FindFirstChild(toolName)
kết thúc

hàm cục bộ equipWeapon(toolName)
    nếu không phải toolName hoặc không phải ForceEquip thì trả về false.
    công cụ cục bộ = getToolByName(toolName)
    nếu không phải là công cụ thì trả về false.
    local char = getCharacter()
    nếu không phải là ký tự thì trả về false.
    nếu tool.Parent khác char thì
        pcall(function() tool.Parent = char end)
        task.wait(0.1)
    kết thúc
    trả về tool.Parent == char
kết thúc

hàm cục bộ tweenToPosition(position, offset, silent)
    im lặng = im lặng hoặc sai
    offset = offset hoặc Vector3.new(0, 3, 0)
    local char = getCharacter()
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    nếu không phải hrp thì trả về false end
    
    hrp:SetAttribute("AllowTeleport", true)
    
    local targetCFrame = CFrame.new(position + offset)
    khoảng cách cục bộ = (hrp.Position - targetCFrame.Position).Magnitude
    local baseDuration = math.min(0.3 + (distance / 1000), 2.5)
    thời lượng cục bộ = thời lượng cơ sở / tốc độ chuyển động
    
    local tweenInfo = TweenInfo.new(
        khoảng thời gian,
        Enum.EasingStyle.Quad,
        Enum.EasingDirection.Out
    )
    
    local tween = TweenService:Create(hrp, tweenInfo, {CFrame = targetCFrame})
    
    cục bộ đã hoàn thành = sai
    tween.Completed:Connect(function()
        đã hoàn thành = đúng
        hrp:SetAttribute("AllowTeleport", false)
    kết thúc)
    
    tween:Play()
    
    thời gian chờ cục bộ = thời lượng + 0,5
    local start = tick()
    trong khi chưa hoàn thành và tick() - bắt đầu < thời gian chờ thì
        task.wait(0.05)
    kết thúc
    
    nếu không hoàn thành thì
        hrp:SetAttribute("AllowTeleport", false)
        pcall(function()
            hrp.CFrame = targetCFrame
        kết thúc)
    kết thúc
    
    trả về giá trị đúng
kết thúc

task.spawn(function()
    trong khi tác vụ.wait(0.5) thực hiện
        nếu ForceEquip và SelectedWeapon thì
            local char = getCharacter()
            nếu char thì
                local currentTool = char:FindFirstChildWhichIsA("Tool")
                Nếu currentTool hoặc currentTool.Name khác SelectedWeapon thì
                    trang bị vũ khí (Vũ khí đã chọn)
                kết thúc
            kết thúc
        kết thúc
    kết thúc
kết thúc)

task.spawn(function()
    hàm cục bộ pressKey(key)
        local keyCode = Enum.KeyCode[key]
        nếu không phải là mã khóa thì trả về kết thúc
        pcall(function()
            VirtualInput:SendKeyEvent(true, keyCode, false, game)
            task.wait(0.05)
            VirtualInput:SendKeyEvent(false, keyCode, false, game)
        kết thúc)
    kết thúc
    
    Chỉ số kỹ năng cục bộ = 1
    local skillKeys = {}
    
    trong khi đúng vậy
        task.wait(0.15)
        nếu không bật AutoSkillEnabled thì
            skillIndex = 1
            Tiếp tục
        kết thúc
        
        skillKeys = {}
        đối với kỹ năng, được chọn theo cặp (SelectedSkills)
            nếu được chọn thì
                table.insert(skillKeys, skill)
            kết thúc
        kết thúc
        
        nếu #skillKeys == 0 thì tiếp tục end
        
        nếu skillIndex > #skillKeys thì
            skillIndex = 1
        kết thúc
        
        pressKey(skillKeys[skillIndex])
        skillIndex = skillIndex + 1
    kết thúc
kết thúc)

task.spawn(function()
    trong khi đúng vậy
        nhiệm vụ.chờ(2)
        Nếu AutoHaki không được bật thì tiếp tục.
        local char = getCharacter()
        nếu char thì
            quan sát cục bộ = char:GetAttribute("Quan sát")
            nếu không phải là quan sát thì
                pcall(function()
                    VirtualInput:SendKeyEvent(true, Enum.KeyCode.R, false, game)
                    task.wait(0.1)
                    VirtualInput:SendKeyEvent(false, Enum.KeyCode.R, false, game)
                kết thúc)
            kết thúc
        kết thúc
    kết thúc
kết thúc)

task.spawn(function()
    trong khi đúng vậy
        task.wait(0.7)
        nếu không phải AutoBringNormalFruit thì tiếp tục kết thúc
        local char = getCharacter()
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        nếu không phải hrp thì tiếp tục kết thúc
        
        for _, v in pairs(workspace:GetDescendants()) do
            nếu không phải v thì tiếp tục kết thúc
            tên cục bộ = v.Name
            nếu kiểu dữ liệu (tên) khác "string" thì tiếp tục.
            local lowerName = string.lower(name)
            if lowerName == "coconut" then continue end
            nếu NormalFruitNames[lowerName] thì
                local part = v:FindFirstChildWhichIsA("BasePart")
                nếu không phải là một phần và v:IsA("BasePart") thì
                    phần = v
                kết thúc
                nếu một phần thì
                    pcall(function()
                        local isHeld = false
                        for _, plr in pairs(Players:GetPlayers()) do
                            nếu plr.Character và plr.Character:FindFirstChild(v.Name) thì
                                isHeld = true
                                phá vỡ
                            kết thúc
                        kết thúc
                        nếu không được giữ thì
                            part.CFrame = hrp.CFrame * CFrame.new(0, -2.5, 0)
                        kết thúc
                    kết thúc)
                kết thúc
            kết thúc
        kết thúc
    kết thúc
kết thúc)

task.spawn(function()
    trong khi đúng vậy
        task.wait(0.7)
        nếu không phải AutoBringDemonFruit thì tiếp tục kết thúc
        local char = getCharacter()
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        nếu không phải hrp thì tiếp tục kết thúc
        
        for _, obj in pairs(Workspace:GetChildren()) do
            nếu không phải obj hoặc không phải obj:IsA("Tool") thì tiếp tục end
            tên cục bộ = obj.Name
            nếu kiểu dữ liệu (tên) khác "string" thì tiếp tục.
            
            local isHeld = false
            for _, plr in pairs(Players:GetPlayers()) do
                nếu plr.Character và plr.Character:FindFirstChild(name) thì
                    isHeld = true
                    phá vỡ
                kết thúc
            kết thúc
            nếu isHeld thì tiếp tục end
            
            for _, fn in ipairs(FruitNames) do
                nếu tên == fn thì
                    local part = obj:FindFirstChildWhichIsA("BasePart")
                    nếu không phải là một phần và obj:IsA("BasePart") thì
                        phần = đối tượng
                    kết thúc
                    nếu một phần thì
                        pcall(function()
                            part.CFrame = hrp.CFrame * CFrame.new(0, -2.5, 0)
                        kết thúc)
                    kết thúc
                    phá vỡ
                kết thúc
            kết thúc
        kết thúc
    kết thúc
kết thúc)

task.spawn(function()
    trong khi đúng vậy
        task.wait(0.7)
        Nếu không phải AutoBringOldBook thì tiếp tục kết thúc.
        local char = getCharacter()
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        nếu không phải hrp thì tiếp tục kết thúc
        
        for _, obj in pairs(Workspace:GetDescendants()) do
            nếu không phải là obj thì tiếp tục end
            tên cục bộ = obj.Name
            nếu kiểu dữ liệu (tên) khác "string" thì tiếp tục.
            local lowerName = string.lower(name)
            if lowerName == "oldbook" or lowerName == "old book" or string.find(lowerName, "oldbook") then
                local isHeld = false
                for _, plr in pairs(Players:GetPlayers()) do
                    nếu plr.Character và plr.Character:FindFirstChild(obj.Name) thì
                        isHeld = true
                        phá vỡ
                    kết thúc
                kết thúc
                nếu isHeld thì tiếp tục end
                
                local part = obj:FindFirstChildWhichIsA("BasePart")
                nếu không phải là một phần và obj:IsA("BasePart") thì
                    phần = đối tượng
                kết thúc
                nếu một phần thì
                    pcall(function()
                        part.CFrame = hrp.CFrame * CFrame.new(0, -2.5, 0)
                    kết thúc)
                kết thúc
            kết thúc
        kết thúc
    kết thúc
kết thúc)

task.spawn(function()
    trong khi đúng vậy
        task.wait(0.7)
        Nếu không phải AutoBringCompass thì tiếp tục.
        local char = getCharacter()
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        nếu không phải hrp thì tiếp tục kết thúc
        
        for _, obj in pairs(Workspace:GetDescendants()) do
            nếu không phải là obj thì tiếp tục end
            tên cục bộ = obj.Name
            nếu kiểu dữ liệu (tên) khác "string" thì tiếp tục.
            local lowerName = string.lower(name)
            if lowerName == "compass" or string.find(lowerName, "compass") then
                local isHeld = false
                for _, plr in pairs(Players:GetPlayers()) do
                    nếu plr.Character và plr.Character:FindFirstChild(obj.Name) thì
                        isHeld = true
                        phá vỡ
                    kết thúc
                kết thúc
                nếu isHeld thì tiếp tục end
                
                local part = obj:FindFirstChildWhichIsA("BasePart")
                nếu không phải là một phần và obj:IsA("BasePart") thì
                    phần = đối tượng
                kết thúc
                nếu một phần thì
                    pcall(function()
                        part.CFrame = hrp.CFrame * CFrame.new(0, -2.5, 0)
                    kết thúc)
                kết thúc
            kết thúc
        kết thúc
    kết thúc
kết thúc)

hàm cục bộ checkOldBookInWorkspace()
    for _, obj in pairs(Workspace:GetDescendants()) do
        nếu không phải là obj thì tiếp tục end
        tên cục bộ = obj.Name
        nếu kiểu dữ liệu (tên) khác "string" thì tiếp tục.
        local lowerName = string.lower(name)
        if lowerName == "oldbook" or lowerName == "old book" or string.find(lowerName, "oldbook") then
            local isHeld = false
            for _, plr in pairs(Players:GetPlayers()) do
                nếu plr.Character và plr.Character:FindFirstChild(obj.Name) thì
                    isHeld = true
                    phá vỡ
                kết thúc
            kết thúc
            nếu không được giữ thì
                trả về giá trị đúng
            kết thúc
        kết thúc
    kết thúc
    trả về false
kết thúc

hàm cục bộ checkOldBookInInventory()
    local backpack = Player:FindFirstChild("Backpack")
    nếu là ba lô thì
        for _, obj in pairs(backpack:GetChildren()) do
            nếu obj:IsA("Tool") thì
                tên cục bộ = obj.Name
                nếu kiểu dữ liệu (tên) khác "string" thì tiếp tục.
                local lowerName = string.lower(name)
                if lowerName == "oldbook" or lowerName == "old book" or string.find(lowerName, "oldbook") then
                    trả về giá trị đúng
                kết thúc
            kết thúc
        kết thúc
    kết thúc
    local char = getCharacter()
    nếu char thì
        for _, obj in pairs(char:GetChildren()) do
            nếu obj:IsA("Tool") thì
                tên cục bộ = obj.Name
                nếu kiểu dữ liệu (tên) khác "string" thì tiếp tục.
                local lowerName = string.lower(name)
                if lowerName == "oldbook" or lowerName == "old book" or string.find(lowerName, "oldbook") then
                    trả về giá trị đúng
                kết thúc
            kết thúc
        kết thúc
    kết thúc
    trả về false
kết thúc

task.spawn(function()
    trong khi đúng vậy
        task.wait(0.5)
        
        nếu không phải AutoBringOldBook thì
            nếu OldBookMonitoringEnabled thì
                OldBookMonitoringEnabled = false
                nếu AutoChestForOldBook thì
                    ChestEnabled = false
                    AutoChestForOldBook = false
                kết thúc
            kết thúc
            Tiếp tục
        kết thúc
        
        OldBookMonitoringEnabled = true
        
        nếu checkOldBookInInventory() thì
            nếu AutoChestForOldBook thì
                ChestEnabled = false
                AutoChestForOldBook = false
            kết thúc
            nếu HakiQuestEnabled thì
                tweenToPosition(RAYLEIGH_POSITION, nil, true)
                HakiQuestEnabled = false
                WindUI:Notify({ Title = "Sách Cũ", Content = "Đã tìm thấy! Đã dịch chuyển đến Rayleigh", Duration = 2 })
            kết thúc
            Tiếp tục
        kết thúc
        
        nếu checkOldBookInWorkspace() thì
            Tiếp tục
        khác
            nếu không phải ChestEnabled và không phải AutoChestForOldBook thì
                ChestEnabled = true
                AutoChestForOldBook = true
                WindUI:Notify({ Title = "Sách Cũ", Content = "Không tìm thấy Sách Cũ! Rương Tự Động đã được bật", Duration = 2 })
            kết thúc
        kết thúc
    kết thúc
kết thúc)

hàm cục bộ findMob()
    local aliveFolder = workspace:FindFirstChild("Alive")
    if not aliveFolder then return nil, nil, nil end
    local bestMob, bestHum, bestRoot = nil, nil, nil
    local lowestLevel = math.huge
    local bestDistance = math.huge
    local myChar = getCharacter()
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    if not myRoot then return nil, nil, nil end
    for _, npc in ipairs(aliveFolder:GetChildren()) do
        nếu không phải NPC hoặc không phải NPC:IsA("Model") thì tiếp tục kết thúc
        nếu Players:GetPlayerFromCharacter(npc) thì tiếp tục kết thúc
        if not IsValidMobForMode(npc.Name) then continue end
        cấp độ cục bộ = getLevelFromName(npc.Name)
        local hum = npc:FindFirstChildOfClass("Humanoid")
        local root = npc:FindFirstChild("HumanoidRootPart") or npc:FindFirstChild("Head")
        nếu hum và root và hum.Health > 0 thì
            local dist = (myRoot.Position - root.Position).Magnitude
            nếu level < lowestLevel hoặc (level == lowestLevel và dist < bestDistance) thì
                mức thấp nhất = mức
                Khoảng cách tốt nhất = khoảng cách
                bestMob, bestHum, bestRoot = npc, hum, root
            kết thúc
        kết thúc
    kết thúc
    trả về bestMob, bestHum, bestRoot
kết thúc

hàm cục bộ freezeNPC(npc)
    nếu không phải NPC thì trả về end
    gốc cục bộ = npc:FindFirstChild("HumanoidRootPart")
    local hum = npc:FindFirstChildOfClass("Humanoid")
    nếu root thì pcall(function() root.AssemblyLinearVelocity = Vector3.zero end) end
    nếu tiếng vo ve thì
        pcall(function()
            hum.AutoRotate = false
            hum.PlatformStand = true
            hum.WalkSpeed ​​= 0
            hum.JumpPower = 0
        kết thúc)
    kết thúc
kết thúc

hàm cục bộ unfreezeNPC(npc)
    nếu không phải NPC thì trả về end
    local hum = npc:FindFirstChildOfClass("Humanoid")
    nếu tiếng vo ve thì
        pcall(function()
            hum.AutoRotate = true
            hum.PlatformStand = false
            Tốc độ đi bộ = 16
            hum.JumpPower = 50
        kết thúc)
    kết thúc
kết thúc

local attackCooldown = 0
hàm cục bộ tấn công()
    cục bộ hiện tại = tick()
    nếu now - attackCooldown < 0.05 thì trả về end
    Thời gian hồi chiêu tấn công = bây giờ
    
    pcall(function()
        nếu DamageEvent thì
            công cụ cục bộ = getTableKick()
            DamageEvent:FireServer("Click", tool, CFrame.new())
            Sự kiện gây sát thương: Máy chủ lửa()
            Sự kiện sát thương: Máy chủ lửa ("Cận violent")
            Sự kiện gây sát thương: Máy chủ bắn ("Trúng", công cụ)
        kết thúc
    kết thúc)
    
    pcall(function()
        nếu SkillsReceiverEvent thì
            SkillsReceiverEvent:FireServer("F", "Table Kick")
        kết thúc
    kết thúc)
    
    pcall(function()
        VirtualInput:SendMouseButtonEvent(0, 0, 0, true, Enum.UserInputType.MouseButton1, 1)
        task.wait(0.01)
        VirtualInput:SendMouseButtonEvent(0, 0, 0, false, Enum.UserInputType.MouseButton1, 1)
    kết thúc)
    
    pcall(function()
        VirtualUser:Button1Down(Vector2.new(500, 300), workspace.CurrentCamera.CFrame)
        task.wait(0.01)
        VirtualUser:Button1Up(Vector2.new(500, 300), workspace.CurrentCamera.CFrame)
    kết thúc)
    
    local char = getCharacter()
    nếu char thì
        công cụ cục bộ = char:FindFirstChildWhichIsA("Tool")
        nếu là công cụ thì
            pcall(function() tool:Activate() end)
        kết thúc
    kết thúc
    
    pcall(function()
        nếu KeyBindEvent thì
            KeyBindEvent:FireServer("F", true)
        kết thúc
    kết thúc)
kết thúc

task.spawn(function()
    trong khi tác vụ.wait(0.05) thực hiện
        nếu không được kích hoạt FarmEnabled thì
            nếu CurrentTarget thì
                giải đóng băng NPC(Mục tiêu hiện tại)
                Mục tiêu hiện tại = nil
            kết thúc
            Tiếp tục
        kết thúc
        cục bộ mob, hum, root = findMob()
        nếu đám đông, tiếng ồn và gốc rễ thì
            nếu CurrentTarget ~= mob thì
                if CurrentTarget then unfreezeNPC(CurrentTarget) end
                Mục tiêu hiện tại = mob
            kết thúc
            freezeNPC(CurrentTarget)
            local char = getCharacter()
            local myRoot = char and char:FindFirstChild("HumanoidRootPart")
            nếu myRoot và root thì
                pcall(function()
                    myRoot.CFrame = root.CFrame * CFrame.new(0, 0, 2.5)
                kết thúc)
            kết thúc
            tấn công()
            nếu hum.Health <= 0 thì
                giải đóng băng NPC(Mục tiêu hiện tại)
                Mục tiêu hiện tại = nil
            kết thúc
        kết thúc
    kết thúc
kết thúc)

task.spawn(function()
    trong khi task.wait(0.2) thực hiện
        nếu không có ChestEnabled thì tiếp tục kết thúc
        for _, v in ipairs(workspace:GetDescendants()) do
            nếu không có ChestEnabled thì dừng lại.
            nếu v và v.Name == "TreasureChest" và v:IsA("Model") thì
                local pos = v:FindFirstChild("Pos1", true) or v:FindFirstChild("PrimaryPart")
                nếu dương thì
                    local char = getCharacter()
                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                    nếu hrp thì
                        pcall(function()
                            hrp.CFrame = pos.CFrame + Vector3.new(0, 3, 0)
                        kết thúc)
                    kết thúc
                    task.wait(0.5)
                kết thúc
            kết thúc
        kết thúc
    kết thúc
kết thúc)

hàm cục bộ getAllRings()
    vòng cục bộ = {}
    local mapFolder = workspace:FindFirstChild("MapFolder")
    nếu không phải mapFolder thì trả về rings end
    local ringsFolder = mapFolder:FindFirstChild("Rings")
    if not ringsFolder then return rings end
    for i = 1, 8 do
        local ringName = "Rayleigh Ring " .. i
        for _, v in pairs(ringsFolder:GetChildren()) do
            nếu v và v.Name == ringName thì
                local primary = v:FindFirstChild("PrimaryPart") or v:FindFirstChild("HumanoidRootPart") or v:FindFirstChildWhichIsA("Part")
                nếu là chính thì
                    table.insert(rings, {Name = ringName, Order = i, CFrame = primary.CFrame, Object = v, Primary = primary})
                khác
                    table.insert(rings, {Name = ringName, Order = i, CFrame = v.CFrame, Object = v, Primary = v})
                kết thúc
                phá vỡ
            kết thúc
        kết thúc
    kết thúc
    table.sort(rings, function(a, b) return a.Order < b.Order end)
    vòng trả lại
kết thúc

hàm cục bộ teleportToRayleigh()
    tweenToPosition(RAYLEIGH_POSITION, nil, true)
kết thúc

hàm cục bộ teleportToShopEmotes()
    tweenToPosition(SHOP_EMOTES_POSITION, nil, true)
kết thúc

local currentRingIndex = 1
local RingTweenActive = false
local RingCollecting = false

task.spawn(function()
    trong khi đúng vậy
        task.wait(0.5)
        nếu không bật HakiQuest thì
            currentRingIndex = 1
            RingCollecting = false
            Tiếp tục
        kết thúc
        
        nếu RingCollecting thì
            task.wait(0.2)
            Tiếp tục
        kết thúc
        
        local rings = getAllRings()
        nếu #rings == 0 thì
            task.wait(1)
            Tiếp tục
        kết thúc
        
        cục bộ allCollected = true
        for _, ring in ipairs(rings) do
            nếu không có CollectedRings[ring.Name] thì
                allCollected = false
                phá vỡ
            kết thúc
        kết thúc
        
        nếu tất cả đã được thu thập thì
            teleportToRayleigh()
            HakiQuestEnabled = false
            CollectedRings = {}
            currentRingIndex = 1
            RingCollecting = false
            WindUI:Notify({ Title = "Nhiệm vụ Haki", Content = "Hoàn thành!", Duration = 3 })
            Tiếp tục
        kết thúc
        
        targetRing cục bộ = nil
        for _, ring in ipairs(rings) do
            nếu không có CollectedRings[ring.Name] thì
                targetRing = ring
                phá vỡ
            kết thúc
        kết thúc
        
        nếu không phải là targetRing thì
            task.wait(0.5)
            Tiếp tục
        kết thúc
        
        nếu targetRing.Object và targetRing.Object.Parent và targetRing.CFrame và không phải là RingTweenActive thì
            Thu thập vòng = đúng
            local char = getCharacter()
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            nếu hrp thì
                RingTweenActive = true
                
                local targetPos = targetRing.CFrame.Position + Vector3.new(0, 2.5, 0)
                thời lượng cục bộ = 0.4 / TweenSpeed
                local tweenInfo = TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                local tween = TweenService:Create(hrp, tweenInfo, {CFrame = CFrame.new(targetPos)})
                pcall(function() tween:Play() end)
                task.wait(duration + 0.1)
                
                local hum = char:FindFirstChildOfClass("Humanoid")
                nếu tiếng vo ve thì
                    for i = 1, 3 do
                        pcall(function()
                            hum.Jump = true
                            task.wait(0.08)
                            hum.Jump = false
                            task.wait(0.08)
                        kết thúc)
                    kết thúc
                kết thúc
                
                task.wait(0.2)
                CollectedRings[targetRing.Name] = true
                local ringNum = 0
                for i, r in ipairs(rings) do
                    nếu r.Name == targetRing.Name thì
                        ringNum = i
                        phá vỡ
                    kết thúc
                kết thúc
                WindUI:Notify({ Title = "Ring", Content = "Đã thu thập " .. targetRing.Name .. " (" .. ringNum .. "/" .. #rings .. ")", Duration = 2 })
                RingTweenActive = false
                RingCollecting = false
                task.wait(0.3)
            khác
                RingCollecting = false
            kết thúc
        kết thúc
    kết thúc
kết thúc)

local afkConnection = nil
hàm cục bộ setupAntiAFK()
    if afkConnection then afkConnection:Disconnect() end
    nếu AntiAFKEnabled thì
        afkConnection = Player.Idled:Connect(function()
            pcall(function()
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.new())
            kết thúc)
        kết thúc)
    kết thúc
kết thúc
thiết lập chống AFK()

local FlyAttachment = nil
local FlyLinearVelocity = nil
cục bộ FlyBodyGyro = nil

hàm cục bộ toggleFly()
    FlyEnabled = không được bật FlyEnabled
    nếu FlyEnabled thì
        local char = getCharacter()
        nếu không phải là ký tự thì trả về end
        cục bộ gốc = char:FindFirstChild("HumanoidRootPart")
        nếu không phải là root thì trả về end
        
        local animate = char:FindFirstChild("Animate")
        nếu hoạt ảnh thì pcall(function() animate.Disabled = true end) end
        
        pcall(function()
            char.Humanoid.PlatformStand = true
            char.Humanoid.AutoRotate = false
            char.Humanoid.WalkSpeed ​​= 0
            char.Humanoid.JumpPower = 0
        kết thúc)
        
        if FlyLinearVelocity then pcall(function() FlyLinearVelocity:Destroy() end) end
        if FlyBodyGyro then pcall(function() FlyBodyGyro:Destroy() end) end
        if FlyAttachment then pcall(function() FlyAttachment:Destroy() end) end
        
        FlyAttachment = Instance.new("Attachment")
        FlyAttachment.Parent = gốc
        
        FlyLinearVelocity = Instance.new("LinearVelocity")
        FlyLinearVelocity.Parent = gốc
        FlyLinearVelocity.Attachment0 = FlyAttachment
        FlyLinearVelocity.MaxForce = math.huge
        FlyLinearVelocity.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
        FlyLinearVelocity.RelativeTo = Enum.ActuatorRelativeTo.World
        FlyLinearVelocity.VectorVelocity = Vector3.new(0, 0, 0)
        
        FlyBodyGyro = Instance.new("BodyGyro")
        FlyBodyGyro.Parent = gốc
        FlyBodyGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
        FlyBodyGyro.D = 5000
        FlyBodyGyro.P = 50000
        FlyBodyGyro.CFrame = CFrame.new(root.Position, root.Position + Vector3.new(0, 1, 0))
        
        if FlyConnection then FlyConnection:Disconnect() end
        FlyConnection = RunService.Heartbeat:Connect(function()
            nếu không được kích hoạt FlyEnabled thì trả về end
            local currentRoot = char:FindFirstChild("HumanoidRootPart")
            nếu không phải là currentRoot thì trả về end
            
            di chuyển cục bộ X = 0
            di chuyển cục bộ Z = 0
            di chuyển cục bộ Y = 0
            local cam = workspace.CurrentCamera
            
            nếu là thiết bị di động thì
                local hum = char:FindFirstChildOfClass("Humanoid")
                nếu tiếng vo ve thì
                    local dir = hum.MoveDirection
                    nếu dir.Magnitude > 0.1 thì
                        local flatLook = Vector3.new(cam.CFrame.LookVector.X, 0, cam.CFrame.LookVector.Z).Unit
                        local flatRight = Vector3.new(cam.CFrame.RightVector.X, 0, cam.CFrame.RightVector.Z).Unit
                        moveX = dir:Dot(flatRight)
                        moveZ = dir:Dot(flatLook)
                    kết thúc
                    nếu hum.Jump thì moveY = 1 end
                kết thúc
            khác
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveZ = moveZ + 1 end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveZ = moveZ - 1 end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveX = moveX - 1 end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveX = moveX + 1 end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveY = moveY + 1 end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then moveY = moveY - 1 end
            kết thúc
            
            góc nhìn cục bộ = cam.CFrame.LookVector
            local right = cam.CFrame.RightVector
            local up = cam.CFrame.UpVector
            
            Vận tốc cục bộ = (phải * di chuyển theo trục X + nhìn * di chuyển theo trục Z + lên * di chuyển theo trục Y) * Tốc độ bay
            Vận tốc tuyến tính.Vận tốc vectơ = vận tốc
            
            FlyBodyGyro.CFrame = CFrame.new(currentRoot.Position, currentRoot.Position + Vector3.new(0, 1, 0))
        kết thúc)
    khác
        if FlyConnection then FlyConnection:Disconnect(); FlyConnection = nil end
        if FlyLinearVelocity then pcall(function() FlyLinearVelocity:Destroy() end) end
        if FlyBodyGyro then pcall(function() FlyBodyGyro:Destroy() end) end
        if FlyAttachment then pcall(function() FlyAttachment:Destroy() end) end
        
        local char = getCharacter()
        nếu char thì
            local animate = char:FindFirstChild("Animate")
            nếu hoạt ảnh thì pcall(function() animate.Disabled = false end) end
            pcall(function()
                char.Humanoid.PlatformStand = false
                char.Humanoid.AutoRotate = true
                char.Humanoid.WalkSpeed ​​= 16
                char.Humanoid.JumpPower = 50
            kết thúc)
        kết thúc
    kết thúc
kết thúc

hàm cục bộ toggleNoclip()
    NoclipEnabled = không NoclipEnabled
    nếu NoclipEnabled thì
        if NoclipConnection then NoclipConnection:Disconnect() end
        NoclipConnection = RunService.Stepped:Connect(function()
            nếu không phải NoclipEnabled thì trả về end
            local char = getCharacter()
            nếu không phải là ký tự thì trả về end
            for _, v in pairs(char:GetDescendants()) do
                nếu v:IsA("BasePart") và v.CanCollide thì
                    pcall(function() v.CanCollide = false end)
                kết thúc
            kết thúc
        kết thúc)
    khác
        if NoclipConnection then NoclipConnection:Disconnect(); NoclipConnection = nil end
        local char = getCharacter()
        nếu char thì
            for _, v in pairs(char:GetDescendants()) do
                nếu v:IsA("BasePart") thì
                    pcall(function() v.CanCollide = true end)
                kết thúc
            kết thúc
        kết thúc
    kết thúc
kết thúc

hàm cục bộ toggleESP()
    ESPEnabled = không được bật ESPEnabled
    nếu ESPEnabled thì
        nếu ESPFolder thì pcall(function() ESPFolder:Destroy() end) end
        ESPFolder = Instance.new("Folder")
        ESPFolder.Name = "ESP_Players"
        ESPFolder.Parent = workspace
        if ESPConnection then ESPConnection:Disconnect() end
        ESPConnection = RunService.RenderStepped:Connect(function()
            nếu không phải ESPEnabled thì trả về end
            for _, obj in pairs(ESPFolder:GetChildren()) do
                pcall(function() obj:Destroy() end)
            kết thúc
            for _, player in pairs(Players:GetPlayers()) do
                nếu player ~= Player và player.Character thì
                    local root = player.Character:FindFirstChild("HumanoidRootPart")
                    local hum = player.Character:FindFirstChildOfClass("Humanoid")
                    nếu rễ và tiếng vo em thì
                        pcall(function()
                            local bill = Instance.new("BillboardGui")
                            bill.Name = "ESP_" .. player.Name
                            bill.Parent = ESPFolder
                            bill.Adornee = gốc
                            bill.Size = UDim2.new(0, 150, 0, 40)
                            bill.StudsOffset = Vector3.new(0, 3, 0)
                            bill.AlwaysOnTop = true
                            nhãn cục bộ = Instance.new("TextLabel")
                            nhãn.Cha = hóa đơn
                            label.Size = UDim2.new(1, 0, 1, 0)
                            nhãn.Độ trong suốt của nền = 1
                            label.Text = player.Name .. " ❤️" .. math.floor(hum.Health)
                            label.TextColor3 = Color3.new(1, 0, 0)
                            nhãn.TextScaled = true
                            label.Font = Enum.Font.GothamBold
                            nhãn.TextStrokeTransparency = 0,3
                        kết thúc)
                    kết thúc
                kết thúc
            kết thúc
        kết thúc)
    khác
        if ESPConnection then ESPConnection:Disconnect(); ESPConnection = nil end
        nếu ESPFolder thì pcall(function() ESPFolder:Destroy() end) end
    kết thúc
kết thúc

hàm cục bộ GetPlayerList()
    danh sách cục bộ = {"Không có"}
    for _, plr in ipairs(Players:GetPlayers()) do
        nếu plr ~= Player thì
            table.insert(list, plr.Name)
        kết thúc
    kết thúc
    danh sách trả về
kết thúc

Camera cục bộ = workspace.CurrentCamera
Đang theo dõi cục bộ = sai
local CurrentSpectatePlayer = nil
local OriginalCameraSubject = nil
local OriginalCameraType = nil
local SelectedPlayerName = "None"

hàm cục bộ StartSpectate(playerName)
    mục tiêu cục bộ = Players:FindFirstChild(playerName)
    nếu không phải mục tiêu hoặc không phải mục tiêu.Nhân vật thì
        WindUI:Notify({ Title = "Người xem", Content = "Không tìm thấy người chơi!", Duration = 2 })
        trả về false
    kết thúc
    local hum = target.Character:FindFirstChildOfClass("Humanoid")
    nếu không phải là tiếng huýt sáo thì
        WindUI:Notify({ Title = "Người xem", Content = "Không có hình người!", Duration = 2 })
        trả về false
    kết thúc
    Đang quan sát = đúng
    CurrentSpectatePlayer = target
    OriginalCameraSubject = Camera.CameraSubject
    OriginalCameraType = Camera.CameraType
    pcall(function()
        Camera.CameraType = Enum.CameraType.Custom
        Camera.CameraSubject = hum
    kết thúc)
    WindUI:Notify({ Title = "Người xem", Content = "Đang xem " .. target.Name, Duration = 2 })
    trả về giá trị đúng
kết thúc

hàm cục bộ StopSpectate()
    Nếu không ở chế độ xem thì quay lại điểm kết thúc.
    Đang quan sát = sai
    CurrentSpectatePlayer = nil
    pcall(function()
        nếu OriginalCameraSubject thì
            Camera.CameraType = OriginalCameraType
            Camera.CameraSubject = OriginalCameraSubject
        khác
            local char = getCharacter()
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            nếu tiếng vo ve thì
                Camera.CameraType = Enum.CameraType.Custom
                Camera.CameraSubject = hum
            kết thúc
        kết thúc
    kết thúc)
    WindUI:Notify({ Title = "Người xem", Content = "Đã dừng", Duration = 2 })
kết thúc

hàm cục bộ TeleportToPlayer(playerName)
    mục tiêu cục bộ = Players:FindFirstChild(playerName)
    nếu không phải mục tiêu hoặc không phải mục tiêu.Nhân vật thì
        WindUI:Notify({ Title = "Dịch chuyển tức thời", Content = "Không tìm thấy người chơi!", Duration = 2 })
        trở lại
    kết thúc
    local targetRoot = target.Character:FindFirstChild("HumanoidRootPart")
    nếu không phải targetRoot thì
        WindUI:Notify({ Title = "Dịch chuyển tức thời", Content = "Không có phần gốc!", Duration = 2 })
        trở lại
    kết thúc
    tweenToPosition(targetRoot.Position, Vector3.new(0, 1.5, 1.5), true)
    WindUI:Notify({ Title = "Dịch chuyển tức thời", Content = "Đã dịch chuyển tức thời đến " .. target.Name, Duration = 2 })
kết thúc

local KillLoopConnection = nil

hàm cục bộ StartKill(playerName)
    mục tiêu cục bộ = Players:FindFirstChild(playerName)
    nếu không phải là mục tiêu thì
        WindUI:Notify({ Title = "Giết", Content = "Không tìm thấy người chơi!", Duration = 2 })
        trả về false
    kết thúc
    nếu không phải là target.Character thì
        WindUI:Notify({ Title = "Kill", Content = "Target has no character!", Duration = 2 })
        trả về false
    kết thúc
    CurrentKillTarget = mục tiêu
    KillActive = true
    WindUI:Notify({ Title = "Kill", Content = "Targeting " .. target.Name, Duration = 2 })
    
    if KillLoopConnection then KillLoopConnection:Disconnect() end
    KillLoopConnection = RunService.Heartbeat:Connect(function()
        nếu không phải KillActive hoặc không phải CurrentKillTarget thì
            if KillLoopConnection then KillLoopConnection:Disconnect(); KillLoopConnection = nil end
            trở lại
        kết thúc
        
        mục tiêu cục bộ = Mục tiêu tiêu diệt hiện tại
        nếu không phải mục tiêu hoặc không phải mục tiêu.Nhân vật thì
            WindUI:Notify({ Title = "Tiêu diệt", Content = "Mục tiêu đã mất!", Duration = 2 })
            KillActive = false
            if KillToggleObj then KillToggleObj:SetValue(false) end
            if KillLoopConnection then KillLoopConnection:Disconnect(); KillLoopConnection = nil end
            return
        end
        
        local targetHum = target.Character:FindFirstChildOfClass("Humanoid")
        local targetRoot = target.Character:FindFirstChild("HumanoidRootPart")
        
        if not targetHum or not targetRoot or targetHum.Health <= 0 then
            WindUI:Notify({ Title = "Kill", Content = "Target eliminated!", Duration = 2 })
            KillActive = false
            if KillToggleObj then KillToggleObj:SetValue(false) end
            CurrentKillTarget = nil
            if KillLoopConnection then KillLoopConnection:Disconnect(); KillLoopConnection = nil end
            return
        end
        
        local myChar = getCharacter()
        local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
        
        if myRoot and targetRoot then
            pcall(function()
                myRoot.CFrame = targetRoot.CFrame * CFrame.new(0, 0, 1.5)
            end)
        end
        
        attack()
    end)
    
    return true
end

local function StopKill()
    KillActive = false
    CurrentKillTarget = nil
    if KillLoopConnection then 
        KillLoopConnection:Disconnect()
        KillLoopConnection = nil
    end
    WindUI:Notify({ Title = "Kill", Content = "Stopped", Duration = 2 })
end

local AutoFishingEnabled = false
local AutoMinigameEnabled = false
local FishingState = "IDLE"
local CurrentBobber = nil
local MinigameActive = false
local FishingEvent = nil

local function GetCurrentRod()
    local char = getCharacter()
    if char then
        for _, tool in pairs(char:GetChildren()) do
            if tool:IsA("Tool") and (tool.Name:find("Rod") or tool.Name:find("Fishing") or tool.Name:find("Super Rod") or tool.Name:find("Sturdy Rod") or tool.Name:find("Wood Rod")) then
                return tool
            end
        end
    end
    local backpack = Player:FindFirstChild("Backpack")
    if backpack then
        for _, tool in pairs(backpack:GetChildren()) do
            if tool:IsA("Tool") and (tool.Name:find("Rod") or tool.Name:find("Fishing") or tool.Name:find("Super Rod") or tool.Name:find("Sturdy Rod") or tool.Name:find("Wood Rod")) then
                return tool
            end
        end
    end
    return nil
end

local function EquipRod()
    local rod = GetCurrentRod()
    if rod and rod.Parent == Player.Backpack then
        pcall(function() Player.Character.Humanoid:EquipTool(rod) end)
        task.wait(0.3)
        return true
    end
    return rod ~= nil
end

local function ActivateRod()
    local rod = GetCurrentRod()
    if rod and rod.Parent == Player.Character then
        pcall(function() rod:Activate() end)
        return true
    end
    return false
end

local function ClickSelectedButton()
    if not AutoMinigameEnabled or not MinigameActive then return end
    local selected = GuiService.SelectedObject
    if selected and selected:IsA("TextButton") and selected.Visible then
        pcall(function()
            selected:Fire()
            selected:Activate()
        end)
    end
end

local function SetupMinigameListener()
    local minigameGui = Player.PlayerGui:FindFirstChild("FishingMinigame")
    if not minigameGui or not minigameGui.Enabled then return false end
    if MinigameActive then return true end
    MinigameActive = true
    minigameGui:GetPropertyChangedSignal("Enabled"):Connect(function()
        if not minigameGui.Enabled then MinigameActive = false end
    end)
    minigameGui.AncestryChanged:Connect(function(_, parent)
        if parent == nil then MinigameActive = false end
    end)
    return true
end

local function SetupSparklesListener(bobber)
    if CurrentBobber == bobber then return end
    CurrentBobber = bobber
    bobber.ChildAdded:Connect(function(child)
        if child.Name == "Sparkles" and FishingState == "WAIT_BOBBER" then
            FishingState = "REELING"
            ActivateRod()
            task.wait(0.5)
            FishingState = "IDLE"
        end
    end)
end

task.spawn(function()
    FishingEvent = ReplicatedStorage:FindFirstChild("Remotes") and ReplicatedStorage.Remotes:FindFirstChild("FishingEvent")
    if FishingEvent then
        FishingEvent.OnClientEvent:Connect(function(action, ...)
            if action == "FishingLaunched" then
                FishingState = "WAIT_BOBBER"
            elseif action == "FishingReeled" then
                FishingState = "IDLE"
            elseif action == "FishingMinigame" then
                FishingState = "MINIGAME"
                task.wait(0.3)
                SetupMinigameListener()
            end
        end)
    end
    Workspace.ChildAdded:Connect(function(child)
        if child.Name and child.Name:find("FishingRope") then
            local bobber = child:FindFirstChild("Bobber")
            if bobber then
                SetupSparklesListener(bobber)
                if FishingState == "WAIT_BOBBER" then
                    FishingState = "WAIT_SPARKLES"
                end
            else
                child.ChildAdded:Connect(function(grandchild)
                    if grandchild.Name == "Bobber" then
                        SetupSparklesListener(grandchild)
                        if FishingState == "WAIT_BOBBER" then
                            FishingState = "WAIT_SPARKLES"
                        end
                    end
                end)
            end
        end
    end)
    for _, child in pairs(Workspace:GetChildren()) do
        if child.Name and child.Name:find("FishingRope") then
            local bobber = child:FindFirstChild("Bobber")
            if bobber then
                SetupSparklesListener(bobber)
            else
                child.ChildAdded:Connect(function(grandchild)
                    if grandchild.Name == "Bobber" then
                        SetupSparklesListener(grandchild)
                    end
                end)
            end
        end
    end
end)

task.spawn(function()
    while task.wait(0.3) do
        if not AutoFishingEnabled then
            if FishingState ~= "IDLE" then FishingState = "IDLE" end
        else
            if FishingState == "IDLE" then
                local rod = GetCurrentRod()
                if not rod or rod.Parent == Player.Backpack then
                    EquipRod()
                    task.wait(0.3)
                else
                    FishingState = "CASTING"
                    ActivateRod()
                    task.wait(1)
                    FishingState = "WAIT_BOBBER"
                end
            end
            if FishingState == "MINIGAME" then
                local mg = Player.PlayerGui:FindFirstChild("FishingMinigame")
                if not mg or not mg.Enabled then
                    FishingState = "IDLE"
                end
            end
        end
    end
end)

task.spawn(function()
    while task.wait(0.05) do
        if AutoMinigameEnabled and MinigameActive then
            ClickSelectedButton()
        end
    end
end)

local AdminUserIds = { [1425918021] = true, [3160094389] = true }
local function CheckForAdmins()
    for _, player in ipairs(Players:GetPlayers()) do
        if AdminUserIds[player.UserId] then
            WindUI:Notify({ Title = "Admin Detected", Content = player.Name .. " joined! Leaving...", Duration = 3 })
            task.wait(1)
            pcall(function()
                TeleportService:Teleport(game.PlaceId)
            end)
            return true
        end
    end
    return false
end

local function HideNametag()
    pcall(function()
        for _, obj in ipairs(Player.PlayerGui:GetDescendants()) do
            if obj.Name == "Nametag" and obj:IsA("TextLabel") then
                obj.Text = "SonHub Hidden"
                obj.TextColor3 = Color3.fromRGB(255, 255, 255)
            end
        end
    end)
end

local Window = WindUI:CreateWindow({
    Title = "SON HUB V4",
    Author = "by SonDepTrai",
    Icon = "solar:star-bold",
    Folder = "SON_HUB",
    Theme = "Dark",
    NewElements = true,
    OpenButton = {
        Title = "Open SON HUB",
        CornerRadius = UDim.new(1, 0),
        StrokeThickness = 3,
        Enabled = true,
        Draggable = true,
        OnlyMobile = false,
        Color = ColorSequence.new(
            Color3.fromHex("#FF6B35"),
            Color3.fromHex("#FFD700")
        ),
    },
})

Window:Tag({
    Title = "v4",
    Color = Color3.fromHex("#FF6B35"),
})

Window:Tag({
    Title = "SonDepTrai",
    Color = Color3.fromHex("#FFD700"),
})

local function getAvailableWeapons()
    local weapons = {"None"}
    local backpack = Player:FindFirstChild("Backpack")
    if backpack then
        for _, v in pairs(backpack:GetChildren()) do
            if v:IsA("Tool") then
                table.insert(weapons, v.Name)
            end
        end
    end
    return weapons
end

local weaponDropdown = nil
local killToggleObj = nil
local spectateToggleObj = nil
local mainPlayerDropdown = nil
local flyToggleObj = nil
local noclipToggleObj = nil
local espToggleObj = nil

local Islands = {
    ["Sam"] = Vector3.new(-1282.53, 218.00, -1347.59),
    ["Fisher"] = Vector3.new(-1689.73, 216.00, -320.37),
    ["Sector G9"] = Vector3.new(-2681.07, 216.00, -943.29),
    ["Marine Ford"] = Vector3.new(-3310.71, 300.75, -3286.47),
    ["Purple Island"] = Vector3.new(-5273.88, 519.50, -7845.15),
    ["Water Tower"] = Vector3.new(-233.99, 226.00, -1026.76),
    ["Wind Mills"] = Vector3.new(65.12, 224.00, -35.69),
    ["One House"] = Vector3.new(720.87, 241.00, 1214.81),
    ["Restaurant"] = Vector3.new(1954.35, 218.00, 610.74),
    ["King Crab"] = Vector3.new(1215.75, 243.00, -268.88),
    ["Cave Island"] = Vector3.new(2052.59, 491.00, -656.71),
    ["Big Tree"] = Vector3.new(2051.62, 288.00, -1871.25),
    ["Krizma Island"] = Vector3.new(-1072.04, 361.00, 1677.36),
    ["Gun Island"] = Vector3.new(-1846.41, 222.00, 3402.44),
    ["Ancient Island"] = Vector3.new(-2721.82, 252.69, 1153.06),
    ["C Island"] = Vector3.new(2953.90, 217.00, 1394.13),
    ["Bar Island"] = Vector3.new(1481.25, 263.90, 2117.69),
    ["Anna House"] = Vector3.new(1118.05, 217.20, 3353.08),
    ["Crocodile Land"] = Vector3.new(948.70, 392.59, 5014.60),
    ["Three Tree"] = Vector3.new(-5703.31, 216.00, 123.44),
    ["Hole Land"] = Vector3.new(-10913.88, 551.00, 5063.75),
    ["Many Land"] = Vector3.new(-9258.29, 216.00, -3025.81),
    ["Haki Land"] = Vector3.new(-1002.16, 4010.97, 10158.25),
    ["Vokun Land"] = Vector3.new(4685.26, 217.00, 4817.13),
    ["Big Snow"] = Vector3.new(6275.28, 487.00, -1829.30),
}

local DailyQuest = {
    ["C0"] = Vector3.new(904.962, 270.000, 1219.497),
    ["Cooker"] = Vector3.new(1982.699, 218.594, 564.230),
    ["Fisherman"] = Vector3.new(-1700.615, 216.000, -325.708),
    ["Sam"] = Vector3.new(-1304.967, 218.062, -1352.638),
    ["Gemologist"] = Vector3.new(-1233.042, 218.100, 633.124),
}

local Shop = {
    ["Better Drink Merchant"] = Vector3.new(1492.026, 260.297, 2170.900),
    ["Boat Merchant (Main)"] = Vector3.new(-133.436, 216.000, -669.301),
    ["Boat Merchant (Sam)"] = Vector3.new(-1251.926, 218.209, -1173.319),
    ["Fred The Blacksmith"] = Vector3.new(-1071.015, 360.792, 1663.899),
    ["Lucy"] = Vector3.new(800.032, 230.358, 5352.617),
    ["Sniper Merchant"] = Vector3.new(-1843.401, 222.000, 3414.160),
    ["Sword Merchant"] = Vector3.new(1000.400, 224.000, -3338.100),
    ["Boat Merchant (One House)"] = Vector3.new(588.943, 216.102, 1164.866),
    ["Boat Merchant (Cave)"] = Vector3.new(2090.621, 215.960, -354.880),
    ["Drink Merchant"] = Vector3.new(-1281.600, 218.297, -1369.100),
    ["Anna"] = Vector3.new(1110.400, 217.000, 3367.900),
    ["Boat Merchant (Water)"] = Vector3.new(0.214, 216.046, -414.085),
    ["Dancer"] = Vector3.new(1518.810, 260.384, 2164.469),
    ["Mad Scientist"] = Vector3.new(-2599.496, 253.769, 1088.038),
}

local Quest = {
    ["Guard Captain"] = Vector3.new(-50.933, 259.483, 333.586),
    ["Marge Nospmis"] = Vector3.new(-101.901, 224.198, -74.555),
    ["Rayleigh"] = Vector3.new(-1009.754, 4011.465, 10135.117),
    ["Fallen Captain"] = Vector3.new(-236.842, 217.000, -865.110),
    ["Traceur"] = Vector3.new(-293.384, 305.883, -578.215),
    ["Old Beggar"] = Vector3.new(186.882, 216.000, -140.655),
    ["Joe"] = Vector3.new(-58.575, 216.100, -315.145),
    ["Chill Billy"] = Vector3.new(35.894, 229.416, -191.397),
    ["Bandits Leader"] = Vector3.new(34.274, 296.000, -823.462),
    ["Demon Hunter"] = Vector3.new(-50.477, 217.080, -912.140),
    ["Explorer"] = Vector3.new(-519.591, 216.100, -891.129),
}

local Secret = {
    ["Lord"] = Vector3.new(1787.769, 642.033, 13022.767),
    ["Strange Dealer"] = Vector3.new(1245.006, 224.300, -3239.817),
    ["Bart Nospmis"] = Vector3.new(-433.215, 214.821, -172.187),
}

local FarmTab = Window:Tab({ Title = "Farm", Icon = "solar:leaf-bold" })
local ConfigFarmTab = Window:Tab({ Title = "Config Farm", Icon = "solar:cpu-bold" })
local TeleportTab = Window:Tab({ Title = "Teleport", Icon = "solar:planet-bold" })
local PlayerTab = Window:Tab({ Title = "Player", Icon = "lucide:users" })
local QuestTab = Window:Tab({ Title = "Quest", Icon = "solar:crown-bold" })
local MiscTab = Window:Tab({ Title = "Misc", Icon = "solar:settings-bold" })

local FarmSection = FarmTab:Section({ Title = "Auto Farm", Opened = true })

FarmSection:Button({
    Title = "Refresh Weapons",
    Icon = "refresh-ccw",
    Callback = function()
        local weapons = getAvailableWeapons()
        WindUI:Notify({ Title = "Refreshed", Content = #weapons .. " weapons found", Duration = 2 })
        if weaponDropdown then
            weaponDropdown:Refresh(weapons)
        end
    end
})

FarmSection:Toggle({
    Title = "Auto Farm ON/OFF",
    Flag = "AutoFarm",
    Value = false,
    Callback = function(v)
        FarmEnabled = v
        if not v and CurrentTarget then
            unfreezeNPC(CurrentTarget)
            CurrentTarget = nil
        end
    end
})

weaponDropdown = FarmSection:Dropdown({
    Title = "Select Weapon",
    Values = getAvailableWeapons(),
    Value = "None",
    Callback = function(v)
        if v == "None" then
            SelectedWeapon = nil
            ForceEquip = false
        else
            SelectedWeapon = v
            ForceEquip = true
            equipWeapon(v)
        end
    end
})

FarmSection:Dropdown({
    Title = "Farm Mode",
    Values = {"Easy", "Medium", "Hardcore"},
    Value = "Easy",
    Callback = function(v)
        FarmMode = v
        if CurrentTarget then
            unfreezeNPC(CurrentTarget)
            CurrentTarget = nil
        end
        WindUI:Notify({ Title = "Farm Mode", Content = "Switched to " .. v, Duration = 2 })
    end
})

FarmSection:Toggle({
    Title = "Auto Chest",
    Flag = "AutoChest",
    Value = false,
    Callback = function(v)
        ChestEnabled = v
        if not v then
            AutoChestForOldBook = false
        end
    end
})

FarmSection:Divider()

local BringSection = FarmTab:Section({ Title = "Auto Bring", Opened = true })

BringSection:Toggle({
    Title = "Auto Bring Normal Fruit",
    Flag = "AutoBringNormalFruit",
    Value = false,
    Callback = function(v)
        AutoBringNormalFruit = v
    end
})

BringSection:Toggle({
    Title = "Auto Bring Demon Fruit",
    Flag = "AutoBringDemonFruit",
    Value = false,
    Callback = function(v)
        AutoBringDemonFruit = v
    end
})

BringSection:Toggle({
    Title = "Auto Bring Compass",
    Flag = "AutoBringCompass",
    Value = false,
    Callback = function(v)
        AutoBringCompass = v
    end
})

local ConfigSection = ConfigFarmTab:Section({ Title = "Auto Skill", Opened = true })

ConfigSection:Toggle({
    Title = "Auto Skill ON/OFF",
    Flag = "AutoSkill",
    Value = false,
    Callback = function(v)
        AutoSkillEnabled = v
    end
})

-- THÊM PHẦN TÙY CHỌN AIM VÀ ĐÈ MÀN HÌNH VÀO CONFIG SECTION
ConfigSection:Toggle({
    Title = "Auto Aim (Hướng tâm)",
    Flag = "AutoAimTarget",
    Value = false,
    Callback = function(v)
        AimEnabled = v
    end
})

ConfigSection:Toggle({
    Title = "Đè màn hình 7s dùng Skill",
    Flag = "Hold7sSkill",
    Value = false,
    Callback = function(v)
        HoldSkill7sEnabled = v
    end
})

for _, skill in ipairs(AvailableSkills) do
    ConfigSection:Toggle({
        Title = "Skill " .. skill,
        Flag = "Skill_" .. skill,
        Value = false,
        Callback = function(v)
            SelectedSkills[skill] = v
            local count = 0
            for _, s in pairs(SelectedSkills) do
                if s then count = count + 1 end
            end
            WindUI:Notify({ Title = "Skills", Content = "Selected " .. count .. " skills", Duration = 1 })
        end
    })
end

ConfigFarmTab:Divider()

local HakiSection = ConfigFarmTab:Section({ Title = "Auto Haki", Opened = true })

HakiSection:Toggle({
    Title = "Auto Haki ON/OFF",
    Flag = "AutoHaki",
    Value = false,
    Callback = function(v)
        AutoHakiEnabled = v
    end
})

local IslandSection = TeleportTab:Section({ Title = "Islands", Opened = true })

local IslandNamesList = {}
for name in pairs(Islands) do
    table.insert(IslandNamesList, name)
end
table.sort(IslandNamesList)

IslandSection:Dropdown({
    Title = "Select Island",
    Values = IslandNamesList,
    Value = "None",
    Callback = function(v)
        if v ~= "None" and Islands[v] then
            tweenToPosition(Islands[v], nil, true)
            WindUI:Notify({ Title = "Teleport", Content = "Teleported to " .. v, Duration = 2 })
        end
    end
})

IslandSection:Divider()

local DailySection = TeleportTab:Section({ Title = "Daily Quest", Opened = true })

local DailyNames = {}
for name in pairs(DailyQuest) do
    table.insert(DailyNames, name)
end
table.sort(DailyNames)

DailySection:Dropdown({
    Title = "Select Daily Quest NPC",
    Values = DailyNames,
    Value = "None",
    Callback = function(v)
        if v ~= "None" and DailyQuest[v] then
            tweenToPosition(DailyQuest[v], nil, true)
            WindUI:Notify({ Title = "Teleport", Content = "Teleported to " .. v, Duration = 2 })
        end
    end
})

DailySection:Divider()

local ShopSection = TeleportTab:Section({ Title = "Shops", Opened = true })

local ShopNames = {}
for name in pairs(Shop) do
    table.insert(ShopNames, name)
end
table.sort(ShopNames)

ShopSection:Dropdown({
    Title = "Select Shop",
    Values = ShopNames,
    Value = "None",
    Callback = function(v)
        if v ~= "None" and Shop[v] then
            tweenToPosition(Shop[v], nil, true)
            WindUI:Notify({ Title = "Teleport", Content = "Teleported to " .. v, Duration = 2 })
        end
    end
})

ShopSection:Divider()

local QuestSectionTP = TeleportTab:Section({ Title = "Quest NPCs", Opened = true })

local QuestNames = {}
for name in pairs(Quest) do
    table.insert(QuestNames, name)
end
table.sort(QuestNames)

QuestSectionTP:Dropdown({
    Title = "Select Quest NPC",
    Values = QuestNames,
    Value = "None",
    Callback = function(v)
        if v ~= "None" and Quest[v] then
            tweenToPosition(Quest[v], nil, true)
            WindUI:Notify({ Title = "Teleport", Content = "Teleported to " .. v, Duration = 2 })
        end
    end
})

QuestSectionTP:Divider()

local SecretSection = TeleportTab:Section({ Title = "Secret Locations", Opened = true })

local SecretNames = {}
for name in pairs(Secret) do
    table.insert(SecretNames, name)
end
table.sort(SecretNames)

SecretSection:Dropdown({
    Title = "Select Secret Location",
    Values = SecretNames,
    Value = "None",
    Callback = function(v)
        if v ~= "None" and Secret[v] then
            tweenToPosition(Secret[v], nil, true)
            WindUI:Notify({ Title = "Teleport", Content = "Teleported to " .. v, Duration = 2 })
        end
    end
})

SecretSection:Divider()

local SpecialSection = TeleportTab:Section({ Title = "Special", Opened = true })

SpecialSection:Button({
    Title = "Teleport to Rayleigh",
    Icon = "crown",
    Callback = function()
        teleportToRayleigh()
    end
})

SpecialSection:Button({
    Title = "Teleport to Stats Fruit Roll",
    Icon = "dice",
    Callback = function()
        tweenToPosition(Vector3.new(801.1287231445312, 230.37062072753906, 5354.083984375), nil, true)
    end
})

local PlayersSection = PlayerTab:Section({ Title = "Player Control", Opened = true })

mainPlayerDropdown = PlayersSection:Dropdown({
    Title = "Select Player",
    Values = GetPlayerList(),
    Value = "None",
    Callback = function(v)
        SelectedPlayerName = v
        if v ~= "None" then
            CurrentKillTarget = Players:FindFirstChild(v)
        end
    end
})

PlayersSection:Button({
    Title = "Refresh List",
    Icon = "refresh-ccw",
    Callback = function()
        local newList = GetPlayerList()
        if mainPlayerDropdown then
            mainPlayerDropdown:Refresh(newList)
            if not table.find(newList, SelectedPlayerName) then
                SelectedPlayerName = "None"
                mainPlayerDropdown:Select("None")
            end
        end
        WindUI:Notify({ Title = "Refresh", Content = "Player list updated", Duration = 2 })
    end
})

PlayersSection:Divider()

spectateToggleObj = PlayersSection:Toggle({
    Title = "Spectate Player",
    Flag = "SpectateToggle",
    Value = false,
    Callback = function(v)
        if v then
            if SelectedPlayerName ~= "None" then
                if not StartSpectate(SelectedPlayerName) then
                    if spectateToggleObj then spectateToggleObj:SetValue(false) end
                end
            else
                WindUI:Notify({ Title = "Spectate", Content = "Select a player first!", Duration = 2 })
                if spectateToggleObj then spectateToggleObj:SetValue(false) end
            end
        else
            StopSpectate()
        end
    end
})

PlayersSection:Button({
    Title = "Teleport to Player",
    Icon = "send",
    Callback = function()
        if SelectedPlayerName ~= "None" then
            TeleportToPlayer(SelectedPlayerName)
        else
            WindUI:Notify({ Title = "Teleport", Content = "Select a player first!", Duration = 2 })
        end
    end
})

killToggleObj = PlayersSection:Toggle({
    Title = "Kill Player",
    Flag = "KillToggle",
    Value = false,
    Callback = function(v)
        if v then
            if SelectedPlayerName ~= "None" then
                StartKill(SelectedPlayerName)
            else
                WindUI:Notify({ Title = "Kill", Content = "Select a player first!", Duration = 2 })
                if killToggleObj then killToggleObj:SetValue(false) end
            end
        else
            StopKill()
        end
    end
})

PlayersSection:Divider()

local UtilitySection = PlayerTab:Section({ Title = "Utility", Opened = true })

flyToggleObj = UtilitySection:Toggle({
    Title = "Fly",
    Flag = "FlyToggle",
    Value = false,
    Callback = function(v)
        if v ~= FlyEnabled then
            toggleFly()
        end
    end
})

UtilitySection:Slider({
    Title = "Fly Speed",
    Flag = "FlySpeed",
    Value = { Min = 50, Max = 1000, Default = 200 },
    Step = 1,
    Callback = function(v)
        FlySpeed = v
    end
})

UtilitySection:Divider()

noclipToggleObj = UtilitySection:Toggle({
    Title = "Noclip",
    Flag = "NoclipToggle",
    Value = false,
    Callback = function(v)
        if v ~= NoclipEnabled then
            toggleNoclip()
        end
    end
})

UtilitySection:Divider()

espToggleObj = UtilitySection:Toggle({
    Title = "ESP (Players)",
    Flag = "ESPToggle",
    Value = false,
    Callback = function(v)
        if v ~= ESPEnabled then
            toggleESP()
        end
    end
})

local QuestSection = QuestTab:Section({ Title = "Haki Quest", Opened = true })

QuestSection:Toggle({
    Title = "Auto Collect Rings",
    Flag = "AutoHakiQuest",
    Value = false,
    Callback = function(v)
        HakiQuestEnabled = v
        if not v then
            CollectedRings = {}
            currentRingIndex = 1
            RingTweenActive = false
            RingCollecting = false
        end
    end
})

QuestSection:Toggle({
    Title = "Auto Collect OldBook",
    Flag = "AutoBringOldBookQuest",
    Value = false,
    Callback = function(v)
        AutoBringOldBook = v
        if v then
            WindUI:Notify({ Title = "OldBook", Content = "Auto Collect OldBook enabled", Duration = 2 })
        else
            if AutoChestForOldBook then
                ChestEnabled = false
                AutoChestForOldBook = false
            end
            WindUI:Notify({ Title = "OldBook", Content = "Auto Collect OldBook disabled", Duration = 2 })
        end
    end
})

QuestSection:Button({
    Title = "Teleport to Shop Emotes",
    Icon = "shopping-bag",
    Callback = function()
        teleportToShopEmotes()
    end
})

QuestSection:Button({
    Title = "Teleport to Rayleigh",
    Callback = function()
        teleportToRayleigh()
    end
})

QuestSection:Button({
    Title = "Reset Progress",
    Callback = function()
        CollectedRings = {}
        currentRingIndex = 1
        RingTweenActive = false
        RingCollecting = false
        WindUI:Notify({ Title = "Reset", Content = "Progress reset", Duration = 2 })
    end
})

QuestSection:Divider()

local FishingSection = QuestTab:Section({ Title = "Auto Fishing", Opened = true })

FishingSection:Toggle({
    Title = "Auto Fish",
    Flag = "AutoFishing",
    Value = false,
    Callback = function(v)
        AutoFishingEnabled = v
        if v then
            FishingState = "IDLE"
            EquipRod()
        end
    end
})

FishingSection:Toggle({
    Title = "Auto Minigame (Beta)",
    Flag = "AutoMinigame",
    Value = false,
    Callback = function(v)
        AutoMinigameEnabled = v
    end
})

local MiscSection = MiscTab:Section({ Title = "Settings", Opened = true })

MiscSection:Toggle({
    Title = "Anti AFK",
    Flag = "AntiAFK",
    Value = true,
    Callback = function(v)
        AntiAFKEnabled = v
        setupAntiAFK()
    end
})

MiscSection:Slider({
    Title = "Tween Speed",
    Flag = "TweenSpeed",
    Value = { Min = 0.5, Max = 3.0, Default = 1.0 },
    Step = 0.1,
    Callback = function(v)
        TweenSpeed = v
    end
})

MiscSection:Divider()

local InfoSection = MiscTab:Section({ Title = "Info", Opened = true })

InfoSection:Paragraph({
    Title = "SON HUB V4",
    Desc = "Created by SonDepTrai\nVersion 4\nDiscord: https://discord.gg/faZagWVm72",
    Image = "info",
    ImageSize = 20,
})

InfoSection:Button({
    Title = "Copy Discord Link",
    Icon = "copy",
    Callback = function()
        setclipboard("https://discord.gg/faZagWVm72")
        WindUI:Notify({ Title = "Copied!", Content = "Discord link copied", Duration = 2 })
    end
})

Players.PlayerAdded:Connect(function()
    task.wait(0.5)
    local newList = GetPlayerList()
    if mainPlayerDropdown then
        mainPlayerDropdown:Refresh(newList)
        if not table.find(newList, SelectedPlayerName) then
            SelectedPlayerName = "None"
            mainPlayerDropdown:Select("None")
        end
    end
    if Spectating and CurrentSpectatePlayer then
        local stillExists = Players:FindFirstChild(CurrentSpectatePlayer.Name)
        if not stillExists then
            StopSpectate()
            if spectateToggleObj then spectateToggleObj:SetValue(false) end
        end
    end
    if KillActive and CurrentKillTarget then
        local stillExists = Players:FindFirstChild(CurrentKillTarget.Name)
        if not stillExists then
            KillActive = false
            if killToggleObj then killToggleObj:SetValue(false) end
            CurrentKillTarget = nil
            if KillLoopConnection then KillLoopConnection:Disconnect(); KillLoopConnection = nil end
        end
    end
end)

Players.PlayerRemoving:Connect(function()
    task.wait(0.5)
    local newList = GetPlayerList()
    if mainPlayerDropdown then
        mainPlayerDropdown:Refresh(newList)
        if not table.find(newList, SelectedPlayerName) then
            SelectedPlayerName = "None"
            mainPlayerDropdown:Select("None")
        end
    end
    if Spectating and CurrentSpectatePlayer then
        local stillExists = Players:FindFirstChild(CurrentSpectatePlayer.Name)
        if not stillExists then
            StopSpectate()
            if spectateToggleObj then spectateToggleObj:SetValue(false) end
        end
    end
    if KillActive and CurrentKillTarget then
        local stillExists = Players:FindFirstChild(CurrentKillTarget.Name)
        if not stillExists then
            KillActive = false
            if killToggleObj then killToggleObj:SetValue(false) end
            CurrentKillTarget = nil
            if KillLoopConnection then KillLoopConnection:Disconnect(); KillLoopConnection = nil end
        end
    end
end)

HideNametag()
Player.PlayerGui.DescendantAdded:Connect(function(desc)
    task.wait(0.1)
    if desc.Name == "Nametag" and desc:IsA("TextLabel") then
        pcall(function()
            desc.Text = "SonHub Hidden"
        end)
    end
end)

CheckForAdmins()
Players.PlayerAdded:Connect(function(player)
    task.wait(0.5)
    if AdminUserIds[player.UserId] then
        WindUI:Notify({ Title = "Admin Joined", Content = player.Name .. " joined! Leaving...", Duration = 3 })
        task.wait(1)
        pcall(function()
            TeleportService:Teleport(game.PlaceId)
        end)
    end
end)

task.spawn(function()
    while task.wait(30) do
        CheckForAdmins()
    end
end)

local toggleSize = isMobile and 50 or 65
local togglePos = isMobile and 60 or 90

local toggleGui = Instance.new("ScreenGui")
toggleGui.Name = "SON_Toggle"
toggleGui.Parent = Player:WaitForChild("PlayerGui")
toggleGui.ResetOnSpawn = false

local toggleBtn = Instance.new("ImageButton")
toggleBtn.Size = UDim2.new(0, toggleSize, 0, toggleSize)
toggleBtn.Position = UDim2.new(0, 15, 0, togglePos)
toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
toggleBtn.BackgroundTransparency = 0.3
toggleBtn.Image = "rbxassetid://86946036155828"
toggleBtn.ScaleType = Enum.ScaleType.Fit
toggleBtn.Parent = toggleGui
toggleBtn.AutoButtonColor = true

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 12)
btnCorner.Parent = toggleBtn

local dragging = false
local moved = false
local dragStart = nil
local btnStart = nil
local dragThreshold = 15

toggleBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        moved = false
        dragStart = Vector2.new(input.Position.X, input.Position.Y)
        btnStart = toggleBtn.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local currentPos = Vector2.new(input.Position.X, input.Position.Y)
        local delta = currentPos - dragStart
        if delta.Magnitude > dragThreshold then
            moved = true
            toggleBtn.Position = UDim2.new(btnStart.X.Scale, btnStart.X.Offset + delta.X, btnStart.Y.Scale, btnStart.Y.Offset + delta.Y)
        end
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        if dragging and not moved then
            menuVisible = not menuVisible
            if menuVisible then Window:Open() else Window:Close() end
        end
        dragging = false
        moved = false
    end
end)

-- XỬ LÝ LOGIC AIM VÀ ĐÈ MÀN HÌNH 7S (TỰ ĐỘNG CHẠY NGẦM)
task.spawn(function()
    local cam = workspace.CurrentCamera
    while task.wait() do
        if AimEnabled then
            local targetPart = nil
            if CurrentTarget and CurrentTarget:FindFirstChild("HumanoidRootPart") then
                targetPart = CurrentTarget.HumanoidRootPart
            elseif CurrentKillTarget and CurrentKillTarget.Character and CurrentKillTarget.Character:FindFirstChild("HumanoidRootPart") then
                targetPart = CurrentKillTarget.Character.HumanoidRootPart
            end
            
            if targetPart then
                cam.CFrame = CFrame.new(cam.CFrame.Position, targetPart.Position)
            end
        end
    end
end)

UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if not HoldSkill7sEnabled then return end
    
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        IsHoldingScreen = true
        HoldStartTime = tick()
        
        task.spawn(function()
            task.wait(7)
            if IsHoldingScreen and (tick() - HoldStartTime >= 7) then
                local usedAny = false
                for skill, selected in pairs(SelectedSkills) do
                    if selected then
                        usedAny = true
                        pcall(function()
                            local keyCode = Enum.KeyCode[skill]
                            if keyCode then
                                VirtualInput:SendKeyEvent(true, keyCode, false, game)
                                task.wait(0.05)
                                VirtualInput:SendKeyEvent(false, keyCode, false, game)
                            end
                        end)
                        task.wait(0.1)
                    end
                end
                if usedAny then
                    WindUI:Notify({ Title = "Skill", Content = "Đã kích hoạt chuỗi chiêu thức sau 7s đè!", Duration = 2 })
                end
            end
        end)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        IsHoldingScreen = false
    end
end)

WindUI:Notify({ Title = "SON HUB V4", Content = "Loaded Successfully!", Duration = 3 })
