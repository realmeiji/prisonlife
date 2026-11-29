if not game:IsLoaded() then game.Loaded:Wait() end
if not syn or not protectgui then getgenv().protectgui = function() end end

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

local startupGui = Instance.new("ScreenGui")
startupGui.Name = "SpentHubStartup"
startupGui.ResetOnSpawn = false
startupGui.IgnoreGuiInset = true
startupGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
startupGui.DisplayOrder = 200
startupGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local startupFrame = Instance.new("Frame", startupGui)
startupFrame.Size = UDim2.new(0, 300, 0, 60)
startupFrame.Position = UDim2.new(0.5, -150, 0, -80)
startupFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
startupFrame.BackgroundTransparency = 0.08
startupFrame.BorderSizePixel = 0
Instance.new("UICorner", startupFrame).CornerRadius = UDim.new(0.2, 0)

local startupStroke = Instance.new("UIStroke", startupFrame)
startupStroke.Color = Color3.fromRGB(255, 182, 193)
startupStroke.Thickness = 1.5
startupStroke.Transparency = 0.4

local startupTitle = Instance.new("TextLabel", startupFrame)
startupTitle.Size = UDim2.new(1, -20, 0, 26)
startupTitle.Position = UDim2.new(0, 14, 0, 6)
startupTitle.BackgroundTransparency = 1
startupTitle.Text = "Starting Spent Hub..."
startupTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
startupTitle.Font = Enum.Font.GothamBold
startupTitle.TextSize = 14
startupTitle.TextXAlignment = Enum.TextXAlignment.Left

local startupSub = Instance.new("TextLabel", startupFrame)
startupSub.Size = UDim2.new(1, -20, 0, 16)
startupSub.Position = UDim2.new(0, 14, 0, 32)
startupSub.BackgroundTransparency = 1
startupSub.Text = "loading modules · please wait"
startupSub.TextColor3 = Color3.fromRGB(180, 180, 190)
startupSub.Font = Enum.Font.Gotham
startupSub.TextSize = 11
startupSub.TextXAlignment = Enum.TextXAlignment.Left

local startupBar = Instance.new("Frame", startupFrame)
startupBar.Size = UDim2.new(1, -28, 0, 3)
startupBar.Position = UDim2.new(0, 14, 1, -8)
startupBar.BackgroundColor3 = Color3.fromRGB(48, 48, 56)
startupBar.BorderSizePixel = 0
Instance.new("UICorner", startupBar).CornerRadius = UDim.new(1, 0)

local startupFill = Instance.new("Frame", startupBar)
startupFill.Size = UDim2.new(0, 0, 1, 0)
startupFill.BackgroundColor3 = Color3.fromRGB(255, 182, 193)
startupFill.BorderSizePixel = 0
Instance.new("UICorner", startupFill).CornerRadius = UDim.new(1, 0)

TweenService:Create(startupFrame, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
    Position = UDim2.new(0.5, -150, 0, 30)
}):Play()
TweenService:Create(startupFill, TweenInfo.new(3, Enum.EasingStyle.Linear), {
    Size = UDim2.new(1, 0, 1, 0)
}):Play()

task.wait(3)

TweenService:Create(startupFrame, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
    Position = UDim2.new(0.5, -150, 0, -80),
    BackgroundTransparency = 1,
}):Play()
TweenService:Create(startupTitle, TweenInfo.new(0.35), {TextTransparency = 1}):Play()
TweenService:Create(startupSub, TweenInfo.new(0.35), {TextTransparency = 1}):Play()
TweenService:Create(startupStroke, TweenInfo.new(0.35), {Transparency = 1}):Play()
task.wait(0.4)
pcall(function() startupGui:Destroy() end)

local IS_MOBILE = UserInputService and UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

local function getMenuDimensions()
    local vp = workspace.CurrentCamera.ViewportSize
    local sw, sh = vp.X, vp.Y
    if IS_MOBILE or sw < 700 then
        local scale = math.clamp(sw / 900, 0.45, 0.75)
        return {
            mainW = math.floor(sw * 0.96), mainH = math.floor(sh * 0.80),
            mainX = math.floor(sw * 0.02), mainY = math.floor(sh * 0.08),
            sidebarW = math.floor(100 * scale), contentX = math.floor(110 * scale),
            contentW_offset = math.floor(-220 * scale - 10), rightDockW = math.floor(160 * scale),
            titleH = 36, statusH = 20, fontSize_body = 10, fontSize_header = 11, isMobile = true,
        }
    end
    return {
        mainW = 890, mainH = 440, mainX = -445, mainY = -220,
        sidebarW = 150, contentX = 176, contentW_offset = -388, rightDockW = 200,
        titleH = 40, statusH = 24, fontSize_body = 11, fontSize_header = 12, isMobile = false,
    }
end

local DIM = getMenuDimensions()

local SilentAimSettings = {
    Enabled = false, TeamCheck = false, VisibleCheck = false,
    TargetPart = "HumanoidRootPart", SilentAimMethod = "Raycast",
    FOVRadius = 130, FOVVisible = false, FOVCenter = false,
    ShowSilentAimTarget = false, MouseHitPrediction = false, MouseHitPredictionAmount = 0.165,
    HitChance = 100, TargetCop = true, TargetInmate = true, TargetCriminal = true,
    ForcefieldCheck = true, TargetingMode = "Manual",
    ESP_Enabled = false, ESP_Team = false, ESP_Highlight = true, ESP_Name = true,
    ESP_Health = true, ESP_Trace = false, ESP_MaxDistance = 1500,
    ESP_HighlightColor = Color3.fromRGB(255, 182, 193),
    ESP_NameColor = Color3.fromRGB(255, 255, 255),
    ESP_HPColor = Color3.fromRGB(80, 255, 100),
    ESP_TraceColor = Color3.fromRGB(255, 255, 255),
    -- Hotkeys: blank by default, user binds in UI
    Hotkeys = {},
}
getgenv().SilentAimSettings = SilentAimSettings

local Whitelist = {}
getgenv().SilentAimWhitelist = Whitelist
local function isWhitelisted(plr) if not plr then return false end return Whitelist[string.lower(plr.Name)] == true end
local function addWhitelist(name) if not name or name == "" then return false end Whitelist[string.lower(name)] = true return true end
local function removeWhitelist(name) if not name then return false end Whitelist[string.lower(name)] = nil return true end

local TARGET_LOCK_COLOR = Color3.fromRGB(255, 200, 220)
local RING_IDLE_COLOR = Color3.fromRGB(255, 255, 255)

local Theme = {
    ACCENT = Color3.fromRGB(255, 182, 193), ACCENT_LIGHT = Color3.fromRGB(255, 200, 220),
    ACCENT_DARK = Color3.fromRGB(240, 150, 180),
    BG_MAIN = Color3.fromRGB(12, 12, 16), BG_PANEL = Color3.fromRGB(18, 18, 24),
    BG_OPT = Color3.fromRGB(28, 28, 36), BG_HOVER = Color3.fromRGB(38, 38, 48),
    BG_ACTIVE = Color3.fromRGB(48, 48, 60),
    BORDER = Color3.fromRGB(50, 50, 65), BORDER_STRONG = Color3.fromRGB(70, 70, 90),
    TEXT = Color3.fromRGB(235, 235, 245), TEXT_DIM = Color3.fromRGB(150, 150, 160),
    TEXT_STRONG = Color3.fromRGB(255, 255, 255), TEXT_MUTED = Color3.fromRGB(120, 120, 130),
    GRADIENT_1 = Color3.fromRGB(255, 182, 193), GRADIENT_2 = Color3.fromRGB(220, 160, 200),
    ICON = "S",
}

local Camera = workspace.CurrentCamera
local GuiService = game:GetService("GuiService")
local HttpService = game:GetService("HttpService")
local Mouse = LocalPlayer:GetMouse()
local GetPlayers = Players.GetPlayers
local WorldToScreen = Camera.WorldToScreenPoint
local WorldToViewportPoint = Camera.WorldToViewportPoint
local GetPartsObscuringTarget = Camera.GetPartsObscuringTarget
local FindFirstChild = game.FindFirstChild
local RenderStepped = RunService.RenderStepped
local GetMouseLocation = UserInputService.GetMouseLocation
local ValidTargetParts = {"Head", "HumanoidRootPart"}
local PredictionAmount = 0.165

local originalMouseIconEnabled = UserInputService.MouseIconEnabled
if not IS_MOBILE then
    UserInputService.MouseIconEnabled = false
end

local function _mkDraw(className)
    if typeof(Drawing) == "table" and typeof(Drawing.new) == "function" then
        local ok, o = pcall(Drawing.new, className)
        if ok and o then return o end
    end
    local d = { Visible = false, Color = Color3.new(1,1,1), Thickness = 1, Radius = 3,
        Position = Vector2.new(), NumSides = 24, Filled = false, Transparency = 1, ZIndex = 100,
        Size = Vector2.new(), Text = "", From = Vector2.new(), To = Vector2.new() }
    function d:Remove() end
    return d
end

-- 6x6 tip ring + invert contrast
local cursorOuter = _mkDraw("Circle")
cursorOuter.Radius = 3.5
cursorOuter.Thickness = 1.5
cursorOuter.NumSides = 24
cursorOuter.Filled = false
cursorOuter.ZIndex = 100
cursorOuter.Visible = not IS_MOBILE
cursorOuter.Transparency = 1

