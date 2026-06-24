-- ██████████████████████████████████████████████████████
-- AURA SUITE v5.9.2 — Xeno v1.3.40 — BLOOD + WINTER
-- [ИЗМЕНЕНО] Добавлен prediction slider (0.00–0.12, шаг 0.01)
-- ██████████████████████████████████████████████████████

local G = {}

local function S(t)
    local r = ""
    for _, s in ipairs(t) do r = r .. s end
    return r
end

local function rnd()
    local s = 'abcdefghijklmnopqrstuvwxyz'
    local t = ''
    for i = 1, math.random(7, 13) do
        t = t .. s:sub(math.random(1, #s), math.random(1, #s))
    end
    return t
end

G._conns = {}
local function safeConnect(signal, fn)
    local ok, conn = pcall(function() return signal:Connect(fn) end)
    if ok and conn then table.insert(G._conns, conn); return conn end
end

local function safeGet(obj, prop)
    local ok, val = pcall(function() return obj[prop] end)
    return ok and val or nil
end

pcall(function() if rconsoleclear then rconsoleclear() end end)

pcall(function()
    local uis = game:GetService("UserInputService")
    local fake = Instance.new(S({"B","i","n","d","a","b","l","e","E","v","e","n","t"}))
    local _fakeConn = fake.Event:Connect(function() end)
    safeConnect(uis.InputBegan, function(input, gpe)
        if not gpe and math.random(1, 4) == 1 then fake:Fire(input.UserInputType) end
    end)
end)

-- ██████████████████████████████████████████████████████
-- СТРОКОВЫЕ КОНСТАНТЫ
-- ██████████████████████████████████████████████████████
do
    G.s = {}
    local s = G.s
    s.Highlight    = S({"H","i","g","h","l","i","g","h","t"})
    s.BillboardGui = S({"B","i","l","l","b","o","a","r","d","G","u","i"})
    s.ScreenGui    = S({"S","c","r","e","e","n","G","u","i"})
    s.CoreGui      = S({"C","o","r","e","G","u","i"})
    s.HumanoidRoot = S({"H","u","m","a","n","o","i","d","R","o","o","t","P","a","r","t"})
    s.Humanoid     = S({"H","u","m","a","n","o","i","d"})
    s.BasePart     = S({"B","a","s","e","P","a","r","t"})
    s.TextLabel    = S({"T","e","x","t","L","a","b","e","l"})
    s.Model        = S({"M","o","d","e","l"})
    s.Unknown      = S({"U","n","k","n","o","w","n"})
    s.DisplayName  = S({"D","i","s","p","l","a","y","N","a","m","e"})
    s.Name         = S({"N","a","m","e"})
    s.Character    = S({"C","h","a","r","a","c","t","e","r"})
    s.Health       = S({"H","e","a","l","t","h"})
    s.MaxHealth    = S({"M","a","x","H","e","a","l","t","h"})
    s.Position     = S({"P","o","s","i","t","i","o","n"})
    s.Parent       = S({"P","a","r","e","n","t"})
    s.DescAdded    = S({"D","e","s","c","e","n","d","a","n","t","A","d","d","e","d"})
    s.DepthMode    = S({"D","e","p","t","h","M","o","d","e"})
    s.FillColor    = S({"F","i","l","l","C","o","l","o","r"})
    s.Frame        = S({"F","r","a","m","e"})
    s.UICorner     = S({"U","I","C","o","r","n","e","r"})
    s.TextButton   = S({"T","e","x","t","B","u","t","t","o","n"})
    s.UIStroke     = S({"U","I","S","t","r","o","k","e"})
    s.Players      = S({"P","l","a","y","e","r","s"})
    s.PlayerGui    = S({"P","l","a","y","e","r","G","u","i"})
    s.UIS          = S({"U","s","e","r","I","n","p","u","t","S","e","r","v","i","c","e"})
    s.Zero         = S({"Z","e","r","o"})
    s.TweenService = S({"T","w","e","e","n","S","e","r","v","i","c","e"})
    s.ImageLabel   = S({"I","m","a","g","e","L","a","b","e","l"})
    s.BackgroundTr = S({"B","a","c","k","g","r","o","u","n","d","T","r","a","n","s","p","a","r","e","n","c","y"})
    s.TextTr       = S({"T","e","x","t","T","r","a","n","s","p","a","r","e","n","c","y"})
    s.ImageTr      = S({"I","m","a","g","e","T","r","a","n","s","p","a","r","e","n","c","y"})
    s.ViewportSize = S({"V","i","e","w","p","o","r","t","S","i","z","e"})
    s.RunService   = S({"R","u","n","S","e","r","v","i","c","e"})
    s.Circle       = S({"C","i","r","c","l","e"})
    s.Line         = S({"L","i","n","e"})
    s.PrimaryPart  = S({"P","r","i","m","a","r","y","P","a","r","t"})
    s.UpperTorso   = S({"U","p","p","e","r","T","o","r","s","o"})
    s.Torso        = S({"T","o","r","s","o"})
    s.Text         = S({"T","e","x","t"})
    s.Sound        = S({"S","o","u","n","d"})
    s.Blur         = S({"B","l","u","r","E","f","f","e","c","t"})
    s.Lighting     = S({"L","i","g","h","t","i","n","g"})
    s.Head         = S({"H","e","a","d"})
    s.UIGradient   = S({"U","I","G","r","a","d","i","e","n","t"})
end

-- ██████████████████████████████████████████████████████
-- ASSET URLs
-- ██████████████████████████████████████████████████████
do
    local pfx = S({"r","b","x","a","s","s","e","t","i","d",":","/","/"})
    G.url = {}
    G.url.asset    = pfx .. S({"1","2","7","2","3","7","4","4","7","7","5"})
    G.url.skeleton = pfx .. S({"1","5","9","1","3","9","1","9","2","3","4"})
    G.url.music    = pfx .. S({"1","6","8","3","1","1","0","8","3","9","3"})
    G.url.hover    = pfx .. S({"6","8","9","5","0","7","9","8","5","3"})
    G.url.click    = pfx .. S({"8","7","6","9","3","9","8","3","0"})
end

-- ██████████████████████████████████████████████████████
-- EMOJI + TEXT
-- ██████████████████████████████████████████████████████
do
    G.e = {}
    local e = G.e
    e.fire    = "\xF0\x9F\x94\x85"
    e.skull   = "\xF0\x9F\x92\x80"
    e.cross   = "\xF0\x9F\x8E\xAF"
    e.eye     = "\xF0\x9F\x91\x81"
    e.lock    = "\xF0\x9F\x94\x92"
    e.sparkle = "\xE2\x9C\xA6"

    G.t = {}
    local t = G.t
    t.menu      = {e.fire, e.skull, " +1000AURA+ ", e.skull, e.fire}
    t.btn1      = {e.fire, e.skull, " Social AURA Credit ", e.skull, e.fire}
    t.btn2      = {e.fire, e.skull, " +SOCIAL CREDIT+ ", e.skull, e.fire}
    t.btn2On    = {e.fire, e.skull, " +SOCIAL CREDIT+ ON ", e.skull, e.fire}
    t.aimBtn    = {e.fire, e.cross, " Aura AimBot ", e.cross, e.fire}
    t.aimBtnOn  = {e.fire, e.cross, " Aura AimBot ON ", e.cross, e.fire}
    t.dist      = S({"D","i","s","t",": "})
    t.hp        = S({"H","P",": "})
    t.slash     = S({"/"})
    t.toggle    = S({"P","r","e","s","s"," ","[","0","]"," ","m","e","n","u"," ","|"," ","H","O","L","D"," ","[","X","]"," ","a","i","m"})
    t.undetect  = S({"U","n","d","e","t","e","c","t"})
    t.rainText  = S({"+","S","O","C","I","A","L"," ","C","R","E","D","I","T","+"})
end

-- ██████████████████████████████████████████████████████
-- SERVICES + CAMERA
-- ██████████████████████████████████████████████████████
local Players     = game:GetService(G.s.Players)
local LocalPlayer = Players.LocalPlayer
local UIS         = game:GetService(G.s.UIS)
local RunService  = game:GetService(G.s.RunService)
local TweenSvc    = game:GetService(G.s.TweenService)
local Camera      = workspace.CurrentCamera

-- ██████████████████████████████████████████████████████
-- AIMBOT CONFIG
-- ██████████████████████████████████████████████████████
G.AIM = {
    targetMode = 2, smoothFactor = 0.15, fovRadius = 250,
    prediction = true, predMult = 0.12, maxDistance = 1000,
    aliveCheck = true, lockRadius = 600,
}
G.TARGET_MODES = {"Head", "HumanoidRootPart", "UpperTorso", "Auto"}
G.holdingX = false
G.aimSectionActive = false
G.screenCenter = Vector2.new(0, 0)

-- ██████████████████████████████████████████████████████
-- LOCK SYSTEM
-- ██████████████████████████████████████████████████████
G.lockedTarget = nil
local function isLockValid()
    local lt = G.lockedTarget; if not lt then return false end
    if not lt.char or not safeGet(lt.char, G.s.Parent) then return false end
    if not lt.part or not safeGet(lt.part, G.s.Parent) then return false end
    if G.AIM.aliveCheck then
        local hum = lt.char:FindFirstChildOfClass(G.s.Humanoid)
        if not hum or hum.Health <= 0 then return false end
    end
    local lpChar = safeGet(LocalPlayer, G.s.Character); if not lpChar then return false end
    local lpRoot = lpChar:FindFirstChild(G.s.HumanoidRoot) or lpChar:FindFirstChild(G.s.Head)
    if not lpRoot then return false end
    local lpPos = safeGet(lpRoot, G.s.Position)
    local tgtPos = safeGet(lt.part, G.s.Position)
    if not lpPos or not tgtPos then return false end
    return (lpPos - tgtPos).Magnitude <= G.AIM.lockRadius
end
local function clearLock() G.lockedTarget = nil end

-- ██████████████████████████████████████████████████████
-- UNIFIED CACHE
-- ██████████████████████████████████████████████████████
G.CACHE = { entries = {}, lastScan = 0, scanInterval = 1.0 }
G._descBuffer = {}
G._descBufferLastProcess = 0

do
    local function findBestAimPart(model)
        local checks = {{"Head", nil}, {nil, G.s.HumanoidRoot}, {nil, G.s.UpperTorso}, {nil, G.s.Torso}}
        for _, c in ipairs(checks) do
            local n = c[1] or c[2]; local p = model:FindFirstChild(n)
            if p and p:IsA(G.s.BasePart) then return p, n end
        end
        local pp = safeGet(model, G.s.PrimaryPart)
        if pp and pp:IsA(G.s.BasePart) then return pp, "PrimaryPart" end
        for _, child in ipairs(model:GetChildren()) do
            if child:IsA(G.s.BasePart) and child.Size.Y > 1 then return child, child.Name end
        end
        return nil, nil
    end

    function G.getAimPart(model)
        if G.AIM.targetMode == 4 then return findBestAimPart(model) end
        local part = model:FindFirstChild(G.TARGET_MODES[G.AIM.targetMode])
        if part and part:IsA(G.s.BasePart) then return part end
        return findBestAimPart(model)
    end

    function G.rebuildCache()
        local now = tick()
        if now - G.CACHE.lastScan < G.CACHE.scanInterval then return end
        G.CACHE.lastScan = now
        local newE, seen = {}, {}
        pcall(function()
            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= LocalPlayer then
                    local char = safeGet(player, G.s.Character)
                    if char and not seen[char] then
                        local hum = char:FindFirstChildOfClass(G.s.Humanoid)
                        if hum and hum.Health > 0 then
                            local part = G.getAimPart(char)
                            if part and safeGet(part, G.s.Parent) then
                                table.insert(newE, {
                                    player = player, char = char, part = part,
                                    name = safeGet(player, G.s.DisplayName) or safeGet(player, G.s.Name) or G.s.Unknown, hum = hum
                                })
                                seen[char] = true
                            end
                        end
                    end
                end
            end
        end)
        for _, entry in ipairs(G.CACHE.entries) do
            if not entry.player and entry.char and not seen[entry.char] then
                pcall(function()
                    if safeGet(entry.char, G.s.Parent) then
                        local hum = entry.char:FindFirstChildOfClass(G.s.Humanoid)
                        if hum and hum.Health > 0 then
                            local part = G.getAimPart(entry.char)
                            if part and safeGet(part, G.s.Parent) then
                                entry.part = part; entry.hum = hum
                                table.insert(newE, entry); seen[entry.char] = true
                            end
                        end
                    end
                end)
            end
        end
        G.CACHE.entries = newE
    end

    function G.processDescBuffer()
        local now = tick()
        if now - G._descBufferLastProcess < 0.5 then return end
        G._descBufferLastProcess = now
        if #G._descBuffer == 0 then return end
        local buf = G._descBuffer; G._descBuffer = {}
        local lpChar = safeGet(LocalPlayer, G.s.Character)
        local seen = {}
        for _, e in ipairs(G.CACHE.entries) do if e.char then seen[e.char] = true end end
        for _, desc in ipairs(buf) do
            pcall(function()
                if not desc or not safeGet(desc, G.s.Parent) or not desc:IsA(G.s.BasePart) then return end
                if not (desc.Name == G.s.HumanoidRoot or desc.Name == G.s.Head or desc.Name == G.s.Torso or desc.Name == G.s.UpperTorso) then return end
                local model = desc:FindFirstAncestorOfClass(G.s.Model)
                if not model or model == lpChar or seen[model] then return end
                if Players:GetPlayerFromCharacter(model) then return end
                local hum = model:FindFirstChildOfClass(G.s.Humanoid)
                if not hum or hum.Health <= 0 then return end
                local part = G.getAimPart(model)
                if not part or not safeGet(part, G.s.Parent) then return end
                table.insert(G.CACHE.entries, { player = nil, char = model, part = part, name = safeGet(model, G.s.Name) or G.s.Unknown, hum = hum })
                seen[model] = true
            end)
        end
    end

    function G.forceRefresh() G.CACHE.lastScan = 0 end
end

-- ██████████████████████████████████████████████████████
-- AIM FUNCTIONS
-- ██████████████████████████████████████████████████████
do
    local function refreshLockPart()
        local lt = G.lockedTarget; if not lt or not lt.char then return end
        local np = G.getAimPart(lt.char)
        if np and safeGet(np, G.s.Parent) then lt.part = np end
    end

    function G.findClosestInFOV()
        if not Camera then return nil, 0, "" end
        local lpChar = safeGet(LocalPlayer, G.s.Character); if not lpChar then return nil, 0, "" end
        local lpRoot = lpChar:FindFirstChild(G.s.HumanoidRoot) or lpChar:FindFirstChild(G.s.Head)
        if not lpRoot then return nil, 0, "" end
        local lpPos = safeGet(lpRoot, G.s.Position); if not lpPos then return nil, 0, "" end
        local sc = G.screenCenter
        if G.holdingX and isLockValid() then
            refreshLockPart()
            local lt = G.lockedTarget
            if lt.part and safeGet(lt.part, G.s.Parent) then
                local count = 0
                for _, entry in ipairs(G.CACHE.entries) do
                    pcall(function()
                        if entry.part and safeGet(entry.part, G.s.Parent) then
                            local p = safeGet(entry.part, G.s.Position)
                            if p and (lpPos - p).Magnitude <= G.AIM.maxDistance then
                                local v, onS = Camera:WorldToScreenPoint(p)
                                if onS and (Vector2.new(v.X, v.Y) - sc).Magnitude <= G.AIM.fovRadius then count = count + 1 end
                            end
                        end
                    end)
                end
                return lt, count, lt.name or G.s.Unknown
            end
        end
        local best, bestDist, count, closestName = nil, math.huge, 0, ""
        for _, entry in ipairs(G.CACHE.entries) do
            pcall(function()
                local part = entry.part; if not part or not safeGet(part, G.s.Parent) then return end
                if not entry.char or not safeGet(entry.char, G.s.Parent) then return end
                if G.AIM.aliveCheck and entry.hum and entry.hum.Health <= 0 then return end
                local pp = safeGet(part, G.s.Position); if not pp then return end
                if (lpPos - pp).Magnitude > G.AIM.maxDistance then return end
                local vec, onS = Camera:WorldToScreenPoint(pp); if not onS then return end
                local d = (Vector2.new(vec.X, vec.Y) - sc).Magnitude
                if d > G.AIM.fovRadius then return end
                count = count + 1
                if d < bestDist then bestDist = d; best = entry; closestName = entry.name or G.s.Unknown end
            end)
        end
        return best, count, closestName
    end

    function G.aimAt(tgt)
        if not tgt or not tgt.part then return end
        if not safeGet(tgt.part, G.s.Parent) or not Camera then return end
        local aimPos = safeGet(tgt.part, G.s.Position); if not aimPos then return end
        if G.AIM.prediction then
            pcall(function()
                local root = tgt.char:FindFirstChild(G.s.HumanoidRoot) or tgt.part
                if root then
                    -- [ИЗМЕНЕНО] Безопасный доступ к velocity через pcall
                    local vel = Vector3.new()
                    pcall(function() vel = root.AssemblyLinearVelocity or Vector3.new() end)
                    aimPos = aimPos + vel * G.AIM.predMult
                end
            end)
        end
        local cf = Camera.CFrame
        Camera.CFrame = cf:Lerp(CFrame.new(cf.Position, aimPos), G.AIM.smoothFactor)
    end

    function G.worldToScreen(wPos)
        if not Camera then return Vector2.new(0, 0), false end
        local v, onS = Camera:WorldToScreenPoint(wPos)
        return Vector2.new(v.X, v.Y), onS
    end
end

-- ██████████████████████████████████████████████████████
-- GUI INIT STATE
-- ██████████████████████████████████████████████████████
G.isOpen = false
G.isAnimating = false
G.aimSectionVisible = false
G.rainActive = false
G.rainLabels = {}
G.menuMusic = nil
G.blurEffect = nil
G.hoverSoundInst = nil
G.clickSoundInst = nil
G.blizzardActive = false
G.blizzardParts = {}
G.btnHoverStates = {}
G.espTog = false
G.allHigh = {}
G.allBB = {}
G.bbLabelCache = {}
G.autoESP = false
G.MAX_DIST = 1500

-- ██████████████████████████████████████████████████████
-- SCREEN GUI
-- ██████████████████████████████████████████████████████
do
    local s = G.s
    local sg
    pcall(function()
        sg = Instance.new(s.ScreenGui); sg.Name = rnd(); sg.ResetOnSpawn = false
        sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        local cg = game:GetService(s.CoreGui)
        if cg then sg.Parent = cg else sg.Parent = LocalPlayer:WaitForChild(s.PlayerGui) end
    end)
    if not sg then sg = Instance.new(s.ScreenGui); sg.Name = rnd(); sg.ResetOnSpawn = false; sg.Parent = LocalPlayer:WaitForChild(s.PlayerGui) end
    G.sg = sg

    local rainSG
    pcall(function()
        rainSG = Instance.new(s.ScreenGui); rainSG.Name = rnd(); rainSG.ResetOnSpawn = false; rainSG.IgnoreGuiInset = true
        local cg = game:GetService(s.CoreGui)
        if cg then rainSG.Parent = cg else rainSG.Parent = LocalPlayer:WaitForChild(s.PlayerGui) end
    end)
    if not rainSG then rainSG = Instance.new(s.ScreenGui); rainSG.Name = rnd(); rainSG.ResetOnSpawn = false; rainSG.Parent = LocalPlayer:WaitForChild(s.PlayerGui) end
    G.rainSG = rainSG

    pcall(function()
        G.hoverSoundInst = Instance.new(s.Sound); G.hoverSoundInst.Name = rnd()
        G.hoverSoundInst.SoundId = G.url.hover; G.hoverSoundInst.Volume = 0.25; G.hoverSoundInst.Parent = sg

        G.clickSoundInst = Instance.new(s.Sound); G.clickSoundInst.Name = rnd()
        G.clickSoundInst.SoundId = G.url.click; G.clickSoundInst.Volume = 0; G.clickSoundInst.Parent = sg
    end)
end

-- ██████████████████████████████████████████████████████
-- FRAME + VISUAL
-- ██████████████████████████████████████████████████████
do
    local s = G.s
    local t = G.t
    local sg = G.sg

    G.ti = {
        slide     = TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
        slideClose= TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.In),
        fast      = TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
        blur      = TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
        hoverIn   = TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
        hoverOut  = TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        click     = TweenInfo.new(0.1, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
    }

    local frame = Instance.new(s.Frame); frame.Name = rnd(); frame.Size = UDim2.new(0, 440, 0, 320)
    frame.AnchorPoint = Vector2.new(0.5, 0.5); frame.Position = UDim2.new(0.5, 0, 1.5, 0)
    frame.BackgroundColor3 = Color3.fromRGB(18, 8, 8); frame.BackgroundTransparency = 0.05
    frame.BorderSizePixel = 0; frame.Visible = false; frame.ClipsDescendants = true; frame.Parent = sg
    Instance.new(s.UICorner, frame).CornerRadius = UDim.new(0, 24)
    G.frame = frame

    local fs = Instance.new(s.UIStroke, frame)
    fs.Thickness = 2.5; fs.Color = Color3.fromRGB(180, 30, 30); fs.Transparency = 0.2
    G.frameStroke = fs

    local fg = Instance.new(s.UIGradient, frame)
    fg.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 10, 10)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(18, 6, 6)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 4, 4))
    }; fg.Rotation = 135

    local bgImg = Instance.new(s.ImageLabel, frame); bgImg.Name = rnd()
    bgImg.Size = UDim2.new(1, 0, 1, 0); bgImg.BackgroundTransparency = 1
    bgImg.Image = G.url.skeleton; bgImg.ImageTransparency = 0.08; bgImg.ScaleType = Enum.ScaleType.Crop; bgImg.ZIndex = 1
    G.bgImage = bgImg

    local ov = Instance.new(s.Frame, frame); ov.Name = rnd(); ov.Size = UDim2.new(1, 0, 1, 0)
    ov.BackgroundColor3 = Color3.fromRGB(0, 0, 0); ov.BackgroundTransparency = 0.6
    ov.BorderSizePixel = 0; ov.ZIndex = 2
    Instance.new(s.UICorner, ov).CornerRadius = UDim.new(0, 24)
    G.overlay = ov

    -- Undetect badge
    local undF = Instance.new(s.Frame, frame); undF.Name = rnd()
    undF.Size = UDim2.new(0, 115, 0, 26); undF.Position = UDim2.new(1, -125, 0, 10)
    undF.BackgroundColor3 = Color3.fromRGB(18, 8, 8); undF.BackgroundTransparency = 0.3
    undF.BorderSizePixel = 0; undF.ZIndex = 10
    Instance.new(s.UICorner, undF).CornerRadius = UDim.new(0, 8)

    local uc = Instance.new(s.Frame, undF); uc.Name = rnd()
    uc.Size = UDim2.new(0, 12, 0, 12); uc.Position = UDim2.new(0, 8, 0.5, -6)
    uc.BackgroundColor3 = Color3.fromRGB(76, 255, 80); uc.BorderSizePixel = 0; uc.ZIndex = 11
    Instance.new(s.UICorner, uc).CornerRadius = UDim.new(1, 0)
    G.undCirc = uc

    local ul = Instance.new(s.TextLabel, undF); ul.Name = rnd()
    ul.Text = t.undetect; ul.Font = Enum.Font.GothamBold; ul.TextSize = 13
    ul.TextColor3 = Color3.fromRGB(76, 255, 80); ul.BackgroundTransparency = 1
    ul.Position = UDim2.new(0, 24, 0, 0); ul.Size = UDim2.new(1, -28, 1, 0)
    ul.ZIndex = 11; ul.TextTransparency = 1
    G.undLbl = ul

    local ttl = Instance.new(s.TextLabel, frame); ttl.Text = S(t.menu)
    ttl.Font = Enum.Font.GothamBold; ttl.TextSize = 26
    ttl.TextColor3 = Color3.fromRGB(255, 255, 255); ttl.TextStrokeColor3 = Color3.fromRGB(100, 0, 0)
    ttl.TextStrokeTransparency = 0.3; ttl.BackgroundTransparency = 1
    ttl.Position = UDim2.new(0, 10, 0, 10); ttl.Size = UDim2.new(1, -140, 0, 36)
    ttl.TextTransparency = 1; ttl.ZIndex = 5
    G.title = ttl

    local tg = Instance.new(s.UIGradient, ttl)
    tg.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.4, Color3.fromRGB(255, 200, 200)),
        ColorSequenceKeypoint.new(0.6, Color3.fromRGB(255, 150, 150)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))
    }
    G.titleGrad = tg

    local hl = Instance.new(s.TextLabel, frame); hl.Text = t.toggle
    hl.Font = Enum.Font.Gotham; hl.TextSize = 12; hl.TextColor3 = Color3.fromRGB(180, 140, 140)
    hl.BackgroundTransparency = 1; hl.Size = UDim2.new(1, -20, 0, 20); hl.Position = UDim2.new(0, 10, 1, -26)
    hl.TextTransparency = 1; hl.ZIndex = 5
    G.hintLabel = hl
