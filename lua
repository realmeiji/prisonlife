if not game:IsLoaded() then game.Loaded:Wait() end
if not syn or not protectgui then getgenv().protectgui = function() end end

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

local startupGui = Instance.new("ScreenGui")
startupGui.Name = "NoctyraHubStartup"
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
startupStroke.Color = Color3.fromRGB(93, 110, 182)
startupStroke.Thickness = 1.5
startupStroke.Transparency = 0.4

local startupTitle = Instance.new("TextLabel", startupFrame)
startupTitle.Size = UDim2.new(1, -20, 0, 26)
startupTitle.Position = UDim2.new(0, 14, 0, 6)
startupTitle.BackgroundTransparency = 1
startupTitle.Text = "Starting Noctyra Hub..."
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
startupFill.BackgroundColor3 = Color3.fromRGB(93, 110, 182)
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
    SilentAimRange = 500, -- world studs max (Precision-style); 0 = unlimited
    ShowSilentAimTarget = false, MouseHitPrediction = false, MouseHitPredictionAmount = 0.165,
    HitChance = 100,
    Smoothing = 0, -- 0..1 Precision-style; 0 = instant lock
    TargetCop = true, TargetInmate = true, TargetCriminal = true,
    ForcefieldCheck = true, FriendCheck = true, TargetingMode = "Manual",
    ESP_Enabled = false, ESP_Team = false, ESP_Highlight = true, ESP_Name = true,
    ESP_Health = true, ESP_Trace = false, ESP_MaxDistance = 1500,
    ESP_HighlightColor = Color3.fromRGB(255, 182, 193),
    ESP_NameColor = Color3.fromRGB(255, 255, 255),
    ESP_HPColor = Color3.fromRGB(80, 255, 100),
    ESP_TraceColor = Color3.fromRGB(255, 255, 255),
    AutoshootEnabled = false,
    SpeedValue = 16, JumpPowerValue = 50,
    KorbloxEnabled = false, HeadlessEnabled = false,
    AntiInvisibleEnabled = false,
    FastSwitchEnabled = false, FastSwitchDelay = 0.05,
    FastSwitchList = {"M9", "Revolver", "Remington 870", "MP5", "M4A1", "M700", "AK-47", "FAL"},
    FastSwitchHotkey = Enum.KeyCode.H, NoclipPunchEnabled = false,
    RemoveFog = false,
    CustomSkybox = false,
    SkyboxName = "None",
    WorldGradient = false,
    -- blank hotkeys (user binds in UI); nil/None = unbound
    Hotkeys = {},
    -- Macros (Lua approximations of ORB-style helpers — not OS macros)
    MacroSprintMode = "Off", -- Off | Toggle | Always
    MacroSprintActive = false,
    MacroSpinEnabled = false,
    MacroSpinSpeed = 20, -- deg/sec scale
    MacroSmartCrouch = false,
    MacroAutoComboDelay = 0.08,
    MacroAutoComboShotgun = "Remington 870",
    MacroAutoComboRifle = "M4A1",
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
    ACCENT = Color3.fromRGB(93, 110, 182), ACCENT_LIGHT = Color3.fromRGB(130, 145, 210),
    ACCENT_DARK = Color3.fromRGB(70, 85, 150),
    BG_MAIN = Color3.fromRGB(12, 12, 16), BG_PANEL = Color3.fromRGB(18, 18, 24),
    BG_OPT = Color3.fromRGB(28, 28, 36), BG_HOVER = Color3.fromRGB(38, 38, 48),
    BG_ACTIVE = Color3.fromRGB(48, 48, 60),
    BORDER = Color3.fromRGB(50, 50, 65), BORDER_STRONG = Color3.fromRGB(70, 70, 90),
    TEXT = Color3.fromRGB(235, 235, 245), TEXT_DIM = Color3.fromRGB(150, 150, 160),
    TEXT_STRONG = Color3.fromRGB(255, 255, 255), TEXT_MUTED = Color3.fromRGB(120, 120, 130),
    GRADIENT_1 = Color3.fromRGB(93, 110, 182), GRADIENT_2 = Color3.fromRGB(70, 85, 150),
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
-- Precision Hub target parts
local RandomPartNames = {"Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg", "HumanoidRootPart"}
local CurrentRandomPart = "HumanoidRootPart"
local ValidTargetParts = RandomPartNames