local cursorInner = _mkDraw("Circle")
cursorInner.Radius = 3
cursorInner.Thickness = 1
cursorInner.NumSides = 24
cursorInner.Filled = false
cursorInner.ZIndex = 101
cursorInner.Visible = not IS_MOBILE
cursorInner.Transparency = 1

local CURSOR_TIP_OFFSET = Vector2.new(0, 0)
local function invertColor(c)
    return Color3.new(1 - c.R, 1 - c.G, 1 - c.B)
end
local function sampleUnderCursor(screenPos)
    local cam = workspace.CurrentCamera
    if not cam then return Color3.fromRGB(255, 255, 255) end
    local ray = cam:ViewportPointToRay(screenPos.X, screenPos.Y)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    local char = LocalPlayer.Character
    if char then params.FilterDescendantsInstances = { char } end
    local result = workspace:Raycast(ray.Origin, ray.Direction * 500, params)
    if result and result.Instance and result.Instance:IsA("BasePart") then
        return result.Instance.Color
    end
    return Color3.fromRGB(40, 40, 48)
end

local cursorConnection = RenderStepped:Connect(function()
    if IS_MOBILE then
        cursorOuter.Visible = false
        cursorInner.Visible = false
        return
    end
    local mouseLoc = GetMouseLocation(UserInputService)
    local tip = Vector2.new(mouseLoc.X + CURSOR_TIP_OFFSET.X, mouseLoc.Y + CURSOR_TIP_OFFSET.Y)
    cursorOuter.Position = tip
    cursorInner.Position = tip
    cursorOuter.Visible = true
    cursorInner.Visible = true
    local sample = sampleUnderCursor(tip)
    local inv = invertColor(sample)
    cursorOuter.Color = inv
    cursorInner.Color = Color3.new(
        math.clamp(sample.R * 0.35 + inv.R * 0.65, 0, 1),
        math.clamp(sample.G * 0.35 + inv.G * 0.65, 0, 1),
        math.clamp(sample.B * 0.35 + inv.B * 0.65, 0, 1)
    )
end)

local mouse_box = _mkDraw("Square")
mouse_box.Visible = false
mouse_box.ZIndex = 999
mouse_box.Color = Color3.fromRGB(255, 182, 193)
mouse_box.Thickness = 2
mouse_box.Size = Vector2.new(20, 20)
mouse_box.Filled = false

local fov_circle = _mkDraw("Circle")
fov_circle.Thickness = 1.5
fov_circle.NumSides = 100
fov_circle.Radius = 130
fov_circle.Filled = false
fov_circle.Visible = false
fov_circle.ZIndex = 999
fov_circle.Transparency = 0.9
fov_circle.Color = RING_IDLE_COLOR

local ExpectedArguments = {
    FindPartOnRayWithIgnoreList = { ArgCountRequired = 3, Args = { "Instance", "Ray", "table", "boolean", "boolean" } },
    FindPartOnRayWithWhitelist = { ArgCountRequired = 3, Args = { "Instance", "Ray", "table", "boolean" } },
    FindPartOnRay = { ArgCountRequired = 2, Args = { "Instance", "Ray", "Instance", "boolean", "boolean" } },
    Raycast = { ArgCountRequired = 3, Args = { "Instance", "Vector3", "Vector3", "RaycastParams" } },
}

-- ===================== HITCHANCE FIX =====================
-- Prior implementation rolled a flat random with no distance/spread input.
-- Fixed: probability is derived from the user's HitChance slider (base),
-- then degraded by distance-to-target and the weapon's SpreadRadius so that
-- close shots with tight spread stay near the slider value while far/spread
-- shots degrade naturally. Calculation is capped to the slider value so the
-- user can still hard-limit hit rate from the UI.

local function CalculateChance()
    -- Base probability from slider (0-100 → 0.0-1.0)
    local basePct = math.clamp(SilentAimSettings.HitChance, 0, 100) / 100

    -- If no target, use base directly
    if not currentTarget or not currentTarget.Parent then
        return math.random() <= basePct
    end

    -- Distance: camera origin → target part (world space, correct coordinate)
    local origin = Camera.CFrame.Position
    local targetPos = currentTarget.Position
    local dist = (targetPos - origin).Magnitude

    -- Weapon spread: read from the equipped tool's SpreadRadius attribute
    local spreadRadius = 0
    local char = LocalPlayer.Character
    if char then
        for _, child in ipairs(char:GetChildren()) do
            if child:IsA("Tool") then
                local sr = child:GetAttribute("SpreadRadius")
                if typeof(sr) == "number" then
                    spreadRadius = sr
                end
                break
            end
        end
    end

    -- Distance penalty: accuracy falls off past ~200 studs.
    -- At 0 studs penalty = 0; at 500 studs penalty ≈ 1.0 (completely misses).
    local distancePenalty = math.clamp(dist / 500, 0, 1)

    -- Spread penalty: SpreadRadius of 0 → no penalty; 1.0 (radians) → full penalty.
    -- Most weapons have SpreadRadius in the 0–0.3 range; cap the effect there.
    local spreadPenalty = math.clamp(spreadRadius / 0.3, 0, 1)

    -- Combined accuracy modifier: average of the two penalties, then applied
    -- to the base chance (penalty reduces effective probability).
    local accuracyMod = 1 - ((distancePenalty * 0.5 + spreadPenalty * 0.5) * 0.6)

    local effectivePct = math.clamp(basePct * accuracyMod, 0, basePct)
    return math.random() <= effectivePct
end

local function getPositionOnScreen(Vector)
    local Vec3, OnScreen = WorldToScreen(Camera, Vector)
    if Vec3.Z < 0 then return Vector2.new(), false end
    return Vector2.new(Vec3.X, Vec3.Y), OnScreen
end

local function ValidateArguments(Args, RayMethod)
    local n = 0
    if #Args < RayMethod.ArgCountRequired then return false end
    for Pos, Argument in next, Args do
        if typeof(Argument) == RayMethod.Args[Pos] then n = n + 1 end
    end
    return n >= RayMethod.ArgCountRequired
end

local function getDirection(Origin, Position) return (Position - Origin).Unit * 1000 end
local function getCenter()
    local vp = Camera.ViewportSize
    return Vector2.new(vp.X / 2, vp.Y / 2)
end
local function getCursorPos()
    if IS_MOBILE then local vp = Camera.ViewportSize return Vector2.new(vp.X / 2, vp.Y / 2) end
    return GetMouseLocation(UserInputService)
end
local function getAimOrigin()
    if SilentAimSettings.FOVCenter then return getCenter() end
    return getCursorPos()
end

local function IsPlayerVisible(Player)
    local PlayerCharacter = Player.Character
    local LocalPlayerCharacter = LocalPlayer.Character
    if not (PlayerCharacter and LocalPlayerCharacter) then return false end
    local PlayerRoot = FindFirstChild(PlayerCharacter, SilentAimSettings.TargetPart) or FindFirstChild(PlayerCharacter, "HumanoidRootPart")
    if not PlayerRoot then return false end
    local CastPoints = {PlayerRoot.Position, LocalPlayerCharacter, PlayerCharacter}
    local IgnoreList = {LocalPlayerCharacter, PlayerCharacter}
    return #GetPartsObscuringTarget(Camera, CastPoints, IgnoreList) == 0
end

local function HasForcefield(Player)
    local char = Player.Character
    if not char then return false end
    return char:FindFirstChildOfClass("ForceField") ~= nil
end

local function matchesTargetingMode(Player)
    local mode = SilentAimSettings.TargetingMode
    if mode == "Manual" then return true end
    if Player.Team then
        local teamName = Player.Team.Name
        if teamName == "Guards" or teamName == "Criminals" then return true end
        if teamName == "Inmates" then
            local char = Player.Character
            if not char then return false end
            if mode == "Hostile" then return char:GetAttribute("Hostile") == true
            elseif mode == "Trespassing" then return char:GetAttribute("Trespassing") == true end
        end
    end
    return mode == "Manual"
end

local function getTeamColor(player)
    local ok, color = pcall(function()
        if player.Team and player.Team.TeamColor then return player.Team.TeamColor.Color end
        local char = player.Character
        if char then
            local bc = char:FindFirstChildOfClass("BodyColors")
            if bc then return bc.HeadColor3 end
        end
        return Color3.fromRGB(255, 182, 193)
    end)
    if ok and color then return color end
    return Color3.fromRGB(255, 182, 193)
end

local function matchesTeam(Player)
    if not Player.Team then return true end
    local n = Player.Team.Name
    if n == "Guards" and not SilentAimSettings.TargetCop then return false end
    if n == "Inmates" and not SilentAimSettings.TargetInmate then return false end
    if n == "Criminals" and not SilentAimSettings.TargetCriminal then return false end
    return true
end