end

-- ██████████████████████████████████████████████████████
-- BUTTON FACTORY
-- ██████████████████████████████████████████████████████
do
    local s = G.s

    local function makeBtn(parent, txt, yPos, bgC)
        local b = Instance.new(s.TextButton, parent); b.Text = txt
        b.Font = Enum.Font.GothamBold; b.TextSize = 15
        b.TextColor3 = Color3.fromRGB(255, 255, 255); b.TextStrokeTransparency = 1
        b.BackgroundColor3 = bgC; b.BackgroundTransparency = 1
        b.Size = UDim2.new(1, -40, 0, 40); b.Position = UDim2.new(0, 20, 0, yPos)
        b.AutoButtonColor = false; b.TextTransparency = 1; b.ZIndex = 5
        b.ClipsDescendants = true
        Instance.new(s.UICorner, b).CornerRadius = UDim.new(0, 12)
        local st = Instance.new(s.UIStroke, b); st.Thickness = 1.5; st.Color = Color3.fromRGB(180, 30, 30); st.Transparency = 1
        local g = Instance.new(s.UIGradient, b)
        g.Color = ColorSequence.new{ColorSequenceKeypoint.new(0, Color3.new(1,1,1)), ColorSequenceKeypoint.new(1, Color3.fromRGB(200,200,200))}
        g.Rotation = 90
        return b, st
    end

    local t = G.t
    G.btnEsp, G.bs1 = makeBtn(G.frame, S(t.btn1), 55, Color3.fromRGB(50, 12, 12))
    G.autoBtn, G.bs2 = makeBtn(G.frame, S(t.btn2), 103, Color3.fromRGB(50, 12, 12))
    G.aimBotBtn, G.bs3 = makeBtn(G.frame, S(t.aimBtn), 151, Color3.fromRGB(40, 10, 30))