task.spawn(function()
    while true do
        if SilentAimSettings.TargetPart == "Random" then
            CurrentRandomPart = RandomPartNames[math.random(1, #RandomPartNames)]
        end
        task.wait(0.5)
    end
end)

local function getEffectiveTargetPart()
    if SilentAimSettings.TargetPart == "Random" then
        return CurrentRandomPart
    end
    return SilentAimSettings.TargetPart
end

-- MUST be declared before getRedirectedDirection (Lua upvalue order)
local currentTarget = nil
-- Precision exponential smoothing aim point (nil when no target)
local smoothedTargetPosition = nil
local MAX_SMOOTH_TIME = 1.5 -- same as Precision Hub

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

-- 6x6 tip ring — permanent white (no invert / under-cursor sample)
local CURSOR_WHITE = Color3.fromRGB(255, 255, 255)
local cursorOuter = _mkDraw("Circle")
cursorOuter.Radius = 3.5
cursorOuter.Thickness = 1.5
cursorOuter.NumSides = 24
cursorOuter.Filled = false
cursorOuter.ZIndex = 100
cursorOuter.Visible = not IS_MOBILE
cursorOuter.Transparency = 1
cursorOuter.Color = CURSOR_WHITE

local cursorInner = _mkDraw("Circle")
cursorInner.Radius = 3 -- ~6x6 footprint
cursorInner.Thickness = 1
cursorInner.NumSides = 24
cursorInner.Filled = false
cursorInner.ZIndex = 101
cursorInner.Visible = not IS_MOBILE
cursorInner.Transparency = 1
cursorInner.Color = CURSOR_WHITE

local CURSOR_TIP_OFFSET = Vector2.new(0, 0)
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
    cursorOuter.Color = CURSOR_WHITE
    cursorInner.Color = CURSOR_WHITE
    cursorOuter.Visible = true
    cursorInner.Visible = true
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

local function CalculateChance(Percentage)
    Percentage = math.floor(Percentage)
    local chance = math.floor(Random.new().NextNumber(Random.new(), 0, 1) * 100) / 100
    return chance <= Percentage / 100
end

-- Screen positions for FOV must match Drawing + GetMouseLocation (absolute pixels).
-- WorldToViewportPoint is viewport-local; add GuiInset so FOV circle and detection share one space.
local function getPositionOnScreen(Vector)
    local Vec3, OnScreen = WorldToViewportPoint(Camera, Vector)
    if not OnScreen or Vec3.Z <= 0 then
        return Vector2.new(), false
    end
    local inset = GuiService:GetGuiInset()
    return Vector2.new(Vec3.X + inset.X, Vec3.Y + inset.Y), true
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

-- Precision Hub hitchance + spread, connected to Spent silent aim redirect
-- CalculateChance is Precision; redirect always aims currentTarget with part-size spread
local function getSpreadDirection(Origin, OriginalDirection, HitPart)
    if typeof(HitPart) ~= "Instance" or not HitPart.Parent then
        if typeof(OriginalDirection) == "Vector3" then
            return OriginalDirection
        end
        return getDirection(Origin, Origin + Vector3.new(0, 0, -1))
    end

    local OriginalDistance = 1000
    if typeof(OriginalDirection) == "Vector3" and OriginalDirection.Magnitude > 0 then
        OriginalDistance = OriginalDirection.Magnitude
    else
        local toHit = (HitPart.Position - Origin).Magnitude
        if toHit > 0 then OriginalDistance = toHit end
    end

    local PartSize = HitPart.Size
    local SpreadX = (math.random() - 0.5) * (PartSize.X + 2) * 0.2
    local SpreadY = (math.random() - 0.5) * (PartSize.Y + 2) * 0.2
    local SpreadZ = (math.random() - 0.5) * (PartSize.Z + 2) * 0.2

    local RandomOffset = Vector3.new(SpreadX, SpreadY, SpreadZ)
    if RandomOffset.Magnitude == 0 then
        RandomOffset = Vector3.new(0.1, 0.1, 0.1)
    end

    -- Precision: aim at smoothed point when available, else live part position
    local BasePosition = smoothedTargetPosition or HitPart.Position
    local TargetPosition = BasePosition + RandomOffset
    local NewDirection = TargetPosition - Origin
    local NewDistance = NewDirection.Magnitude

    if NewDistance == 0 then
        if typeof(OriginalDirection) == "Vector3" and OriginalDirection.Magnitude > 0 then
            return OriginalDirection
        end
        return getDirection(Origin, HitPart.Position)
    end

    return NewDirection.Unit * math.max(OriginalDistance, NewDistance)
end

local function getRedirectedDirection(Origin, OriginalDirection)
    local hit = currentTarget
    if hit and hit.Parent then
        return getSpreadDirection(Origin, OriginalDirection, hit)
    end
    return nil
end
local function getCenter()
    -- absolute screen center (viewport center + topbar inset) so it lines up with Drawing FOV
    local vp = Camera.ViewportSize
    local inset = GuiService:GetGuiInset()
    return Vector2.new(inset.X + vp.X / 2, inset.Y + vp.Y / 2)
end
local function getCursorPos()
    if IS_MOBILE then
        return getCenter()
    end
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

local function getClosestPlayer()
    if not SilentAimSettings.TargetPart then return end
    local Closest = nil
    local shortest = math.huge
    local origin = getAimOrigin()
    local fov = SilentAimSettings.FOVRadius or 2000
    local maxRange = tonumber(SilentAimSettings.SilentAimRange) or 0
    local localRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    for _, Player in next, GetPlayers(Players) do
        if Player == LocalPlayer then continue end
        if isWhitelisted(Player) then continue end
        if SilentAimSettings.FriendCheck then
            local okFriend, isFriend = pcall(function()
                return LocalPlayer:IsFriendsWith(Player.UserId)
            end)
            if okFriend and isFriend then continue end
        end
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
        -- Precision: world-range gate (studs). 0 / nil = unlimited
        if maxRange > 0 and localRoot then
            local worldDist = (HumanoidRootPart.Position - localRoot.Position).Magnitude
            if worldDist > maxRange then continue end
        end
        -- Precision: resolve effective part name (Random rotates on its own timer)
        local partInstance = FindFirstChild(Character, getEffectiveTargetPart()) or HumanoidRootPart
        if not partInstance then continue end
        local ScreenPosition, OnScreen = getPositionOnScreen(partInstance.Position)
        if not OnScreen then continue end
        -- pixel distance from aim origin (cursor or center) to part — must be inside FOV radius
        local Distance = (Vector2.new(ScreenPosition.X, ScreenPosition.Y) - origin).Magnitude
        if Distance <= fov and Distance < shortest then
            Closest = partInstance
            shortest = Distance
        end
    end
    return Closest
end

task.spawn(function()
    -- ~every frame via Heartbeat; FOV edge must update with mouse, not lag 100ms behind
    RunService.Heartbeat:Connect(function()
        if SilentAimSettings.Enabled then
            currentTarget = getClosestPlayer()
        else
            currentTarget = nil
        end
    end)
end)

local shootRemote = nil
local AutoShootGunTracers = nil
pcall(function()
    local gunRemotes = ReplicatedStorage:WaitForChild("GunRemotes", 5)
    if gunRemotes then shootRemote = gunRemotes:WaitForChild("ShootEvent", 5) end
end)
pcall(function()
    local sharedModules = ReplicatedStorage:WaitForChild("SharedModules", 5)
    local tracersModule = sharedModules and sharedModules:WaitForChild("GunTracers", 5)
    if tracersModule then AutoShootGunTracers = require(tracersModule) end
end)

local function getEquippedWeapon()
    local char = LocalPlayer.Character
    if not char then return nil end
    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("Tool") then return child end
    end
    return nil
end

local autoShootParams = RaycastParams.new()
autoShootParams.FilterType = Enum.RaycastFilterType.Exclude
autoShootParams.CollisionGroup = "ClientBullet"

local lastAutoShotByWeapon = {}
local AutoShootRaycastInProgress = false
local gunModNames = {"AK-47", "Remington 870", "M9", "M700", "M4A1", "FAL", "MP5", "Revolver", "Taser"}

local function getSmoothedTargetPosition()
    -- used by autoshoot; prefer smoothed aim point (Precision)
    if smoothedTargetPosition then
        return smoothedTargetPosition
    end
    if currentTarget and currentTarget.Parent then
        return currentTarget.Position
    end
    return nil
end

-- Precision Hub exponential smoothing — runs every frame
-- tau = Smoothing * 1.5; alpha = 1 - exp(-dt/tau); Smoothing 0 = snap
RunService.RenderStepped:Connect(function(deltaTime)
    if SilentAimSettings.Enabled and currentTarget and currentTarget.Parent then
        local goal = currentTarget.Position
        if not smoothedTargetPosition then
            smoothedTargetPosition = goal
        else
            local smooth = tonumber(SilentAimSettings.Smoothing) or 0
            if smooth <= 0 then
                smoothedTargetPosition = goal
            else
                local tau = smooth * MAX_SMOOTH_TIME
                local alpha = 1
                if tau > 0.0001 then
                    alpha = 1 - math.exp(-deltaTime / tau)
                end
                smoothedTargetPosition = smoothedTargetPosition:Lerp(goal, alpha)
            end
        end
    else
        smoothedTargetPosition = nil
    end
end)

local function getRedirectedDirectionForAutoShoot(Origin)
    local pos = getSmoothedTargetPosition()
    if not pos then return nil end
    local OriginalDistance = (pos - Origin).Magnitude
    if OriginalDistance == 0 then OriginalDistance = 1000 end
    local PartSize = currentTarget.Size
    local SpreadX = (math.random() - 0.5) * (PartSize.X + 2) * 0.2
    local SpreadY = (math.random() - 0.5) * (PartSize.Y + 2) * 0.2
    local SpreadZ = (math.random() - 0.5) * (PartSize.Z + 2) * 0.2
    local TargetPosition = pos + Vector3.new(SpreadX, SpreadY, SpreadZ)
    local NewDirection = (TargetPosition - Origin)
    local NewDistance = NewDirection.Magnitude
    if NewDistance == 0 then return nil end
    return NewDirection.Unit * math.max(OriginalDistance, NewDistance)
end

local function updateAmmoLabel(weapon, currentAmmo)
    local ok, gunFrame = pcall(function()
        return LocalPlayer.PlayerGui:WaitForChild("Home", 3)
            :WaitForChild("hud", 3)
            :WaitForChild("BottomRightFrame", 3)
            :WaitForChild("GunFrame", 3)
    end)
    if not ok or not gunFrame then return end
    local bulletsLabel = gunFrame:FindFirstChild("BulletsLabel")
    if not bulletsLabel then return end
    local behavior = weapon:GetAttribute("Behavior")
    if behavior == "Sniper" then
        local stored = weapon:GetAttribute("StoredAmmo") or 0
        bulletsLabel.Text = currentAmmo .. " | " .. stored
    else
        local maxAmmo = weapon:GetAttribute("MaxAmmo") or currentAmmo
        bulletsLabel.Text = currentAmmo .. "/" .. maxAmmo
    end
end

local function castPelletRayAutoShoot(weapon, origin, aimPoint, spreadRadius)
    local roll = math.random()
    local behavior = weapon:GetAttribute("Behavior")
    if behavior == "Sniper" or behavior == "Shotgun" then roll = math.sqrt(roll) end
    local range = weapon:GetAttribute("Range") or 1000
    local lookCFrame = CFrame.new(origin, aimPoint)
    local rollAngle = 360 - 720 * math.random()
    local direction = (lookCFrame * CFrame.Angles(0, 0, math.rad(rollAngle)) * CFrame.Angles(0, roll * spreadRadius, 0)).LookVector * range
    AutoShootRaycastInProgress = true
    local result = workspace:Raycast(origin, direction, autoShootParams)
    AutoShootRaycastInProgress = false
    local hitInstance = result and result.Instance or nil
    local hitPosition = result and result.Position or (origin + direction)
    return hitInstance, hitPosition
end

local function performAutoShot(weapon)
    if not weapon or not shootRemote then return end
    if not currentTarget or not currentTarget.Parent then return end
    local behavior = weapon:GetAttribute("Behavior")
    local reloadSession = weapon:GetAttribute("Local_ReloadSession") or 0
    local currentAmmo = weapon:GetAttribute("Local_CurrentAmmo") or 0
    if reloadSession ~= 0 then return end
    if currentAmmo <= 0 then return end
    local char = LocalPlayer.Character
    local head = char and char:FindFirstChild("Head")
    if not head then return end
    local origin = head.Position
    autoShootParams.FilterDescendantsInstances = { char }
    local aimPoint = currentTarget.Position
    local redirected = getRedirectedDirectionForAutoShoot(origin)
    if redirected then aimPoint = origin + redirected end
    local projectileCount = weapon:GetAttribute("ProjectileCount") or 1
    local spreadRadius = weapon:GetAttribute("SpreadRadius") or 0
    local muzzle = weapon:FindFirstChild("Muzzle")
    local muzzlePos = muzzle and muzzle.Position or origin
    local bulletData = {}
    for i = 1, projectileCount do
        local hitInstance, hitPosition = castPelletRayAutoShoot(weapon, origin, aimPoint, spreadRadius)
        table.insert(bulletData, { origin, hitPosition, hitInstance })
        if AutoShootGunTracers then
            pcall(function()
                if behavior == "Sniper" then AutoShootGunTracers.createSniper(muzzlePos, hitPosition)
                elseif behavior == "Taser" then AutoShootGunTracers.createTaser(muzzlePos, hitPosition)
                else AutoShootGunTracers.createBullet(muzzlePos, hitPosition) end
            end)
        end
    end
    shootRemote:FireServer(bulletData)
    local newAmmo = currentAmmo - 1
    weapon:SetAttribute("Local_CurrentAmmo", newAmmo)
    updateAmmoLabel(weapon, newAmmo)
    pcall(function()
        local handle = weapon:FindFirstChild("Handle")
        if handle then
            local shootSound = handle:FindFirstChild("ShootSound")
            if shootSound then
                local cloned = shootSound:Clone()
                cloned.Parent = Camera
                cloned.Playing = true
                task.delay(5, function() pcall(function() cloned:Destroy() end) end)
            end
            local flare = handle:FindFirstChild("Flare")
            if flare then
                flare.Enabled = true
                task.delay(0.05, function() if flare then flare.Enabled = false end end)
            end
        end
    end)
end

RunService.Heartbeat:Connect(function()
    if not shootRemote then return end
    if not SilentAimSettings.Enabled or not SilentAimSettings.AutoshootEnabled then return end
    if not currentTarget or not currentTarget.Parent then return end
    local char = LocalPlayer.Character
    local myHumanoid = char and char:FindFirstChildOfClass("Humanoid")
    if not myHumanoid or myHumanoid.Health <= 0 then return end
    local weapon = getEquippedWeapon()
    if not weapon then return end
    if not table.find(gunModNames, weapon.Name) then return end
    local fireRate = weapon:GetAttribute("FireRate") or 0.1
    local weaponAutoFireAttr = weapon:GetAttribute("AutoFire")
    if not weaponAutoFireAttr then fireRate = fireRate * 1.5 end
    if weapon.Name == "Remington 870" then fireRate = 0.45 end
    local lastShotTime = lastAutoShotByWeapon[weapon.Name] or 0
    if (tick() - lastShotTime) < fireRate then return end
    lastAutoShotByWeapon[weapon.Name] = tick()
    performAutoShot(weapon)
end)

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

pcall(function()
    local hook = newcclosure(function() end)
    for _, obj in next, getgc(false) do
        if typeof(obj) == "function" then
            local ok, source = pcall(debug.info, obj, "s")
            if ok and source and source:find("CharacterCollision") then
                pcall(hookfunction, obj, hook)
            end
        end
    end
end)

local noclipPunchActive = false
local noclipPunchConn = nil
local function stopNoclipPunch()
    noclipPunchActive = false
    if noclipPunchConn then noclipPunchConn:Disconnect() noclipPunchConn = nil end
end
local function startNoclipPunch()
    if noclipPunchActive then return end
    noclipPunchActive = true
    noclipPunchConn = RunService.Stepped:Connect(function()
        if not noclipPunchActive then return end
        local char = LocalPlayer.Character
        if not char then stopNoclipPunch() return end
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") and part.CanCollide then part.CanCollide = false end
        end
    end)
    task.delay(1.2, function() stopNoclipPunch() end)
end
local function doNoclipPunch() task.delay(0.35, startNoclipPunch) end

local function applySpeed(v)
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = v end
end
local function applyJumpPower(v)
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then hum.UseJumpPower = true hum.JumpPower = v end
end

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
    task.wait(0.1)
    applySpeed(SilentAimSettings.SpeedValue)
    applyJumpPower(SilentAimSettings.JumpPowerValue)
    if SilentAimSettings.FastSwitchEnabled then startFastSwitch() end
end)

-- ===================== ANTI-INVISIBLE (Precision Hub) =====================
-- Zeroes weight on non-whitelisted animation tracks played on other players
-- (the common invisible-exploit path). Legitimate animations stay on the whitelist.
local AntiInvisibleThreads = {}
local AntiInvisibleConnections = {}
local AntiInvisibleWhitelist = {
    ["http://www.roblox.com/asset/?id=125750702"] = true,
    ["http://www.roblox.com/asset/?id=128777973"] = true,
    ["http://www.roblox.com/asset/?id=128853357"] = true,
    ["http://www.roblox.com/asset/?id=129423030"] = true,
    ["http://www.roblox.com/asset/?id=129423131"] = true,
    ["http://www.roblox.com/asset/?id=129967390"] = true,
    ["http://www.roblox.com/asset/?id=129967478"] = true,
    ["http://www.roblox.com/asset/?id=178130996"] = true,
    ["http://www.roblox.com/asset/?id=180426354"] = true,
    ["http://www.roblox.com/asset/?id=180435571"] = true,
    ["http://www.roblox.com/asset/?id=180435792"] = true,
    ["http://www.roblox.com/asset/?id=180436148"] = true,
    ["http://www.roblox.com/asset/?id=180436334"] = true,
    ["http://www.roblox.com/asset/?id=182393478"] = true,
    ["http://www.roblox.com/asset/?id=182435998"] = true,
    ["http://www.roblox.com/asset/?id=182436842"] = true,
    ["http://www.roblox.com/asset/?id=182436935"] = true,
    ["http://www.roblox.com/asset/?id=182491037"] = true,
    ["http://www.roblox.com/asset/?id=182491065"] = true,
    ["http://www.roblox.com/asset/?id=182491248"] = true,
    ["http://www.roblox.com/asset/?id=182491277"] = true,
    ["http://www.roblox.com/asset/?id=182491368"] = true,
    ["http://www.roblox.com/asset/?id=182491423"] = true,
    ["rbxassetid://279227693"] = true,
    ["rbxassetid://279229192"] = true,
    ["rbxassetid://287112271"] = true,
    ["rbxassetid://388723916"] = true,
    ["rbxassetid://388726667"] = true,
    ["rbxassetid://389472570"] = true,
    ["rbxassetid://405194080"] = true,
    ["rbxassetid://405212265"] = true,
    ["rbxassetid://481088553"] = true,
    ["rbxassetid://481089053"] = true,
    ["rbxassetid://484200742"] = true,
    ["rbxassetid://484926359"] = true,
    ["rbxassetid://83690472549256"] = true,
    ["rbxassetid://107176344504758"] = true,
    ["rbxassetid://111090572475133"] = true,
    ["rbxassetid://113267949064300"] = true,
    ["rbxassetid://131326339350805"] = true,
    ["rbxassetid://18665825805"] = true,
    ["rbxassetid://215384594"] = true,
}

pcall(function()
    for _, animation in ipairs(ReplicatedStorage:GetDescendants()) do
        if animation:IsA("Animation") then
            AntiInvisibleWhitelist[animation.AnimationId] = true
        end
    end
end)

local function watchAnimationTrack(track)
    local animationId = track.Animation and track.Animation.AnimationId
    if not animationId or AntiInvisibleWhitelist[animationId] then return end
    if AntiInvisibleThreads[track] then
        task.cancel(AntiInvisibleThreads[track])
    end
    AntiInvisibleThreads[track] = task.spawn(function()
        repeat
            track:AdjustWeight(0, 0)
            task.wait()
        until not (track.IsPlaying and SilentAimSettings.AntiInvisibleEnabled)
        AntiInvisibleThreads[track] = nil
    end)
end

local function hookCharacterAnimations(character)
    local humanoid = character:WaitForChild("Humanoid", 5)
    if not humanoid then return end
    local animator = humanoid:WaitForChild("Animator", 5)
    if not animator then return end

    local connection = animator.AnimationPlayed:Connect(function(track)
        if SilentAimSettings.AntiInvisibleEnabled then
            watchAnimationTrack(track)
        end
    end)
    AntiInvisibleConnections[character] = connection

    for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
        if SilentAimSettings.AntiInvisibleEnabled then
            watchAnimationTrack(track)
        end
    end
end

local function hookPlayerAnimations(plr)
    if plr == LocalPlayer then return end
    if plr.Character then
        task.spawn(hookCharacterAnimations, plr.Character)
    end
    plr.CharacterAdded:Connect(function(character)
        task.spawn(hookCharacterAnimations, character)
    end)
end

for _, plr in ipairs(Players:GetPlayers()) do
    hookPlayerAnimations(plr)
end
Players.PlayerAdded:Connect(hookPlayerAnimations)

getgenv().SetAntiInvisibleEnabled = function(v)
    SilentAimSettings.AntiInvisibleEnabled = v == true
end

-- ===================== WEAPON SOUND PACKS (Precision) =====================
local SoundPacks = {
    ["Silenced Shot"] = { ShootSound = 9341262362 },
    ["Bubble Shot"] = { ShootSound = 109244508089412 },
    ["Laser Shot"] = { ShootSound = 109075387966089 },
    ["Dart Gun"] = { ShootSound = 5924183835 },
    ["Energy Shot"] = { ShootSound = 113363294416214 },
    ["Neverlose"] = { ShootSound = 82938206376993 },
}
local SOUND_PACK_NAMES = { "None", "Silenced Shot", "Bubble Shot", "Laser Shot", "Dart Gun", "Energy Shot", "Neverlose" }
local CurrentSoundPack = nil
local soundToolNames = { "AK-47", "Remington 870", "M9", "M700", "M4A1", "FAL", "MP5", "Revolver", "Taser" }
local originalShootSoundIds = {} -- [tool] = original SoundId string

local function applySoundPackToTool(tool)
    if not tool or not tool:IsA("Tool") then return end
    if not table.find(soundToolNames, tool.Name) then return end
    local handle = tool:FindFirstChild("Handle")
    if not handle then return end
    local shootSound = handle:FindFirstChild("ShootSound")
    if not shootSound or not shootSound:IsA("Sound") then return end

    if originalShootSoundIds[tool] == nil then
        originalShootSoundIds[tool] = shootSound.SoundId
    end

    if not CurrentSoundPack then
        local orig = originalShootSoundIds[tool]
        if orig then
            pcall(function() shootSound.SoundId = orig end)
        end
        return
    end

    local packData = SoundPacks[CurrentSoundPack]
    if not packData or not packData.ShootSound then return end
    pcall(function()
        shootSound.SoundId = "rbxassetid://" .. tostring(packData.ShootSound)
    end)
end

local function applySoundPackToAllTools()
    local char = LocalPlayer.Character
    if char then
        for _, tool in ipairs(char:GetChildren()) do
            if tool:IsA("Tool") then
                applySoundPackToTool(tool)
            end
        end
    end
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    if backpack then
        for _, tool in ipairs(backpack:GetChildren()) do
            if tool:IsA("Tool") then
                applySoundPackToTool(tool)
            end
        end
    end
end

local function setWeaponSoundPack(packName)
    if typeof(packName) == "table" then return end
    if packName == "None" or not packName or packName == "" then
        CurrentSoundPack = nil
    else
        CurrentSoundPack = packName
    end
    applySoundPackToAllTools()
end
getgenv().SetWeaponSoundPack = setWeaponSoundPack

local function hookToolContainer(container)
    if not container then return end
    container.ChildAdded:Connect(function(child)
        if child:IsA("Tool") then
            task.wait()
            applySoundPackToTool(child)
        end
    end)
end

hookToolContainer(LocalPlayer:FindFirstChild("Backpack"))
if LocalPlayer.Character then
    hookToolContainer(LocalPlayer.Character)
end
LocalPlayer.CharacterAdded:Connect(function(char)
    hookToolContainer(char)
    task.wait(0.5)
    applySoundPackToAllTools()
end)

-- ===================== NOTIFY =====================
local Library = nil
local function notify(text, color)
    pcall(function()
        if Library and Library.Notify then
            Library:Notify({ Title = "NOCTYRA HUB", Description = tostring(text), Time = 3 })
        end
    end)
    print("[NOCTYRA HUB]", text)
end

-- ===================== NOCTYRA HUB EXTRA FEATURES =====================
local Lighting = game:GetService("Lighting")
local Debris = game:GetService("Debris")

-- ===================== SHUFFLE RELOAD =====================
-- From Spent reload-shuffle build: equip each gun + refill + preserve/stack reload SFX
-- PC only · hotkey only (no toggle) · 0.1s step between guns so sounds stack
local RELOAD_SHUFFLE_GUNS = { "M9", "Revolver", "Remington 870", "MP5", "M4A1", "M700", "AK-47", "FAL", "Taser" }
local reloadShuffleBusy = false
local SoundService = game:GetService("SoundService")
pcall(function() SoundService.RespectFilteringEnabled = false end)

local ToolPropertiesFolder = nil
local GunRemotesFolder = nil
pcall(function()
    local sm = ReplicatedStorage:FindFirstChild("SharedModules")
    if sm then ToolPropertiesFolder = sm:FindFirstChild("ToolProperties") end
end)
pcall(function()
    GunRemotesFolder = ReplicatedStorage:FindFirstChild("GunRemotes")
end)

local toolPropsCache = {}
local function getToolProps(toolName)
    if toolPropsCache[toolName] ~= nil then
        return toolPropsCache[toolName] ~= false and toolPropsCache[toolName] or nil
    end
    local props = nil
    if ToolPropertiesFolder then
        local mod = ToolPropertiesFolder:FindFirstChild(toolName)
        if mod then
            local ok, res = pcall(require, mod)
            if ok and type(res) == "table" then props = res end
        end
    end
    toolPropsCache[toolName] = props or false
    return props
end

local function resolveMaxAmmo(tool)
    if not tool then return 30 end
    for _, key in ipairs({ "MaxAmmo", "Local_MaxAmmo", "MagazineSize", "ClipSize", "Capacity" }) do
        local v = tool:GetAttribute(key)
        if typeof(v) == "number" and v > 0 then return math.floor(v) end
    end
    local props = getToolProps(tool.Name)
    if props then
        for _, key in ipairs({ "MaxAmmo", "Ammo", "MagazineSize", "ClipSize", "Capacity", "MaxRounds" }) do
            local v = props[key]
            if typeof(v) == "number" and v > 0 then return math.floor(v) end
        end
    end
    local defaults = {
        ["M9"] = 15, ["Revolver"] = 6, ["Remington 870"] = 6, ["MP5"] = 30,
        ["M4A1"] = 30, ["M700"] = 5, ["AK-47"] = 30, ["FAL"] = 20, ["Taser"] = 4,
    }
    return defaults[tool.Name] or 30
end

local function playPreservedReloadSounds(tool)
    if not tool then return end
    local function clonePlay(snd)
        if not snd or not snd:IsA("Sound") then return end
        pcall(function()
            local c = snd:Clone()
            c.Name = "NoctyraReloadPreserve"
            c.Looped = false
            c.Parent = workspace.CurrentCamera or workspace
            c:Play()
            game:GetService("Debris"):AddItem(c, 6)
        end)
    end
    pcall(function()
        for _, d in ipairs(tool:GetDescendants()) do
            if d:IsA("Sound") then
                local n = d.Name:lower()
                if n:find("reload") or n:find("shell") or n:find("mag") or n:find("chamber") then
                    clonePlay(d)
                end
            end
        end
        for _, d in ipairs(tool:GetDescendants()) do
            if d:IsA("Sound") then
                local n = d.Name:lower()
                if n:find("reload") or n:find("shell") or n:find("mag") then
                    pcall(function() d:Play() end)
                end
            end
        end
    end)
    pcall(function()
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local animator = hum and hum:FindFirstChildOfClass("Animator")
        local anims = ReplicatedStorage:FindFirstChild("Animations")
        if not animator or not anims then return end
        local anim = anims:FindFirstChild("ReloadMagazine") or anims:FindFirstChild("ReloadShells")
        if anim and anim:IsA("Animation") then
            local track = animator:LoadAnimation(anim)
            track:Play(0.05, 1, 1.8)
            task.delay(0.35, function() pcall(function() track:Stop() end) end)
        end
    end)
end

local function refillTool(tool)
    if not tool or not tool:IsA("Tool") then return end
    local maxAmmo = resolveMaxAmmo(tool)
    pcall(function()
        tool:SetAttribute("Local_CurrentAmmo", maxAmmo)
        tool:SetAttribute("CurrentAmmo", maxAmmo)
        tool:SetAttribute("Ammo", maxAmmo)
        tool:SetAttribute("Local_MaxAmmo", maxAmmo)
        tool:SetAttribute("MaxAmmo", maxAmmo)
        tool:SetAttribute("Local_ReloadSession", 0)
        tool:SetAttribute("ReloadSession", 0)
        tool:SetAttribute("Reloading", false)
        tool:SetAttribute("IsReloading", false)
        tool:SetAttribute("Local_Reloading", false)
        tool:SetAttribute("CanFire", true)
        tool:SetAttribute("Local_CanFire", true)
    end)
    pcall(function()
        for _, ch in ipairs(tool:GetDescendants()) do
            local ln = ch.Name:lower()
            if (ch:IsA("IntValue") or ch:IsA("NumberValue")) and (ln == "ammo" or ln == "currentammo") then
                ch.Value = maxAmmo
            end
        end
    end)
    pcall(function() if updateAmmoLabel then updateAmmoLabel(tool, maxAmmo) end end)
end

local function collectGuns()
    local list, seen = {}, {}
    local function add(container)
        if not container then return end
        for _, child in ipairs(container:GetChildren()) do
            if child:IsA("Tool") and table.find(RELOAD_SHUFFLE_GUNS, child.Name) and not seen[child] then
                seen[child] = true
                table.insert(list, child)
            end
        end
    end
    add(LocalPlayer.Character)
    add(LocalPlayer:FindFirstChild("Backpack"))
    return list
end

local function doReloadShuffle()
    if IS_MOBILE then
        notify("Shuffle Reload is PC only")
        return
    end
    if reloadShuffleBusy then return end
    reloadShuffleBusy = true

    if not ToolPropertiesFolder then
        pcall(function()
            local sm = ReplicatedStorage:FindFirstChild("SharedModules")
            if sm then ToolPropertiesFolder = sm:FindFirstChild("ToolProperties") end
        end)
    end

    local guns = collectGuns()
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local n = #guns
    if n == 0 then
        reloadShuffleBusy = false
        notify("No guns to reload")
        return
    end

    -- 0.1s between each equip+reload so PreserveSounds can stack audibly
    local step = 0.1

    task.spawn(function()
        for _, tool in ipairs(guns) do
            if not tool.Parent then continue end
            pcall(function()
                if hum then hum:EquipTool(tool) end
            end)
            refillTool(tool)
            playPreservedReloadSounds(tool)
            task.wait(step)
        end
        for _, tool in ipairs(collectGuns()) do
            refillTool(tool)
        end
        reloadShuffleBusy = false
        notify("Shuffle Reload · " .. tostring(n) .. " guns")
    end)
end

-- UI KeyPicker + registerHotkeyAction both call this
getgenv().ShuffleReload = doReloadShuffle
getgenv().SpentReloadShuffle = doReloadShuffle

local StarterGui = game:GetService("StarterGui")

-- Simple teleports (Prison Life common)
local function tpTo(cf)
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if hrp then hrp.CFrame = cf end
end
getgenv().NoctyraTeleports = {
    CriminalBase = function() tpTo(CFrame.new(-920, 95, 2138)) end,
    Yard = function() tpTo(CFrame.new(791, 98, 2490)) end,
    Cafeteria = function() tpTo(CFrame.new(918, 99, 2434)) end,
    Gate = function() tpTo(CFrame.new(763, 99, 2472)) end,
    Armory = function() tpTo(CFrame.new(835, 99, 2313)) end,
}

-- Skybox / fog / gradient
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
local function applyFog()
    if SilentAimSettings.RemoveFog then
        Lighting.FogEnd = 1e5
        Lighting.FogStart = 1e5
    end
end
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
task.spawn(function()
    while task.wait(1) do
        if SilentAimSettings.RemoveFog then applyFog() end
    end
end)

-- Hotkey system: blank by default, toggle name -> KeyCode name string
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

getgenv().SilentAimSettings = SilentAimSettings


-- ===================== MACROS (Lua approximations) =====================
-- These are in-game helpers. They are NOT OS-level ORBPLM clones.
-- No process freeze, no lag switch, no real mouse-driver spin.

local VIM = nil
pcall(function() VIM = game:GetService("VirtualInputManager") end)

local macroSpinConn = nil
local macroSprintConn = nil
local macroAutoBusy = false
local macroArmoryBusy = false

local function macroNotify(msg)
    pcall(function()
        if Library and Library.Notify then
            Library:Notify(msg, 2)
        end
    end)
end

local function sendKey(key, down)
    if not VIM then return end
    pcall(function()
        VIM:SendKeyEvent(down, key, false, game)
    end)
end

local function sendClick()
    if not VIM then return end
    pcall(function()
        local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize
        local x = vp and (vp.X / 2) or 0
        local y = vp and (vp.Y / 2) or 0
        VIM:SendMouseButtonEvent(x, y, 0, true, game, 1)
        VIM:SendMouseButtonEvent(x, y, 0, false, game, 1)
    end)
end

local function findGunTool(name)
    local char = LocalPlayer.Character
    local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
    if char then
        local t = char:FindFirstChild(name)
        if t and t:IsA("Tool") then return t end
    end
    if bp then
        local t = bp:FindFirstChild(name)
        if t and t:IsA("Tool") then return t end
    end
    return nil
end

local function equipTool(tool)
    if not tool then return false end
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if not hum then return false end
    pcall(function() hum:EquipTool(tool) end)
    return true
end

local function stopMacroSpin()
    if macroSpinConn then
        pcall(function() macroSpinConn:Disconnect() end)
        macroSpinConn = nil
    end
    SilentAimSettings.MacroSpinEnabled = false
end

local function startMacroSpin()
    stopMacroSpin()
    SilentAimSettings.MacroSpinEnabled = true
    macroSpinConn = RunService.RenderStepped:Connect(function(dt)
        if not SilentAimSettings.MacroSpinEnabled then return end
        local cam = workspace.CurrentCamera
        if not cam then return end
        local speed = tonumber(SilentAimSettings.MacroSpinSpeed) or 20
        pcall(function()
            cam.CFrame = cam.CFrame * CFrame.Angles(0, math.rad(speed * 12 * dt), 0)
        end)
    end)
end

local function doMacroRotation()
    local cam = workspace.CurrentCamera
    if not cam then return end
    pcall(function()
        cam.CFrame = cam.CFrame * CFrame.Angles(0, math.pi, 0)
    end)
end

local function applyMacroSprintState()
    local mode = SilentAimSettings.MacroSprintMode or "Off"
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if mode == "Off" then
        sendKey(Enum.KeyCode.LeftShift, false)
        if hum and SilentAimSettings.SpeedValue then
            pcall(function() hum.WalkSpeed = SilentAimSettings.SpeedValue end)
        end
        return
    end
    if mode == "Always" or (mode == "Toggle" and SilentAimSettings.MacroSprintActive) then
        sendKey(Enum.KeyCode.LeftShift, true)
        if hum then
            local base = tonumber(SilentAimSettings.SpeedValue) or 16
            pcall(function() hum.WalkSpeed = math.max(base, 24) end)
        end
    else
        sendKey(Enum.KeyCode.LeftShift, false)
        if hum and SilentAimSettings.SpeedValue then
            pcall(function() hum.WalkSpeed = SilentAimSettings.SpeedValue end)
        end
    end
end

local function toggleMacroSprint()
    local mode = SilentAimSettings.MacroSprintMode or "Off"
    if mode ~= "Toggle" then
        macroNotify("Sprint mode is not Toggle")
        return
    end
    SilentAimSettings.MacroSprintActive = not SilentAimSettings.MacroSprintActive
    applyMacroSprintState()
    macroNotify(SilentAimSettings.MacroSprintActive and "Sprint ON" or "Sprint OFF")
end

-- keep Always sprint alive across respawn / speed changes
if not macroSprintConn then
    macroSprintConn = RunService.Heartbeat:Connect(function()
        local mode = SilentAimSettings.MacroSprintMode or "Off"
        if mode == "Always" or (mode == "Toggle" and SilentAimSettings.MacroSprintActive) then
            applyMacroSprintState()
        end
    end)
end

local function doMacroAutoCombo()
    if macroAutoBusy then return end
    macroAutoBusy = true
    task.spawn(function()
        local ok, err = pcall(function()
            local delaySec = tonumber(SilentAimSettings.MacroAutoComboDelay) or 0.08
            local sgName = SilentAimSettings.MacroAutoComboShotgun or "Remington 870"
            local rfName = SilentAimSettings.MacroAutoComboRifle or "M4A1"
            local sg = findGunTool(sgName)
            local rf = findGunTool(rfName)
            if not sg and not rf then
                macroNotify("Auto Combo: guns not in inventory")
                return
            end
            if sg then
                equipTool(sg)
                task.wait(delaySec)
                pcall(function() if sg.Activate then sg:Activate() end end)
                sendClick()
                task.wait(delaySec)
            end
            if rf then
                equipTool(rf)
                task.wait(delaySec)
                pcall(function() if rf.Activate then rf:Activate() end end)
                sendClick()
            end
        end)
        macroAutoBusy = false
        if not ok then
            macroNotify("Auto Combo failed")
        end
    end)
end

local function doMacroArmoryGlitch()
    if macroArmoryBusy then return end
    macroArmoryBusy = true
    task.spawn(function()
        pcall(function()
            local cam = workspace.CurrentCamera
            if not cam then return end
            -- rapid diagonal camera nudge + click spam (armory pickup assist)
            for _ = 1, 40 do
                cam.CFrame = cam.CFrame * CFrame.Angles(math.rad(-3), math.rad(2), 0)
                sendClick()
                task.wait(0.001)
            end
        end)
        macroArmoryBusy = false
        macroNotify("Armory glitch pulse done")
    end)
end

-- Smart Crouch: when player presses Ctrl/C, reload-all once
UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if not SilentAimSettings.MacroSmartCrouch then return end
    if input.KeyCode == Enum.KeyCode.LeftControl or input.KeyCode == Enum.KeyCode.C then
        if getgenv().ShuffleReload then
            task.defer(function()
                pcall(getgenv().ShuffleReload)
            end)
        end
    end
end)