-- currentTarget is referenced by CalculateChance above, declared here
currentTarget = nil
local function getClosestPlayer()
    if not SilentAimSettings.TargetPart then return end
    local Closest, DistanceToMouse
    local origin = getAimOrigin()
    for _, Player in next, GetPlayers(Players) do
        if Player == LocalPlayer then continue end
        if isWhitelisted(Player) then continue end
        if SilentAimSettings.TeamCheck and Player.Team == LocalPlayer.Team then continue end
        if not matchesTeam(Player) then continue end
        if SilentAimSettings.ForcefieldCheck and HasForcefield(Player) then continue end
        if not matchesTargetingMode(Player) then continue end
        local Character = Player.Character
        if not Character then continue end
        if SilentAimSettings.VisibleCheck and not IsPlayerVisible(Player) then continue end
        local HumanoidRootPart = FindFirstChild(Character, "HumanoidRootPart")
        local Humanoid = FindFirstChild(Character, "Humanoid")
        if not HumanoidRootPart or not Humanoid or Humanoid.Health <= 0 then continue end
        local ScreenPosition, OnScreen = getPositionOnScreen(HumanoidRootPart.Position)
        if not OnScreen then continue end
        local Distance = (origin - ScreenPosition).Magnitude
        if Distance <= (DistanceToMouse or SilentAimSettings.FOVRadius or 2000) then
            local targetPartName = SilentAimSettings.TargetPart
            local partInstance
            if targetPartName == "Random" then
                partInstance = Character[ValidTargetParts[math.random(1, #ValidTargetParts)]]
            else
                partInstance = Character[targetPartName]
            end
            Closest = partInstance
            DistanceToMouse = Distance
        end
    end
    return Closest
end

task.spawn(function()
    while task.wait(0.1) do
        if SilentAimSettings.Enabled then currentTarget = getClosestPlayer() else currentTarget = nil end
    end
end)

-- ===================== NOTIFY =====================
local Library = nil
local function notify(text, color)
    pcall(function()
        if Library and Library.Notify then
            Library:Notify({ Title = "SPENT HUB", Description = tostring(text), Time = 3 })
        end
    end)
    print("[SPENT HUB]", text)
end

-- ===================== SHUFFLE RELOAD =====================
-- PC only. No toggle. Triggered by user-configured hotkey.
-- Iterates all eligible guns in backpack + character, equips each, triggers reload, 0.1s interval.

local gunEligibleNames = {"M9", "Revolver", "Remington 870", "MP5", "M4A1", "M700", "AK-47", "FAL", "Taser"}

local shuffleReloadActive = false

local function doShuffleReload()
    if IS_MOBILE then return end
    if shuffleReloadActive then return end
    shuffleReloadActive = true

    task.spawn(function()
        local char = LocalPlayer.Character
        local humanoid = char and char:FindFirstChildOfClass("Humanoid")
        if not char or not humanoid or humanoid.Health <= 0 then
            shuffleReloadActive = false
            return
        end

        -- Collect all eligible guns from backpack and character
        local guns = {}
        local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
        if backpack then
            for _, tool in ipairs(backpack:GetChildren()) do
                if tool:IsA("Tool") and table.find(gunEligibleNames, tool.Name) then
                    table.insert(guns, tool)
                end
            end
        end
        -- Also check character (currently equipped tool)
        for _, tool in ipairs(char:GetChildren()) do
            if tool:IsA("Tool") and table.find(gunEligibleNames, tool.Name) then
                table.insert(guns, tool)
            end
        end

        for _, tool in ipairs(guns) do
            -- Re-verify character is alive each iteration
            local h = char:FindFirstChildOfClass("Humanoid")
            if not h or h.Health <= 0 then break end

            -- Equip the weapon
            pcall(function() h:EquipTool(tool) end)
            task.wait(0.1)

            -- Trigger reload by activating the tool (standard reload signal in Prison Life)
            pcall(function()
                local currentAmmo = tool:GetAttribute("Local_CurrentAmmo") or tool:GetAttribute("CurrentAmmo")
                if typeof(currentAmmo) == "number" and currentAmmo <= 0 then
                    -- already empty; just activate to reload
                    tool:Activate()
                else
                    -- Force reload by temporarily zeroing ammo then activating
                    -- Use SetAttribute so the server-side module picks it up
                    local prevAmmo = currentAmmo
                    if currentAmmo then
                        tool:SetAttribute("Local_CurrentAmmo", 0)
                    end
                    tool:Activate()
                    if prevAmmo then
                        -- Restore after a brief moment so we don't desync permanently
                        task.delay(0.05, function()
                            pcall(function() tool:SetAttribute("Local_CurrentAmmo", prevAmmo) end)
                        end)
                    end
                end
            end)

            task.wait(0.1)
        end

        shuffleReloadActive = false
    end)
end

-- ===================== ANTI-INVISIBLE =====================
local AntiInvisibleThreads, AntiInvisibleWhitelist = {}, {
    ["rbxassetid://507766388"] = true, ["rbxassetid://507766666"] = true,
    ["rbxassetid://507770239"] = true, ["rbxassetid://507770453"] = true,
    ["rbxassetid://507771019"] = true, ["rbxassetid://507771955"] = true,
    ["rbxassetid://507776043"] = true, ["rbxassetid://507776720"] = true,
    ["rbxassetid://507777268"] = true, ["rbxassetid://507777451"] = true,
}
pcall(function()
    for _, a in ipairs(ReplicatedStorage:GetDescendants()) do
        if a:IsA("Animation") then AntiInvisibleWhitelist[a.AnimationId] = true end
    end
end)
local function watchAnim(track)
    local id = track.Animation and track.Animation.AnimationId
    if not id or AntiInvisibleWhitelist[id] then return end
    if AntiInvisibleThreads[track] then task.cancel(AntiInvisibleThreads[track]) end
    AntiInvisibleThreads[track] = task.spawn(function()
        repeat track:AdjustWeight(0, 0) task.wait()
        until not (track.IsPlaying and SilentAimSettings.AntiInvisibleEnabled)
        AntiInvisibleThreads[track] = nil
    end)
end
local function hookCharAnims(character)
    local hum = character:WaitForChild("Humanoid", 5)
    if not hum then return end
    local anim = hum:FindFirstChildOfClass("Animator") or hum:WaitForChild("Animator", 5)
    if not anim then return end
    anim.AnimationPlayed:Connect(function(track)
        if SilentAimSettings.AntiInvisibleEnabled then watchAnim(track) end
    end)
end
local function hookPlrAnims(plr)
    if plr == LocalPlayer then return end
    if plr.Character then task.spawn(hookCharAnims, plr.Character) end
    plr.CharacterAdded:Connect(function(c) task.spawn(hookCharAnims, c) end)
end
for _, p in ipairs(Players:GetPlayers()) do hookPlrAnims(p) end
Players.PlayerAdded:Connect(hookPlrAnims)

-- ===================== KORBLOX / HEADLESS =====================
local KorbloxMeshId = "rbxassetid://101851696"
local KorbloxTextureId = "rbxassetid://101851254"
local function applyKorblox(character)
    local rightLeg = character:FindFirstChild("Right Leg") or character:FindFirstChild("RightUpperLeg")
    if not rightLeg then return end
    for _, v in ipairs(rightLeg:GetChildren()) do
        if v:IsA("SpecialMesh") or v:IsA("CharacterMesh") then v:Destroy() end
    end
    local mesh = Instance.new("SpecialMesh")
    mesh.MeshType = Enum.MeshType.FileMesh
    mesh.MeshId = KorbloxMeshId
    mesh.TextureId = KorbloxTextureId
    mesh.Scale = Vector3.new(1, 1, 1)
    mesh.Parent = rightLeg
end

local HeadlessMeshId = "rbxassetid://1095708"
local function applyHeadless(character)
    local head = character:FindFirstChild("Head")
    if not head then return end
    head.Transparency = 1
    head.CanCollide = false
    local face = head:FindFirstChildOfClass("Decal")
    if face then face:Destroy() end
    for _, v in ipairs(head:GetChildren()) do
        if v:IsA("SpecialMesh") or v:IsA("CharacterMesh") then v:Destroy() end
    end
    local mesh = Instance.new("SpecialMesh")
    mesh.MeshType = Enum.MeshType.FileMesh
    mesh.MeshId = HeadlessMeshId
    mesh.Scale = Vector3.new(0.001, 0.001, 0.001)
    mesh.Parent = head
end

LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(1)
    if SilentAimSettings.HeadlessEnabled then applyHeadless(char) end
    if SilentAimSettings.KorbloxEnabled then applyKorblox(char) end
end)

-- ===================== HOTKEY SYSTEM =====================
-- Blank by default; toggle name -> KeyCode name string
SilentAimSettings.Hotkeys = SilentAimSettings.Hotkeys or {}
local hotkeyActions = {}
local function registerHotkeyAction(id, fn)
    hotkeyActions[id] = fn
end

UserInputService.InputBegan:Connect(function(input, processed)
    if processed or input.UserInputType ~= Enum.UserInputType.Keyboard then return end
    local name = input.KeyCode.Name
    for id, keyName in pairs(SilentAimSettings.Hotkeys) do
        if keyName and keyName ~= "" and keyName ~= "None" and keyName == name then
            local fn = hotkeyActions[id]
            if fn then pcall(fn) end
        end
    end
end)

-- Register Shuffle Reload action (triggered via hotkey only, no toggle)
registerHotkeyAction("ShuffleReload", function()
    if not IS_MOBILE then doShuffleReload() end
end)

getgenv().SilentAimSettings = SilentAimSettings

-- ===================== SPENT HUB UI =====================
local HUB_ICON_ASSET_ID = 99267227598729

local function computeWindowSize()
    local cam = workspace.CurrentCamera
    local vp = (cam and cam.ViewportSize) or Vector2.new(1280, 720)
    local mobile = (UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled) or vp.X < 700
    local maxW = math.floor(vp.X * (mobile and 0.96 or 0.72))
    local maxH = math.floor(vp.Y * (mobile and 0.82 or 0.78))
    local prefW = mobile and 520 or 720
    local prefH = mobile and 420 or 620
    return math.clamp(prefW, 360, math.max(360, maxW)), math.clamp(prefH, 320, math.max(320, maxH)), mobile
end

local function loadUI()
    local repo = "https://raw.githubusercontent.com/majeskooooo/Obsidian/main/"
    local ok, Lib = pcall(function()
        return loadstring(game:HttpGet(repo .. "Library.lua"))()
    end)
    if not ok or not Lib then
        warn("[SPENT HUB] UI library load failed")
        return nil
    end
    Library = Lib
    getgenv().Library = Library
    pcall(function() loadstring(game:HttpGet(repo .. "addons/ThemeManager.lua"))() end)
    pcall(function() loadstring(game:HttpGet(repo .. "addons/SaveManager.lua"))() end)

    Library.Scheme.AccentColor = Color3.fromRGB(255, 182, 193)
    Library.Scheme.BackgroundColor = Color3.fromRGB(10, 13, 18)
    Library.Scheme.MainColor = Color3.fromRGB(18, 22, 30)
    Library.Scheme.OutlineColor = Color3.fromRGB(28, 34, 44)

    local winW, winH = computeWindowSize()
    local Window = Library:CreateWindow({
        Title = "SPENT HUB",
        Footer = "SPENT HUB",
        FooterLeft = "V1",
        FooterRight = "made by spent",
        Icon = HUB_ICON_ASSET_ID,
        NotifySide = "Right",
        ShowCustomCursor = false,
        Size = UDim2.fromOffset(winW, winH),
        Center = true,
        Resizable = true,
        SidebarCompacted = true,
        ShowMobileButtons = true,
        CornerRadius = 10,
        Font = Enum.Font.Gotham,
        ToggleKeybind = Enum.KeyCode.RightShift,
    })

    task.defer(function()
        pcall(function()
            local sg = Library.ScreenGui
            if not sg then return end
            for _, d in ipairs(sg:GetDescendants()) do
                if not d:IsA("TextLabel") then continue end
                local txt = d.Text
                if txt == "SPENT HUB" or txt == "SPENT HUB " then
                    d.Font = Enum.Font.GothamBold
                    d.Text = "SPENT HUB"
                elseif txt == "V1" then
                    d.Font = Enum.Font.GothamMedium
                elseif txt == "made by spent" then
                    d.Font = Enum.Font.Gotham
                end
            end
        end)
    end)

    if workspace.CurrentCamera then
        workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
            task.defer(function()
                local c = Library.WindowContainer
                if c and c:IsA("GuiObject") then
                    local mw = math.floor(workspace.CurrentCamera.ViewportSize.X * 0.96)
                    local mh = math.floor(workspace.CurrentCamera.ViewportSize.Y * 0.82)
                    if c.AbsoluteSize.X > mw or c.AbsoluteSize.Y > mh then
                        pcall(function() c.Size = UDim2.fromOffset(math.min(c.AbsoluteSize.X, mw), math.min(c.AbsoluteSize.Y, mh)) end)
                    end
                end
            end)
        end)
    end

    -- plain toggle
    local function addToggle(group, idx, text, default, onChange)
        return group:AddToggle(idx, {
            Text = text,
            Default = default == true,
            Callback = function(v) onChange(v == true) end,
        })
    end

    -- toggle with hotkey picker
    local function addToggleHK(group, idx, text, default, onChange, hotkeyId)
        local tog = addToggle(group, idx, text, default, onChange)
        if tog and tog.AddKeyPicker and hotkeyId then
            SilentAimSettings.Hotkeys[hotkeyId] = SilentAimSettings.Hotkeys[hotkeyId] or "None"
            tog:AddKeyPicker(idx .. "_HK", {
                Text = "Key",
                Default = "None",
                Mode = "Toggle",
                SyncToggleState = false,
                ChangedCallback = function(key)
                    local name = typeof(key) == "EnumItem" and key.Name or tostring(key or "None")
                    if name == "" or name == "nil" then name = "None" end
                    SilentAimSettings.Hotkeys[hotkeyId] = name
                end,
            })
            registerHotkeyAction(hotkeyId, function()
                local t = Library and Library.Toggles and Library.Toggles[idx]
                if t and t.SetValue then
                    t:SetValue(not t.Value)
                end
            end)
        end
        return tog
    end

    -- Keybind-only picker (no toggle, for actions like Shuffle Reload)
    local function addKeybindAction(group, labelText, hotkeyId)
        group:AddLabel(labelText)
        -- Use a dummy toggle that is immediately hidden, or a KeyPicker standalone if library supports it
        -- Obsidian supports standalone KeyPicker via a toggle's AddKeyPicker; we wire one on a minimal toggle
        local dummy = group:AddToggle(hotkeyId .. "_DummyTog", {
            Text = " ",
            Default = false,
            Callback = function() end,
        })
        SilentAimSettings.Hotkeys[hotkeyId] = SilentAimSettings.Hotkeys[hotkeyId] or "None"
        if dummy and dummy.AddKeyPicker then
            dummy:AddKeyPicker(hotkeyId .. "_HK", {
                Text = "Bind Key",
                Default = "None",
                Mode = "Always",
                SyncToggleState = false,
                ChangedCallback = function(key)
                    local name = typeof(key) == "EnumItem" and key.Name or tostring(key or "None")
                    if name == "" or name == "nil" then name = "None" end
                    SilentAimSettings.Hotkeys[hotkeyId] = name
                end,
            })
        end
    end

    local function listHas(list, name)
        if typeof(list) ~= "table" then return false end
        for _, v in ipairs(list) do if v == name then return true end end
        return false
    end
    local function listAdd(list, name)
        if not listHas(list, name) then table.insert(list, name) end
    end
    local function listRemove(list, name)
        for i = #list, 1, -1 do if list[i] == name then table.remove(list, i) end end
    end
    local function addMultiList(group, prefix, items, listRef)
        group:AddLabel("— scroll list —")
        for i, name in ipairs(items) do
            local idx = prefix .. "_" .. i
            addToggle(group, idx, name, listHas(listRef, name), function(v)
                if v then listAdd(listRef, name) else listRemove(listRef, name) end
            end)
        end
    end
    local function addExclusiveList(group, prefix, items, getValue, setValue)
        group:AddLabel("— scroll list (one at a time) —")
        local ids = {}
        local lock = false
        for i, name in ipairs(items) do
            local idx = prefix .. "_" .. i
            ids[name] = idx
            addToggle(group, idx, name, getValue() == name, function(v)
                if lock then return end
                if v then
                    lock = true
                    setValue(name)
                    for otherName, otherIdx in pairs(ids) do
                        if otherName ~= name then
                            local t = Library.Toggles and Library.Toggles[otherIdx]
                            if t and t.SetValue then
                                pcall(function() t:SetValue(false) end)
                            end
                        end
                    end
                    lock = false
                else
                    if getValue() == name then
                        lock = true
                        local t = Library.Toggles and Library.Toggles[idx]
                        if t and t.SetValue then
                            pcall(function() t:SetValue(true) end)
                        end
                        lock = false
                    end
                end
            end)
        end
    end

    local Tabs = {
        Info = Window:AddTab("Info", "info"),
        Main = Window:AddTab("Main", "crosshair"),
        Player = Window:AddTab("Player", "user"),
        Visuals = Window:AddTab("Visuals", "eye"),
        World = Window:AddTab("World", "globe"),
        Settings = Window:AddTab("Settings", "settings"),
    }
    local Toggles = Library.Toggles

    -- INFO PAGE
    local scriptStartTime = tick()
    local function getGreeting()
        local hour = tonumber(os.date("%H"))
        if hour < 5 then return "Still up?"
        elseif hour < 12 then return "Good Morning"
        elseif hour < 17 then return "Good Afternoon"
        elseif hour < 21 then return "Good Evening"
        else return "Good Night" end
    end
    local function formatUptime(seconds)
        seconds = math.max(0, math.floor(seconds))
        local h = math.floor(seconds / 3600)
        local m = math.floor((seconds % 3600) / 60)
        local s = seconds % 60
        if h > 0 then return string.format("%dh %02dm %02ds", h, m, s) end
        return string.format("%02dm %02ds", m, s)
    end
    local function deviceName()
        if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then return "Mobile" end
        if UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled then return "Console" end
        return "PC"
    end
    local function executorName()
        local n = "Unknown"
        pcall(function()
            if identifyexecutor then n = tostring(select(1, identifyexecutor())) end
        end)
        return n
    end

    task.defer(function()
        local parent = nil
        pcall(function()
            if Tabs.Info and Tabs.Info.Sides and Tabs.Info.Sides[1] then
                parent = Tabs.Info.Sides[1].Parent
            end
        end)
        if not parent then
            pcall(function()
                local sg = Library.ScreenGui
                if not sg then return end
                for _, d in ipairs(sg:GetDescendants()) do
                    if d:IsA("Frame") and (d.Name == "Info" or d.Name:lower():find("content")) then
                        parent = d
                        break
                    end
                end
            end)
        end
        if not parent then parent = Library.ScreenGui end
        if not parent then return end

        pcall(function()
            for _, name in ipairs({ "SpentInfoDash", "SpentProfileCard" }) do
                local old = parent:FindFirstChild(name, true)
                if old then old:Destroy() end
            end
            if Library.ScreenGui then
                for _, d in ipairs(Library.ScreenGui:GetDescendants()) do
                    if d.Name == "SpentProfileCard" or d.Name == "SpentInfoDash" then
                        d:Destroy()
                    end
                end
            end
        end)
        pcall(function()
            if Tabs.Info and Tabs.Info.Sides then
                for _, side in pairs(Tabs.Info.Sides) do
                    if typeof(side) == "Instance" then
                        side.Visible = false
                    elseif type(side) == "table" and side.Holder then
                        pcall(function() side.Holder.Visible = false end)
                    elseif type(side) == "table" and side.Frame then
                        pcall(function() side.Frame.Visible = false end)
                    end
                end
            end
        end)

        local ACC = Library.Scheme.AccentColor or Color3.fromRGB(255, 182, 193)
        local BG = Library.Scheme.BackgroundColor or Color3.fromRGB(10, 13, 18)
        local MAIN = Library.Scheme.MainColor or Color3.fromRGB(18, 22, 30)

        local dash = Instance.new("ScrollingFrame")
        dash.Name = "SpentInfoDash"
        dash.BackgroundTransparency = 1
        dash.BorderSizePixel = 0
        dash.Size = UDim2.new(1, -8, 1, -8)
        dash.Position = UDim2.fromOffset(4, 4)
        dash.ScrollBarThickness = 3
        dash.ScrollBarImageColor3 = ACC
        dash.CanvasSize = UDim2.fromOffset(0, 560)
        dash.ZIndex = 200
        dash.Parent = parent

        local lay = Instance.new("UIListLayout")
        lay.Padding = UDim.new(0, 10)
        lay.SortOrder = Enum.SortOrder.LayoutOrder
        lay.Parent = dash
        local pad = Instance.new("UIPadding")
        pad.PaddingTop = UDim.new(0, 4)
        pad.PaddingLeft = UDim.new(0, 4)
        pad.PaddingRight = UDim.new(0, 4)
        pad.PaddingBottom = UDim.new(0, 12)
        pad.Parent = dash

        local function card(height, order)
            local f = Instance.new("Frame")
            f.BackgroundColor3 = MAIN
            f.BorderSizePixel = 0
            f.Size = UDim2.new(1, 0, 0, height)
            f.LayoutOrder = order
            f.ZIndex = 41
            f.Parent = dash
            local c = Instance.new("UICorner")
            c.CornerRadius = UDim.new(0, 12)
            c.Parent = f
            local s = Instance.new("UIStroke")
            s.Color = Color3.fromRGB(40, 44, 56)
            s.Thickness = 1
            s.Transparency = 0.25
            s.Parent = f
            return f
        end

        local function label(parent, props)
            local t = Instance.new("TextLabel")
            t.BackgroundTransparency = 1
            t.BorderSizePixel = 0
            t.Font = props.font or Enum.Font.Gotham
            t.TextSize = props.size or 13
            t.TextColor3 = props.color or Color3.fromRGB(220, 220, 230)
            t.TextXAlignment = props.align or Enum.TextXAlignment.Left
            t.TextYAlignment = props.valign or Enum.TextYAlignment.Center
            t.Text = props.text or ""
            t.Position = props.pos or UDim2.fromOffset(0, 0)
            t.Size = props.sizeU or UDim2.new(1, 0, 0, 18)
            t.ZIndex = (props.z or 42)
            t.TextTruncate = Enum.TextTruncate.AtEnd
            t.Parent = parent
            return t
        end

        local hero = card(128, 1)
        local bar = Instance.new("Frame")
        bar.BorderSizePixel = 0
        bar.Size = UDim2.new(1, 0, 0, 3)
        bar.Position = UDim2.fromOffset(0, 0)
        bar.BackgroundColor3 = ACC
        bar.ZIndex = 42
        bar.Parent = hero
        local barGrad = Instance.new("UIGradient")
        barGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, ACC),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
        })
        barGrad.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(1, 0.65),
        })
        barGrad.Parent = bar

        local head = Instance.new("ImageLabel")
        head.Name = "Headshot"
        head.BackgroundColor3 = Color3.fromRGB(22, 24, 32)
        head.Size = UDim2.fromOffset(88, 88)
        head.Position = UDim2.fromOffset(16, 20)
        head.BorderSizePixel = 0
        head.Image = ""
        head.ZIndex = 43
        head.Parent = hero
        local hc = Instance.new("UICorner")
        hc.CornerRadius = UDim.new(1, 0)
        hc.Parent = head
        local hs = Instance.new("UIStroke")
        hs.Color = ACC
        hs.Thickness = 2
        hs.Transparency = 0.2
        hs.Parent = head
        local dot = Instance.new("Frame")
        dot.Size = UDim2.fromOffset(14, 14)
        dot.Position = UDim2.new(1, -16, 1, -16)
        dot.BackgroundColor3 = Color3.fromRGB(80, 220, 120)
        dot.BorderSizePixel = 0
        dot.ZIndex = 44
        dot.Parent = head
        local dc = Instance.new("UICorner")
        dc.CornerRadius = UDim.new(1, 0)
        dc.Parent = dot

        label(hero, {
            text = getGreeting(), size = 12, color = ACC, font = Enum.Font.GothamMedium,
            pos = UDim2.fromOffset(120, 22), sizeU = UDim2.new(1, -140, 0, 16), z = 43,
        })
        label(hero, {
            text = LocalPlayer.DisplayName or LocalPlayer.Name, size = 20,
            color = Color3.fromRGB(245, 245, 250), font = Enum.Font.GothamBold,
            pos = UDim2.fromOffset(120, 40), sizeU = UDim2.new(1, -140, 0, 24), z = 43,
        })
        label(hero, {
            text = "@" .. LocalPlayer.Name .. "  ·  " .. tostring(LocalPlayer.UserId),
            size = 13, color = Color3.fromRGB(150, 154, 170),
            pos = UDim2.fromOffset(120, 66), sizeU = UDim2.new(1, -140, 0, 18), z = 43,
        })
        label(hero, {
            text = "SPENT HUB  ·  made by spent", size = 12, color = ACC, font = Enum.Font.GothamMedium,
            pos = UDim2.fromOffset(120, 90), sizeU = UDim2.new(1, -140, 0, 18), z = 43,
        })

        task.spawn(function()
            local ok, content = pcall(function()
                return Players:GetUserThumbnailAsync(
                    LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)
            end)
            if ok and content and content ~= "" then
                head.Image = content
            else
                pcall(function()
                    head.Image = "rbxthumb://type=AvatarHeadShot&id=" .. LocalPlayer.UserId .. "&w=420&h=420"
                end)
            end
        end)

        local stats = card(92, 2)
        local function statCell(xScale, title, valueName)
            local cell = Instance.new("Frame")
            cell.BackgroundColor3 = Color3.fromRGB(14, 16, 22)
            cell.BorderSizePixel = 0
            cell.Size = UDim2.new(0.32, 0, 1, -20)
            cell.Position = UDim2.new(xScale, 6, 0, 10)
            cell.ZIndex = 42
            cell.Parent = stats
            local cc = Instance.new("UICorner")
            cc.CornerRadius = UDim.new(0, 10)
            cc.Parent = cell
            label(cell, {
                text = title, size = 11, color = Color3.fromRGB(130, 134, 150), font = Enum.Font.GothamMedium,
                pos = UDim2.fromOffset(10, 10), sizeU = UDim2.new(1, -16, 0, 14), z = 43,
            })
            local val = label(cell, {
                text = "—", size = 16, color = Color3.fromRGB(240, 240, 248), font = Enum.Font.GothamBold,
                pos = UDim2.fromOffset(10, 32), sizeU = UDim2.new(1, -16, 0, 28), z = 43,
            })
            val.Name = valueName
            return val
        end
        local uptimeVal = statCell(0, "UPTIME", "UptimeVal")
        local pingVal = statCell(0.33, "PING", "PingVal")
        local timeVal = statCell(0.66, "LOCAL TIME", "TimeVal")

        local session = card(170, 3)
        label(session, { text = "SESSION", size = 11, color = ACC, font = Enum.Font.GothamBold,
            pos = UDim2.fromOffset(16, 12), sizeU = UDim2.new(1, -32, 0, 14), z = 43 })
        local sessionLines = {
            { "Device", deviceName() },
            { "Executor", executorName() },
            { "PlaceId", tostring(game.PlaceId) },
            { "JobId", (tostring(game.JobId or ""):sub(1, 22)) },
            { "Region", "…" },
        }
        local sessionLabels = {}
        for i, row in ipairs(sessionLines) do
            local y = 32 + (i - 1) * 24
            label(session, { text = row[1], size = 12, color = Color3.fromRGB(120, 124, 140),
                pos = UDim2.fromOffset(16, y), sizeU = UDim2.new(0.35, 0, 0, 18), z = 43 })
            local v = label(session, { text = row[2], size = 12, color = Color3.fromRGB(230, 230, 240),
                font = Enum.Font.GothamMedium, pos = UDim2.fromOffset(120, y), sizeU = UDim2.new(1, -136, 0, 18), z = 43 })
            sessionLabels[row[1]] = v
        end
        task.spawn(function()
            local ok, region = pcall(function()
                return game:GetService("LocalizationService"):GetCountryRegionForPlayerAsync(LocalPlayer)
            end)
            if sessionLabels.Region then
                sessionLabels.Region.Text = tostring(ok and region or "—")
            end
        end)

        local controls = card(120, 4)
        label(controls, { text = "CONTROLS", size = 11, color = ACC, font = Enum.Font.GothamBold,
            pos = UDim2.fromOffset(16, 12), sizeU = UDim2.new(1, -32, 0, 14), z = 43 })
        local controlRows = {
            { "RightShift", "Toggle menu" },
            { "End", "Unload hub" },
            { "Toggle keys", "Blank until you bind" },
            { "Shuffle Reload", "Bind in Main → Reload tab" },
        }
        for i, row in ipairs(controlRows) do
            local y = 32 + (i - 1) * 20
            label(controls, { text = row[1], size = 12, color = Color3.fromRGB(230, 230, 240),
                font = Enum.Font.GothamMedium, pos = UDim2.fromOffset(16, y), sizeU = UDim2.new(0.4, 0, 0, 16), z = 43 })
            label(controls, { text = row[2], size = 12, color = Color3.fromRGB(130, 134, 150),
                pos = UDim2.fromOffset(140, y), sizeU = UDim2.new(1, -156, 0, 16), z = 43 })
        end

        local about = card(88, 5)
        label(about, { text = "ABOUT", size = 11, color = ACC, font = Enum.Font.GothamBold,
            pos = UDim2.fromOffset(16, 12), sizeU = UDim2.new(1, -32, 0, 14), z = 43 })
        label(about, {
            text = "Silent aim, ESP, and visuals run on Spent logic.\nUI shell is Obsidian. Brand is SPENT HUB only.",
            size = 12, color = Color3.fromRGB(160, 164, 180),
            pos = UDim2.fromOffset(16, 34), sizeU = UDim2.new(1, -32, 0, 42), z = 43,
            valign = Enum.TextYAlignment.Top,
        }).TextWrapped = true

        task.spawn(function()
            while dash.Parent do
                local okStats, statsPing = pcall(function()
                    return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValueString()
                end)
                pcall(function()
                    uptimeVal.Text = formatUptime(tick() - scriptStartTime)
                    timeVal.Text = os.date("%H:%M:%S")
                    if okStats and statsPing then
                        pingVal.Text = tostring(statsPing)
                    else
                        local p = LocalPlayer:GetNetworkPing()
                        pingVal.Text = string.format("%.0f ms", (p or 0) * 1000)
                    end
                end)
                task.wait(0.5)
            end
        end)

        pcall(function()
            if not Tabs.Info then return end
            for _, side in pairs(Tabs.Info.Sides or {}) do
                local inst = side
                if type(side) == "table" then
                    inst = side.Holder or side.Frame or side.Container or side.Root
                end
                if typeof(inst) == "Instance" then
                    inst.Visible = false
                    for _, ch in ipairs(inst:GetDescendants()) do
                        if ch:IsA("GuiObject") then ch.Visible = false end
                    end
                end
            end
        end)
    end)

    -- MAIN: silent aim core
    local aim = Tabs.Main:AddLeftGroupbox("Silent Aim")
    addToggleHK(aim, "SA_Enabled", "Silent Aim", SilentAimSettings.Enabled, function(v)
        SilentAimSettings.Enabled = v
        notify("Silent Aim " .. (v and "on" or "off"))
    end, "SilentAim")
    aim:AddDropdown("SA_Part", {
        Text = "Target Part",
        Values = { "Head", "HumanoidRootPart", "Random" },
        Default = SilentAimSettings.TargetPart,
        Callback = function(v) if typeof(v) == "string" then SilentAimSettings.TargetPart = v end end,
    })
    aim:AddDropdown("SA_Method", {
        Text = "Method",
        Values = { "Raycast", "FindPartOnRay", "FindPartOnRayWithWhitelist", "FindPartOnRayWithIgnoreList", "Mouse.Hit/Target" },
        Default = SilentAimSettings.SilentAimMethod,
        Callback = function(v) if typeof(v) == "string" then SilentAimSettings.SilentAimMethod = v end end,
    })
    aim:AddDropdown("SA_TargetMode", {
        Text = "Target Mode",
        Values = { "Manual", "Hostile", "Trespassing" },
        Default = SilentAimSettings.TargetingMode or "Manual",
        Callback = function(v) if typeof(v) == "string" then SilentAimSettings.TargetingMode = v end end,
    })
    aim:AddSlider("SA_Hit", {
        Text = "Hit Chance", Default = SilentAimSettings.HitChance, Min = 0, Max = 100, Rounding = 0,
        Callback = function(v) SilentAimSettings.HitChance = v end,
    })
    addToggle(aim, "SA_FF", "Forcefield Check", SilentAimSettings.ForcefieldCheck, function(v) SilentAimSettings.ForcefieldCheck = v end)

    local filters = Tabs.Main:AddRightGroupbox("Filters / FOV")
    addToggle(filters, "SA_Team", "Team Check", SilentAimSettings.TeamCheck, function(v) SilentAimSettings.TeamCheck = v end)
    addToggle(filters, "SA_Vis", "Visible Check", SilentAimSettings.VisibleCheck, function(v) SilentAimSettings.VisibleCheck = v end)
    addToggle(filters, "SA_Cop", "Target Cop", SilentAimSettings.TargetCop, function(v) SilentAimSettings.TargetCop = v end)
    addToggle(filters, "SA_Inm", "Target Inmate", SilentAimSettings.TargetInmate, function(v) SilentAimSettings.TargetInmate = v end)
    addToggle(filters, "SA_Cri", "Target Criminal", SilentAimSettings.TargetCriminal, function(v) SilentAimSettings.TargetCriminal = v end)
    addToggle(filters, "FOV_On", "FOV Circle", SilentAimSettings.FOVVisible, function(v) SilentAimSettings.FOVVisible = v end)
    addToggle(filters, "FOV_Ctr", "Center FOV", SilentAimSettings.FOVCenter, function(v) SilentAimSettings.FOVCenter = v end)
    filters:AddSlider("FOV_Sz", {
        Text = "FOV Radius", Default = SilentAimSettings.FOVRadius, Min = 0, Max = 400, Rounding = 0,
        Callback = function(v) SilentAimSettings.FOVRadius = v end,
    })

    -- MAIN: Shuffle Reload (keybind only, no toggle)
    local reloadGrp = Tabs.Main:AddLeftGroupbox("Shuffle Reload")
    reloadGrp:AddLabel("PC only · press bound key to reload all guns")
    addKeybindAction(reloadGrp, "Hotkey (bind below)", "ShuffleReload")

    -- Fast Switch
    local fs = Tabs.Main:AddRightGroupbox("Fast Switch")

    if typeof(SilentAimSettings.FastSwitchEnabled) == "nil" then
        SilentAimSettings.FastSwitchEnabled = false
        SilentAimSettings.FastSwitchDelay = 0.05
        SilentAimSettings.FastSwitchList = { "M9", "Revolver", "Remington 870", "MP5", "M4A1", "M700", "AK-47" }
    end

    local fastSwitchConnection = nil
    local function stopFastSwitch()
        if fastSwitchConnection then pcall(function() task.cancel(fastSwitchConnection) end) fastSwitchConnection = nil end
    end
    local function startFastSwitch()
        stopFastSwitch()
        fastSwitchConnection = task.spawn(function()
            while SilentAimSettings.FastSwitchEnabled do
                local char = LocalPlayer.Character
                local humanoid = char and char:FindFirstChildOfClass("Humanoid")
                if not char or not humanoid or humanoid.Health <= 0 then task.wait(0.1) continue end
                local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
                if not backpack then task.wait(0.1) continue end
                local list = SilentAimSettings.FastSwitchList
                if not list or #list == 0 then task.wait(0.1) continue end
                for _, weaponName in ipairs(list) do
                    if not SilentAimSettings.FastSwitchEnabled then break end
                    local tool = backpack:FindFirstChild(weaponName) or char:FindFirstChild(weaponName)
                    if tool and tool:IsA("Tool") then
                        local h = humanoid
                        local t = tool
                        task.spawn(function() pcall(function() h:EquipTool(t) end) end)
                    end
                    task.wait(SilentAimSettings.FastSwitchDelay)
                end
            end
        end)
    end

    addToggleHK(fs, "FS_On", "Fast Switch", SilentAimSettings.FastSwitchEnabled, function(v)
        SilentAimSettings.FastSwitchEnabled = v
        if v then startFastSwitch() else stopFastSwitch() end
    end, "FastSwitch")
    fs:AddSlider("FS_Delay", {
        Text = "Switch Speed x100",
        Default = math.floor((SilentAimSettings.FastSwitchDelay or 0.05) * 100),
        Min = 1, Max = 50, Rounding = 0,
        Callback = function(v) SilentAimSettings.FastSwitchDelay = v / 100 end,
    })
    fs:AddLabel("Guns to Cycle")
    if typeof(SilentAimSettings.FastSwitchList) ~= "table" then
        SilentAimSettings.FastSwitchList = { "M9", "Revolver", "Remington 870", "MP5", "M4A1", "M700", "AK-47" }
    end
    addMultiList(fs, "FS_Gun", { "M9", "Revolver", "Remington 870", "MP5", "M4A1", "M700", "AK-47" }, SilentAimSettings.FastSwitchList)

    -- PLAYER
    local pl = Tabs.Player:AddLeftGroupbox("Character")
    addToggle(pl, "PL_Kor", "Korblox", SilentAimSettings.KorbloxEnabled or false, function(v)
        SilentAimSettings.KorbloxEnabled = v
        local c = LocalPlayer.Character
        if v and c then applyKorblox(c) end
    end)
    addToggle(pl, "PL_Head", "Headless", SilentAimSettings.HeadlessEnabled or false, function(v)
        SilentAimSettings.HeadlessEnabled = v
        local c = LocalPlayer.Character
        if v and c then applyHeadless(c) end
    end)
    addToggle(pl, "PL_AntiInv", "Anti-Invisible", SilentAimSettings.AntiInvisibleEnabled or false, function(v)
        SilentAimSettings.AntiInvisibleEnabled = v
    end)

    -- VISUALS
    local esp = Tabs.Visuals:AddLeftGroupbox("ESP")
    addToggleHK(esp, "ESP_On", "Enable ESP", SilentAimSettings.ESP_Enabled, function(v) SilentAimSettings.ESP_Enabled = v end, "ESP")
    addToggle(esp, "ESP_Team", "Team Colors", SilentAimSettings.ESP_Team, function(v) SilentAimSettings.ESP_Team = v end)
    addToggle(esp, "ESP_HL", "Highlight", SilentAimSettings.ESP_Highlight, function(v) SilentAimSettings.ESP_Highlight = v end)
    addToggle(esp, "ESP_Name", "Names", SilentAimSettings.ESP_Name, function(v) SilentAimSettings.ESP_Name = v end)
    addToggle(esp, "ESP_HP", "Health Bar", SilentAimSettings.ESP_Health, function(v) SilentAimSettings.ESP_Health = v end)
    addToggle(esp, "ESP_Tr", "Trace Line", SilentAimSettings.ESP_Trace, function(v) SilentAimSettings.ESP_Trace = v end)
    esp:AddSlider("ESP_Dist", {
        Text = "Max Distance", Default = SilentAimSettings.ESP_MaxDistance, Min = 100, Max = 3000, Rounding = 0,
        Callback = function(v) SilentAimSettings.ESP_MaxDistance = v end,
    })

    -- WORLD
    local Lighting = game:GetService("Lighting")
    local world = Tabs.World:AddLeftGroupbox("Environment")
    addToggle(world, "NoFog", "Remove Fog", SilentAimSettings.RemoveFog or false, function(v)
        SilentAimSettings.RemoveFog = v
        if v then Lighting.FogEnd = 1e5 Lighting.FogStart = 1e5 end
    end)

    local Skyboxes = {
        None = nil,
        Nebula = {
            SkyboxBk = "rbxassetid://159454299", SkyboxDn = "rbxassetid://159454296",
            SkyboxFt = "rbxassetid://159454293", SkyboxLf = "rbxassetid://159454286",
            SkyboxRt = "rbxassetid://159454300", SkyboxUp = "rbxassetid://159454288",
        },
    }
    local currentSky = nil
    local function applySkybox()
        if currentSky then pcall(function() currentSky:Destroy() end) currentSky = nil end
        if not SilentAimSettings.CustomSkybox then return end
        local data = Skyboxes[SilentAimSettings.SkyboxName]
        if not data then return end
        local sky = Instance.new("Sky")
        for k, v in pairs(data) do sky[k] = v end
        sky.Parent = Lighting
        currentSky = sky
    end

    addToggle(world, "SkyOn", "Custom Skybox", SilentAimSettings.CustomSkybox or false, function(v)
        SilentAimSettings.CustomSkybox = v; applySkybox()
    end)
    world:AddDropdown("SkyN", {
        Text = "Skybox",
        Values = { "None", "Nebula" },
        Default = SilentAimSettings.SkyboxName or "None",
        Callback = function(v) if typeof(v) == "string" then SilentAimSettings.SkyboxName = v; applySkybox() end end,
    })
    local gradObj = nil
    local function applyWorldGradient()
        if gradObj then pcall(function() gradObj:Destroy() end) gradObj = nil end
        if not SilentAimSettings.WorldGradient then return end
        local cc = Instance.new("ColorCorrectionEffect")
        cc.TintColor = Color3.fromRGB(255, 200, 220)
        cc.Saturation = 0.1
        cc.Parent = Lighting
        gradObj = cc
    end
    addToggle(world, "Grad", "World Gradient", SilentAimSettings.WorldGradient or false, function(v)
        SilentAimSettings.WorldGradient = v; applyWorldGradient()
    end)

    -- Fog removal loop
    task.spawn(function()
        while task.wait(1) do
            if SilentAimSettings.RemoveFog then
                Lighting.FogEnd = 1e5
                Lighting.FogStart = 1e5
            end
        end
    end)

    -- SETTINGS: unload only (accent color removed per spec)
    local menu = Tabs.Settings:AddLeftGroupbox("Menu")
    menu:AddLabel("Menu toggle: RightShift")
    menu:AddLabel("Hotkeys start blank — set on each toggle")
    menu:AddButton({
        Text = "Unload",
        Func = function()
            UserInputService.MouseIconEnabled = originalMouseIconEnabled
            pcall(function() if cursorOuter then cursorOuter:Remove() end end)
            pcall(function() if cursorInner then cursorInner:Remove() end end)
            if cursorConnection then cursorConnection:Disconnect() end
            pcall(function() fov_circle:Remove() end)
            pcall(function() mouse_box:Remove() end)
            stopFastSwitch()
            for _, p in ipairs(Players:GetPlayers()) do removeESPData(p) end
            pcall(function() Library:Unload() end)
            print("SPENT HUB unloaded.")
        end,
    })

    Library:Notify({ Title = "SPENT HUB", Description = "made by spent · loaded", Time = 4 })
    return Library