end

-- ██████████████████████████████████████████████████████
-- AIM SECTION [ИЗМЕНЕНО] Добавлены predUpBtn / predDnBtn
-- ██████████████████████████████████████████████████████
do
    local s = G.s
    local e = G.e

    local aimSec = Instance.new(s.Frame, G.frame); aimSec.Name = rnd()
    aimSec.Size = UDim2.new(1, -40, 0, 170); aimSec.Position = UDim2.new(0, 20, 0, 199)
    aimSec.BackgroundColor3 = Color3.fromRGB(20, 8, 15); aimSec.BackgroundTransparency = 0.2
    aimSec.BorderSizePixel = 0; aimSec.Visible = false; aimSec.ZIndex = 6
    Instance.new(s.UICorner, aimSec).CornerRadius = UDim.new(0, 10)
    local asStr = Instance.new(s.UIStroke, aimSec); asStr.Thickness = 1.2; asStr.Color = Color3.fromRGB(150, 30, 30); asStr.Transparency = 0.3
    G.aimSection = aimSec; G.asStr = asStr

    local function makeABtn(parent, txt, xOff, yOff)
        local b = Instance.new(s.TextButton, parent); b.Text = txt
        b.Font = Enum.Font.GothamBold; b.TextSize = 18
        b.TextColor3 = Color3.fromRGB(255, 255, 255); b.TextStrokeTransparency = 1
        b.BackgroundColor3 = Color3.fromRGB(60, 20, 20); b.BackgroundTransparency = 1
        b.Size = UDim2.new(0, 34, 0, 24); b.Position = UDim2.new(0.58, xOff, 0, yOff)
        b.AutoButtonColor = false; b.TextTransparency = 1; b.ZIndex = 7
        b.ClipsDescendants = true
        Instance.new(s.UICorner, b).CornerRadius = UDim.new(0, 6)
        return b
    end

    local fl = Instance.new(s.TextLabel, aimSec); fl.Text = S({e.cross, " FOV: 250px ", e.cross})
    fl.Font = Enum.Font.GothamBold; fl.TextSize = 13; fl.TextColor3 = Color3.fromRGB(255, 200, 200)
    fl.BackgroundTransparency = 1; fl.Position = UDim2.new(0, 8, 0, 4); fl.Size = UDim2.new(0.55, 0, 0, 22)
    fl.TextTransparency = 1; fl.ZIndex = 7; fl.TextXAlignment = Enum.TextXAlignment.Left
    G.fovLbl = fl

    G.fovUpBtn = makeABtn(aimSec, "+", 0, 3)
    G.fovDnBtn = makeABtn(aimSec, "-", 40, 3)

    local sl = Instance.new(s.TextLabel, aimSec); sl.Text = S({e.cross, " Smooth: 0.15 ", e.cross})
    sl.Font = Enum.Font.GothamBold; sl.TextSize = 13; sl.TextColor3 = Color3.fromRGB(255, 200, 200)
    sl.BackgroundTransparency = 1; sl.Position = UDim2.new(0, 8, 0, 34); sl.Size = UDim2.new(0.55, 0, 0, 22)
    sl.TextTransparency = 1; sl.ZIndex = 7; sl.TextXAlignment = Enum.TextXAlignment.Left
    G.smLbl = sl

    G.smUpBtn = makeABtn(aimSec, "+", 0, 33)
    G.smDnBtn = makeABtn(aimSec, "-", 40, 33)

    -- [ДОБАВЛЕНО] Prediction slider label + buttons
    local prl = Instance.new(s.TextLabel, aimSec); prl.Text = S({e.skull, " Prediction: ON | Mult: 0.12 ", e.skull})
    prl.Font = Enum.Font.GothamBold; prl.TextSize = 13; prl.TextColor3 = Color3.fromRGB(255, 180, 200)
    prl.BackgroundTransparency = 1; prl.Position = UDim2.new(0, 8, 0, 64); prl.Size = UDim2.new(0.55, 0, 0, 22)
    prl.TextTransparency = 1; prl.ZIndex = 7; prl.TextXAlignment = Enum.TextXAlignment.Left
    G.predLbl = prl

    G.predUpBtn = makeABtn(aimSec, "+", 0, 63)
    G.predDnBtn = makeABtn(aimSec, "-", 40, 63)

    -- [ИЗМЕНЕНО] Target button смещён ниже
    local pb = Instance.new(s.TextButton, aimSec); pb.Text = S({e.cross, " Target: HumanoidRootPart ", e.cross})
    pb.Font = Enum.Font.GothamBold; pb.TextSize = 13; pb.TextColor3 = Color3.fromRGB(255, 255, 255)
    pb.TextStrokeTransparency = 1; pb.BackgroundColor3 = Color3.fromRGB(50, 10, 10)
    pb.BackgroundTransparency = 1; pb.Size = UDim2.new(1, -16, 0, 28)
    pb.Position = UDim2.new(0, 8, 0, 94); pb.AutoButtonColor = false
    pb.TextTransparency = 1; pb.ZIndex = 7
    pb.ClipsDescendants = true
    Instance.new(s.UICorner, pb).CornerRadius = UDim.new(0, 8)
    G.pbs = Instance.new(s.UIStroke, pb); G.pbs.Thickness = 1.2; G.pbs.Color = Color3.fromRGB(180, 30, 30); G.pbs.Transparency = 1
    G.partBtn = pb

    local fsl = Instance.new(s.TextLabel, aimSec); fsl.Text = S({e.eye, " FOV: scanning... ", e.eye})
    fsl.Font = Enum.Font.GothamBold; fsl.TextSize = 12; fsl.TextColor3 = Color3.fromRGB(150, 255, 150)
    fsl.BackgroundTransparency = 1; fsl.Position = UDim2.new(0, 8, 0, 128); fsl.Size = UDim2.new(1, -16, 0, 20)
    fsl.TextTransparency = 1; fsl.ZIndex = 7
    G.fovStatusLbl = fsl

    local asl = Instance.new(s.TextLabel, aimSec); asl.Text = S({e.skull, " HOLD [X] to aim ", e.skull})
    asl.Font = Enum.Font.GothamBold; asl.TextSize = 13; asl.TextColor3 = Color3.fromRGB(255, 200, 80)
    asl.BackgroundTransparency = 1; asl.Position = UDim2.new(0, 8, 0, 150); asl.Size = UDim2.new(1, -16, 0, 20)
    asl.TextTransparency = 1; asl.ZIndex = 7
    G.aimStatusLbl = asl