getgenv().NoctyraMacros = {
    Rotation = doMacroRotation,
    ToggleSpin = function()
        if SilentAimSettings.MacroSpinEnabled then
            stopMacroSpin()
            macroNotify("Spin OFF")
        else
            startMacroSpin()
            macroNotify("Spin ON")
        end
    end,
    StopSpin = stopMacroSpin,
    StartSpin = startMacroSpin,
    ToggleSprint = toggleMacroSprint,
    ApplySprint = applyMacroSprintState,
    AutoCombo = doMacroAutoCombo,
    ArmoryGlitch = doMacroArmoryGlitch,
}

-- ===================== NOCTYRA HUB UI =====================
-- Window header logo
-- User asset: 126567038754930
-- Obsidian GetCustomIcon only accepts rbxassetid:// OR rbxasset://path/with/slash —
-- bare "rbxasset://123" fails validation and leaves Image empty. We pass rbxassetid://
-- to CreateWindow and force-apply the ImageLabel after.
-- Image id (not Decal id). ImageLabels need the Image asset.
-- Decal 126567038754930 → Image 72502221775210
local HUB_ICON_NUMERIC = "72502221775210"
local HUB_ICON_ASSET_ID = "rbxassetid://" .. HUB_ICON_NUMERIC
local HUB_ICON_SIZE = UDim2.fromOffset(30, 30)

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
        warn("[NOCTYRA HUB] UI library load failed")
        return nil
    end
    Library = Lib
    getgenv().Library = Library
    pcall(function() loadstring(game:HttpGet(repo .. "addons/ThemeManager.lua"))() end)
    pcall(function() loadstring(game:HttpGet(repo .. "addons/SaveManager.lua"))() end)

    -- Lucide icon module: majesko fork's default URL 404s, so load known working sources
    -- Keep sidebar compact = icon-only (no "Icon + Tab Name" labels)
    pcall(function()
        local iconUrls = {
            "https://raw.githubusercontent.com/deividcomsono/lucide-roblox-direct/refs/heads/main/source.lua",
            "https://raw.githubusercontent.com/notpoiu/lucide-roblox-direct/refs/heads/main/source.lua",
            "https://raw.githubusercontent.com/notpoiu/Molto/refs/heads/main/source.lua",
            "https://raw.githubusercontent.com/mstudio45/lucide-roblox-direct/refs/heads/main/source.lua",
        }
        local mod = nil
        for _, url in ipairs(iconUrls) do
            local ok, res = pcall(function()
                local body = game:HttpGet(url)
                if not body or #body < 100 then error("empty") end
                local chunk = loadstring(body)
                if not chunk then error("compile") end
                return chunk()
            end)
            if ok and res and (res.GetAsset or (type(res) == "table" and res.GetAsset)) then
                mod = res
                break
            end
        end
        if mod and Library.SetIconModule then
            if mod.SetProvider then pcall(function() mod:SetProvider("lucide") end) end
            Library:SetIconModule(mod)
        end
    end)

    Library.Scheme.AccentColor = Color3.fromRGB(93, 110, 182)
    Library.Scheme.BackgroundColor = Color3.fromRGB(10, 13, 18)
    Library.Scheme.MainColor = Color3.fromRGB(18, 22, 30)
    Library.Scheme.OutlineColor = Color3.fromRGB(28, 34, 44)

    local winW, winH = computeWindowSize()
    local Window = Library:CreateWindow({
        Title = "NOCTYRA HUB",
        Footer = "NOCTYRA HUB",
        FooterLeft = "V1",
        FooterRight = "noctyra",
        Icon = HUB_ICON_ASSET_ID,
        IconSize = HUB_ICON_SIZE,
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

    -- Force header logo visible (bypass Obsidian GetCustomIcon validation)
    task.defer(function()
        pcall(function()
            local url = HUB_ICON_ASSET_ID -- rbxassetid://72502221775210 (image)
            local sg = Library.ScreenGui
            if not sg then return end

            local function paint(img)
                if not img or not (img:IsA("ImageLabel") or img:IsA("ImageButton")) then return end
                img.Image = url
                img.ImageRectOffset = Vector2.zero
                img.ImageRectSize = Vector2.zero
                img.ImageTransparency = 0
                img.BackgroundTransparency = 1
                img.ScaleType = Enum.ScaleType.Fit
                img.Visible = true
                img.Size = HUB_ICON_SIZE
            end

            local painted = false
            -- 1) TitleHolder icon (Obsidian default slot)
            for _, d in ipairs(sg:GetDescendants()) do
                if d:IsA("ImageLabel") and d.Parent and d.Parent.Name == "TitleHolder" then
                    paint(d)
                    painted = true
                end
            end

            -- 2) If TitleHolder had no ImageLabel, create one
            if not painted then
                for _, d in ipairs(sg:GetDescendants()) do
                    if d.Name == "TitleHolder" and d:IsA("Frame") then
                        local img = Instance.new("ImageLabel")
                        img.Name = "NoctyraLogo"
                        img.BackgroundTransparency = 1
                        img.Size = HUB_ICON_SIZE
                        img.Image = url
                        img.ScaleType = Enum.ScaleType.Fit
                        img.LayoutOrder = -1
                        img.Parent = d
                        painted = true
                        break
                    end
                end
            end

            -- 3) Last resort: any empty small ImageLabel in the top bar
            if not painted then
                for _, d in ipairs(sg:GetDescendants()) do
                    if d:IsA("ImageLabel") then
                        local sx = d.AbsoluteSize.X
                        if sx > 0 and sx <= 48 and (d.Image == "" or d.Image == "rbxassetid://0") then
                            paint(d)
                            painted = true
                            break
                        end
                    end
                end
            end
        end)
    end)

    -- Footer layout: left V1 · middle NOCTYRA HUB (bold) · right noctyra
    task.defer(function()
        pcall(function()
            local sg = Library.ScreenGui
            if not sg then return end
            for _, d in ipairs(sg:GetDescendants()) do
                if not d:IsA("TextLabel") then continue end
                local txt = d.Text
                if txt == "NOCTYRA HUB" or txt == "NOCTYRA HUB " then
                    d.Font = Enum.Font.GothamBold
                    d.Text = "NOCTYRA HUB"
                elseif txt == "V1" then
                    d.Font = Enum.Font.GothamMedium
                elseif txt == "noctyra" then
                    d.Font = Enum.Font.Gotham
                end
            end
        end)
    end)


    if workspace.CurrentCamera then
        workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
            task.defer(function()
                local w, h = computeWindowSize()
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

    local function setAccent(c)
        if typeof(c) ~= "Color3" then return end
        Library.Scheme.AccentColor = c
        Library.Scheme.OutlineColor = Color3.new(
            math.clamp(c.R * 0.25 + 0.08, 0, 1),
            math.clamp(c.G * 0.25 + 0.08, 0, 1),
            math.clamp(c.B * 0.25 + 0.08, 0, 1)
        )
        pcall(function() if Theme then Theme.ACCENT = c end end)
        pcall(function() if mouse_box then mouse_box.Color = c end end)
        SilentAimSettings.ESP_HighlightColor = c
        pcall(function()
            if Library.UpdateColorsUsingRegistry then Library:UpdateColorsUsingRegistry() end
        end)
        pcall(function()
            local sg = Library.ScreenGui
            if not sg then return end
            for _, d in ipairs(sg:GetDescendants()) do
                if d:IsA("UIStroke") then
                    local col = d.Color
                    local lum = col.R * 0.3 + col.G * 0.5 + col.B * 0.2
                    if lum > 0.15 then d.Color = c end
                end
            end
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

    -- important toggles only: blank keybind until user sets it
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


    -- Ordered list toggles (mobile-friendly, no dropdown menus)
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
                    -- keep one selected: if user turns off active choice, snap it back on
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

    -- INFO PAGE — premium Noctyra profile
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

    -- Build rich Info dashboard into the tab body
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

        -- clear prior noctyra info chrome + hide default Info groupboxes behind dash
        pcall(function()
            for _, name in ipairs({ "NoctyraInfoDash", "NoctyraProfileCard" }) do
                local old = parent:FindFirstChild(name, true)
                if old then old:Destroy() end
            end
            if Library.ScreenGui then
                for _, d in ipairs(Library.ScreenGui:GetDescendants()) do
                    if d.Name == "NoctyraProfileCard" or d.Name == "NoctyraInfoDash" then
                        d:Destroy()
                    end
                end
            end
        end)
        pcall(function()
            -- hide Obsidian left/right side frames on Info so only dash shows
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

        local ACC = Library.Scheme.AccentColor or Color3.fromRGB(93, 110, 182)
        local BG = Library.Scheme.BackgroundColor or Color3.fromRGB(10, 13, 18)
        local MAIN = Library.Scheme.MainColor or Color3.fromRGB(18, 22, 30)

        local dash = Instance.new("ScrollingFrame")
        dash.Name = "NoctyraInfoDash"
        dash.BackgroundTransparency = 1
        dash.BorderSizePixel = 0
        dash.Size = UDim2.new(1, -8, 1, -8)
        dash.Position = UDim2.fromOffset(4, 4)
        dash.ScrollBarThickness = 3
        dash.ScrollBarImageColor3 = ACC
        dash.CanvasSize = UDim2.fromOffset(0, 560)
        dash.ZIndex = 200
        dash.BackgroundTransparency = 1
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

        -- HERO CARD
        local hero = card(128, 1)
        -- accent bar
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
        -- online dot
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

        local greet = label(hero, {
            text = getGreeting(),
            size = 12,
            color = ACC,
            font = Enum.Font.GothamMedium,
            pos = UDim2.fromOffset(120, 22),
            sizeU = UDim2.new(1, -140, 0, 16),
            z = 43,
        })
        local display = label(hero, {
            text = LocalPlayer.DisplayName or LocalPlayer.Name,
            size = 20,
            color = Color3.fromRGB(245, 245, 250),
            font = Enum.Font.GothamBold,
            pos = UDim2.fromOffset(120, 40),
            sizeU = UDim2.new(1, -140, 0, 24),
            z = 43,
        })
        local uname = label(hero, {
            text = "@" .. LocalPlayer.Name .. "  ·  " .. tostring(LocalPlayer.UserId),
            size = 13,
            color = Color3.fromRGB(150, 154, 170),
            pos = UDim2.fromOffset(120, 66),
            sizeU = UDim2.new(1, -140, 0, 18),
            z = 43,
        })
        local brand = label(hero, {
            text = "NOCTYRA HUB  ·  noctyra",
            size = 12,
            color = ACC,
            font = Enum.Font.GothamMedium,
            pos = UDim2.fromOffset(120, 90),
            sizeU = UDim2.new(1, -140, 0, 18),
            z = 43,
        })

        task.spawn(function()
            local ok, content = pcall(function()
                return Players:GetUserThumbnailAsync(
                    LocalPlayer.UserId,
                    Enum.ThumbnailType.HeadShot,
                    Enum.ThumbnailSize.Size420x420
                )
            end)
            if ok and content and content ~= "" then
                head.Image = content
            else
                head.Image = string.format(
                    "https://www.roblox.com/headshot-thumbnail/image?userId=%d&width=420&height=420&format=png",
                    LocalPlayer.UserId
                )
                -- rbxthumb fallback
                pcall(function()
                    head.Image = "rbxthumb://type=AvatarHeadShot&id=" .. LocalPlayer.UserId .. "&w=420&h=420"
                end)
            end
        end)

        -- STATS ROW (3 mini cards in one frame)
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
                text = title,
                size = 11,
                color = Color3.fromRGB(130, 134, 150),
                font = Enum.Font.GothamMedium,
                pos = UDim2.fromOffset(10, 10),
                sizeU = UDim2.new(1, -16, 0, 14),
                z = 43,
            })
            local val = label(cell, {
                text = "—",
                size = 16,
                color = Color3.fromRGB(240, 240, 248),
                font = Enum.Font.GothamBold,
                pos = UDim2.fromOffset(10, 32),
                sizeU = UDim2.new(1, -16, 0, 28),
                z = 43,
            })
            val.Name = valueName
            return val
        end
        local uptimeVal = statCell(0, "UPTIME", "UptimeVal")
        local pingVal = statCell(0.33, "PING", "PingVal")
        local timeVal = statCell(0.66, "LOCAL TIME", "TimeVal")

        -- SESSION CARD
        local session = card(170, 3)
        label(session, {
            text = "SESSION",
            size = 11,
            color = ACC,
            font = Enum.Font.GothamBold,
            pos = UDim2.fromOffset(16, 12),
            sizeU = UDim2.new(1, -32, 0, 14),
            z = 43,
        })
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
            label(session, {
                text = row[1],
                size = 12,
                color = Color3.fromRGB(120, 124, 140),
                pos = UDim2.fromOffset(16, y),
                sizeU = UDim2.new(0.35, 0, 0, 18),
                z = 43,
            })
            local v = label(session, {
                text = row[2],
                size = 12,
                color = Color3.fromRGB(230, 230, 240),
                font = Enum.Font.GothamMedium,
                pos = UDim2.fromOffset(120, y),
                sizeU = UDim2.new(1, -136, 0, 18),
                z = 43,
            })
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

        -- CONTROLS CARD
        local controls = card(120, 4)
        label(controls, {
            text = "CONTROLS",
            size = 11,
            color = ACC,
            font = Enum.Font.GothamBold,
            pos = UDim2.fromOffset(16, 12),
            sizeU = UDim2.new(1, -32, 0, 14),
            z = 43,
        })
        local controlRows = {
            { "RightShift", "Toggle menu" },
            { "End", "Unload hub" },
            { "F (PC)", "Noclip punch" },
            { "Toggle keys", "Blank until you bind" },
        }
        for i, row in ipairs(controlRows) do
            local y = 32 + (i - 1) * 20
            label(controls, {
                text = row[1],
                size = 12,
                color = Color3.fromRGB(230, 230, 240),
                font = Enum.Font.GothamMedium,
                pos = UDim2.fromOffset(16, y),
                sizeU = UDim2.new(0.4, 0, 0, 16),
                z = 43,
            })
            label(controls, {
                text = row[2],
                size = 12,
                color = Color3.fromRGB(130, 134, 150),
                pos = UDim2.fromOffset(140, y),
                sizeU = UDim2.new(1, -156, 0, 16),
                z = 43,
            })
        end

        -- ABOUT CARD
        local about = card(88, 5)
        label(about, {
            text = "ABOUT",
            size = 11,
            color = ACC,
            font = Enum.Font.GothamBold,
            pos = UDim2.fromOffset(16, 12),
            sizeU = UDim2.new(1, -32, 0, 14),
            z = 43,
        })
        label(about, {
            text = "Silent aim, ESP, and visuals run on Noctyra logic.\nUI shell is Obsidian. Brand is NOCTYRA HUB only.",
            size = 12,
            color = Color3.fromRGB(160, 164, 180),
            pos = UDim2.fromOffset(16, 34),
            sizeU = UDim2.new(1, -32, 0, 42),
            z = 43,
            valign = Enum.TextYAlignment.Top,
        }).TextWrapped = true

        -- live clocks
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

        -- hard-hide any leftover Info side content that would sit under the dash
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
                        if ch:IsA("GuiObject") then
                            ch.Visible = false
                        end
                    end
                end
            end
        end)
    end)

    -- no fallback groupboxes — they were stacking under the new profile dash

    -- MAIN: silent aim core + fast switch (not forced to bottom)
    local aim = Tabs.Main:AddLeftGroupbox("Silent Aim")
    addToggleHK(aim, "SA_Enabled", "Silent Aim", SilentAimSettings.Enabled, function(v)
        SilentAimSettings.Enabled = v
        notify("Silent Aim " .. (v and "on" or "off"))
    end, "SilentAim")
    aim:AddDropdown("SA_Part", {
        Text = "Target Part",
        Values = { "Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg", "HumanoidRootPart", "Random" },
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
    aim:AddSlider("SA_Smooth", {
        Text = "Smoothing",
        Default = math.floor((tonumber(SilentAimSettings.Smoothing) or 0) * 100),
        Min = 0, Max = 100, Rounding = 0,
        Callback = function(v)
            SilentAimSettings.Smoothing = (tonumber(v) or 0) / 100
            if SilentAimSettings.Smoothing <= 0 then
                smoothedTargetPosition = nil
            end
        end,
    })
    aim:AddLabel("Smoothing 0 = instant · higher = lag behind")
    addToggle(aim, "SA_FF", "Forcefield Check", SilentAimSettings.ForcefieldCheck, function(v) SilentAimSettings.ForcefieldCheck = v end)
    addToggleHK(aim, "SA_Auto", "Autoshoot", SilentAimSettings.AutoshootEnabled, function(v) SilentAimSettings.AutoshootEnabled = v end, "Autoshoot")
    aim:AddLabel("Noclip Punch — F (PC only)")

    local filters = Tabs.Main:AddRightGroupbox("Filters / FOV")
    addToggle(filters, "SA_Team", "Team Check", SilentAimSettings.TeamCheck, function(v) SilentAimSettings.TeamCheck = v end)
    addToggle(filters, "SA_Friend", "Friend Check", SilentAimSettings.FriendCheck ~= false, function(v) SilentAimSettings.FriendCheck = v end)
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
    filters:AddSlider("SA_Range", {
        Text = "Silent Aim Range",
        Default = tonumber(SilentAimSettings.SilentAimRange) or 500,
        Min = 0, Max = 3000, Rounding = 0,
        Callback = function(v) SilentAimSettings.SilentAimRange = v end,
    })
    filters:AddLabel("Range 0 = unlimited (studs)")

    local fs = Tabs.Main:AddLeftGroupbox("Fast Switch")
    addToggleHK(fs, "FS_On", "Fast Switch", SilentAimSettings.FastSwitchEnabled, function(v)
        SilentAimSettings.FastSwitchEnabled = v
        if v then startFastSwitch() else stopFastSwitch() end
    end, "FastSwitch")
    fs:AddSlider("FS_Delay", {
        Text = "Switch Speed x100",
        Default = math.floor(SilentAimSettings.FastSwitchDelay * 100),
        Min = 1, Max = 50, Rounding = 0,
        Callback = function(v) SilentAimSettings.FastSwitchDelay = v / 100 end,
    })
    fs:AddLabel("Guns to Cycle")
    if typeof(SilentAimSettings.FastSwitchList) ~= "table" then
        SilentAimSettings.FastSwitchList = { "M9", "Revolver", "Remington 870", "MP5", "M4A1", "M700", "AK-47", "FAL" }
    end
    addMultiList(fs, "FS_Gun", { "M9", "Revolver", "Remington 870", "MP5", "M4A1", "M700", "AK-47", "FAL" }, SilentAimSettings.FastSwitchList)

    -- Shuffle Reload: label + hotkey picker (same row style as toggles' keybind)
    -- Renders as: Shuffle Reload  [None]  — bind any key, press to equip+reload all guns
    local shuffleBox = Tabs.Main:AddRightGroupbox("Shuffle Reload")
    SilentAimSettings.Hotkeys["ShuffleReload"] = SilentAimSettings.Hotkeys["ShuffleReload"] or "None"
    local shuffleLabel = shuffleBox:AddLabel("Shuffle Reload")
    if shuffleLabel and shuffleLabel.AddKeyPicker then
        shuffleLabel:AddKeyPicker("ShuffleReload_HK", {
            Text = "Hotkey",
            Default = "None",
            Mode = "Press",
            SyncToggleState = false,
            Callback = function()
                if getgenv().ShuffleReload then
                    getgenv().ShuffleReload()
                end
            end,
            ChangedCallback = function(key)
                local name = typeof(key) == "EnumItem" and key.Name or tostring(key or "None")
                if name == "" or name == "nil" then name = "None" end
                SilentAimSettings.Hotkeys["ShuffleReload"] = name
            end,
        })
    elseif shuffleBox.AddKeyPicker then
        -- fallback if Label:AddKeyPicker unavailable
        shuffleBox:AddKeyPicker("ShuffleReload_HK", {
            Text = "Shuffle Reload",
            Default = "None",
            Mode = "Toggle",
            SyncToggleState = false,
            ChangedCallback = function(key)
                local name = typeof(key) == "EnumItem" and key.Name or tostring(key or "None")
                if name == "" or name == "nil" then name = "None" end
                SilentAimSettings.Hotkeys["ShuffleReload"] = name
            end,
        })
    end
    registerHotkeyAction("ShuffleReload", function()
        if getgenv().ShuffleReload then
            getgenv().ShuffleReload()
        end
    end)

    -- PLAYER
    local pl = Tabs.Player:AddLeftGroupbox("Character")
    addToggle(pl, "PL_Kor", "Korblox", SilentAimSettings.KorbloxEnabled, function(v)
        SilentAimSettings.KorbloxEnabled = v
        local c = LocalPlayer.Character
        if v and c then applyKorblox(c) end
    end)
    addToggle(pl, "PL_Head", "Headless", SilentAimSettings.HeadlessEnabled, function(v)
        SilentAimSettings.HeadlessEnabled = v
        local c = LocalPlayer.Character
        if v and c then applyHeadless(c) end
    end)
    addToggle(pl, "PL_AntiInvis", "Anti Invisible", SilentAimSettings.AntiInvisibleEnabled == true, function(v)
        SilentAimSettings.AntiInvisibleEnabled = v == true
        -- re-scan currently playing tracks when enabled
        if v then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character then
                    local hum = plr.Character:FindFirstChildOfClass("Humanoid")
                    local animator = hum and hum:FindFirstChildOfClass("Animator")
                    if animator then
                        for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
                            watchAnimationTrack(track)
                        end
                    end
                end
            end
        end
    end)
    pl:AddLabel("Noclip Punch — F (PC only)")

    local we = Tabs.Player:AddRightGroupbox("Teleports")
    we:AddButton({ Text = "TP Criminal Base", Func = function() getgenv().NoctyraTeleports.CriminalBase() end })
    we:AddButton({ Text = "TP Yard", Func = function() getgenv().NoctyraTeleports.Yard() end })
    we:AddButton({ Text = "TP Cafeteria", Func = function() getgenv().NoctyraTeleports.Cafeteria() end })
    we:AddButton({ Text = "TP Gate", Func = function() getgenv().NoctyraTeleports.Gate() end })
    we:AddButton({ Text = "TP Armory", Func = function() getgenv().NoctyraTeleports.Armory() end })

    -- Macros (Lua approximations — not ORB OS macros)
    local mac = Tabs.Player:AddLeftGroupbox("Macros")
    mac:AddLabel("In-game helpers · not OS freeze/lag")

    -- Sprint mode exclusive toggles
    do
        local modes = { "Off", "Toggle", "Always" }
        local ids = {}
        local lock = false
        local function setMode(m)
            SilentAimSettings.MacroSprintMode = m
            if m ~= "Toggle" then SilentAimSettings.MacroSprintActive = (m == "Always") end
            if getgenv().NoctyraMacros and getgenv().NoctyraMacros.ApplySprint then
                getgenv().NoctyraMacros.ApplySprint()
            end
        end
        for i, name in ipairs(modes) do
            local idx = "MAC_Sprint_" .. i
            ids[name] = idx
            addToggle(mac, idx, "Sprint · " .. name, (SilentAimSettings.MacroSprintMode or "Off") == name, function(v)
                if lock then return end
                if v then
                    lock = true
                    setMode(name)
                    for other, otherIdx in pairs(ids) do
                        if other ~= name then
                            local t = Library.Toggles and Library.Toggles[otherIdx]
                            if t and t.SetValue then pcall(function() t:SetValue(false) end) end
                        end
                    end
                    lock = false
                else
                    if (SilentAimSettings.MacroSprintMode or "Off") == name then
                        lock = true
                        local t = Library.Toggles and Library.Toggles[idx]
                        if t and t.SetValue then pcall(function() t:SetValue(true) end) end
                        lock = false
                    end
                end
            end)
        end
    end

    SilentAimSettings.Hotkeys["MacroSprint"] = SilentAimSettings.Hotkeys["MacroSprint"] or "None"
    local sprintLbl = mac:AddLabel("Sprint Toggle Key")
    if sprintLbl and sprintLbl.AddKeyPicker then
        sprintLbl:AddKeyPicker("MacroSprint_HK", {
            Text = "Hotkey", Default = "None", Mode = "Press", SyncToggleState = false,
            Callback = function()
                if getgenv().NoctyraMacros then getgenv().NoctyraMacros.ToggleSprint() end
            end,
            ChangedCallback = function(key)
                local name = typeof(key) == "EnumItem" and key.Name or tostring(key or "None")
                if name == "" or name == "nil" then name = "None" end
                SilentAimSettings.Hotkeys["MacroSprint"] = name
            end,
        })
    end
    registerHotkeyAction("MacroSprint", function()
        if getgenv().NoctyraMacros then getgenv().NoctyraMacros.ToggleSprint() end
    end)

    addToggleHK(mac, "MAC_Spin", "Spin (camera)", SilentAimSettings.MacroSpinEnabled == true, function(v)
        if v then
            if getgenv().NoctyraMacros then getgenv().NoctyraMacros.StartSpin() end
        else
            if getgenv().NoctyraMacros then getgenv().NoctyraMacros.StopSpin() end
        end
    end, "MacroSpin")

    mac:AddSlider("MAC_SpinSpeed", {
        Text = "Spin Speed",
        Default = tonumber(SilentAimSettings.MacroSpinSpeed) or 20,
        Min = 5, Max = 80, Rounding = 0,
        Callback = function(v) SilentAimSettings.MacroSpinSpeed = v end,
    })

    SilentAimSettings.Hotkeys["MacroRotation"] = SilentAimSettings.Hotkeys["MacroRotation"] or "None"
    local rotLbl = mac:AddLabel("Rotation 180")
    if rotLbl and rotLbl.AddKeyPicker then
        rotLbl:AddKeyPicker("MacroRotation_HK", {
            Text = "Hotkey", Default = "None", Mode = "Press", SyncToggleState = false,
            Callback = function()
                if getgenv().NoctyraMacros then getgenv().NoctyraMacros.Rotation() end
            end,
            ChangedCallback = function(key)
                local name = typeof(key) == "EnumItem" and key.Name or tostring(key or "None")
                if name == "" or name == "nil" then name = "None" end
                SilentAimSettings.Hotkeys["MacroRotation"] = name
            end,
        })
    end
    registerHotkeyAction("MacroRotation", function()
        if getgenv().NoctyraMacros then getgenv().NoctyraMacros.Rotation() end
    end)

    SilentAimSettings.Hotkeys["MacroAutoCombo"] = SilentAimSettings.Hotkeys["MacroAutoCombo"] or "None"
    local acLbl = mac:AddLabel("Auto Combo")
    if acLbl and acLbl.AddKeyPicker then
        acLbl:AddKeyPicker("MacroAutoCombo_HK", {
            Text = "Hotkey", Default = "None", Mode = "Press", SyncToggleState = false,
            Callback = function()
                if getgenv().NoctyraMacros then getgenv().NoctyraMacros.AutoCombo() end
            end,
            ChangedCallback = function(key)
                local name = typeof(key) == "EnumItem" and key.Name or tostring(key or "None")
                if name == "" or name == "nil" then name = "None" end
                SilentAimSettings.Hotkeys["MacroAutoCombo"] = name
            end,
        })
    end
    registerHotkeyAction("MacroAutoCombo", function()
        if getgenv().NoctyraMacros then getgenv().NoctyraMacros.AutoCombo() end
    end)

    mac:AddSlider("MAC_ACDelay", {
        Text = "Combo Delay x100",
        Default = math.floor((tonumber(SilentAimSettings.MacroAutoComboDelay) or 0.08) * 100),
        Min = 2, Max = 30, Rounding = 0,
        Callback = function(v) SilentAimSettings.MacroAutoComboDelay = v / 100 end,
    })

    addToggle(mac, "MAC_SmartCrouch", "Smart Crouch (reload on Ctrl/C)", SilentAimSettings.MacroSmartCrouch == true, function(v)
        SilentAimSettings.MacroSmartCrouch = v == true
    end)

    SilentAimSettings.Hotkeys["MacroArmory"] = SilentAimSettings.Hotkeys["MacroArmory"] or "None"
    local arLbl = mac:AddLabel("Armory Glitch")
    if arLbl and arLbl.AddKeyPicker then
        arLbl:AddKeyPicker("MacroArmory_HK", {
            Text = "Hotkey", Default = "None", Mode = "Press", SyncToggleState = false,
            Callback = function()
                if getgenv().NoctyraMacros then getgenv().NoctyraMacros.ArmoryGlitch() end
            end,
            ChangedCallback = function(key)
                local name = typeof(key) == "EnumItem" and key.Name or tostring(key or "None")
                if name == "" or name == "nil" then name = "None" end
                SilentAimSettings.Hotkeys["MacroArmory"] = name
            end,
        })
    end
    registerHotkeyAction("MacroArmory", function()
        if getgenv().NoctyraMacros then getgenv().NoctyraMacros.ArmoryGlitch() end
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

    local gunSounds = Tabs.Visuals:AddRightGroupbox("Weapon Sounds")
    gunSounds:AddLabel("Gun Pack (one at a time)")
    -- same toggle-list pattern as Fast Switch gun selection (exclusive)
    do
        local packItems = { "None", "Silenced Shot", "Bubble Shot", "Laser Shot", "Dart Gun", "Energy Shot", "Neverlose" }
        local packIds = {}
        local packLock = false
        local function getPack()
            return CurrentSoundPack or "None"
        end
        local function setPack(name)
            if name == "None" then
                setWeaponSoundPack("None")
            else
                setWeaponSoundPack(name)
            end
        end
        for i, name in ipairs(packItems) do
            local idx = "WPN_Pack_" .. i
            packIds[name] = idx
            addToggle(gunSounds, idx, name, getPack() == name, function(v)
                if packLock then return end
                if v then
                    packLock = true
                    setPack(name)
                    for otherName, otherIdx in pairs(packIds) do
                        if otherName ~= name then
                            local t = Library.Toggles and Library.Toggles[otherIdx]
                            if t and t.SetValue then
                                pcall(function() t:SetValue(false) end)
                            end
                        end
                    end
                    packLock = false
                else
                    if getPack() == name then
                        packLock = true
                        local t = Library.Toggles and Library.Toggles[idx]
                        if t and t.SetValue then
                            pcall(function() t:SetValue(true) end)
                        end
                        packLock = false
                    end
                end
            end)
        end
    end

    -- WORLD
    local world = Tabs.World:AddLeftGroupbox("Environment")
    addToggle(world, "NoFog", "Remove Fog", SilentAimSettings.RemoveFog, function(v)
        SilentAimSettings.RemoveFog = v; applyFog()
    end)
    addToggle(world, "SkyOn", "Custom Skybox", SilentAimSettings.CustomSkybox, function(v)
        SilentAimSettings.CustomSkybox = v; applySkybox()
    end)
    world:AddDropdown("SkyN", {
        Text = "Skybox",
        Values = { "None", "Nebula" },
        Default = SilentAimSettings.SkyboxName or "None",
        Callback = function(v) if typeof(v) == "string" then SilentAimSettings.SkyboxName = v; applySkybox() end end,
    })
    addToggle(world, "Grad", "World Gradient", SilentAimSettings.WorldGradient, function(v)
        SilentAimSettings.WorldGradient = v; applyWorldGradient()
    end)

    -- SETTINGS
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
            stopNoclipPunch(); stopFastSwitch()
            for _, p in ipairs(Players:GetPlayers()) do removeESPData(p) end
            pcall(function() Library:Unload() end)
            print("NOCTYRA HUB unloaded.")
        end,
    })

    Library:Notify({ Title = "NOCTYRA HUB", Description = "noctyra · loaded", Time = 4 })
    return Library
end

Library = loadUI()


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
    -- Silent Aim key is blank by default (set on toggle KeyPicker)
    if input.KeyCode == Enum.KeyCode.RightShift then
        pcall(function() if Library and Library.Toggle then Library:Toggle() end end)
    end
    -- Fast Switch bind is blank by default; set via UI KeyPicker
    -- Noclip Punch key is blank by default (set on toggle KeyPicker)
    -- Noctyra Hub noclip punch: F on PC only (no toggle, no blank keybind)
    if input.KeyCode == Enum.KeyCode.F and not IS_MOBILE then
        doNoclipPunch()
    end
    if input.KeyCode == Enum.KeyCode.End then
        UserInputService.MouseIconEnabled = originalMouseIconEnabled
        pcall(function() if cursorOuter then cursorOuter:Remove() end end)
        pcall(function() if cursorInner then cursorInner:Remove() end end)
        if cursorConnection then cursorConnection:Disconnect() end
        
        pcall(function() if Library and Library.Unload then Library:Unload() end end)
        pcall(function() fov_circle:Remove() end)
        pcall(function() mouse_box:Remove() end)
        stopNoclipPunch()
        stopFastSwitch()
        for _, p in ipairs(Players:GetPlayers()) do removeESPData(p) end
        print("NOCTYRA HUB unloaded.")
    end
end)

task.spawn(function()
    RenderStepped:Connect(function()
        if SilentAimSettings.ShowSilentAimTarget and SilentAimSettings.Enabled then
            if currentTarget and currentTarget.Parent then
                local Root = currentTarget.Parent and currentTarget.Parent.PrimaryPart or currentTarget
                local screenPos, on = getPositionOnScreen(Root.Position)
                mouse_box.Visible = on
                mouse_box.Position = screenPos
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

local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(...)
    local Method = getnamecallmethod()
    local Args = {...}
    local self = Args[1]

    if Method == "Play" and not checkcaller() then
        local ok, isSoundClass = pcall(function() return self.ClassName == "Sound" end)
        if ok and isSoundClass then
            local tool = self.Parent and self.Parent.Parent
            local localChar = LocalPlayer.Character
            if localChar and tool and tool.Parent == localChar and tool.ClassName == "Tool" and tool:GetAttribute("ToolType") == "Gun" then
                pcall(function()
                    local soundClone = self:Clone()
                    soundClone.Parent = Camera
                    soundClone.Playing = true
                    task.delay(5, function() pcall(function() soundClone:Destroy() end) end)
                end)
                return
            end
        end
    end

    -- Silent aim: Precision CalculateChance + Spent redirect on currentTarget
    -- Chance rolls only on the selected method after ValidateArguments (Precision style)
    if SilentAimSettings.Enabled and self == workspace and not checkcaller() and not AutoShootRaycastInProgress then
        local methodMatch = SilentAimSettings.SilentAimMethod
        local methodLower = typeof(methodMatch) == "string" and methodMatch:lower() or ""

        if Method == "FindPartOnRayWithIgnoreList" and methodMatch == Method then
            if ValidateArguments(Args, ExpectedArguments.FindPartOnRayWithIgnoreList) then
                if CalculateChance(SilentAimSettings.HitChance) == true then
                    local r = Args[2]
                    local NewDir = getRedirectedDirection(r.Origin, r.Direction)
                    if NewDir then
                        Args[2] = Ray.new(r.Origin, NewDir)
                    end
                end
            end
        elseif Method == "FindPartOnRayWithWhitelist" and methodMatch == Method then
            if ValidateArguments(Args, ExpectedArguments.FindPartOnRayWithWhitelist) then
                if CalculateChance(SilentAimSettings.HitChance) == true then
                    local r = Args[2]
                    local NewDir = getRedirectedDirection(r.Origin, r.Direction)
                    if NewDir then
                        Args[2] = Ray.new(r.Origin, NewDir)
                    end
                end
            end
        elseif (Method == "FindPartOnRay" or Method == "findPartOnRay") and methodLower == Method:lower() then
            if ValidateArguments(Args, ExpectedArguments.FindPartOnRay) then
                if CalculateChance(SilentAimSettings.HitChance) == true then
                    local r = Args[2]
                    local NewDir = getRedirectedDirection(r.Origin, r.Direction)
                    if NewDir then
                        Args[2] = Ray.new(r.Origin, NewDir)
                    end
                end
            end
        elseif Method == "Raycast" and methodMatch == Method then
            if ValidateArguments(Args, ExpectedArguments.Raycast) then
                if CalculateChance(SilentAimSettings.HitChance) == true then
                    local o = Args[2]
                    local d = Args[3]
                    local NewDir = getRedirectedDirection(o, d)
                    if NewDir then
                        Args[3] = NewDir
                    end
                end
            end
        end
    end
    return oldNamecall(unpack(Args))
end))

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

print("NOCTYRA HUB loaded · noctyra")