end

Library = loadUI()

-- ===================== ESP =====================
local espData = {}
local ESP_LOGIC_INTERVAL = 0.05

local function createESPData()
    local d = {}
    d.name = Drawing.new("Text")
    d.name.Visible = false
    d.name.Font = 2
    d.name.Center = true
    d.name.Outline = true
    d.name.ZIndex = 10
    d.hpbarbg = Drawing.new("Square")
    d.hpbarbg.Visible = false
    d.hpbarbg.Filled = true
    d.hpbarbg.Thickness = 0
    d.hpbarbg.ZIndex = 10
    d.hpbar = Drawing.new("Square")
    d.hpbar.Visible = false
    d.hpbar.Filled = true
    d.hpbar.Thickness = 0
    d.hpbar.ZIndex = 11
    d.trace = Drawing.new("Line")
    d.trace.Visible = false
    d.trace.ZIndex = 9
    d.trace.Thickness = 1
    d.hl = Instance.new("Highlight")
    d.hl.FillColor = SilentAimSettings.ESP_HighlightColor
    d.hl.OutlineColor = SilentAimSettings.ESP_HighlightColor
    d.hl.FillTransparency = 0.55
    d.hl.OutlineTransparency = 0
    d.hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    d.hl.Enabled = false
    return d
end