end

-- ██████████████████████████████████████████████████████
-- SHIMMER + SPARKLE + SOUND
-- ██████████████████████████████████████████████████████
do
    local s = G.s

    function G.triggerShimmer(button)
        task.spawn(function()
            pcall(function()
                local btnW = button.AbsoluteSize.X
                local shimmerW = math.max(btnW * 0.4, 30)
                local sw = Instance.new(s.Frame, button)
                sw.Name = rnd(); sw.Size = UDim2.new(0, shimmerW, 1, 0)
                sw.Position = UDim2.new(0, -shimmerW, 0, 0)
                sw.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                sw.BackgroundTransparency = 0.5; sw.BorderSizePixel = 0
                sw.Rotation = 18; sw.ZIndex = button.ZIndex + 1
                local g = Instance.new(s.UIGradient, sw)
                g.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.3, 0.4),
                    NumberSequenceKeypoint.new(0.5, 0.15), NumberSequenceKeypoint.new(0.7, 0.4), NumberSequenceKeypoint.new(1, 1)
                })
                TweenSvc:Create(sw, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {Position = UDim2.new(1, 0, 0, 0)}):Play()
                task.delay(0.65, function() pcall(function() sw:Destroy() end) end)
            end)
        end)
    end

    function G.showSparkles(button)
        task.spawn(function()
            pcall(function()
                local stars = {}; local btnW = button.AbsoluteSize.X; local btnH = button.AbsoluteSize.Y
                for i = 1, 4 do
                    local star = Instance.new(s.TextLabel, button)
                    star.Name = rnd(); star.Text = G.e.sparkle; star.Font = Enum.Font.GothamBold
                    star.TextSize = math.random(10, 16); star.TextColor3 = Color3.fromRGB(255, 255, math.random(180, 255))
                    star.TextTransparency = 1; star.BackgroundTransparency = 1
                    star.ZIndex = button.ZIndex + 2; star.Size = UDim2.new(0, 14, 0, 14)
                    if i <= 2 then star.Position = UDim2.new(0, math.random(2, 12), 0, math.random(4, math.max(btnH - 16, 2)))
                    else star.Position = UDim2.new(0, math.max(btnW - math.random(12, 22), 2), 0, math.random(4, math.max(btnH - 16, 2))) end
                    TweenSvc:Create(star, TweenInfo.new(0.15), {TextTransparency = 0}):Play()
                    table.insert(stars, star)
                end
                task.wait(0.35)
                for _, star in ipairs(stars) do TweenSvc:Create(star, TweenInfo.new(0.25), {TextTransparency = 1}):Play() end
                task.wait(0.3)
                for _, star in ipairs(stars) do pcall(function() star:Destroy() end) end
            end)
        end)
    end

    function G.playClickEcho()
        pcall(function()
            if not G.clickSoundInst then return end
            G.clickSoundInst.Volume = 0.6; G.clickSoundInst.PlaybackSpeed = 0.75
            G.clickSoundInst.TimePosition = 0; G.clickSoundInst:Play()
            TweenSvc:Create(G.clickSoundInst, TweenInfo.new(0.9, Enum.EasingStyle.Exponential, Enum.EasingDirection.In), {Volume = 0}):Play()
        end)
    end

    function G.playHoverSnd()
        pcall(function() if G.hoverSoundInst then G.hoverSoundInst.TimePosition = 0; G.hoverSoundInst:Play() end end)
    end
end

-- ██████████████████████████████████████████████████████
-- HOVER BINDINGS [ИЗМЕНЕНО] predUpBtn / predDnBtn добавлены
-- ██████████████████████████████████████████████████████
do
    -- [ИЗМЕНЕНО] Добавлены predUpBtn, predDnBtn в массив кнопок
    local allBtns = {G.btnEsp, G.autoBtn, G.aimBotBtn, G.partBtn, G.fovUpBtn, G.fovDnBtn, G.smUpBtn, G.smDnBtn, G.predUpBtn, G.predDnBtn}

    for _, btn in ipairs(allBtns) do
        local origSize = btn.Size; local origPos = btn.Position; local origBG = btn.BackgroundColor3
        local hoverBG = Color3.new(math.min(origBG.R + 0.1, 1), math.min(origBG.G + 0.04, 1), math.min(origBG.B + 0.04, 1))
        G.btnHoverStates[btn] = false

        safeConnect(btn.MouseEnter, function()
            G.btnHoverStates[btn] = true; G.playHoverSnd(); G.triggerShimmer(btn); G.showSparkles(btn)
            local ns = UDim2.new(origSize.X.Scale, origSize.X.Offset + 6, origSize.Y.Scale, origSize.Y.Offset + 3)
            local np = UDim2.new(origPos.X.Scale, origPos.X.Offset - 3, origPos.Y.Scale, origPos.Y.Offset - 1)
            pcall(function() TweenSvc:Create(btn, G.ti.hoverIn, {Size = ns, Position = np, BackgroundColor3 = hoverBG}):Play() end)
            task.spawn(function()
                while G.btnHoverStates[btn] do task.wait(1.2); if G.btnHoverStates[btn] then G.triggerShimmer(btn); G.showSparkles(btn) end end
            end)
        end)

        safeConnect(btn.MouseLeave, function()
            G.btnHoverStates[btn] = false
            pcall(function() TweenSvc:Create(btn, G.ti.hoverOut, {Size = origSize, Position = origPos, BackgroundColor3 = origBG}):Play() end)
        end)

        safeConnect(btn.MouseButton1Down, function()
            pcall(function() TweenSvc:Create(btn, TweenInfo.new(0.06, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Size = UDim2.new(origSize.X.Scale, origSize.X.Offset - 2, origSize.Y.Scale, origSize.Y.Offset - 1)
            }):Play() end)
        end)

        safeConnect(btn.MouseButton1Up, function()
            G.playClickEcho()
            pcall(function() TweenSvc:Create(btn, G.ti.click, {Size = origSize}):Play() end)
        end)
    end