local function hideESPData(d)
    if not d then return end
    d.name.Visible = false
    d.hpbar.Visible = false
    d.hpbarbg.Visible = false
    d.trace.Visible = false
    if d.hl then d.hl.Enabled = false end
end

local function removeESPData(plr)
    local d = espData[plr]
    if not d then return end
    pcall(function() d.name:Remove() end)
    pcall(function() d.hpbar:Remove() end)
    pcall(function() d.hpbarbg:Remove() end)
    pcall(function() d.trace:Remove() end)
    pcall(function() d.hl:Destroy() end)
    espData[plr] = nil
end

local espLastLogic = 0
local espCache = {}

local function updateESPLogic()
    if not SilentAimSettings.ESP_Enabled then
        for _, d in pairs(espData) do hideESPData(d) end
        return
    end

    local myC = LocalPlayer.Character
    local myR = myC and myC:FindFirstChild("HumanoidRootPart")
    local camPos = myR and myR.Position or Camera.CFrame.Position
    local maxDist = SilentAimSettings.ESP_MaxDistance
    local teamColors = SilentAimSettings.ESP_Team
    local myTeam = LocalPlayer.Team
    local vp = Camera.ViewportSize

    table.clear(espCache)
    for _, p in ipairs(Players:GetPlayers()) do
        if p == LocalPlayer then continue end
        local c = p.Character
        local h = c and c:FindFirstChildOfClass("Humanoid")
        local r = c and c:FindFirstChild("HumanoidRootPart")
        if c and h and r and h.Health > 0 then
            espCache[p] = {c = c, h = h, r = r, head = c:FindFirstChild("Head")}
        end
    end

    for p, info in pairs(espCache) do
        local c, h, r, head = info.c, info.h, info.r, info.head
        local d = espData[p]
        if not d then d = createESPData() espData[p] = d end

        if teamColors and p.Team and p.Team == myTeam then
            hideESPData(d)
            continue
        end

        local dist = (r.Position - camPos).Magnitude
        if dist > maxDist then
            hideESPData(d)
            continue
        end

        local headPos = head and head.Position or (r.Position + Vector3.new(0, 2.5, 0))
        local feetPos = r.Position - Vector3.new(0, 2.8, 0)
        local hVec3 = Camera:WorldToViewportPoint(headPos)
        local fVec3 = Camera:WorldToViewportPoint(feetPos)

        if hVec3.Z <= 0 and fVec3.Z <= 0 then
            hideESPData(d)
            continue
        end

        local hs = Vector2.new(hVec3.X, hVec3.Y)
        local fs = Vector2.new(fVec3.X, fVec3.Y)
        local refX = hVec3.Z > 0 and hs.X or fs.X
        local refY = hVec3.Z > 0 and hs.Y or fs.Y

        if refX < -200 or refX > vp.X + 200 or refY < -200 or refY > vp.Y + 200 then
            hideESPData(d)
            continue
        end

        local bh = math.clamp(math.abs(hs.Y - fs.Y), 12, 400)
        local topY = math.min(hs.Y, fs.Y)
        local botY = topY + bh
        local midX = hs.X

        if SilentAimSettings.ESP_Highlight then
            local isTarget = (currentTarget and currentTarget.Parent == c)
            local color
            if isTarget then
                color = TARGET_LOCK_COLOR
            else
                color = teamColors and getTeamColor(p) or SilentAimSettings.ESP_HighlightColor
            end
            if d.hl.Adornee ~= c then d.hl.Adornee = c end
            if d.hl.Parent ~= c then d.hl.Parent = c end
            d.hl.FillColor = color
            d.hl.OutlineColor = color
            d.hl.Enabled = true
        else
            d.hl.Enabled = false
        end

        if SilentAimSettings.ESP_Name then
            d.name.Visible = true
            d.name.Text = string.format("%s [%d]", p.Name, math.floor(dist))
            d.name.Color = SilentAimSettings.ESP_NameColor
            d.name.Size = math.clamp(13 - dist / 120, 8, 14)
            d.name.Position = Vector2.new(midX, topY - 16)
        else
            d.name.Visible = false
        end

        if SilentAimSettings.ESP_Health then
            local pct = math.clamp(h.Health / math.max(h.MaxHealth, 1), 0, 1)
            local bwd = math.max(3, math.min(6, bh * 0.06))
            local bx = midX - (bh * 0.275) - bwd - 4
            d.hpbarbg.Visible = true
            d.hpbarbg.Position = Vector2.new(bx, topY)
            d.hpbarbg.Size = Vector2.new(bwd, bh)
            d.hpbarbg.Color = Color3.fromRGB(20, 20, 20)
            local fillH = bh * pct
            d.hpbar.Visible = true
            d.hpbar.Position = Vector2.new(bx, botY - fillH)
            d.hpbar.Size = Vector2.new(bwd, fillH)
            local r2 = math.floor(255 * (1 - pct))
            local g2 = math.floor(255 * pct)
            d.hpbar.Color = Color3.fromRGB(r2, g2, 40)
        else
            d.hpbar.Visible = false
            d.hpbarbg.Visible = false
        end

        if SilentAimSettings.ESP_Trace then
            d.trace.Visible = true
            d.trace.From = Vector2.new(vp.X / 2, vp.Y)
            d.trace.To = Vector2.new(midX, botY)
            d.trace.Color = teamColors and getTeamColor(p) or SilentAimSettings.ESP_TraceColor
        else
            d.trace.Visible = false
        end
    end

    for plr, _ in pairs(espData) do
        if not plr.Parent or not espCache[plr] then
            removeESPData(plr)
        end
    end
end

Players.PlayerRemoving:Connect(function(plr)
    task.wait(0.1)
    removeESPData(plr)
end)

UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        pcall(function() if Library and Library.Toggle then Library:Toggle() end end)
    end
    if input.KeyCode == Enum.KeyCode.End then
        UserInputService.MouseIconEnabled = originalMouseIconEnabled
        pcall(function() if cursorOuter then cursorOuter:Remove() end end)
        pcall(function() if cursorInner then cursorInner:Remove() end end)
        if cursorConnection then cursorConnection:Disconnect() end
        pcall(function() if Library and Library.Unload then Library:Unload() end end)
        pcall(function() fov_circle:Remove() end)
        pcall(function() mouse_box:Remove() end)
        for _, p in ipairs(Players:GetPlayers()) do removeESPData(p) end
        print("SPENT HUB unloaded.")
    end
end)

task.spawn(function()
    RenderStepped:Connect(function()
        if SilentAimSettings.ShowSilentAimTarget and SilentAimSettings.Enabled then
            if currentTarget and currentTarget.Parent then
                local Root = currentTarget.Parent and currentTarget.Parent.PrimaryPart or currentTarget
                local vp2, on = WorldToViewportPoint(Camera, Root.Position)
                mouse_box.Visible = on
                mouse_box.Position = Vector2.new(vp2.X, vp2.Y)
            else
                mouse_box.Visible = false
                mouse_box.Position = Vector2.new()
            end
        else
            mouse_box.Visible = false
        end

        if SilentAimSettings.FOVVisible then
            fov_circle.Visible = true
            fov_circle.Radius = SilentAimSettings.FOVRadius
            fov_circle.Position = SilentAimSettings.FOVCenter and getCenter() or getCursorPos()
            fov_circle.Color = (currentTarget and currentTarget.Parent) and TARGET_LOCK_COLOR or RING_IDLE_COLOR
        else
            fov_circle.Visible = false
        end

        local now = tick()
        if now - espLastLogic >= ESP_LOGIC_INTERVAL then
            espLastLogic = now
            pcall(updateESPLogic)
        end
    end)
end)