end

-- ██████████████████████████████████████████████████████
-- BLUR / RAIN / BLIZZARD / MUSIC
-- ██████████████████████████████████████████████████████
do
    local s = G.s

    function G.createBlur()
        pcall(function()
            if G.blurEffect then return end
            G.blurEffect = Instance.new(s.Blur); G.blurEffect.Name = rnd(); G.blurEffect.Size = 0
            G.blurEffect.Parent = game:GetService(s.Lighting)
            TweenSvc:Create(G.blurEffect, G.ti.blur, {Size = 24}):Play()
        end)
    end

    function G.removeBlur()
        pcall(function()
            if not G.blurEffect then return end
            local b = G.blurEffect; G.blurEffect = nil
            TweenSvc:Create(b, G.ti.blur, {Size = 0}):Play()
            task.delay(0.4, function() pcall(function() b:Destroy() end) end)
        end)
    end

    function G.spawnRain()
        pcall(function()
            local lbl = Instance.new(s.TextLabel, G.rainSG); lbl.Name = rnd(); lbl.Text = G.t.rainText
            lbl.Font = Enum.Font.GothamBold; lbl.TextSize = math.random(18, 28)
            lbl.TextColor3 = Color3.fromRGB(math.random(200, 255), math.random(15, 45), math.random(15, 35))
            lbl.TextStrokeColor3 = Color3.fromRGB(50, 0, 0); lbl.TextStrokeTransparency = 0.3
            lbl.BackgroundTransparency = 1; lbl.TextTransparency = 0.1; lbl.ZIndex = 3
            lbl.Size = UDim2.new(0, 200, 0, 30)
            lbl.Position = UDim2.new(math.random() * 0.8 + 0.1, 0, -0.05, 0)
            lbl.TextXAlignment = Enum.TextXAlignment.Center; lbl.Rotation = math.random(-8, 8)
            table.insert(G.rainLabels, lbl)
            local tw = TweenSvc:Create(lbl, TweenInfo.new(math.random(25, 40) / 10, Enum.EasingStyle.Linear), {
                Position = UDim2.new(lbl.Position.X.Scale, 0, 1.1, 0), TextTransparency = 0.8
            })
            tw:Play(); tw.Completed:Connect(function()
                pcall(function() lbl:Destroy() end)
                for i, v in ipairs(G.rainLabels) do if v == lbl then table.remove(G.rainLabels, i); break end end
            end)
        end)
    end

    function G.startRain()
        if G.rainActive then return end; G.rainActive = true
        task.spawn(function() while G.rainActive do G.spawnRain(); task.wait(math.random(15, 35) / 100) end end)
    end

    function G.stopRain()
        G.rainActive = false; task.wait(0.1)
        for _, lbl in ipairs(G.rainLabels) do
            pcall(function()
                TweenSvc:Create(lbl, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
                task.delay(0.35, function() pcall(function() lbl:Destroy() end) end)
            end)
        end
        G.rainLabels = {}
    end

    function G.spawnBlizzard()
        pcall(function()
            local p = Instance.new(s.Frame, G.frame); p.Name = rnd()
            local sz = math.random(2, 5)
            p.Size = UDim2.new(0, sz, 0, sz); p.BackgroundColor3 = Color3.fromRGB(240, 245, 255)
            p.BackgroundTransparency = math.random(1, 4) / 10; p.BorderSizePixel = 0; p.ZIndex = 12
            p.Position = UDim2.new(1.05, 0, math.random() * 0.85, 0)
            Instance.new(s.UICorner, p).CornerRadius = UDim.new(1, 0)
            table.insert(G.blizzardParts, p)
            local drift = (math.random(-30, 10)) / 100
            local tw = TweenSvc:Create(p, TweenInfo.new(math.random(12, 22) / 10, Enum.EasingStyle.Linear), {
                Position = UDim2.new(-0.1, 0, math.clamp(p.Position.Y.Scale + drift, 0, 0.95), 0), BackgroundTransparency = 1
            })
            tw:Play(); tw.Completed:Connect(function()
                pcall(function() p:Destroy() end)
                for i, v in ipairs(G.blizzardParts) do if v == p then table.remove(G.blizzardParts, i); break end end
            end)
        end)
    end

    function G.startBlizzard()
        if G.blizzardActive then return end; G.blizzardActive = true
        task.spawn(function() while G.blizzardActive do G.spawnBlizzard(); task.wait(math.random(4, 10) / 100) end end)
    end

    function G.stopBlizzard()
        G.blizzardActive = false; task.wait(0.2)
        for _, p in ipairs(G.blizzardParts) do
            pcall(function()
                TweenSvc:Create(p, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
                task.delay(0.35, function() pcall(function() p:Destroy() end) end)
            end)
        end
        G.blizzardParts = {}
    end

    function G.startMusic()
        pcall(function()
            if G.menuMusic then return end
            G.menuMusic = Instance.new(s.Sound); G.menuMusic.Name = rnd()
            G.menuMusic.SoundId = G.url.music; G.menuMusic.Volume = 0.35
            G.menuMusic.Looped = true; G.menuMusic.Parent = G.sg; G.menuMusic:Play()
        end)
    end

    function G.stopMusic()
        pcall(function()
            if not G.menuMusic then return end
            local m = G.menuMusic; G.menuMusic = nil
            TweenSvc:Create(m, TweenInfo.new(0.5), {Volume = 0}):Play()
            task.delay(0.6, function() pcall(function() m:Stop(); m:Destroy() end) end)
        end)
    end
end

-- ██████████████████████████████████████████████████████
-- MENU OPEN/CLOSE + AIM SECTION [ИЗМЕНЕНО] predLbl добавлен
-- ██████████████████████████████████████████████████████
do
    local tweenTargets = {
        {obj = G.frame, prop = G.s.BackgroundTr, val = 0.05},
        {obj = G.frameStroke, prop = "Transparency", val = 0.2},
        {obj = G.bgImage, prop = G.s.ImageTr, val = 0.08},
        {obj = G.overlay, prop = G.s.BackgroundTr, val = 0.6},
        {obj = G.title, prop = G.s.TextTr, val = 0},
        {obj = G.btnEsp, prop = G.s.BackgroundTr, val = 0.05}, {obj = G.btnEsp, prop = G.s.TextTr, val = 0},
        {obj = G.bs1, prop = "Transparency", val = 0},
        {obj = G.autoBtn, prop = G.s.BackgroundTr, val = 0.05}, {obj = G.autoBtn, prop = G.s.TextTr, val = 0},
        {obj = G.bs2, prop = "Transparency", val = 0},
        {obj = G.aimBotBtn, prop = G.s.BackgroundTr, val = 0.05}, {obj = G.aimBotBtn, prop = G.s.TextTr, val = 0},
        {obj = G.bs3, prop = "Transparency", val = 0},
        {obj = G.hintLabel, prop = G.s.TextTr, val = 0},
        {obj = G.undLbl, prop = G.s.TextTr, val = 0},
    }

    local function setAllHidden()
        pcall(function()
            G.frame.BackgroundTransparency = 1; G.frameStroke.Transparency = 1
            G.bgImage.ImageTransparency = 1; G.overlay.BackgroundTransparency = 1; G.title.TextTransparency = 1
            G.btnEsp.BackgroundTransparency = 1; G.btnEsp.TextTransparency = 1; G.bs1.Transparency = 1
            G.autoBtn.BackgroundTransparency = 1; G.autoBtn.TextTransparency = 1; G.bs2.Transparency = 1
            G.aimBotBtn.BackgroundTransparency = 1; G.aimBotBtn.TextTransparency = 1; G.bs3.Transparency = 1
            G.hintLabel.TextTransparency = 1; G.undLbl.TextTransparency = 1
        end)
    end

    local function shakeFrame()
        pcall(function()
            for _ = 1, 4 do
                TweenSvc:Create(G.frame, TweenInfo.new(0.04), {
                    Position = UDim2.new(0.5 + (math.random(-15, 15)) / 1000, 0, 0.5 + (math.random(-15, 15)) / 1000, 0)
                }):Play(); task.wait(0.04)
            end
            TweenSvc:Create(G.frame, TweenInfo.new(0.06), {Position = UDim2.new(0.5, 0, 0.5, 0)}):Play()
        end)
    end

    function G.openMenu()
        if G.isAnimating then return end; G.isAnimating = true; G.frame.Visible = true
        G.frame.Position = UDim2.new(0.5, 0, 1.5, 0); setAllHidden()
        G.createBlur(); G.startRain(); G.startMusic(); G.startBlizzard()
        local si = TweenSvc:Create(G.frame, G.ti.slide, {Position = UDim2.new(0.5, 0, 0.5, 0)})
        si:Play(); si.Completed:Wait(); task.spawn(shakeFrame)
        local tws = {}
        for _, t in ipairs(tweenTargets) do
            local ok, tw = pcall(function() return TweenSvc:Create(t.obj, G.ti.fast, {[t.prop] = t.val}) end)
            if ok and tw then tw:Play(); table.insert(tws, tw) end
        end
        if #tws > 0 then tws[#tws].Completed:Wait() end
        G.isAnimating = false; G.isOpen = true
    end

    function G.closeMenu()
        if G.isAnimating then return end; G.isAnimating = true
        G.removeBlur(); G.stopRain(); G.stopMusic(); G.stopBlizzard()
        local tws = {}
        for _, t in ipairs(tweenTargets) do
            local ok, tw = pcall(function() return TweenSvc:Create(t.obj, G.ti.fast, {[t.prop] = 1}) end)
            if ok and tw then tw:Play(); table.insert(tws, tw) end
        end
        if #tws > 0 then tws[#tws].Completed:Wait() end
        local so = TweenSvc:Create(G.frame, G.ti.slideClose, {Position = UDim2.new(0.5, 0, -0.5, 0)})
        so:Play(); so.Completed:Wait()
        G.frame.Visible = false; G.isAnimating = false; G.isOpen = false
    end

    setAllHidden(); G.frame.Visible = false

    function G.showAimSection()
        pcall(function()
            G.aimSection.Visible = true; G.aimSection.BackgroundTransparency = 1
            -- [ИЗМЕНЕНО] predLbl добавлен в массив анимируемых объектов
            for _, obj in ipairs({G.fovLbl, G.smLbl, G.predLbl, G.aimStatusLbl, G.fovStatusLbl}) do obj.TextTransparency = 1 end
            for _, obj in ipairs({G.fovUpBtn, G.fovDnBtn, G.smUpBtn, G.smDnBtn, G.predUpBtn, G.predDnBtn}) do obj.BackgroundTransparency = 1; obj.TextTransparency = 1 end
            G.partBtn.BackgroundTransparency = 1; G.partBtn.TextTransparency = 1; G.pbs.Transparency = 1
            TweenSvc:Create(G.aimSection, G.ti.fast, {BackgroundTransparency = 0.2}):Play()
            TweenSvc:Create(G.asStr, G.ti.fast, {Transparency = 0.3}):Play()
            task.wait(0.05)
            for _, obj in ipairs({G.fovLbl, G.smLbl, G.predLbl, G.aimStatusLbl, G.fovStatusLbl}) do TweenSvc:Create(obj, G.ti.fast, {TextTransparency = 0}):Play() end
            for _, obj in ipairs({G.fovUpBtn, G.fovDnBtn, G.smUpBtn, G.smDnBtn, G.predUpBtn, G.predDnBtn}) do TweenSvc:Create(obj, G.ti.fast, {BackgroundTransparency = 0.1, TextTransparency = 0}):Play() end
            TweenSvc:Create(G.partBtn, G.ti.fast, {BackgroundTransparency = 0.05, TextTransparency = 0}):Play()
            TweenSvc:Create(G.pbs, G.ti.fast, {Transparency = 0}):Play()
            G.frame.Size = UDim2.new(0, 440, 0, 520); G.aimSectionVisible = true; G.aimSectionActive = true
        end)
    end

    function G.hideAimSection()
        pcall(function()
            TweenSvc:Create(G.aimSection, G.ti.fast, {BackgroundTransparency = 1}):Play()
            TweenSvc:Create(G.asStr, G.ti.fast, {Transparency = 1}):Play()
            -- [ИЗМЕНЕНО] predLbl добавлен
            for _, obj in ipairs({G.fovLbl, G.smLbl, G.predLbl, G.aimStatusLbl, G.fovStatusLbl}) do TweenSvc:Create(obj, G.ti.fast, {TextTransparency = 1}):Play() end
            for _, obj in ipairs({G.fovUpBtn, G.fovDnBtn, G.smUpBtn, G.smDnBtn, G.predUpBtn, G.predDnBtn}) do TweenSvc:Create(obj, G.ti.fast, {BackgroundTransparency = 1, TextTransparency = 1}):Play() end
            TweenSvc:Create(G.partBtn, G.ti.fast, {BackgroundTransparency = 1, TextTransparency = 1}):Play()
            TweenSvc:Create(G.pbs, G.ti.fast, {Transparency = 1}):Play()
            task.wait(0.25); G.aimSection.Visible = false
            G.frame.Size = UDim2.new(0, 440, 0, 320); G.aimSectionVisible = false; G.aimSectionActive = false
        end)
    end
end

-- ██████████████████████████████████████████████████████
-- DRAWING API
-- ██████████████████████████████████████████████████████
do
    local s = G.s
    pcall(function()
        G.fovCircle = Drawing.new(s.Circle); G.fovCircle.Visible = false; G.fovCircle.Radius = G.AIM.fovRadius
        G.fovCircle.Color = Color3.fromRGB(180, 30, 30); G.fovCircle.Thickness = 1.5
        G.fovCircle.Transparency = 0.4; G.fovCircle.Filled = false; G.fovCircle.Position = G.screenCenter
    end)
    pcall(function()
        G.aimLine = Drawing.new(s.Line); G.aimLine.Visible = false; G.aimLine.Color = Color3.fromRGB(255, 50, 50)
        G.aimLine.Thickness = 1.5; G.aimLine.Transparency = 0.6
    end)
    pcall(function()
        G.aimDot = Drawing.new(s.Circle); G.aimDot.Visible = false; G.aimDot.Radius = 10
        G.aimDot.Color = Color3.fromRGB(255, 50, 50); G.aimDot.Thickness = 2; G.aimDot.Transparency = 0.8; G.aimDot.Filled = false
    end)
    pcall(function()
        G.aimStatusDraw = Drawing.new(s.Text); G.aimStatusDraw.Visible = false; G.aimStatusDraw.Size = 14
        G.aimStatusDraw.Color = Color3.fromRGB(255, 200, 80); G.aimStatusDraw.Center = true
        G.aimStatusDraw.Outline = true; G.aimStatusDraw.OutlineColor = Color3.fromRGB(0, 0, 0); G.aimStatusDraw.Text = ""
    end)
end

-- ██████████████████████████████████████████████████████
-- ESP FUNCTIONS
-- ██████████████████████████████████████████████████████
do
    local s = G.s

    local function getPlayerNameFromRoot(rp)
        local ok, result = pcall(function()
            local model = rp:FindFirstAncestorOfClass(s.Model)
            if not model then return s.Unknown end
            local plr = Players:GetPlayerFromCharacter(model)
            if plr then
                local dn = safeGet(plr, s.DisplayName); local nm = safeGet(plr, s.Name)
                if dn and nm and dn ~= "" and dn ~= nm then return dn .. " (@" .. nm .. ")" end
                return nm or s.Unknown
            end
            return safeGet(model, s.Name) or s.Unknown
        end)
        return ok and result or s.Unknown
    end

    local function getColorByHP(hp, maxHP)
        local r = maxHP > 0 and (hp / maxHP) or 0
        if r > 0.75 then return Color3.fromRGB(76, 175, 80)
        elseif r > 0.5 then return Color3.fromRGB(255, 193, 7)
        elseif r > 0.25 then return Color3.fromRGB(233, 30, 99)
        else return Color3.fromRGB(200, 20, 20) end
    end

    local function hlName() return rnd() .. "_HL" end
    local function bbName() return rnd() .. "_BB" end
    local function lblName() return rnd() .. "_LBL" end

    local function createBillboard(model, rootPart)
        pcall(function()
            for _, ch in ipairs(rootPart:GetChildren()) do
                if ch:IsA(s.BillboardGui) then pcall(function() ch:Destroy() end) end
            end
            G.bbLabelCache[model] = nil
            local bb = Instance.new(s.BillboardGui); bb.Name = bbName()
            bb.Size = UDim2.new(0, 150, 0, 50); bb.StudsOffset = Vector3.new(0, 2.5, 0)
            bb.AlwaysOnTop = true; bb.Parent = rootPart
            local bf = Instance.new(s.Frame, bb); bf.Name = rnd(); bf.Size = UDim2.new(1, 0, 1, 0)
            bf.BackgroundColor3 = Color3.fromRGB(15, 5, 5); bf.BackgroundTransparency = 0.35; bf.BorderSizePixel = 0
            Instance.new(s.UICorner, bf).CornerRadius = UDim.new(0, 8)
            local bs = Instance.new(s.UIStroke, bf); bs.Thickness = 1.0; bs.Color = Color3.fromRGB(180, 30, 30); bs.Transparency = 0.15
            local nl = Instance.new(s.TextLabel, bf); nl.Name = lblName()
            nl.Size = UDim2.new(1, -10, 0, 20); nl.Position = UDim2.new(0, 5, 0, 3)
            nl.BackgroundTransparency = 1; nl.Text = getPlayerNameFromRoot(rootPart)
            nl.TextColor3 = Color3.fromRGB(255, 255, 255); nl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            nl.TextStrokeTransparency = 0.2; nl.Font = Enum.Font.GothamBold; nl.TextScaled = true
            nl.TextXAlignment = Enum.TextXAlignment.Center
            local hl = Instance.new(s.TextLabel, bf); hl.Name = lblName()
            hl.Size = UDim2.new(1, -10, 0, 20); hl.Position = UDim2.new(0, 5, 0, 26)
            hl.BackgroundTransparency = 1; hl.Text = G.t.hp .. "???" .. " | " .. G.t.dist .. "???"
            hl.TextColor3 = Color3.fromRGB(76, 175, 80); hl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            hl.TextStrokeTransparency = 0.2; hl.Font = Enum.Font.GothamBold; hl.TextScaled = true
            hl.TextXAlignment = Enum.TextXAlignment.Center
            G.bbLabelCache[model] = {nl, hl}
        end)
    end

    function G.addESP(model, rootPart)
        if G.allHigh[model] then return end
        pcall(function()
            local hi = Instance.new(s.Highlight); hi.Name = hlName()
            hi.FillColor = Color3.fromRGB(200, 30, 30); hi.OutlineColor = Color3.fromRGB(255, 255, 255)
            hi.FillTransparency = 0.35; hi.OutlineTransparency = 0.1
            pcall(function() hi[s.DepthMode] = Enum.HighlightDepthMode.AlwaysOnTop end)
            hi.Adornee = model; hi.Parent = model; G.allHigh[model] = hi
            createBillboard(model, rootPart); G.allBB[model] = rootPart
        end)
    end

    function G.removeESP(model)
        pcall(function()
            if G.allHigh[model] then pcall(function() G.allHigh[model]:Destroy() end); G.allHigh[model] = nil end
            G.bbLabelCache[model] = nil
            if G.allBB[model] then
                local rp = G.allBB[model]
                if rp and safeGet(rp, s.Parent) then
                    for _, ch in ipairs(rp:GetChildren()) do
                        if ch:IsA(s.BillboardGui) then pcall(function() ch:Destroy() end) end
                    end
                end
                G.allBB[model] = nil
            end
        end)
    end

    function G.loadAll()
        local lpChar = safeGet(LocalPlayer, s.Character); local lpRoot = lpChar and lpChar:FindFirstChild(s.HumanoidRoot)
        if not lpRoot then return end
        local lpPos = safeGet(lpRoot, s.Position); if not lpPos then return end
        for _, entry in ipairs(G.CACHE.entries) do
            pcall(function()
                if entry.char and entry.part and safeGet(entry.part, s.Parent) then
                    local tp = safeGet(entry.part, s.Position)
                    if tp and (lpPos - tp).Magnitude <= G.MAX_DIST then G.addESP(entry.char, entry.part) end
                end
            end)
        end
    end

    function G.updateLabels()
        pcall(function()
            local char = safeGet(LocalPlayer, s.Character); local lpRoot = char and char:FindFirstChild(s.HumanoidRoot)
            if not lpRoot then return end
            local lpPos = safeGet(lpRoot, s.Position); if not lpPos then return end
            for model, rootPart in pairs(G.allBB) do
                pcall(function()
                    local hum = model:FindFirstChildOfClass(s.Humanoid)
                    local hp = hum and safeGet(hum, s.Health) or 0
                    local maxHp = hum and safeGet(hum, s.MaxHealth) or 100
                    local tp = safeGet(rootPart, s.Position)
                    if hp <= 0 or not tp or not safeGet(rootPart, s.Parent) then G.removeESP(model); return end
                    local dist = (lpPos - tp).Magnitude
                    if dist > G.MAX_DIST then G.removeESP(model); return end
                    local hpC = getColorByHP(hp, maxHp)
                    local hi = G.allHigh[model]; if hi then pcall(function() hi[s.FillColor] = hpC end) end
                    local labels = G.bbLabelCache[model]
                    if not labels then
                        for _, ch in ipairs(rootPart:GetChildren()) do
                            if ch:IsA(s.BillboardGui) then
                                local bf = nil
                                for _, fc in ipairs(ch:GetChildren()) do if fc:IsA(s.Frame) then bf = fc; break end end
                                if bf then
                                    labels = {}
                                    for _, l in ipairs(bf:GetChildren()) do if l:IsA(s.TextLabel) then table.insert(labels, l) end end
                                    G.bbLabelCache[model] = labels
                                end; break
                            end
                        end
                    end
                    if labels then
                        if labels[1] then labels[1].Text = getPlayerNameFromRoot(rootPart) end
                        if labels[2] then
                            labels[2].Text = G.t.hp .. tostring(math.floor(hp)) .. G.t.slash .. tostring(math.floor(maxHp)) .. " | " .. G.t.dist .. tostring(math.floor(dist))
                            labels[2].TextColor3 = hpC
                        end
                    end
                end)
            end
        end)
    end
end

-- ██████████████████████████████████████████████████████
-- AIM GUI + BUTTON CONNECTIONS [ИЗМЕНЕНО] Prediction slider
-- ██████████████████████████████████████████████████████
do
    local e = G.e

    local function updateAimGUI()
        pcall(function()
            G.fovLbl.Text = S({e.cross, " FOV: ", tostring(G.AIM.fovRadius), "px ", e.cross})
            G.smLbl.Text = S({e.cross, " Smooth: ", string.format("%.2f", G.AIM.smoothFactor), " ", e.cross})
            G.partBtn.Text = S({e.cross, " Target: ", G.TARGET_MODES[G.AIM.targetMode], " ", e.cross})
            -- [ИЗМЕНЕНО] Лейбл предикшена теперь со слайдером
            G.predLbl.Text = S({e.skull, " Prediction: ", G.AIM.prediction and "ON" or "OFF", " | Mult: ", string.format("%.2f", G.AIM.predMult), " ", e.skull})
        end)
    end

    safeConnect(G.fovUpBtn.MouseButton1Click, function() G.AIM.fovRadius = math.min(G.AIM.fovRadius + 25, 600); updateAimGUI() end)
    safeConnect(G.fovDnBtn.MouseButton1Click, function() G.AIM.fovRadius = math.max(G.AIM.fovRadius - 25, 50); updateAimGUI() end)
    safeConnect(G.smUpBtn.MouseButton1Click, function() G.AIM.smoothFactor = math.min(G.AIM.smoothFactor + 0.05, 1.0); updateAimGUI() end)
    safeConnect(G.smDnBtn.MouseButton1Click, function() G.AIM.smoothFactor = math.max(G.AIM.smoothFactor - 0.05, 0.01); updateAimGUI() end)
    -- [ДОБАВЛЕНО] Prediction +/- кнопки
    safeConnect(G.predUpBtn.MouseButton1Click, function() G.AIM.predMult = math.min(G.AIM.predMult + 0.01, 0.12); updateAimGUI() end)
    safeConnect(G.predDnBtn.MouseButton1Click, function() G.AIM.predMult = math.max(G.AIM.predMult - 0.01, 0.00); updateAimGUI() end)
    safeConnect(G.partBtn.MouseButton1Click, function()
        G.AIM.targetMode = G.AIM.targetMode + 1
        if G.AIM.targetMode > #G.TARGET_MODES then G.AIM.targetMode = 1 end
        G.CACHE.lastScan = 0; clearLock(); updateAimGUI()
    end)
    safeConnect(G.aimBotBtn.MouseButton1Click, function()
        if G.aimSectionVisible then G.hideAimSection(); G.aimBotBtn.Text = S(G.t.aimBtn)
        else G.showAimSection(); G.aimBotBtn.Text = S(G.t.aimBtnOn) end
    end)
    safeConnect(G.btnEsp.MouseButton1Click, function()
        G.espTog = not G.espTog
        if G.espTog then G.loadAll()
        else for m, _ in pairs(G.allHigh) do G.removeESP(m) end; G.allHigh = {}; G.allBB = {}; G.bbLabelCache = {} end
    end)
    safeConnect(G.autoBtn.MouseButton1Click, function()
        G.autoESP = not G.autoESP
        if G.autoESP then G.autoBtn.Text = S(G.t.btn2On) else G.autoBtn.Text = S(G.t.btn2) end
    end)
end

-- ██████████████████████████████████████████████████████
-- PLAYER EVENTS
-- ██████████████████████████████████████████████████████
do
    local s = G.s

    safeConnect(Players.PlayerAdded, function(player)
        if not G.espTog or not G.autoESP then return end
        pcall(function()
            local function onChar(char)
                task.wait(0.5)
                pcall(function()
                    if not char or not safeGet(char, s.Parent) then return end
                    if not char:FindFirstChildOfClass(s.Humanoid) then return end
                    local part = G.getAimPart(char)
                    if not part or not safeGet(part, s.Parent) then return end
                    for _, e in ipairs(G.CACHE.entries) do if e.char == char then return end end
                    table.insert(G.CACHE.entries, {
                        player = player, char = char, part = part,
                        name = safeGet(player, s.DisplayName) or safeGet(player, s.Name) or s.Unknown,
                        hum = char:FindFirstChildOfClass(s.Humanoid)
                    })
                end)
            end
            local char = safeGet(player, s.Character)
            if char then task.spawn(onChar, char) end
            safeConnect(player.CharacterAdded, function(newChar)
                local oldChar = safeGet(player, s.Character)
                if oldChar and G.allHigh[oldChar] then G.removeESP(oldChar) end
                local clean = {}; for _, e in ipairs(G.CACHE.entries) do if e.player ~= player then table.insert(clean, e) end end
                G.CACHE.entries = clean; task.spawn(onChar, newChar)
            end)
        end)
    end)

    safeConnect(Players.PlayerRemoving, function(player)
        pcall(function()
            local char = safeGet(player, s.Character)
            if char then
                if G.allHigh[char] then G.removeESP(char) end
                G.bbLabelCache[char] = nil
            end
            local clean = {}; for _, e in ipairs(G.CACHE.entries) do if e.player ~= player then table.insert(clean, e) end end
            G.CACHE.entries = clean
        end)
    end)

    safeConnect(LocalPlayer.CharacterAdded, function() task.wait(0.3); G.forceRefresh() end)
end

-- ██████████████████████████████████████████████████████
-- BACKGROUND THREADS
-- ██████████████████████████████████████████████████████
do
    local s = G.s

    task.spawn(function()
        local espTick = 0
        while true do
            task.wait(0.3)
            pcall(function()
                G.rebuildCache(); G.processDescBuffer()
                local now = tick()
                if G.espTog and now - espTick >= 0.5 then
                    espTick = now; G.updateLabels()
                    if G.autoESP then
                        local lpChar = safeGet(LocalPlayer, s.Character)
                        local lpRoot = lpChar and lpChar:FindFirstChild(s.HumanoidRoot)
                        if lpRoot then
                            local lpPos = safeGet(lpRoot, s.Position)
                            if lpPos then
                                for _, entry in ipairs(G.CACHE.entries) do
                                    pcall(function()
                                        if entry.char and entry.part and safeGet(entry.part, s.Parent) then
                                            local tp = safeGet(entry.part, s.Position)
                                            if tp then
                                                if (lpPos - tp).Magnitude <= G.MAX_DIST then
                                                    if not G.allHigh[entry.char] then G.addESP(entry.char, entry.part) end
                                                else
                                                    if G.allHigh[entry.char] then G.removeESP(entry.char) end
                                                end
                                            end
                                        end
                                    end)
                                end
                            end
                        end
                        for model, _ in pairs(G.allHigh) do
                            pcall(function()
                                if not safeGet(model, s.Parent) then G.removeESP(model); return end
                                local hum = model:FindFirstChildOfClass(s.Humanoid)
                                if not hum or hum.Health <= 0 then G.removeESP(model) end
                            end)
                        end
                    end
                end
            end)
        end
    end)

    task.spawn(function()
        while true do
            task.wait(0.05)
            if G.isOpen then
                pcall(function()
                    TweenSvc:Create(G.undCirc, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {BackgroundTransparency = 0.5}):Play()
                    TweenSvc:Create(G.undLbl, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {TextTransparency = 0.3}):Play()
                end)
                task.wait(1.2); if not G.isOpen then continue end
                pcall(function()
                    TweenSvc:Create(G.undCirc, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {BackgroundTransparency = 0}):Play()
                    TweenSvc:Create(G.undLbl, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {TextTransparency = 0}):Play()
                end)
                task.wait(1.2)
            else task.wait(0.5) end
        end
    end)

    task.spawn(function()
        while true do
            task.wait(0.05)
            if G.isOpen then
                pcall(function() TweenSvc:Create(G.titleGrad, TweenInfo.new(2.5, Enum.EasingStyle.Linear), {Offset = Vector2.new(1, 0)}):Play() end)
                task.wait(2.5)
                pcall(function() G.titleGrad.Offset = Vector2.new(-1, 0) end)
            else task.wait(0.5) end
        end
    end)
end

-- ██████████████████████████████████████████████████████
-- RENDERSTEPPED
-- ██████████████████████████████████████████████████████
do
    local s = G.s
    local e = G.e
    local fc = 0

    RunService.RenderStepped:Connect(function()
        fc = fc + 1; if fc % 2 ~= 0 then return end
        pcall(function()
            Camera = workspace.CurrentCamera; if not Camera then return end
            local vs = Camera[s.ViewportSize]; G.screenCenter = Vector2.new(vs.X / 2, vs.Y / 2)
            local sc = G.screenCenter

            if fc % 3 == 0 and G.fovCircle then
                G.fovCircle.Position = sc; G.fovCircle.Radius = G.AIM.fovRadius; G.fovCircle.Visible = G.aimSectionActive
            end

            if not G.aimStatusDraw then return end

            if G.aimSectionActive then
                G.aimStatusDraw.Visible = true
                G.aimStatusDraw.Position = Vector2.new(sc.X, sc.Y + G.AIM.fovRadius + 20)
                local tgt, count, closestName = G.findClosestInFOV()

                if G.holdingX and G.lockedTarget then
                    G.aimStatusDraw.Text = e.lock .. " LOCKED: " .. (G.lockedTarget.name or "?") .. " | FOV: " .. tostring(count)
                    G.aimStatusDraw.Color = Color3.fromRGB(255, 180, 50)
                    if G.fovCircle then G.fovCircle.Color = Color3.fromRGB(255, 180, 50) end
                elseif count > 0 then
                    G.aimStatusDraw.Text = e.eye .. " FOV: " .. tostring(count) .. " | " .. closestName
                    G.aimStatusDraw.Color = Color3.fromRGB(80, 255, 80)
                    if G.fovCircle then G.fovCircle.Color = Color3.fromRGB(80, 255, 80) end
                else
                    G.aimStatusDraw.Text = G.holdingX and (e.fire .. " AIMING... no target") or (e.eye .. " FOV: 0 | HOLD [X]")
                    G.aimStatusDraw.Color = Color3.fromRGB(255, 100, 100)
                    if G.fovCircle then G.fovCircle.Color = Color3.fromRGB(180, 30, 30) end
                end

                if fc % 3 == 0 then
                    if G.holdingX and G.lockedTarget then
                        G.fovStatusLbl.Text = S({e.lock, " LOCKED: ", G.lockedTarget.name or "?", " | FOV: ", tostring(count), " ", e.lock})
                        G.fovStatusLbl.TextColor3 = Color3.fromRGB(255, 180, 50)
                    elseif count > 0 then
                        G.fovStatusLbl.Text = S({e.eye, " FOV: ", tostring(count), " | ", closestName, " ", e.eye})
                        G.fovStatusLbl.TextColor3 = Color3.fromRGB(80, 255, 80)
                    else
                        G.fovStatusLbl.Text = S({e.eye, " FOV: 0 targets ", e.eye})
                        G.fovStatusLbl.TextColor3 = Color3.fromRGB(255, 100, 100)
                    end
                    G.aimStatusLbl.Text = G.holdingX and S({e.fire, " AIMING... ", e.fire}) or S({e.skull, " HOLD [X] to aim ", e.skull})
                    G.aimStatusLbl.TextColor3 = G.holdingX and Color3.fromRGB(80, 255, 80) or Color3.fromRGB(255, 200, 80)
                end

                if not G.holdingX then
                    if G.aimDot then G.aimDot.Visible = false end
                    if G.aimLine then G.aimLine.Visible = false end; return
                end

                if tgt and tgt.part and safeGet(tgt.part, s.Parent) then
                    if not G.lockedTarget then G.lockedTarget = tgt end
                    G.aimAt(tgt)
                    local pp = safeGet(tgt.part, s.Position)
                    if pp then
                        local sp, onS = G.worldToScreen(pp)
                        if onS then
                            if G.aimDot then G.aimDot.Position = sp; G.aimDot.Visible = true end
                            if G.aimLine then
                                G.aimLine.From = sc; G.aimLine.To = sp
                                G.aimLine.Color = G.lockedTarget and Color3.fromRGB(255, 200, 50) or Color3.fromRGB(255, 50, 50)
                                G.aimLine.Visible = true
                            end
                        else
                            if G.aimDot then G.aimDot.Visible = false end
                            if G.aimLine then G.aimLine.Visible = false end
                        end
                    end
                else
                    if G.aimDot then G.aimDot.Visible = false end
                    if G.aimLine then G.aimLine.Visible = false end
                end
            else
                G.aimStatusDraw.Visible = false
                if G.aimDot then G.aimDot.Visible = false end
                if G.aimLine then G.aimLine.Visible = false end
            end
        end)
    end)
end

-- ██████████████████████████████████████████████████████
-- HOTKEYS
-- ██████████████████████████████████████████████████████
safeConnect(UIS.InputBegan, function(input, isTyping)
    if isTyping then return end
    if input.KeyCode == Enum.KeyCode[G.s.Zero] then
        if G.isOpen then task.spawn(G.closeMenu) else task.spawn(G.openMenu) end
    end
    if input.KeyCode == Enum.KeyCode.X then G.holdingX = true end
end)
safeConnect(UIS.InputEnded, function(input)
    if input.KeyCode == Enum.KeyCode.X then G.holdingX = false; clearLock() end
end)

safeConnect(workspace[G.s.DescAdded], function(desc)
    if not G.espTog or not G.autoESP then return end
    if not desc:IsA(G.s.BasePart) then return end
    if (desc.Name == G.s.HumanoidRoot or desc.Name == G.s.Head or desc.Name == G.s.Torso or desc.Name == G.s.UpperTorso) then
        table.insert(G._descBuffer, desc)
    end
end)

-- ██████████████████████████████████████████████████████
-- CLEANUP
-- ██████████████████████████████████████████████████████
do
    local _done = false
    local function doCleanup()
        if _done then return end; _done = true
        clearLock(); G.bbLabelCache = {}; G.rainActive = false; G.blizzardActive = false; G.btnHoverStates = {}
        pcall(function() for _, c in ipairs(G._conns) do pcall(function() c:Disconnect() end) end; G._conns = {} end)
        pcall(function() for m, _ in pairs(G.allHigh) do G.removeESP(m) end; G.allHigh = {}; G.allBB = {} end)
        pcall(function() if G.fovCircle then G.fovCircle:Remove() end end)
        pcall(function() if G.aimDot then G.aimDot:Remove() end end)
        pcall(function() if G.aimLine then G.aimLine:Remove() end end)
        pcall(function() if G.aimStatusDraw then G.aimStatusDraw:Remove() end end)
        pcall(function() if G.menuMusic then G.menuMusic:Destroy() end end)
        pcall(function() if G.hoverSoundInst then G.hoverSoundInst:Destroy() end end)
        pcall(function() if G.clickSoundInst then G.clickSoundInst:Destroy() end end)
        pcall(function() if G.blurEffect then G.blurEffect:Destroy() end end)
        pcall(function() for _, l in ipairs(G.rainLabels) do pcall(function() l:Destroy() end) end; G.rainLabels = {} end)
        pcall(function() for _, p in ipairs(G.blizzardParts) do pcall(function() p:Destroy() end) end; G.blizzardParts = {} end)
        pcall(function() if G.rainSG and G.rainSG.Parent then G.rainSG:Destroy() end end)
        pcall(function() if G.sg and G.sg.Parent then G.sg:Destroy() end end)
    end
    pcall(function()
        safeConnect(G.sg.AncestryChanged, function(_, parent) if not parent then doCleanup() end end)
    end)
end

task.wait(0.3)