-- ===================== __NAMECALL HOOK =====================
-- Single unified hook: handles PreserveSounds (spec-compliant) + Silent Aim.
-- No duplicate hooks.

local AutoShootRaycastInProgress = false  -- kept for silent aim guard

local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(...)
    local Method = getnamecallmethod()
    local Args = {...}
    local self = Args[1]

    -- ---- PRESERVE SOUNDS (spec-compliant implementation) ----
    if Method == "Play" and not checkcaller() then
        local ok, isSoundClass = pcall(function() return self.ClassName == "Sound" end)
        if ok and isSoundClass then
            local tool = self.Parent and self.Parent.Parent
            local localChar = LocalPlayer.Character
            if localChar
                and tool
                and tool.Parent == localChar
                and tool.ClassName == "Tool"
                and tool:GetAttribute("ToolType") == "Gun"
            then
                local soundClone = self:Clone()
                soundClone.Parent = Camera
                soundClone.Playing = true
                task.delay(5, soundClone.Destroy, soundClone)
                return
            end
        end
    end

    -- ---- SILENT AIM ----
    local chance = CalculateChance()
    if SilentAimSettings.Enabled and self == workspace and not checkcaller() and chance == true and not AutoShootRaycastInProgress then
        if Method == "FindPartOnRayWithIgnoreList" and SilentAimSettings.SilentAimMethod == Method then
            if ValidateArguments(Args, ExpectedArguments.FindPartOnRayWithIgnoreList) then
                local r = Args[2]
                local hit = currentTarget
                if hit and hit.Parent then
                    Args[2] = Ray.new(r.Origin, getDirection(r.Origin, hit.Position))
                    return oldNamecall(unpack(Args))
                end
            end
        elseif Method == "FindPartOnRayWithWhitelist" and SilentAimSettings.SilentAimMethod == Method then
            if ValidateArguments(Args, ExpectedArguments.FindPartOnRayWithWhitelist) then
                local r = Args[2]
                local hit = currentTarget
                if hit and hit.Parent then
                    Args[2] = Ray.new(r.Origin, getDirection(r.Origin, hit.Position))
                    return oldNamecall(unpack(Args))
                end
            end
        elseif (Method == "FindPartOnRay" or Method == "findPartOnRay") and SilentAimSettings.SilentAimMethod:lower() == Method:lower() then
            if ValidateArguments(Args, ExpectedArguments.FindPartOnRay) then
                local r = Args[2]
                local hit = currentTarget
                if hit and hit.Parent then
                    Args[2] = Ray.new(r.Origin, getDirection(r.Origin, hit.Position))
                    return oldNamecall(unpack(Args))
                end
            end
        elseif Method == "Raycast" and SilentAimSettings.SilentAimMethod == Method then
            if ValidateArguments(Args, ExpectedArguments.Raycast) then
                local o = Args[2]
                local hit = currentTarget
                if hit and hit.Parent then
                    Args[3] = getDirection(o, hit.Position)
                    return oldNamecall(unpack(Args))
                end
            end
        end
    end

    return oldNamecall(...)
end))

-- ===================== __INDEX HOOK =====================
local oldIndex = nil
oldIndex = hookmetamethod(game, "__index", newcclosure(function(self, i)
    if self == Mouse and not checkcaller() and SilentAimSettings.Enabled and SilentAimSettings.SilentAimMethod == "Mouse.Hit/Target" and currentTarget and currentTarget.Parent then
        local hit = currentTarget
        if i == "Target" or i == "target" then
            return hit
        elseif i == "Hit" or i == "hit" then
            if SilentAimSettings.MouseHitPrediction then
                return hit.CFrame + (hit.Velocity * PredictionAmount)
            end
            return hit.CFrame
        elseif i == "X" or i == "x" then
            return self.X
        elseif i == "Y" or i == "y" then
            return self.Y
        elseif i == "UnitRay" then
            return Ray.new(self.Origin, (self.Hit - self.Origin).Unit)
        end
    end
    return oldIndex(self, i)
end))

print("SPENT HUB loaded · made by spent")
