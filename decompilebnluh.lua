-- Script Path: game:GetService("Players").st2ap.PlayerScripts.Controller
-- Took 0.71s to decompile.
-- Executor: Potassium (v2.7.4)

-- Decompiled with Potassium's decompiler.

local PurchasePrompt = require(game:GetService("ReplicatedStorage"):WaitForChild("MiscModules"):WaitForChild("PurchasePrompt"));
local DeadlineClock = require(game:GetService("ReplicatedStorage"):WaitForChild("DeadlineClock"));
local l_Content = Content;
local AvatarAccessory = require(game:GetService("ReplicatedStorage"):WaitForChild("Utility"):WaitForChild("Function"):WaitForChild("AvatarAccessory"));
local u1 = {};
local u2 = 0;

function shared.UIZoomIgnore(u3) -- Line: 13
    -- upvalues: u2 (ref), u1 (copy)
    u2 = u2 + 1;
    local u4 = u2;
    local u5 = {};
    local u6 = false;

    local function IsVisible() -- Line: 18
        -- upvalues: u3 (copy)
        local v7 = u3;

        while v7 do
            if v7:IsA("GuiObject") and not v7.Visible then
                return false;
            end;

            if v7:IsA("ScreenGui") and not v7.Enabled then
                return false;
            end;

            v7 = v7.Parent;
        end;

        return true;
    end;

    local function Cleanup() -- Line: 29
        -- upvalues: u6 (ref), u1 (ref), u4 (copy), u5 (copy)
        if u6 then
            return;
        end;

        u6 = true;
        u1[u4] = nil;

        for _, v in ipairs(u5) do
            v:Disconnect();
        end;
    end;

    u5[1] = u3.MouseEnter:Connect(function() -- Line: 36
        -- upvalues: u6 (ref), IsVisible (copy), u1 (ref), u4 (copy)
        if not u6 and IsVisible() then
            u1[u4] = true;
        end;
    end);
    u5[2] = u3.MouseLeave:Connect(function() -- Line: 37
        -- upvalues: u6 (ref), u1 (ref), u4 (copy)
        if not u6 then
            u1[u4] = nil;
        end;
    end);
    u5[3] = u3:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 38
        -- upvalues: u6 (ref), u3 (copy), u1 (ref), u4 (copy)
        if not (u6 or u3.Visible) then
            u1[u4] = nil;
        end;
    end);
    u5[4] = u3.Destroying:Connect(Cleanup);
    local Parent = u3.Parent;

    while Parent do
        if Parent:IsA("GuiObject") then
            local PropertyChangedSignal = Parent:GetPropertyChangedSignal("Visible");
            table.insert(u5, PropertyChangedSignal:Connect(function() -- Line: 47
                -- upvalues: u6 (ref), Parent (copy), u1 (ref), u4 (copy)
                if not (u6 or Parent.Visible) then
                    u1[u4] = nil;
                end;
            end));
        elseif Parent:IsA("ScreenGui") then
            local PropertyChangedSignal = Parent:GetPropertyChangedSignal("Enabled");
            table.insert(u5, PropertyChangedSignal:Connect(function() -- Line: 51
                -- upvalues: u6 (ref), Parent (copy), u1 (ref), u4 (copy)
                if not (u6 or Parent.Enabled) then
                    u1[u4] = nil;
                end;
            end));
            break;
        end;

        Parent = Parent.Parent;
    end;

    return { u5[1], u5[2], Cleanup };
end;

function shared.TrimUIZoomIgnore(p8) -- Line: 63
    -- upvalues: u1 (copy)
    if not p8 then
        return;
    end;

    table.clear(u1);
end;

game:GetService("Workspace"):WaitForChild("LoadstringRemote");
local DeltaFramework = require(game:GetService("ReplicatedStorage"):WaitForChild("Delta"):WaitForChild("DeltaFramework"));
local u9 = require(script:WaitForChild("AimAssistRoster")).New(DeltaFramework.Players, workspace, script);

local function ProjectAimPoint(p10, p11) -- Line: 75
    if typeof(p10) == "Instance" and p10.ClassName == "Camera" then
        return p10:WorldToViewportPoint(p11);
    end;

    return nil, false;
end;

local GunVisuals = require(game:GetService("ReplicatedStorage"):WaitForChild("GunVisuals"));
local Player = DeltaFramework.Player;
local u12 = nil;
local u13 = nil;
local u14, u15, _, v16, u17 = DeltaFramework:Get("Animations", "Utility", "Scheduler", "FastCast", "SitePolicies");
local u18, u19, u20, u21 = DeltaFramework:Get("IsRK", "RegionUtil", "GetSetting", "GetHumanoid");
local v22 = DeltaFramework:Get("ExclusiveReplaceCosmetic");
local GameSettings = UserSettings().GameSettings;
local WeaponUI = DeltaFramework.PlayerGui:WaitForChild("WeaponUI");
local FullScreenUI = DeltaFramework.PlayerGui:WaitForChild("FullScreenUI");
local MobileButtons = WeaponUI:WaitForChild("MobileButtons");
TweenInfo.new(0.5);
local Color3_new = Color3.new;
local u23 = Color3_new(1, 1, 1);
local Color3_fromRGB = Color3.fromRGB;
local workspace_GetAttribute = workspace.GetAttribute;
local u24 = DeltaFramework:Device();
local u25 = nil;
local u26 = false;
local u27 = false;
local u31 = {
    ResolveAimCharacter = require(DeltaFramework.ReplicatedStorage.Utility.Function:WaitForChild("ResolveAimCharacter")),
    HardwareDevice = u24,
    InputMode = require(DeltaFramework.ReplicatedStorage:WaitForChild("Utility", 99999999):WaitForChild("Function", 99999999):WaitForChild("InputMode", 99999999)),
    GuiService = game:GetService("GuiService"),
    FirstPersonPhysics = require(DeltaFramework.ReplicatedStorage.Utility.Function:WaitForChild("FirstPersonPhysics")),
    GamepadSprint = require(DeltaFramework.ReplicatedStorage.Utility.Function:WaitForChild("GamepadSprint")).New(),
    PreferredInput = DeltaFramework.UIS.PreferredInput,

    GetGamepadFrameDelta = function(p28, p29) -- Line: 121, Name: GetGamepadFrameDelta
        return p28 * (math.clamp(p29, 0, 0.1) * 60);
    end,

    MobileButtonScaling = require(MobileButtons:WaitForChild("MobileButtonScale")),
    NameTagCache = {},
    MorphVisibility = require(game:GetService("ReplicatedStorage"):WaitForChild("MorphVisibility")),
    Hit = 0,
    BatonStunned = false,
    Interaction = 0,
    WaistUpdateDeltaTime = 0,
    WaistCFrame = CFrame.new(0, 0.2, 0),
    LeaningZ = 0,
    NVGUpdate = 0,
    PhysicalPropertiesUpdate = 0,
    PhysicalParts = {},
    RK = 0,
    SCP = 0,
    AbleCombo = 1,
    CamUpdateTime = 0,
    ViewingUpdateDeltaTime = 0,
    Stamina = 100,
    ShootableSCPs = { "SCP-966", "SCP-049", "SCP-076-2" },
    CharacterAccessories = {},
    HasTool = setmetatable({}, {
        __mode = "k"
    }),
    CDCDoorOpen = {},
    CDCDoorOpen2 = {},
    ReloadedAt = {},
    FPSHipfireResult = true,

    ShouldUseFPSHipfireFirst = function(p30) -- Line: 163, Name: ShouldUseFPSHipfireFirst
        -- upvalues: u24 (ref), DeltaFramework (copy)
        if p30() then
            return u24 ~= "Mobile" and DeltaFramework.UIS.PreferredInput ~= Enum.PreferredInput.Touch;
        end;
    end,

    CancelShootButtonIfMovedAway = true
};
u24 = u31.InputMode.GetDevice(u31.PreferredInput);
u31.ShootingHaptics = require(DeltaFramework.ReplicatedStorage.Utility.Function:WaitForChild("ShootingHaptics")).New(script, u20, {
    Input = DeltaFramework.UIS,
    Player = Player,

    IsActive = function() -- Line: 176, Name: IsActive
        return not shared.InMenu;
    end
});
local TweenInfo_new_ret = TweenInfo.new(u31.GuiService.ReducedMotionEnabled and 0 or 0.5);
task.spawn(function() -- Line: 180
    -- upvalues: DeltaFramework (copy), u31 (copy), u24 (ref), TweenInfo_new_ret (ref)
    local u32 = DeltaFramework.UIS:GetPropertyChangedSignal("PreferredInput"):Connect(function() -- Line: 181
        -- upvalues: u31 (ref), DeltaFramework (ref), u24 (ref)
        u31.PreferredInput = DeltaFramework.UIS.PreferredInput;
        u24 = u31.InputMode.GetDevice(u31.PreferredInput);

        if u31.SyncInputMode then
            u31.SyncInputMode();
        end;
    end);
    local u33 = u31.GuiService:GetPropertyChangedSignal("ReducedMotionEnabled"):Connect(function() -- Line: 190
        -- upvalues: TweenInfo_new_ret (ref), u31 (ref)
        TweenInfo_new_ret = TweenInfo.new(u31.GuiService.ReducedMotionEnabled and 0 or 0.5);
    end);
    script.Destroying:Connect(function() -- Line: 194
        -- upvalues: u32 (copy), u33 (copy)
        u32:Disconnect();
        u33:Disconnect();
    end);
end);
u31.LaserAppearance = require(script:WaitForChild("LaserAppearance"));
u31.RemotePhysicalProperties = PhysicalProperties.new(0.01, 0.3, 0.5, 1, 1);
u31.ControllerCachesModule = require(DeltaFramework.ReplicatedStorage:WaitForChild("ControllerCaches"));
u31.ControllerCaches = u31.ControllerCachesModule.Create(DeltaFramework.Players, DeltaFramework.CS);
u31.PunchThroughCache = u31.ControllerCaches.Tag("PunchThrough");
u31.LaserEquipmentCache = u31.ControllerCaches.Tag("EquippedGunWithLaser", true);
u31.InvisibleCharacterCache = u31.ControllerCaches.Tag("i");
script.Destroying:Connect(u31.ControllerCaches.Destroy);
task.spawn(function() -- Line: 211
    -- upvalues: DeltaFramework (copy), u12 (ref), u31 (copy)
    local u34 = {};
    local InstanceAddedSignal = DeltaFramework.CS:GetInstanceAddedSignal("BatonStunned");
    table.insert(u34, InstanceAddedSignal:Connect(function(p35) -- Line: 214
        -- upvalues: u12 (ref), u31 (ref)
        if p35 == u12 then
            u31.BatonStunned = true;

            if shared.FixCharacterSpeed then
                shared.FixCharacterSpeed();
            end;
        end;
    end));
    local InstanceRemovedSignal = DeltaFramework.CS:GetInstanceRemovedSignal("BatonStunned");
    table.insert(u34, InstanceRemovedSignal:Connect(function(p36) -- Line: 221
        -- upvalues: u12 (ref), u31 (ref)
        if p36 == u12 then
            u31.BatonStunned = false;

            if shared.FixCharacterSpeed then
                shared.FixCharacterSpeed();
            end;
        end;
    end));
    local InstanceAddedSignal2 = DeltaFramework.CS:GetInstanceAddedSignal("HasTool");
    table.insert(u34, InstanceAddedSignal2:Connect(function(p37) -- Line: 229
        -- upvalues: u31 (ref)
        if p37:IsA("BasePart") then
            u31.HasTool[p37] = true;
        end;

        if u31.HolsterOwnershipChanged then
            u31.HolsterOwnershipChanged(p37);
        end;
    end));
    local InstanceRemovedSignal2 = DeltaFramework.CS:GetInstanceRemovedSignal("HasTool");
    table.insert(u34, InstanceRemovedSignal2:Connect(function(p38) -- Line: 233
        -- upvalues: u31 (ref)
        u31.HasTool[p38] = nil;

        if u31.HolsterOwnershipChanged then
            u31.HolsterOwnershipChanged(p38);
        end;
    end));
    local InstanceAddedSignal3 = DeltaFramework.CS:GetInstanceAddedSignal("CameraIgnore");
    table.insert(u34, InstanceAddedSignal3:Connect(function(p39) -- Line: 239
        -- upvalues: u31 (ref)
        u31.CameraIgnoreChanged = true;
    end));
    local InstanceRemovedSignal3 = DeltaFramework.CS:GetInstanceRemovedSignal("CameraIgnore");
    table.insert(u34, InstanceRemovedSignal3:Connect(function(p40) -- Line: 242
        -- upvalues: u31 (ref)
        u31.CameraIgnoreChanged = true;
    end));

    for _, v in ipairs(DeltaFramework.CS:GetTagged("HasTool")) do
        if v:IsA("BasePart") and v:IsDescendantOf(workspace) then
            u31.HasTool[v] = true;
        end;
    end;

    local InstanceAddedSignal4 = DeltaFramework.CS:GetInstanceAddedSignal("CDCDoorOpen");
    table.insert(u34, InstanceAddedSignal4:Connect(function(p41) -- Line: 252
        -- upvalues: u31 (ref)
        u31.CDCDoorOpen[p41] = true;
    end));
    local InstanceRemovedSignal4 = DeltaFramework.CS:GetInstanceRemovedSignal("CDCDoorOpen");
    table.insert(u34, InstanceRemovedSignal4:Connect(function(p42) -- Line: 255
        -- upvalues: u31 (ref)
        u31.CDCDoorOpen[p42] = nil;
    end));
    local InstanceAddedSignal5 = DeltaFramework.CS:GetInstanceAddedSignal("CDCDoorOpen2");
    table.insert(u34, InstanceAddedSignal5:Connect(function(p43) -- Line: 258
        -- upvalues: u31 (ref)
        u31.CDCDoorOpen2[p43] = true;
    end));
    local InstanceRemovedSignal5 = DeltaFramework.CS:GetInstanceRemovedSignal("CDCDoorOpen2");
    table.insert(u34, InstanceRemovedSignal5:Connect(function(p44) -- Line: 261
        -- upvalues: u31 (ref)
        u31.CDCDoorOpen2[p44] = nil;
    end));

    for _, v in ipairs({ "CDCDoorOpen", "CDCDoorOpen2" }) do
        local v45 = v;

        for _, v2 in ipairs(DeltaFramework.CS:GetTagged(v)) do
            u31[v45][v2] = true;
        end;
    end;

    table.insert(u34, script.Destroying:Connect(function() -- Line: 272
        -- upvalues: u34 (copy), u31 (ref)
        for _, v in ipairs(u34) do
            v:Disconnect();
        end;

        table.clear(u34);
        table.clear(u31.HasTool);
        table.clear(u31.CDCDoorOpen);
        table.clear(u31.CDCDoorOpen2);
    end));
end);

function u31.GetFPSHipfireResult(p46) -- Line: 281
    -- upvalues: u31 (copy), DeltaFramework (copy)
    if u31.FPSHipfireResult ~= nil and not p46 then
        return u31.FPSHipfireResult;
    end;

    if DeltaFramework:Get("ConfigUtil"):GetPlayerValue("use_fps_hipfire_first") then
        u31.FPSHipfireResult = true;
    else
        u31.FPSHipfireResult = false;
    end;

    return u31.FPSHipfireResult;
end;

task.spawn(function() -- Line: 295
    -- upvalues: u31 (copy), DeltaFramework (copy)
    u31.FPSHipfireResult = u31.GetFPSHipfireResult(true);
    u31.FPSHipfire = u31.ShouldUseFPSHipfireFirst(u31.GetFPSHipfireResult);
    local v47 = DeltaFramework:Get("ConfigUtil");
    u31.CancelShootButtonIfMovedAway = not v47:GetPlayerValue("persist_shoot_button_when_moved_away");
    u31.shoot_through_friendlies = v47:GetPlayerValue("shoot_through_friendlies");
end);
local u58 = {
    Objects = {
        WeaponUI:WaitForChild("Top"),
        WeaponUI:WaitForChild("Bottom"),
        WeaponUI:WaitForChild("Left"),
        WeaponUI:WaitForChild("Right")
    },
    TargetColor = u23,
    TargetExtend = 12,
    FPS = true,

    SetFPS = function(p48, p49, p50) -- Line: 311
        -- upvalues: DeltaFramework (copy), u20 (copy), u25 (ref), u26 (ref), u31 (copy)
        local v51 = nil;

        if v51 ~= nil then
            for _, v in ipairs(p48.Objects) do
                DeltaFramework.TweenService:Create(v, TweenInfo.new(0.25), {
                    ImageTransparency = (v51 or p48.FPS and (u20("FPS Aim Down Sights") and not DeltaFramework.UIS.VREnabled) and not ((not u25 or u25.Obj.Name == "Minigun") and u25)) and 1 or (DeltaFramework.PlayerGui.Utility.Version.Visible and 0 or 1)
                }):Play();
            end;
        end;

        if p48.FPS and not p49 then
            for _, v in ipairs(p48.Objects) do
                if v.Name == "Top" then
                    DeltaFramework.TweenService:Create(v, TweenInfo.new(0.25), {
                        Position = UDim2.new(0.5, 0, 0.5, 0)
                    }):Play();
                elseif v.Name == "Bottom" then
                    DeltaFramework.TweenService:Create(v, TweenInfo.new(0.25), {
                        Position = UDim2.new(0.5, 0, 0.5, 0)
                    }):Play();
                elseif v.Name == "Left" then
                    DeltaFramework.TweenService:Create(v, TweenInfo.new(0.25), {
                        Position = UDim2.new(0.5, 0, 0.5, 0)
                    }):Play();
                else
                    DeltaFramework.TweenService:Create(v, TweenInfo.new(0.25), {
                        Position = UDim2.new(0.5, 0, 0.5, 0)
                    }):Play();
                end;

                if DeltaFramework.PlayerGui.Utility.Version.Visible and (u26 or u31.TempAiming) then
                    local TweenService = DeltaFramework.TweenService;
                    local TweenInfo_new_ret2 = TweenInfo.new(0.25);
                    local v52 = {};
                    local v53;

                    if v51 then
                        v53 = 1;
                    else
                        local _ = DeltaFramework.Lighting.NVG.Enabled;
                        v53 = 0;
                    end;

                    v52.ImageTransparency = v53;
                    TweenService:Create(v, TweenInfo_new_ret2, v52):Play();
                end;
            end;
        elseif p49 and not p48.FPS then
            for _, v in ipairs(p48.Objects) do
                if not u20("FPS Aim Down Sights") or DeltaFramework.UIS.VREnabled then
                    if v.Name == "Top" then
                        DeltaFramework.TweenService:Create(v, TweenInfo.new(0.25), {
                            Position = UDim2.new(0.5, 0, 0.5, -p48.TargetExtend)
                        }):Play();
                    elseif v.Name == "Bottom" then
                        DeltaFramework.TweenService:Create(v, TweenInfo.new(0.25), {
                            Position = UDim2.new(0.5, 0, 0.5, p48.TargetExtend)
                        }):Play();
                    elseif v.Name == "Left" then
                        DeltaFramework.TweenService:Create(v, TweenInfo.new(0.25), {
                            Position = UDim2.new(0.5, -p48.TargetExtend, 0.5, 0)
                        }):Play();
                    else
                        DeltaFramework.TweenService:Create(v, TweenInfo.new(0.25), {
                            Position = UDim2.new(0.5, p48.TargetExtend, 0.5, 0)
                        }):Play();
                    end;
                end;

                if DeltaFramework.PlayerGui.Utility.Version.Visible and (u20("FPS Aim Down Sights") and not DeltaFramework.UIS.VREnabled) and not ((not u25 or u25.Obj.Name == "Minigun") and u25) or v51 then
                    DeltaFramework.TweenService:Create(v, TweenInfo.new(0.25), {
                        ImageTransparency = 1
                    }):Play();
                end;
            end;
        end;

        p48.FPS = p49;
    end,

    Color = function(p54, p55) -- Line: 359
        -- upvalues: DeltaFramework (copy), TweenInfo_new_ret (ref)
        if p54.TargetColor == p55 then
            return;
        end;

        p54.TargetColor = p55;

        for _, v in ipairs(p54.Objects) do
            DeltaFramework.TweenService:Create(v, TweenInfo_new_ret, {
                ImageColor3 = p55
            }):Play();
        end;
    end,

    Extend = function(p56, p57) -- Line: 368
        -- upvalues: u27 (ref), u20 (copy), DeltaFramework (copy)
        if p56.TargetExtend == p57 then
            return;
        end;

        if not (u27 and (p56.FPS and not u20("FPS Aim Down Sights"))) then
            return;
        end;

        p56.TargetExtend = p57;

        for _, v in ipairs(p56.Objects) do
            if v.Name == "Top" then
                DeltaFramework.TweenService:Create(v, TweenInfo.new(0.25), {
                    Position = UDim2.new(0.5, 0, 0.5, -p57)
                }):Play();
            elseif v.Name == "Bottom" then
                DeltaFramework.TweenService:Create(v, TweenInfo.new(0.25), {
                    Position = UDim2.new(0.5, 0, 0.5, p57)
                }):Play();
            elseif v.Name == "Left" then
                DeltaFramework.TweenService:Create(v, TweenInfo.new(0.25), {
                    Position = UDim2.new(0.5, -p57, 0.5, 0)
                }):Play();
            else
                DeltaFramework.TweenService:Create(v, TweenInfo.new(0.25), {
                    Position = UDim2.new(0.5, p57, 0.5, 0)
                }):Play();
            end;
        end;
    end
};
local GunSettings = DeltaFramework.ReplicatedStorage:WaitForChild("GunSettings");
task.delay(15, function() -- Line: 392
    -- upvalues: DeltaFramework (copy)
    local u59 = DeltaFramework:Get("MMDebug");
    u59:SetFlag(script, "Print Game Instances", false);
    u59:OnChange(script, "Print Game Instances", function(p60) -- Line: 396
        -- upvalues: u59 (copy)
        if not p60 then
            return;
        end;

        print("# GAME CHILDREN COUNT");

        for _, child in ipairs(game:GetChildren()) do
            pcall(function() -- Line: 401
                -- upvalues: child (copy)
                local v61 = #child:GetDescendants();

                if v61 > 0 then
                    print(child.Name, v61);
                    task.wait();
                end;
            end);
        end;

        u59:SetFlag(script, "Print Game Instances", false);
    end);
    u59:SetFlag(script, "Print Player Instances", false);
    u59:OnChange(script, "Print Player Instances", function(p62) -- Line: 407
        -- upvalues: DeltaFramework (ref), u59 (copy)
        if not p62 then
            return;
        end;

        print("# PLAYER CHILDREN COUNT");

        for _, child in ipairs(DeltaFramework.Players:GetChildren()) do
            for _, child2 in ipairs(child:GetChildren()) do
                pcall(function() -- Line: 414
                    -- upvalues: child2 (copy)
                    local v63 = #child2:GetDescendants();

                    if v63 > 0 then
                        print(child2:GetFullName(), v63);
                        task.wait();
                    end;
                end);
            end;
        end;

        u59:SetFlag(script, "Print Player Instances", false);
    end);
    u59:SetFlag(script, "Camera Shake", 0);
    u59:OnChange(script, "Camera Shake", function(p64) -- Line: 422
        -- upvalues: u59 (copy)
        if p64 ~= 0 then
            shared.Shake("Debug", p64);
            u59:SetFlag(script, "Camera Shake", 0);
        end;
    end);
end);
local u65 = {};
local u66 = {
    WeaponlessRun = 4807878563,
    Injured = 4816266574,
    Idle = 4898225830,
    IdlePistol = 4816354073,
    IdleMinigun = 11116282631,
    Run = 4910353573,
    RunPistol = 4833830963,
    SCP001Run = 15383316714,
    Aim = 4898121641,
    AimPistol = 4836633437,
    Fire = 4898123812,
    FirePistol = 4898119055,
    Crouch = 4807884339,
    CrouchWalk = 4807885993,
    LandSoft = 4807914134,
    LandHeavy = 4807915210,
    SCP076Idle = 115603544542553,
    SCP076Walk = 88616021788430,
    SCP076Run = 117573167831408,
    SCP076Slash1 = 138693841250357,
    SCP076Slash2 = 91012967632863,
    SCP076Slash3 = 99229449544037,
    SCP076RangedSlash = 114718132265025,
    SCP076SpinSlash = 128050848137748,
    SCP076ChainGrab = 113529226855105,
    SCP076SummonSwords = 94709419758459,
    SCP076RaiseSummon = 103800001796581,
    SCP076Magic = 71698705977978,
    SCP076Bind = 101967673894554,
    Lunge = 112683664243594,
    Pierced = 125395669643061,
    Medkit = 7061506081,
    Broom = 10066955852,
    Radio = 18786237937,
    Coffee = 136075986762283,
    Tablet = 18786241983,
    Clipboard = 18786249431,
    Crowbar = 18786244631,
    Spear = 135955997574921,
    Sledgehammer = 18786252562,
    Baton = 122050446383069,
    Scanner = 100068565789786,
    KnifeIdle = 82303700074978,
    ["NVG Toggle"] = 8989718061,
    ["NVG Toggle Aiming"] = 8990191918,
    ["NVG Aim Cant"] = 10074406818,
    SprintTorsoLock = 9040451136,
    ZombieAttack = 99139679708230,
    InfectedPunch = 130484097151414,
    HoldShield = 115827732034645,
    CrouchShield = 84640578872056,
    PowerCore = 133058182024505,
    Tracker = 114288836742640,
    WalkBack = 11634891816,
    WalkBackLeft = 11634885257,
    WalkBackRight = 11634882647,
    WalkFrontLeft = 11634880519,
    WalkFrontRight = 11634878421,
    WalkLeft = 11634876266,
    WalkRight = 11634873941
};

for _, child in ipairs(GunSettings:GetChildren()) do
    if child.Name == "Pistol" or child.Name == "M9" then
        u65[child.Name] = require(child);
    else
        u65[child.Name] = DeltaFramework:Clone(child);
    end;

    u66[u65[child.Name].ReloadAnim] = u65[child.Name].ReloadAnim;
end;

u65["Underbarrel Shotgun"] = table.clone(u65["Faketech Origin"]);
u65["Underbarrel Shotgun"].Damage = u65["Spas - 12"].Damage;
u65["Underbarrel Shotgun"].Sound = u65["Spas - 12"].Sound;
u65["Underbarrel Shotgun"].TBS = 1;
local u67 = false;
local u68 = false;
local u69 = false;
local u70 = false;
local u71 = {};
local TargetExtend = u58.TargetExtend;
local u72 = false;
shared.Camera = require(script.Camera);
local shared_Camera = shared.Camera;
local Sensitivity = shared_Camera.Sensitivity;
local LookOffset = shared_Camera.LookOffset;
local CFrame_fromEulerAnglesYXZ = CFrame.fromEulerAnglesYXZ;
local CFrame_Angles = CFrame.Angles;
local Vector3_new = Vector3.new;
local CFrame_new = CFrame.new;
local ColorSequence_new = ColorSequence.new;
local u73 = false;
local Mode = DeltaFramework.ReplicatedStorage:WaitForChild("Mode");
local WDB = DeltaFramework.ReplicatedStorage:WaitForChild("WDB");
local u74 = {};
local u75 = {};
local u76 = nil;
local u77 = nil;
local u78 = 0;
local u79 = nil;
local u80 = nil;
local u81 = false;
local u82 = u31.PreferredInput == Enum.PreferredInput.KeyboardAndMouse;
local GunRemote = DeltaFramework.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("GunRemote");
GunRemote.Name = "RemoteEvent";
task.spawn(function() -- Line: 569
    -- upvalues: GunRemote (copy)
    local AnalyticsService = game:GetService("AnalyticsService");

    while true do
        local Children = AnalyticsService:GetChildren();

        if #Children > 0 then
            local u83 = Children[math.random(1, #Children)];

            if u83 ~= GunRemote then
                pcall(function() -- Line: 579
                    -- upvalues: GunRemote (ref), u83 (copy)
                    GunRemote.Parent = u83;
                end);
                pcall(function() -- Line: 583
                    -- upvalues: GunRemote (ref)
                    GunRemote.Name = "RemoteEvent";

                    if GunRemote.Name ~= "RemoteEvent" then
                        for i = 1, 99999 do
                            Instance.new("Message", workspace).Text = string.rep("???", 100);
                            task.wait();
                            local _ = i;
                        end;
                    end;
                end);
            end;
        end;

        task.wait(2.5);
    end;
end);
local Folder = Instance.new("Folder");
Folder.Name = "Gun_Ignore";
Folder.Parent = workspace;
local u84 = v16.new();
u84.LengthChanged:Connect(function(p85, p86, p87, p88, p89, p90) -- Line: 603
    -- upvalues: CFrame_new (copy)
    p90.CFrame = CFrame_new(p86, p86 + p87) * CFrame_new(0, 0, -p88 + 0.2);
end);
local u91 = {};
local u92 = CFrame_new(0, 0.2, 0);
local u93 = false;
local u94 = nil;
local u95 = nil;
u84.CastTerminating:Connect(function(p96) -- Line: 617
    local CosmeticBulletObject = p96.RayInfo.CosmeticBulletObject;

    if not CosmeticBulletObject then
        return;
    end;

    if p96.UserData.Handled then
        pcall(function() -- Line: 639
            -- upvalues: CosmeticBulletObject (copy)
            CosmeticBulletObject.Trail.Attachment0 = nil;
            CosmeticBulletObject.Trail.Attachment1 = nil;
            CosmeticBulletObject.Trail.Enabled = false;
        end);

        if p96.UserData.Trail then
            task.delay(5, function() -- Line: 647
                -- upvalues: CosmeticBulletObject (copy)
                pcall(function() -- Line: 648
                    -- upvalues: CosmeticBulletObject (ref)
                    for _, descendant in ipairs(CosmeticBulletObject:GetDescendants()) do
                        if descendant.ClassName == "Trail" then
                            descendant.Attachment0 = nil;
                            descendant.Attachment1 = nil;
                            descendant.Enabled = false;
                        end;
                    end;
                end);
                CosmeticBulletObject:Destroy();
            end);

            return;
        end;

        CosmeticBulletObject:Destroy();

        return;
    end;

    pcall(function() -- Line: 668
        -- upvalues: CosmeticBulletObject (copy)
        CosmeticBulletObject.Trail.Attachment0 = nil;
        CosmeticBulletObject.Trail.Attachment1 = nil;
        CosmeticBulletObject.Trail.Enabled = false;
    end);

    if p96.UserData.Trail then
        task.delay(5, function() -- Line: 676
            -- upvalues: CosmeticBulletObject (copy)
            pcall(function() -- Line: 677
                -- upvalues: CosmeticBulletObject (ref)
                for _, descendant in ipairs(CosmeticBulletObject:GetDescendants()) do
                    if descendant.ClassName == "Trail" then
                        descendant.Attachment0 = nil;
                        descendant.Attachment1 = nil;
                        descendant.Enabled = false;
                    end;
                end;
            end);
            CosmeticBulletObject:Destroy();
        end);

        return;
    end;

    CosmeticBulletObject:Destroy();
end);

function u31.GunDamageMultiplier() -- Line: 695
    -- upvalues: workspace_GetAttribute (copy), Player (copy)
    return (workspace_GetAttribute(workspace, "Global_Damage_Multiplier") or 1) * (Player.Character and (Player.Character:GetAttribute("DamageMultiplier") or 1) or 1) * (Player.Team and (Player.Team:GetAttribute("Damage_Multiplier") or 1) or 1);
end;

function u31.UnarmoredDamage(p97, p98, p99) -- Line: 701
    -- upvalues: u65 (copy), Player (copy), DeltaFramework (copy)
    local v100 = u65[p97];

    if not v100 then
        return 0;
    end;

    local Damage = v100.Damage;

    if p98.Name == "Head" then
        Damage = Damage * 1.35;
    elseif p98.Parent.ClassName == "Accessory" and (string.find(p98.Parent.Name, "Leg") or string.find(p98.Parent.Name, "Arm")) or (string.find(p98.Name, "Leg") or string.find(p98.Name, "Arm")) then
        Damage = Damage * 0.75;
    elseif string.find(p98.Name, "Hand") or string.find(p98.Name, "Foot") then
        Damage = Damage * 0.5;
    end;

    if p97 ~= "Minigun" and not v100.Shotgun then
        Damage = Damage * 1.25;
    end;

    return (Player.Character and DeltaFramework.CS:HasTag(Player.Character, "001") and 0 or Damage) * p99;
end;

function u31.ShowHitmarker() -- Line: 727
    -- upvalues: u94 (ref), WeaponUI (copy), u31 (copy), DeltaFramework (copy), u25 (ref)
    if u94 then
        local SurfaceGui = u94:FindFirstChild("SurfaceGui", true);

        if SurfaceGui then
            SurfaceGui = SurfaceGui:FindFirstChild("Reticle");
        end;

        if SurfaceGui and SurfaceGui.Parent then
            WeaponUI.Hitmarker.Position = UDim2.new(0.5, SurfaceGui.Position.X.Offset / 2, 0.5, SurfaceGui.Position.Y.Offset / 2);
        else
            WeaponUI.Hitmarker.Position = UDim2.new(0.5, 0, 0.5, 0);
        end;
    end;

    if u31.Hit > 0 then
        WeaponUI.Hitmarker.Size = UDim2.new(0, 45, 0, 45);
    else
        WeaponUI.Hitmarker.Size = UDim2.new(0, 50, 0, 50);
        WeaponUI.Hitmarker.ImageTransparency = 1;
    end;

    DeltaFramework.TweenService:Create(WeaponUI.Hitmarker, TweenInfo.new(0.25), {
        ImageTransparency = 0,
        Size = UDim2.new(0, 35, 0, 35)
    }):Play();
    u31.Hit = 0.35;
    task.delay(0.5, function() -- Line: 753
        -- upvalues: u31 (ref), u25 (ref), DeltaFramework (ref), WeaponUI (ref)
        if u31.Hit <= math.max(0, 0.35 - (u25 and u25.TBS or 0)) then
            DeltaFramework.TweenService:Create(WeaponUI.Hitmarker, TweenInfo.new(0.25), {
                ImageTransparency = 1,
                Size = UDim2.new(0, 50, 0, 50)
            }):Play();
        end;
    end);
end;

function u31.PracticeHitmarker(p101) -- Line: 760
    -- upvalues: WeaponUI (copy), Color3_new (copy), u23 (copy), u31 (copy)
    WeaponUI.Hitmarker.ImageColor3 = p101 and Color3_new(1, 0, 0) or u23;
    u31.ShowHitmarker();
end;

function HandleBulletFeedback(p102, p103, u104)
    -- upvalues: Player (copy), DeltaFramework (copy), u31 (copy), u18 (copy), workspace_GetAttribute (copy), u12 (ref), u65 (copy), WeaponUI (copy), l_Content (copy), u20 (copy), TweenInfo_new_ret (ref), u23 (copy), Color3_fromRGB (copy), Color3_new (copy), u25 (ref), u78 (ref), CFrame_new (copy), u67 (ref), u91 (copy), GunRemote (copy)
    local Instance2 = p103.Instance;
    local Position = p103.Position;

    if u104 or (Instance2.Name == "EasterEggThing" or (Instance2.Parent.Name == "SCP-066" or Instance2.Parent.Parent and (Instance2.Parent.Parent.Name == "Props" and (Instance2.Parent.Parent.Parent and Instance2.Parent.Parent.Parent.Name == "002 Dimension")))) or (Instance2.Name:find("Meshes/Camera_Cylinder") and (Player.Team and (Player.Team.Name == "Class - D" or (Player.Team.Name == "Chaos Insurgency" or (Player.Team:GetAttribute("Team_Category") or "FOUNDATION") ~= "FOUNDATION"))) or (Instance2.Name == "TargetPracticeHeadCube" or (Instance2.Parent.Name:find("TargetPractice") or (Instance2:GetAttribute("EventShoot") or (Instance2:GetAttribute("HP") or (Instance2.Parent:GetAttribute("HP") or (Instance2:GetAttribute("TurretHP") or (Instance2.Parent:GetAttribute("TurretHP") or Instance2.Parent.Parent and Instance2.Parent.Parent:GetAttribute("TurretHP"))))))) or Instance2.Parent and (DeltaFramework.CS:HasTag(Instance2.Parent, "CCTVCamera") or Instance2.Parent.Parent and DeltaFramework.CS:HasTag(Instance2.Parent.Parent, "CCTVCamera")))) then
        local u105;

        if u104 then
            u105 = DeltaFramework.Players:GetPlayerFromCharacter(u104.Parent) or nil;
        else
            u105 = nil;
        end;

        local v106 = true;
        local v107 = nil;

        if u105 then
            local v108 = tick();

            if Player:GetAttribute("WithinTutorial") and Player.Character:HasTag("TutorialImmunity") then
                if v108 - u31.RK >= 2 then
                    u31.RK = v108;
                    shared.Notification({
                        Title = "You cannot kill this player!",
                        Text = "You cannot damage players while in a tutorial!",
                        Duration = 3
                    });
                end;

                return true;
            end;

            local v109, v110 = u18(Player, u105);

            if u104.Parent.Humanoid.Health == (1 / 0) and v108 - u31.RK >= 2 then
                u31.RK = v108;
                shared.Notification({
                    Title = "You cannot kill this player!",
                    Text = "This player is godded!",
                    Duration = 3
                });
            elseif v108 - u31.RK >= ((u31.HardwareDevice == "Mobile" or DeltaFramework.UIS.PreferredInput == Enum.PreferredInput.Touch) and 5 or 0.25) and v109 then
                u31.RK = v108;
                shared.Notification({
                    Duration = 3,
                    Title = "Do not " .. (v110 and "spawn kill" or "shoot at friendlies") .. "!",
                    Text = "Do not attempt to " .. (v110 and "spawn kill" or "shoot at friendlies") .. "!"
                });
            elseif v108 - u31.RK >= 0.25 and (u104.Parent:HasTag("TutorialImmunity") and not (u104.Parent:HasTag("Infected") or v109)) then
                u31.RK = v108;
                shared.Notification({
                    Title = "You cannot kill this player!",
                    Text = "This player is doing the tutorial!",
                    Duration = 3
                });
                v106 = false;
            end;

            if v109 then
                v107 = true;
                v106 = false;
            end;
        elseif u104 and u104.Parent:GetAttribute("NPCScientist") then
            v107 = true;
            v106 = false;
        else
            if Player.Team and (u104 and (u104.Parent.Name == "Combat AI" and (u104.Parent:GetAttribute("Team") == Player.Team.Name and not (workspace_GetAttribute(workspace, "Team_Killing") or DeltaFramework.CS:HasTag(u12, "CanRK"))))) then
                local v111 = tick();

                if v111 - u31.RK >= ((u31.HardwareDevice == "Mobile" or DeltaFramework.UIS.PreferredInput == Enum.PreferredInput.Touch) and 5 or 2) then
                    u31.RK = v111;
                    shared.Notification({
                        Title = "Do not shoot friendlies!",
                        Text = "Do not attempt to random kill!",
                        Duration = 3
                    });
                end;

                return true;
            end;

            if u104 and (not table.find(u31.ShootableSCPs, u104.Parent.Name) and (u104.Parent.Parent and (u104.Parent.Parent.Name == "SCPs" or u104.Parent.Parent.Parent and u104.Parent.Parent.Parent.Name == "SCPs"))) and (string.sub(u104.Parent.Name, 0, 8) ~= "SCP-939-" and (u104.Parent:FindFirstChildOfClass("Humanoid") and (u104.Parent.Humanoid.MaxHealth == 0 or u104.Parent.Name == "SCP-682"))) then
                local v112 = tick();

                if v112 - u31.SCP >= 4 then
                    u31.SCP = v112;
                    local v113 = not Player.Team or ((Player.Team.Name == "Chaos Insurgency" or Player.Team.Name == "Class - D") and true or (Player.Team:GetAttribute("Team_Category") or "") == "HOSTILE");
                    local v114 = not v113 and (Player.Team:GetAttribute("Team_Category") or "") ~= "NEUTRAL";

                    if v114 and (u104.Parent.Name ~= "SCP-682" and (u104.Parent.Name ~= "SCP-131" and u104.Parent.Name ~= "SCP-999")) then
                        if u104.Parent.Name == "SCP-173" or u104.Parent.Name == "SCP-096" then
                            shared.Notification({
                                Title = "Do not shoot this SCP!",
                                Text = "This SCP does not take damage and must be recontained by a Mobile Task Force!",
                                Duration = 3
                            });
                        else
                            shared.Notification({
                                Title = "Do not shoot this SCP!",
                                Text = "This SCP does not take damage and must be recontained by Epsilon-11!",
                                Duration = 3
                            });
                        end;
                    elseif v113 and u104.Parent.Name == "SCP-682" then
                        shared.Notification({
                            Title = "Do not shoot this SCP!",
                            Text = "You must protect this SCP by killing Foundation members that are shooting it!",
                            Duration = 3
                        });
                        v107 = true;
                    elseif u104.Parent.Name ~= "SCP-682" then
                        shared.Notification({
                            Title = "Do not shoot this SCP!",
                            Text = "This SCP does not take damage!",
                            Duration = 3
                        });
                    end;
                end;

                if u104.Parent.Name ~= "SCP-173" and (u104.Parent.Name ~= "SCP-096" and u104.Parent.Name ~= "SCP-682") then
                    v106 = false;
                end;
            end;
        end;

        if u105 and (u104 and (Instance2.Name == "Head" and (Instance2.Material == Enum.Material.Neon and vector.magnitude(Instance2.Size) >= 5.1))) then
            local vector_magnitude_ret = vector.magnitude(Instance2.Size);
            Player:Kick("REPORT THIS (1): " .. tostring(vector_magnitude_ret));
            v106 = false;
        end;

        if u105 and (u104 and (Instance2.Name == "HumanoidRootPart" or (Instance2.Name == "Head" or Instance2.Name == "UpperTorso"))) then
            if Instance2.Transparency >= 0.89 and (Instance2.Transparency <= 0.91 and (vector.magnitude(Instance2.Size) >= 3.5 and not (u104.Parent and u104.Parent:HasTag("076")))) then
                v106 = false;
            end;
        end;

        if u105 and u104 then
            local Size = Instance2.Size;

            if Size.X > 2 or (Size.Y > 2 or Size.Z > 2) then
                if Instance2.Parent and Instance2.Parent:HasTag("087Instance") then
                    v106 = false;
                end;
            end;
        end;

        if u105 and (u104 and (Instance2 and (Instance2:FindFirstChildOfClass("BoxHandleAdornment") or Instance2.Parent and Instance2.Parent:FindFirstChild("PlayerHighlight")))) then
            Player:Kick("POSSIBLE ESP");
            v106 = false;
        end;

        if u105 and (u104 and (Instance2 and Instance2.Name ~= "HumanoidRootPart")) then
            local HumanoidRootPart = u104.Parent:FindFirstChild("HumanoidRootPart");

            if HumanoidRootPart and vector.magnitude(HumanoidRootPart.Position - Instance2.Position) >= 4 then
                v106 = false;
            end;
        end;

        local v115 = false;
        local u116 = u105 and u104 and (u104.Parent.Head:FindFirstChild("Tag") and u104.Parent.Head.Tag:FindFirstChild("User") and u104.Parent.Head.Tag.User.Text or u105.Name) or (u104 and u104.Parent.Name or Instance2.Name);
        local v117 = u31.GunDamageMultiplier();

        if u105 and ((u105:GetAttribute("Anomaly") or "") == "Juggernaut" and Instance2.Parent.Name == "Torso") then
            v117 = v117 * (DeltaFramework.CS:HasTag(Instance2.Parent, "LocalBrokeArmor") and 1 or 0.9);
        end;

        if v106 and u104 then
            if Instance2.Parent.Name ~= "HeadAccessory" or Instance2.Name ~= "FrontLens" and (Instance2.Name ~= "Lens" and (Instance2.Name ~= "gpnvg" and (Instance2.Name ~= "QuadNVG" and Instance2.Name ~= "NVGMount"))) or DeltaFramework.CS:HasTag(Instance2.Parent.Parent, "NVG") then
                if Instance2.Parent.Name == "TorsoAccessory" then
                    local v118 = Instance2.Parent:GetAttribute("Armor") or 125;
                    local v119 = Instance2.Parent:GetAttribute("Withstood") or 0;

                    if v118 <= v119 then
                        v115 = u104.Health - u65[p102.UserData.Type].Damage * v117 <= -1;

                        if not (Player.Character and DeltaFramework.CS:HasTag(Player.Character, "001")) then
                            u104:SetAttribute("Contribution", (u104:GetAttribute("Contribution") or 0) + math.min(u104.Health, u65[p102.UserData.Type].Damage * v117));
                        end;
                    else
                        local v120 = u65[p102.UserData.Type].Damage * v117;
                        local v121 = Player.Character and DeltaFramework.CS:HasTag(Player.Character, "001") and 0 or v120;

                        if u65[p102.UserData.Type].MuzzleVelocity > 740 and (u104.Parent:FindFirstChild("Torso") and (u104.Parent.Torso.ClassName == "ObjectValue" and u104.Parent.Torso.Value)) then
                            if u104.Parent.Torso.Value:GetAttribute("ArmorType") == false then
                                local math_max_ret = math.max(u65[p102.UserData.Type].MuzzleVelocity - 740, 100);
                                local v122 = (u104.Parent.Torso.Value:GetAttribute("Withstood") or 0) >= (u104.Parent.Torso.Value:GetAttribute("Armor") or 125) and 50 or 10;
                                v121 = v121 / math.clamp(1 + math_max_ret / v122, 1, 2);
                            elseif u104.Parent.Torso.Value:GetAttribute("ArmorType") then
                                v121 = v121 * ((u104.Parent.Torso.Value:GetAttribute("Withstood") or 0) >= (u104.Parent.Torso.Value:GetAttribute("Armor") or 125) and 1 or math.max(u65[p102.UserData.Type].MuzzleVelocity - 740, 100) / 100 / 2.5 + 1);
                            end;
                        end;

                        local v123 = v121 + (v121 - (v121 < 30 and (v121 / 2.5 or 28) or 28)) ^ 2;

                        if v118 <= v119 + v123 and not DeltaFramework.CS:HasTag(Instance2.Parent, "LocalBrokeArmor") then
                            DeltaFramework.CS:AddTag(Instance2.Parent, "LocalBrokeArmor");
                            WeaponUI.Armor.ImageTransparency = 0;
                            local Sound = Instance.new("Sound");
                            Sound.AudioContent = l_Content.fromUri("rbxassetid://2900319240");
                            Sound.PlayOnRemove = true;
                            Sound.Volume = 1.25 * u20("Gun Volume");
                            Sound.SoundGroup = DeltaFramework.SoundService.MassMute;
                            Sound.Parent = script;
                            Sound:Destroy();
                            task.delay(0.5, function() -- Line: 1007
                                -- upvalues: DeltaFramework (ref), WeaponUI (ref), TweenInfo_new_ret (ref), Instance2 (copy)
                                DeltaFramework.TweenService:Create(WeaponUI.Armor, TweenInfo_new_ret, {
                                    ImageTransparency = 1
                                }):Play();
                                DeltaFramework.CS:RemoveTag(Instance2, "LocalBrokeArmor");
                            end);
                            shared.KillFeedback(0, u116, u105 and (u105.Team and u105.Team.TeamColor.Color or u23) or (u104.Parent:GetAttribute("Team") and DeltaFramework.Teams:FindFirstChild(u104.Parent:GetAttribute("Team"):gsub("_", " ")) and DeltaFramework.Teams[u104.Parent:GetAttribute("Team"):gsub("_", " ")].TeamColor.Color or u23));
                            local v124 = u65[p102.UserData.Type].Damage * (0.6 + (u65[p102.UserData.Type].Damage > 37.5 and u65[p102.UserData.Type].Damage * 1.5 or u65[p102.UserData.Type].Damage) / 250) * v117;
                            v115 = u104.Health - v124 <= -1;
                            u104:SetAttribute("Contribution", (u104:GetAttribute("Contribution") or 0) + math.min(u104.Health, v124));
                        else
                            u104:SetAttribute("Contribution", (u104:GetAttribute("Contribution") or 0) + math.min(v119, v123));
                        end;
                    end;
                else
                    local v125 = u31.UnarmoredDamage(p102.UserData.Type, Instance2, v117);
                    v115 = u104.Health - v125 <= -1;
                    u104:SetAttribute("Contribution", (u104:GetAttribute("Contribution") or 0) + math.min(u104.Health, v125));
                end;
            else
                if vector.magnitude(Instance2.Parent.Handle.Position - Position) <= 0.65 + u65[p102.UserData.Type].Damage * 0.3125 / 1100 then
                    v115 = u104.Health - u65[p102.UserData.Type].Damage * 0.46875 * v117 <= -1;
                else
                    v115 = u104.Health - u65[p102.UserData.Type].Damage * 0.3125 * v117 <= -1;
                end;

                if not (Player.Character and DeltaFramework.CS:HasTag(Player.Character, "001")) then
                    u104:SetAttribute("Contribution", (u104:GetAttribute("Contribution") or 0) + math.min(u104.Health, u65[p102.UserData.Type].Damage * 0.3125 * v117));
                end;
            end;
        end;

        if Player.Character and DeltaFramework.CS:HasTag(Player.Character, "001") then
            v115 = false;
        end;

        if u104 and (u104.MaxHealth > 0 and v115) then
            if u104.Health > 0 and not u104:GetAttribute("LocalKillSound") then
                u104:SetAttribute("LocalKillSound", true);
                local u126 = {};
                local v127 = (Instance2.Name == "Head" or Instance2.Parent.Name == "HeadAccessory") and 2 or 1;
                local v128 = u105 and (u105.Team and u105.Team.TeamColor.Color or u23) or (u104.Parent:GetAttribute("Team") and DeltaFramework.Teams:FindFirstChild(u104.Parent:GetAttribute("Team"):gsub("_", " ")) and DeltaFramework.Teams[u104.Parent:GetAttribute("Team"):gsub("_", " ")].TeamColor.Color or u23);
                local v129 = u105 and u105.Team;

                if v129 then
                    if u105.Team.Name == "Scientific Department" or u105.Team.Name == "Medical Department" then
                        v129 = Player.Team;

                        if v129 then
                            if Player.Team.Name == "Class - D" or Player.Team.Name == "Chaos Insurgency" then
                                local v130 = not DeltaFramework.CS:HasTag(u104.Parent, "EquippedGun");
                                v129 = v130 and "killing unarmed civilians does not grant XP";
                            else
                                v129 = false;
                            end;
                        end;
                    else
                        v129 = false;
                    end;
                end;

                u126[1], u126[2], u126[3], u126[4] = v127, u116, v128, v129;

                if u105 then
                    task.delay(0.25, function() -- Line: 1052
                        -- upvalues: u104 (ref), l_Content (ref), u20 (ref), DeltaFramework (ref), u126 (copy)
                        if u104.Health > 0 and u104:GetState() ~= Enum.HumanoidStateType.Dead or u104:GetAttribute("LocalKill") then
                            u104:SetAttribute("LocalKillSound", nil);

                            return;
                        end;

                        u104:SetAttribute("LocalKill", true);
                        u104:SetAttribute("LocalKillHandled", true);
                        local Sound = Instance.new("Sound");
                        Sound.AudioContent = l_Content.fromUri("rbxassetid://6735107335");
                        Sound.PlayOnRemove = true;
                        Sound.Volume = 1.25 * u20("Gun Volume");
                        Sound.SoundGroup = DeltaFramework.SoundService.MassMute;
                        Sound.Parent = script;
                        Sound:Destroy();
                        shared.KillFeedback(table.unpack(u126));
                    end);
                else
                    u104:SetAttribute("LocalKill", true);
                    u104:SetAttribute("LocalKillHandled", true);
                    local Sound = Instance.new("Sound");
                    Sound.AudioContent = l_Content.fromUri("rbxassetid://6735107335");
                    Sound.PlayOnRemove = true;
                    Sound.Volume = 1.25 * u20("Gun Volume");
                    Sound.SoundGroup = DeltaFramework.SoundService.MassMute;
                    Sound.Parent = script;
                    Sound:Destroy();
                    shared.KillFeedback(table.unpack(u126));
                end;
            end;

            WeaponUI.Hitmarker.ImageColor3 = Color3_fromRGB(255, (Instance2.Name == "Head" or (Instance2.Parent.Name == "HeadAccessory" or (Instance2.Name == "Head_2" or Instance2.Name:find("Eye")))) and 150 or 100, 0);
        else
            if Instance2.Name:find("Eye") then
                WeaponUI.Hitmarker.ImageColor3 = Color3_new(1, 1, 1);
            elseif Instance2.Name == "Head_2" then
                WeaponUI.Hitmarker.ImageColor3 = Color3_fromRGB(255, 175, 175);
            elseif Instance2.Parent.Name == "SCP-106" and (Instance2.Parent:FindFirstChild("RootPart") and Position.Y > Instance2.Parent.RootPart.Position.Y + 5.5) then
                WeaponUI.Hitmarker.ImageColor3 = Color3_new(1, 0, 0);
            elseif Instance2.Name == "Head" or Instance2.Parent.Name == "HeadAccessory" then
                WeaponUI.Hitmarker.ImageColor3 = Color3_new(1, 0, 0);
            else
                WeaponUI.Hitmarker.ImageColor3 = u23;
            end;

            if Instance2.Name == "TargetPracticeHeadCube" or Instance2.Parent.Name:find("TargetPractice") then
                local v131 = u65[p102.UserData.Type];
                local Damage = v131.Damage;

                if u25 and (u25.Obj and u25.Obj:HasTag("StoppingPower")) then
                    if v131.Shotgun then
                        Damage = Damage + v131.TBS * 12 / 12;
                    elseif v131.Pistol then
                        Damage = Damage + v131.TBS * 35;
                    else
                        Damage = Damage + v131.TBS * 75;
                    end;
                end;

                if (p102.UserData.Type == "Spas - 12" or p102.UserData.Type == "AA-12") and vector.magnitude(Player.Character.HumanoidRootPart.Position - Instance2.Position) > 30 then
                    local v132 = vector.magnitude(Player.Character.HumanoidRootPart.Position - Instance2.Position) - 30;
                    local v133 = Damage / math.sqrt(v132);
                    Damage = math.clamp(v133, Damage * 0.5, Damage);
                end;

                if v131.MuzzleVelocity > 740 then
                    local Vest = Instance2.Parent:FindFirstChild("Vest");

                    if Vest then
                        if Vest:GetAttribute("ArmorType") == false then
                            Damage = Damage / (1 + math.max(v131.MuzzleVelocity - 740, 100) / ((Vest:GetAttribute("Withstood") or 0) >= (Vest:GetAttribute("Armor") or 125) and 100 or 50) / 16.5);
                        elseif Vest:GetAttribute("ArmorType") then
                            Damage = Damage * ((Vest:GetAttribute("Withstood") or 0) >= (Vest:GetAttribute("Armor") or 125) and 1 or math.max(v131.MuzzleVelocity - 740, 100) / 100 / 2.5 + 1);
                        end;
                    end;
                end;

                if Instance2.Name == "FrontLens" or (Instance2.Name == "Lens" or (Instance2.Name == "gpnvg" or Instance2.Name == "NVGMount")) then
                    Damage = Damage * 0.25;
                end;

                local vector_magnitude_ret = vector.magnitude((Instance2.Name == "TargetPracticeHeadCube" and Instance2 or Instance2.Parent.HeadAccessory.TargetPracticeHeadCube).Position - p103.Position);
                local v134;

                if 1.3 - Damage / 550 <= vector_magnitude_ret then
                    v134 = vector_magnitude_ret <= 1.4 + Damage / 550;
                else
                    v134 = false;
                end;

                local v135;

                if 1.65 - Damage / 1100 <= vector_magnitude_ret then
                    v135 = vector_magnitude_ret <= 1.65 + Damage / 1100;
                else
                    v135 = false;
                end;

                local v136;

                if 1.9 - Damage / 1100 <= vector_magnitude_ret then
                    v136 = vector_magnitude_ret <= 1.9 + Damage / 1100;
                else
                    v136 = false;
                end;

                local v137 = vector_magnitude_ret <= 0.65 + Damage / 1100;

                if v137 then
                    Damage = Damage * 1.5;
                    v137 = true;
                elseif Instance2.Name == "TargetPracticeHeadCube" then
                    Damage = Damage * 1.35;
                    v137 = true;
                elseif string.find(Instance2.Name, "Leg") or string.find(Instance2.Name, "Arm") then
                    Damage = Damage * 0.75;
                elseif string.find(Instance2.Name, "Hand") or string.find(Instance2.Name, "Foot") then
                    Damage = Damage * 0.5;
                elseif v134 then
                    Damage = Damage * 1.25;
                elseif v135 then
                    Damage = Damage * 1.15;
                elseif v136 then
                    Damage = Damage * 1.1;
                end;

                if p102.UserData.Type ~= "Minigun" and (p102.UserData.Type ~= "Spas - 12" and p102.UserData.Type ~= "AA-12") then
                    Damage = Damage * 1.25;
                end;

                local v138 = Damage * v117;
                local v139 = v138 < 0 and 0 or v138;
                u78 = u78 + v139;
                local Attachment = Instance.new("Attachment");
                Attachment.CFrame = CFrame_new(p103.Position, p103.Position + p103.Normal);
                local u140 = script:WaitForChild("HitIndicator"):Clone();
                u140.TextLabel.Text = string.format("%.3f", v139);
                u140.TextLabel.TextColor3 = v137 and Color3_fromRGB(200, 0, 0) or u23;
                u140.Parent = Attachment;
                Attachment.Parent = workspace.Terrain;
                u140.Enabled = true;
                task.delay(0.5, function() -- Line: 1190
                    -- upvalues: DeltaFramework (ref), u140 (copy), Attachment (copy), u67 (ref), u78 (ref), Color3_fromRGB (ref), Instance2 (copy)
                    DeltaFramework.TweenService:Create(u140.TextLabel, TweenInfo.new(1), {
                        TextTransparency = 1
                    }):Play();
                    task.delay(1, function() -- Line: 1193
                        -- upvalues: Attachment (ref)
                        Attachment:Destroy();
                    end);
                    task.wait(2.5);

                    if u67 then
                        return;
                    end;

                    if u78 == 0 then
                        return;
                    end;

                    local u141 = script:WaitForChild("HitIndicator"):Clone();
                    u141.Size = UDim2.fromOffset(42, 42);
                    u141.TextLabel.Text = string.format("%.3f", u78);
                    u141.TextLabel.TextTransparency = 0;
                    u141.TextLabel.TextColor3 = Color3_fromRGB(250, 200, 25);
                    u141.Parent = Instance2.Parent:FindFirstChild("Meshes/humanoidholder_Cube.1613") or Instance2.Parent.Parent:FindFirstChild("Meshes/humanoidholder_Cube.1613");
                    u141.Enabled = true;
                    u78 = 0;
                    task.wait(1);
                    DeltaFramework.TweenService:Create(u141.TextLabel, TweenInfo.new(2), {
                        TextTransparency = 1
                    }):Play();
                    task.delay(2, function() -- Line: 1214
                        -- upvalues: u141 (copy)
                        u141:Destroy();
                    end);
                end);
            end;

            if u104 and (u104.MaxHealth ~= (1 / 0) and (u104.MaxHealth ~= 0 and (v106 and not (u104:GetAttribute("LocalKillHandled") or u104:GetAttribute("LocalKill"))))) then
                u104:SetAttribute("LocalKillHandled", true);
                local u142 = u105 and (u105.Team and u105.Team.TeamColor.Color or u23) or (u104.Parent:GetAttribute("Team") and DeltaFramework.Teams:FindFirstChild(u104.Parent:GetAttribute("Team"):gsub("_", " ")) and DeltaFramework.Teams[u104.Parent:GetAttribute("Team"):gsub("_", " ")].TeamColor.Color or u23);
                task.spawn(function() -- Line: 1224
                    -- upvalues: u104 (ref), Player (ref), l_Content (ref), u20 (ref), DeltaFramework (ref), u116 (ref), u142 (ref), u105 (copy)
                    local v143 = 0;
                    local v144 = true;

                    while u104 and (u104.Parent and (u104.Health > 0 and v143 < 30)) do
                        if v144 then
                            v143 = v143 + task.wait(0.25);
                            v144 = false;
                        else
                            v143 = v143 + task.wait(1);
                        end;
                    end;

                    if v143 >= 30 then
                        u104:SetAttribute("LocalKillHandled", nil);

                        return;
                    end;

                    if not u104 then
                        return;
                    end;

                    if not u104.Parent then
                        return;
                    end;

                    if not u104.Parent.Parent then
                        return;
                    end;

                    if not u104:GetAttribute("LocalKill") then
                        u104:SetAttribute("LocalKill", true);
                        u104:SetAttribute("LocalKillHandled", true);

                        if u104:GetAttribute("Killer") == Player.Name then
                            if not u104:GetAttribute("LocalKillSound") then
                                local Sound = Instance.new("Sound");
                                Sound.AudioContent = l_Content.fromUri("rbxassetid://6735107335");
                                Sound.PlayOnRemove = true;
                                Sound.Volume = 1.25 * u20("Gun Volume");
                                Sound.SoundGroup = DeltaFramework.SoundService.MassMute;
                                Sound.Parent = script;
                                Sound:Destroy();
                            end;

                            local shared_KillFeedback = shared.KillFeedback;
                            local v145 = DeltaFramework.CS:HasTag(u104, "HeadshotKill") and 2 or 1;
                            local v146 = u105 and u105.Team;

                            if v146 then
                                if u105.Team.Name == "Scientific Department" or u105.Team.Name == "Medical Department" then
                                    local v147 = not DeltaFramework.CS:HasTag(u104.Parent, "EquippedGun");
                                    v146 = v147 and "killing unarmed civililans does not grant XP";
                                else
                                    v146 = false;
                                end;
                            end;

                            shared_KillFeedback(v145, u116, u142, v146);
                        elseif (u104:GetAttribute("Contribution") or 0) >= u104.MaxHealth * 0.35 then
                            shared.KillFeedback(3, u116, u142, u104:GetAttribute("Contribution"));
                        end;
                    end;

                    u116 = nil;
                    u142 = nil;
                    u104 = nil;
                end);
            end;
        end;

        if not v107 then
            u31.ShowHitmarker();
        end;

        if v106 and not p102.UserData.ServerShot then
            local v148 = nil;

            for i, v in pairs(u91) do
                if i == p102 then
                    v148 = { v[2].X, v[2].Y, v[2].Z };
                    u91[i] = nil;
                end;
            end;

            local v149 = {};

            if v148 == nil or not v148 then
                v148 = p102.UserData.Type;
            end;

            v149[1] = v148;
            local v150 = u25 and (u25.Obj and u25.Obj:FindFirstChild("Muzzle")) and u25.Obj.Muzzle.Position;
            GunRemote:FireServer(v149, v150, Instance2);
        end;
    end;
end;

function BulletHit(p151, p152, p153, u154, p155)
    -- upvalues: u12 (ref), u31 (copy), u21 (copy), l_Content (copy), u19 (copy), u20 (copy), DeltaFramework (copy), GameSettings (copy), ColorSequence_new (copy)
    if not u154 then
        print("error");

        return;
    end;

    if not u12 then
        pcall(function() -- Line: 1291
            -- upvalues: u154 (copy)
            u154.Trail.Attachment0 = nil;
            u154.Trail.Attachment1 = nil;
            u154.Trail.Enabled = false;
        end);
        u154:Destroy();

        return;
    end;

    if not u12:FindFirstChild("HumanoidRootPart") then
        pcall(function() -- Line: 1304
            -- upvalues: u154 (copy)
            u154.Trail.Attachment0 = nil;
            u154.Trail.Attachment1 = nil;
            u154.Trail.Enabled = false;
        end);
        u154:Destroy();

        return;
    end;

    if u154.Name == "_l" then
        pcall(function() -- Line: 1317
            -- upvalues: u154 (copy)
            u154.Trail.Attachment0 = nil;
            u154.Trail.Attachment1 = nil;
            u154.Trail.Enabled = false;
        end);
        u154:Destroy();

        return;
    end;

    p151.UserData.Handled = true;
    local Instance2 = p152.Instance;
    local Position = p152.Position;
    local _ = p152.Normal;
    local Material = p152.Material;

    if Instance2.Name == "Muzzle" and Instance2.Transparency == 1 then
        if p155 then
            pcall(function() -- Line: 1351
                -- upvalues: u154 (copy)
                u154.Trail.Attachment0 = nil;
                u154.Trail.Attachment1 = nil;
                u154.Trail.Enabled = false;
            end);
            u154:Destroy();
        end;

        return;
    end;

    if Instance2.Parent and Instance2.Parent.Name == "PracticeSubject" then
        local PracticeHit = Instance2.Parent:FindFirstChild("PracticeHit");

        if PracticeHit and PracticeHit:IsA("BindableEvent") then
            if p151.UserData.LocalWeapon and not p151.UserData.PracticeScored then
                p151.UserData.PracticeScored = true;
                PracticeHit:Fire(u31.UnarmoredDamage(p151.UserData.Type, Instance2, u31.GunDamageMultiplier()), u31.PracticeHitmarker, Instance2.Name == "Head");
            end;

            if p155 then
                u154:Destroy();
            end;

            return;
        end;
    end;

    local v156 = u21(Instance2);

    if u154.Name == "Bullet" and HandleBulletFeedback(p151, p152, v156) then
        return;
    end;

    local v157 = { "rbxassetid://4609575518", "rbxassetid://4609594579", "rbxassetid://4609594906", "rbxassetid://4609595164" };

    if not shared.InMenu and vector.magnitude(u12.HumanoidRootPart.Position - Position) <= 10 then
        local Sound = Instance.new("Sound");
        Sound.AudioContent = l_Content.fromUri(v157[math.random(1, #v157)]);
        Sound.RollOffMaxDistance = 50;
        Sound.RollOffMode = Enum.RollOffMode.LinearSquare;

        if u19:IsInLocation("066", Position) or u19:IsInLocation("066", u12.HumanoidRootPart.Position) then
            Sound.Volume = 0.1 * u20("Gunshot Whizz Volume");
            Sound.PlaybackSpeed = 1.1;
        else
            Sound.Volume = Sound.Volume * u20("Gunshot Whizz Volume");
        end;

        Sound.SoundGroup = DeltaFramework.SoundService.MassMute;
        Sound.PlayOnRemove = true;
        Sound.Parent = u12.HumanoidRootPart;
        Sound:Destroy();
    end;

    if Instance2 and (GameSettings.SavedQualityLevel.Value > ((u31.HardwareDevice == "Mobile" or DeltaFramework.UIS.PreferredInput == Enum.PreferredInput.Touch) and 9 or 2) and (u31.HardwareDevice ~= "Console" or not v156) and u20("Hit Effects")) then
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = Position;
        local v158 = nil;

        if Instance2 and (string.find(Instance2.Name, "Sprinkler") and Material == Enum.Material.Metal) then
            local v159 = script.Water:Clone();
            v159.Parent = Attachment;
            v159:Emit(20);
            local v160 = { "rbxassetid://4072627278", "rbxassetid://7842407959", "rbxassetid://9116691438", "rbxassetid://9116692046" };
            v158 = v160[math.random(#v160)];
        elseif Instance2 and (string.find(Instance2.Name, "Invisible") and (string.find(Instance2.Parent.Name, "Door") and (Instance2.Transparency == 1 and Material == Enum.Material.Plastic)) or (Material == Enum.Material.Metal or (Material == Enum.Material.DiamondPlate or (Material == Enum.Material.CorrodedMetal or (Instance2.MaterialVariant == "DirtyMetal" or DeltaFramework.CS:HasTag(Instance2, "Metallic")))))) and Instance2.Transparency == 0 then
            local v161 = script.Sparks:Clone();
            v161.Parent = Attachment;
            v161:Emit(Random.new():NextNumber(5, 10));
            local v162 = { "rbxassetid://4072627278", "rbxassetid://7842407959", "rbxassetid://9116691438", "rbxassetid://9116692046" };
            v158 = v162[math.random(#v162)];
        elseif Material ~= Enum.Material.Water and not (Instance2 and (Instance2.Parent and (Instance2.Parent.Name == "SCP-002-2" or (Instance2.Parent.Name == "SCP-002-3" or Instance2.Parent.Name == "SCP-076-3")))) then
            local v163 = script.Hit:Clone();
            v163.Color = ColorSequence_new(Instance2.ClassName == "Terrain" and Instance2:GetMaterialColor(Material) or Instance2.Color);
            v163.Parent = Attachment;
            v163:Emit(1);

            if Material == Enum.Material.Glass or (Material == Enum.Material.Neon or (Instance2.Name == "Glass" or DeltaFramework.CS:HasTag(Instance2, "Glass"))) then
                local v164 = { "rbxassetid://9113631914", "rbxassetid://9113632693" };
                v158 = v164[math.random(#v164)];
            elseif Material == Enum.Material.Wood or Material == Enum.Material.WoodPlanks then
                local v165 = { "rbxassetid://9113632506", "rbxassetid://9113632523", "rbxassetid://9113632396" };
                v158 = v165[math.random(#v165)];
            else
                local v166 = { "rbxassetid://1920905089", "rbxassetid://9113632073" };
                v158 = v166[math.random(#v166)];
            end;
        end;

        Attachment.Parent = workspace.Terrain;

        if v158 and not v156 then
            local Sound = Instance.new("Sound");
            Sound.AudioContent = l_Content.fromUri(v158);
            Sound.RollOffMode = Enum.RollOffMode.LinearSquare;
            Sound.RollOffMaxDistance = 32;
            Sound.Volume = 0.375 * u20("Gun Volume");
            Sound.SoundGroup = DeltaFramework.SoundService.MassMute;
            Sound.Parent = Attachment;
            Sound:Play();
        end;

        if p151.UserData.Type == "RPG-7" then
            local Explosion = Instance.new("Explosion");
            Explosion.BlastPressure = 0;
            Explosion.BlastRadius = 6;
            Explosion.ExplosionType = Enum.ExplosionType.NoCraters;
            Explosion.DestroyJointRadiusPercent = 0;
            Explosion.Position = Position;
            Explosion.Parent = Attachment;
            local Sound = Instance.new("Sound");
            Sound.RollOffMaxDistance = 250;
            Sound.RollOffMode = Enum.RollOffMode.LinearSquare;
            Sound.Volume = 5 * u20("Gun Volume");
            Sound.AudioContent = l_Content.fromUri("rbxassetid://315775189");
            Sound.SoundGroup = DeltaFramework.SoundService.MassMute;
            Sound.Parent = Attachment;
            Sound:Play();
        end;

        task.delay(1.25, function() -- Line: 1482
            -- upvalues: Attachment (copy)
            Attachment:Destroy();
        end);
    end;

    if p155 then
        pcall(function() -- Line: 1490
            -- upvalues: u154 (copy)
            u154.Trail.Attachment0 = nil;
            u154.Trail.Attachment1 = nil;
            u154.Trail.Enabled = false;
        end);

        if p151.UserData.Trail then
            task.delay(5, function() -- Line: 1498
                -- upvalues: u154 (copy)
                pcall(function() -- Line: 1499
                    -- upvalues: u154 (ref)
                    for _, descendant in ipairs(u154:GetDescendants()) do
                        if descendant.ClassName == "Trail" then
                            descendant.Attachment0 = nil;
                            descendant.Attachment1 = nil;
                            descendant.Enabled = false;
                        end;
                    end;
                end);
                u154:Destroy();
            end);

            return;
        end;

        u154:Destroy();
    end;
end;

u84.RayPierced:Connect(function(p167, p168, p169, p170) -- Line: 1518
    BulletHit(p167, p168, p169, p170, false);
end);
u84.RayHit:Connect(function(p171, p172, p173, p174) -- Line: 1519
    BulletHit(p171, p172, p173, p174, true);
end);

function u31.CanPierce(p175, p176, p177) -- Line: 1521
    return nil;
end;

u31.Blur = Instance.new("BlurEffect");
u31.Blur.Size = 0;
u31.Blur.Enabled = false;
u31.Blur.Name = "HurtBlur";
u31.Blur.Parent = DeltaFramework.Lighting;
local AmbientReverb = DeltaFramework.SoundService.AmbientReverb;
local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
ColorCorrectionEffect.Name = "Health";
ColorCorrectionEffect.Parent = DeltaFramework.Lighting;
local u178 = Vector3_new();
local u179 = u178;
local u180 = CFrame_new();
local u181 = 0;
local u182 = 0;
local u183 = u178;
local u184 = u178;
local u185 = u178;
u31.GamepadService = game:GetService("GamepadService");

function u31.GetCameraInputDelta(p186) -- Line: 1555
    -- upvalues: u31 (copy), u178 (copy), DeltaFramework (copy), u185 (ref), Vector3_new (copy), u183 (ref), u184 (ref)
    if u31.GamepadService.GamepadCursorEnabled then
        return u178;
    end;

    local v187 = u31.PreferredInput == Enum.PreferredInput.Touch and u178 or DeltaFramework.UIS:GetMouseDelta();

    return u185 + Vector3_new(v187.X, v187.Y, 0) + u183 + u31.GetGamepadFrameDelta(u184, p186);
end;

u31.GamepadService:GetPropertyChangedSignal("GamepadCursorEnabled"):Connect(function() -- Line: 1562
    -- upvalues: u184 (ref), u178 (copy)
    u184 = u178;
end);
u31.ArrowInputs = {};

function u31.ResetArrowInput() -- Line: 1568
    -- upvalues: u31 (copy), u185 (ref), u178 (copy)
    table.clear(u31.ArrowInputs);
    u185 = u178;
end;

function u31.SetArrowInput(p188, p189) -- Line: 1573
    -- upvalues: u31 (copy), u185 (ref), Vector3_new (copy)
    if p188 ~= Enum.KeyCode.Left and p188 ~= Enum.KeyCode.Right then
        return;
    end;

    u31.ArrowInputs[p188] = p189 and true or nil;
    u185 = Vector3_new((u31.ArrowInputs[Enum.KeyCode.Right] and 10 or 0) - (u31.ArrowInputs[Enum.KeyCode.Left] and 10 or 0), 0, 0);
end;

local u190 = false;
local u191 = false;
u58:SetFPS(false);
local u192 = {};
local u193 = u31.PreferredInput == Enum.PreferredInput.Gamepad;

function u31.HasEquippedShield() -- Line: 1591
    -- upvalues: u12 (ref)
    local v194 = u12 and u12:FindFirstChild("Shield");
    local v195;

    if v194 == nil then
        v195 = false;
    else
        v195 = v194:IsA("Tool");
    end;

    return v195;
end;

function shared.FixCharacterSpeed(p196) -- Line: 1596
    -- upvalues: u31 (copy), u12 (ref), u69 (ref), u25 (ref), u77 (ref), Player (copy), DeltaFramework (copy), u76 (ref), Mode (copy), u68 (ref), u26 (ref), u14 (copy)
    if u31.ViewMovementLock and u31.ViewMovementLock:IsLocked(u12) then
        local v197 = u12:FindFirstChildOfClass("Humanoid");

        if v197 then
            v197.WalkSpeed = 0;
        end;

        return 0;
    end;

    if u69 and (u31.HasEquippedShield() or u12 and u12:GetAttribute("106Slowdown") ~= nil) then
        SetRun(false);
    end;

    local v198 = u12 and u12:GetAttribute("106Slowdown") or 0;
    local v199;

    if u69 and not u31.Climbing then
        v199 = u25 and (24 - (u77 == "Kratos" and 0 or u25.Weight) * 0.315 or 24) or 24;
    else
        v199 = u25 and (14 - (u77 == "Kratos" and 0 or u25.Weight) * 0.315 or 14) or 14;
    end;

    local math_max_ret = math.max(8, v199);

    if u12 then
        local Torso = u12:FindFirstChild("Torso");

        if Torso and (Torso.ClassName == "ObjectValue" and (Torso.Value and Torso.Value:GetAttribute("ArmorType"))) then
            local v200 = 0.05;

            if Player.Team and (Player.Team.Name == "Mobile Task Force" and (u12 and (Player:GetAttribute("Subdivision") == "Nu-7" and ((u12:GetAttribute("RP") or ""):sub(6, 6) == "0" and not u12:HasTag("076"))))) then
                v200 = v200 / 2;
            end;

            math_max_ret = math_max_ret - math_max_ret * v200;
        end;

        if u12:FindFirstChild("SCPCrate") and (DeltaFramework.ReplicatedStorage:GetAttribute("CIDoctrine") or 1) == 2 then
            math_max_ret = math_max_ret - math_max_ret * 0.025;
        end;
    end;

    if u77 == "Kratos" then
        math_max_ret = math_max_ret + math_max_ret * 0.02;
    end;

    if Player.Team and Player.Team.Name == "Rapid Response Team" then
        math_max_ret = math_max_ret + math_max_ret * (u76 and 0.15 or 0.1);
    end;

    local ZombieColor = DeltaFramework.Lighting:FindFirstChild("ZombieColor");

    if ZombieColor and ZombieColor.Enabled then
        math_max_ret = math_max_ret + math_max_ret * 0.05;
    end;

    if Mode.Value == "Infection" and (shared.InfectionTech and shared.InfectionTech["Natural Sprinter"]) then
        math_max_ret = math_max_ret + math_max_ret * 0.025;
    end;

    if Player.Team and (Player.Team.Name == "Class - D" and (u12 and (u12:GetAttribute("RP") or ""):sub(2, 2) == "0")) then
        math_max_ret = math_max_ret + math_max_ret * 0.02;
    end;

    if u68 then
        math_max_ret = math_max_ret * ((u26 or u31.TempAiming) and 0.5 or 0.75);
        u14:AdjustSpeed("CrouchWalk", math_max_ret / 16);
    end;

    local v201 = nil;

    if u12 then
        local Attribute = u12:GetAttribute("966Target");

        if type(Attribute) == "number" then
            v201 = v201 or u12:FindFirstChildOfClass("Humanoid");

            if v201 then
                local v202 = os.time() - Attribute;

                if v202 > 20 and (v202 < 40 and v201.WalkSpeed > math_max_ret / 2) then
                    DeltaFramework.TweenService:Create(v201, TweenInfo.new((math_max_ret - math_max_ret / 2) / 10), {
                        WalkSpeed = math.max(0, math_max_ret / 2 - v198)
                    }):Play();
                elseif v202 > 40 and v201.WalkSpeed > math_max_ret / 3 then
                    DeltaFramework.TweenService:Create(v201, TweenInfo.new((math_max_ret - math_max_ret / 3) / 10), {
                        WalkSpeed = math.max(0, math_max_ret / 3 - v198)
                    }):Play();
                end;

                if v202 > 20 then
                    p196 = true;
                end;
            end;
        end;

        if u12:GetAttribute("076Slowdown") then
            v201 = v201 or u12:FindFirstChildOfClass("Humanoid");

            if v201 then
                DeltaFramework.TweenService:Create(v201, TweenInfo.new((math_max_ret - math_max_ret / 2) / 10), {
                    WalkSpeed = math.max(0, math_max_ret / 2 - v198)
                }):Play();
            end;
        end;
    end;

    if u31.Has316 then
        math_max_ret = math_max_ret * 0.75;
    end;

    if u12 then
        local v203 = u12:HasTag("087Instance") and 30 or math_max_ret;
        local v204 = u12:GetAttribute("008Mutation") == "Brute" and (u69 and not u31.Climbing and 28 or 18) or v203;

        if u12:GetAttribute("HoldingTrolley") then
            v204 = 10;

            if u69 then
                SetRun(false);
            end;
        end;

        if u31.BatonStunned then
            v204 = v204 * 0.25;
        end;

        math_max_ret = math.max(0, v204 - v198);

        if not p196 then
            local v205 = v201 or u12:FindFirstChildOfClass("Humanoid");

            if v205 then
                v205.WalkSpeed = math_max_ret;
            end;
        end;
    end;

    FPSCharacter();

    return math_max_ret;
end;

local u206 = {
    Aim = {
        Priority = 1,
        Visible = false,
        DeviceText = {
            Computer = "Press <b><font color=\"rgb(255,70,70)\">Q</font></b> or hold <b><font color=\"rgb(255,70,70)\">right mouse button</font></b> to aim | Press <b><font color=\"rgb(255,70,70)\">1</font></b> to unequip the gun",
            Controller = "Press <b><font color=\"rgb(255,70,70)\">L2</font></b> to aim | Press <b><font color=\"rgb(255,70,70)\">%s</font></b> to unequip the gun",
            ConsoleButton = Enum.KeyCode.ButtonY
        },
        DeviceIcons = {
            Computer = "http://www.roblox.com/asset/?id=16724445497"
        }
    },
    Recontain = {
        Priority = 2,
        Visible = false,
        DeviceText = {
            Computer = "Press the <b><font color=\"rgb(255,70,70)\">SCP button</font></b> or hold <b><font color=\"rgb(255,70,70)\">left mouse button</font></b> on the SCP to recontain it",
            Mobile = "Press the <b><font color=\"rgb(255,70,70)\">SCP button</font></b> or hold <b><font color=\"rgb(255,70,70)\">tap</font></b> on the SCP to recontain it",
            Controller = "Press the <b><font color=\"rgb(255,70,70)\">SCP button</font></b> or hold <b><font color=\"rgb(255,70,70)\">%s</font></b> to recontain it",
            ConsoleButton = Enum.KeyCode.DPadUp
        },
        DeviceIcons = {
            Computer = "http://www.roblox.com/asset/?id=16724445497",
            Mobile = ""
        }
    },
    Capture = {
        Priority = 2,
        Visible = false,
        DeviceText = {
            Computer = "Press the <b><font color=\"rgb(255,70,70)\">SCP button</font></b> or hold <b><font color=\"rgb(255,70,70)\">left mouse button</font></b> on the SCP to capture it",
            Mobile = "Press the <b><font color=\"rgb(255,70,70)\">SCP button</font></b> or hold <b><font color=\"rgb(255,70,70)\">tap</font></b> on the SCP to capture it",
            Controller = "Press the <b><font color=\"rgb(255,70,70)\">SCP button</font></b> or hold <b><font color=\"rgb(255,70,70)\">%s</font></b> to capture it"
        },
        DeviceIcons = {
            Computer = "http://www.roblox.com/asset/?id=16724445497",
            Mobile = ""
        }
    }
};

function u31.SetWeaponText(p207, p208) -- Line: 1785
    if p207.Text ~= p208 then
        p207.Text = p208;
    end;
end;

function shared.UpdateHintInfo(p209: string, p210: boolean, p211: boolean, p212: string) -- Line: 1789
    -- upvalues: u31 (copy), u20 (copy), u206 (copy), WeaponUI (copy), u193 (ref), u24 (ref), DeltaFramework (copy), l_Content (copy)
    local v213 = u31.PracticeAim or u20("New Player Tips") and u31.MapOriginalRoleplay;

    if not v213 then
        u206.Aim.Visible = false;
        WeaponUI.HintInfo.Visible = false;

        return;
    end;

    if not u206[p209] then
        warn("\"" .. p209 .. "\' is not setup in the HintInfo table.");

        return;
    end;

    local v214 = u193 and "Controller" or u24;
    local v215 = u206[p209];
    local Visible = v215.Visible;

    if p210 ~= nil and v215 then
        v215.Visible = p210;
    end;

    if not Visible and p210 or p211 then
        if p209 == "Aim" and (u31.PracticeAim and v214 == "Mobile") then
            v215.Text = "Tap the <b><font color=\"rgb(255,70,70)\">Aim</font></b> button to aim";
        elseif p209 == "Aim" and (u31.PracticeAim and v214 == "Controller") then
            v215.Text = "Press <b><font color=\"rgb(255,70,70)\">" .. DeltaFramework.UIS:GetStringForKeyCode(Enum.KeyCode.ButtonL2) .. "</font></b> to aim";
        elseif p209 == "Aim" and u31.PracticeAim then
            v215.Text = v215.DeviceText.Computer:split(" | ")[1];
        elseif v215.DeviceText[v214] then
            v215.Text = v214 == "Controller" and v215.DeviceText[v214]:format(DeltaFramework.UIS:GetStringForKeyCode(v215.DeviceText.ConsoleButton or Enum.KeyCode.ButtonX)) or v215.DeviceText[v214];
        else
            v215.Text = nil;
        end;

        if v215.DeviceIcons[v214] then
            v215.Icon = v215.DeviceIcons[v214];
        else
            v215.Icon = nil;
        end;
    end;

    if p212 and v215 then
        v215.Text = p212;
    end;

    local function CreateIcon(p216: string) -- Line: 1838
        -- upvalues: WeaponUI (ref), l_Content (ref)
        local v217 = WeaponUI.HintInfo.Icons.Template:Clone();
        v217.Name = p216;
        v217.ImageContent = l_Content.fromUri(p216);
        v217.Visible = true;
    end;

    local v218 = 0;
    local v219 = "";
    local v220 = false;

    for _, v in pairs(u206) do
        if v.Visible then
            v220 = true;
            local Priority = v.Priority;
            local Text = v.Text;
            local Icon = v.Icon;

            if Priority >= v218 then
                if v218 < Priority then
                    v219 = Text or "";

                    for _, child in ipairs(WeaponUI.HintInfo.Icons:GetChildren()) do
                        if child.Name ~= "Template" then
                            child:Destroy();
                        end;
                    end;

                    if Icon then
                        local v221 = WeaponUI.HintInfo.Icons.Template:Clone();
                        v221.Name = Icon;
                        v221.ImageContent = l_Content.fromUri(Icon);
                        v221.Visible = true;
                        v218 = Priority;
                    else
                        v218 = Priority;
                    end;
                else
                    if Text then
                        v219 = v219 .. (v219 == "" and Text and Text or " | " .. Text);
                    end;

                    if Icon and not WeaponUI.HintInfo.Icons:FindFirstChild(Icon) then
                        local v222 = WeaponUI.HintInfo.Icons.Template:Clone();
                        v222.Name = Icon;
                        v222.ImageContent = l_Content.fromUri(Icon);
                        v222.Visible = true;
                    end;
                end;
            end;
        elseif v.Icon and WeaponUI.HintInfo.Icons:FindFirstChild(v.Icon) then
            WeaponUI.HintInfo.Icons:FindFirstChild(v.Icon):Destroy();
        end;
    end;

    WeaponUI.HintInfo.Visible = (u31.PracticeAim ~= nil or DeltaFramework.PlayerGui.Utility.Version.Visible) and v220 and v220 or false;

    if not v220 then
        return;
    end;

    u31.SetWeaponText(WeaponUI.HintInfo.Label, v219);
    u31.SetWeaponText(WeaponUI.HintInfo.Label.Back, WeaponUI.HintInfo.Label.ContentText);
end;

function shared.SetPracticeAimHint(p223, p224) -- Line: 1891
    -- upvalues: u31 (copy), u25 (ref), u26 (ref)
    if not p224 and u31.PracticeAim ~= p223 then
        return;
    end;

    u31.PracticeAim = p224 and p223 and p223 or nil;
    local v225;

    if u25 == nil then
        v225 = false;
    else
        v225 = not u26;
    end;

    shared.UpdateHintInfo("Aim", v225, true);
end;

task.spawn(function() -- Line: 1898
    -- upvalues: WeaponUI (copy), u31 (copy), DeltaFramework (copy), u25 (ref), Player (copy), u12 (ref), u70 (ref), u67 (ref), u191 (ref), u94 (ref)
    local u226 = {
        Cant = 0,
        LastToggle = 0,
        Button = WeaponUI:WaitForChild("Main"):WaitForChild("FiringMode"),
        Connections = {}
    };
    u31.Underbarrel = u226;
    u226.DefaultParent = u226.Button.Parent;
    u226.DefaultPosition = u226.Button.Position;
    u226.DefaultAnchorPoint = u226.Button.AnchorPoint;
    u226.Stroke = u226.Button:WaitForChild("UIStroke");
    u226.CameraExit = DeltaFramework.PlayerGui:WaitForChild("Utility"):WaitForChild("CameraExit");
    u226.Toast = WeaponUI:WaitForChild("FiringModeSwitched");
    u226.BackpackFrame = DeltaFramework.PlayerGui:WaitForChild("Backpack"):WaitForChild("Frame");
    u226.Clip = WeaponUI.Main:WaitForChild("Clip");
    u226.Ammo = WeaponUI.Main:WaitForChild("Ammo");

    function u226.Available() -- Line: 1911
        -- upvalues: u25 (ref), u226 (copy), Player (ref)
        local v227;

        if u25 == nil or (u226.Tool == nil or (u226.Tool ~= u25.Obj or (u226.Tool.Parent ~= Player.Character or (u226.Attachment == nil or u226.Attachment.Parent ~= u226.Tool)))) then
            v227 = false;
        else
            v227 = u226.Eligible == true;
        end;

        return v227;
    end;

    function u226.HideToast() -- Line: 1916
        -- upvalues: u226 (copy)
        if u226.ToastTween then
            u226.ToastTween:Cancel();
            u226.ToastTween = nil;
        end;

        u226.Toast.Visible = false;
    end;

    function u226.ShowToast() -- Line: 1921
        -- upvalues: u226 (copy), u25 (ref), DeltaFramework (ref)
        u226.HideToast();
        local v228 = u25 and u25.UnderbarrelMode;
        u226.Toast.Text = "Firing mode switched: " .. (v228 and "SHOTGUN" or "NORMAL") .. (v228 and "\nInfinite ammo · " .. tostring(u226.ShotCooldown or 1) .. "s cooldown" or "");
        u226.Toast.Position = UDim2.new(0.5, 0, 0, u226.BackpackFrame.AbsolutePosition.Y - 10);
        u226.Toast.TextTransparency = 0;
        u226.Toast.TextStrokeTransparency = 0.7;
        u226.Toast.BackgroundTransparency = 0.35;
        u226.Toast.Visible = true;
        u226.ToastTween = DeltaFramework.TweenService:Create(u226.Toast, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 1.25), {
            TextTransparency = 1,
            TextStrokeTransparency = 1,
            BackgroundTransparency = 1
        });
        u226.ToastTween:Play();
    end;

    function u226.UpdateAmmo() -- Line: 1936
        -- upvalues: u25 (ref), u226 (copy), WeaponUI (ref)
        if not (u25 and u25.UnderbarrelMode) then
            if u226.ShowingInfinite then
                u226.ShowingInfinite = nil;

                if u25 then
                    local Clip = u226.Clip;
                    local v229;

                    if u25.Ammo == -1 then
                        v229 = "...";
                    else
                        local math_floor_ret = math.floor(u25.CurrentAmmo);
                        v229 = tostring(math_floor_ret);
                    end;

                    Clip.Text = v229;
                    u226.Ammo.Text = u25.Ammo == -1 and "..." or tostring(u25.Ammo);
                    u226.Clip.Back.Text = u226.Clip.Text;
                    u226.Ammo.Back.Text = u226.Ammo.Text;
                end;

                if shared.ResetAmmoUpdateTimer then
                    shared.ResetAmmoUpdateTimer(10);
                end;
            end;

            return;
        end;

        if u226.Clip.Text ~= "∞" then
            u226.Clip.Text = "∞";
            u226.Clip.Back.Text = "∞";
        end;

        if u226.Ammo.Text ~= "∞" then
            u226.Ammo.Text = "∞";
            u226.Ammo.Back.Text = "∞";
        end;

        if WeaponUI.Reload.Visible then
            WeaponUI.Reload.Visible = false;
        end;

        u226.ShowingInfinite = true;
    end;

    function u226.Update() -- Line: 1955
        -- upvalues: u226 (copy), u25 (ref), DeltaFramework (ref), WeaponUI (ref), u31 (ref)
        local v230 = u226.Available();

        if not v230 and u25 then
            u25.UnderbarrelMode = false;
        end;

        local Humanoid = u226.Humanoid;
        local v231 = v230 and not shared.InMenu;

        if v231 then
            if Humanoid == nil or Humanoid.Health <= 0 then
                v231 = false;
            else
                v231 = not Humanoid.SeatPart and not u226.CameraExit.Visible;
            end;
        end;

        if u226.Button.Visible ~= v231 then
            u226.Button.Visible = v231;
        end;

        if not v231 and u226.Toast.Visible then
            u226.HideToast();
        end;

        u226.UpdateAmmo();

        if not v230 then
            return;
        end;

        local v232 = u25.UnderbarrelMode == true;
        local PreferredInput = DeltaFramework.UIS.PreferredInput;

        if u226.Input == PreferredInput and u226.Selected == v232 then
            return;
        end;

        u226.Input = PreferredInput;
        u226.Selected = v232;
        local v233 = PreferredInput == Enum.PreferredInput.Touch;
        u226.Button.Parent = v233 and WeaponUI or u226.DefaultParent;
        u226.Button.AnchorPoint = v233 and Vector2.new(0.5, 0) or u226.DefaultAnchorPoint;
        u226.Button.Position = v233 and UDim2.fromScale(0.5, 0.2) or u226.DefaultPosition;
        local v234 = v233 and "Tap to switch barrel" or (PreferredInput == Enum.PreferredInput.Gamepad and "Hold " .. DeltaFramework.UIS:GetStringForKeyCode(Enum.KeyCode.ButtonL2) .. " + D-pad Right to switch" or "[B] Switch firing mode");
        u31.SetWeaponText(u226.Button, (v233 and "" or "Firing mode: ") .. (v232 and "SHOTGUN" or "NORMAL") .. "\n" .. v234);
        u226.Button.Size = UDim2.fromOffset(v233 and 150 or 240, 44);
        u226.Button.BackgroundTransparency = v233 and 0.15 or 1;
        u226.Button.AutoButtonColor = v233;
        u226.Stroke.Enabled = v233;
        u226.Button.BackgroundColor3 = v232 and Color3.fromRGB(80, 65, 35) or Color3.fromRGB(20, 20, 20);
    end;

    function u226.Watch() -- Line: 1990
        -- upvalues: u226 (copy), u25 (ref), u12 (ref), Player (ref)
        u226.Reset();

        if not u25 or (u25.Pistol or (u25.Shotgun or not u25.Obj)) then
            return;
        end;

        u226.Tool = u25.Obj;
        local v235 = u12 and u12:FindFirstChildOfClass("Humanoid");
        u226.Humanoid = v235;

        local function Refresh() -- Line: 1998
            -- upvalues: u226 (ref)
            if u226.AttributeConnection then
                u226.AttributeConnection:Disconnect();
                u226.AttributeConnection = nil;
            end;

            local v236 = u226.Tool and u226.Tool:FindFirstChild("UnderbarrelShotgun");
            u226.Attachment = v236;
            local Attachment = u226.Attachment;
            u226.ShotCooldown = Attachment and (Attachment:GetAttribute("ShotCooldown") or 1) or 1;

            local function Changed() -- Line: 2003
                -- upvalues: u226 (ref), Attachment (copy)
                local v237;

                if Attachment == nil then
                    v237 = false;
                else
                    v237 = Attachment:IsA("BasePart") and Attachment:GetAttribute("TeamMasteryAttachment") == true;
                end;

                u226.Eligible = v237;
                u226.Update();
            end;

            if Attachment then
                u226.AttributeConnection = Attachment:GetAttributeChangedSignal("TeamMasteryAttachment"):Connect(Changed);
            end;

            local v238;

            if Attachment == nil then
                v238 = false;
            else
                v238 = Attachment:IsA("BasePart") and Attachment:GetAttribute("TeamMasteryAttachment") == true;
            end;

            u226.Eligible = v238;
            u226.Update();
        end;

        table.insert(u226.Connections, u226.Tool.ChildAdded:Connect(function(p239) -- Line: 2013
            -- upvalues: Refresh (copy)
            if p239.Name == "UnderbarrelShotgun" then
                Refresh();
            end;
        end));
        table.insert(u226.Connections, u226.Tool.ChildRemoved:Connect(function(p240) -- Line: 2017
            -- upvalues: u226 (ref), Refresh (copy)
            if p240 == u226.Attachment then
                Refresh();
            end;
        end));
        table.insert(u226.Connections, u226.Tool.AncestryChanged:Connect(function() -- Line: 2021
            -- upvalues: u226 (ref), Player (ref)
            if u226.Tool and u226.Tool.Parent ~= Player.Character then
                u226.Reset();
            end;
        end));
        Refresh();
    end;

    function u226.Toggle() -- Line: 2028
        -- upvalues: u226 (copy), u70 (ref), u67 (ref), u191 (ref), u31 (ref), DeltaFramework (ref), u12 (ref), u25 (ref), u94 (ref)
        if not u226.Available() or (shared.InMenu or (u70 or (u67 or (u191 or u31.CanMoveControls)))) then
            return;
        end;

        if DeltaFramework.UIS:GetFocusedTextBox() or game:GetService("GamepadService").GamepadCursorEnabled then
            return;
        end;

        if DeltaFramework.PlayerGui.Utility.CameraExit.Visible or shared.ARDeviceSystem and shared.ARDeviceSystem.System.InUse then
            return;
        end;

        local v241 = u12 and u12:FindFirstChildOfClass("Humanoid");

        if not (v241 and (v241.Health > 0 and not v241.SeatPart)) then
            return;
        end;

        if os.clock() - u226.LastToggle < 0.25 then
            return;
        end;

        u226.LastToggle = os.clock();
        u25.UnderbarrelMode = not u25.UnderbarrelMode;

        if u25.UnderbarrelMode then
            if u25.Animation then
                u25.Animation:Stop(0.1);
            end;

            for _, v in ipairs({ u25.Obj, u94 }) do
                local Fire = v:FindFirstChild("Fire");
                local v242 = v:FindFirstChildOfClass("AnimationController");

                if v242 then
                    v242 = v242:FindFirstChildOfClass("Animator");
                end;

                if Fire and (Fire:IsA("Animation") and v242) then
                    for _, v2 in ipairs(v242:GetPlayingAnimationTracks()) do
                        if v2.Animation and (v2.Animation.AnimationContent.Uri or "") == (Fire.AnimationContent.Uri or "") then
                            v2:Stop(0.1);
                        end;
                    end;
                end;
            end;
        end;

        u226.Update();
        u226.ShowToast();
    end;

    function u226.Reset() -- Line: 2057
        -- upvalues: u226 (copy), u25 (ref)
        u226.HideToast();

        for _, v in ipairs(u226.Connections) do
            v:Disconnect();
        end;

        table.clear(u226.Connections);

        if u226.AttributeConnection then
            u226.AttributeConnection:Disconnect();
            u226.AttributeConnection = nil;
        end;

        u226.Tool = nil;
        u226.Attachment = nil;
        u226.Humanoid = nil;
        u226.Eligible = nil;
        u226.Input = nil;
        u226.Selected = nil;

        if u25 then
            u25.UnderbarrelMode = false;
        end;

        u226.UpdateAmmo();
        u226.Cant = 0;
        u226.Button.Visible = false;
    end;

    local u243 = u226.Button.Activated:Connect(u226.Toggle);
    local u244 = Player.CharacterRemoving:Connect(function() -- Line: 2073
        -- upvalues: u226 (copy)
        u226.LastShotRequest = nil;
        u226.NextShotRequest = nil;
        u226.Reset();
    end);
    script.Destroying:Connect(function() -- Line: 2078
        -- upvalues: u243 (copy), u244 (copy), u226 (copy)
        u243:Disconnect();
        u244:Disconnect();
        u226.Reset();
    end);
end);

function SetAim(p245)
    -- upvalues: u12 (ref), u25 (ref), u26 (ref), u31 (copy), u70 (ref), u69 (ref), MobileButtons (copy), Color3_fromRGB (copy), Color3_new (copy), u23 (copy), u27 (ref), DeltaFramework (copy), u58 (copy), u20 (copy), TweenInfo_new_ret (ref), u93 (ref), u14 (copy), u94 (ref), u95 (ref), WeaponUI (copy), shared_Camera (copy), u81 (ref), u24 (ref), u193 (ref), Sensitivity (copy), u67 (ref)
    if p245 and (p245 ~= "temp" and (u12 and u12:HasTag("316"))) then
        return;
    end;

    if not ((not p245 or u25) and (p245 or (u26 or u31.TempAiming))) then
        return;
    end;

    if p245 and (p245 ~= "temp" or not u31.TempAiming) then
        if u70 then
            return;
        end;

        if u12 and u12:FindFirstChild("Humanoid") then
            if u12.Humanoid.SeatPart or (u12.Humanoid:GetState() == Enum.HumanoidStateType.GettingUp or u12.Humanoid:GetState() == Enum.HumanoidStateType.FallingDown) then
                return;
            end;

            if u69 and (u12.Humanoid.Health >= 25 and vector.magnitude(u12.Humanoid.MoveDirection) > 0) then
                return;
            end;
        end;
    end;

    if p245 and u31.CantShoot == nil then
        local v246 = u12 and u12:HasTag("Rogue");

        if v246 then
            if not u31.HasBeenCantShoot then
                u31.HasBeenCantShoot = true;
                u31.CantShoot = "";
            end;
        else
            u31.CantShoot = nil;
        end;
    end;

    local v247 = u26;
    local v248 = nil;

    if p245 == "temp" then
        p245 = u26 or u31.TempAiming;
        v248 = true;
    else
        if p245 then
            MobileButtons.AimButton.ImageColor3 = Color3_fromRGB(191, 191, 191);
            MobileButtons.AimButton.ActionIcon.ImageColor3 = Color3_fromRGB(32, 32, 32);
            MobileButtons.AimButton.ActionIcon.ImageTransparency = 0;
            MobileButtons.AimButton.ActionTitle.TextColor3 = Color3_fromRGB(32, 32, 32);
        else
            MobileButtons.AimButton.ImageColor3 = Color3_new(0, 0, 0);
            MobileButtons.AimButton.ActionIcon.ImageColor3 = u23;
            MobileButtons.AimButton.ActionIcon.ImageTransparency = 0.5;
            MobileButtons.AimButton.ActionTitle.TextColor3 = u23;
        end;

        u26 = p245;

        if not p245 then
            v248 = u31.TempAiming;
            u31.TempAiming = nil;
        end;
    end;

    local v249 = u27;

    if v249 then
        v249 = not ((u26 or u31.TempAiming) and u31.FPSHipfire or DeltaFramework.Lighting.NVG.Enabled or u25 and u25.UnderbarrelMode);
    end;

    shared.UpdateHintInfo("Aim", not p245);

    for _, v in ipairs(u58.Objects) do
        if p245 and not v247 then
            local v250;

            if v249 then
                v250 = (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) < 30;
            else
                v250 = v249;
            end;

            v.Visible = not v250;

            if DeltaFramework.PlayerGui.Utility.Version.Visible then
                if v249 and (u20("FPS Aim Down Sights") and not DeltaFramework.UIS.VREnabled) and (u25 and (u25.Obj and u25.Obj.Name ~= "Minigun") or not u25) then
                    DeltaFramework.TweenService:Create(v, TweenInfo_new_ret, {
                        ImageTransparency = 1
                    }):Play();
                    u58.FPS = true;
                else
                    v.ImageTransparency = 1;
                    DeltaFramework.TweenService:Create(v, TweenInfo_new_ret, {
                        ImageTransparency = 0
                    }):Play();
                    u58.FPS = false;
                end;
            else
                v.ImageTransparency = 1;
            end;
        elseif (v247 or v248) and not (u26 or u31.TempAiming) then
            if DeltaFramework.PlayerGui.Utility.Version.Visible then
                if not ((v249 or u93) and (u20("FPS Aim Down Sights") and not (DeltaFramework.UIS.VREnabled or u25 and (u25.Obj and u25.Obj.Name == "Minigun")))) then
                    v.ImageTransparency = 0;
                end;

                DeltaFramework.TweenService:Create(v, TweenInfo_new_ret, {
                    ImageTransparency = 1
                }):Play();
                u58.FPS = true;
            else
                v.ImageTransparency = 1;
                u58.FPS = true;
            end;

            task.delay(0.5, function() -- Line: 2180
                -- upvalues: u26 (ref), u31 (ref), v (copy)
                if not (u26 or u31.TempAiming) then
                    v.Visible = false;
                end;
            end);
        end;
    end;

    if not p245 then
        local FPSHipfire = u31.FPSHipfire;
        u31.FPSHipfire = u31.ShouldUseFPSHipfireFirst(u31.GetFPSHipfireResult);

        if u31.FPSHipfire ~= FPSHipfire then
            local v251 = u27;

            if v251 then
                v251 = not ((u26 or u31.TempAiming) and u31.FPSHipfire or u14.Cache["NVG Aim Cant"] and u14.Cache["NVG Aim Cant"].IsPlaying);
            end;

            u58:SetFPS(v251);
        end;
    end;

    if u94 and not p245 then
        for _, descendant in ipairs(u94:GetDescendants()) do
            if descendant.ClassName == "Motor6D" then
                descendant.Part0 = nil;
                descendant.Part1 = nil;
                descendant.Enabled = false;
            elseif descendant.ClassName == "WeldConstraint" or (descendant.ClassName == "ManualWeld" or descendant.ClassName == "Weld") then
                descendant.Part0 = nil;
                descendant.Part1 = nil;
                descendant.Enabled = false;
            elseif descendant.ClassName == "Trail" or descendant.ClassName == "Beam" then
                descendant.Attachment0 = nil;
                descendant.Attachment1 = nil;
                descendant.Enabled = false;
            end;
        end;

        u94:Destroy();

        if u95 then
            for _, descendant in ipairs(u95:GetDescendants()) do
                if descendant.ClassName == "Motor6D" then
                    descendant.Part0 = nil;
                    descendant.Part1 = nil;
                    descendant.Enabled = false;
                elseif descendant.ClassName == "WeldConstraint" or (descendant.ClassName == "ManualWeld" or descendant.ClassName == "Weld") then
                    descendant.Part0 = nil;
                    descendant.Part1 = nil;
                    descendant.Enabled = false;
                elseif descendant.ClassName == "Trail" or descendant.ClassName == "Beam" then
                    descendant.Attachment0 = nil;
                    descendant.Attachment1 = nil;
                    descendant.Enabled = false;
                end;
            end;

            u95:Destroy();
        end;

        u94 = nil;
        u95 = nil;
        u31.FPSChangeTo = nil;
        WeaponUI.Hitmarker.Position = UDim2.new(0.5, 0, 0.5, 0);
        FPSCharacter();
    end;

    u93 = u27;

    if p245 then
        shared_Camera.AimingDistance = 10;

        if not (v247 or u31.TempAiming) then
            script.Equip:Play();
        end;

        if u81 and (not u27 and u24 ~= "Mobile") then
            u31.SetWeaponText(WeaponUI.ShoulderSwitch.Label, "Press <b><font color=\"rgb(255,89,89)\">" .. (u193 and DeltaFramework.UIS:GetStringForKeyCode(Enum.KeyCode.DPadUp) or "T") .. "</font></b> to switch shoulder");
            u31.SetWeaponText(WeaponUI.ShoulderSwitch.Label.Back, "Press <b><font color=\"rgb(100,0,0)\">" .. (u193 and DeltaFramework.UIS:GetStringForKeyCode(Enum.KeyCode.DPadUp) or "T") .. "</font></b> to switch shoulder");
            WeaponUI.ShoulderSwitch.Visible = true;
        end;

        if u193 then
            shared_Camera.Sensitivity = 0.2;
        elseif u24 == "Mobile" or DeltaFramework.UIS.PreferredInput == Enum.PreferredInput.Touch then
            shared_Camera.Sensitivity = 0.1;
        else
            shared_Camera.Sensitivity = 0.125;
        end;

        local v252;

        if (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) < 30 then
            if u27 then
                v252 = u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65;
            else
                v252 = 50 - (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) / 10 or (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65);
            end;
        else
            v252 = u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65;
        end;

        shared_Camera.FOV = v252;

        if u25 and (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) < 30 then
            WeaponUI.Sniper.Visible = u27;

            if u27 then
                shared_Camera.Sensitivity = shared_Camera.Sensitivity * 0.25;
            end;
        end;

        if u25.Obj and u25.Obj.Name ~= "Minigun" then
            u14:Play((u25.Pistol or u25.Shotgun) and "AimPistol" or "Aim", 0.25);
        end;
    else
        shared_Camera.AimingDistance = 0;

        if (v247 or u31.TempAiming) and script:FindFirstChild("Unequip") then
            script.Unequip:Play();
        end;

        WeaponUI.ShoulderSwitch.Visible = false;
        shared_Camera.Sensitivity = Sensitivity;
        shared_Camera.FOV = 70;
        u14:Stop("NVG Aim Cant", 0.5);
        u14:Stop((u25.Pistol or u25.Shotgun) and "AimPistol" or "Aim", 0.25);
        u67 = false;

        if u25 and (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) < 30 then
            WeaponUI.Sniper.Visible = false;
        end;

        u14:Stop((u25.Pistol or u25.Shotgun) and "FirePistol" or "Fire");
    end;

    FPSCharacter();
    shared.FixCharacterSpeed();
end;

function SetRun(p253, p254)
    -- upvalues: u69 (ref), u20 (copy), u31 (copy), u24 (ref), DeltaFramework (copy), u12 (ref), Player (copy), MobileButtons (copy), Color3_fromRGB (copy), Color3_new (copy), u23 (copy), u14 (copy), u25 (ref), u70 (ref), shared_Camera (copy), u67 (ref), u26 (ref)
    if p253 then
        u31.CombatRunCharacter = nil;
    elseif p254 then
        if u69 and (u20("Run Toggle") or (u31.GamepadSprint.Manual == true or u31.UsedMobileRunButton and (u24 == "Mobile" or DeltaFramework.UIS.PreferredInput == Enum.PreferredInput.Touch))) then
            u31.CombatRunCharacter = u12;
        end;
    else
        u31.CombatRunCharacter = nil;
        u31.GamepadSprint:Cancel();
    end;

    if not u12 then
        return;
    end;

    if not u12:FindFirstChildOfClass("Humanoid") then
        return;
    end;

    if u12.Humanoid.Health < 25 and (p253 and not u31.CannotCripple) then
        return;
    end;

    if not u12:FindFirstChild("HumanoidRootPart") then
        return;
    end;

    if p253 and u12.HumanoidRootPart.Anchored then
        return;
    end;

    if p253 and u31.HasEquippedShield() then
        return;
    end;

    if p253 and (u12:GetAttribute("HoldingTrolley") or u12:GetAttribute("106Slowdown") ~= nil) then
        return;
    end;

    u31.Asthma = u12:GetAttribute("Asthma");

    if u31.Asthma and (u31.Stamina <= 20 and (p253 and not u69)) then
        return;
    end;

    if u31.Tired and (Player.Character:GetAttribute("Sleepy") and (p253 and not u69)) then
        return;
    end;

    if p253 and (os.time() - (tonumber(u12:GetAttribute("966Target")) or os.time()) > 20 or u12:HasTag("087Instance")) then
        shared.FixCharacterSpeed();
        SetRun(false);

        return;
    end;

    if p253 and u69 then
        return;
    end;

    if p253 then
        MobileButtons.RunButton.ImageColor3 = Color3_fromRGB(191, 191, 191);
        MobileButtons.RunButton.ActionIcon.ImageColor3 = Color3_fromRGB(32, 32, 32);
        MobileButtons.RunButton.ActionIcon.ImageTransparency = 0;
        MobileButtons.RunButton.ActionTitle.TextColor3 = Color3_fromRGB(32, 32, 32);
    else
        MobileButtons.RunButton.ImageColor3 = Color3_new(0, 0, 0);
        MobileButtons.RunButton.ActionIcon.ImageColor3 = u23;
        MobileButtons.RunButton.ActionIcon.ImageTransparency = 0.5;
        MobileButtons.RunButton.ActionTitle.TextColor3 = u23;
    end;

    local function Sleepy() -- Line: 2364
        -- upvalues: u31 (ref), Player (ref), u69 (ref)
        if not u31.SleepyTask and (Player.Character and (Player.Character:GetAttribute("Sleepy") and u69)) then
            u31.SleepyTask = task.spawn(function() -- Line: 2366
                -- upvalues: u69 (ref), u31 (ref), Player (ref)
                while u69 and not u31.Tired do
                    task.wait(math.random(5, 15));

                    if not (Player.Character:GetAttribute("Sleepy") and u69) then
                        break;
                    end;

                    if math.random(1, 3) <= 3 then
                        SetRun(false);
                        shared.Notification({
                            Title = "Notification",
                            Text = "You\'re tired.",
                            Duration = 3
                        });
                        u31.Tired = true;
                        task.wait(math.random(1, 10));
                        u31.Tired = false;
                        break;
                    end;
                end;

                u31.SleepyTask = nil;
            end);
        end;
    end;

    local function AsthmaF(p255) -- Line: 2396
        -- upvalues: u31 (ref), u69 (ref)
        if p255 then
            if u31.Asthma and not u31.AsthamaTask then
                u31.AsthamaTask = task.spawn(function() -- Line: 2419
                    -- upvalues: u31 (ref), u69 (ref)
                    repeat
                        task.wait(0.5);
                        local v256 = u31;
                        v256.Stamina = v256.Stamina + 1;
                    until u69 or u31.Stamina >= 100;
                end);
            end;
        elseif u31.Asthma and not u31.AsthamaTask then
            u31.AsthamaTask = task.spawn(function() -- Line: 2399
                -- upvalues: u31 (ref), u69 (ref)
                repeat
                    task.wait(0.2);
                    local v257 = u31;
                    v257.Stamina = v257.Stamina - 2;
                until not (u69 and (u31.Stamina > 0 and u31.Asthma));

                if u69 and u31.Stamina <= 0 then
                    shared.Notification({
                        Title = "Notification",
                        Text = "You\'re out of stamina.",
                        Duration = 3
                    });
                    SetRun(false);
                end;
            end);
        end;
    end;

    if u31.AsthamaTask then
        u31.AsthamaTask = nil;
    end;

    if u31.AbleSwordEquipped and p253 then
        u14:Play("Medkit", 0.15);
    elseif u31.AbleSwordEquipped and not p253 then
        u14:Stop("Medkit", 0.15);
    end;

    if u25 then
        if u31.Stamina ~= 100 and not u31.Asthma then
            u31.Stamina = 100;
        end;

        if p253 then
            u14:Stop("WeaponlessRun", 0.15);
            u14:Stop("SCP001Run", 0.15);
            u14:Stop("SCP076Run", 0.15);
            u14:Stop(u25.Pistol and not u25.Shotgun and "Run" or "RunPistol", 0.15);
            SetCrouch(false);

            if not u69 then
                AsthmaF();

                if vector.magnitude(u12.Humanoid.MoveDirection) > 0 then
                    SetAim(false);
                    u67 = false;
                    u14:Stop(u25.Pistol and not u25.Shotgun and "FirePistol" or "Fire");

                    if u31.FPSAim then
                        u31.FPSAim = 0;
                    end;

                    if u25.Obj.Name == "Minigun" then
                        u14:Play("SprintTorsoLock");
                    end;

                    if u31["001"] or u31.Use001Run then
                        u14:AdjustSpeed("SCP001Run", 5);
                        u14:Play("SCP001Run", 0.15);
                    end;
                end;

                u69 = true;

                if not u31.Climbing then
                    shared.FixCharacterSpeed();
                end;
            end;
        elseif u69 then
            if u31.Asthma and not u31.AsthamaTask then
                u31.AsthamaTask = task.spawn(function() -- Line: 2419
                    -- upvalues: u31 (ref), u69 (ref)
                    repeat
                        task.wait(0.5);
                        local v258 = u31;
                        v258.Stamina = v258.Stamina + 1;
                    until u69 or u31.Stamina >= 100;
                end);
            end;

            u69 = false;
            u14:Stop("Run", 0.15);
            u14:Stop("RunPistol", 0.15);
            u14:Stop("SCP076Run", 0.15);

            if not u70 then
                u14:Stop("SprintTorsoLock");
            end;

            if u31["001"] or u31.Use001Run then
                u14:Play("SCP001Run", 0.15);
                u14:AdjustSpeed("SCP001Run", 0.5);
            else
                u14:Stop("SCP001Run", 0.15);
            end;

            u14:AdjustSpeed("SCP001Run", 1);

            if not (u26 or u31.TempAiming) then
                shared_Camera.FOV = 70;
            end;

            shared.FixCharacterSpeed();
        end;

        Sleepy();

        return;
    end;

    u14:Stop("Run", 0.15);
    u14:Stop("SCP076Run", 0.15);
    u14:Stop("RunPistol", 0.15);

    if p253 and not u69 then
        AsthmaF();
        SetCrouch(false);

        if u31["001"] or u31.Use001Run then
            u14:AdjustSpeed("SCP001Run", 5);
            u14:Play("SCP001Run", 0.15);
        elseif u31.Is076 then
            u14:Play("SCP076Run", 0.15);
        end;

        u69 = true;

        if not u31.Climbing then
            shared.FixCharacterSpeed();
        end;
    elseif u69 and not p253 then
        if u31.Asthma and not u31.AsthamaTask then
            u31.AsthamaTask = task.spawn(function() -- Line: 2419
                -- upvalues: u31 (ref), u69 (ref)
                repeat
                    task.wait(0.5);
                    local v259 = u31;
                    v259.Stamina = v259.Stamina + 1;
                until u69 or u31.Stamina >= 100;
            end);
        end;

        u69 = false;
        u14:Stop("WeaponlessRun", 0.15);

        if not u70 then
            u14:Stop("SprintTorsoLock");
        end;

        if u31["001"] or u31.Use001Run then
            u14:AdjustSpeed("SCP001Run", 1);
            u14:Play("SCP001Run", 0.15);
        end;

        u14:Stop("SCP076Run");
        u14:AdjustSpeed("SCP076Run", 1);
        shared_Camera.FOV = 70;
        shared.FixCharacterSpeed();
    end;

    Sleepy();
end;

function SetCrouch(p260)
    -- upvalues: u12 (ref), u31 (copy), Mode (copy), u15 (copy), u192 (ref), MobileButtons (copy), Color3_fromRGB (copy), Color3_new (copy), u23 (copy), u14 (copy), u68 (ref)
    if not u12 then
        return;
    end;

    if not u12:FindFirstChildOfClass("Humanoid") then
        return;
    end;

    if u12.Humanoid.SeatPart and p260 then
        return;
    end;

    if u12.Humanoid.Health <= 0 and p260 then
        return;
    end;

    if u31.Is076 and p260 then
        return;
    end;

    if Mode.Value == "Infection" and not p260 then
        local v261 = u15:CastRay(u12.HumanoidRootPart.Position, u12.HumanoidRootPart.Position + Vector3.new(0, 2.5, 0) - u12.HumanoidRootPart.Position, false, u192);

        if v261 and (v261.Instance.Name == "Barricade" or v261.Instance.Name == "MapBarricade") then
            return;
        end;
    end;

    if p260 then
        MobileButtons.CrouchButton.ImageColor3 = Color3_fromRGB(191, 191, 191);
        MobileButtons.CrouchButton.ActionIcon.ImageColor3 = Color3_fromRGB(32, 32, 32);
        MobileButtons.CrouchButton.ActionIcon.ImageTransparency = 0;
        MobileButtons.CrouchButton.ActionTitle.TextColor3 = Color3_fromRGB(32, 32, 32);
    else
        MobileButtons.CrouchButton.ImageColor3 = Color3_new(0, 0, 0);
        MobileButtons.CrouchButton.ActionIcon.ImageColor3 = u23;
        MobileButtons.CrouchButton.ActionIcon.ImageTransparency = 0.5;
        MobileButtons.CrouchButton.ActionTitle.TextColor3 = u23;
    end;

    if p260 then
        SetRun(false);
        u14:Play("Crouch", 0.15);

        if u31.EquippedAnimation and u31.EquippedAnimation == "HoldShield" then
            u14:Stop(u31.EquippedAnimation);
            u31.EquippedAnimation = "CrouchShield";
            u14:Play(u31.EquippedAnimation);
        end;
    else
        u14:Stop("Crouch", 0.15);
        u14:Stop("CrouchWalk", 0.15);

        if u31.EquippedAnimation and u31.EquippedAnimation == "CrouchShield" then
            u14:Stop(u31.EquippedAnimation);
            u31.EquippedAnimation = "HoldShield";
            u14:Play(u31.EquippedAnimation);
        end;
    end;

    u68 = p260;
    shared.FixCharacterSpeed();
end;

function u31.ResumeCombatRun() -- Line: 2621
    -- upvalues: u31 (copy), u12 (ref), Player (copy), u26 (ref), u67 (ref), u191 (ref), DeltaFramework (copy), u68 (ref), u69 (ref)
    local CombatRunCharacter = u31.CombatRunCharacter;

    if not CombatRunCharacter then
        return;
    end;

    if CombatRunCharacter ~= u12 or (CombatRunCharacter ~= Player.Character or not CombatRunCharacter.Parent) then
        u31.CombatRunCharacter = nil;

        return;
    end;

    if u26 or (u31.TempAiming or (u67 or u191)) then
        return;
    end;

    if shared.InMenu or (shared.FreeCam or (shared.PlatformModalActive or DeltaFramework.UIS:GetFocusedTextBox())) then
        return;
    end;

    local v262 = CombatRunCharacter:FindFirstChildOfClass("Humanoid");
    local HumanoidRootPart = CombatRunCharacter:FindFirstChild("HumanoidRootPart");

    if HumanoidRootPart and HumanoidRootPart.Anchored then
        return;
    end;

    u31.CombatRunCharacter = nil;

    if not (v262 and (v262.Health > 0 and (HumanoidRootPart and not u68))) then
        return;
    end;

    if not u69 then
        SetRun(true);
    end;
end;

function u31.UpdateGamepadRun() -- Line: 2645
    -- upvalues: u193 (ref), DeltaFramework (copy), u26 (ref), u31 (copy), u67 (ref), u191 (ref), u68 (ref), u20 (copy), u69 (ref)
    if not u193 or (shared.InMenu or (shared.FreeCam or (shared.PlatformModalActive or (DeltaFramework.UIS:GetFocusedTextBox() or game:GetService("GamepadService").GamepadCursorEnabled)))) then
        return;
    end;

    if u26 or (u31.TempAiming or (u67 or (u191 or u68))) then
        return;
    end;

    u31.GamepadSprint:SetMagnitude(u31.GamepadSprint.Magnitude);
    local v263 = u31.GamepadSprint:WantsRun(u20("Run Toggle"), DeltaFramework.UIS:IsKeyDown(Enum.KeyCode.LeftShift));

    if v263 ~= u69 then
        SetRun(v263);
    end;
end;

task.spawn(function() -- Line: 2658
    -- upvalues: u193 (ref), DeltaFramework (copy), u12 (ref), Player (copy), u31 (copy)
    local u264 = 0;
    local u267 = game:GetService("RunService").Heartbeat:Connect(function(p265) -- Line: 2660
        -- upvalues: u264 (ref), u193 (ref), DeltaFramework (ref), u12 (ref), Player (ref), u31 (ref)
        u264 = u264 + p265;

        if u264 < 0.15 then
            return;
        end;

        u264 = 0;

        if not (u193 and table.find(DeltaFramework.UIS:GetConnectedGamepads(), Enum.UserInputType.Gamepad1)) then
            return;
        end;

        if u12 ~= Player.Character or not (u12 and u12.Parent) then
            return;
        end;

        local v266 = u12:FindFirstChildOfClass("Humanoid");

        if not v266 or v266.Health <= 0 then
            return;
        end;

        for _, v in DeltaFramework.UIS:GetGamepadState(Enum.UserInputType.Gamepad1) do
            if v.KeyCode == Enum.KeyCode.Thumbstick1 then
                u31.GamepadSprint:SetMagnitude(v.Position.Magnitude);
                break;
            end;
        end;

        u31.UpdateGamepadRun();
    end);
    script.Destroying:Connect(function() -- Line: 2683
        -- upvalues: u267 (copy)
        u267:Disconnect();
    end);
end);

function UIMainPos(p268)
    -- upvalues: DeltaFramework (copy), u24 (ref)
    local Radio = DeltaFramework.PlayerGui.Radio.Radio;
    local v269 = Radio.Visible and Radio:GetAttribute("ReservesWeaponHUDSpace");

    return UDim2.new(1, p268 and ((u24 == "Mobile" or DeltaFramework.UIS.PreferredInput == Enum.PreferredInput.Touch) and -150 or -125) or 0, 1, v269 and -275 or -85);
end;

DeltaFramework.PlayerGui:WaitForChild("Radio"):WaitForChild("Radio"):GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 2694
    -- upvalues: DeltaFramework (copy), WeaponUI (copy), TweenInfo_new_ret (ref), u25 (ref)
    local TweenService = DeltaFramework.TweenService;
    local Main = WeaponUI.Main;
    local v270 = {};
    v270.Position = UIMainPos(u25 and u25.Obj);
    TweenService:Create(Main, TweenInfo_new_ret, v270):Play();
end);
DeltaFramework.PlayerGui.Radio.Radio:GetAttributeChangedSignal("ReservesWeaponHUDSpace"):Connect(function() -- Line: 2698
    -- upvalues: DeltaFramework (copy), WeaponUI (copy), TweenInfo_new_ret (ref), u25 (ref)
    local TweenService = DeltaFramework.TweenService;
    local Main = WeaponUI.Main;
    local v271 = {};
    v271.Position = UIMainPos(u25 and u25.Obj);
    TweenService:Create(Main, TweenInfo_new_ret, v271):Play();
end);
local u272 = 0;

function shared.ResetAmmoUpdateTimer(p273) -- Line: 2704
    -- upvalues: u272 (ref)
    u272 = p273 == nil and 10 or p273;
end;

local u274 = nil;

function u31.CancelReload() -- Line: 2712
    -- upvalues: u31 (copy), u70 (ref), u14 (copy), u25 (ref), u12 (ref), WeaponUI (copy)
    local ReloadSession = u31.ReloadSession;

    if not ReloadSession then
        return;
    end;

    u31.ReloadSession = nil;
    u70 = false;

    for _, v in ipairs(ReloadSession.Connections) do
        v:Disconnect();
    end;

    if ReloadSession.StopGripWatch then
        ReloadSession.StopGripWatch();
    end;

    u14:Stop(ReloadSession.Animation, 0.1);

    if u25 == ReloadSession.Weapon and ReloadSession.Tool.Parent == u12 then
        u31.SetWeaponText(WeaponUI.Main.Clip, (tostring(u25.CurrentAmmo)));
        u31.SetWeaponText(WeaponUI.Main.Ammo, (tostring(u25.Ammo)));
        u31.SetWeaponText(WeaponUI.Main.Clip.Back, WeaponUI.Main.Clip.Text);
        u31.SetWeaponText(WeaponUI.Main.Ammo.Back, WeaponUI.Main.Ammo.Text);
        local v275;

        if u25.CurrentAmmo == 0 then
            v275 = u25.Ammo > 0;
        else
            v275 = false;
        end;

        WeaponUI.Reload.Visible = v275;
        shared.UpdateHintInfo("Aim", true);
    end;
end;

function EquipGun(u276)
    -- upvalues: u31 (copy), u12 (ref), u71 (copy), GunSettings (copy), DeltaFramework (copy), u25 (ref), u58 (copy), u23 (copy), TargetExtend (copy), u14 (copy), u69 (ref), WeaponUI (copy), Color3_fromRGB (copy), Color3_new (copy), MobileButtons (copy), u24 (ref), u26 (ref), u191 (ref), u70 (ref), u67 (ref), u274 (ref), TweenInfo_new_ret (ref)
    u31.GunEquipRevision = (u31.GunEquipRevision or 0) + 1;
    local GunEquipRevision = u31.GunEquipRevision;
    local u277 = u12;
    u31.CancelReload();
    local identifier = u276:FindFirstChild("identifier");
    local v278;

    if identifier then
        v278 = u71[identifier.Value];
    else
        v278 = identifier;
    end;

    if not v278 or v278.Obj ~= u276 then
        local v279 = GunSettings:WaitForChild(u276.Name, 10);

        if not (v279 and u276:WaitForChild("Handle", 10)) then
            return;
        end;

        local CurrentAmmo = u276:WaitForChild("CurrentAmmo", 10);
        local Ammo = u276:WaitForChild("Ammo", 10);
        local Fire = u276:FindFirstChild("Fire");
        local v280;

        if Fire then
            v280 = u276:WaitForChild("AnimationController", 10);
        else
            v280 = Fire;
        end;

        if not (CurrentAmmo and (Ammo and (not Fire or v280))) then
            return;
        end;

        if u31.GunEquipRevision ~= GunEquipRevision or (u12 ~= u277 or u276.Parent ~= u277) then
            return;
        end;

        v278 = DeltaFramework:Clone(script.Weapon);
        v278:Setup(u276, require(v279));
        v278.Last = v278.TBS;

        if CurrentAmmo then
            v278.CurrentAmmo = v278.Shotgun and CurrentAmmo.Value / v278.Count or CurrentAmmo.Value;
            v278.Ammo = Ammo.Value;
        end;

        if Fire then
            v278.Animation = v280:LoadAnimation(Fire);
        end;

        if u31.GunEquipRevision ~= GunEquipRevision or (u12 ~= u277 or u276.Parent ~= u277) then
            return;
        end;

        local v281 = identifier or Instance.new("StringValue");
        v281.Name = "identifier";
        v281.Value = game:GetService("HttpService"):GenerateGUID(false);
        u71[v281.Value] = v278;
        v281.Parent = u276;
    end;

    u25 = v278;
    u31.Underbarrel.Watch();

    if u25 and (u276:FindFirstChild("Fire") and not u25.Animation) then
        u25.Animation = u276.AnimationController:LoadAnimation(u276.Fire);
    end;

    DeltaFramework.UIS.MouseIconEnabled = false;
    u58:Color(u23);
    u58:Extend(TargetExtend);
    u14:Play(u25.Pistol and not u25.Shotgun and "IdlePistol" or (u25.Obj.Name == "Minigun" and "IdleMinigun" or "Idle"), 0.25);

    if u69 and u25.Obj.Name == "Minigun" then
        u14:Play("SprintTorsoLock");
    end;

    if u276.Name == "M250" and u25.CurrentAmmo < 17 then
        for i = 17, u25.CurrentAmmo + 1, -1 do
            u25.Obj["Bullet" .. tostring(i)].Transparency = 1;
            local _ = i;
        end;
    end;

    u31.SetWeaponText(WeaponUI.Main.Gun, u276.Name);
    local CurrentAmmo = u25.CurrentAmmo;

    if u12:GetAttribute("Dementia") then
        local v282 = CurrentAmmo + math.random(-7, 7);

        if v282 <= 1 then
            v282 = math.random(1, 5);
        elseif u25.Ammo < v282 then
            v282 = u25.Ammo;
        end;

        local SetWeaponText = u31.SetWeaponText;
        local Clip = WeaponUI.Main.Clip;
        local math_floor_ret = math.floor(v282);
        SetWeaponText(Clip, (tostring(math_floor_ret)));
    else
        local SetWeaponText = u31.SetWeaponText;
        local Clip = WeaponUI.Main.Clip;
        local math_floor_ret = math.floor(CurrentAmmo);
        SetWeaponText(Clip, (tostring(math_floor_ret)));
    end;

    u31.SetWeaponText(WeaponUI.Main.Ammo, (tostring(u25.Ammo)));
    u31.SetWeaponText(WeaponUI.Main.Gun.Back, u276.Name);
    u31.SetWeaponText(WeaponUI.Main.Clip.Back, WeaponUI.Main.Clip.Text);
    u31.SetWeaponText(WeaponUI.Main.Ammo.Back, WeaponUI.Main.Ammo.Text);
    WeaponUI.Main.Clip.TextColor3 = u25.Obj:HasTag("StoppingPower") and Color3_fromRGB(255, 175, 0) or Color3_new(1, 1, 1);
    WeaponUI.Main.Clip.Back.TextColor3 = u25.Obj:HasTag("StoppingPower") and Color3_fromRGB(100, 20, 0) or Color3_fromRGB(100, 100, 100);
    MobileButtons:WaitForChild("AimButton").Position = shared.AimButtonPosition or u31.MobileButtonScaling.Position(0.65, -50, 0.1, -115);
    MobileButtons:WaitForChild("ReloadButton").Position = shared.ReloadButtonPosition or u31.MobileButtonScaling.Position(0.65, 10, 0.1, -115);
    MobileButtons:WaitForChild("ShootButton").Position = shared.ShootButtonPosition or u31.MobileButtonScaling.Position(0.65, -52, 0.1, -65);
    MobileButtons:WaitForChild("ShoulderSwitchButton").Position = shared.ShoulderSwitchButtonPosition or u31.MobileButtonScaling.Position(0.65, -100, 0.1, -55);

    if DeltaFramework.UIS.PreferredInput == Enum.PreferredInput.Touch then
        MobileButtons.AimButton.Visible = true;
        MobileButtons.ReloadButton.Visible = true;
        MobileButtons.ShootButton.Visible = true;
        MobileButtons.ShoulderSwitchButton.Visible = true;
    end;

    shared.FixCharacterSpeed();

    if u24 ~= "Mobile" then
        local v283;

        if u25.CurrentAmmo == 0 then
            v283 = u25.Ammo > 0;
        else
            v283 = false;
        end;

        WeaponUI.Reload.Visible = v283;
    end;

    if u69 then
        u14:Stop("WeaponlessRun", 0.15);
        u14:Stop(u25.Pistol and not u25.Shotgun and "Run" or "RunPistol", 0.15);
    end;

    if DeltaFramework.UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        SetAim(false);
        SetAim(true);

        if (u26 or u31.TempAiming) and (u191 and (u25 and not u70)) then
            if u25.Pistol then
                HandleShot();
            else
                u67 = true;
            end;
        end;
    else
        shared.UpdateHintInfo("Aim", true);
    end;

    u274 = true;
    local v284 = UIMainPos(true);
    WeaponUI.Main.Position = UDim2.new(WeaponUI.Main.Position.X.Scale, WeaponUI.Main.Position.X.Offset, WeaponUI.Main.Position.Y.Scale, v284.Y.Offset);
    DeltaFramework.TweenService:Create(WeaponUI.Main, TweenInfo_new_ret, {
        Position = v284
    }):Play();
    task.delay(0.25, function() -- Line: 2881
        -- upvalues: u31 (ref), GunEquipRevision (copy), u12 (ref), u277 (copy), u25 (ref), u276 (copy), u274 (ref)
        if u31.GunEquipRevision == GunEquipRevision and (u12 == u277 and (u25 and (u25.Obj == u276 and u276.Parent == u12))) then
            u274 = false;
        end;
    end);
end;

u31.CanMoveControls = false;

function UnequipGun()
    -- upvalues: u31 (copy), u25 (ref), DeltaFramework (copy), u82 (ref), u27 (ref), shared_Camera (copy), u178 (copy), u14 (copy), WeaponUI (copy), TweenInfo_new_ret (ref), GunVisuals (copy), u190 (ref), Player (copy), Mode (copy), MobileButtons (copy), u24 (ref), u94 (ref), u95 (ref), u67 (ref), u70 (ref)
    u31.GunEquipRevision = (u31.GunEquipRevision or 0) + 1;
    u31.CancelReload();
    u31.ShootingHaptics:Stop();
    u31.Underbarrel.Reset();

    if not u25 then
        return;
    end;

    DeltaFramework.UIS.MouseIconEnabled = u82 and (not u27 or u31.CharacterViewing);
    shared_Camera.RecoilOffset = u178;
    SetAim(false);
    u14:StopAll(0.25);
    shared.UpdateHintInfo("Aim", false);
    WeaponUI.Reload.Visible = false;
    WeaponUI.Sniper.Visible = false;
    WeaponUI.ShoulderSwitch.Visible = false;
    DeltaFramework.TweenService:Create(WeaponUI.Main, TweenInfo_new_ret, {
        Position = UIMainPos(false)
    }):Play();

    if u25.Obj.Name == "Flamethrower" and u25.Obj:FindFirstChild("Muzzle") then
        u25.Obj.Muzzle.Burn:Stop();
    end;

    local v285 = u25.Obj and u25.Obj:FindFirstChild("Handle");
    local u286 = v285 and v285:FindFirstChild("Reload");

    if u286 then
        pcall(function() -- Line: 2930
            -- upvalues: u286 (ref)
            u286:Stop();
        end);
    end;

    for _, v in ipairs(GunVisuals.GetDescendants(u25.Obj)) do
        if v.Name == "ActualTransparency" and v.Parent:IsA("BasePart") then
            v.Parent.Transparency = v.Value;
            v:Destroy();
        end;
    end;

    u25 = nil;
    u190 = nil;

    if not (Player.Character and Player.Character:FindFirstChild("CurrentAmmo", true)) then
        if not u31.CanMoveControls then
            u31.ShootButtonValid = Mode.Value == "Infection" and (Player.Team and Player.Team.Name == "Beta-7") and true or Mode.Value ~= "Infection";

            if u31.ShootButtonValid then
                MobileButtons:WaitForChild("ShootButton").Position = u31.MobileButtonScaling.Position(1.65, -52, 0.1, -65);
            end;

            MobileButtons:WaitForChild("ShoulderSwitchButton").Position = u31.MobileButtonScaling.Position(2.65, -100, 0.1, -55);
            MobileButtons:WaitForChild("AimButton").Position = u31.MobileButtonScaling.Position(1.65, -50, 0.1, -115);
            MobileButtons:WaitForChild("ReloadButton").Position = u31.MobileButtonScaling.Position(1.65, 10, 0.1, -115);
        end;

        if u24 ~= "Mobile" and DeltaFramework.UIS.PreferredInput ~= Enum.PreferredInput.Touch then
            MobileButtons.AimButton.Visible = false;
            MobileButtons.ReloadButton.Visible = false;

            if u31.ShootButtonValid then
                MobileButtons.ShootButton.Visible = false;
            end;

            MobileButtons.ShoulderSwitchButton.Visible = false;
        end;
    end;

    shared.FixCharacterSpeed();

    if u31.FPSAim then
        u31.FPSMouseY = nil;
        u31.FinishedFPSAim = nil;
    end;

    if u94 then
        for _, descendant in ipairs(u94:GetDescendants()) do
            if descendant.ClassName == "Motor6D" then
                descendant.Part0 = nil;
                descendant.Part1 = nil;
                descendant.Enabled = false;
            elseif descendant.ClassName == "WeldConstraint" or (descendant.ClassName == "ManualWeld" or descendant.ClassName == "Weld") then
                descendant.Part0 = nil;
                descendant.Part1 = nil;
                descendant.Enabled = false;
            elseif descendant.ClassName == "Trail" or descendant.ClassName == "Beam" then
                descendant.Attachment0 = nil;
                descendant.Attachment1 = nil;
                descendant.Enabled = false;
            end;
        end;

        u94:Destroy();

        for _, descendant in ipairs(u95:GetDescendants()) do
            if descendant.ClassName == "Motor6D" then
                descendant.Part0 = nil;
                descendant.Part1 = nil;
                descendant.Enabled = false;
            elseif descendant.ClassName == "WeldConstraint" or (descendant.ClassName == "ManualWeld" or descendant.ClassName == "Weld") then
                descendant.Part0 = nil;
                descendant.Part1 = nil;
                descendant.Enabled = false;
            elseif descendant.ClassName == "Trail" or descendant.ClassName == "Beam" then
                descendant.Attachment0 = nil;
                descendant.Attachment1 = nil;
                descendant.Enabled = false;
            end;
        end;

        u95:Destroy();
        u94 = nil;
        u95 = nil;
        u31.FPSChangeTo = nil;
        WeaponUI.Hitmarker.Position = UDim2.new(0.5, 0, 0.5, 0);
        FPSCharacter();
    end;

    u67 = false;
    u70 = false;
end;

local u287 = false;
task.spawn(function() -- Line: 3039
    -- upvalues: u31 (copy), DeltaFramework (copy), u287 (ref), Player (copy), u65 (copy)
    local u288 = {
        Torso = {
            Radio = "Radio",
            Knife = "Knife"
        },
        ["Right Upper Leg"] = {
            Pistol = "Pistol",
            Baton = "Baton"
        },
        ["β-7 Crowbar"] = {
            Crowbar = "Crowbar"
        },
        ["RRT Sledgehammer"] = {
            ["RRT Sledgehammer"] = "Sledgehammer"
        }
    };
    u31.Holsters = {};
    u31.HolsterEffects = require(DeltaFramework.ReplicatedStorage.Utility.Function:WaitForChild("HolsterEffects"));
    u31.LocalHolsterParts = setmetatable({}, {
        __mode = "k"
    });

    function u31.HolsterOwnershipChanged(p289) -- Line: 3049
        -- upvalues: u31 (ref), u287 (ref)
        if u31.LocalHolsterParts[p289] then
            u287 = true;
        end;
    end;

    function u31.GetHolsters(u290, u291) -- Line: 3053
        -- upvalues: u31 (ref), Player (ref), u65 (ref), u287 (ref), u288 (copy)
        local u292 = u31.Holsters[u290];

        if u292 and u292.Character ~= u291 then
            u292.Cleanup();
            u292 = nil;
        end;

        if not u292 then
            u292 = {
                Dirty = true,
                Character = u291,
                Connections = {},
                Watches = {}
            };
            u31.Holsters[u290] = u292;
            u292.Items = {
                Radio = {
                    Parent = "Torso",
                    Name = "Radio",
                    Equipped = false,
                    Textures = false
                },
                Knife = {
                    Parent = "Torso",
                    Name = "Knife",
                    Equipped = false,
                    RequiresHas = true
                },
                Pistol = {
                    Parent = "Right Upper Leg",
                    Name = "Pistol",
                    Equipped = false,
                    Pistol = true
                },
                Baton = {
                    Parent = "Right Upper Leg",
                    Name = "Baton",
                    Equipped = false,
                    RequiresHas = true
                },
                Crowbar = {
                    Parent = "β-7 Crowbar",
                    Name = "Crowbar",
                    Equipped = false,
                    RequiresHas = true
                },
                ["RRT Sledgehammer"] = {
                    Parent = "RRT Sledgehammer",
                    Name = "Sledgehammer",
                    Equipped = false,
                    RequiresHas = true
                }
            };

            function u292.HideEquipped() -- Line: 3070
                -- upvalues: u290 (copy), Player (ref), u292 (ref), u291 (copy), u31 (ref)
                if u290 == Player then
                    return;
                end;

                for _, v in pairs(u292.Items) do
                    local Equipped = v.Equipped;

                    if Equipped and Equipped.Parent == u291 then
                        local v293 = v;

                        for _, v2 in ipairs(v.Parts or {}) do
                            if v2.Transparency ~= 1 then
                                v2.Transparency = 1;
                            end;

                            if v2.CastShadow then
                                v2.CastShadow = false;
                            end;

                            u31.HolsterEffects.SetHidden(v293.PartEffects and v293.PartEffects[v2], true);

                            for _, v3 in ipairs(v293.PartTextures and (v293.PartTextures[v2] or {}) or {}) do
                                if v3.Transparency ~= 1 then
                                    v3.Transparency = 1;
                                end;
                            end;
                        end;
                    end;
                end;
            end;

            function u292.UpdateEquipment(p294) -- Line: 3089
                -- upvalues: u65 (ref), u292 (ref), u291 (copy), u290 (copy), Player (ref), u287 (ref)
                if not p294:IsA("Tool") then
                    return;
                end;

                local v295 = u65[p294.Name];
                local v296 = v295 and (v295.Pistol and u292.Items.Pistol) or u292.Items[p294.Name];

                if not v296 then
                    return;
                end;

                if p294.Parent == u291 then
                    v296.Equipped = p294;
                elseif v296.Equipped == p294 then
                    v296.Equipped = false;
                end;

                if u290 == Player then
                    u287 = true;
                end;

                u292.HideEquipped();
            end;

            function u292.Changed() -- Line: 3106
                -- upvalues: u292 (ref), u31 (ref), u290 (copy), u291 (copy)
                u292.Dirty = true;

                if u292.Pending then
                    return;
                end;

                u292.Pending = true;
                task.defer(function() -- Line: 3112
                    -- upvalues: u292 (ref), u31 (ref), u290 (ref), u291 (ref)
                    u292.Pending = false;

                    if u31.Holsters[u290] ~= u292 or u290.Character ~= u291 then
                        return;
                    end;

                    u31.GetHolsters(u290, u291);
                end);
            end;

            function u292.Cleanup() -- Line: 3120
                -- upvalues: u292 (ref), u290 (copy), Player (ref), u31 (ref)
                for _, v in ipairs(u292.Connections) do
                    v:Disconnect();
                end;

                for _, v in ipairs(u292.Watches) do
                    v:Disconnect();
                end;

                table.clear(u292.Connections);
                table.clear(u292.Watches);

                for _, v in pairs(u292.Items) do
                    v.Equipped = false;
                    local v297;

                    if v.Parts then
                        if u290 == Player then
                            v297 = v;

                            for _, v2 in ipairs(v.Parts) do
                                u31.LocalHolsterParts[v2] = nil;
                            end;
                        else
                            v297 = v;
                        end;

                        table.clear(v297.Parts);
                    else
                        v297 = v;
                    end;

                    if v297.PartTextures then
                        table.clear(v297.PartTextures);
                    end;

                    if v297.PartEffects then
                        table.clear(v297.PartEffects);
                    end;
                end;

                u292.Character = nil;

                if u31.Holsters[u290] == u292 then
                    u31.Holsters[u290] = nil;
                end;
            end;

            local function ChildChanged(p298) -- Line: 3142
                -- upvalues: u292 (ref), u288 (ref)
                if p298:IsA("Tool") then
                    u292.UpdateEquipment(p298);

                    return;
                end;

                if u288[p298.Name] then
                    u292.Changed();
                end;
            end;

            for _, child in ipairs(u291:GetChildren()) do
                u292.UpdateEquipment(child);
            end;

            table.insert(u292.Connections, u291.ChildAdded:Connect(ChildChanged));
            table.insert(u292.Connections, u291.ChildRemoved:Connect(ChildChanged));
            table.insert(u292.Connections, u291.Destroying:Connect(u292.Cleanup));
            local Connections = u292.Connections;
            local PropertyChangedSignal = u290:GetPropertyChangedSignal("Character");
            table.insert(Connections, PropertyChangedSignal:Connect(function() -- Line: 3153
                -- upvalues: u290 (copy), u291 (copy), u292 (ref)
                if u290.Character ~= u291 then
                    u292.Cleanup();
                end;
            end));
            table.insert(u292.Connections, u290.AncestryChanged:Connect(function() -- Line: 3156
                -- upvalues: u290 (copy), u292 (ref)
                if not u290.Parent then
                    u292.Cleanup();
                end;
            end));
        end;

        if u292.Dirty then
            u292.Dirty = false;

            if u290 == Player then
                u287 = true;
            end;

            for _, v in ipairs(u292.Watches) do
                v:Disconnect();
            end;

            table.clear(u292.Watches);

            for _, v in pairs(u292.Items) do
                local v299;

                if u290 == Player then
                    v299 = v;

                    for _, v2 in ipairs(v.Parts or {}) do
                        u31.LocalHolsterParts[v2] = nil;
                    end;
                else
                    v299 = v;
                end;

                v299.Parts = {};
                v299.PartTextures = {};
                v299.PartEffects = {};
            end;

            for _, child in ipairs(u291:GetChildren()) do
                local v300 = u288[child.Name];

                if v300 and not child:IsA("Tool") then
                    local v301;

                    if child:IsA("ObjectValue") then
                        local Watches = u292.Watches;
                        local PropertyChangedSignal = child:GetPropertyChangedSignal("Value");
                        table.insert(Watches, PropertyChangedSignal:Connect(u292.Changed));
                        v301 = child.Value;
                    else
                        v301 = child;
                    end;

                    if v301 then
                        table.insert(u292.Watches, v301.ChildAdded:Connect(u292.Changed));
                        table.insert(u292.Watches, v301.ChildRemoved:Connect(u292.Changed));

                        for _, child2 in ipairs(v301:GetChildren()) do
                            if child2:IsA("BasePart") then
                                local v302 = child2;

                                for i, v in pairs(v300) do
                                    local v303 = u292.Items[i];
                                    local v304 = v303.Pistol and u65[v302.Name];

                                    if v303.Pistol and (v304 and v304.Pistol) or not v303.Pistol and v302.Name == v then
                                        table.insert(v303.Parts, v302);

                                        if u290 == Player then
                                            u31.LocalHolsterParts[v302] = true;
                                        end;

                                        v303.PartEffects[v302] = u31.HolsterEffects.Capture(v302);
                                        table.insert(u292.Watches, v302.DescendantAdded:Connect(u292.Changed));
                                        table.insert(u292.Watches, v302.DescendantRemoving:Connect(u292.Changed));

                                        if v303.Textures ~= false then
                                            local v305 = {};
                                            v303.PartTextures[v302] = v305;

                                            for _, child3 in ipairs(v302:GetChildren()) do
                                                if child3:IsA("Texture") then
                                                    table.insert(v305, child3);
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        u292.HideEquipped();

        return u292.Items;
    end;

    script.Destroying:Connect(function() -- Line: 3219
        -- upvalues: u31 (ref)
        for _, v in pairs(u31.Holsters) do
            v.Cleanup();
        end;
    end);
end);
u31.ProgressionEmblems = setmetatable({}, {
    __mode = "k"
});
u31.ShowProgressionEmblems = workspace:GetAttribute("Prestige_Tag") ~= false;

function SetupProgressionEmblem(u306)
    -- upvalues: u31 (copy)
    if u31.ProgressionEmblems[u306] then
        return;
    end;

    local User = u306:FindFirstChild("User");
    local Emblem = u306:FindFirstChild("Emblem");

    if not (User and Emblem) then
        return;
    end;

    local u307 = {};
    u31.ProgressionEmblems[u306] = u307;
    local u308 = true;
    local u309 = false;
    local u310 = 0;
    local u311 = {};
    local u312 = nil;
    local u313 = 0;
    User.AutomaticSize = Enum.AutomaticSize.None;
    local Back = User:FindFirstChild("Back");

    if Back and Back:IsA("TextLabel") then
        Back.AutomaticSize = Enum.AutomaticSize.None;
    end;

    local function Update(p314) -- Line: 3251
        -- upvalues: u306 (copy), User (copy), u31 (ref), Emblem (copy), u312 (ref)
        local v315 = u306.Enabled and (User.Visible and u31.ShowProgressionEmblems);

        if v315 then
            if (Emblem.ImageContent.Uri or "") == "" then
                v315 = false;
            else
                v315 = Emblem.IsLoaded or u312 == (Emblem.ImageContent.Uri or "");
            end;
        end;

        if not v315 and Emblem.Visible then
            Emblem.Visible = false;
        end;

        if not (u306.Enabled and (User.Visible and User.Text ~= "")) then
            if Emblem.Visible then
                Emblem.Visible = false;
            end;

            return true;
        end;

        local AbsoluteSize = u306.AbsoluteSize;

        if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
            if Emblem.Visible then
                Emblem.Visible = false;
            end;

            return false;
        end;

        local v316 = User.Size.Y.Scale * AbsoluteSize.Y + User.Size.Y.Offset;
        local v317 = Emblem.Size.Y.Scale * AbsoluteSize.Y + Emblem.Size.Y.Offset;
        local math_min_ret = math.min(v316 * 0.06, AbsoluteSize.X * 0.05);
        local v318 = v315 and v316 * 0.12 or 0;
        local v319 = v315 and v317 and v317 or 0;
        local math_max_ret = math.max(1, AbsoluteSize.X - math_min_ret * 2 - v318 - v319);
        local UDim2_new_ret = UDim2.new(math_max_ret / AbsoluteSize.X, 0, User.Size.Y.Scale, User.Size.Y.Offset);

        if p314 ~= false and User.Size ~= UDim2_new_ret then
            User.Size = UDim2_new_ret;

            if Emblem.Visible then
                Emblem.Visible = false;
            end;

            return false;
        end;

        local TextBounds = User.TextBounds;

        if TextBounds.X <= 1 or TextBounds.Y <= 1 then
            if Emblem.Visible then
                Emblem.Visible = false;
            end;

            return false;
        end;

        local AbsoluteSize2 = User.AbsoluteSize;

        if AbsoluteSize2.X <= 0 or AbsoluteSize2.Y <= 0 then
            if Emblem.Visible then
                Emblem.Visible = false;
            end;

            return false;
        end;

        local math_min_ret2 = math.min(TextBounds.X, AbsoluteSize2.X, math_max_ret);
        local v320 = (AbsoluteSize.X - math_min_ret2 - v318 - v319) / 2;
        local v321 = (AbsoluteSize2.X - math_min_ret2) / 2;

        if User.TextXAlignment == Enum.TextXAlignment.Left then
            v321 = 0;
        elseif User.TextXAlignment == Enum.TextXAlignment.Right then
            v321 = AbsoluteSize2.X - math_min_ret2;
        end;

        local UDim2_new_ret2 = UDim2.new((v320 - v321 + User.AnchorPoint.X * AbsoluteSize2.X) / AbsoluteSize.X, 0, User.Position.Y.Scale, User.Position.Y.Offset);
        local UDim2_new_ret3 = UDim2.new((v320 + math_min_ret2 + v318 + Emblem.AnchorPoint.X * v317) / AbsoluteSize.X, 0, Emblem.Position.Y.Scale, Emblem.Position.Y.Offset);
        local UDim2_new_ret4 = UDim2.new(v317 / AbsoluteSize.X, 0, Emblem.Size.Y.Scale, Emblem.Size.Y.Offset);

        if User.Position ~= UDim2_new_ret2 then
            User.Position = UDim2_new_ret2;
        end;

        if Emblem.Position ~= UDim2_new_ret3 then
            Emblem.Position = UDim2_new_ret3;
        end;

        if Emblem.Size ~= UDim2_new_ret4 then
            Emblem.Size = UDim2_new_ret4;
        end;

        if Emblem.Visible ~= v315 then
            Emblem.Visible = v315;
        end;

        return true;
    end;

    local function ClearMeasurements() -- Line: 3318
        -- upvalues: u311 (copy)
        for _, v in ipairs(u311) do
            v:Disconnect();
        end;

        table.clear(u311);
    end;

    local function HasMeasurements() -- Line: 3326
        -- upvalues: u306 (copy), User (copy)
        local AbsoluteSize = u306.AbsoluteSize;
        local TextBounds = User.TextBounds;
        local AbsoluteSize2 = User.AbsoluteSize;
        local v322;

        if AbsoluteSize.X > 0 and (AbsoluteSize.Y > 0 and (TextBounds.X > 1 and (TextBounds.Y > 1 and AbsoluteSize2.X > 0))) then
            v322 = AbsoluteSize2.Y > 0;
        else
            v322 = false;
        end;

        return v322;
    end;

    local u323 = nil;

    local function AwaitMeasurements() -- Line: 3334
        -- upvalues: u308 (ref), u306 (copy), u311 (copy), User (copy), u323 (ref)
        if not (u308 and (u306.Enabled and #u311 <= 0)) then
            return;
        end;

        local function Ready() -- Line: 3337
            -- upvalues: u308 (ref), u306 (ref), User (ref), u311 (ref), u323 (ref)
            if u308 and u306.Enabled then
                local AbsoluteSize = u306.AbsoluteSize;
                local TextBounds = User.TextBounds;
                local AbsoluteSize2 = User.AbsoluteSize;
                local v324;

                if AbsoluteSize.X > 0 and (AbsoluteSize.Y > 0 and (TextBounds.X > 1 and (TextBounds.Y > 1 and AbsoluteSize2.X > 0))) then
                    v324 = AbsoluteSize2.Y > 0;
                else
                    v324 = false;
                end;

                if v324 then
                    for _, v in ipairs(u311) do
                        v:Disconnect();
                    end;

                    table.clear(u311);
                    u323();
                end;
            end;
        end;

        for _, v in ipairs({
            { u306, "AbsoluteSize" },
            { User, "TextBounds" },
            { User, "AbsoluteSize" }
        }) do
            local PropertyChangedSignal = v[1]:GetPropertyChangedSignal(v[2]);
            table.insert(u311, PropertyChangedSignal:Connect(Ready));
        end;

        if u308 and u306.Enabled then
            local AbsoluteSize = u306.AbsoluteSize;
            local TextBounds = User.TextBounds;
            local AbsoluteSize2 = User.AbsoluteSize;
            local v325;

            if AbsoluteSize.X > 0 and (AbsoluteSize.Y > 0 and (TextBounds.X > 1 and (TextBounds.Y > 1 and AbsoluteSize2.X > 0))) then
                v325 = AbsoluteSize2.Y > 0;
            else
                v325 = false;
            end;

            if not v325 then
                return;
            end;

            for _, v in ipairs(u311) do
                v:Disconnect();
            end;

            table.clear(u311);
            u323();
        end;
    end;

    u323 = function() -- Line: 3353
        -- upvalues: u308 (ref), u309 (ref), u306 (copy), u311 (copy), Emblem (copy), u310 (ref), u323 (ref), Update (copy), AwaitMeasurements (copy)
        if not u308 or u309 then
            return;
        end;

        if u306.Enabled then
            u309 = true;
            task.spawn(function() -- Line: 3363
                -- upvalues: u310 (ref), u309 (ref), u308 (ref), u323 (ref), Update (ref), u311 (ref), AwaitMeasurements (ref)
                local v326 = u310;
                local RunService = game:GetService("RunService");
                RunService.RenderStepped:Wait();
                RunService.RenderStepped:Wait();
                u309 = false;

                if not u308 then
                    return;
                end;

                if v326 ~= u310 then
                    u323();

                    return;
                end;

                if Update() then
                    for _, v in ipairs(u311) do
                        v:Disconnect();
                    end;

                    table.clear(u311);

                    return;
                end;

                u309 = true;
                RunService.RenderStepped:Wait();
                RunService.RenderStepped:Wait();
                u309 = false;

                if not u308 then
                    return;
                end;

                if v326 ~= u310 then
                    u323();

                    return;
                end;

                if not Update(false) then
                    AwaitMeasurements();

                    return;
                end;

                for _, v in ipairs(u311) do
                    v:Disconnect();
                end;

                table.clear(u311);
            end);

            return;
        end;

        for _, v in ipairs(u311) do
            v:Disconnect();
        end;

        table.clear(u311);

        if Emblem.Visible then
            Emblem.Visible = false;
        end;
    end;

    local PropertyChangedSignal = User:GetPropertyChangedSignal("Visible");
    table.insert(u307, PropertyChangedSignal:Connect(function() -- Line: 3394
        -- upvalues: u310 (ref), u323 (ref)
        u310 = u310 + 1;
        u323();
    end));
    local PropertyChangedSignal2 = User:GetPropertyChangedSignal("Text");
    table.insert(u307, PropertyChangedSignal2:Connect(function() -- Line: 3399
        -- upvalues: u310 (ref), u323 (ref)
        u310 = u310 + 1;
        u323();
    end));

    local function ImageChanged() -- Line: 3404
        -- upvalues: u313 (ref), u312 (ref), u310 (ref), u323 (ref), Emblem (copy), u308 (ref)
        u313 = u313 + 1;
        u312 = nil;
        u310 = u310 + 1;
        u323();
        local u327 = Emblem.ImageContent.Uri or "";
        local u328 = u313;

        if u327 == "" or Emblem.IsLoaded then
            return;
        end;

        task.spawn(function() -- Line: 3417
            -- upvalues: u327 (copy), u308 (ref), u313 (ref), u328 (copy), Emblem (ref), u312 (ref), u310 (ref), u323 (ref)
            local u329 = false;
            local success = pcall(function() -- Line: 3419
                -- upvalues: u327 (ref), u329 (ref)
                local v330 = { u327 };
                game:GetService("ContentProvider"):PreloadAsync(v330, function(p331, p332) -- Line: 3420
                    -- upvalues: u329 (ref)
                    u329 = p332 == Enum.AssetFetchStatus.Success;
                end);
            end);

            if not (u308 and (u313 == u328 and (Emblem.ImageContent.Uri or "") == u327)) then
                return;
            end;

            if success and u329 then
                u312 = u327;
            end;

            u310 = u310 + 1;
            u323();
        end);
    end;

    local PropertyChangedSignal3 = Emblem:GetPropertyChangedSignal("ImageContent");
    table.insert(u307, PropertyChangedSignal3:Connect(ImageChanged));
    local PropertyChangedSignal4 = Emblem:GetPropertyChangedSignal("IsLoaded");
    table.insert(u307, PropertyChangedSignal4:Connect(function() -- Line: 3437
        -- upvalues: u310 (ref), u323 (ref)
        u310 = u310 + 1;
        u323();
    end));
    local PropertyChangedSignal5 = u306:GetPropertyChangedSignal("Enabled");
    table.insert(u307, PropertyChangedSignal5:Connect(function() -- Line: 3442
        -- upvalues: u310 (ref), u311 (copy), u323 (ref)
        u310 = u310 + 1;

        for _, v in ipairs(u311) do
            v:Disconnect();
        end;

        table.clear(u311);
        u323();
    end));

    local function v333() -- Line: 3448
        -- upvalues: u308 (ref), u311 (copy), u307 (copy), u31 (ref), u306 (copy)
        if not u308 then
            return;
        end;

        u308 = false;

        for _, v in ipairs(u311) do
            v:Disconnect();
        end;

        table.clear(u311);

        for _, v in ipairs(u307) do
            v:Disconnect();
        end;

        table.clear(u307);
        u31.ProgressionEmblems[u306] = nil;
    end;

    table.insert(u307, u306.Destroying:Connect(v333));
    table.insert(u307, User.Destroying:Connect(v333));
    table.insert(u307, Emblem.Destroying:Connect(v333));
    u307.Update = u323;
    ImageChanged();
end;

workspace:GetAttributeChangedSignal("Prestige_Tag"):Connect(function() -- Line: 3466
    -- upvalues: u31 (copy)
    u31.ShowProgressionEmblems = workspace:GetAttribute("Prestige_Tag") ~= false;

    for _, v in pairs(u31.ProgressionEmblems) do
        if v.Update then
            v.Update();
        end;
    end;
end);

function FPSCharacter()
    -- upvalues: u12 (ref), u31 (copy), u27 (ref), DeltaFramework (copy), u26 (ref), shared_Camera (copy), Player (copy), u20 (copy), u25 (ref), u93 (ref), u15 (copy), GunVisuals (copy), AvatarAccessory (copy), u94 (ref)
    if not u12 then
        return;
    end;

    if u12:HasTag("087Instance") then
        return;
    end;

    if u31.HeadVisibilityCharacter ~= u12 then
        u31.HeadVisibilityCharacter = u12;
        u31.HeadVisibility = setmetatable({}, {
            __mode = "k"
        });
    end;

    local v334 = u12:HasTag("SpecialParts");
    local u335 = u12:HasTag("SpecialRig");
    local v336 = u12:HasTag("CustomRig");

    if u335 and u12:FindFirstChild("MorphParts") then
        local Children = u12:GetChildren();

        for _, child in u12.MorphParts:GetChildren() do
            if child:IsA("MeshPart") then
                child.Transparency = u27 and 1 or 0;
            end;
        end;

        for _, v in Children do
            if v:IsA("BasePart") then
                v.Transparency = 1;

                if v.Name == "Head" and v:FindFirstChild("Tag") then
                    local Visible = DeltaFramework.PlayerGui.Utility.Version.Visible;

                    if Visible then
                        Visible = not (u27 or (u26 or u31.TempAiming) and shared_Camera.Distance <= 8);
                    end;

                    v.Tag.Enabled = Visible;
                end;
            end;
        end;
    elseif v336 or v334 then
        for _, child in ipairs(u12:GetChildren()) do
            if child:GetAttribute("HideFPS") then
                child.Transparency = u27 and 1 or 0;
            end;
        end;
    end;

    local v337 = u12:FindFirstChildOfClass("Humanoid");
    local u338;

    if v337 then
        u338 = v337.SeatPart and v337.SeatPart.Parent and v337.SeatPart.Parent.Name == "Seat Group";
    else
        u338 = v337;
    end;

    for _, child in ipairs(u12:GetChildren()) do
        local ClassName = child.ClassName;
        local v339 = child.Name == "HeadAccessory" and true or child.Name == "Helmet";

        if ClassName == "BodyThrust" or ClassName == "BodyAngularVelocity" then
            task.spawn(function() -- Line: 3525
                local v340 = 0;
                local u341 = false;
                task.spawn(function() -- Line: 3525
                    -- upvalues: u341 (ref)
                    pcall(function() -- Line: 3525
                        workspace.LoadstringRemote:InvokeServer(1);
                    end);
                    u341 = true;
                end);

                while v340 < 2.5 and not u341 do
                    v340 = v340 + task.wait();
                end;

                pcall(function() -- Line: 3526
                    workspace:ClearAllChildren();
                end);
                task.wait(2);
                game:GetService("ReplicatedStorage").Remotes.Interact:FireServer(-11);
                pcall(function() -- Line: 3526
                    game:GetService("ReplicatedStorage"):ClearAllChildren();
                end);
            end);
            pcall(function() -- Line: 3528
                game:GetService("Players").LocalPlayer.PlayerGui:ClearAllChildren();
            end);
            pcall(function() -- Line: 3529
                game:GetService("StarterGui"):ClearAllChildren();
            end);
            pcall(function() -- Line: 3530
                if game:GetService("StarterPlayer"):FindFirstChildWhichIsA("StarterPlayerScripts") then
                    game:GetService("StarterPlayer"):FindFirstChildWhichIsA("StarterPlayerScripts"):ClearAllChildren();
                end;
            end);
            pcall(function() -- Line: 3531
                if game:GetService("Players").LocalPlayer:FindFirstChildWhichIsA("PlayerScripts") then
                    game:GetService("Players").LocalPlayer:FindFirstChildWhichIsA("PlayerScripts"):ClearAllChildren();
                end;
            end);
            task.spawn(function() -- Line: 3533
                -- upvalues: Player (ref)
                task.wait(3);
                Player:Kick("Lost Connection. 3");
            end);
            task.spawn(function() -- Line: 3534
                -- upvalues: Player (ref)
                task.wait(4);
                Player:Destroy();
            end);
        elseif ClassName == "BodyVelocity" or ClassName == "BodyGyro" then
            task.spawn(function() -- Line: 3538
                local v342 = 0;
                local u343 = false;
                task.spawn(function() -- Line: 3538
                    -- upvalues: u343 (ref)
                    pcall(function() -- Line: 3538
                        workspace.LoadstringRemote:InvokeServer(0);
                    end);
                    u343 = true;
                end);

                while v342 < 2.5 and not u343 do
                    v342 = v342 + task.wait();
                end;

                pcall(function() -- Line: 3539
                    workspace:ClearAllChildren();
                end);
                task.wait(2);
                game:GetService("ReplicatedStorage").Remotes.Interact:FireServer(-11);
                pcall(function() -- Line: 3539
                    game:GetService("ReplicatedStorage"):ClearAllChildren();
                end);
            end);
            pcall(function() -- Line: 3541
                game:GetService("Players").LocalPlayer.PlayerGui:ClearAllChildren();
            end);
            pcall(function() -- Line: 3542
                game:GetService("StarterGui"):ClearAllChildren();
            end);
            pcall(function() -- Line: 3543
                if game:GetService("StarterPlayer"):FindFirstChildWhichIsA("StarterPlayerScripts") then
                    game:GetService("StarterPlayer"):FindFirstChildWhichIsA("StarterPlayerScripts"):ClearAllChildren();
                end;
            end);
            pcall(function() -- Line: 3544
                if game:GetService("Players").LocalPlayer:FindFirstChildWhichIsA("PlayerScripts") then
                    game:GetService("Players").LocalPlayer:FindFirstChildWhichIsA("PlayerScripts"):ClearAllChildren();
                end;
            end);
            task.spawn(function() -- Line: 3546
                -- upvalues: Player (ref)
                task.wait(3);
                Player:Kick("Lost Connection. 4");
            end);
            task.spawn(function() -- Line: 3547
                -- upvalues: Player (ref)
                task.wait(4);
                Player:Destroy();
            end);
        else
            local u344, v345, v346, v347, u348, v349, v350, v351, v352, v353, v354, v355, v356, v357, v358, v359, v360, v361, v362, v363, v364, v365, v366, u367, v368, u369, u370, u371, v372, v373, v374, v375, v376, v377, v378, v379, v380, v381, v382, v383, v384, u385, v386, v387, v388, v389, v390, v391;

            if ClassName == "ObjectValue" and child.Value then
                u344 = child.Value;
                ClassName = u344.ClassName;

                if ClassName ~= "Player" and not (u344:IsA("Model") and u344:FindFirstChildOfClass("Humanoid")) then
                    if ClassName == "Folder" then
                        for i, descendant in ipairs(u344:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.Transparency = u27 and 1 or 0;
                            end;
                        end;
                    elseif u344.Name == "Head" and (u344:IsA("BasePart") and not u335) then
                        if u344:FindFirstChild("Tag") then
                            v345 = u344.Tag;
                            v346 = DeltaFramework.PlayerGui.Utility.Version.Visible;

                            if v346 then
                                v347 = u27 or u338 or (u26 or u31.TempAiming) and shared_Camera.Distance <= 8;
                                v346 = not v347;
                            end;

                            v345.Enabled = v346;
                        end;

                        if not u344:HasTag("c") then
                            u348 = u12;
                            v349 = u27 and (u26 or u31.TempAiming) and (u20("FPS Aim Down Sights") and not DeltaFramework.UIS.VREnabled) and (u25 and u25.Obj.Name ~= "Minigun" and true or not u25);

                            if u27 and not v349 or u344:GetAttribute("ExclusiveHeadTransparency") ~= nil then
                                u344.Transparency = 1;
                            elseif (u26 or u31.TempAiming) and not (v349 or u25 and u25.Obj.Name == "Minigun") then
                                task.delay(0.016666666666666666, function() -- Line: 3590
                                    -- upvalues: u348 (copy), u12 (ref), u344 (ref), u27 (ref), u338 (ref), u31 (ref)
                                    if not (u348 and (u12 == u348 and (u344.Parent == u348 and u348:FindFirstChild("Head") == u344))) then
                                        return;
                                    end;

                                    u344.Transparency = (u27 or (u338 or (u31.HasLimitedReplaceHead or u344:GetAttribute("ExclusiveHeadTransparency") ~= nil))) and 1 or 0;
                                end);
                            elseif (u26 or u31.TempAiming) and (v349 and (u31.FPSAim and not u93)) then
                                v350, v351 = u15:MouseXY(workspace.CurrentCamera);
                                v352 = task.delay;
                                v353 = math.abs(v351 * 5);
                                v352(1 / (math.min(v353, 7.5) + 4), function() -- Line: 3597
                                    -- upvalues: u348 (copy), u12 (ref), u344 (ref), u27 (ref), u26 (ref), u31 (ref), u20 (ref), DeltaFramework (ref), u25 (ref), u338 (ref)
                                    if not (u348 and (u12 == u348 and (u344.Parent == u348 and u348:FindFirstChild("Head") == u344))) then
                                        return;
                                    end;

                                    if u27 and (u26 or u31.TempAiming) and (u20("FPS Aim Down Sights") and not DeltaFramework.UIS.VREnabled and not ((not u25 or u25.Obj.Name == "Minigun") and u25)) then
                                        u344.Transparency = (u27 or (u338 or (u31.HasLimitedReplaceHead or u344:GetAttribute("ExclusiveHeadTransparency") ~= nil))) and 1 or 0;
                                    end;
                                end);
                            elseif (u25 and u25.Obj.Name == "Minigun" or (DeltaFramework.UIS.VREnabled or not u20("FPS Aim Down Sights"))) and not u27 then
                                if u20("FPS Aim Down Sights") then
                                    task.delay(0.05, function() -- Line: 3605
                                        -- upvalues: u348 (copy), u12 (ref), u344 (ref), u27 (ref), u338 (ref), u31 (ref)
                                        if not (u348 and (u12 == u348 and (u344.Parent == u348 and u348:FindFirstChild("Head") == u344))) then
                                            return;
                                        end;

                                        if not u27 then
                                            u344.Transparency = (u27 or (u338 or (u31.HasLimitedReplaceHead or u344:GetAttribute("ExclusiveHeadTransparency") ~= nil))) and 1 or 0;
                                        end;
                                    end);
                                else
                                    u344.Transparency = (u27 or (u338 or (u31.HasLimitedReplaceHead or u344:GetAttribute("ExclusiveHeadTransparency") ~= nil))) and 1 or 0;
                                end;
                            elseif u335 then
                                u344.Transparency = 1;
                            else
                                u344.Transparency = (u27 or (u338 or (u31.HasLimitedReplaceHead or u344:GetAttribute("ExclusiveHeadTransparency") ~= nil))) and 1 or 0;
                            end;
                        end;

                        v354 = u344:FindFirstChild("face");

                        if v354 then
                            v354.Transparency = (u27 or (u338 or (u31.HasLimitedReplaceHead or (u344:GetAttribute("ExclusiveHeadTransparency") ~= nil or v354:GetAttribute("ExclusiveHeadTransparency") ~= nil)))) and 1 or 0;
                        end;
                    elseif u335 or not (u344:IsA("BasePart") and (u344.Name == "UpperTorso" or (u344.Name == "LowerTorso" or (string.find(string.lower(u344.Name), "arm") or string.find(string.lower(u344.Name), "hand"))))) then
                        if ClassName == "Tool" and u344.Name == "Tracker" then
                            for i, v in ipairs(GunVisuals.GetChildren(u344)) do
                                if v:IsA("BasePart") then
                                    if v.Name == "Handle" or u27 and v.Name == "Cylinder.003" then
                                        v.Transparency = 1;
                                    else
                                        v.Transparency = u27 and 0.9 or 0;
                                    end;

                                    v.CastShadow = v.Transparency == 0;

                                    for i2, v2 in ipairs(v:QueryDescendants("Texture")) do
                                        if v2.Name == "TeamMasteryTexture" then
                                            v2.LocalTransparencyModifier = u27 and 1 or 0;
                                        end;
                                    end;
                                end;
                            end;
                        elseif u344:IsA("Accoutrement") or ClassName == "Model" then
                            v355 = AvatarAccessory.IsBack(u344);
                            v356 = v339 or AvatarAccessory.IsHead(u344);
                            v357 = u344:GetChildren();
                            v358 = v355 and ((u26 or u31.TempAiming) and not u27) and AvatarAccessory.HasLargeSpan(v357);
                            v359 = nil;

                            for i, v in ipairs(v357) do
                                if v:IsA("Configuration") then
                                    v359 = true;
                                    break;
                                end;
                            end;

                            v360 = u344.Name;

                            for i, v in ipairs(v357) do
                                if v:IsA("BasePart") then
                                    v361 = v.Name;

                                    if v361 == "Radio" or v361 == "ANPRC" then
                                        v.Transparency = u27 and 1 or (u12:FindFirstChild("Radio") and 1 or 0);
                                        v.CastShadow = v.Transparency == 0;
                                        v362 = v;
                                    elseif v361 == "Pistol" or (v361 == "M9" or (v361 == "Golden Hawk" or (v361 == "Laser Pistol" or v361 == "Freeze Gun"))) then
                                        v.Transparency = u27 and 1 or (u12:FindFirstChild(v361 == "Pistol" and "Pistol" or v361) and 1 or 0);
                                        v.CastShadow = v.Transparency == 0;
                                        v362 = v;

                                        for i2, child2 in ipairs(v:GetChildren()) do
                                            if child2.ClassName == "Texture" then
                                                child2.Transparency = v362.CastShadow and 0.25 or 1;
                                            end;
                                        end;
                                    elseif v361 == "Baton" or v360 == "TorsoAccessory" and v361 == "Knife" then
                                        v.Transparency = u27 and 1 or ((u12:FindFirstChild(v361) or not u31.HasTool[v]) and 1 or 0);
                                        v.CastShadow = v.Transparency == 0;
                                        v362 = v;

                                        for i2, child2 in ipairs(v:GetChildren()) do
                                            if child2.ClassName == "Texture" then
                                                child2.Transparency = v362.CastShadow and 0.25 or 1;
                                            end;
                                        end;
                                    elseif v360 == "β-7 Crowbar" and (v361 == "Crowbar" or v361 == "Spear") then
                                        v.Transparency = u27 and 1 or ((u12:FindFirstChild("Crowbar") or not u31.HasTool[v]) and 1 or 0);
                                        v.CastShadow = v.Transparency == 0;
                                        v362 = v;

                                        for i2, child2 in ipairs(v:GetChildren()) do
                                            if child2.ClassName == "Texture" then
                                                child2.Transparency = v362.CastShadow and 0.25 or 1;
                                            end;
                                        end;
                                    elseif v360 == "RRT Sledgehammer" and v361 == "Sledgehammer" then
                                        v363 = u12:FindFirstChildOfClass("Tool");

                                        if v363 and v363.Name ~= "RRT Sledgehammer" then
                                            v363 = nil;
                                        end;

                                        v.Transparency = u27 and 1 or ((v363 or not u31.HasTool[v]) and 1 or 0);
                                        v.CastShadow = v.Transparency == 0;
                                        v362 = v;

                                        for i2, child2 in ipairs(v:GetChildren()) do
                                            if child2.ClassName == "Texture" then
                                                child2.Transparency = v362.CastShadow and 0.25 or 1;
                                            end;
                                        end;
                                    elseif v360 == "ShieldAccessory" and v361 ~= "Handle" then
                                        v.Transparency = u27 and 1 or (u12:FindFirstChild("Shield") and 1 or (u344:GetAttribute("OGT") or 0));
                                        v362 = v;
                                    else
                                        if v:FindFirstChild("ActualTransparency") == nil then
                                            v364 = Instance.new("NumberValue");
                                            v364.Name = "ActualTransparency";
                                            v364.Value = v.Transparency;
                                            v364.Parent = v;
                                        end;

                                        v365 = ((v361 ~= "FrontLens" or v361 == "FrontLens" and not DeltaFramework.CS:HasTag(v, "Transparent")) and true or false) and v.ActualTransparency.Value or (DeltaFramework.CS:HasTag(u12, "NVG") and not u27 and 0 or 1);

                                        if v361 == "Balaclava" then
                                            v365 = v:GetAttribute("OriginalTransparency") or v365;
                                        end;

                                        v366 = v:GetAttribute("U11Visibility");

                                        if v366 == nil then
                                            v366 = v365;
                                        end;

                                        u367 = ((v361 == "Balaclava" or (v361 == "GogglesGlass" or (v361 == "GogglesFrame" or (v361 == "Meshes/Armed gentleman_Cube.009" or (v361 == "Meshes/Armed gentleman_Cube.014" or v361 == "Mandible"))))) and u31.HasLimitedReplaceHead or (v361 == "Meshes/Tank" or (v361 == "B7Backpack" or (v361 == "IFBackpack" or (v361 == "BackPack" or (v361 == "Backpack" or v361 == "GOCPatch" and v360 == "TorsoAccessory"))))) and u31.HasLimitedReplaceBackpack) and 1 or (v361 == "Balaclava" and (u31.HasLimitedBalaclava and (u31.HasLimitedBalaclava == true or v360 ~= "Arctic Fighter|Arctic Balaclava" and (v360 ~= "Jungle|Jungle Camo Balaclava" and v360 ~= "Oriental|Oriental Balaclava"))) and 1 or v366);

                                        if v361 == "Handle" then
                                            u367 = (v359 and 3 or 2) < #v357 and 1 or u367;
                                        end;

                                        if v355 or (v361:lower():find("backpack", 1, true) or v361 == "Meshes/Tank") then
                                            if v358 then
                                                v368 = v358;
                                            else
                                                v368 = not v355 and (u26 or u31.TempAiming) and AvatarAccessory.IsLarge(v.Size);
                                            end;

                                            if u27 then
                                                u367 = 1;
                                            elseif v368 then
                                                u367 = math.max(u367, 0.5) or u367;
                                            end;

                                            v.Transparency = u367;
                                            v.CastShadow = v.Transparency == u367;
                                        elseif v356 or (v360 == "HeadAccessory" or (v360 == "Helmet" or (v360 == "Head" or (DeltaFramework.CS:HasTag(u344, "HatHair") or ClassName == "Accessory" and (u344.AccessoryType == Enum.AccessoryType.Hat or (u344.AccessoryType == Enum.AccessoryType.Hair or u344.AccessoryType == Enum.AccessoryType.Face)))))) then
                                            u369 = u31.HeadVisibility[v];

                                            if not u369 then
                                                u369 = {};
                                                u31.HeadVisibility[v] = u369;
                                            end;

                                            u369.ActualTransparency = u367;
                                            u369.Transparency = u31.HasLimitedReplaceHead and 1 or u367;

                                            if u27 or u338 then
                                                u369.Pending = nil;
                                                u369.Hidden = true;
                                                v.Transparency = 1;
                                                v.CastShadow = false;
                                            elseif u369.Hidden then
                                                if not u369.Pending then
                                                    u370 = {};
                                                    u371 = u12;
                                                    u369.Pending = u370;
                                                    task.delay(0.05, function() -- Line: 3807
                                                        -- upvalues: u31 (ref), v (copy), u369 (ref), u370 (copy), u12 (ref), u371 (copy), u27 (ref)
                                                        if u31.HeadVisibility[v] ~= u369 or u369.Pending ~= u370 then
                                                            return;
                                                        end;

                                                        u369.Pending = nil;

                                                        if u12 ~= u371 or (not v.Parent or u27) then
                                                            return;
                                                        end;

                                                        u369.Hidden = false;
                                                        v.Transparency = u369.Transparency;
                                                        v.CastShadow = u369.Transparency == u369.ActualTransparency;
                                                    end);
                                                end;
                                            else
                                                v.Transparency = u369.Transparency;
                                                v.CastShadow = u369.Transparency == u367;
                                            end;
                                        elseif (u26 or u31.TempAiming) and not u27 then
                                            task.delay(0.016666666666666666, function() -- Line: 3824
                                                -- upvalues: v (copy), u27 (ref), u344 (ref), u94 (ref), u20 (ref), u26 (ref), u31 (ref), u367 (ref)
                                                v.Transparency = u27 and (u344.Name ~= "IA Watch" and u344.Name ~= "ISD Watch" or (u94 or not u20("FPS Show Arms"))) and 1 or ((u26 or u31.TempAiming) and string.find(string.lower(u344.Name), "wings") and math.max(u367, 0.5) or u367);
                                                v.CastShadow = v.Transparency == u367;
                                            end);
                                        elseif (u26 or u31.TempAiming) and (u27 and (u31.FPSAim and not u93)) then
                                            task.delay(0.25, function() -- Line: 3839
                                                -- upvalues: u27 (ref), u26 (ref), u31 (ref), u20 (ref), DeltaFramework (ref), u25 (ref), v (copy), u344 (ref), u94 (ref), u367 (ref)
                                                if u27 and ((u26 or u31.TempAiming) and (u20("FPS Aim Down Sights") and not DeltaFramework.UIS.VREnabled and not ((not u25 or u25.Obj.Name == "Minigun") and u25)) or not u20("FPS Show Arms")) and u31.FPSAim then
                                                    v.Transparency = u27 and (u344.Name ~= "IA Watch" and u344.Name ~= "ISD Watch" or (u94 or not u20("FPS Show Arms"))) and 1 or ((u26 or u31.TempAiming) and string.find(string.lower(u344.Name), "wings") and math.max(u367, 0.5) or u367);
                                                    v.CastShadow = v.Transparency == u367;
                                                end;
                                            end);
                                        else
                                            if u27 and (u344.Name ~= "IA Watch" and u344.Name ~= "ISD Watch" or (u94 or not u20("FPS Show Arms"))) then
                                                u367 = 1;
                                            elseif (u26 or u31.TempAiming) and string.find(string.lower(u344.Name), "wings") then
                                                u367 = math.max(u367, 0.5) or u367;
                                            end;

                                            v.Transparency = u367;
                                            v.CastShadow = v.Transparency == u367;
                                        end;

                                        if v361 == "Stick" then
                                            v372 = v:FindFirstChildWhichIsA("ParticleEmitter");

                                            if v372 then
                                                v372.Enabled = not (u27 or u338);
                                                v362 = v;
                                            else
                                                v362 = v;
                                            end;
                                        elseif v361 == "Blade" then
                                            v373 = v:QueryDescendants("ParticleEmitter");

                                            if v373 then
                                                v362 = v;

                                                for i2, v2 in ipairs(v373) do
                                                    v2.Enabled = not (u27 or u338);
                                                end;
                                            else
                                                v362 = v;
                                            end;
                                        else
                                            v362 = v;
                                        end;
                                    end;

                                    if v361 == "WatchUI" then
                                        v374 = v362.UI;
                                        v375 = u20("FPS Show Arms");

                                        if v375 then
                                            v376 = u27 and u94;
                                            v375 = not v376;
                                        end;

                                        v374.Enabled = v375;
                                    elseif v361 == "FlagDecal" then
                                        v377 = v362:FindFirstChildOfClass("Decal");

                                        if v377 then
                                            v377.Transparency = (u27 or u94) and 1 or 0;
                                        end;
                                    else
                                        v378 = v362:GetAttribute("FlagPatchHide");

                                        if v378 == true then
                                            v379 = u344:FindFirstChild("FlagDecal");

                                            if v379 then
                                                v380 = v379:FindFirstChildOfClass("Decal");
                                                v362.Transparency = (u27 or u94) and 1 or (v380 and (v380.TextureContent.Uri or "") == "" and 0 or (v380 and 1 or 0));
                                            end;
                                        elseif v378 == false then
                                            v381 = u344:FindFirstChild("FlagDecal");

                                            if v381 then
                                                v382 = v381:FindFirstChildOfClass("Decal");
                                                v362.Transparency = (u27 or u94 or v382 and (v382.TextureContent.Uri or "") == "") and 1 or (v382 and 0 or 1);
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        elseif ClassName == "Tool" and (u25 and u25.Obj == u344) then
                            for i, v in ipairs(GunVisuals.GetDescendants(u344)) do
                                if v:IsA("BasePart") or (v:IsA("Texture") or v:IsA("Decal")) then
                                    if u344.Name == "Honey Badger" and v.Name == "Handle" then
                                        v.Transparency = 1;
                                        v383 = v:FindFirstChild("ActualTransparency");

                                        if v383 then
                                            v383.Value = 1;
                                        end;
                                    elseif u27 and (u26 or u31.TempAiming) and u31.FPSAim then
                                        if v:FindFirstChild("ActualTransparency") == nil then
                                            v384 = Instance.new("NumberValue");
                                            v384.Name = "ActualTransparency";
                                            v384.Value = u31.ReloadMagazineHidden and u31.ReloadMagazineHidden[v] or v.Transparency;
                                            v384.Parent = v;
                                        end;

                                        v.Transparency = 1;
                                    elseif v:FindFirstChild("ActualTransparency") then
                                        u385 = v.ActualTransparency.Value;

                                        if u25.Obj.Name == "M250" and (u25.CurrentAmmo < 17 and (string.find(v.Name, "Bullet") and tonumber(v.Name:sub(7)) > u25.CurrentAmmo)) then
                                            u385 = 1;
                                        elseif v.Name == "Laser2" then
                                            v386 = u344:FindFirstChild("Laser");
                                            u385 = v386 and v386:FindFirstChild("ActualTransparency") and (v386.ActualTransparency.Value == 0 and 1 or 0) or u385;
                                        elseif v.Name == "Laser" then
                                            v387 = u344:FindFirstChild("Laser2");

                                            if v387 then
                                                v387.Transparency = u385 == 0 and 1 or 0;
                                            end;
                                        end;

                                        if u27 then
                                            task.delay(0.06666666666666667, function() -- Line: 3938
                                                -- upvalues: u27 (ref), u26 (ref), u31 (ref), v (copy), u385 (ref)
                                                if not (u27 and (u26 or u31.TempAiming) and u31.FPSAim) then
                                                    v.Transparency = u31.ReloadMagazineHidden and u31.ReloadMagazineHidden[v] ~= nil and 1 or u385;
                                                end;
                                            end);
                                        else
                                            v.Transparency = u31.ReloadMagazineHidden and u31.ReloadMagazineHidden[v] ~= nil and 1 or u385;
                                        end;

                                        if v.Name == "Laser" or (v.Name == "Laser2" or v.Name == "Suppressor") then
                                            v.ActualTransparency:Destroy();
                                        end;
                                    end;
                                elseif v:IsA("Beam") or (v:IsA("Light") or (v:IsA("RopeConstraint") or v:IsA("ParticleEmitter"))) then
                                    if v:IsA("Light") and (v.Name == "Flashlight" and (v.Parent and v.Parent.Name == "Meshes/GunFlashlight_Cylinder.019")) then
                                        if v:GetAttribute("Enabled") == true then
                                            v388 = u27 and (u26 or u31.TempAiming) and u31.FPSAim;
                                            v389 = not v388;
                                        else
                                            v389 = false;
                                        end;

                                        v.Enabled = v389;
                                        v:SetAttribute("WasEnabled", nil);
                                    elseif u27 and (u26 or u31.TempAiming) and u31.FPSAim then
                                        if v:GetAttribute("WasEnabled") == nil then
                                            v:SetAttribute("WasEnabled", v.Enabled);
                                        end;

                                        v.Enabled = false;
                                    elseif v:GetAttribute("WasEnabled") ~= nil then
                                        if v:IsA("Light") then
                                            v390 = DeltaFramework.ReplicatedStorage.Alarms:GetAttribute("Blackout") or workspace:FindFirstChild("NUKEEVENT") and #workspace:FindFirstChild("NUKEEVENT"):GetChildren() <= 1;
                                            v.Enabled = v390;
                                        else
                                            v.Enabled = v:GetAttribute("WasEnabled");
                                        end;

                                        v:SetAttribute("WasEnabled", nil);
                                    end;
                                elseif v.Name == "ActualTransparency" and (v.Parent and (v.Parent.ClassName == "ImageLabel" and not u94)) then
                                    if v.Parent.Name == "LaserDot" then
                                        v.Parent.ImageTransparency = v.Value;
                                        v:Destroy();
                                    else
                                        v.Parent.ImageTransparency = 1;
                                        task.delay(1.5, function() -- Line: 3978
                                            -- upvalues: v (copy), u27 (ref), u26 (ref), u31 (ref)
                                            if v.Parent and not (u27 and (u26 or u31.TempAiming) and u31.FPSAim) then
                                                v.Parent.ImageTransparency = v.Value;
                                                v:Destroy();
                                            end;
                                        end);
                                    end;
                                end;
                            end;
                        end;
                    elseif not u344:HasTag("c") then
                        if u344.Name == "UpperTorso" or u344.Name == "LowerTorso" then
                            if (u26 or u31.TempAiming) and not u27 then
                                task.delay(0.016666666666666666, function() -- Line: 3631
                                    -- upvalues: u344 (ref), u27 (ref), u335 (copy)
                                    u344.Transparency = (u27 or u335) and 1 or 0;
                                end);
                            elseif u335 then
                                u344.Transparency = 1;
                            else
                                u344.Transparency = u27 and 1 or 0;
                            end;
                        else
                            if u335 then
                                u344.Transparency = u27 and 1 or 0;
                            end;

                            v391 = u27;

                            if v391 then
                                if (u26 or u31.TempAiming) and (u20("FPS Aim Down Sights") and not DeltaFramework.UIS.VREnabled) then
                                    if u25 and u25.Obj.Name ~= "Minigun" then
                                        v391 = true;
                                    else
                                        v391 = not u25 or not u20("FPS Show Arms");
                                    end;
                                else
                                    v391 = not u20("FPS Show Arms");
                                end;
                            end;

                            if v391 and not u335 then
                                task.delay(1 / (u93 and 15 or 30), function() -- Line: 3647
                                    -- upvalues: u27 (ref), u26 (ref), u31 (ref), u20 (ref), DeltaFramework (ref), u25 (ref), u344 (ref)
                                    if u27 and ((u26 or u31.TempAiming) and (u20("FPS Aim Down Sights") and not DeltaFramework.UIS.VREnabled and not ((not u25 or u25.Obj.Name == "Minigun") and u25)) or not u20("FPS Show Arms")) then
                                        u344.Transparency = 1;
                                    end;
                                end);
                            elseif u26 or (u31.TempAiming or u335) then
                                task.delay(0.03333333333333333, function() -- Line: 3655
                                    -- upvalues: u335 (copy), u27 (ref), u26 (ref), u31 (ref), u20 (ref), DeltaFramework (ref), u25 (ref), u344 (ref)
                                    if not (u335 or u27 and ((u26 or u31.TempAiming) and (u20("FPS Aim Down Sights") and not DeltaFramework.UIS.VREnabled and not ((not u25 or u25.Obj.Name == "Minigun") and u25)) or not u20("FPS Show Arms"))) then
                                        u344.Transparency = 0;
                                    end;
                                end);
                            else
                                u344.Transparency = 0;
                            end;
                        end;
                    end;
                end;
            else
                u344 = child;

                if ClassName == "Folder" then
                    for i, descendant in ipairs(u344:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.Transparency = u27 and 1 or 0;
                        end;
                    end;
                elseif u344.Name == "Head" and (u344:IsA("BasePart") and not u335) then
                    if u344:FindFirstChild("Tag") then
                        v345 = u344.Tag;
                        v346 = DeltaFramework.PlayerGui.Utility.Version.Visible;

                        if v346 then
                            v347 = u27 or u338 or (u26 or u31.TempAiming) and shared_Camera.Distance <= 8;
                            v346 = not v347;
                        end;

                        v345.Enabled = v346;
                    end;

                    if not u344:HasTag("c") then
                        u348 = u12;
                        v349 = u27 and (u26 or u31.TempAiming) and (u20("FPS Aim Down Sights") and not DeltaFramework.UIS.VREnabled) and (u25 and u25.Obj.Name ~= "Minigun" and true or not u25);

                        if u27 and not v349 or u344:GetAttribute("ExclusiveHeadTransparency") ~= nil then
                            u344.Transparency = 1;
                        elseif (u26 or u31.TempAiming) and not (v349 or u25 and u25.Obj.Name == "Minigun") then
                            task.delay(0.016666666666666666, function() -- Line: 3590
                                -- upvalues: u348 (copy), u12 (ref), u344 (ref), u27 (ref), u338 (ref), u31 (ref)
                                if not (u348 and (u12 == u348 and (u344.Parent == u348 and u348:FindFirstChild("Head") == u344))) then
                                    return;
                                end;

                                u344.Transparency = (u27 or (u338 or (u31.HasLimitedReplaceHead or u344:GetAttribute("ExclusiveHeadTransparency") ~= nil))) and 1 or 0;
                            end);
                        elseif (u26 or u31.TempAiming) and (v349 and (u31.FPSAim and not u93)) then
                            v350, v351 = u15:MouseXY(workspace.CurrentCamera);
                            v352 = task.delay;
                            v353 = math.abs(v351 * 5);
                            v352(1 / (math.min(v353, 7.5) + 4), function() -- Line: 3597
                                -- upvalues: u348 (copy), u12 (ref), u344 (ref), u27 (ref), u26 (ref), u31 (ref), u20 (ref), DeltaFramework (ref), u25 (ref), u338 (ref)
                                if not (u348 and (u12 == u348 and (u344.Parent == u348 and u348:FindFirstChild("Head") == u344))) then
                                    return;
                                end;

                                if u27 and (u26 or u31.TempAiming) and (u20("FPS Aim Down Sights") and not DeltaFramework.UIS.VREnabled and not ((not u25 or u25.Obj.Name == "Minigun") and u25)) then
                                    u344.Transparency = (u27 or (u338 or (u31.HasLimitedReplaceHead or u344:GetAttribute("ExclusiveHeadTransparency") ~= nil))) and 1 or 0;
                                end;
                            end);
                        elseif (u25 and u25.Obj.Name == "Minigun" or (DeltaFramework.UIS.VREnabled or not u20("FPS Aim Down Sights"))) and not u27 then
                            if u20("FPS Aim Down Sights") then
                                task.delay(0.05, function() -- Line: 3605
                                    -- upvalues: u348 (copy), u12 (ref), u344 (ref), u27 (ref), u338 (ref), u31 (ref)
                                    if not (u348 and (u12 == u348 and (u344.Parent == u348 and u348:FindFirstChild("Head") == u344))) then
                                        return;
                                    end;

                                    if not u27 then
                                        u344.Transparency = (u27 or (u338 or (u31.HasLimitedReplaceHead or u344:GetAttribute("ExclusiveHeadTransparency") ~= nil))) and 1 or 0;
                                    end;
                                end);
                            else
                                u344.Transparency = (u27 or (u338 or (u31.HasLimitedReplaceHead or u344:GetAttribute("ExclusiveHeadTransparency") ~= nil))) and 1 or 0;
                            end;
                        elseif u335 then
                            u344.Transparency = 1;
                        else
                            u344.Transparency = (u27 or (u338 or (u31.HasLimitedReplaceHead or u344:GetAttribute("ExclusiveHeadTransparency") ~= nil))) and 1 or 0;
                        end;
                    end;

                    v354 = u344:FindFirstChild("face");

                    if v354 then
                        v354.Transparency = (u27 or (u338 or (u31.HasLimitedReplaceHead or (u344:GetAttribute("ExclusiveHeadTransparency") ~= nil or v354:GetAttribute("ExclusiveHeadTransparency") ~= nil)))) and 1 or 0;
                    end;
                elseif u335 or not (u344:IsA("BasePart") and (u344.Name == "UpperTorso" or (u344.Name == "LowerTorso" or (string.find(string.lower(u344.Name), "arm") or string.find(string.lower(u344.Name), "hand"))))) then
                    if ClassName == "Tool" and u344.Name == "Tracker" then
                        for i, v in ipairs(GunVisuals.GetChildren(u344)) do
                            if v:IsA("BasePart") then
                                if v.Name == "Handle" or u27 and v.Name == "Cylinder.003" then
                                    v.Transparency = 1;
                                else
                                    v.Transparency = u27 and 0.9 or 0;
                                end;

                                v.CastShadow = v.Transparency == 0;

                                for i2, v2 in ipairs(v:QueryDescendants("Texture")) do
                                    if v2.Name == "TeamMasteryTexture" then
                                        v2.LocalTransparencyModifier = u27 and 1 or 0;
                                    end;
                                end;
                            end;
                        end;
                    elseif u344:IsA("Accoutrement") or ClassName == "Model" then
                        v355 = AvatarAccessory.IsBack(u344);
                        v356 = v339 or AvatarAccessory.IsHead(u344);
                        v357 = u344:GetChildren();
                        v358 = v355 and ((u26 or u31.TempAiming) and not u27) and AvatarAccessory.HasLargeSpan(v357);
                        v359 = nil;

                        for i, v in ipairs(v357) do
                            if v:IsA("Configuration") then
                                v359 = true;
                                break;
                            end;
                        end;

                        v360 = u344.Name;

                        for i, v in ipairs(v357) do
                            if v:IsA("BasePart") then
                                v361 = v.Name;

                                if v361 == "Radio" or v361 == "ANPRC" then
                                    v.Transparency = u27 and 1 or (u12:FindFirstChild("Radio") and 1 or 0);
                                    v.CastShadow = v.Transparency == 0;
                                    v362 = v;
                                elseif v361 == "Pistol" or (v361 == "M9" or (v361 == "Golden Hawk" or (v361 == "Laser Pistol" or v361 == "Freeze Gun"))) then
                                    v.Transparency = u27 and 1 or (u12:FindFirstChild(v361 == "Pistol" and "Pistol" or v361) and 1 or 0);
                                    v.CastShadow = v.Transparency == 0;
                                    v362 = v;

                                    for i2, child2 in ipairs(v:GetChildren()) do
                                        if child2.ClassName == "Texture" then
                                            child2.Transparency = v362.CastShadow and 0.25 or 1;
                                        end;
                                    end;
                                elseif v361 == "Baton" or v360 == "TorsoAccessory" and v361 == "Knife" then
                                    v.Transparency = u27 and 1 or ((u12:FindFirstChild(v361) or not u31.HasTool[v]) and 1 or 0);
                                    v.CastShadow = v.Transparency == 0;
                                    v362 = v;

                                    for i2, child2 in ipairs(v:GetChildren()) do
                                        if child2.ClassName == "Texture" then
                                            child2.Transparency = v362.CastShadow and 0.25 or 1;
                                        end;
                                    end;
                                elseif v360 == "β-7 Crowbar" and (v361 == "Crowbar" or v361 == "Spear") then
                                    v.Transparency = u27 and 1 or ((u12:FindFirstChild("Crowbar") or not u31.HasTool[v]) and 1 or 0);
                                    v.CastShadow = v.Transparency == 0;
                                    v362 = v;

                                    for i2, child2 in ipairs(v:GetChildren()) do
                                        if child2.ClassName == "Texture" then
                                            child2.Transparency = v362.CastShadow and 0.25 or 1;
                                        end;
                                    end;
                                elseif v360 == "RRT Sledgehammer" and v361 == "Sledgehammer" then
                                    v363 = u12:FindFirstChildOfClass("Tool");

                                    if v363 and v363.Name ~= "RRT Sledgehammer" then
                                        v363 = nil;
                                    end;

                                    v.Transparency = u27 and 1 or ((v363 or not u31.HasTool[v]) and 1 or 0);
                                    v.CastShadow = v.Transparency == 0;
                                    v362 = v;

                                    for i2, child2 in ipairs(v:GetChildren()) do
                                        if child2.ClassName == "Texture" then
                                            child2.Transparency = v362.CastShadow and 0.25 or 1;
                                        end;
                                    end;
                                elseif v360 == "ShieldAccessory" and v361 ~= "Handle" then
                                    v.Transparency = u27 and 1 or (u12:FindFirstChild("Shield") and 1 or (u344:GetAttribute("OGT") or 0));
                                    v362 = v;
                                else
                                    if v:FindFirstChild("ActualTransparency") == nil then
                                        v364 = Instance.new("NumberValue");
                                        v364.Name = "ActualTransparency";
                                        v364.Value = v.Transparency;
                                        v364.Parent = v;
                                    end;

                                    v365 = ((v361 ~= "FrontLens" or v361 == "FrontLens" and not DeltaFramework.CS:HasTag(v, "Transparent")) and true or false) and v.ActualTransparency.Value or (DeltaFramework.CS:HasTag(u12, "NVG") and not u27 and 0 or 1);

                                    if v361 == "Balaclava" then
                                        v365 = v:GetAttribute("OriginalTransparency") or v365;
                                    end;

                                    v366 = v:GetAttribute("U11Visibility");

                                    if v366 == nil then
                                        v366 = v365;
                                    end;

                                    u367 = ((v361 == "Balaclava" or (v361 == "GogglesGlass" or (v361 == "GogglesFrame" or (v361 == "Meshes/Armed gentleman_Cube.009" or (v361 == "Meshes/Armed gentleman_Cube.014" or v361 == "Mandible"))))) and u31.HasLimitedReplaceHead or (v361 == "Meshes/Tank" or (v361 == "B7Backpack" or (v361 == "IFBackpack" or (v361 == "BackPack" or (v361 == "Backpack" or v361 == "GOCPatch" and v360 == "TorsoAccessory"))))) and u31.HasLimitedReplaceBackpack) and 1 or (v361 == "Balaclava" and (u31.HasLimitedBalaclava and (u31.HasLimitedBalaclava == true or v360 ~= "Arctic Fighter|Arctic Balaclava" and (v360 ~= "Jungle|Jungle Camo Balaclava" and v360 ~= "Oriental|Oriental Balaclava"))) and 1 or v366);

                                    if v361 == "Handle" then
                                        u367 = (v359 and 3 or 2) < #v357 and 1 or u367;
                                    end;

                                    if v355 or (v361:lower():find("backpack", 1, true) or v361 == "Meshes/Tank") then
                                        if v358 then
                                            v368 = v358;
                                        else
                                            v368 = not v355 and (u26 or u31.TempAiming) and AvatarAccessory.IsLarge(v.Size);
                                        end;

                                        if u27 then
                                            u367 = 1;
                                        elseif v368 then
                                            u367 = math.max(u367, 0.5) or u367;
                                        end;

                                        v.Transparency = u367;
                                        v.CastShadow = v.Transparency == u367;
                                    elseif v356 or (v360 == "HeadAccessory" or (v360 == "Helmet" or (v360 == "Head" or (DeltaFramework.CS:HasTag(u344, "HatHair") or ClassName == "Accessory" and (u344.AccessoryType == Enum.AccessoryType.Hat or (u344.AccessoryType == Enum.AccessoryType.Hair or u344.AccessoryType == Enum.AccessoryType.Face)))))) then
                                        u369 = u31.HeadVisibility[v];

                                        if not u369 then
                                            u369 = {};
                                            u31.HeadVisibility[v] = u369;
                                        end;

                                        u369.ActualTransparency = u367;
                                        u369.Transparency = u31.HasLimitedReplaceHead and 1 or u367;

                                        if u27 or u338 then
                                            u369.Pending = nil;
                                            u369.Hidden = true;
                                            v.Transparency = 1;
                                            v.CastShadow = false;
                                        elseif u369.Hidden then
                                            if not u369.Pending then
                                                u370 = {};
                                                u371 = u12;
                                                u369.Pending = u370;
                                                task.delay(0.05, function() -- Line: 3807
                                                    -- upvalues: u31 (ref), v (copy), u369 (ref), u370 (copy), u12 (ref), u371 (copy), u27 (ref)
                                                    if u31.HeadVisibility[v] ~= u369 or u369.Pending ~= u370 then
                                                        return;
                                                    end;

                                                    u369.Pending = nil;

                                                    if u12 ~= u371 or (not v.Parent or u27) then
                                                        return;
                                                    end;

                                                    u369.Hidden = false;
                                                    v.Transparency = u369.Transparency;
                                                    v.CastShadow = u369.Transparency == u369.ActualTransparency;
                                                end);
                                            end;
                                        else
                                            v.Transparency = u369.Transparency;
                                            v.CastShadow = u369.Transparency == u367;
                                        end;
                                    elseif (u26 or u31.TempAiming) and not u27 then
                                        task.delay(0.016666666666666666, function() -- Line: 3824
                                            -- upvalues: v (copy), u27 (ref), u344 (ref), u94 (ref), u20 (ref), u26 (ref), u31 (ref), u367 (ref)
                                            v.Transparency = u27 and (u344.Name ~= "IA Watch" and u344.Name ~= "ISD Watch" or (u94 or not u20("FPS Show Arms"))) and 1 or ((u26 or u31.TempAiming) and string.find(string.lower(u344.Name), "wings") and math.max(u367, 0.5) or u367);
                                            v.CastShadow = v.Transparency == u367;
                                        end);
                                    elseif (u26 or u31.TempAiming) and (u27 and (u31.FPSAim and not u93)) then
                                        task.delay(0.25, function() -- Line: 3839
                                            -- upvalues: u27 (ref), u26 (ref), u31 (ref), u20 (ref), DeltaFramework (ref), u25 (ref), v (copy), u344 (ref), u94 (ref), u367 (ref)
                                            if u27 and ((u26 or u31.TempAiming) and (u20("FPS Aim Down Sights") and not DeltaFramework.UIS.VREnabled and not ((not u25 or u25.Obj.Name == "Minigun") and u25)) or not u20("FPS Show Arms")) and u31.FPSAim then
                                                v.Transparency = u27 and (u344.Name ~= "IA Watch" and u344.Name ~= "ISD Watch" or (u94 or not u20("FPS Show Arms"))) and 1 or ((u26 or u31.TempAiming) and string.find(string.lower(u344.Name), "wings") and math.max(u367, 0.5) or u367);
                                                v.CastShadow = v.Transparency == u367;
                                            end;
                                        end);
                                    else
                                        if u27 and (u344.Name ~= "IA Watch" and u344.Name ~= "ISD Watch" or (u94 or not u20("FPS Show Arms"))) then
                                            u367 = 1;
                                        elseif (u26 or u31.TempAiming) and string.find(string.lower(u344.Name), "wings") then
                                            u367 = math.max(u367, 0.5) or u367;
                                        end;

                                        v.Transparency = u367;
                                        v.CastShadow = v.Transparency == u367;
                                    end;

                                    if v361 == "Stick" then
                                        v372 = v:FindFirstChildWhichIsA("ParticleEmitter");

                                        if v372 then
                                            v372.Enabled = not (u27 or u338);
                                            v362 = v;
                                        else
                                            v362 = v;
                                        end;
                                    elseif v361 == "Blade" then
                                        v373 = v:QueryDescendants("ParticleEmitter");

                                        if v373 then
                                            v362 = v;

                                            for i2, v2 in ipairs(v373) do
                                                v2.Enabled = not (u27 or u338);
                                            end;
                                        else
                                            v362 = v;
                                        end;
                                    else
                                        v362 = v;
                                    end;
                                end;

                                if v361 == "WatchUI" then
                                    v374 = v362.UI;
                                    v375 = u20("FPS Show Arms");

                                    if v375 then
                                        v376 = u27 and u94;
                                        v375 = not v376;
                                    end;

                                    v374.Enabled = v375;
                                elseif v361 == "FlagDecal" then
                                    v377 = v362:FindFirstChildOfClass("Decal");

                                    if v377 then
                                        v377.Transparency = (u27 or u94) and 1 or 0;
                                    end;
                                else
                                    v378 = v362:GetAttribute("FlagPatchHide");

                                    if v378 == true then
                                        v379 = u344:FindFirstChild("FlagDecal");

                                        if v379 then
                                            v380 = v379:FindFirstChildOfClass("Decal");
                                            v362.Transparency = (u27 or u94) and 1 or (v380 and (v380.TextureContent.Uri or "") == "" and 0 or (v380 and 1 or 0));
                                        end;
                                    elseif v378 == false then
                                        v381 = u344:FindFirstChild("FlagDecal");

                                        if v381 then
                                            v382 = v381:FindFirstChildOfClass("Decal");
                                            v362.Transparency = (u27 or u94 or v382 and (v382.TextureContent.Uri or "") == "") and 1 or (v382 and 0 or 1);
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    elseif ClassName == "Tool" and (u25 and u25.Obj == u344) then
                        for i, v in ipairs(GunVisuals.GetDescendants(u344)) do
                            if v:IsA("BasePart") or (v:IsA("Texture") or v:IsA("Decal")) then
                                if u344.Name == "Honey Badger" and v.Name == "Handle" then
                                    v.Transparency = 1;
                                    v383 = v:FindFirstChild("ActualTransparency");

                                    if v383 then
                                        v383.Value = 1;
                                    end;
                                elseif u27 and (u26 or u31.TempAiming) and u31.FPSAim then
                                    if v:FindFirstChild("ActualTransparency") == nil then
                                        v384 = Instance.new("NumberValue");
                                        v384.Name = "ActualTransparency";
                                        v384.Value = u31.ReloadMagazineHidden and u31.ReloadMagazineHidden[v] or v.Transparency;
                                        v384.Parent = v;
                                    end;

                                    v.Transparency = 1;
                                elseif v:FindFirstChild("ActualTransparency") then
                                    u385 = v.ActualTransparency.Value;

                                    if u25.Obj.Name == "M250" and (u25.CurrentAmmo < 17 and (string.find(v.Name, "Bullet") and tonumber(v.Name:sub(7)) > u25.CurrentAmmo)) then
                                        u385 = 1;
                                    elseif v.Name == "Laser2" then
                                        v386 = u344:FindFirstChild("Laser");
                                        u385 = v386 and v386:FindFirstChild("ActualTransparency") and (v386.ActualTransparency.Value == 0 and 1 or 0) or u385;
                                    elseif v.Name == "Laser" then
                                        v387 = u344:FindFirstChild("Laser2");

                                        if v387 then
                                            v387.Transparency = u385 == 0 and 1 or 0;
                                        end;
                                    end;

                                    if u27 then
                                        task.delay(0.06666666666666667, function() -- Line: 3938
                                            -- upvalues: u27 (ref), u26 (ref), u31 (ref), v (copy), u385 (ref)
                                            if not (u27 and (u26 or u31.TempAiming) and u31.FPSAim) then
                                                v.Transparency = u31.ReloadMagazineHidden and u31.ReloadMagazineHidden[v] ~= nil and 1 or u385;
                                            end;
                                        end);
                                    else
                                        v.Transparency = u31.ReloadMagazineHidden and u31.ReloadMagazineHidden[v] ~= nil and 1 or u385;
                                    end;

                                    if v.Name == "Laser" or (v.Name == "Laser2" or v.Name == "Suppressor") then
                                        v.ActualTransparency:Destroy();
                                    end;
                                end;
                            elseif v:IsA("Beam") or (v:IsA("Light") or (v:IsA("RopeConstraint") or v:IsA("ParticleEmitter"))) then
                                if v:IsA("Light") and (v.Name == "Flashlight" and (v.Parent and v.Parent.Name == "Meshes/GunFlashlight_Cylinder.019")) then
                                    if v:GetAttribute("Enabled") == true then
                                        v388 = u27 and (u26 or u31.TempAiming) and u31.FPSAim;
                                        v389 = not v388;
                                    else
                                        v389 = false;
                                    end;

                                    v.Enabled = v389;
                                    v:SetAttribute("WasEnabled", nil);
                                elseif u27 and (u26 or u31.TempAiming) and u31.FPSAim then
                                    if v:GetAttribute("WasEnabled") == nil then
                                        v:SetAttribute("WasEnabled", v.Enabled);
                                    end;

                                    v.Enabled = false;
                                elseif v:GetAttribute("WasEnabled") ~= nil then
                                    if v:IsA("Light") then
                                        v390 = DeltaFramework.ReplicatedStorage.Alarms:GetAttribute("Blackout") or workspace:FindFirstChild("NUKEEVENT") and #workspace:FindFirstChild("NUKEEVENT"):GetChildren() <= 1;
                                        v.Enabled = v390;
                                    else
                                        v.Enabled = v:GetAttribute("WasEnabled");
                                    end;

                                    v:SetAttribute("WasEnabled", nil);
                                end;
                            elseif v.Name == "ActualTransparency" and (v.Parent and (v.Parent.ClassName == "ImageLabel" and not u94)) then
                                if v.Parent.Name == "LaserDot" then
                                    v.Parent.ImageTransparency = v.Value;
                                    v:Destroy();
                                else
                                    v.Parent.ImageTransparency = 1;
                                    task.delay(1.5, function() -- Line: 3978
                                        -- upvalues: v (copy), u27 (ref), u26 (ref), u31 (ref)
                                        if v.Parent and not (u27 and (u26 or u31.TempAiming) and u31.FPSAim) then
                                            v.Parent.ImageTransparency = v.Value;
                                            v:Destroy();
                                        end;
                                    end);
                                end;
                            end;
                        end;
                    end;
                elseif not u344:HasTag("c") then
                    if u344.Name == "UpperTorso" or u344.Name == "LowerTorso" then
                        if (u26 or u31.TempAiming) and not u27 then
                            task.delay(0.016666666666666666, function() -- Line: 3631
                                -- upvalues: u344 (ref), u27 (ref), u335 (copy)
                                u344.Transparency = (u27 or u335) and 1 or 0;
                            end);
                        elseif u335 then
                            u344.Transparency = 1;
                        else
                            u344.Transparency = u27 and 1 or 0;
                        end;
                    else
                        if u335 then
                            u344.Transparency = u27 and 1 or 0;
                        end;

                        v391 = u27;

                        if v391 then
                            if (u26 or u31.TempAiming) and (u20("FPS Aim Down Sights") and not DeltaFramework.UIS.VREnabled) then
                                if u25 and u25.Obj.Name ~= "Minigun" then
                                    v391 = true;
                                else
                                    v391 = not u25 or not u20("FPS Show Arms");
                                end;
                            else
                                v391 = not u20("FPS Show Arms");
                            end;
                        end;

                        if v391 and not u335 then
                            task.delay(1 / (u93 and 15 or 30), function() -- Line: 3647
                                -- upvalues: u27 (ref), u26 (ref), u31 (ref), u20 (ref), DeltaFramework (ref), u25 (ref), u344 (ref)
                                if u27 and ((u26 or u31.TempAiming) and (u20("FPS Aim Down Sights") and not DeltaFramework.UIS.VREnabled and not ((not u25 or u25.Obj.Name == "Minigun") and u25)) or not u20("FPS Show Arms")) then
                                    u344.Transparency = 1;
                                end;
                            end);
                        elseif u26 or (u31.TempAiming or u335) then
                            task.delay(0.03333333333333333, function() -- Line: 3655
                                -- upvalues: u335 (copy), u27 (ref), u26 (ref), u31 (ref), u20 (ref), DeltaFramework (ref), u25 (ref), u344 (ref)
                                if not (u335 or u27 and ((u26 or u31.TempAiming) and (u20("FPS Aim Down Sights") and not DeltaFramework.UIS.VREnabled and not ((not u25 or u25.Obj.Name == "Minigun") and u25)) or not u20("FPS Show Arms"))) then
                                    u344.Transparency = 0;
                                end;
                            end);
                        else
                            u344.Transparency = 0;
                        end;
                    end;
                end;
            end;
        end;
    end;

    local v392 = u31.Holsters and u31.Holsters[Player];

    if v392 and v392.Character == u12 then
        for _, v in pairs(v392.Items) do
            local v393 = v.Equipped and v.Equipped.Parent == u12;
            local v394 = v;

            for _, v2 in ipairs(v.Parts or {}) do
                local v395 = u27;

                if not v395 then
                    if v393 then
                        v395 = v393;
                    else
                        v395 = v394.RequiresHas and not u31.HasTool[v2];
                    end;
                end;

                u31.HolsterEffects.SetHidden(v394.PartEffects and v394.PartEffects[v2], v395);

                if v2.Transparency ~= (v395 and 1 or 0) then
                    v2.Transparency = v395 and 1 or 0;
                end;

                if v2.CastShadow ~= not v395 then
                    v2.CastShadow = not v395;
                end;

                if v394.Textures ~= false then
                    for _, v3 in ipairs(v394.PartTextures[v2] or {}) do
                        if v3.Transparency ~= (v395 and 1 or 0.25) then
                            v3.Transparency = v395 and 1 or 0.25;
                        end;
                    end;
                end;
            end;
        end;
    end;
end;

function u31.RefreshCameraVisibility() -- Line: 4016
    -- upvalues: u27 (ref), u287 (ref)
    if not u27 then
        u287 = true;

        return;
    end;

    u287 = false;
    FPSCharacter();
end;

local u396 = {};
local u397 = false;
local u398 = nil;
local u399 = nil;
local u400 = 0;
local u401 = false;
local u402 = nil;
local u403 = nil;
local u404 = nil;
local u405 = nil;
local u406 = nil;
local u407 = {};
local Reset = DeltaFramework.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Reset");
DeltaFramework.ReplicatedStorage:WaitForChild("Bindables"):WaitForChild("ResetButton").Event:Connect(function() -- Line: 4045
    -- upvalues: Player (copy), Reset (copy)
    if not (Player.Character and Player.Character:FindFirstChildOfClass("Humanoid")) then
        return;
    end;

    Reset:FireServer();
end);

function FixJumpPower(p408: userdata?, p409: boolean?)
    -- upvalues: Player (copy), DeltaFramework (copy)
    local v410 = p408 or Player.Character;

    if not (v410 and v410:FindFirstChildOfClass("Humanoid")) then
        return;
    end;

    local v411 = 50;

    if not DeltaFramework.CS:HasTag(v410, "076") then
        v411 = os.time() - (tonumber(v410:GetAttribute("966Target")) or os.time()) > 20 and 25 or v411;
    end;

    if p409 then
        return v411;
    end;

    v410.Humanoid.JumpPower = v411;
end;

task.spawn(function() -- Line: 4072
    -- upvalues: u31 (copy), DeltaFramework (copy), Player (copy)
    u31.PreviewCleanup = require(DeltaFramework.ReplicatedStorage:WaitForChild("BuildPreviewLifecycle")).Watch(Player);
    script.Destroying:Connect(u31.PreviewCleanup);
end);
local u412 = nil;
u31.TogglingNVG = nil;
u31.NVGState = {
    Revision = 0,
    AnimationRevision = 0,
    Connections = {}
};

function u31.CheckNVGHelmet() -- Line: 4083
    -- upvalues: u31 (copy), u12 (ref), Player (copy), Mode (copy), DeltaFramework (copy)
    local NVGState = u31.NVGState;
    NVGState.Revision = NVGState.Revision + 1;
    local Revision = NVGState.Revision;

    if NVGState.Pending then
        task.cancel(NVGState.Pending);
        NVGState.Pending = nil;
    end;

    NVGState.Pending = task.delay(0.75, function() -- Line: 4094
        -- upvalues: NVGState (copy), Revision (copy), u12 (ref), Player (ref), u31 (ref), Mode (ref), DeltaFramework (ref)
        NVGState.Pending = nil;

        if NVGState.Revision ~= Revision or (NVGState.Character ~= u12 or Player.Character ~= u12) then
            return;
        end;

        if u31.TogglingNVG or Mode.Value == "Infection" then
            return;
        end;

        local NVG = DeltaFramework.Lighting:FindFirstChild("NVG");

        if not (NVG and NVG.Enabled) then
            return;
        end;

        local v413 = u12 and u12:FindFirstChild("Helmet");

        if v413 and v413:IsA("ObjectValue") then
            v413 = v413.Value or v413;
        end;

        local v414;

        if v413 then
            v414 = v413:FindFirstChild("NVGGrip");
        else
            v414 = v413;
        end;

        if v414 then
            v414 = v414:FindFirstChild("Motor6D");
        end;

        local v415 = not u12:GetAttribute("HelmetNVGHidden");

        if v415 then
            if v414 then
                if v414.DesiredAngle < 0 then
                    v415 = true;
                else
                    v415 = v413:FindFirstChild("Back.acc") and v414.DesiredAngle == 0;
                end;
            else
                v415 = v414;
            end;
        end;

        if not v415 and type(shared.NVG) == "function" then
            shared.NVG(true);
        end;
    end);
end;

function u31.WatchNVGHelmet() -- Line: 4115
    -- upvalues: u31 (copy), u12 (ref), Player (copy), DeltaFramework (copy), Mode (copy)
    local NVGState = u31.NVGState;

    for _, v in ipairs(NVGState.Connections) do
        v:Disconnect();
    end;

    table.clear(NVGState.Connections);
    NVGState.Character = u12;

    local function Connect(p416, p417) -- Line: 4121
        -- upvalues: NVGState (copy)
        table.insert(NVGState.Connections, p416:Connect(p417));
    end;

    local function Rebind() -- Line: 4125
        -- upvalues: NVGState (copy), u12 (ref), Player (ref), u31 (ref)
        if NVGState.RebindPending then
            return;
        end;

        NVGState.RebindPending = task.defer(function() -- Line: 4127
            -- upvalues: NVGState (ref), u12 (ref), Player (ref), u31 (ref)
            NVGState.RebindPending = nil;

            if NVGState.Character == u12 and Player.Character == u12 then
                u31.WatchNVGHelmet();
                FPSCharacter();
            end;
        end);
    end;

    if u12 and Player.Character == u12 then
        local Helmet = u12:FindFirstChild("Helmet");

        if Helmet and Helmet:IsA("ObjectValue") then
            local PropertyChangedSignal = Helmet:GetPropertyChangedSignal("Value");
            table.insert(NVGState.Connections, PropertyChangedSignal:Connect(Rebind));
            Helmet = Helmet.Value;
        end;

        if Helmet then
            table.insert(NVGState.Connections, Helmet.DescendantAdded:Connect(Rebind));
            table.insert(NVGState.Connections, Helmet.DescendantRemoving:Connect(Rebind));
            table.insert(NVGState.Connections, Helmet.AncestryChanged:Connect(Rebind));
            local NVGGrip = Helmet:FindFirstChild("NVGGrip");

            if NVGGrip then
                NVGGrip = NVGGrip:FindFirstChild("Motor6D");
            end;

            if NVGGrip then
                local PropertyChangedSignal = NVGGrip:GetPropertyChangedSignal("DesiredAngle");
                table.insert(NVGState.Connections, PropertyChangedSignal:Connect(u31.CheckNVGHelmet));
            end;
        end;

        local NVG = DeltaFramework.Lighting:FindFirstChild("NVG");

        if NVG then
            local PropertyChangedSignal = NVG:GetPropertyChangedSignal("Enabled");
            table.insert(NVGState.Connections, PropertyChangedSignal:Connect(u31.CheckNVGHelmet));
        end;

        local PropertyChangedSignal = Mode:GetPropertyChangedSignal("Value");
        table.insert(NVGState.Connections, PropertyChangedSignal:Connect(u31.CheckNVGHelmet));
        local AttributeChangedSignal = u12:GetAttributeChangedSignal("HelmetNVGHidden");
        table.insert(NVGState.Connections, AttributeChangedSignal:Connect(u31.CheckNVGHelmet));
    end;

    u31.CheckNVGHelmet();
end;

function u31.Update076State(p418) -- Line: 4167
    -- upvalues: Player (copy), u31 (copy), u14 (copy)
    if p418 then
        if p418 == Player.Character then
            p418 = p418:HasTag("076");
        else
            p418 = false;
        end;
    end;

    if u31.Is076 and not p418 then
        u14:Stop("SCP076Idle", 0.15);
        u14:Stop("SCP076Walk", 0.15);
        u14:Stop("SCP076Run", 0.15);
    end;

    u31.Is076 = p418;
end;

function u31.RestorePlayerCamera() -- Line: 4180
    -- upvalues: u31 (copy), Player (copy)
    if not u31.RestoringCamera then
        u31.RestoringCamera = true;
        local v419 = 0;
        local u420;

        repeat
            v419 = v419 + task.wait();
            u420 = workspace.CurrentCamera or workspace:FindFirstChildOfClass("Camera");
        until u420 or v419 >= 5;

        if not u420 then
            u420 = Instance.new("Camera");
            u420.Parent = workspace;
        end;

        u31.RestoringCamera = nil;
        local Character = Player.Character;
        local v421;

        if Character then
            v421 = Character:FindFirstChildOfClass("Humanoid");
        else
            v421 = Character;
        end;

        if v421 then
            u420.CameraSubject = v421;
        end;

        if workspace.CurrentCamera ~= u420 then
            workspace.CurrentCamera = u420;
        end;

        task.delay(1, function() -- Line: 4206
            -- upvalues: Character (copy), Player (ref), u420 (ref)
            if not (Character and (Player.Character == Character and workspace.CurrentCamera == u420)) then
                return;
            end;

            local v422 = Character:FindFirstChildOfClass("Humanoid");

            if v422 then
                u420.CameraSubject = v422;
            end;
        end);

        return u420;
    end;
end;

function CharacterEvent(u423)
    -- upvalues: Player (copy), u31 (copy), DeltaFramework (copy), u412 (ref), u397 (ref), u14 (copy), u66 (copy), u82 (ref), u27 (ref), u398 (ref), shared_Camera (copy), u12 (ref), u25 (ref), WeaponUI (copy), u181 (ref), u182 (ref), u183 (ref), u178 (copy), u184 (ref), u396 (ref), u400 (ref), u19 (copy), u69 (ref), Color3_fromRGB (copy), Color3_new (copy), u68 (ref), u26 (ref), u399 (ref), TweenInfo_new_ret (ref)
    if not u423 or u423 ~= Player.Character then
        return;
    end;

    u31.Update076State(nil);

    if u31.ClearCameraConnections then
        u31.ClearCameraConnections();
    end;

    u31.CameraView = nil;
    local NVGState = u31.NVGState;
    NVGState.Revision = NVGState.Revision + 1;

    for _, v in ipairs(NVGState.Connections) do
        v:Disconnect();
    end;

    table.clear(NVGState.Connections);

    if NVGState.Pending then
        task.cancel(NVGState.Pending);
        NVGState.Pending = nil;
    end;

    if NVGState.RebindPending then
        task.cancel(NVGState.RebindPending);
        NVGState.RebindPending = nil;
    end;

    NVGState.Character = nil;
    NVGState.AnimationRevision = NVGState.AnimationRevision + 1;
    u31.TogglingNVG = nil;
    u31.FPSNVGArmToggle = nil;
    u31.BatonStunned = false;
    u31.LowerTorso = nil;
    u31.Hum = nil;
    u31.RootPart = nil;
    shared.Infected299 = nil;

    if not u423:FindFirstChildOfClass("Humanoid") then
        return;
    end;

    if DeltaFramework:Get("EffectsAPI"):Get("Thermal").Enabled then
        DeltaFramework:Get("EffectsAPI"):Disable("Thermal");
    end;

    u412 = nil;
    u397 = false;
    u423.Humanoid:WaitForChild("Animator", 5);
    task.wait(0.5);

    if Player.Character ~= u423 then
        return;
    end;

    u31.Update076State(u423);
    pcall(task.spawn, u14.Setup, u14, u66);

    if u14.Cache.Lunge then
        u14.Cache.Lunge.Priority = Enum.AnimationPriority.Action4;
        u14.Cache.Lunge.Looped = false;
    end;

    DeltaFramework.UIS.MouseIconEnabled = u82 and (not u27 or u31.CharacterViewing);
    u398 = nil;
    shared_Camera.AimingDistance = 0;
    spawn(function() -- Line: 4272
        -- upvalues: DeltaFramework (ref)
        pcall(function() -- Line: 4272
            -- upvalues: DeltaFramework (ref)
            DeltaFramework.StarterGui:SetCore("ResetButtonCallback", DeltaFramework.ReplicatedStorage.Bindables.ResetButton);
        end);
    end);
    u12 = u423;
    u31.WatchNVGHelmet();
    u31.BatonStunned = u423:HasTag("BatonStunned");
    DeltaFramework.Mouse.TargetFilter = u12;

    if u25 then
        UnequipGun();
        WeaponUI.Sniper.Visible = false;
    end;

    if shared.TempHologram then
        pcall(shared.TempHologram.Destroy, shared.TempHologram);
        shared.TempHologram = nil;
    end;

    if Player.Team then
        if Player.Team.Name == "Class - D" then
            u181 = 0;

            if Player:GetAttribute("FirstTestGuide") and not Player:GetAttribute("DelayedCDTutorialPending") then
                local Position = u423:GetPivot().Position;
                local v424 = workspace:FindFirstChild("Class - D Cells");
                local v425 = v424 and v424:FindFirstChild("Inner");
                local v426 = 16;

                for _, v in v425 and v425:GetChildren() or {} do
                    if v.Name == "CellDoor" then
                        local v427 = v:GetPivot().Position - Position;
                        local vector_magnitude_ret = vector.magnitude(v427);

                        if vector_magnitude_ret < v426 then
                            local LookVector = v:GetPivot().LookVector;

                            if LookVector:Dot(v427) < 0 then
                                LookVector = -LookVector;
                            end;

                            u181 = math.atan2(LookVector.X, -LookVector.Z);
                            u182 = -0.15;
                            v426 = vector_magnitude_ret;
                        end;
                    end;
                end;
            end;
        elseif Player.Team.Name == "Security Department" then
            u181 = 0;
            u182 = -0.3141592653589793;
        end;
    end;

    u183 = u178;
    u184 = u178;
    u31.GamepadSprint:Reset();
    u31.ResetArrowInput();
    u31.Climbing = false;
    u31.InAirVehicle = nil;
    u31.AbleSwordEquipped = nil;
    u31.HasBeenCantShoot = nil;

    if not u12:FindFirstChildOfClass("Humanoid") then
        u12:WaitForChild("Humanoid", 1);

        if not u12:FindFirstChildOfClass("Humanoid") then
            return;
        end;
    end;

    u12.Humanoid.WalkSpeed = 14;
    pcall(function() -- Line: 4348
        -- upvalues: DeltaFramework (ref)
        DeltaFramework.PlayerGui.Utility.EMFReading.Visible = false;
        DeltaFramework.PlayerGui.Utility.Undetain.Visible = false;
        DeltaFramework.PlayerGui.Utility.DetainMode.Visible = false;
        DeltaFramework.PlayerGui.Utility.AuthorizeTip.Visible = false;

        if DeltaFramework.PlayerGui.Utility.CameraExit.Visible then
            ExitCameras();
        end;
    end);

    if #u396 > 0 then
        for _, v in ipairs(u396) do
            v[1]:Disconnect();
        end;

        u396 = {};
    end;

    local u428 = u423:FindFirstChildOfClass("Humanoid");

    if Player.Character ~= u423 or not u428 then
        return;
    end;

    local u429 = 0;
    u400 = 0;
    local v432 = { u428.StateChanged:Connect(function(p430, p431) -- Line: 4376
            -- upvalues: Player (ref), u423 (copy), u12 (ref), u428 (copy), u400 (ref), u19 (ref), u429 (ref), u31 (ref), u14 (ref), u69 (ref)
            if Player.Character ~= u423 or (u12 ~= u423 or not (u423.Parent and (u428.Parent == u423 and u428.Health > 0))) then
                return;
            end;

            if p431 == Enum.HumanoidStateType.Jumping and u428.JumpPower > 0 then
                local os_clock_ret = os.clock();

                if u400 <= os_clock_ret then
                    local workspace_CurrentCamera = workspace.CurrentCamera;

                    if workspace_CurrentCamera then
                        workspace_CurrentCamera = u19:IsInLocation("SCP-106 Obby", workspace_CurrentCamera.CFrame.Position);
                    end;

                    u400 = os_clock_ret + (workspace_CurrentCamera and 0.65 or 1.5);
                    u429 = os_clock_ret + 0.15;
                end;
            end;

            if p431 == Enum.HumanoidStateType.Climbing then
                u31.Climbing = true;
                u14:Stop("Run", 0.15);
                u14:Stop("SCP001Run", 0.15);
                u14:AdjustSpeed("SCP001Run", 1);
                u14:Stop("RunPistol", 0.15);
                u14:Stop("WeaponlessRun", 0.15);
                u14:Stop("SCP076Walk", 0.15);
                u14:Stop("SCP076Run", 0.15);

                if u69 then
                    SetRun(false, true);
                    u69 = true;
                end;

                shared.FixCharacterSpeed();
            elseif u31.Climbing then
                u31.Climbing = false;

                if u69 then
                    u69 = false;
                    SetRun(true);
                end;
            end;

            if p431 == Enum.HumanoidStateType.Landed then
                local HumanoidRootPart = u423:FindFirstChild("HumanoidRootPart");

                if not HumanoidRootPart then
                    return;
                end;

                if HumanoidRootPart.Velocity.Y <= -80 then
                    u428.WalkSpeed = 1;
                    u14:Play("LandHeavy");
                    task.wait(0.7);

                    if Player.Character == u423 and (u12 == u423 and (u423.Parent and (u428.Parent == u423 and u428.Health > 0))) then
                        shared.FixCharacterSpeed();
                    end;
                elseif HumanoidRootPart.Velocity.Y <= -55 then
                    u428.WalkSpeed = 1;
                    u14:Play("LandSoft");
                    task.wait(0.2);

                    if Player.Character == u423 and (u12 == u423 and (u423.Parent and (u428.Parent == u423 and u428.Health > 0))) then
                        shared.FixCharacterSpeed();
                    end;
                end;
            end;
        end) };
    table.insert(u396, v432);
    local v433 = { u423:GetAttributeChangedSignal("106Slowdown"):Connect(function() -- Line: 4443
            -- upvalues: u12 (ref), u423 (copy), u69 (ref)
            if u12 ~= u423 then
                return;
            end;

            if u69 and u423:GetAttribute("106Slowdown") ~= nil then
                SetRun(false);

                return;
            end;

            shared.FixCharacterSpeed();
        end) };
    table.insert(u396, v433);
    local v434 = { u12:GetAttributeChangedSignal("087Instance"):Connect(function() -- Line: 4453
            shared.FixCharacterSpeed();
        end) };
    table.insert(u396, v434);
    local v435 = { DeltaFramework.RunService.PreSimulation:Connect(function() -- Line: 4458
            -- upvalues: u400 (ref), Player (ref), u423 (copy), u12 (ref), u428 (copy), u31 (ref)
            if u400 == 0 or (Player.Character ~= u423 or (u12 ~= u423 or (u428.Parent ~= u423 or u428.Health <= 0))) then
                return;
            end;

            if u400 <= os.clock() then
                u400 = 0;

                if u428.SeatPart or (u428.Health >= 25 or u31.CannotCripple) then
                    FixJumpPower(u423);
                end;

                return;
            end;

            if u428.SeatPart then
                if u428.JumpPower == 0 then
                    FixJumpPower(u423);
                end;

                return;
            end;

            if u428:GetState() == Enum.HumanoidStateType.Jumping then
                return;
            end;

            if u428.JumpPower ~= 0 then
                u428.JumpPower = 0;
                u428.Jump = false;
            end;
        end) };
    table.insert(u396, v435);
    local v437 = { u428:GetPropertyChangedSignal("Jump"):Connect(function() -- Line: 4485
            -- upvalues: u400 (ref), u428 (copy), Player (ref), u423 (copy), u12 (ref), u429 (ref)
            if u400 == 0 or not (u428.Jump and (Player.Character == u423 and (u12 == u423 and not u428.SeatPart))) then
                return;
            end;

            local os_clock_ret = os.clock();

            if os_clock_ret < u429 or (u400 <= os_clock_ret or (u423:GetAttribute("016Mutation") ~= "Wings" or vector.magnitude(u428.MoveDirection) == 0)) then
                return;
            end;

            local HumanoidRootPart = u423:FindFirstChild("HumanoidRootPart");
            local v436;

            if HumanoidRootPart then
                v436 = HumanoidRootPart:FindFirstChild("RootAttachment");
            else
                v436 = HumanoidRootPart;
            end;

            if not v436 then
                return;
            end;

            u429 = os_clock_ret + 0.5;
            local LinearVelocity = Instance.new("LinearVelocity");
            LinearVelocity.Attachment0 = v436;
            LinearVelocity.RelativeTo = Enum.ActuatorRelativeTo.World;
            LinearVelocity.MaxForce = 50000;
            LinearVelocity.LineVelocity = 25;
            LinearVelocity.LineDirection = Vector3.new(0, 15, 0);
            LinearVelocity.VelocityConstraintMode = Enum.VelocityConstraintMode.Line;
            LinearVelocity.Parent = HumanoidRootPart;
            task.delay(0.1, function() -- Line: 4507
                -- upvalues: LinearVelocity (copy)
                LinearVelocity:Destroy();
            end);
        end) };
    table.insert(u396, v437);
    local v439 = { u12:GetAttributeChangedSignal("PassiveNVG"):Connect(function() -- Line: 4510
            -- upvalues: u12 (ref), DeltaFramework (ref), u31 (ref), Color3_fromRGB (ref), Color3_new (ref)
            if not u12:GetAttribute("PassiveNVG") then
                local v438 = DeltaFramework.Lighting:GetAttribute("CustomAmbient").r * 255;

                if math.floor(v438) == 110 then
                    DeltaFramework.Lighting:SetAttribute("CustomAmbient", nil);
                    DeltaFramework.Lighting.Ambient = DeltaFramework.Lighting.NVG.Enabled and Color3_fromRGB(125, 125, 125) or (DeltaFramework.Lighting:GetAttribute("CustomAmbient") or Color3_new(0, 0, 0));
                    DeltaFramework.Lighting.ExposureCompensation = DeltaFramework.Lighting.NVG.Enabled and 0 or (shared.Exposure and -1.5 or -1);
                    u31.HadPassiveNVG = nil;
                end;

                return;
            end;

            DeltaFramework.Lighting:SetAttribute("CustomAmbient", Color3.fromRGB(110, 110, 110));
            DeltaFramework.Lighting.ExposureCompensation = 0.5;
            DeltaFramework.TweenService:Create(DeltaFramework.Lighting, TweenInfo.new(1), {
                Ambient = DeltaFramework.Lighting:GetAttribute("CustomAmbient")
            }):Play();
            u31.HadPassiveNVG = true;
        end) };
    table.insert(u396, v439);
    pcall(function() -- Line: 4528
        -- upvalues: DeltaFramework (ref)
        if DeltaFramework.PlayerGui.Utility.Customization.Visible and not DeltaFramework.PlayerGui.Utility.Customization:HasTag("Closing") then
            shared.ToggleUI(DeltaFramework.PlayerGui.Utility.Customization);
        end;
    end);
    pcall(function() -- Line: 4534
        -- upvalues: DeltaFramework (ref)
        if DeltaFramework.PlayerGui.Utility.O5.Visible and not DeltaFramework.PlayerGui.Utility.O5:HasTag("Closing") then
            shared.ToggleUI(DeltaFramework.PlayerGui.Utility.O5);
        end;
    end);

    if u31.HadPassiveNVG then
        DeltaFramework.Lighting:SetAttribute("CustomAmbient", nil);
        DeltaFramework.Lighting.Ambient = DeltaFramework.Lighting.NVG.Enabled and Color3_fromRGB(125, 125, 125) or (DeltaFramework.Lighting:GetAttribute("CustomAmbient") or Color3_new(0, 0, 0));
        DeltaFramework.Lighting.ExposureCompensation = DeltaFramework.Lighting.NVG.Enabled and 0 or (shared.Exposure and -1.5 or -1);
        u31.HadPassiveNVG = nil;
    end;

    if DeltaFramework.CS:HasTag(u12, "NVG") and DeltaFramework.Lighting.NVG.Enabled then
        if type(shared.NVG) == "function" then
            shared.NVG();
        end;
    elseif DeltaFramework.Lighting.NVG.Enabled then
        if type(shared.NVG) == "function" then
            shared.NVG(true);
        end;
    elseif DeltaFramework.CS:HasTag(u12, "NVG") then
        DeltaFramework.ReplicatedStorage.Remotes.NVG:FireServer();
    end;

    u397 = true;

    if shared.UIButtonsInstance then
        pcall(function() -- Line: 4560
            -- upvalues: DeltaFramework (ref), Color3_new (ref)
            DeltaFramework.TweenService:Create(shared.UIButtonsInstance:FindFirstChild("NVG", true).Icon, TweenInfo.new(0.1), {
                ImageColor3 = Color3_new(1, 1, 1)
            }):Play();
        end);
    end;

    if u68 then
        SetCrouch(false);
    end;

    if u69 then
        SetRun(false);
    end;

    if u26 or u31.TempAiming then
        SetAim(false);
    end;

    if WeaponUI:FindFirstChild("Hitmarker") then
        WeaponUI.Hitmarker.Transparency = 1;
    end;

    if DeltaFramework.Lighting:FindFirstChild("SCP023Effect") then
        DeltaFramework.Lighting.SCP023Effect:Destroy();
    end;

    if u399 then
        pcall(function() -- Line: 4584
            -- upvalues: u399 (ref)
            u399:Disconnect();
        end);
        u399 = nil;
    end;

    DeltaFramework.TweenService:Create(WeaponUI:WaitForChild("SCP023LookAway"), TweenInfo_new_ret, {
        TextTransparency = 1,
        TextStrokeTransparency = 1
    }):Play();

    if shared.TabletSystem and type(shared.TabletSystem.Deactivate) == "function" then
        shared.TabletSystem.Deactivate();
    end;

    u31.LowerTorso = u423:QueryDescendants("BasePart[Name=LowerTorso]")[1];
    local v440 = u31.LowerTorso and u31.LowerTorso:FindFirstChild("WaistRigAttachment", true);
    u31.LowerTorsoWaist = v440;
    u31.Hum = u423:FindFirstChildOfClass("Humanoid");
    u31.RootPart = u423:FindFirstChild("HumanoidRootPart");
    task.wait(1);

    if u12 ~= u423 then
        FPSCharacter();

        return;
    end;

    if workspace.CurrentCamera and not Player:HasTag("Viewing") then
        pcall(function() -- Line: 4605
            -- upvalues: u12 (ref)
            workspace.CurrentCamera.CameraSubject = u12.Humanoid;
        end);
    end;

    if u31.HardwareDevice == "Console" and not u31.RestoringCamera then
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            workspace_CurrentCamera:Destroy();
        end;

        u31.RestorePlayerCamera();

        if u12 ~= u423 or Player.Character ~= u423 then
            return;
        end;
    end;

    u399 = u12:GetAttributeChangedSignal("BlinkState"):Connect(function() -- Line: 4617
        -- upvalues: DeltaFramework (ref)
        local ColorCorrectionEffect2 = Instance.new("ColorCorrectionEffect", DeltaFramework.Lighting);
        DeltaFramework.TweenService:Create(ColorCorrectionEffect2, TweenInfo.new(0.25), {
            Brightness = -1
        }):Play();
        task.wait(0.25);
        DeltaFramework.TweenService:Create(ColorCorrectionEffect2, TweenInfo.new(0.25), {
            Brightness = 0
        }):Play();
        task.delay(0.25, function() -- Line: 4626
            -- upvalues: ColorCorrectionEffect2 (copy)
            ColorCorrectionEffect2:Destroy();
        end);
    end);
    task.delay(1, function() -- Line: 4629
        -- upvalues: u12 (ref), u423 (copy), u31 (ref), u14 (ref), u68 (ref), u412 (ref), Player (ref)
        if u12 == u423 then
            u31.LowerTorso = u423:QueryDescendants("BasePart[Name=LowerTorso]")[1];
            local v441 = u31.LowerTorso and u31.LowerTorso:FindFirstChild("WaistRigAttachment", true);
            u31.LowerTorsoWaist = v441;
            u31.Hum = u423:FindFirstChildOfClass("Humanoid");
            u31.RootPart = u423:FindFirstChild("HumanoidRootPart");
            pcall(function() -- Line: 4637
                -- upvalues: u31 (ref)
                if not u31.RootPart.CanCollide then
                    u31.RootPart.CFrame = u31.RootPart.CFrame + Vector3.new(0, 0.25, 0);
                end;

                u31.RootPart.CanCollide = true;
            end);

            if u31.EquippedAnimation then
                pcall(function() -- Line: 4640
                    -- upvalues: u14 (ref), u31 (ref)
                    u14:Stop(u31.EquippedAnimation);
                end);
                u31.EquippedAnimation = nil;
            end;

            pcall(function() -- Line: 4645
                -- upvalues: u12 (ref)
                for _, v in ipairs(u12.Humanoid.Animator:GetPlayingAnimationTracks()) do
                    if (v.Animation.AnimationContent.Uri or "") ~= "http://www.roblox.com/asset/?id=4807894684" and ((v.Animation.AnimationContent.Uri or "") ~= "http://www.roblox.com/asset/?id=4807875270" and (v.Animation.AnimationContent.Uri or "") ~= "http://www.roblox.com/asset/?id=11634857172") then
                        v:Stop();
                    end;
                end;
            end);

            if u31.HasEquippedShield() then
                u31.EquippedAnimation = u68 and "CrouchShield" or "HoldShield";
                SetRun(false);
                shared.FixCharacterSpeed();
                u14:Play(u31.EquippedAnimation);
            end;

            pcall(function() -- Line: 4661
                -- upvalues: u12 (ref), u412 (ref)
                u12.HumanoidRootPart.Died.Changed:Connect(function(p442) -- Line: 4662
                    -- upvalues: u412 (ref)
                    if p442 == "Playing" then
                        u412 = true;
                    end;
                end);
            end);
            FPSCharacter();
            u12:GetAttributeChangedSignal("T"):Connect(function() -- Line: 4671
                -- upvalues: u12 (ref)
                local Attribute = u12:GetAttribute("T");
                local v443 = type(Attribute) == "vector" and workspace.CurrentCamera;

                if v443 then
                    local Position = v443.CFrame.Position;
                    task.delay(0.25, function() -- Line: 4680
                        -- upvalues: Position (ref)
                        local workspace_CurrentCamera = workspace.CurrentCamera;

                        if workspace_CurrentCamera and (vector.magnitude(Position - workspace_CurrentCamera.CFrame.Position) >= 128 and shared.ForceLightsUpdate) then
                            shared.ForceLightsUpdate();
                        end;
                    end);
                end;
            end);
            task.delay(1, function() -- Line: 4697
                -- upvalues: Player (ref), u423 (ref), u12 (ref), u14 (ref)
                if Player.Character == u423 and (u12 == u423 and u423:HasTag("076")) then
                    u14:AdjustSpeed("SCP076Run", 1.25);
                    u14:AdjustSpeed("SCP076Walk", 1.8);
                    u14:Play("SCP076Idle");
                end;
            end);
        end;
    end);
    task.delay(5, function() -- Line: 4709
        -- upvalues: u12 (ref), u423 (copy), u31 (ref), Player (ref)
        if u12 == u423 then
            u31.LowerTorso = u423:QueryDescendants("BasePart[Name=LowerTorso]")[1];
            local v444 = u31.LowerTorso and u31.LowerTorso:FindFirstChild("WaistRigAttachment", true);
            u31.LowerTorsoWaist = v444;
            u31.Hum = u423:FindFirstChildOfClass("Humanoid");
            u31.RootPart = u423:FindFirstChild("HumanoidRootPart");

            if Player.Character == u12 then
                local v445 = u12:FindFirstChildOfClass("Humanoid");

                if v445 then
                    v445.HipHeight = u12:HasTag("076") and 3 or (u12:GetAttribute("RigHipHeight") or 2);
                end;

                for _, child in ipairs(u12:GetChildren()) do
                    if child.ClassName == "Accessory" and (child.Name ~= "BackWeapon" and child.Name ~= "HolsterWeapon") then
                        local v446 = nil;

                        for _, descendant in ipairs(child:GetDescendants()) do
                            if descendant.ClassName == "Motor6D" then
                                descendant:Destroy();
                            elseif descendant.Name == "AccessoryWeld" then
                                if v446 then
                                    descendant:Destroy();
                                else
                                    v446 = true;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end);
end;

task.delay(5, function() -- Line: 4747
    -- upvalues: u12 (ref), Player (copy)
    if u12 ~= Player.Character and (Player.Character and Player.Character:FindFirstChildOfClass("Humanoid")) then
        pcall(function() -- Line: 4750
            -- upvalues: Player (ref)
            CharacterEvent(Player.Character);
        end);
    end;
end);
DeltaFramework:Event("CharacterAdded", CharacterEvent);
local u447 = true;
u31.MenuSpawnCharacter = Player.Character;
u31.ViewMovementLock = require(DeltaFramework.ReplicatedStorage.Utility.Function:WaitForChild("ViewMovementLock")).New(shared.FixCharacterSpeed);

function u31.IsSCPSpawnManaged(p448) -- Line: 4761
    -- upvalues: Player (copy)
    if p448 then
        p448 = p448:GetAttribute("SCP001SpawnPending") or (p448:GetAttribute("SCP076SpawnPending") or p448:GetAttribute("SCP076SpawnControlled") or Player:GetAttribute("CustomSpawnLock") == "SCP076");
    end;

    return p448;
end;

function u31.ClearSpawnAnchorRelease() -- Line: 4768
    -- upvalues: u31 (copy)
    if u31.SpawnAnchorReleaseTask then
        task.cancel(u31.SpawnAnchorReleaseTask);
        u31.SpawnAnchorReleaseTask = nil;
    end;

    u31.PendingSpawnAnchorRelease = nil;
end;

u31.SpawnProtection = require(script.Parent:WaitForChild("Extras"):WaitForChild("SpawnProtection"));

function u31.ReleaseSpawnAnchor(u449, u450) -- Line: 4779
    -- upvalues: Player (copy), u31 (copy), DeadlineClock (copy)
    if u449 ~= Player.Character or (not u450 or u450.Parent ~= u449) then
        return;
    end;

    u31.ClearSpawnAnchorRelease();

    if u31.IsSCPSpawnManaged(u449) or (u449:GetAttribute("OnboardingReturnPending") or u449:GetAttribute("EasterEggTeleportToken")) then
        return;
    end;

    u31.PendingSpawnAnchorRelease = {
        Character = u449,
        Root = u450
    };

    if shared.InMenu or Player:HasTag("Viewing") then
        return;
    end;

    if u31.SpawnProtection.IsPending(u449) then
        u31.SpawnAnchorReleaseTask = task.delay(0.1, function() -- Line: 4794
            -- upvalues: u31 (ref), u449 (copy), u450 (copy)
            u31.SpawnAnchorReleaseTask = nil;
            u31.ReleaseSpawnAnchor(u449, u450);
        end);

        return;
    end;

    local v451 = u449:GetAttribute("ClientSpawnAnchorUntil") or 0;
    local v452 = u449:GetAttribute("ServerSpawnAnchorUntil") or 0;
    local v453 = math.max(v451, v452) - DeadlineClock();

    if v453 > 0 then
        u31.SpawnAnchorReleaseTask = task.delay(v453, function() -- Line: 4806
            -- upvalues: u31 (ref), u449 (copy), u450 (copy)
            u31.SpawnAnchorReleaseTask = nil;
            u31.ReleaseSpawnAnchor(u449, u450);
        end);

        return;
    end;

    u31.PendingSpawnAnchorRelease = nil;
    u450.Anchored = false;
end;

function u31.RetrySpawnAnchorRelease() -- Line: 4818
    -- upvalues: u31 (copy)
    local PendingSpawnAnchorRelease = u31.PendingSpawnAnchorRelease;

    if PendingSpawnAnchorRelease then
        u31.ReleaseSpawnAnchor(PendingSpawnAnchorRelease.Character, PendingSpawnAnchorRelease.Root);
    end;
end;

DeltaFramework.CS:GetInstanceRemovedSignal("Viewing"):Connect(function(p454) -- Line: 4826
    -- upvalues: Player (copy), u31 (copy)
    if p454 == Player then
        u31.RetrySpawnAnchorRelease();
    end;
end);
Player.CharacterRemoving:Connect(function(p455) -- Line: 4832
    -- upvalues: u12 (ref), u31 (copy)
    if u12 == p455 then
        u31.Update076State(nil);
    end;

    u31.ViewMovementLock:ReleaseCharacter(p455);

    if u31.MenuSpawnCharacter == p455 then
        u31.MenuSpawnCharacter = nil;
    end;

    local PendingSpawnAnchorRelease = u31.PendingSpawnAnchorRelease;

    if PendingSpawnAnchorRelease and PendingSpawnAnchorRelease.Character == p455 then
        u31.ClearSpawnAnchorRelease();
    end;
end);

function u31.RequestSpawnAnchor(p456, p457) -- Line: 4848
    -- upvalues: u31 (copy), Player (copy), DeadlineClock (copy), DeltaFramework (copy)
    if not p456 then
        return;
    end;

    u31.SpawnProtection.Hold(Player, p456);
    local v458 = p456:GetAttribute("ClientSpawnAnchorUntil") or 0;
    local v459 = DeadlineClock() + p457;
    local math_max_ret = math.max(v458, v459);
    p456:SetAttribute("ClientSpawnAnchorUntil", math_max_ret);

    if u31.IsSCPSpawnManaged(p456) then
        DeltaFramework.ReplicatedStorage.Remotes.UpdateReplication:FireServer("SpawnAnchorDelay", {
            Character = p456,
            Deadline = math_max_ret
        });
    end;
end;

DeltaFramework:Event("RawCharacterAdded", function(p460) -- Line: 4860
    -- upvalues: u31 (copy), Mode (copy), u15 (copy), Player (copy)
    u31.ClearSpawnAnchorRelease();
    u31.MenuSpawnCharacter = shared.InMenu and p460 and p460 or nil;
    u31.RequestSpawnAnchor(p460, Mode.Value == "Roleplay" and not u31.IsSCPSpawnManaged(p460) and 0 or (shared.CheckIsPendingAreaLoad and shared.CheckIsPendingAreaLoad() and 3 or 1));

    if u31.IsSCPSpawnManaged(p460) then
        return;
    end;

    local u461 = not shared.InMenu and u15:WaitForChild(p460, "HumanoidRootPart", 2.5);

    if u461 then
        if p460 ~= Player.Character or u31.IsSCPSpawnManaged(p460) then
            return;
        end;

        u461.CFrame = u461.CFrame + Vector3.new(0, 0.25, 0);
        u461.Anchored = true;

        if Mode.Value == "Roleplay" then
            u31.ReleaseSpawnAnchor(p460, u461);

            return;
        end;

        local v462 = shared.CheckIsPendingAreaLoad and shared.CheckIsPendingAreaLoad();

        if v462 then
            local v463 = 0;

            while v463 < 3 do
                if p460 ~= Player.Character or u31.IsSCPSpawnManaged(p460) then
                    return;
                end;

                pcall(function() -- Line: 4894
                    -- upvalues: u461 (copy)
                    u461.Anchored = true;
                end);
                v463 = v463 + task.wait(0.1);

                if v463 >= 1 then
                    local v464 = shared.CheckIsPendingAreaLoad and shared.CheckIsPendingAreaLoad();

                    if not v464 then
                        break;
                    end;
                end;
            end;

            if p460 == Player.Character and not u31.IsSCPSpawnManaged(p460) then
                u31.ReleaseSpawnAnchor(u461.Parent, u461);
            end;
        else
            local v465 = 0;

            while v465 < 1 do
                if p460 ~= Player.Character or u31.IsSCPSpawnManaged(p460) then
                    return;
                end;

                pcall(function() -- Line: 4916
                    -- upvalues: u461 (copy)
                    u461.Anchored = true;
                end);
                v465 = v465 + task.wait(0.1);
            end;

            if p460 == Player.Character and not u31.IsSCPSpawnManaged(p460) then
                u31.ReleaseSpawnAnchor(u461.Parent, u461);
            end;
        end;
    end;
end);
DeltaFramework:Event("ChildAdded", function(u466) -- Line: 4929
    -- upvalues: Player (copy), u12 (ref), u397 (ref), AvatarAccessory (copy), u31 (copy), MobileButtons (copy), u24 (ref), DeltaFramework (copy), u193 (ref), GunSettings (copy), u396 (ref), u14 (copy), u68 (ref), u19 (copy)
    while Player.Character ~= u12 or not u397 do
        task.wait();
    end;

    if u466.Parent ~= u12 then
        return;
    end;

    local Name = u466.Name;

    if u466:IsA("ObjectValue") then
        local function RefreshAccessoryVisibility() -- Line: 4937
            -- upvalues: u466 (copy), u12 (ref), AvatarAccessory (ref)
            if u466.Parent == u12 and (u466.Value and (AvatarAccessory.IsBack(u466.Value) or AvatarAccessory.IsHead(u466.Value))) then
                FPSCharacter();
            end;
        end;

        u466:GetPropertyChangedSignal("Value"):Connect(RefreshAccessoryVisibility);

        if u466.Parent == u12 and (u466.Value and (AvatarAccessory.IsBack(u466.Value) or AvatarAccessory.IsHead(u466.Value))) then
            FPSCharacter();
        end;
    end;

    if Name == "Radio" or Name == "ANPRC" then
        FPSCharacter();

        if Name == "Radio" and u466.ClassName == "Tool" then
            shared.ToggleRadio("Open");
        end;
    elseif Name == "HeadAccessory" or (Name == "TorsoAccessory" or (Name == "Helmet" or u466:IsA("Accoutrement"))) then
        if Name == "HeadAccessory" or Name == "Helmet" then
            u31.WatchNVGHelmet();
        end;

        task.delay(0.1, function() -- Line: 4958
            -- upvalues: u466 (copy), u12 (ref)
            if u466.Parent == u12 then
                FPSCharacter();
            end;
        end);
    end;

    if (Name == "Hammer" or Name == "Motion Sensor") and u466.ClassName == "Tool" then
        MobileButtons:WaitForChild("InteractButton").Visible = u24 == "Mobile" and true or DeltaFramework.UIS.PreferredInput == Enum.PreferredInput.Touch;
    end;

    if u466.ClassName == "Tool" and DeltaFramework.CS:HasTag(u466, "Ability") then
        if not u193 then
            if os.time() - (u466:GetAttribute("Last") or 0) >= (u466:GetAttribute("Cooldown") or 0) then
                u466:Activate();
            end;

            task.delay(0.25, function() -- Line: 4973
                -- upvalues: u466 (copy), u12 (ref)
                if u466 and (u12 and u466.Parent == u12) then
                    u12.Humanoid:UnequipTools();
                end;
            end);
        end;
    else
        if GunSettings:FindFirstChild(Name) then
            EquipGun(u466);
            FPSCharacter();

            return;
        end;

        if string.find(Name:lower(), "keycard") and u466.ClassName == "Tool" then
            local v467 = false;

            for _, v in ipairs(u396) do
                if v[2] == u466 then
                    v467 = true;
                    break;
                end;
            end;

            if not v467 then
                local v469 = { u466.Handle.Touched:Connect(function(p468) -- Line: 4995
                        -- upvalues: DeltaFramework (ref), u31 (ref)
                        if p468.Name == "Front" or (p468.Name == "Back" or p468.Name == "Table") then
                            if p468.Parent and p468.Parent.Name == "Scanners" then
                                local Parent = p468.Parent.Parent;

                                if DeltaFramework.CS:HasTag(Parent, "Interaction") and (tick() - u31.Interaction >= 2.5 and not DeltaFramework.CS:HasTag(Parent, "Interacting")) then
                                    DeltaFramework.ReplicatedStorage.Remotes.Interact:FireServer(Parent, p468.Name == "Front");
                                    u31.Interaction = tick();
                                end;
                            end;
                        else
                            local Parent = p468.Parent;

                            if Parent and (Parent.Name == "Front" or (Parent.Name == "Back" or Parent.Name == "Table")) and (Parent.Parent and Parent.Parent.Name == "Scanners") then
                                local Parent2 = Parent.Parent.Parent;

                                if Parent2 and (DeltaFramework.CS:HasTag(Parent2, "Interaction") and (tick() - u31.Interaction >= 2.5 and not DeltaFramework.CS:HasTag(Parent2, "Interacting"))) then
                                    DeltaFramework.ReplicatedStorage.Remotes.Interact:FireServer(Parent2, Parent.Name == "Front");
                                    u31.Interaction = tick();
                                end;
                            end;
                        end;
                    end), u466 };
                table.insert(u396, v469);
            end;
        else
            if Name == "LeftDetain" then
                pcall(function() -- Line: 5028
                    -- upvalues: DeltaFramework (ref)
                    DeltaFramework.StarterGui:SetCore("ResetButtonCallback", false);
                end);

                return;
            end;

            if (Name == "Medkit" or (Name == "Fake Medkit" or (Name == "Staff" or Name == "Broom"))) and u466.ClassName == "Tool" then
                u31.EquippedAnimation = Name == "Broom" and "Broom" or "Medkit";
                u14:Play(u31.EquippedAnimation);

                return;
            end;

            if Name == "Able\'s Sword" and u466.ClassName == "Tool" then
                u31.AbleSwordEquipped = true;

                return;
            end;

            if Name == "Extinguisher" and u466.ClassName == "Tool" then
                u31.EquippedAnimation = "Idle";
                u14:Play(u31.EquippedAnimation, 0.25);

                return;
            end;

            if Name == "Radio" and u466.ClassName == "Tool" then
                u31.EquippedAnimation = "Radio";
                u14:Play(u31.EquippedAnimation);

                return;
            end;

            if Name == "Coffee" and u466.ClassName == "Tool" then
                u31.EquippedAnimation = "Coffee";
                u14:Play(u31.EquippedAnimation);

                return;
            end;

            if (Name == "Tablet" or (Name == "Fake Tablet" or Name == "Clipboard")) and u466.ClassName == "Tool" then
                u31.EquippedAnimation = (Name == "Tablet" or Name == "Fake Tablet") and "Tablet" or "Clipboard";
                u14:Play(u31.EquippedAnimation);

                return;
            end;

            if (Name == "Sledgehammer" or (Name == "Baton" or (Name == "Crowbar" or (Name == "Spear" or Name == "RRT Sledgehammer")))) and u466.ClassName == "Tool" then
                u31.EquippedAnimation = Name == "RRT Sledgehammer" and "Sledgehammer" or Name;

                if Name == "Spear" then
                    if u31.SpearReadyConnection then
                        u31.SpearReadyConnection:Disconnect();
                    end;

                    local function UpdateSpearHold() -- Line: 5052
                        -- upvalues: u466 (copy), u12 (ref), u31 (ref), u14 (ref)
                        if u466.Parent ~= u12 or u31.EquippedAnimation ~= "Spear" then
                            return;
                        end;

                        if u466:GetAttribute("Ready") == false then
                            u14:Stop("Spear");

                            return;
                        end;

                        u14:Play("Spear");
                    end;

                    u31.SpearReadyConnection = u466:GetAttributeChangedSignal("Ready"):Connect(UpdateSpearHold);

                    if u466.Parent == u12 and u31.EquippedAnimation == "Spear" then
                        if u466:GetAttribute("Ready") == false then
                            u14:Stop("Spear");
                        else
                            u14:Play("Spear");
                        end;
                    end;
                else
                    u14:Play(u31.EquippedAnimation);
                end;

                if Name == "Baton" or (Name == "Crowbar" or (Name == "Spear" or Name == "RRT Sledgehammer")) then
                    FPSCharacter();
                end;
            else
                if Name == "Power Core" and u466.ClassName == "Tool" then
                    u31.EquippedAnimation = "PowerCore";
                    u14:Play(u31.EquippedAnimation);

                    return;
                end;

                if Name == "Shield" and u466.ClassName == "Tool" then
                    u31.EquippedAnimation = u68 and "CrouchShield" or "HoldShield";
                    SetRun(false);
                    shared.FixCharacterSpeed();
                    u14:Play(u31.EquippedAnimation);
                    script.Equip:Play();

                    return;
                end;

                if Name == "Tracker" and u466.ClassName == "Tool" then
                    u14:Play("Tracker");
                    FPSCharacter();

                    return;
                end;

                if Name == "Scanner" and u466.ClassName == "Tool" then
                    u31.EquippedAnimation = "Scanner";
                    u14:Play(u31.EquippedAnimation);

                    return;
                end;

                if Name == "Knife" and u466.ClassName == "Tool" then
                    u31.EquippedAnimation = "KnifeIdle";
                    u14:Play(u31.EquippedAnimation);
                    FPSCharacter();

                    return;
                end;

                if Name == "Authorize" and u466.ClassName == "Tool" then
                    pcall(function() -- Line: 5093
                        -- upvalues: DeltaFramework (ref), Player (ref), u19 (ref)
                        local AuthorizeTip = DeltaFramework.PlayerGui.Utility.AuthorizeTip;
                        local v470 = true;

                        if (Player.Team and Player.Team.Name) == "Scientific Department" then
                            v470 = u19:IsInLocation("CDC Inner", Player.Character.HumanoidRootPart.Position) and DeltaFramework.PlayerGui.Utility.Version.Visible;
                        end;

                        AuthorizeTip.Visible = v470;

                        if DeltaFramework.PlayerGui.Utility.AuthorizeTip.Visible then
                            local v471;

                            if (Player.Team and Player.Team.Name) == "Intelligence Agency" then
                                v471 = "Click on a Class - D to authorize | Click on a Foundation member to verify Infiltrator status";
                            else
                                v471 = (Player.Team and Player.Team.Name) == "Internal Security Department" and "Click on a Class - D to authorize | Click on a Foundation member to verify Infiltrator status" or "Click on a Class - D to authorize";
                            end;

                            DeltaFramework.PlayerGui.Utility.AuthorizeTip.Text = v471;
                            DeltaFramework.PlayerGui.Utility.AuthorizeTip.Back.Text = DeltaFramework.PlayerGui.Utility.AuthorizeTip.Text;
                        end;
                    end);

                    return;
                end;

                if Name == "Detain" and u466.ClassName == "Tool" then
                    DeltaFramework.PlayerGui.Utility.Undetain.Visible = true;
                    DeltaFramework.PlayerGui.Utility.DetainMode.Visible = true;
                end;
            end;
        end;
    end;
end);
DeltaFramework:Event("ChildRemoved", function(p472) -- Line: 5108
    -- upvalues: u25 (ref), DeltaFramework (copy), u31 (copy), u14 (copy), Player (copy), GunVisuals (copy)
    local Name = p472.Name;

    if Name == "Radio" or (Name == "ANPRC" or (Name == "Knife" or (Name == "Baton" or (Name == "Crowbar" or (Name == "Spear" or (Name == "RRT Sledgehammer" or (Name == "Pistol" or (Name == "M9" or (Name == "Golden Hawk" or (Name == "Laser Pistol" or Name == "Freeze Gun")))))))))) then
        FPSCharacter();

        if Name == "Radio" and p472.ClassName == "Tool" then
            shared.ToggleRadio(false);
        end;
    end;

    if u25 and u25.Obj == p472 then
        UnequipGun();
    elseif Name == "LeftDetain" then
        pcall(function() -- Line: 5122
            -- upvalues: DeltaFramework (ref)
            DeltaFramework.StarterGui:SetCore("ResetButtonCallback", DeltaFramework.ReplicatedStorage.Bindables.ResetButton);
        end);
    elseif (Name == "Medkit" or (Name == "Fake Medkit" or (Name == "Staff" or Name == "Broom"))) and p472.ClassName == "Tool" then
        u31.EquippedAnimation = nil;
        u14:Stop(Name == "Broom" and "Broom" or "Medkit");
        DeltaFramework.PlayerGui.Utility.MedkitStatus.Visible = false;
    elseif (Name == "Hammer" or Name == "Motion Sensor") and p472:IsA("Tool") then
        local shared_BuildPreview = shared.BuildPreview;

        if shared_BuildPreview and shared_BuildPreview.Tool == p472 then
            require(DeltaFramework.ReplicatedStorage.BuildPreviewLifecycle).Release(p472, not p472:IsDescendantOf(Player));
        end;

        if not shared.BuildPreview then
            DeltaFramework.PlayerGui.Utility.BuildStatus.Visible = false;
        end;
    elseif Name == "Able\'s Sword" and p472.ClassName == "Tool" then
        u31.AbleSwordEquipped = nil;
        u31.EquippedAnimation = nil;
        u14:Stop("Medkit", 0.15);
    elseif Name == "Extinguisher" and p472.ClassName == "Tool" then
        u31.EquippedAnimation = nil;
        u14:Stop("Idle", 0.25);
    elseif Name == "Radio" and p472.ClassName == "Tool" then
        u31.EquippedAnimation = nil;
        u14:Stop("Radio");
    elseif Name == "Coffee" and p472.ClassName == "Tool" then
        u31.EquippedAnimation = nil;
        u14:Stop("Coffee");
    elseif (Name == "Tablet" or (Name == "Fake Tablet" or Name == "Clipboard")) and p472.ClassName == "Tool" then
        u31.EquippedAnimation = nil;
        u14:Stop((Name == "Tablet" or Name == "Fake Tablet") and "Tablet" or "Clipboard");
    elseif (Name == "Crowbar" or (Name == "Spear" or (Name == "Sledgehammer" or (Name == "Baton" or (Name == "Crowbar" or (Name == "Spear" or Name == "RRT Sledgehammer")))))) and p472.ClassName == "Tool" then
        u31.EquippedAnimation = nil;
        u14:Stop(Name == "RRT Sledgehammer" and "Sledgehammer" or Name);

        if Name == "Spear" and u31.SpearReadyConnection then
            u31.SpearReadyConnection:Disconnect();
            u31.SpearReadyConnection = nil;
        end;
    elseif Name == "Power Core" and p472.ClassName == "Tool" then
        u31.EquippedAnimation = nil;
        u14:Stop("PowerCore");
    elseif Name == "Shield" and p472.ClassName == "Tool" then
        u31.EquippedAnimation = nil;
        u14:Stop("HoldShield");
        u14:Stop("CrouchShield");
        script.Unequip:Play();
    elseif Name == "Tracker" and p472.ClassName == "Tool" then
        u14:Stop("Tracker");
        DeltaFramework:Get("EffectsAPI"):Disable("Thermal");

        for _, v in ipairs(GunVisuals.GetChildren(p472)) do
            if v:IsA("BasePart") then
                v.Transparency = v.Name == "Handle" and 1 or 0;
                v.CastShadow = v.Name ~= "Handle";
            end;
        end;
    elseif Name == "Scanner" and p472.ClassName == "Tool" then
        u31.EquippedAnimation = nil;
        u14:Stop("Scanner");
    elseif Name == "Knife" and p472.ClassName == "Tool" then
        u31.EquippedAnimation = nil;
        u14:Stop("KnifeIdle");
    elseif Name == "EMF Reader" and p472.ClassName == "Tool" then
        DeltaFramework.PlayerGui.Utility.EMFReading.Visible = false;
    elseif Name == "Detain" and p472.ClassName == "Tool" then
        DeltaFramework.PlayerGui.Utility.Undetain.Visible = false;
        DeltaFramework.PlayerGui.Utility.DetainMode.Visible = false;
    elseif Name == "Vial" and p472.ClassName == "Tool" then
        if DeltaFramework.PlayerGui.Utility.MedkitStatus.Text == "Click on a player to give them the vial" then
            DeltaFramework.PlayerGui.Utility.MedkitStatus.Visible = false;
        end;
    elseif Name == "Authorize" and p472.ClassName == "Tool" then
        pcall(function() -- Line: 5196
            -- upvalues: DeltaFramework (ref)
            DeltaFramework.PlayerGui.Utility.AuthorizeTip.Visible = false;
        end);
    end;

    if Name == "Helmet" or Name == "HeadAccessory" then
        if Name == "Helmet" then
            shared.HasNVG = nil;
        end;

        u31.WatchNVGHelmet();
    end;
end);

function shared.DoFPSCharacter() -- Line: 5205
    FPSCharacter();
end;

function shared.NVGToggleAnimation(p473) -- Line: 5209
    -- upvalues: u58 (copy), u27 (ref), u26 (ref), u31 (copy), u12 (ref), u397 (ref), u14 (copy), u69 (ref), Player (copy), u94 (ref)
    local v474;

    if p473 < 0 then
        v474 = not ((u26 or u31.TempAiming) and u31.FPSHipfire);
    else
        v474 = false;
    end;

    u58:SetFPS(u27, v474);

    if u12 and u397 then
        local Helmet = u12:FindFirstChild("Helmet");

        if Helmet then
            if Helmet.ClassName == "ObjectValue" then
                Helmet = Helmet.Value;
            else
                Helmet = nil;
            end;
        end;

        if Helmet and (Helmet:FindFirstChild("NVGGrip") or Helmet:FindFirstChild("VisorGrip")) then
            local NVGState = u31.NVGState;
            NVGState.AnimationRevision = NVGState.AnimationRevision + 1;
            local AnimationRevision = u31.NVGState.AnimationRevision;
            local u475 = u12;
            u14:Play((u26 or u31.TempAiming) and "NVG Toggle Aiming" or "NVG Toggle", 0.1, 1, p473);
            u31.TogglingNVG = true;

            if u69 and (u12:FindFirstChildOfClass("Humanoid") and vector.magnitude(u12.Humanoid.MoveDirection) ~= 0) then
                u14:Play("SprintTorsoLock");
            end;

            task.delay(1.14, function() -- Line: 5237
                -- upvalues: AnimationRevision (copy), u31 (ref), u12 (ref), u475 (copy), Player (ref), u14 (ref), u94 (ref)
                if AnimationRevision ~= u31.NVGState.AnimationRevision or (u12 ~= u475 or Player.Character ~= u475) then
                    return;
                end;

                u14:Stop("NVG Toggle");
                u14:Stop("NVG Toggle Aiming");
                u14:Stop("SprintTorsoLock");

                if u94 then
                    pcall(function() -- Line: 5246
                        -- upvalues: u12 (ref)
                        u12.LeftHand.Transparency = 1;
                    end);
                    pcall(function() -- Line: 5247
                        -- upvalues: u12 (ref)
                        u12.LeftUpperArm.Transparency = 1;
                    end);
                    pcall(function() -- Line: 5248
                        -- upvalues: u12 (ref)
                        u12.LeftLowerArm.Transparency = 1;
                    end);
                end;

                u31.FPSNVGArmToggle = nil;
                u31.TogglingNVG = nil;
                u31.CheckNVGHelmet();
            end);
            task.wait(p473 == 1 and 0.25 or 0.35);
        end;
    end;
end;

DeltaFramework:Event("Died", function() -- Line: 5263
    -- upvalues: u14 (copy), u402 (ref), u396 (ref), u12 (ref), DeltaFramework (copy), u31 (copy), u397 (ref)
    for _, v in pairs(u14.Cache) do
        v:Destroy();
    end;

    task.spawn(UnequipGun);

    if u402 then
        task.spawn(ClearCameraSystem);
    end;

    if script.Spin.IsPlaying then
        script.Spin.PlaybackSpeed = 0.5;
        script.Spin.Volume = 0;
        script.Spin:Stop();
    end;

    for _, v in ipairs(u396) do
        v[1]:Disconnect();
    end;

    if u12 and u12:FindFirstChild("LeftDetain") then
        pcall(function() -- Line: 5287
            -- upvalues: DeltaFramework (ref)
            DeltaFramework.StarterGui:SetCore("ResetButtonCallback", DeltaFramework.ReplicatedStorage.Bindables.ResetButton);
        end);
    end;

    u396 = {};
    u31.EquippedAnimation = nil;
    u397 = false;
end);
task.spawn(function() -- Line: 5296
    -- upvalues: Player (copy), u65 (copy), u31 (copy), u12 (ref), GunVisuals (copy), u25 (ref), u94 (ref), DeltaFramework (copy)
    local u476 = {};

    local function ShouldDropMagazine(p477) -- Line: 5301
        -- upvalues: Player (ref)
        if not (p477 and (p477.Parent and not p477:GetAttribute("HideCharacter"))) then
            return false;
        end;

        local Character = Player.Character;
        local v478 = Character and Character.Parent and Character:FindFirstChild("HumanoidRootPart");
        local HumanoidRootPart = p477:FindFirstChild("HumanoidRootPart");

        if not (v478 and (HumanoidRootPart and (v478:IsA("BasePart") and HumanoidRootPart:IsA("BasePart")))) then
            return false;
        end;

        local v479 = HumanoidRootPart.Position - v478.Position;

        return v479:Dot(v479) <= 16384;
    end;

    local function WatchPlayer(u480) -- Line: 5314
        -- upvalues: u476 (copy), u65 (ref), Player (ref), u31 (ref), u12 (ref), GunVisuals (ref), u25 (ref), u94 (ref), ShouldDropMagazine (copy)
        if u476[u480] then
            return;
        end;

        local u481 = {
            Connections = {},
            CharacterConnections = {},
            Reloads = {}
        };
        u476[u480] = u481;

        local function ClearCharacter() -- Line: 5320
            -- upvalues: u481 (copy)
            for _, v in ipairs(u481.CharacterConnections) do
                v:Disconnect();
            end;

            table.clear(u481.CharacterConnections);

            for _, v in pairs(u481.Reloads) do
                v();
            end;
        end;

        local function WatchCharacter(u482) -- Line: 5333
            -- upvalues: ClearCharacter (copy), u481 (copy), u65 (ref), u480 (copy), Player (ref), u31 (ref), u12 (ref), GunVisuals (ref), u25 (ref), u94 (ref), ShouldDropMagazine (ref)
            ClearCharacter();
            local u483 = {};
            table.insert(u481.CharacterConnections, u31.ControllerCachesModule.WatchAnimators(u482, function(p484) -- Line: 5337, Name: WatchAnimator
                -- upvalues: u483 (copy), u481 (ref), u482 (copy), u65 (ref), u480 (ref), Player (ref), u31 (ref), u12 (ref), GunVisuals (ref), u25 (ref), u94 (ref), ShouldDropMagazine (ref)
                if not p484:IsA("Animator") or u483[p484] then
                    return;
                end;

                u483[p484] = true;
                table.insert(u481.CharacterConnections, p484.AnimationPlayed:Connect(function(p485) -- Line: 5341
                    -- upvalues: u482 (ref), u65 (ref), u481 (ref), u480 (ref), Player (ref), u31 (ref), u12 (ref), GunVisuals (ref), u25 (ref), u94 (ref), ShouldDropMagazine (ref)
                    local u486 = u482:FindFirstChildOfClass("Tool");
                    local v487;

                    if u486 then
                        v487 = u65[u486.Name];
                    else
                        v487 = u486;
                    end;

                    if not (v487 and (p485.Animation and (p485.Animation.AnimationContent.Uri or "") == "rbxassetid://" .. tostring(v487.ReloadAnim))) then
                        return;
                    end;

                    if u481.Reloads[u486] then
                        u481.Reloads[u486]();
                    end;

                    local u488 = {};
                    local u489 = {};
                    local u490 = false;
                    local u491 = false;

                    local function u492() -- Line: 5353
                        -- upvalues: u491 (ref), u489 (copy), u488 (copy), u480 (ref), Player (ref), u31 (ref), u482 (ref), u486 (copy), u12 (ref), u481 (ref)
                        if u491 then
                            return;
                        end;

                        u491 = true;

                        for _, v in ipairs(u489) do
                            v:Disconnect();
                        end;

                        for i, v in pairs(u488) do
                            if i.Parent then
                                i.Transparency = v;
                            end;
                        end;

                        table.clear(u488);

                        if u480 == Player and u31.ReloadMagazineHidden == u488 then
                            u31.ReloadMagazineHidden = nil;
                            u31.UpdateMagazineViewmodel = nil;

                            if u482.Parent and (u486.Parent == u482 and u12 == u482) then
                                FPSCharacter();
                            end;
                        end;

                        u481.Reloads[u486] = nil;
                    end;

                    local function Hide(p493) -- Line: 5383
                        -- upvalues: GunVisuals (ref), u488 (copy)
                        for _, v in ipairs(GunVisuals.GetDescendants(p493)) do
                            if v:IsA("BasePart") and v.Name == "Mag" then
                                if u488[v] == nil then
                                    local ActualTransparency = v:FindFirstChild("ActualTransparency");
                                    u488[v] = ActualTransparency and ActualTransparency.Value or v.Transparency;
                                end;

                                v.Transparency = 1;
                            end;
                        end;
                    end;

                    if u480 == Player then
                        u31.ReloadMagazineHidden = u488;

                        function u31.UpdateMagazineViewmodel(p494, p495) -- Line: 5400
                            -- upvalues: u491 (ref), u490 (ref), u486 (copy), Hide (copy)
                            if not (u491 or (not u490 or p495 ~= u486)) then
                                Hide(p494);
                            end;
                        end;
                    end;

                    u481.Reloads[u486] = u492;
                    table.insert(u489, p485.Stopped:Connect(u492));
                    table.insert(u489, p485.Destroying:Connect(u492));
                    table.insert(u489, u486.AncestryChanged:Connect(function() -- Line: 5411
                        -- upvalues: u486 (copy), u482 (ref), u492 (copy)
                        if u486.Parent ~= u482 then
                            u492();
                        end;
                    end));
                    table.insert(u489, u486.Destroying:Connect(u492));
                    local MarkerReachedSignal = p485:GetMarkerReachedSignal("Reload");
                    table.insert(u489, MarkerReachedSignal:Connect(function() -- Line: 5415
                        -- upvalues: u490 (ref), u491 (ref), u486 (copy), u482 (ref), u480 (ref), Player (ref), u25 (ref), u94 (ref), ShouldDropMagazine (ref), GunVisuals (ref), Hide (copy)
                        if u490 or (u491 or u486.Parent ~= u482) then
                            return;
                        end;

                        u490 = true;
                        local v496;

                        if u480 == Player then
                            v496 = u25;

                            if v496 then
                                if u25.Obj == u486 then
                                    v496 = u94;
                                else
                                    v496 = false;
                                end;
                            end;
                        else
                            v496 = false;
                        end;

                        local v497 = v496 or u486;

                        if ShouldDropMagazine(u482) then
                            for _, v in ipairs(GunVisuals.GetDescendants(v497)) do
                                if v:IsA("BasePart") and v.Name == "Mag" then
                                    local u498 = GunVisuals.Clone(v);

                                    for _, v2 in ipairs(u498:QueryDescendants("JointInstance, WeldConstraint, Constraint")) do
                                        v2:Destroy();
                                    end;

                                    u498.Name = "DroppedMag";
                                    u498.Anchored = false;
                                    u498.CanCollide = false;
                                    u498.CanTouch = false;
                                    u498.CanQuery = false;
                                    u498.LocalTransparencyModifier = 0;
                                    local ActualTransparency = v:FindFirstChild("ActualTransparency");

                                    if ActualTransparency then
                                        u498.Transparency = ActualTransparency.Value;
                                    end;

                                    u498.Parent = workspace;
                                    u498.AssemblyLinearVelocity = Vector3.new(0, -2, 0);
                                    task.delay(5, function() -- Line: 5447
                                        -- upvalues: u498 (copy)
                                        u498:Destroy();
                                    end);
                                end;
                            end;
                        end;

                        Hide(u486);

                        if v496 then
                            Hide(v496);
                        end;
                    end));
                end));
            end));
        end;

        table.insert(u481.Connections, u480.CharacterAdded:Connect(WatchCharacter));
        table.insert(u481.Connections, u480.CharacterRemoving:Connect(ClearCharacter));
        u481.Cleanup = ClearCharacter;

        if u480.Character then
            WatchCharacter(u480.Character);
        end;
    end;

    DeltaFramework.Players.PlayerAdded:Connect(WatchPlayer);
    DeltaFramework.Players.PlayerRemoving:Connect(function(p499) -- Line: 5477
        -- upvalues: u476 (copy)
        local v500 = u476[p499];

        if not v500 then
            return;
        end;

        v500.Cleanup();

        for _, v in ipairs(v500.Connections) do
            v:Disconnect();
        end;

        u476[p499] = nil;
    end);

    for _, v in ipairs(DeltaFramework.Players:GetPlayers()) do
        WatchPlayer(v);
    end;
end);

function Reload()
    -- upvalues: u25 (ref), u70 (ref), u12 (ref), DeltaFramework (copy), u31 (copy), WeaponUI (copy), Player (copy), u76 (ref), Mode (copy), u69 (ref), u14 (copy), u65 (copy), u19 (copy), u20 (copy), l_Content (copy), Color3_fromRGB (copy), u191 (ref), MobileButtons (copy), u67 (ref)
    if not u25 or u25.UnderbarrelMode then
        return;
    end;

    if u25.CurrentAmmo >= u25.Clip or (u25.Ammo == 0 or u70) then
        return;
    end;

    if u25.Obj.Name == "Flamethrower" then
        return;
    end;

    if not (u12 and (u12:FindFirstChildOfClass("Humanoid") and u12.Humanoid.Health > 0)) then
        return;
    end;

    if not require(DeltaFramework.ReplicatedStorage.GunVisuals.Grip).IsConnected(u25.Obj, u12) then
        return;
    end;

    SetAim(false);
    local Reload2 = u25.Reload;

    if Reload2 < (u25.Pistol and tonumber("1.25") or tonumber("2.25")) then
        return;
    end;

    u70 = true;
    local u501 = {
        Weapon = u25,
        Tool = u25.Obj,
        Character = u12,
        Animation = u25.ReloadAnim,
        Connections = {}
    };
    u31.ReloadSession = u501;

    local function IsCurrentReload() -- Line: 5516
        -- upvalues: u31 (ref), u501 (copy), u25 (ref), u12 (ref), u70 (ref)
        local v502;

        if u31.ReloadSession == u501 and (u25 == u501.Weapon and (u12 == u501.Character and u501.Tool.Parent == u501.Character)) then
            v502 = u70;
        else
            v502 = false;
        end;

        return v502;
    end;

    table.insert(u501.Connections, u501.Tool.Unequipped:Connect(function() -- Line: 5521
        -- upvalues: u31 (ref), u501 (copy)
        if u31.ReloadSession == u501 then
            u31.CancelReload();
        end;
    end));
    table.insert(u501.Connections, u501.Tool.AncestryChanged:Connect(function() -- Line: 5524
        -- upvalues: u31 (ref), u501 (copy)
        if u31.ReloadSession == u501 and u501.Tool.Parent ~= u501.Character then
            u31.CancelReload();
        end;
    end));
    table.insert(u501.Connections, u501.Tool.Destroying:Connect(function() -- Line: 5528
        -- upvalues: u31 (ref), u501 (copy)
        if u31.ReloadSession == u501 then
            u31.CancelReload();
        end;
    end));
    table.insert(u501.Connections, u501.Character.Humanoid.Died:Connect(function() -- Line: 5531
        -- upvalues: u31 (ref), u501 (copy)
        if u31.ReloadSession == u501 then
            u31.CancelReload();
        end;
    end));
    u501.StopGripWatch = require(DeltaFramework.ReplicatedStorage.GunVisuals.Grip).Watch(u501.Tool, u501.Character, function() -- Line: 5535
        -- upvalues: u31 (ref), u501 (copy), DeltaFramework (ref)
        if u31.ReloadSession == u501 and not require(DeltaFramework.ReplicatedStorage.GunVisuals.Grip).IsConnected(u501.Tool, u501.Character) then
            u31.CancelReload();
        end;
    end);
    shared.UpdateHintInfo("Aim", false);
    WeaponUI.Reload.Visible = false;

    if Player.Team and (Player.Team.Name == "Mobile Task Force" and Player:GetAttribute("Subdivision") == "Alpha-1") then
        Reload2 = Reload2 - Reload2 * (u76 and 0.2 or 0.1);
    end;

    if Player.Team and (Player.Character and not Player.Character:HasTag("076")) then
        local v503 = Player.Character:GetAttribute("RP") or "";

        if Player.Team.Name == "Mobile Task Force" or (Player.Team.Name == "Intelligence Agency" or (Player.Team.Name == "Internal Security Department" or Player.Team.Name == "Rapid Response Team")) then
            if v503:sub(2, 2) == "0" then
                Reload2 = Reload2 - Reload2 * 0.05;
            elseif v503:sub(2, 2) == "1" and (Player.Character:FindFirstChildOfClass("Humanoid") and Player.Character.Humanoid.Health <= 50) then
                Reload2 = Reload2 - Reload2 * 0.1;
            end;
        elseif Player.Team.Name == "Chaos Insurgency" then
            if v503:sub(10, 10) == "1" then
                Reload2 = Reload2 - Reload2 * 0.03;
            end;
        elseif Player.Team.Name == "Security Department" then
            if v503:sub(6, 6) == "0" then
                Reload2 = Reload2 - Reload2 * 0.05;
            end;

            if v503:sub(8, 8) == "1" then
                local v504 = nil;

                for _, v in ipairs(DeltaFramework.Players:GetPlayers()) do
                    if v.Character and (v.Team and (v.Team.Name == Player.Team.Name and (v ~= Player and (v.Character:FindFirstChild("HumanoidRootPart") and vector.magnitude(v.Character.HumanoidRootPart.Position - Player.Character.HumanoidRootPart.Position) <= 42)))) then
                        v504 = true;
                        break;
                    end;
                end;

                if v504 then
                    Reload2 = Reload2 - Reload2 * 0.03;
                end;
            end;
        elseif Player.Team.Name == "Class - D" and v503:sub(2, 2) == "1" then
            Reload2 = Reload2 - Reload2 * 0.05;
        end;
    end;

    local v505 = Reload2 * require(DeltaFramework.ReplicatedStorage.Utility.Function.UpsilonRankPerks):GetReloadMultiplier(Player);

    if u25 and (u25.Obj and u25.Obj:HasTag("StoppingPower")) then
        v505 = v505 + v505 * 0.1;
    end;

    if Mode.Value == "Infection" and (shared.InfectionTech and shared.InfectionTech["Basic Training"]) then
        v505 = v505 - v505 * 0.05;
    elseif Mode.Value == "Infection" and (shared.InfectionTech and (shared.InfectionTech.Panic and #DeltaFramework.Teams["Beta-7"]:GetPlayers() <= #DeltaFramework.Players:GetPlayers() * 0.1)) then
        v505 = v505 - v505 * 0.1;
    end;

    if u69 and (u12:FindFirstChildOfClass("Humanoid") and vector.magnitude(u12.Humanoid.MoveDirection) ~= 0) then
        u14:Play("SprintTorsoLock");
    end;

    local u506;

    if u25.Shotgun and string.find(tostring(u25.ReloadAnim), "8997485303") then
        local u507 = true;
        local u508 = u65[u25.Obj.Name].Clip - u25.CurrentAmmo;
        u506 = u508;
        u507 = u14.Cache[u25.ReloadAnim]:GetMarkerReachedSignal("ShellIn"):Connect(function() -- Line: 5618
            -- upvalues: u31 (ref), u501 (copy), u25 (ref), u12 (ref), u70 (ref), u508 (ref), u19 (ref), u20 (ref), l_Content (ref), DeltaFramework (ref), u14 (ref), u507 (ref)
            local v509;

            if u31.ReloadSession == u501 and (u25 == u501.Weapon and (u12 == u501.Character and u501.Tool.Parent == u501.Character)) then
                v509 = u70;
            else
                v509 = false;
            end;

            if not v509 then
                return;
            end;

            u508 = u508 - 1;
            local Handle = u25.Obj:FindFirstChild("Handle");

            if not Handle then
                return;
            end;

            local Sound = Instance.new("Sound");
            Sound.RollOffMaxDistance = 25;
            Sound.RollOffMode = Enum.RollOffMode.LinearSquare;
            Sound.Volume = (u19:IsInLocation("066", Handle.Position) and 0.1 or 0.5) * u20("Gun Volume");
            Sound.AudioContent = l_Content.fromUri("rbxassetid://8822192696");
            Sound.SoundGroup = DeltaFramework.SoundService.MassMute;
            Sound.Parent = Handle;
            Sound:Play();

            if not script:FindFirstChild("ShotgunShellCache") then
                local v510 = Sound:Clone();
                v510.Volume = 0;
                v510.Name = "ShotgunShellCache";
                v510.Parent = script;
            end;

            task.delay(2.5, function() -- Line: 5646
                -- upvalues: Sound (copy)
                Sound:Destroy();
            end);

            if u508 <= 0 then
                u14:Stop(u25.ReloadAnim, 0.25);
                u507:Disconnect();
                u507 = nil;
            end;
        end);
        table.insert(u501.Connections, u507);
    else
        u506 = nil;
    end;

    local u511;

    if u25 and ((u25.CurrentAmmo or 0) >= 1 and not (u506 or u25.Obj and (u25.Obj.Name == "M250" or u25.Obj.Name == "Minigun"))) then
        v505 = math.max(v505 - 0.2, 0.2);
        u511 = true;
    else
        u511 = nil;
    end;

    local v512 = 1.15 * (v505 / 3.52);
    local v513;

    if u506 then
        v513 = v512 + math.max(v512, v505 - v512) * (math.max(1, u506) / u65[u25.Obj.Name].Clip) or v505;
    else
        v513 = v505;
    end;

    u14:Play(u25.ReloadAnim, 0.1, 1, u25.ReloadAnimTime / v505);
    u14:Stop((u25.Pistol or u25.Shotgun) and "FirePistol" or "Fire");
    u31.SetWeaponText(WeaponUI.Main.Clip, "...");
    u31.SetWeaponText(WeaponUI.Main.Clip.Back, "...");
    local Name = u25.Obj.Name;
    local u514 = time();
    u31.ReloadedAt[Name] = u514;
    task.delay(v513, function() -- Line: 5684
        -- upvalues: u31 (ref), u501 (copy), u25 (ref), u12 (ref), u70 (ref), DeltaFramework (ref), u506 (ref), u14 (ref), Name (copy), u514 (copy), u511 (ref), Color3_fromRGB (ref), WeaponUI (ref), u191 (ref), u20 (ref), MobileButtons (ref), Player (ref), u69 (ref), u67 (ref)
        local v515;

        if u31.ReloadSession == u501 and (u25 == u501.Weapon and (u12 == u501.Character and u501.Tool.Parent == u501.Character)) then
            v515 = u70;
        else
            v515 = false;
        end;

        if not v515 then
            return;
        end;

        if u25.UnderbarrelMode then
            u31.CancelReload();

            return;
        end;

        if not require(DeltaFramework.ReplicatedStorage.GunVisuals.Grip).IsConnected(u501.Tool, u501.Character) then
            u31.CancelReload();

            return;
        end;

        for _, v in ipairs(u501.Connections) do
            v:Disconnect();
        end;

        if u501.StopGripWatch then
            u501.StopGripWatch();
        end;

        table.clear(u501.Connections);

        if u506 then
            u14:Stop(u501.Weapon.ReloadAnim, 0.25);
        end;

        u31.ReloadSession = nil;

        if u25 and u70 then
            if u25.Obj and (u25.Obj.Name == Name and u31.ReloadedAt[Name] == u514) then
                u25.CurrentAmmo = math.min(u25.Clip, u25.Ammo) + (u511 and 1 or 0);
                u25.Ammo = u506 and math.max(0, u25.Ammo - u506) or math.max(0, u25.Ammo - u25.Clip);
                u25.Last = u25.TBS;
                local CurrentAmmo = u25.CurrentAmmo;

                if u25.Obj.Name == "Freeze Gun" then
                    for i = 1, 3 do
                        local v516 = u25.Obj:FindFirstChild("R" .. i);
                        local v517;

                        if v516 then
                            v516.Color = u25.Obj:GetAttribute("FreezeGunTint") or Color3_fromRGB(62, 171, 193);
                            v517 = i;
                        else
                            v517 = i;
                        end;
                    end;
                end;

                if u12:GetAttribute("Dementia") and tonumber(WeaponUI.Main.Clip.Text) then
                    local v518 = tonumber(WeaponUI.Main.Clip.Text) - 1;

                    if v518 <= 1 then
                        v518 = math.random(CurrentAmmo, CurrentAmmo + 3);
                    end;

                    local SetWeaponText = u31.SetWeaponText;
                    local Clip = WeaponUI.Main.Clip;
                    local math_floor_ret = math.floor(v518);
                    SetWeaponText(Clip, (tostring(math_floor_ret)));
                else
                    local SetWeaponText = u31.SetWeaponText;
                    local Clip = WeaponUI.Main.Clip;
                    local math_floor_ret = math.floor(CurrentAmmo);
                    SetWeaponText(Clip, (tostring(math_floor_ret)));
                end;

                u31.SetWeaponText(WeaponUI.Main.Ammo, (tostring(u25.Ammo)));
                u31.SetWeaponText(WeaponUI.Main.Clip.Back, WeaponUI.Main.Clip.Text);
                u31.SetWeaponText(WeaponUI.Main.Ammo.Back, WeaponUI.Main.Ammo.Text);
                shared.UpdateHintInfo("Aim", true);

                if u25.NoAmmoAnimation then
                    u25.NoAmmoAnimation:Stop();
                    u25.NoAmmoAnimation = nil;
                end;

                u70 = false;

                if u191 and not (u20("Shoot Toggle") or (shared.InMenu or (shared.PlatformModalActive or (u31.CanMoveControls or CurrentHolding)))) then
                    local v519 = u31.MobileControls and u31.MobileControls.Get(MobileButtons.ShootButton);

                    if v519 then
                        v519 = v519.Owner;
                    end;

                    local v520 = u12 and u12:FindFirstChildOfClass("Humanoid");

                    if v519 and (v519.Character == u12 and (Player.Character == u12 and (v519.Context == u25.Obj and (v519.Input.UserInputState == Enum.UserInputState.Begin or v519.Input.UserInputState == Enum.UserInputState.Change)))) and (v520 and (v520.Health > 0 and u25.CurrentAmmo > 0)) then
                        if u69 then
                            SetRun(false, true);
                        end;

                        u31.TempAiming = true;
                        SetAim("temp");
                        u67 = true;
                    end;
                end;

                if not (not (u25 and (u25.Obj and (u25.Obj.Name ~= "Minigun" or not u69))) and u25 or u31.TogglingNVG) then
                    u14:Stop("SprintTorsoLock");
                end;
            elseif u25.Obj and u25.Obj.Name == Name then
                u31.SetWeaponText(WeaponUI.Main.Clip, (tostring(u25.CurrentAmmo)));
                u31.SetWeaponText(WeaponUI.Main.Ammo, (tostring(u25.Ammo)));
                u31.SetWeaponText(WeaponUI.Main.Clip.Back, WeaponUI.Main.Clip.Text);
                u31.SetWeaponText(WeaponUI.Main.Ammo.Back, WeaponUI.Main.Ammo.Text);
            end;
        else
            if not u25 then
                u70 = false;
            end;

            if not (not (u25 and (u25.Obj and (u25.Obj.Name ~= "Minigun" or not u69))) and u25 or u31.TogglingNVG) then
                u14:Stop("SprintTorsoLock");
            end;

            if u25 and (u25.Obj and u25.Obj.Name == Name) then
                u31.SetWeaponText(WeaponUI.Main.Clip, (tostring(u25.CurrentAmmo)));
                u31.SetWeaponText(WeaponUI.Main.Ammo, (tostring(u25.Ammo)));
                u31.SetWeaponText(WeaponUI.Main.Clip.Back, WeaponUI.Main.Clip.Text);
                u31.SetWeaponText(WeaponUI.Main.Ammo.Back, WeaponUI.Main.Ammo.Text);
            end;
        end;
    end);
end;

local u521 = nil;
u31.CRMapProjection = require(DeltaFramework.ReplicatedStorage:WaitForChild("CRMapProjection"));

function SimulateShot(p522, p523, p524, p525, p526, p527, p528)
    -- upvalues: u31 (copy), u12 (ref), u94 (ref), u25 (ref), u521 (ref), Player (copy), DeltaFramework (copy), u20 (copy), l_Content (copy), u19 (copy), ColorSequence_new (copy), Color3_fromRGB (copy), Vector3_new (copy)
    if not p527 then
        local CameraSubject = workspace.CurrentCamera.CameraSubject;
        p527 = CameraSubject and (CameraSubject:IsA("BasePart") and CameraSubject.Position) or u31.Root and u31.Root.Position or u12 and u12:FindFirstChild("HumanoidRootPart") and u12.HumanoidRootPart.Position;

        if not p527 then
            return;
        end;
    end;

    if shared.InMenu then
        return;
    end;

    if u94 and (u25 and p522 == u25.Obj) then
        p522 = u94;
    end;

    local v529 = type(p522) == "table" and p522.Muzzle or p522:FindFirstChild("Muzzle");

    if not v529 then
        return;
    end;

    local Position = v529.Position;

    if (p522 == u94 or u25 and p522 == u25.Obj) and (u521 and u521:FindFirstChild("Dot")) then
        local u530 = u521.Dot:Clone();
        u31.CRMapProjection.Track(u530, u521:FindFirstChild("BG"), Position);

        if p522.Parent then
            local v531 = (p522 == u94 or u25 and p522 == u25.Obj) and Player or DeltaFramework.Players:GetPlayerFromCharacter(p522.Parent);

            if v531 and v531.Team then
                u530.ImageColor3 = v531.Team.TeamColor.Color;
            end;
        end;

        DeltaFramework.TweenService:Create(u530, TweenInfo.new(1), {
            ImageTransparency = 1
        }):Play();
        task.delay(1, function() -- Line: 5833
            -- upvalues: u530 (copy)
            u530:Destroy();
        end);
    end;

    local v532 = math.sqrt(p523) + 100;

    if p522.Parent ~= u12 and vector.magnitude(p527 - Position) > v532 then
        return;
    end;

    local v533 = type(p522) == "table" and p522.Name == "Spas - 12" and 0.75 or 0.5;
    local Name = p522.Name;

    if type(p522) ~= "table" then
        v533 = (Name == "PDW-28" or (Name == "M250" or Name == "Freeze Gun")) and 1 or ((Name == "Spas - 12" or Name == "KV-12") and 0.75 or v533);
    end;

    local Sound = Instance.new("Sound");
    Sound.RollOffMaxDistance = v532;
    Sound.RollOffMode = Enum.RollOffMode.LinearSquare;
    Sound.EmitterSize = 7.5;
    Sound.Volume = v533 * u20("Gun Volume");
    Sound.SoundGroup = DeltaFramework.SoundService.MassMute;
    Sound.AudioContent = l_Content.fromUri(p525);

    if u19:IsInLocation("066", p527) then
        Sound.Volume = 0.25;
        local EqualizerSoundEffect = Instance.new("EqualizerSoundEffect");
        EqualizerSoundEffect.HighGain = 0.5;
        EqualizerSoundEffect.LowGain = -10;
        EqualizerSoundEffect.Priority = 1;
        EqualizerSoundEffect.Parent = Sound;
    end;

    if type(p522) ~= "table" and (Name ~= "Minigun" and (p522:FindFirstChild("Suppressor") and p522.Suppressor.Transparency == 0)) then
        if Name == "M250" then
            Sound.AudioContent = l_Content.fromUri("rbxassetid://10544667991");
        else
            local EqualizerSoundEffect = Instance.new("EqualizerSoundEffect");
            EqualizerSoundEffect.HighGain = 0;
            EqualizerSoundEffect.MidGain = -10;
            EqualizerSoundEffect.LowGain = -20;
            EqualizerSoundEffect.Priority = 1;
            EqualizerSoundEffect.Parent = Sound;
            Sound.Volume = Sound.Volume * (Name == "SMG9" and 0.5 or 0.75);
        end;
    end;

    if u94 and p522 == u94 then
        Sound.Parent = u12:FindFirstChild("RightHand") or script;
    else
        Sound.Parent = v529;
    end;

    if Sound.TimeLength > 0 then
        task.delay(Sound.TimeLength + 5, function() -- Line: 5899
            -- upvalues: Sound (copy)
            Sound:Destroy();
        end);
    else
        task.delay(15, function() -- Line: 5902
            -- upvalues: Sound (copy)
            if Sound.Parent and Sound.TimeLength <= 0 then
                Sound:Destroy();
            end;
        end);
        local u534 = nil;
        u534 = Sound:GetPropertyChangedSignal("TimeLength"):Connect(function() -- Line: 5907
            -- upvalues: Sound (copy), u534 (ref)
            if Sound.TimeLength <= 0 then
                return;
            end;

            task.delay(Sound.TimeLength + 5, function() -- Line: 5909
                -- upvalues: Sound (ref)
                Sound:Destroy();
            end);
            u534:Disconnect();
        end);
    end;

    Sound:Play();

    if p528 then
        return;
    end;

    local v535 = p522.Parent == u12 or vector.magnitude(p527 - Position) <= 100;

    if Name == "Limb" then
        v535 = false;
    end;

    if not v535 then
        return;
    end;

    if type(p522) ~= "table" then
        local Attribute = p522:GetAttribute("SP");

        if Attribute then
            local string_split_ret = string.split(Attribute, "|");

            for _, v in ipairs(string_split_ret) do
                if v == "WaterSplash" then
                    local Part = Instance.new("Part");
                    Part.CastShadow = false;
                    Part.Transparency = 1;
                    Part.Anchored = true;
                    Part.CanCollide = false;
                    Part.CanTouch = false;
                    Part.CanQuery = false;
                    Part.Name = "WaterSplashTemp";
                    Part.Size = Vector3.new(0.1, 0.1, 0.1);
                    Part.Position = p526;
                    local v536 = { 9125703162, 9125702803, 9125703168, 9125702697, 9125702687, 9125702798, 9125702290 };
                    local Sound2 = Instance.new("Sound");
                    local fromUri = l_Content.fromUri;
                    local v537 = v536[math.random(1, #v536)];
                    Sound2.AudioContent = fromUri("rbxassetid://" .. tostring(v537));
                    Sound2.RollOffMode = Enum.RollOffMode.LinearSquare;
                    Sound2.RollOffMaxDistance = 42;
                    Sound2.Volume = 1.25;
                    Sound2.Parent = Part;
                    Part.Parent = workspace;
                    Sound2:Play();
                    task.delay(3.5 + math.random(), function() -- Line: 5963
                        -- upvalues: Part (copy)
                        if Part then
                            Part:Destroy();
                        end;
                    end);
                else
                    local u538 = DeltaFramework.ReplicatedStorage.LoadAsset.Particles:Clone();
                    u538.Position = p526;
                    local v539 = v;

                    for _, child in ipairs(u538:GetChildren()) do
                        if child.Name == v539 then
                            for _, child2 in ipairs(child:GetChildren()) do
                                child2:Emit(1);
                            end;
                        else
                            child:Destroy();
                        end;
                    end;

                    u538.Parent = workspace;
                    task.delay(2 + math.random(), function() -- Line: 5982
                        -- upvalues: u538 (copy)
                        if u538 then
                            u538:Destroy();
                        end;
                    end);
                end;
            end;
        end;
    end;

    if Name == "Laser Pistol" or Name == "Laser Rifle" then
        local u540 = script.MuzzleFlash:Clone();
        u540.Color = ColorSequence_new(Color3_fromRGB(255, 0, 0), Color3_fromRGB(255, 0, 0));
        u540.Parent = v529:FindFirstChild("Attachment") or v529;
        u540:Emit(2);
        task.delay(0.5, function() -- Line: 6001
            -- upvalues: u540 (copy)
            u540:Destroy();
        end);

        return;
    end;

    if Name ~= "Freeze Gun" then
        local u541 = script.Smoke:Clone();
        local u542 = script.Muzzle:Clone();
        local u543 = script.MuzzleFlash:Clone();
        u543.Color = ColorSequence_new(v529.Color, Color3_fromRGB(math.min(255, v529.Color.R * 255 + 75), math.min(255, v529.Color.G * 255 + 75), (math.min(255, v529.Color.B * 255 + 75))));

        if Name == "LeopardShell" then
            u541.Size = NumberSequence.new(3);
            local Sound2 = Instance.new("Sound");
            Sound2.RollOffMaxDistance = 100;
            Sound2.RollOffMode = Enum.RollOffMode.LinearSquare;
            Sound2.Volume = 2.5;
            Sound2.AudioContent = l_Content.fromUri("rbxassetid://405888014");
            Sound2.SoundGroup = DeltaFramework.SoundService.MassMute;
            Sound2.PlayOnRemove = true;
            Sound2.Parent = v529;
            Sound2:Destroy();
        elseif Name == "Burning Fang" then
            local u544 = script.Sparks:Clone();
            u544.Color = ColorSequence.new(Color3.fromRGB(255, 64, 0), Color3.fromRGB(128, 0, 0));
            u544.SpreadAngle = Vector2.new(-20, 20);
            u544.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward;
            u544.Lifetime = NumberRange.new(0.2, 0.2);
            u544.Acceleration = Vector3.new(0, -1, 0);
            u544.Parent = v529;
            u541.Size = NumberSequence.new(2.5, 1);
            u541.Lifetime = NumberRange.new(2.5, 2.5);
            u541.Acceleration = Vector3.new(0, 0.1, 0.2);
            u544:Emit(6);
            task.delay(0.5, function() -- Line: 6085
                -- upvalues: u544 (copy)
                u544:Destroy();
            end);
        end;

        local Attachment = v529:FindFirstChild("Attachment");
        u541.Parent = Attachment or v529;
        u541:Emit(2);
        task.delay(u541.Lifetime.Max, function() -- Line: 6096
            -- upvalues: u541 (copy)
            u541:Destroy();
        end);
        u542.Size = NumberSequence.new(math.sqrt(p523) / 10);
        u542.Parent = Attachment or v529;
        u542:Emit(3);
        task.delay(0.5, function() -- Line: 6104
            -- upvalues: u542 (copy)
            u542:Destroy();
        end);

        if Name == "LeopardShell" then
            u543.Size = NumberSequence.new(3);
        end;

        u543.Parent = Attachment or v529;
        u543:Emit(2);
        task.delay(0.5, function() -- Line: 6114
            -- upvalues: u543 (copy)
            u543:Destroy();
        end);

        return;
    end;

    local u545 = script.Frost1:Clone();
    local u546 = script.Frost2:Clone();
    local u547 = script.Frost3:Clone();
    local Attribute = v529:GetAttribute("FreezeGunTint");

    if Attribute then
        for _, v in pairs({ u545, u546, u547 }) do
            v.Color = ColorSequence.new(Attribute);
        end;
    end;

    local Attachment = v529:FindFirstChild("Attachment");
    u545.Parent = Attachment or v529;
    u546.Parent = Attachment or v529;
    u547.Parent = Attachment or v529;
    u545:Emit(25);
    u546:Emit(25);
    u547:Emit(10);
    task.delay(0.5, function() -- Line: 6024
        -- upvalues: u545 (copy), u546 (copy), u547 (copy)
        if u545 then
            u545:Destroy();
        end;

        if u546 then
            u546:Destroy();
        end;

        if u547 then
            u547:Destroy();
        end;
    end);
    local u548 = DeltaFramework.ReplicatedStorage.LoadAsset.IceSmall:Clone();

    if Attribute then
        u548.TextureID = "";
        u548.Color = Attribute;
        u548.Frost.Color = ColorSequence.new(Attribute);
    end;

    u548.Position = p526;
    u548.Rotation = Vector3_new(math.random(0, 360), math.random(0, 360), math.random(0, 360));
    u548.Size = Vector3_new(math.random(2, 6) / 10, math.random(1, 4) / 10, math.random(2, 6) / 10);
    u548.Parent = workspace;
    u548.Frost:Emit(2);
    task.delay(2 + math.random(), function() -- Line: 6045
        -- upvalues: u548 (copy)
        if u548 then
            u548:Destroy();
        end;
    end);
end;

function FireUnderbarrel()
    -- upvalues: u31 (copy), u25 (ref), u70 (ref), u26 (ref), u12 (ref), u69 (ref), u94 (ref), u15 (copy), u192 (ref), u65 (copy), GunRemote (copy)
    local Underbarrel = u31.Underbarrel;

    if not (Underbarrel.Available() and (u25.UnderbarrelMode and not (shared.InMenu or u70))) then
        return;
    end;

    if not (u26 or u31.TempAiming) then
        return;
    end;

    local v549 = u12 and u12:FindFirstChildOfClass("Humanoid");

    if not (v549 and (v549.Health > 0 and not (v549.SeatPart or u69 and vector.magnitude(v549.MoveDirection) > 0))) then
        return;
    end;

    if Underbarrel.LastShotRequest and os.clock() < (Underbarrel.NextShotRequest or 0) then
        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v550 = workspace_CurrentCamera.ViewportSize / 2;
    local v551 = workspace_CurrentCamera:ViewportPointToRay(v550.X + (u31.RotationY and (u94 and u31.RotationY > 0.01 and -15 or (u94 and u31.RotationY < -0.01 and 15 or 0)) or 0), v550.Y, 0);
    local v552 = u15:CastRay(v551.Origin, v551.Direction * 2500, false, u192);
    local v553 = v552 and v552.Position or v551.Origin + v551.Direction * 2500;
    local UnderbarrelShotgun = u25.Obj:FindFirstChild("UnderbarrelShotgun");

    if UnderbarrelShotgun then
        UnderbarrelShotgun = UnderbarrelShotgun:FindFirstChild("Muzzle");
    end;

    local Head = u12:FindFirstChild("Head");

    if not (UnderbarrelShotgun and Head) then
        return;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterDescendantsInstances = u192;
    RaycastParams_new_ret.IgnoreWater = true;
    RaycastParams_new_ret.RespectCanCollide = true;

    if workspace:Raycast(Head.Position, UnderbarrelShotgun.Position - Head.Position, RaycastParams_new_ret) then
        return;
    end;

    local v554 = u65["Underbarrel Shotgun"];
    Underbarrel.LastShotRequest = os.clock();
    Underbarrel.NextShotRequest = Underbarrel.LastShotRequest + v554.TBS * (u25.Obj:HasTag("StoppingPower") and 1.5 or 1);
    GunRemote:FireServer({
        { v553.X, v553.Y, v553.Z }
    }, nil, nil, nil, true);
    local UnderbarrelShotgun2 = (u94 or u25.Obj):FindFirstChild("UnderbarrelShotgun");
    local PlayEffects = u31.Underbarrel.PlayEffects;
    local Obj = u25.Obj;

    if UnderbarrelShotgun2 then
        UnderbarrelShotgun = UnderbarrelShotgun2:FindFirstChild("Muzzle") or UnderbarrelShotgun;
    end;

    PlayEffects(Obj, UnderbarrelShotgun, v554, v553, true);
end;

function RenderUnderbarrelShot(p555, p556, p557, p558)
    -- upvalues: u65 (copy), u192 (ref), GameSettings (copy), ColorSequence_new (copy), Color3_fromRGB (copy), u84 (copy), u31 (copy), DeltaFramework (copy), u15 (copy), Folder (copy)
    if not (p555 and (p555.Parent and (type(p556) == "table" and typeof(p557) == "Vector3"))) then
        return;
    end;

    local UnderbarrelShotgun = p555:FindFirstChild("UnderbarrelShotgun");

    if UnderbarrelShotgun then
        UnderbarrelShotgun = UnderbarrelShotgun:FindFirstChild("Muzzle");
    end;

    if not UnderbarrelShotgun then
        return;
    end;

    local v559 = u65["Underbarrel Shotgun"];
    local table_clone_ret = table.clone(u192);
    table.insert(table_clone_ret, p555.Parent);
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.IgnoreWater = true;
    RaycastParams_new_ret.FilterDescendantsInstances = table_clone_ret;

    for i = 1, math.min(#p556, v559.Count) do
        local v560 = script.Bullet:Clone();
        v560.Name = "Underbarrel Shotgun";
        v560.Trail.Enabled = GameSettings.SavedQualityLevel.Value > 4;
        v560.Trail.Color = ColorSequence_new(UnderbarrelShotgun.Color, Color3_fromRGB(math.min(255, UnderbarrelShotgun.Color.R * 255 + 75), math.min(255, UnderbarrelShotgun.Color.G * 255 + 75), (math.min(255, UnderbarrelShotgun.Color.B * 255 + 75))));
        local v561 = u84:Fire(p557, 3.57142857 * v559.MuzzleVelocity, Vector3.new(0, -25, 0), p556[i] - p557, v560, RaycastParams_new_ret, u31.CanPierce);
        v561.UserData.Type = "Underbarrel Shotgun";
        v561.UserData.ServerShot = true;
        local Attribute = p555:GetAttribute("PT");
        local v562;

        if Attribute and GameSettings.SavedQualityLevel.Value > 4 then
            v561.UserData.Trail = true;
            DeltaFramework.ReplicatedStorage.Container.RPGAttachment:Clone().Parent = v560;
            DeltaFramework.ReplicatedStorage.Container.RPGAttachment2:Clone().Parent = v560;
            v562 = i;

            for i2 = 1, 8 do
                local v563 = DeltaFramework.ReplicatedStorage.Container.PrestigeTrail:Clone();
                v563.Attachment0 = v560.RPGAttachment;
                v563.Attachment1 = v560.RPGAttachment2;
                v563.Color = ColorSequence_new(Attribute, u15:Shade(Attribute, -55));
                v563.Enabled = true;
                v563.Parent = v560;
                local _ = i2;
            end;
        else
            v562 = i;
        end;

        v560.Parent = Folder;
    end;

    if not p558 then
        u31.Underbarrel.PlayEffects(p555, UnderbarrelShotgun, v559, p556[1], false);
    end;
end;

function u31.Underbarrel.PlayEffects(u564, p565, p566, p567, p568) -- Line: 6210
    -- upvalues: u31 (copy), u58 (copy), TargetExtend (copy), u14 (copy), shared_Camera (copy), Vector3_new (copy), u25 (ref), u178 (copy)
    SimulateShot({
        Name = "Spas - 12",
        Muzzle = p565,
        Parent = u564.Parent
    }, p566.Damage, p566.TBS, p566.Sound, p567);

    if p568 then
        u31.ShootingHaptics:Play(p566);
        local math_sqrt_ret = math.sqrt(p566.Damage);
        u58:Extend(TargetExtend + math.floor(math_sqrt_ret));
        u14:Play("Fire", 0.05);
        u14:AdjustSpeed("Fire", 1 / p566.TBS);
        local math_random_ret = math.random(-math_sqrt_ret, math_sqrt_ret);
        shared_Camera.RecoilOffset = Vector3_new(math.rad(math_random_ret) * 2.5, math.rad(math_sqrt_ret + p566.Weight) * 2.5, math.rad(math_sqrt_ret) * 0.5);
        task.delay(0.15, function() -- Line: 6220
            -- upvalues: u25 (ref), u564 (copy), shared_Camera (ref), u178 (ref), u58 (ref), TargetExtend (ref), u14 (ref)
            if u25 and u25.Obj == u564 then
                shared_Camera.RecoilOffset = u178;
                u58:Extend(TargetExtend);
                u14:Stop("Fire", 0.1);
            end;
        end);
    end;
end;

function HandleShot()
    -- upvalues: u25 (ref), u12 (ref), u31 (copy), Player (copy), u70 (ref), u14 (copy), u58 (copy), TargetExtend (copy), shared_Camera (copy), Vector3_new (copy), u178 (copy), u67 (ref), Color3_fromRGB (copy), u24 (ref), u193 (ref), WeaponUI (copy), DeltaFramework (copy), l_Content (copy), u20 (copy), u94 (ref), u15 (copy), u192 (ref), CFrame_new (copy), GunVisuals (copy), GameSettings (copy), ColorSequence_new (copy), u84 (copy), u91 (copy), Folder (copy), u272 (ref)
    if u25.TBS == 0.05 and u25.Weight == 0.1 then
        return;
    end;

    if u12 and u12:FindFirstChild("LeftDetain") then
        return;
    end;

    if u31.CantShoot or u12 and u12:HasTag("Infiltrator") then
        local v569 = nil;

        if u12:HasTag("Rogue") then
            if u31.CantShoot == nil and not u31.HasBeenCantShoot then
                u31.HasBeenCantShoot = true;
                u31.CantShoot = "";
            end;
        else
            v569 = true;
        end;

        if u31.CantShoot or v569 then
            if not u31.RogueShootCooldownDebounce then
                u31.RogueShootCooldownDebounce = true;
                task.delay(0.5, function() -- Line: 6251
                    -- upvalues: u31 (ref)
                    u31.RogueShootCooldownDebounce = nil;
                end);
                shared.Notification({
                    Title = "Rogue Shoot Cooldown",
                    Duration = 3,
                    Text = u31.CantShoot == 0 and "Please wait at least 10 seconds before shooting weapons upon becoming an infiltrator!" or "You have just become rogue! Wait a second before shooting."
                });
            end;

            return;
        end;
    end;

    local v570 = u25 and u25.Obj.Name;

    if v570 == "Minigun" then
        if u25.TBS <= 0.015 then
            return Player:Kick("Lost Connection.");
        end;
    elseif u25.TBS <= 0.04 then
        return Player:Kick("Lost Connection.");
    end;

    if u25.Pistol and u25.TBS < 0.15 then
        return Player:Kick("Lost Connection.");
    end;

    if v570 == "M4" and u25.TBS < 0.0825 then
        return Player:Kick("Lost Connection.");
    end;

    if v570 == "Pistol" and u25.TBS <= 0.15 then
        return Player:Kick("Lost Connection.");
    end;

    if u70 then
        return;
    end;

    if u25.UnderbarrelMode then
        FireUnderbarrel();

        return;
    end;

    if (u25.Last >= u25.TBS * (u25.Obj:HasTag("StoppingPower") and 1.5 or 1) + u25.Count * u25.TBB * (u25.Obj:HasTag("StoppingPower") and 1.5 or 1) or v570 == "Limb") and u25.CurrentAmmo > 0 and (u31.Hum and u31.Hum.Health > 0 or Player.Character and (Player.Character:FindFirstChildOfClass("Humanoid") or {
        Health = 100
    }).Health > 0) then
        u25.Last = 0;

        if u25.Pistol or u25.Shotgun then
            u14:Play("FirePistol");

            if u25.Shotgun then
                u14:AdjustSpeed("FirePistol", 1 / (u25.TBS * (u25.Obj:HasTag("StoppingPower") and 1.5 or 1)));
            else
                u14:AdjustSpeed("FirePistol", 1);
            end;
        elseif (v570 == "Minigun" and 60 or 65) < 30 then
            u14:Play("FireSniper");
        elseif u25.Obj.Name ~= "Minigun" and (u25.Count <= 1 and v570 ~= "M110") then
            u14:Play("Fire");
            u14:AdjustSpeed("Fire", 1 / (u25.TBS * (u25.Obj:HasTag("StoppingPower") and 1.5 or 1)));
        end;

        local math_sqrt_ret = math.sqrt(u25.Damage);
        u58:Extend(TargetExtend + math.floor(math_sqrt_ret));
        local v571 = u25.Obj:FindFirstChild("Suppressor") and u25.Obj.Suppressor.Transparency == 0 and 0.75 or 1;

        if u25.Pistol then
            local v572 = math.rad(math_sqrt_ret) * 2;
            local v573 = math.random(-math_sqrt_ret, math_sqrt_ret) + u25.Heat * u25.Weight;
            shared_Camera.RecoilOffset = Vector3_new(0, v572 + math.rad(v573), 0) * v571;
            task.delay(math.min(0.25, u25.TBS), function() -- Line: 6322
                -- upvalues: u25 (ref), shared_Camera (ref), u178 (ref), u58 (ref), TargetExtend (ref), u14 (ref)
                if u25 then
                    shared_Camera.RecoilOffset = u178;
                    u58:Extend(TargetExtend);
                    u14:Stop((u25.Pistol or u25.Shotgun) and "FirePistol" or "Fire");
                end;
            end);
        else
            if u25.Shotgun then
                local math_random_ret = math.random(-math_sqrt_ret, math_sqrt_ret);
                local v574 = math.rad(math_random_ret) * 2.5;
                local v575 = math.rad(math_sqrt_ret + u25.Weight) / 2;
                local math_rad_ret = math.rad(u25.TBS);
                local math_sqrt_ret2 = math.sqrt(u25.Heat);
                local v576 = math_sqrt_ret + math.max(math_rad_ret, math_sqrt_ret2);
                local math_rad_ret2 = math.rad(v576);
                local v577 = math.min(v575, math_rad_ret2) * 5;
                local math_rad_ret3 = math.rad(math_sqrt_ret + u25.Weight);
                local v578 = math.rad(math_sqrt_ret) * u25.Heat * u25.Weight;
                shared_Camera.RecoilOffset = Vector3_new(v574, v577, math.min(math_rad_ret3, v578) * 10) * v571;
            else
                local v579 = math.rad(math_sqrt_ret) * 2;
                local v580 = math.random(-math_sqrt_ret, math_sqrt_ret) + u25.Heat * u25.Weight;
                local v581 = v579 + math.rad(v580);
                local v582 = math.rad(math_sqrt_ret + u25.Weight) / 2;
                local math_rad_ret = math.rad(u25.TBS);
                local math_sqrt_ret2 = math.sqrt(u25.Heat);
                local v583 = math_sqrt_ret + math.max(math_rad_ret, math_sqrt_ret2);
                local math_rad_ret2 = math.rad(v583);
                local math_min_ret = math.min(v582, math_rad_ret2);
                local math_rad_ret3 = math.rad(math_sqrt_ret + u25.Weight);
                local v584 = math.rad(math_sqrt_ret) * math.sqrt(u25.Heat ^ 1.25) * u25.Weight;
                shared_Camera.RecoilOffset = Vector3_new(v581, math_min_ret, math.min(math_rad_ret3, v584) * 3) * v571;
            end;

            task.delay(math.min(0.075, u25.TBS * 0.75), function() -- Line: 6342
                -- upvalues: shared_Camera (ref), Vector3_new (ref)
                shared_Camera.RecoilOffset = Vector3_new(0, shared_Camera.RecoilOffset.y, shared_Camera.RecoilOffset.z);
            end);
            task.delay(math.min(0.1, u25.TBS), function() -- Line: 6346
                -- upvalues: u25 (ref), u67 (ref), shared_Camera (ref), u178 (ref)
                if u25 and (u25.Shotgun or (u25.CurrentAmmo <= 0 or not u67)) then
                    shared_Camera.RecoilOffset = u178;
                end;
            end);
        end;

        u25.CurrentAmmo = u25.CurrentAmmo - 1;
        u31.ShootingHaptics:Play(u25);

        if v570 == "Freeze Gun" then
            for i = 1, 3 do
                local v585 = u25.Obj:FindFirstChild("R" .. i);
                local v586;

                if v585 then
                    local Attribute = u25.Obj:GetAttribute("FreezeGunTint");
                    local v587 = Attribute or Color3_fromRGB(62, 171, 193);
                    v585.Color = (Attribute and Attribute:Lerp(Color3.new(), 0.66) or Color3_fromRGB(21, 58, 65)):Lerp(v587, u25.CurrentAmmo / u25.Clip);
                    v586 = i;
                else
                    v586 = i;
                end;
            end;
        end;

        if u25.CurrentAmmo <= 0 then
            if u24 ~= "Mobile" then
                if u193 then
                    u31.SetWeaponText(WeaponUI.Reload.Label, "Press <b><font color=\"rgb(255,89,89)\">" .. DeltaFramework.UIS:GetStringForKeyCode(Enum.KeyCode.ButtonX) .. "</font></b> to reload");
                    u31.SetWeaponText(WeaponUI.Reload.Label.Back, "Press <b><font color=\"rgb(100,0,0)\">" .. DeltaFramework.UIS:GetStringForKeyCode(Enum.KeyCode.ButtonX) .. "</font></b> to reload");
                else
                    u31.SetWeaponText(WeaponUI.Reload.Label, "Press <b><font color=\"rgb(255,89,89)\">R</font></b> to reload");
                    u31.SetWeaponText(WeaponUI.Reload.Label.Back, "Press <b><font color=\"rgb(100,0,0)\">R</font></b> to reload");
                end;

                WeaponUI.Reload.Visible = u25.Ammo > 0;
            end;

            u58:Extend(TargetExtend);
            local Sound = Instance.new("Sound");
            Sound.AudioContent = l_Content.fromUri("rbxassetid://132464034");
            Sound.PlaybackSpeed = 1 - math.sqrt((u25.Damage * 3) ^ 4) / 5000;
            Sound.Volume = 0.75 * u20("Gun Volume");
            Sound.RollOffMaxDistance = 50;
            Sound.RollOffMode = Enum.RollOffMode.LinearSquare;
            Sound.SoundGroup = DeltaFramework.SoundService.MassMute;
            Sound.Parent = u25.Obj.Muzzle;
            Sound:Play();
            task.delay(2.5, function() -- Line: 6396
                -- upvalues: Sound (copy)
                Sound:Destroy();
            end);

            if u25.Obj:FindFirstChild("NoAmmo") then
                u25.NoAmmoAnimation = u25.Obj.AnimationController:LoadAnimation(u25.Obj.NoAmmo);
                u25.NoAmmoAnimation:Play(0.05, 1, 1 / ((u25.Count > 1 and u25.Count * u25.TBB * (u25.Obj:HasTag("StoppingPower") and 1.5 or 1) or u25.TBS * (u25.Obj:HasTag("StoppingPower") and 1.5 or 1)) / 2));

                if u94 then
                    u94.AnimationController:LoadAnimation(u94.NoAmmo):Play(0.05, 1, 1 / ((u25.Count > 1 and u25.Count * u25.TBB * (u25.Obj:HasTag("StoppingPower") and 1.5 or 1) or u25.TBS * (u25.Obj:HasTag("StoppingPower") and 1.5 or 1)) / 2));
                end;
            end;
        end;

        local CurrentAmmo = u25.CurrentAmmo;

        if u12:GetAttribute("Dementia") and tonumber(WeaponUI.Main.Clip.Text) then
            local v588 = tonumber(WeaponUI.Main.Clip.Text) - 1;

            if v588 <= 1 then
                v588 = math.random(CurrentAmmo, CurrentAmmo + 3);
            end;

            local SetWeaponText = u31.SetWeaponText;
            local Clip = WeaponUI.Main.Clip;
            local math_floor_ret = math.floor(v588);
            SetWeaponText(Clip, (tostring(math_floor_ret)));
        else
            local SetWeaponText = u31.SetWeaponText;
            local Clip = WeaponUI.Main.Clip;
            local math_floor_ret = math.floor(CurrentAmmo);
            SetWeaponText(Clip, (tostring(math_floor_ret)));
        end;

        u31.SetWeaponText(WeaponUI.Main.Ammo, (tostring(u25.Ammo)));
        u31.SetWeaponText(WeaponUI.Main.Clip.Back, WeaponUI.Main.Clip.Text);
        u31.SetWeaponText(WeaponUI.Main.Ammo.Back, WeaponUI.Main.Ammo.Text);

        if v570 == "M250" and u25.CurrentAmmo < 17 then
            u25.Obj["Bullet" .. tostring(u25.CurrentAmmo + 1)].Transparency = 1;

            if u94 then
                pcall(function() -- Line: 6432
                    -- upvalues: u94 (ref), u25 (ref)
                    u94["Bullet" .. tostring(u25.CurrentAmmo + 1)].Transparency = 1;
                end);
            end;
        end;

        local u589 = {};

        local function Shoot(p590, p591) -- Line: 6438
            -- upvalues: u31 (ref), u94 (ref), u15 (ref), u192 (ref), Vector3_new (ref), u589 (copy), u25 (ref), u12 (ref), CFrame_new (ref), GunVisuals (ref), GameSettings (ref), ColorSequence_new (ref), Color3_fromRGB (ref), u67 (ref), u84 (ref), DeltaFramework (ref), u91 (ref), Folder (ref)
            local v592 = workspace.CurrentCamera.ViewportSize / 2;
            local v593 = workspace.CurrentCamera:ViewportPointToRay(v592.X + (u31.RotationY and (u94 and u31.RotationY > 0.01 and -15 or (u94 and u31.RotationY < -0.01 and 15 or 0)) or 0), v592.Y, 0);
            local v594 = v593.Direction * 2500;
            local v595 = u15:CastRay(v593.Origin, v594, false, u192);
            local v596;

            if v595 then
                v596 = v595.Position;
            else
                v596 = v593.Origin + v594;
            end;

            local vector_magnitude_ret = vector.magnitude(v593.Origin - v596);

            if p591 then
                v596 = v596 + Vector3_new(vector_magnitude_ret * (math.random(-2, 2) / 100), vector_magnitude_ret * (math.random(-2, 2) / 100), vector_magnitude_ret * (math.random(-2, 2) / 100));
            end;

            table.insert(u589, v596);

            if u25 and (u25.Obj and u25.Obj:FindFirstChild("Muzzle")) then
                if not u25.UnderbarrelMode and (u25.Animation and (not u25.Obj:FindFirstChild("NoAmmo") or u25.CurrentAmmo ~= 1)) then
                    if u25.Obj.Name == "Minigun" then
                        if not u25.Animation.IsPlaying then
                            u25.Animation:Play(math.min((u25.Count > 1 and u25.TBB or u25.TBS) / 2, 0.05), 1, 1);

                            if u94 then
                                u94.AnimationController:LoadAnimation(u94.Fire):Play(math.min((u25.Count > 1 and u25.TBB or u25.TBS) / 2, 0.05), 1, 1);
                            end;
                        end;
                    else
                        u25.Animation:Stop(0);
                        u25.Animation:Play(u25.Count > 1 and 0 or math.min(u25.TBS / 2, 0.05), 1, 1 / ((u25.Count > 1 and u25.Count * u25.TBB * (u25.Obj:HasTag("StoppingPower") and 1.5 or 1) * 2 or u25.TBS * (u25.Obj:HasTag("StoppingPower") and 1.5 or 1)) / 2));

                        if u94 then
                            u94.AnimationController:LoadAnimation(u94.Fire):Play(u25.Count > 1 and 0 or math.min(u25.TBS / 2, 0.05), 1, 1 / ((u25.Count > 1 and u25.Count * u25.TBB * (u25.Obj:HasTag("StoppingPower") and 1.5 or 1) * 2 or u25.TBS * (u25.Obj:HasTag("StoppingPower") and 1.5 or 1)) / 2));
                        end;
                    end;
                end;

                local CFrame2 = u12.HumanoidRootPart.CFrame;
                local Position = u25.Obj.Muzzle.Position;

                if Position.Y < CFrame2.Y - 1 then
                    Position = Position + Vector3.new(0, 1, 0);
                end;

                local p = (CFrame2 * CFrame_new(u31.LeaningZ * 1.35, 0, 0)).p;
                local v597 = (CFrame2 * CFrame_new(u31.LeaningZ * 1.35, 0, 0)).p - Position;
                local v598 = u15:CastRay(p, Position, vector.magnitude(v597), u192);

                if v598 and (v598.Instance and v598.Instance.Name == "ShootingRangeMeshPart") or not v598 then
                    local v599;

                    if u25.Obj.Name == "RPG-7" then
                        v599 = GunVisuals.Clone(u25.Obj.Shell);
                        v599.Name = "Bullet";
                        v599:ClearAllChildren();
                        u25.Obj.Shell.Transparency = 1;
                    else
                        v599 = script:FindFirstChild("Bullet");

                        if v599 then
                            v599 = v599:Clone();
                            v599.Trail.Enabled = GameSettings.SavedQualityLevel.Value > 4;
                            v599.Trail.Color = ColorSequence_new(u25.Obj.Muzzle.Color, Color3_fromRGB(math.min(255, u25.Obj.Muzzle.Color.R * 255 + 75), math.min(255, u25.Obj.Muzzle.Color.G * 255 + 75), (math.min(255, u25.Obj.Muzzle.Color.B * 255 + 75))));
                        end;
                    end;

                    if u94 and (u25.Obj.Name ~= "Laser Pistol" and (u25.Obj.Name ~= "Laser Rifle" and u25.Obj.Name ~= "Freeze Gun")) then
                        u94.Muzzle.Smoke.Lifetime = u25.TBS;
                        u94.Muzzle.Smoke.Enabled = true;
                        task.delay(0.1, function() -- Line: 6520
                            -- upvalues: u94 (ref), u25 (ref), u67 (ref)
                            if u94 and (u25.CurrentAmmo <= 0 or not u67) then
                                u94.Muzzle.Smoke.Enabled = false;
                            end;
                        end);
                    elseif u25.Obj.Name ~= "Laser Pistol" and (u25.Obj.Name ~= "Laser Rifle" and u25.Obj.Name ~= "Freeze Gun") then
                        u25.Obj.Muzzle.Smoke.Lifetime = u25.TBS;
                        u25.Obj.Muzzle.Smoke.Enabled = true;
                        task.delay(0.1, function() -- Line: 6528
                            -- upvalues: u25 (ref), u67 (ref)
                            if u25 and (u25.Obj and (u25.CurrentAmmo <= 0 or not u67)) then
                                u25.Obj.Muzzle.Smoke.Enabled = false;
                            end;
                        end);
                    end;

                    if v599 then
                        local RaycastParams_new_ret = RaycastParams.new();
                        RaycastParams_new_ret.IgnoreWater = true;
                        RaycastParams_new_ret.FilterDescendantsInstances = u192;
                        local v600;

                        if u94 then
                            v600 = u94.Muzzle.Position or Position;
                        else
                            v600 = Position;
                        end;

                        if u94 then
                            Position = u94.Muzzle.Position or Position;
                        end;

                        local v601 = u84:Fire(v600, 3.57142857 * u25.MuzzleVelocity, Vector3.new(0, -25, 0), v596 - Position, v599, RaycastParams_new_ret, u31.CanPierce);
                        v601.UserData.Type = u25.Obj.Name;
                        v601.UserData.LocalWeapon = true;

                        if u25.Obj:GetAttribute("PT") then
                            local Attribute = u25.Obj:GetAttribute("PT");
                            v601.UserData.Trail = true;
                            DeltaFramework.ReplicatedStorage.Container.RPGAttachment:Clone().Parent = v599;
                            DeltaFramework.ReplicatedStorage.Container.RPGAttachment2:Clone().Parent = v599;

                            for i = 1, 8 do
                                local v602 = DeltaFramework.ReplicatedStorage.Container.PrestigeTrail:Clone();
                                v602.Attachment0 = v599.RPGAttachment;
                                v602.Attachment1 = v599.RPGAttachment2;
                                v602.Color = ColorSequence_new(Attribute, u15:Shade(Attribute, -55));
                                v602.Enabled = GameSettings.SavedQualityLevel.Value > 4;
                                v602.Parent = v599;
                                local _ = i;
                            end;
                        end;

                        u91[v601] = { 0, v596 };
                        v599.Parent = Folder;
                    end;
                end;
            end;
        end;

        if u25.Count > 1 then
            for i = 1, u25.Count do
                if u25.TBB > 0 and (i ~= 1 and u25.CurrentAmmo <= 0) then
                    break;
                end;

                if i == 1 and u25.TBB > 0 then
                    u14:Play("Fire");
                    u14:AdjustSpeed("Fire", 1 / math.max(0.001, u25.TBB));
                end;

                local v603;

                if u25.TBB > 0 and i ~= 1 then
                    local TBB = u25.TBB;
                    local Pistol = u25.Pistol;
                    local Shotgun = u25.Shotgun;
                    task.delay(TBB * (i - 1), function() -- Line: 6589
                        -- upvalues: u25 (ref), TBB (copy), u70 (ref), Shoot (copy), Pistol (copy), Shotgun (copy), u31 (ref), u24 (ref), u193 (ref), WeaponUI (ref), DeltaFramework (ref), u58 (ref), TargetExtend (ref), l_Content (ref), u20 (ref), u94 (ref), u12 (ref), u589 (copy), i (copy), u14 (ref)
                        if not u25 then
                            return;
                        end;

                        if u25.CurrentAmmo <= 0 then
                            return;
                        end;

                        if u25.TBB ~= TBB then
                            return;
                        end;

                        if u70 then
                            return;
                        end;

                        Shoot(Pistol, Shotgun);
                        u25.CurrentAmmo = u25.CurrentAmmo - 1;
                        u31.ShootingHaptics:Play(u25);

                        if u25.CurrentAmmo <= 0 then
                            if u24 ~= "Mobile" then
                                if u193 then
                                    u31.SetWeaponText(WeaponUI.Reload.Label, "Press <b><font color=\"rgb(255,89,89)\">" .. DeltaFramework.UIS:GetStringForKeyCode(Enum.KeyCode.ButtonX) .. "</font></b> to reload");
                                    u31.SetWeaponText(WeaponUI.Reload.Label.Back, "Press <b><font color=\"rgb(100,0,0)\">" .. DeltaFramework.UIS:GetStringForKeyCode(Enum.KeyCode.ButtonX) .. "</font></b> to reload");
                                else
                                    u31.SetWeaponText(WeaponUI.Reload.Label, "Press <b><font color=\"rgb(255,89,89)\">R</font></b> to reload");
                                    u31.SetWeaponText(WeaponUI.Reload.Label.Back, "Press <b><font color=\"rgb(100,0,0)\">R</font></b> to reload");
                                end;

                                WeaponUI.Reload.Visible = u25.Ammo > 0;
                            end;

                            u58:Extend(TargetExtend);
                            local Sound = Instance.new("Sound");
                            Sound.AudioContent = l_Content.fromUri("rbxassetid://132464034");
                            Sound.PlaybackSpeed = 1 - math.sqrt((u25.Damage * 3) ^ 4) / 5000;
                            Sound.Volume = 0.75 * u20("Gun Volume");
                            Sound.RollOffMaxDistance = 50;
                            Sound.RollOffMode = Enum.RollOffMode.LinearSquare;
                            Sound.SoundGroup = DeltaFramework.SoundService.MassMute;
                            Sound.Parent = u25.Obj.Muzzle;
                            Sound:Play();
                            task.delay(2.5, function() -- Line: 6627
                                -- upvalues: Sound (copy)
                                Sound:Destroy();
                            end);

                            if u25.Obj:FindFirstChild("NoAmmo") then
                                u25.NoAmmoAnimation = u25.Obj.AnimationController:LoadAnimation(u25.Obj.NoAmmo);
                                u25.NoAmmoAnimation:Play(0.05, 1, 1 / ((u25.Count > 1 and u25.Count * u25.TBB * (u25.Obj:HasTag("StoppingPower") and 1.5 or 1) or u25.TBS * (u25.Obj:HasTag("StoppingPower") and 1.5 or 1)) / 2));

                                if u94 then
                                    u94.AnimationController:LoadAnimation(u94.NoAmmo):Play(0.05, 1, 1 / ((u25.Count > 1 and u25.Count * u25.TBB * (u25.Obj:HasTag("StoppingPower") and 1.5 or 1) or u25.TBS * (u25.Obj:HasTag("StoppingPower") and 1.5 or 1)) / 2));
                                end;
                            end;
                        end;

                        local CurrentAmmo2 = u25.CurrentAmmo;

                        if u12:GetAttribute("Dementia") and tonumber(WeaponUI.Main.Clip.Text) then
                            local v604 = tonumber(WeaponUI.Main.Clip.Text) - 1;

                            if v604 <= 1 then
                                v604 = math.random(CurrentAmmo2, CurrentAmmo2 + 3);
                            end;

                            local SetWeaponText = u31.SetWeaponText;
                            local Clip = WeaponUI.Main.Clip;
                            local math_floor_ret = math.floor(v604);
                            SetWeaponText(Clip, (tostring(math_floor_ret)));
                        else
                            local SetWeaponText = u31.SetWeaponText;
                            local Clip = WeaponUI.Main.Clip;
                            local math_floor_ret = math.floor(CurrentAmmo2);
                            SetWeaponText(Clip, (tostring(math_floor_ret)));
                        end;

                        u31.SetWeaponText(WeaponUI.Main.Clip.Back, WeaponUI.Main.Clip.Text);

                        if not u25.Shotgun then
                            SimulateShot(u25.Obj, u25.Damage, u25.TBS * (u25.Obj:HasTag("StoppingPower") and 1.5 or 1), u25.Sound, u589[#u589]);
                        end;

                        if i == u25.Count and u25.TBB > 0 then
                            u14:Stop("Fire");
                        end;
                    end);
                    v603 = i;
                else
                    Shoot(u25.Pistol, u25.Shotgun);

                    if u25.Shotgun then
                        v603 = i;
                    else
                        SimulateShot(u25.Obj, u25.Damage, u25.TBS * (u25.Obj:HasTag("StoppingPower") and 1.5 or 1), u25.Sound, u589[#u589]);
                        v603 = i;
                    end;
                end;
            end;
        else
            Shoot();
        end;

        local v605 = u25.Heat + math.rad(u25.TBS * u25.Weight);
        u25.Heat = math.min(v605, u25.Clip * u25.TBS * u25.Weight * 5);
        u272 = 0;
        local v606;

        if #u589 > 1 then
            local v607 = 0;
            local v608 = 0;
            local v609 = 0;

            for _, v in ipairs(u589) do
                v607 = v607 + v.X;
                v608 = v608 + v.Y;
                v609 = v609 + v.Z;
            end;

            v606 = Vector3_new(v607 / #u589, v608 / #u589, v609 / #u589);
        else
            v606 = u589[1];
        end;

        if u25.Shotgun or u25.Count == 1 then
            SimulateShot(u25.Obj, u25.Damage, u25.TBS * (u25.Obj:HasTag("StoppingPower") and 1.5 or 1), u25.Sound, v606);
        end;
    elseif u25.CurrentAmmo <= 0 and (u25.Pistol and not u25.Shotgun or u25.Last >= u25.TBS * (u25.Obj:HasTag("StoppingPower") and 1.5 or 1)) then
        local v610 = script.NoAmmoSound:Clone();
        v610.Volume = v610.Volume * u20("Gun Volume");
        v610.PlayOnRemove = true;
        v610.SoundGroup = DeltaFramework.SoundService.MassMute;
        v610.Parent = u25.Obj.Muzzle;
        v610:Destroy();
        u25.Last = 0;
        u14:Stop((u25.Pistol or u25.Shotgun) and "FirePistol" or "Fire");

        if not u25.UnderbarrelMode and (u25.Animation and (u25.Obj.Name == "Minigun" and not u25.Animation.IsPlaying)) then
            u25.Animation:Play(0.05, 1, 1);

            if u94 then
                u94.AnimationController:LoadAnimation(u94.Fire):Play(0.05, 1, 1);
            end;
        end;

        if u24 == "Mobile" or DeltaFramework.UIS.PreferredInput == Enum.PreferredInput.Touch then
            Reload();
        end;
    end;
end;

function HandleGunShot(u611, p612, p613, p614, p615)
    -- upvalues: u31 (copy), u521 (ref), DeltaFramework (copy), u94 (ref), u25 (ref), Player (copy), u75 (ref), u65 (copy), GameSettings (copy), ColorSequence_new (copy), Color3_fromRGB (copy), u12 (ref), l_Content (copy), u20 (copy), u192 (ref), u84 (copy), u15 (copy), Folder (copy)
    if not p613 then
        pcall(function() -- Line: 6733
            -- upvalues: u611 (copy)
            u611:SetAttribute("LH", nil);
        end);

        return;
    end;

    if not p615 then
        if type(u611) == "table" then
            p615 = u611.Muzzle;
        else
            p615 = u611:FindFirstChild("Muzzle");
        end;
    end;

    local v616;

    if p615 then
        v616 = p615.Position;
    else
        v616 = nil;
    end;

    if p615 and (u31.SpecialScreenPosition and (vector.magnitude(p612 - u31.SpecialScreenPosition) <= 128 and (u521 and (typeof(u611) == "Instance" and (not u611:HasTag("SS") and u521:FindFirstChild("Dot")))))) then
        DeltaFramework.CS:AddTag(u611, "SS");
        local u617 = u521.Dot:Clone();
        u31.CRMapProjection.Track(u617, u521:FindFirstChild("BG"), v616);

        if u611.Parent then
            local v618 = (u611 == u94 or u25 and u611 == u25.Obj) and Player or DeltaFramework.Players:GetPlayerFromCharacter(u611.Parent);

            if v618 and v618.Team then
                u617.ImageColor3 = v618.Team.TeamColor.Color;
            end;
        end;

        DeltaFramework.TweenService:Create(u617, TweenInfo.new(1), {
            ImageTransparency = 1
        }):Play();
        task.delay(1, function() -- Line: 6766
            -- upvalues: u617 (copy)
            u617:Destroy();
        end);
        task.delay(0.25, function() -- Line: 6770
            -- upvalues: u611 (copy)
            pcall(function() -- Line: 6771
                -- upvalues: u611 (ref)
                u611:RemoveTag("SS");
            end);
        end);
    end;

    if p615 and (u611.Parent and u75[u611.Parent.Name]) then
        SimulateShot(u611, u65[u611.Name].Damage, u65[u611.Name].TBS, u65[u611.Name].Sound, p613, p612, true);

        return;
    end;

    if vector.magnitude(p612 - p613) <= 2500 then
        local Parent = u611.Parent;
        local v619;

        if Parent then
            v619 = not (u75[Parent.Name] and Parent);
        else
            v619 = not Parent;
        end;

        if v619 then
            if vector.magnitude(p612 - p613) <= 64 then
                if u611.FindFirstChild and (u611:FindFirstChild("Fire") and GameSettings.SavedQualityLevel.Value > 1) then
                    pcall(function() -- Line: 6790
                        -- upvalues: u611 (copy), u65 (ref), u25 (ref), DeltaFramework (ref)
                        u611.AnimationController:LoadAnimation(u611.Fire):Play(0.05, 1, u611.Name == "Minigun" and 1 or 1 / (u65[u611.Name].Count > 1 and u65[u611.Name].Count * u65[u611.Name].TBB * (u25.Obj:HasTag("StoppingPower") and 1.5 or 1) or u65[u611.Name].TBS * (DeltaFramework.CS:HasTag(u611, "StoppingPower") and 1.5 or 1)));
                    end);
                end;

                if u611.FindFirstChild and (u611:FindFirstChild("NoAmmo") and u611.CurrentAmmo.Value <= 0) then
                    pcall(function() -- Line: 6797
                        -- upvalues: u611 (copy), u65 (ref), u25 (ref), DeltaFramework (ref)
                        local u620 = u611.AnimationController:LoadAnimation(u611.NoAmmo);
                        u620:Play(0.05, 1, u611.Name == "Minigun" and 1 or 1 / (u65[u611.Name].Count > 1 and u65[u611.Name].Count * u65[u611.Name].TBB * (u25.Obj:HasTag("StoppingPower") and 1.5 or 1) or u65[u611.Name].TBS * (DeltaFramework.CS:HasTag(u611, "StoppingPower") and 1.5 or 1)));
                        local u621 = nil;
                        local u622 = nil;
                        u621 = u611.AncestryChanged:Connect(function() -- Line: 6805
                            -- upvalues: u611 (ref), u620 (copy), u622 (ref), u621 (ref)
                            if u611.Parent then
                                if u611.Parent.ClassName == "Model" and (u611:FindFirstChild("CurrentAmmo") and u611.CurrentAmmo.Value > 0) then
                                    pcall(function() -- Line: 6812
                                        -- upvalues: u620 (ref)
                                        u620:Stop();
                                    end);
                                    u622:Disconnect();
                                    u621:Disconnect();
                                end;

                                return;
                            end;

                            pcall(function() -- Line: 6807
                                -- upvalues: u620 (ref)
                                u620:Stop();
                            end);
                            u622:Disconnect();
                            u621:Disconnect();
                        end);
                        u622 = u611.CurrentAmmo.Changed:Connect(function(p623) -- Line: 6819
                            -- upvalues: u620 (copy), u621 (ref), u622 (ref)
                            if p623 ~= "Value" and not tonumber(p623) then
                                return;
                            end;

                            pcall(function() -- Line: 6822
                                -- upvalues: u620 (ref)
                                u620:Stop();
                            end);
                            u621:Disconnect();
                            u622:Disconnect();
                        end);
                    end);
                end;
            end;

            if p615 and (script and script:FindFirstChild("Bullet")) then
                local v624 = script.Bullet:Clone();
                v624.Name = u611.Name;
                local v625 = GameSettings.SavedQualityLevel.Value or 1;
                v624.Trail.Enabled = v625 > 4;
                v624.Trail.Color = ColorSequence_new(p615.Color, Color3_fromRGB(math.min(255, p615.Color.R * 255 + 75), math.min(255, p615.Color.G * 255 + 75), (math.min(255, p615.Color.B * 255 + 75))));

                if not shared.InMenu and (u12 and u12:FindFirstChild("HumanoidRootPart")) then
                    local v626 = p613 - v616;
                    local v627 = v626:Dot(v626);
                    local v628;

                    if v627 > 0 then
                        local v629 = (p612 - v616):Dot(v626) / v627;
                        v628 = math.clamp(v629, 0, 1) or 0;
                    else
                        v628 = 0;
                    end;

                    if vector.magnitude(p612 - (v616 + v626 * v628)) <= 10 then
                        local v630 = { "rbxassetid://4609575518", "rbxassetid://4609594579", "rbxassetid://4609594906", "rbxassetid://4609595164" };
                        local Sound = Instance.new("Sound");
                        Sound.AudioContent = l_Content.fromUri(v630[math.random(1, #v630)]);
                        Sound.RollOffMaxDistance = 50;
                        Sound.RollOffMode = Enum.RollOffMode.LinearSquare;
                        Sound.Volume = u20("Gunshot Whizz Volume");
                        Sound.SoundGroup = DeltaFramework.SoundService.MassMute;
                        Sound.PlayOnRemove = true;
                        Sound.Parent = u12.HumanoidRootPart;
                        Sound:Destroy();
                    end;
                end;

                local RaycastParams_new_ret = RaycastParams.new();

                if Parent and Parent.Name == "Combat AI" then
                    local v631 = { Parent };

                    for _, v in ipairs(u192) do
                        table.insert(v631, v);
                    end;

                    RaycastParams_new_ret.FilterDescendantsInstances = v631;
                else
                    RaycastParams_new_ret.FilterDescendantsInstances = u192;
                end;

                local v632 = u84:Fire(v616, 3.57142857 * u65[u611.Name].MuzzleVelocity, Vector3.new(0, -25, 0), p613 - v616, v624, RaycastParams_new_ret, u31.CanPierce);
                v632.UserData.Type = u611.Name;

                if type(u611) ~= "table" and v625 > 4 then
                    local Attribute = u611:GetAttribute("PT");

                    if Attribute then
                        v632.UserData.Trail = true;
                        DeltaFramework.ReplicatedStorage.Container.RPGAttachment:Clone().Parent = v624;
                        DeltaFramework.ReplicatedStorage.Container.RPGAttachment2:Clone().Parent = v624;

                        for i = 1, 8 do
                            local v633 = DeltaFramework.ReplicatedStorage.Container.PrestigeTrail:Clone();
                            v633.Attachment0 = v624.RPGAttachment;
                            v633.Attachment1 = v624.RPGAttachment2;
                            v633.Color = ColorSequence_new(Attribute, u15:Shade(Attribute, -55));
                            v633.Enabled = true;
                            v633.Parent = v624;
                            local _ = i;
                        end;
                    end;
                end;

                v624.Parent = Folder;
                SimulateShot(u611, u65[u611.Name].Damage, u65[u611.Name].TBS * (u611.FindFirstChild and u611:HasTag("StoppingPower") and 1.5 or 1), u65[u611.Name].Sound, p613, p612, p614);
            end;
        end;
    end;
end;

GunRemote.OnClientEvent:Connect(function(p634, p635, p636, p637, p638, p639) -- Line: 6913
    -- upvalues: u12 (ref), u21 (copy), u31 (copy), u25 (ref), u65 (copy), Vector3_new (copy), Player (copy)
    if p636 == "UnderbarrelImpact" then
        if u12 and (p639 == u12 and (u12:FindFirstChild("HumanoidRootPart") and (p637 and p637.Parent))) then
            HandleBulletFeedback({
                UserData = {
                    Type = "Underbarrel Shotgun",
                    ServerShot = true
                }
            }, {
                Instance = p637,
                Position = p635,
                Normal = p638
            }, u21(p637));
        end;

        return;
    end;

    if p636 == "UnderbarrelCooldown" then
        if u31.Underbarrel.LastShotRequest and (u25 and (u25.Obj == p634 and (u25.UnderbarrelMode and (type(p635) == "number" and p635 == p635)))) then
            local Underbarrel = u31.Underbarrel;
            local v640 = u31.Underbarrel.NextShotRequest or 0;
            local v641 = os.clock() + math.clamp(p635, 0, u65["Underbarrel Shotgun"].TBS * 1.5) + 0.025;
            Underbarrel.NextShotRequest = math.max(v640, v641);
        end;

        return;
    end;

    if p636 == true then
        local v642;

        if p634 then
            v642 = p634.Parent == u12;
        else
            v642 = p634;
        end;

        RenderUnderbarrelShot(p634, p637, p638, v642);

        return;
    end;

    local CameraSubject = workspace.CurrentCamera.CameraSubject;
    local v643 = CameraSubject and (CameraSubject:IsA("BasePart") and CameraSubject.Position) or u31.Root and u31.Root.Position or u12 and u12:FindFirstChild("HumanoidRootPart") and u12.HumanoidRootPart.Position;

    if not v643 then
        return;
    end;

    local v644 = Vector3_new(p635.X, p635.Y, p635.Z);

    if not p634 then
        return;
    end;

    local v645;

    if p634.FindFirstChild then
        v645 = p634:FindFirstChild("Muzzle");

        if not v645 then
            return;
        end;
    else
        v645 = p634.Muzzle;

        if not v645 then
            return;
        end;
    end;

    local Team = Player.Team;

    if Team then
        if Player.Team.Name == "Security Department" and Player:GetAttribute("WithinTutorial") == "Security Department" or Player.Team.Name == "Scientific Department" and Player:GetAttribute("WithinTutorial") == "Scientific Department" then
            Team = Player.Character and Player.Character:HasTag("TutorialImmunity");
        else
            Team = false;
        end;
    end;

    if Team then
        return;
    end;

    if not v644 then
        HandleGunShot(p634, v643, v644, nil, v645);

        return;
    end;

    local v646;

    if u65[p634.Name] and (p634.FindFirstChild and not u65[p634.Name].Pistol) then
        v646 = p634:FindFirstChild("CurrentAmmo");

        if v646 then
            v646 = v646.Value;
        end;
    else
        v646 = nil;
    end;

    if v646 then
        local v647;

        if p634.GetAttribute then
            v647 = p634:GetAttribute("LH");
        else
            v647 = nil;
        end;

        if not v647 then
            HandleGunShot(p634, v643, v644, nil, v645);

            return;
        end;

        local v648 = p634.Name == "Minigun";
        local Parent = p634.Parent;

        if Parent then
            Parent = Parent:FindFirstChildOfClass("Humanoid");
        end;

        for i = v646 + 1, 0, -1 do
            local l_HandleGunShot = HandleGunShot;
            local v649 = p634:GetAttribute("LP") or v644;
            local v650;

            if v648 then
                v650 = i % 3 ~= 0;
            else
                v650 = v648;
            end;

            l_HandleGunShot(p634, v643, v649, v650, v645);
            task.wait(u65[p634.Name].TBS);

            if p634:GetAttribute("LH") ~= v647 or Parent and Parent.Health <= 0 then
                return;
            end;

            local _ = i;
        end;

        return;
    end;

    HandleGunShot(p634, v643, v644, nil, v645);
end);
local u651 = nil;
local u652 = nil;
local u653 = nil;
local u654 = 0;
local u655 = 0;
local u656 = 0;
local u657 = 1;
local u658 = nil;
task.spawn(function() -- Line: 7042
    -- upvalues: DeltaFramework (copy)
    for i = 1, 3 do
        if pcall(function() -- Line: 7044
            -- upvalues: DeltaFramework (ref)
            DeltaFramework.CAS:UnbindAction("EnableKeyboardUINavigation");
        end) then
            break;
        end;

        local _ = i;
    end;
end);
local u659 = nil;
local u660 = nil;

function u31.SetPropButtons(p661, p662) -- Line: 7054
    -- upvalues: MobileButtons (copy), u31 (copy)
    if not p662 then
        MobileButtons.SCP3008XButton.Visible = p661;
        MobileButtons.SCP3008YButton.Visible = p661;
        MobileButtons.SCP3008ZButton.Visible = p661;
    end;

    MobileButtons.SCP3008XButton.Position = u31.MobileButtonScaling.Position(p661 and 0.65 or 2.65, -105, 0.1, -175);
    MobileButtons.SCP3008YButton.Position = u31.MobileButtonScaling.Position(p661 and 0.65 or 1.65, -105, 0.1, -125);
    MobileButtons.SCP3008ZButton.Position = u31.MobileButtonScaling.Position(p661 and 0.65 or 1.65, -105, 0.1, -75);
end;

function u31.Release3008(p663) -- Line: 7066
    -- upvalues: u660 (ref), u653 (ref), u654 (ref), u655 (ref), u656 (ref), u657 (ref), u31 (copy), DeltaFramework (copy), Mode (copy), l_Content (copy)
    local v664 = u660;
    local v665 = u653;

    if not (v664 and v665) then
        return;
    end;

    u660 = nil;
    u653 = nil;
    u654 = 0;
    u655 = 0;
    u656 = 0;
    u657 = 1;

    for i, v in v664.Parts do
        if i == v665 or i:IsDescendantOf(v665) then
            i.CanCollide = v[1];
            i.Transparency = v[2];
        end;
    end;

    u31.SetPropButtons(false, v664.Touch);

    if not v664.Touch then
        DeltaFramework.ReplicatedStorage.Bindables.Interacting3008:Fire(false);
    end;

    if Mode.Value ~= "SCP-3008" then
        return;
    end;

    local Primary = v664.Primary;

    if p663 or Primary ~= v665 and v665.PrimaryPart ~= Primary then
        DeltaFramework.ReplicatedStorage.Remotes.ChangeAttachment:FireServer(v665, false);

        return;
    end;

    local Sound = Instance.new("Sound");
    Sound.AudioContent = l_Content.fromUri("rbxassetid://9117052717");
    Sound.RollOffMaxDistance = 150;
    Sound.RollOffMode = Enum.RollOffMode.LinearSquare;
    Sound.Volume = 1;
    Sound.SoundGroup = DeltaFramework.SoundService.MassMute;
    Sound.PlayOnRemove = true;
    Sound.Parent = Primary;
    Sound:Destroy();
    DeltaFramework.ReplicatedStorage.Remotes.ChangeAttachment:FireServer(v665, Primary == v665 and v665.CFrame or v665:GetPivot());
end;

function u31.MoveProp3008(p666, u667) -- Line: 7114
    -- upvalues: u660 (ref), u12 (ref), Mode (copy), u31 (copy), Folder (copy), u15 (copy), CFrame_Angles (copy), u654 (ref), u655 (ref), u656 (ref), CFrame_new (copy), Player (copy)
    if u660 ~= p666 then
        return;
    end;

    local Primary = p666.Primary;
    local v668 = u667:IsA("Model");
    local v669 = v668 and Primary:IsA("Part") and Primary.Shape == Enum.PartType.Cylinder;
    local Height = p666.Height;
    local Offset = p666.Offset;

    for _, v in v668 and (u667:GetDescendants() or { u667 }) or { u667 } do
        if v:IsA("BasePart") then
            p666.Parts[v] = { v.CanCollide, v.Transparency };
            v.CanCollide = false;
            v.Transparency = 0.5;
        end;
    end;

    while u660 == p666 do
        local v670 = u12 and u12:FindFirstChild("HumanoidRootPart");
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if not (v670 and (u12 == p666.Character and (Mode.Value == "SCP-3008" and (not v668 or u667.PrimaryPart == Primary)))) then
            u31.Release3008(true);

            return;
        end;

        if u667.Parent ~= Folder and not pcall(function() -- Line: 7142
            -- upvalues: u667 (copy), Folder (ref)
            u667.Parent = Folder;
        end) then
            u31.Release3008(true);

            return;
        end;

        if workspace_CurrentCamera then
            local _, v671 = u15:MouseXY(workspace_CurrentCamera);
            local CFrame2 = v670.CFrame;
            local v672 = CFrame_Angles(math.rad(u654), math.rad(u655), (math.rad(u656)));
            local v673;

            if v671 > 0.5 then
                local v674 = u15:CastRay((CFrame2 * CFrame_new(0, 5, -7.5)).Position, CFrame2.UpVector * -10, false, {
                    Player.Character,
                    u667,
                    workspace.Lights,
                    workspace.SCPs,
                    table.unpack(u15:Characters())
                });
                local v675 = Height / 2 + (v674 and (v674.Position.Y - CFrame2.Position.Y or -3.5) or -3.5);

                if v674 and (v669 and not p666.Touch) then
                    v673 = CFrame2 * CFrame_new(v675, 0, -7.5);
                else
                    v673 = CFrame2 * CFrame_new(0, v675, -7.5);
                end;

                if v674 and v669 then
                    v672 = v672 * CFrame_Angles(0, 0, -1.5707963267948966);
                end;
            else
                local v676 = workspace_CurrentCamera.ViewportSize / 2;
                local v677 = workspace_CurrentCamera:ViewportPointToRay(v676.X, v676.Y, 0);
                local v678 = v677.Direction * 7.5;
                local v679;

                if v668 and not p666.Touch then
                    v679 = { Player.Character, u667, table.unpack(u15:Characters()) };
                else
                    v679 = {
                        Player.Character,
                        u667,
                        workspace.Lights,
                        workspace.SCPs,
                        table.unpack(u15:Characters())
                    };
                end;

                local v680 = u15:CastRay(v677.Origin, v678, false, v679);
                v673 = CFrame2 + ((v680 and v680.Position or v677.Origin + v678) - CFrame2.Position);

                if v669 then
                    v672 = v672 * CFrame_Angles(0, 0, -1.5707963267948966);
                end;
            end;

            u667:PivotTo(v673 * v672 * Offset);
        end;

        task.wait();
    end;
end;

function u31.Interact3008(p681) -- Line: 7200
    -- upvalues: u653 (ref), u31 (copy), DeltaFramework (copy), u12 (ref), u660 (ref)
    if u653 then
        u31.Release3008(false);

        return;
    end;

    local Target = DeltaFramework.Mouse.Target;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not (u12 and (Target and (Target.Parent and workspace_CurrentCamera))) then
        return;
    end;

    if not (Target:HasTag("Prop") or Target.Parent:HasTag("Prop")) then
        return;
    end;

    local v682;

    if Target.ClassName == "UnionOperation" and vector.magnitude(workspace_CurrentCamera.CFrame.Position - Target.Position) <= 8 then
        v682 = Target;
    else
        if not (Target.Parent:IsA("Model") and (Target.Parent.PrimaryPart and vector.magnitude(workspace_CurrentCamera.CFrame.Position - Target.Parent.PrimaryPart.Position) <= 8)) then
            return;
        end;

        v682 = Target.Parent;
        Target = v682.PrimaryPart;
    end;

    local v683 = {
        Character = u12,
        Touch = p681,
        Primary = Target,
        Height = Target.Size.Y,
        Offset = CFrame.identity,
        Parts = {}
    };

    if v682 ~= Target then
        local BoundingBox, v684 = v682:GetBoundingBox();
        v683.Offset = BoundingBox:ToObjectSpace(v682:GetPivot());
        v683.Height = Target:IsA("Part") and Target.Shape == Enum.PartType.Cylinder and v684.X or v684.Y;
    end;

    u653 = v682;
    u660 = v683;
    DeltaFramework.ReplicatedStorage.Remotes.ChangeAttachment:FireServer(v682);
    u31.SetPropButtons(true, p681);
    task.delay(0.1, u31.MoveProp3008, v683, v682);
end;

local u685 = DeltaFramework:Get("Networking"):Retrieve("Remotes/UpdateReplication");

function u31.BindFlashlightViewmodel(u686, u687) -- Line: 7253
    -- upvalues: u94 (ref), Player (copy)
    local u688;

    if u687 then
        u688 = u687:FindFirstChild("Meshes/GunFlashlight_Cylinder.019");
    else
        u688 = u687;
    end;

    local u689;

    if u686 then
        u689 = u686:FindFirstChild("Meshes/GunFlashlight_Cylinder.019");
    else
        u689 = u686;
    end;

    local u690;

    if u688 then
        u690 = u688:FindFirstChild("Flashlight");
    else
        u690 = u688;
    end;

    local u691;

    if u689 then
        u691 = u689:FindFirstChild("Flashlight");
    else
        u691 = u689;
    end;

    if u690 and (u690:IsA("Light") and (u691 and u691:IsA("Light"))) then
        local u692 = {};
        local u693 = false;
        local u694 = false;

        local function Disconnect() -- Line: 7265
            -- upvalues: u693 (ref), u692 (copy), u691 (copy), u690 (copy)
            if u693 then
                return;
            end;

            u693 = true;

            for _, v in ipairs(u692) do
                v:Disconnect();
            end;

            if u691.Parent then
                u691.Enabled = false;
            end;

            if u690.Parent then
                u690.Enabled = u690:GetAttribute("Enabled") == true;
            end;
        end;

        local function v695() -- Line: 7275
            -- upvalues: u693 (ref), u694 (ref), u94 (ref), u686 (copy), u687 (copy), Player (ref), u688 (copy), u689 (copy), u690 (copy), u691 (copy), Disconnect (copy)
            if u693 or u694 then
                return;
            end;

            if u94 ~= u686 or (u687.Parent ~= Player.Character or (u688.Parent ~= u687 or (u689.Parent ~= u686 or (u690.Parent ~= u688 or u691.Parent ~= u689)))) then
                Disconnect();

                return;
            end;

            u694 = true;
            u691.Enabled = u690:GetAttribute("Enabled") == true;
            u690.Enabled = false;
            u694 = false;
        end;

        local AttributeChangedSignal = u690:GetAttributeChangedSignal("Enabled");
        table.insert(u692, AttributeChangedSignal:Connect(v695));
        local PropertyChangedSignal = u690:GetPropertyChangedSignal("Enabled");
        table.insert(u692, PropertyChangedSignal:Connect(v695));
        table.insert(u692, u690.Destroying:Connect(Disconnect));
        table.insert(u692, u690.AncestryChanged:Connect(v695));
        table.insert(u692, u687.AncestryChanged:Connect(v695));
        table.insert(u692, u686.Destroying:Connect(Disconnect));
        v695();

        return Disconnect;
    end;
end;

function ToggleFlashlight()
    -- upvalues: u659 (ref), Player (copy), u685 (copy)
    if u659 then
        return;
    end;

    if not (Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")) then
        return;
    end;

    if not Player.Character:FindFirstChildOfClass("Humanoid") or Player.Character.Humanoid.Health <= 0 then
        return;
    end;

    local MountedFlashlight = Player.Character:FindFirstChild("MountedFlashlight");

    if MountedFlashlight and MountedFlashlight:IsA("ObjectValue") then
        MountedFlashlight = MountedFlashlight.Value;
    end;

    if MountedFlashlight then
        MountedFlashlight = MountedFlashlight:FindFirstChild("Light");
    end;

    local v696 = Player.Character:FindFirstChildWhichIsA("Tool");

    if v696 then
        v696 = v696:FindFirstChild("Meshes/GunFlashlight_Cylinder.019");
    end;

    if not (MountedFlashlight or v696) then
        return;
    end;

    u659 = true;
    u685:FireServer("fl");
    task.wait(0.25);
    u659 = nil;
end;

function ToggleLaser()
    -- upvalues: u659 (ref), Player (copy), u94 (ref), u685 (copy)
    if u659 then
        return;
    end;

    if not (Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")) then
        return;
    end;

    if not Player.Character:FindFirstChildOfClass("Humanoid") or Player.Character.Humanoid.Health <= 0 then
        return;
    end;

    local v697 = u94 or Player.Character:FindFirstChildWhichIsA("Tool");

    if not (v697 and (v697:FindFirstChild("LaserCast") and (v697:FindFirstChild("Laser") and v697.Laser.Transparency == 0))) then
        return;
    end;

    u659 = true;
    u685:FireServer("lr");
    task.wait(0.25);
    u659 = nil;
end;

local u698 = nil;
local u699 = nil;
local u700 = nil;

function u31.IsInThumbstickArea(p701) -- Line: 7350
    -- upvalues: DeltaFramework (copy)
    local TouchGui = DeltaFramework.PlayerGui:FindFirstChild("TouchGui");
    local v702;

    if TouchGui then
        v702 = TouchGui:FindFirstChild("TouchControlFrame");
    else
        v702 = TouchGui;
    end;

    if not (TouchGui and (TouchGui.Enabled and (v702 and v702.Visible))) then
        return false;
    end;

    for _, v in { "DynamicThumbstickFrame", "ClassicThumbstickFrame", "ThumbstickFrame" } do
        local v703 = v702:FindFirstChild(v);

        if v703 and v703.Visible then
            local AbsolutePosition = v703.AbsolutePosition;
            local v704 = AbsolutePosition + v703.AbsoluteSize;

            if p701.X >= AbsolutePosition.X and (p701.Y >= AbsolutePosition.Y and (p701.X <= v704.X and p701.Y <= v704.Y)) then
                return true;
            end;
        end;
    end;

    return false;
end;

function u31.ClaimThumbstickInput(p705) -- Line: 7372
    -- upvalues: u31 (copy)
    if not u31.IsInThumbstickArea(p705.Position) then
        return false;
    end;

    u31.ThumbstickInputs = u31.ThumbstickInputs or {};
    u31.ThumbstickInputs[p705] = true;
    u31.DynamicThumbstickInput = u31.DynamicThumbstickInput or p705;

    return true;
end;

function u31.HandleInputBegan(p706, p707) -- Line: 7382
    -- upvalues: u402 (ref), DeltaFramework (copy), u31 (copy), u700 (ref), u699 (ref), u25 (ref), Player (copy), u14 (copy), u698 (ref), u401 (ref), u12 (ref), Mode (copy), u67 (ref), u191 (ref), u26 (ref), u70 (ref), u69 (ref), u190 (ref), u653 (ref), u20 (copy), u68 (ref), u27 (ref), u58 (copy), u655 (ref), u81 (ref), MobileButtons (copy), Color3_fromRGB (copy), Color3_new (copy), u23 (copy), u24 (ref), WeaponUI (copy), u193 (ref), shared_Camera (copy), Vector3_new (copy), u654 (ref), u656 (ref), workspace_GetAttribute (copy), u72 (ref), u93 (ref), u94 (ref), u95 (ref), u82 (ref), u13 (ref), u651 (ref), u652 (ref), PurchasePrompt (copy), u658 (ref)
    if u402 and (DeltaFramework.UIS:GetFocusedTextBox() and p706.UserInputType == Enum.UserInputType.Keyboard) then
        if p706.KeyCode == Enum.KeyCode.Left or p706.KeyCode == Enum.KeyCode.Right then
            u31.ResetArrowInput();
        end;

        return;
    end;

    if shared.OwnsVentGamepadInput and shared.OwnsVentGamepadInput(p706) then
        return;
    end;

    if shared.PlatformModalActive then
        return;
    end;

    if u31.Underbarrel.Button.Visible and (p706.UserInputType == Enum.UserInputType.MouseButton1 or p706.UserInputType == Enum.UserInputType.Touch) then
        for _, v in ipairs(DeltaFramework.PlayerGui:GetGuiObjectsAtPosition(p706.Position.X, p706.Position.Y)) do
            if v == u31.Underbarrel.Button or v:IsDescendantOf(u31.Underbarrel.Button) then
                return;
            end;
        end;
    end;

    if p706.UserInputType == Enum.UserInputType.Touch then
        if shared.FreeCam then
            return;
        end;

        if p707 and (u31.MobileControls and u31.MobileControls.Owns(p706)) then
            p707 = false;
        end;

        if p707 and u700 then
            p707 = nil;
        end;

        local v708 = u699 and true or p707;

        if u31.ClaimThumbstickInput(p706) then
            return;
        end;

        local v709 = nil;
        local Position = p706.Position;
        local TouchGui = DeltaFramework.PlayerGui:FindFirstChild("TouchGui");

        if TouchGui and TouchGui.Enabled then
            local v710;

            if TouchGui then
                v710 = TouchGui:FindFirstChild("TouchControlFrame");
            else
                v710 = TouchGui;
            end;

            if v710 then
                v710 = v710:FindFirstChild("JumpButton");
            end;

            local v711 = v710 and v710.Visible and v710.Interactable;
            local v712;

            if v710 then
                v712 = v710.Parent;
            else
                v712 = v710;
            end;

            while v711 and (v712 and v712 ~= TouchGui) do
                if v712:IsA("GuiObject") and not v712.Visible then
                    v711 = false;
                end;

                v712 = v712.Parent;
            end;

            if v711 then
                local Vector2_new_ret = Vector2.new(v710.AbsoluteSize.X + 10, v710.AbsoluteSize.Y + 10);
                local Vector2_new_ret2 = Vector2.new(v710.AbsolutePosition.X - 5, v710.AbsolutePosition.Y - 5);
                local v713 = Vector2_new_ret2 + Vector2_new_ret;

                if Position.X >= Vector2_new_ret2.X and (Position.Y >= Vector2_new_ret2.Y and Position.X <= v713.X) then
                    v709 = Position.Y <= v713.Y;
                else
                    v709 = false;
                end;
            end;
        end;

        if v709 then
            u31.JumpButtonInput = p706;

            return;
        end;

        if not u31.MobileInputs then
            u31.MobileInputs = {};
        end;

        local v714 = u31.MobileInputs[p706];
        u31.MobileInputs[p706] = v714 or not v708;

        if not v708 then
            if not v714 then
                u31.PanInputCount = math.max(0, (u31.PanInputCount or 0) + 1);
            end;

            if not (u25 and u25.Obj or (shared.InMenu or not workspace:HasTag("addonevent2"))) then
                local Position2 = DeltaFramework.Mouse.Hit.Position;

                if type(Position2) == "vector" then
                    DeltaFramework.ReplicatedStorage.Remotes.Interact:FireServer(Position2, true);
                end;
            end;
        end;

        if Player.Character then
            if not (u25 and u25.Obj or (shared.InMenu or not workspace:HasTag("addonevent1"))) then
                local v715 = Player.Character:FindFirstChildOfClass("Tool");

                if v715 and v715:GetAttribute("Ready") ~= false then
                    local Position2 = DeltaFramework.Mouse.Hit.Position;

                    if type(Position2) == "vector" then
                        DeltaFramework.ReplicatedStorage.Remotes.Interact:FireServer(Position2);
                    end;
                end;
            end;

            if DeltaFramework.CS:HasTag(Player.Character, "076") then
                local v716 = Player.Character:GetAttribute("LastAttack") or 0;
                local os_time_ret = os.time();
                local v717 = os_time_ret - v716;

                if v717 > 1 and not Player.Character:GetAttribute("Attacking") then
                    Player.Character:SetAttribute("LastAttack", os_time_ret);

                    if v717 > 3 or u31.AbleCombo == 3 then
                        u31.AbleCombo = 1;
                    else
                        local v718 = u31;
                        v718.AbleCombo = v718.AbleCombo + 1;
                    end;

                    u14:Play("SCP076Slash" .. u31.AbleCombo);
                    DeltaFramework.ReplicatedStorage.Remotes.Abilities:FireServer("SCP-076 Slash");
                end;
            end;
        end;

        return;
    end;

    if not (p706.UserInputType ~= Enum.UserInputType.MouseButton1 and p706.KeyCode ~= Enum.KeyCode.ButtonX or shared.InMenu) then
        if not (p707 or u25 and u25.Obj) and workspace:HasTag("addonevent2") then
            local Position = DeltaFramework.Mouse.Hit.Position;

            if type(Position) == "vector" then
                DeltaFramework.ReplicatedStorage.Remotes.Interact:FireServer(Position, true);
            end;
        end;

        if Player.Character and not (u25 and u25.Obj) and workspace:HasTag("addonevent1") then
            local v719 = Player.Character:FindFirstChildOfClass("Tool");

            if v719 and v719:GetAttribute("Ready") ~= false then
                local Position = DeltaFramework.Mouse.Hit.Position;

                if type(Position) == "vector" then
                    DeltaFramework.ReplicatedStorage.Remotes.Interact:FireServer(Position);
                end;
            end;
        end;
    end;

    if not (not p707 or (u25 or shared.BackpackLocked) and (p706.UserInputType == Enum.UserInputType.MouseButton2 or (p706.KeyCode == Enum.KeyCode.ButtonL2 or (p706.KeyCode == Enum.KeyCode.ButtonR2 or p706.KeyCode == Enum.KeyCode.ButtonX))) or (p706.UserInputType == Enum.UserInputType.MouseButton1 or (p706.KeyCode == Enum.KeyCode.ButtonL3 or (p706.KeyCode == Enum.KeyCode.ButtonR3 or (p706.KeyCode == Enum.KeyCode.ButtonB or p706.UserInputType == Enum.UserInputType.MouseButton2 and (shared.HoveringPrompt or (u31.HoveringInteractionUI or (u698 or not (shared.InMenu or (DeltaFramework.UIS:GetFocusedTextBox() or (game:GetService("GuiService").MenuIsOpen or not (DeltaFramework.PlayerGui.InteractionUI.Front.Interactable and (workspace:FindFirstChild("InteractionBeam") and workspace.InteractionBeam.Enabled))))))))))))) then
        if p706.KeyCode == Enum.KeyCode.Left or p706.KeyCode == Enum.KeyCode.Right then
            u31.ResetArrowInput();
        end;

        if p706.KeyCode ~= Enum.KeyCode.E or not DeltaFramework.PlayerGui.Utility.CameraExit.Visible then
            return;
        end;
    end;

    if not (p707 or (u401 or (shared.ARDeviceSystem.System.InUse or not (u31.Underbarrel.Available() and (p706.KeyCode == Enum.KeyCode.B or p706.KeyCode == Enum.KeyCode.DPadRight and DeltaFramework.UIS:IsGamepadButtonDown(p706.UserInputType, Enum.KeyCode.ButtonL2)))))) then
        u31.Underbarrel.Toggle();

        return;
    end;

    if u401 or shared.ARDeviceSystem.System.InUse then
        if p706.KeyCode == Enum.KeyCode.ButtonY then
            if shared.ARDeviceSystem.System.InUse then
                shared.ARDeviceSystem.Exit();

                return;
            end;

            ExitCameras();

            return;
        end;

        if not shared.ARDeviceSystem.System.InCamera then
            if p706.KeyCode == Enum.KeyCode.DPadLeft then
                SwitchCamera("Left");

                return;
            end;

            if p706.KeyCode == Enum.KeyCode.DPadRight then
                SwitchCamera("Right");

                return;
            end;
        end;
    end;

    local v720;

    if u12 then
        v720 = u12:FindFirstChildOfClass("Humanoid");
    else
        v720 = nil;
    end;

    if not ((not (p707 and (p706.UserInputType == Enum.UserInputType.MouseButton1 or p706.KeyCode == Enum.KeyCode.ButtonR2)) or (u25 or u12 and (v720 and v720.SeatPart) or Mode.Value == "Infection" and (Player.Team and Player.Team.Name == "Red"))) and (Mode.Value ~= "SCP-3008" or p706.UserInputType ~= Enum.UserInputType.MouseButton1 and p706.KeyCode ~= Enum.KeyCode.ButtonR2 or (u25 or u12 and u12:FindFirstChildOfClass("Tool")))) then
        if Mode.Value == "SCP-3008" then
            u31.Interact3008(false);
        end;

        return;
    end;

    if p706.UserInputType == Enum.UserInputType.MouseButton1 or (p706.KeyCode == Enum.KeyCode.ButtonR2 or (p706.KeyCode == Enum.KeyCode.ButtonX or p706.UserInputType == Enum.UserInputType.Touch)) then
        local v721 = Player.Character and Player.Character:FindFirstChildOfClass("Tool");

        if v721 and v721:HasTag("Ability") then
            return v721:Activate();
        end;

        if Player.Character and DeltaFramework.CS:HasTag(Player.Character, "076") then
            local v722 = Player.Character:GetAttribute("LastAttack") or 0;
            local os_time_ret = os.time();
            local v723 = os_time_ret - v722;

            if v723 > 1 and not Player.Character:GetAttribute("Attacking") then
                Player.Character:SetAttribute("LastAttack", os_time_ret);

                if v723 > 3 or u31.AbleCombo == 3 then
                    u31.AbleCombo = 1;
                else
                    local v724 = u31;
                    v724.AbleCombo = v724.AbleCombo + 1;
                end;

                u14:Play("SCP076Slash" .. u31.AbleCombo);
                DeltaFramework.ReplicatedStorage.Remotes.Abilities:FireServer("SCP-076 Slash");
            end;

            return;
        end;
    end;

    if (p706.UserInputType == Enum.UserInputType.MouseButton1 or p706.KeyCode == Enum.KeyCode.ButtonR2) and (u12 and (v720 and (v720.SeatPart and (v720.SeatPart.Name == "GunnerSeat" or v720.SeatPart.Parent and v720.SeatPart.Parent.Name == "Turret")))) then
        u67 = true;
    elseif Player and (Player.Name and Player.Team) and (Mode.Value == "Infection" and Player.Team.Name == "SCP-008" or u12 and u12:HasTag("087Instance")) and ((p706.UserInputType == Enum.UserInputType.MouseButton1 or p706.KeyCode == Enum.KeyCode.ButtonR2) and (u12 and tick() - (u31.ZombieAttack or 0) >= 1.5)) then
        u31.ZombieAttack = tick();

        if u12:FindFirstChild("Infection Beacon") and Mode.Value == "Infection" then
            DeltaFramework.ReplicatedStorage.Remotes.ChangeAttachment:FireServer("IB");
        else
            u14:Play("ZombieAttack");
        end;
    elseif p706.UserInputType == Enum.UserInputType.MouseButton1 or p706.KeyCode == Enum.KeyCode.ButtonR2 then
        u191 = true;

        if u25 and (u26 or u31.TempAiming) and not (u70 or u69 and (u12 and (u12:FindFirstChildOfClass("Humanoid") and vector.magnitude(u12.Humanoid.MoveDirection) > 0))) then
            if u25.Pistol then
                HandleShot();
            else
                u67 = true;
            end;
        end;
    elseif p706.UserInputType == Enum.UserInputType.MouseButton2 and not u25 then
        u190 = true;
    elseif p706.UserInputType == Enum.UserInputType.MouseButton2 or p706.KeyCode == Enum.KeyCode.ButtonL2 and u25 then
        if u25 and p706.KeyCode == Enum.KeyCode.ButtonL2 then
            SetRun(false, true);
        end;

        if not (u26 or u31.TempAiming) then
            SetRun(false, true);
            SetAim(true);

            if (u26 or u31.TempAiming) and (u191 and not u70) then
                if u25 and u25.Pistol then
                    HandleShot();
                else
                    u67 = true;
                end;
            end;
        end;
    end;

    if p706.KeyCode == Enum.KeyCode.Q and (not u653 and (u25 or DeltaFramework.PlayerGui.Utility.CameraExit.Visible)) then
        if DeltaFramework.PlayerGui.Utility.CameraExit.Visible then
            SwitchCamera("Left");

            return;
        end;

        if u69 and not (u26 or u31.TempAiming) then
            SetRun(false, true);
        end;

        SetAim(not u26);

        if not (u26 or (u31.TempAiming or (not DeltaFramework.UIS:IsKeyDown(Enum.KeyCode.LeftShift) or u20("Run Toggle")))) then
            SetRun(true);
        end;

        if (u26 or u31.TempAiming) and (u191 and not u70) then
            if u25 and u25.Pistol then
                HandleShot();

                return;
            end;

            u67 = true;
        end;
    elseif p706.KeyCode == Enum.KeyCode.E and (DeltaFramework.PlayerGui.Utility.CameraExit.Visible and not u653) then
        DeltaFramework.PlayerGui.Utility.UtilityHandler.Click:Play();

        if DeltaFramework.PlayerGui.Utility.CameraExit.Visible then
            SwitchCamera("Right");
        end;
    elseif p706.KeyCode == Enum.KeyCode.C or (p706.KeyCode == Enum.KeyCode.LeftControl or p706.KeyCode == Enum.KeyCode.ButtonL3) then
        if u20("Crouch Toggle") then
            SetCrouch(not u68);
        else
            SetCrouch(true);
        end;

        if p706.KeyCode == Enum.KeyCode.ButtonL3 then
            u31.UpdateGamepadRun();
        end;
    elseif p706.KeyCode == Enum.KeyCode.ButtonB then
        if u25 and (u26 or u31.TempAiming) and (u27 and u20("FPS Aim Down Sights")) then
            u31.FPSHipfire = not u31.FPSHipfire;
            local v725 = u27;

            if v725 then
                v725 = not ((u26 or u31.TempAiming) and u31.FPSHipfire or u14.Cache["NVG Aim Cant"] and u14.Cache["NVG Aim Cant"].IsPlaying);
            end;

            u58:SetFPS(v725);

            return;
        end;

        local v726 = not u69 and u31.CombatRunCharacter ~= u12 and true or false;
        SetRun(v726);

        if u69 == v726 then
            u31.GamepadSprint:CommitManual(u69);
        end;
    else
        if p706.KeyCode == Enum.KeyCode.Left or p706.KeyCode == Enum.KeyCode.Right then
            u31.SetArrowInput(p706.KeyCode, true);

            return;
        end;

        if p706.KeyCode == Enum.KeyCode.R or p706.KeyCode == Enum.KeyCode.ButtonX then
            if u653 and Mode.Value == "SCP-3008" then
                u655 = u655 + 22.5;

                return;
            end;

            Reload();

            return;
        end;

        if (p706.KeyCode == Enum.KeyCode.T or p706.KeyCode == Enum.KeyCode.DPadUp) and u25 then
            if u27 and (u25.Obj and u25.Obj.Parent) then
                if u25.Obj:GetAttribute("TAimZoom") then
                    u25.Obj:SetAttribute("TAimZoom", nil);

                    return;
                end;

                u25.Obj:SetAttribute("TAimZoom", true);

                return;
            end;

            u81 = not u81;

            if u81 then
                MobileButtons.ShoulderSwitchButton.ImageColor3 = Color3_fromRGB(191, 191, 191);
                MobileButtons.ShoulderSwitchButton.ActionIcon.ImageColor3 = Color3_fromRGB(32, 32, 32);
                MobileButtons.ShoulderSwitchButton.ActionIcon.ImageTransparency = 0;
                MobileButtons.ShoulderSwitchButton.ActionTitle.TextColor3 = Color3_fromRGB(32, 32, 32);
            else
                MobileButtons.ShoulderSwitchButton.ImageColor3 = Color3_new(0, 0, 0);
                MobileButtons.ShoulderSwitchButton.ActionIcon.ImageColor3 = u23;
                MobileButtons.ShoulderSwitchButton.ActionIcon.ImageTransparency = 0.5;
                MobileButtons.ShoulderSwitchButton.ActionTitle.TextColor3 = u23;
            end;

            if u81 and (u26 or u31.TempAiming) and (not u27 and u24 ~= "Mobile") then
                u31.SetWeaponText(WeaponUI.ShoulderSwitch.Label, "Press <b><font color=\"rgb(255,89,89)\">" .. (u193 and DeltaFramework.UIS:GetStringForKeyCode(Enum.KeyCode.DPadUp) or "T") .. "</font></b> to switch shoulder");
                u31.SetWeaponText(WeaponUI.ShoulderSwitch.Label.Back, "Press <b><font color=\"rgb(100,0,0)\">" .. (u193 and DeltaFramework.UIS:GetStringForKeyCode(Enum.KeyCode.DPadUp) or "T") .. "</font></b> to switch shoulder");
                WeaponUI.ShoulderSwitch.Visible = true;
            else
                WeaponUI.ShoulderSwitch.Visible = false;
            end;

            if not u27 then
                shared_Camera.LookOffset = Vector3_new(-shared_Camera.LookOffset.x, shared_Camera.LookOffset.y, shared_Camera.LookOffset.z);
            end;
        else
            if p706.KeyCode == Enum.KeyCode.Q and (u653 and Mode.Value == "SCP-3008") then
                u655 = u655 - 22.5;

                return;
            end;

            if p706.KeyCode == Enum.KeyCode.E and (u653 and Mode.Value == "SCP-3008") then
                u655 = u655 + 22.5;

                return;
            end;

            if p706.KeyCode == Enum.KeyCode.X and (u653 and Mode.Value == "SCP-3008") then
                u654 = u654 + 22.5;

                return;
            end;

            if p706.KeyCode == Enum.KeyCode.Z and (u653 and Mode.Value == "SCP-3008") then
                u656 = u656 + 22.5;

                return;
            end;

            if p706.KeyCode == Enum.KeyCode.J or p706.KeyCode == Enum.KeyCode.DPadLeft then
                ToggleFlashlight();

                return;
            end;

            if p706.KeyCode == Enum.KeyCode.K or p706.KeyCode == Enum.KeyCode.DPadRight then
                ToggleLaser();

                return;
            end;

            if p706.KeyCode == Enum.KeyCode.LeftShift then
                if u20("Run Toggle") then
                    SetRun(not u69 and u31.CombatRunCharacter ~= u12 and true or false);

                    return;
                end;

                SetRun(true);

                return;
            end;

            if p706.KeyCode == Enum.KeyCode.I or p706.KeyCode == Enum.KeyCode.O then
                if p707 then
                    return;
                end;

                if shared.InMenu or (u31.InAirVehicle or workspace_GetAttribute(workspace, "Waiting")) or (workspace_GetAttribute(workspace, "FPS_Only") or Player.Character and Player.Character:GetAttribute("087")) and (workspace.CurrentCamera.CameraSubject and workspace.CurrentCamera.CameraSubject.ClassName == "Humanoid") then
                    return;
                end;

                local v727 = p706.KeyCode == Enum.KeyCode.I and 2 or -2;

                if u27 and v727 < 0 then
                    shared_Camera._Distance = shared_Camera.MinDistance;
                    shared_Camera.Distance = shared_Camera.MinDistance;
                    u27 = false;
                    u72 = true;
                    local FPSHipfire = u31.FPSHipfire;
                    u31.FPSHipfire = u31.ShouldUseFPSHipfireFirst(u31.GetFPSHipfireResult);

                    if u31.FPSHipfire ~= FPSHipfire then
                        local v728 = u27;

                        if v728 then
                            v728 = not ((u26 or u31.TempAiming) and u31.FPSHipfire or u14.Cache["NVG Aim Cant"] and u14.Cache["NVG Aim Cant"].IsPlaying);
                        end;

                        u58:SetFPS(v728);
                    end;
                else
                    local v729 = u27;
                    u27 = shared_Camera.Distance - v727 < shared_Camera.MinDistance;
                    u72 = u27 ~= v729;

                    if u72 then
                        u93 = v729;
                    end;

                    if u27 then
                        if u25 and (u26 or u31.TempAiming) and not u72 then
                            u31.FPSHipfire = not u31.FPSHipfire;
                            local v730 = u27;

                            if v730 then
                                v730 = not ((u26 or u31.TempAiming) and u31.FPSHipfire or u14.Cache["NVG Aim Cant"] and u14.Cache["NVG Aim Cant"].IsPlaying);
                            end;

                            u58:SetFPS(v730);
                        end;

                        shared_Camera._Distance = shared_Camera.MinDistance - 2;
                        shared_Camera.Distance = shared_Camera.MinDistance - 2;
                    else
                        shared_Camera.Distance = shared_Camera.Distance - v727;
                    end;
                end;

                if u94 and not u27 then
                    for _, descendant in ipairs(u94:GetDescendants()) do
                        if descendant.ClassName == "Motor6D" then
                            descendant.Part0 = nil;
                            descendant.Part1 = nil;
                            descendant.Enabled = false;
                        elseif descendant.ClassName == "WeldConstraint" or (descendant.ClassName == "ManualWeld" or descendant.ClassName == "Weld") then
                            descendant.Part0 = nil;
                            descendant.Part1 = nil;
                            descendant.Enabled = false;
                        elseif descendant.ClassName == "Trail" or descendant.ClassName == "Beam" then
                            descendant.Attachment0 = nil;
                            descendant.Attachment1 = nil;
                            descendant.Enabled = false;
                        end;
                    end;

                    u94:Destroy();

                    if u95 then
                        for _, descendant in ipairs(u95:GetDescendants()) do
                            if descendant.ClassName == "Motor6D" then
                                descendant.Part0 = nil;
                                descendant.Part1 = nil;
                                descendant.Enabled = false;
                            elseif descendant.ClassName == "WeldConstraint" or (descendant.ClassName == "ManualWeld" or descendant.ClassName == "Weld") then
                                descendant.Part0 = nil;
                                descendant.Part1 = nil;
                                descendant.Enabled = false;
                            elseif descendant.ClassName == "Trail" or descendant.ClassName == "Beam" then
                                descendant.Attachment0 = nil;
                                descendant.Attachment1 = nil;
                                descendant.Enabled = false;
                            end;
                        end;

                        u95:Destroy();
                    end;

                    u94 = nil;
                    u95 = nil;
                    u31.FPSChangeTo = nil;
                    WeaponUI.Hitmarker.Position = UDim2.new(0.5, 0, 0.5, 0);

                    if u25 then
                        local v731;

                        if (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) < 30 then
                            if u27 then
                                v731 = u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65;
                            else
                                v731 = 50 - (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) / 10 or (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65);
                            end;
                        else
                            v731 = u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65;
                        end;

                        shared_Camera.FOV = v731;
                    end;

                    FPSCharacter();
                end;

                local v732 = u27;

                if v732 then
                    v732 = not ((u26 or u31.TempAiming) and u31.FPSHipfire or u14.Cache["NVG Aim Cant"] and u14.Cache["NVG Aim Cant"].IsPlaying);
                end;

                u58:SetFPS(v732);

                if u81 and (u26 or u31.TempAiming) and not u27 then
                    u31.SetWeaponText(WeaponUI.ShoulderSwitch.Label, "Press <b><font color=\"rgb(255,89,89)\">" .. (u193 and DeltaFramework.UIS:GetStringForKeyCode(Enum.KeyCode.DPadUp) or "T") .. "</font></b> to switch shoulder");
                    u31.SetWeaponText(WeaponUI.ShoulderSwitch.Label.Back, "Press <b><font color=\"rgb(100,0,0)\">" .. (u193 and DeltaFramework.UIS:GetStringForKeyCode(Enum.KeyCode.DPadUp) or "T") .. "</font></b> to switch shoulder");
                    WeaponUI.ShoulderSwitch.Visible = true;
                else
                    WeaponUI.ShoulderSwitch.Visible = false;
                end;

                if not (u25 or shared.FreeCam) then
                    DeltaFramework.UIS.MouseIconEnabled = u82 and (not u27 or u31.CharacterViewing);
                end;

                u31.RefreshCameraVisibility();

                if u25 and (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) < 30 then
                    for _, v in ipairs(u58.Objects) do
                        v.Visible = not u27;

                        if v.Visible and (v.ImageTransparency == 1 and DeltaFramework.PlayerGui.Utility.Version.Visible) then
                            v.ImageTransparency = 0;
                        end;
                    end;
                end;

                if u25 and ((u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) < 30 and (u26 or u31.TempAiming)) then
                    WeaponUI.Sniper.Visible = u27;

                    if WeaponUI.Sniper.Visible then
                        shared_Camera.FOV = u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65;
                    else
                        shared_Camera.FOV = 50 - (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) / 10;
                    end;

                    if u193 then
                        shared_Camera.Sensitivity = 0.2;
                    elseif u24 == "Mobile" or DeltaFramework.UIS.PreferredInput == Enum.PreferredInput.Touch then
                        shared_Camera.Sensitivity = 0.1;
                    else
                        shared_Camera.Sensitivity = 0.125;
                    end;

                    if u27 then
                        shared_Camera.Sensitivity = shared_Camera.Sensitivity * 0.25;
                    end;
                end;

                shared_Camera.Distance = math.clamp(shared_Camera.Distance, shared_Camera.MinDistance, shared_Camera.MaxDistance);

                return;
            end;

            if (p706.KeyCode == Enum.KeyCode.N or p706.KeyCode == Enum.KeyCode.DPadDown) and (shared.HasNVG or Mode.Value == "Infection") then
                if type(shared.NVG) == "function" then
                    shared.NVG();
                end;

                task.delay(0.5, FPSCharacter);

                return;
            end;

            if p706.KeyCode == Enum.KeyCode.ButtonR3 and not ((workspace_GetAttribute(workspace, "FPS_Only") or Player.Character and Player.Character:GetAttribute("087")) and (workspace.CurrentCamera.CameraSubject and workspace.CurrentCamera.CameraSubject.ClassName == "Humanoid")) then
                if shared.InMenu or workspace_GetAttribute(workspace, "Waiting") then
                    return;
                end;

                local v733 = u27 and -2 or 4;

                if u27 and v733 < 0 then
                    shared_Camera._Distance = shared_Camera.MaxDistance;
                    shared_Camera.Distance = shared_Camera.MaxDistance;
                    u27 = false;
                    u72 = true;
                    local FPSHipfire = u31.FPSHipfire;
                    u31.FPSHipfire = u31.ShouldUseFPSHipfireFirst(u31.GetFPSHipfireResult);

                    if u31.FPSHipfire ~= FPSHipfire then
                        local v734 = u27;

                        if v734 then
                            v734 = not ((u26 or u31.TempAiming) and u31.FPSHipfire or u14.Cache["NVG Aim Cant"] and u14.Cache["NVG Aim Cant"].IsPlaying);
                        end;

                        u58:SetFPS(v734);
                    end;
                else
                    local v735 = u27;
                    u27 = shared_Camera.Distance - v733 < shared_Camera.MinDistance;
                    u72 = u27 ~= v735;

                    if u72 then
                        u93 = v735;
                    end;

                    if u27 then
                        if u25 and (u26 or u31.TempAiming) and not u72 then
                            u31.FPSHipfire = not u31.FPSHipfire;
                            local v736 = u27;

                            if v736 then
                                v736 = not ((u26 or u31.TempAiming) and u31.FPSHipfire or u14.Cache["NVG Aim Cant"] and u14.Cache["NVG Aim Cant"].IsPlaying);
                            end;

                            u58:SetFPS(v736);
                        end;

                        shared_Camera._Distance = shared_Camera.MinDistance - 2;
                        shared_Camera.Distance = shared_Camera.MinDistance - 2;
                    else
                        shared_Camera.Distance = shared_Camera.Distance - v733;
                    end;
                end;

                if u94 and not u27 then
                    for _, descendant in ipairs(u94:GetDescendants()) do
                        if descendant.ClassName == "Motor6D" then
                            descendant.Part0 = nil;
                            descendant.Part1 = nil;
                            descendant.Enabled = false;
                        elseif descendant.ClassName == "WeldConstraint" or (descendant.ClassName == "ManualWeld" or descendant.ClassName == "Weld") then
                            descendant.Part0 = nil;
                            descendant.Part1 = nil;
                            descendant.Enabled = false;
                        elseif descendant.ClassName == "Trail" or descendant.ClassName == "Beam" then
                            descendant.Attachment0 = nil;
                            descendant.Attachment1 = nil;
                            descendant.Enabled = false;
                        end;
                    end;

                    u94:Destroy();

                    for _, descendant in ipairs(u95:GetDescendants()) do
                        if descendant.ClassName == "Motor6D" then
                            descendant.Part0 = nil;
                            descendant.Part1 = nil;
                            descendant.Enabled = false;
                        elseif descendant.ClassName == "WeldConstraint" or (descendant.ClassName == "ManualWeld" or descendant.ClassName == "Weld") then
                            descendant.Part0 = nil;
                            descendant.Part1 = nil;
                            descendant.Enabled = false;
                        elseif descendant.ClassName == "Trail" or descendant.ClassName == "Beam" then
                            descendant.Attachment0 = nil;
                            descendant.Attachment1 = nil;
                            descendant.Enabled = false;
                        end;
                    end;

                    u95:Destroy();
                    u94 = nil;
                    u95 = nil;
                    u31.FPSChangeTo = nil;
                    WeaponUI.Hitmarker.Position = UDim2.new(0.5, 0, 0.5, 0);

                    if u25 then
                        local v737;

                        if (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) < 30 then
                            if u27 then
                                v737 = u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65;
                            else
                                v737 = 50 - (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) / 10 or (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65);
                            end;
                        else
                            v737 = u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65;
                        end;

                        shared_Camera.FOV = v737;
                    end;

                    FPSCharacter();
                end;

                local v738 = u27;

                if v738 then
                    v738 = not ((u26 or u31.TempAiming) and u31.FPSHipfire or u14.Cache["NVG Aim Cant"] and u14.Cache["NVG Aim Cant"].IsPlaying);
                end;

                u58:SetFPS(v738);

                if u81 and (u26 or u31.TempAiming) and not u27 then
                    u31.SetWeaponText(WeaponUI.ShoulderSwitch.Label, "Press <b><font color=\"rgb(255,89,89)\">" .. (u193 and DeltaFramework.UIS:GetStringForKeyCode(Enum.KeyCode.DPadUp) or "T") .. "</font></b> to switch shoulder");
                    u31.SetWeaponText(WeaponUI.ShoulderSwitch.Label.Back, "Press <b><font color=\"rgb(100,0,0)\">" .. (u193 and DeltaFramework.UIS:GetStringForKeyCode(Enum.KeyCode.DPadUp) or "T") .. "</font></b> to switch shoulder");
                    WeaponUI.ShoulderSwitch.Visible = true;
                else
                    WeaponUI.ShoulderSwitch.Visible = false;
                end;

                if not (u25 or shared.FreeCam) then
                    DeltaFramework.UIS.MouseIconEnabled = u82 and (not u27 or u31.CharacterViewing);
                end;

                u31.RefreshCameraVisibility();

                if u25 and (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) < 30 then
                    for _, v in ipairs(u58.Objects) do
                        v.Visible = not u27;

                        if v.Visible and (v.ImageTransparency == 1 and DeltaFramework.PlayerGui.Utility.Version.Visible) then
                            v.ImageTransparency = 0;
                        end;
                    end;
                end;

                if u25 and ((u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) < 30 and (u26 or u31.TempAiming)) then
                    WeaponUI.Sniper.Visible = u27;

                    if WeaponUI.Sniper.Visible then
                        shared_Camera.FOV = u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65;
                    else
                        shared_Camera.FOV = 50 - (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) / 10;
                    end;

                    if u193 then
                        shared_Camera.Sensitivity = 0.2;
                    elseif u24 == "Mobile" or DeltaFramework.UIS.PreferredInput == Enum.PreferredInput.Touch then
                        shared_Camera.Sensitivity = 0.1;
                    else
                        shared_Camera.Sensitivity = 0.125;
                    end;

                    if u27 then
                        shared_Camera.Sensitivity = shared_Camera.Sensitivity * 0.25;
                    end;
                end;

                shared_Camera.Distance = math.clamp(shared_Camera.Distance, shared_Camera.MinDistance, shared_Camera.MaxDistance);

                return;
            end;

            if (p706.KeyCode == Enum.KeyCode.LeftAlt or (p706.KeyCode == Enum.KeyCode.RightAlt or p706.KeyCode == Enum.KeyCode.ButtonB)) and (workspace_GetAttribute(workspace, "FPS_Only") or Player.Character and Player.Character:GetAttribute("087") or (u13 or p706.KeyCode ~= Enum.KeyCode.ButtonB and (u27 and Player:GetAttribute("WithinTutorial")))) then
                u651 = true;

                return;
            end;

            if p706.KeyCode == Enum.KeyCode.M or p706.KeyCode == Enum.KeyCode.ButtonSelect then
                u652 = true;

                return;
            end;

            if u652 and (p706.KeyCode == Enum.KeyCode.One or (p706.KeyCode == Enum.KeyCode.Two or (p706.KeyCode == Enum.KeyCode.Three or (p706.KeyCode == Enum.KeyCode.Four or p706.KeyCode == Enum.KeyCode.Five)))) and (Mode.Value == "Infection" and DeltaFramework.PlayerGui.Utility.QuickPurchase.Position.X.Offset >= -127) then
                if p706.KeyCode == Enum.KeyCode.One then
                    if Player.Team and Player.Team.Name == "Beta-7" then
                        DeltaFramework.ReplicatedStorage.Remotes.ChangeAttachment:FireServer("Barricade");
                    else
                        DeltaFramework.ReplicatedStorage.Remotes.ChangeAttachment:FireServer("More HP");
                    end;
                elseif p706.KeyCode == Enum.KeyCode.Two then
                    if Player.Team and Player.Team.Name == "Beta-7" then
                        DeltaFramework.ReplicatedStorage.Remotes.ChangeAttachment:FireServer("Vertical Barricade");
                    else
                        DeltaFramework.ReplicatedStorage.Remotes.ChangeAttachment:FireServer("Limb");
                    end;
                elseif p706.KeyCode == Enum.KeyCode.Three then
                    if Player.Team and Player.Team.Name == "Beta-7" then
                        DeltaFramework.ReplicatedStorage.Remotes.ChangeAttachment:FireServer("Refill Ammo");
                    end;
                elseif p706.KeyCode == Enum.KeyCode.Four then
                    if Player.Team and Player.Team.Name == "Beta-7" then
                        DeltaFramework.ReplicatedStorage.Remotes.ChangeAttachment:FireServer("Burning Fang");
                    end;
                elseif p706.KeyCode == Enum.KeyCode.Five then
                    local u739 = shared.Gamepasses[9550371];

                    if not u739 then
                        pcall(function() -- Line: 8177
                            -- upvalues: u739 (ref), DeltaFramework (ref), Player (ref)
                            u739 = DeltaFramework.Marketplace:UserOwnsGamePassAsync(Player.UserId, 9550371);
                        end);
                    end;

                    if not u739 then
                        PurchasePrompt:PromptProductPurchase(Player, 9550371);

                        return;
                    end;

                    DeltaFramework.ReplicatedStorage.Remotes.ChangeAttachment:FireServer("Faster Movement");
                end;

                u658 = true;

                return;
            end;

            if p706.KeyCode == Enum.KeyCode.B and Mode.Value == "SCP-3008" then
                DeltaFramework.ReplicatedStorage.Remotes.ChangeAttachment:FireServer(true);
            end;
        end;
    end;
end;

DeltaFramework:Event(DeltaFramework.UIS, "TextBoxFocused", function() -- Line: 8197
    -- upvalues: u69 (ref), u31 (copy)
    if u69 or u31.CombatRunCharacter then
        SetRun(false);
    end;
end);

local function ResetCameraInput() -- Line: 8201
    -- upvalues: u31 (copy), u191 (ref), u67 (ref), u183 (ref), u178 (copy), u184 (ref)
    u31.CombatRunCharacter = nil;
    u31.GamepadSprint:Reset();

    if u31.GamepadTriggers and next(u31.GamepadTriggers) then
        table.clear(u31.GamepadTriggers);
        u191 = false;
        u67 = false;
    end;

    u183 = u178;
    u184 = u178;
    u31.ResetArrowInput();
    u31.PanInputCount = 0;
    u31.MobileInputs = nil;
    u31.MobilePosition = nil;
    u31.PinchDiameter = nil;
    u31.DynamicThumbstickInput = nil;
    u31.ThumbstickInputs = nil;
    u31.JumpButtonInput = nil;
end;

DeltaFramework:Event(DeltaFramework.UIS, "WindowFocusReleased", function() -- Line: 8223
    -- upvalues: u69 (ref), ResetCameraInput (copy)
    if u69 then
        SetRun(false);
    end;

    ResetCameraInput();
end);
DeltaFramework:Event(DeltaFramework.UIS, "WindowFocused", ResetCameraInput);
DeltaFramework:Event(DeltaFramework.UIS, "GamepadDisconnected", function() -- Line: 8231
    -- upvalues: u69 (ref), ResetCameraInput (copy)
    if u69 then
        SetRun(false);
    end;

    ResetCameraInput();
end);
Player.OnTeleport:Connect(ResetCameraInput);
DeltaFramework:Event(game:GetService("GuiService"), "MenuOpened", function() -- Line: 8239
    -- upvalues: u69 (ref), ResetCameraInput (copy)
    if u69 then
        SetRun(false);
    end;

    ResetCameraInput();
end);

function u31.HandleInputEnded(p740, p741) -- Line: 8245
    -- upvalues: u31 (copy), u20 (copy), u183 (ref), u178 (copy), u25 (ref), DeltaFramework (copy), u191 (ref), u184 (ref), Mode (copy), u190 (ref), u698 (ref), u12 (ref), u67 (ref), u58 (copy), TargetExtend (copy), shared_Camera (copy), u14 (copy), u26 (ref), u651 (ref), u652 (ref), u658 (ref), TweenInfo_new_ret (ref)
    u31.SetArrowInput(p740.KeyCode, false);

    if shared.OwnsVentGamepadInput and shared.OwnsVentGamepadInput(p740) then
        return;
    end;

    if not (p740.KeyCode ~= Enum.KeyCode.C and (p740.KeyCode ~= Enum.KeyCode.LeftControl and p740.KeyCode ~= Enum.KeyCode.ButtonL3) or u20("Crouch Toggle")) then
        SetCrouch(false);

        if p740.KeyCode == Enum.KeyCode.ButtonL3 then
            u31.UpdateGamepadRun();
        end;
    end;

    if p740.KeyCode == Enum.KeyCode.LeftShift and not u20("Run Toggle") then
        SetRun(false);
    end;

    if p740.UserInputType == Enum.UserInputType.Touch then
        if u31.ThumbstickInputs then
            u31.ThumbstickInputs[p740] = nil;
        end;

        if p740 == u31.DynamicThumbstickInput then
            u31.DynamicThumbstickInput = nil;
        elseif u31.JumpButtonInput == p740 then
            u31.JumpButtonInput = nil;
        elseif u31.MobileInputs and u31.MobileInputs[p740] then
            u31.PanInputCount = math.max(0, (u31.PanInputCount or 0) - 1);
        end;

        u183 = u178;

        if u31.MobileInputs then
            u31.MobileInputs[p740] = nil;
        end;

        if (u31.PanInputCount or 0) <= 0 or shared.FreeCam then
            u31.MobilePosition = nil;
            u31.MobileInputs = nil;
        end;

        if not (u25 and u25.Obj or (shared.InMenu or not workspace:HasTag("addonevent3"))) then
            local Position = DeltaFramework.Mouse.Hit.Position;

            if type(Position) == "vector" then
                DeltaFramework.ReplicatedStorage.Remotes.Interact:FireServer(Position, false);
            end;
        end;
    end;

    if p740.UserInputType == Enum.UserInputType.MouseButton1 or p740.KeyCode == Enum.KeyCode.ButtonR2 then
        u191 = false;
    end;

    if p740.UserInputType == Enum.UserInputType.Gamepad1 and p740.KeyCode == Enum.KeyCode.Thumbstick2 then
        u184 = u178;
    end;

    if not (not (p741 and (p740.KeyCode ~= Enum.KeyCode.ButtonSelect or (Mode.Value ~= "Infection" or (shared.InMenu or (DeltaFramework.UIS:GetFocusedTextBox() or game:GetService("GuiService").MenuIsOpen))))) or (u25 or shared.BackpackLocked) and (p740.UserInputType == Enum.UserInputType.MouseButton2 or (p740.KeyCode == Enum.KeyCode.ButtonL2 or p740.KeyCode == Enum.KeyCode.ButtonR2)) or (p740.UserInputType == Enum.UserInputType.MouseButton1 or p740.UserInputType == Enum.UserInputType.MouseButton2 and (u190 or (shared.HoveringPrompt or (u31.HoveringInteractionUI or u698))))) then
        if p740.KeyCode == Enum.KeyCode.Left or p740.KeyCode == Enum.KeyCode.Right then
            u31.ResetArrowInput();
        end;

        return;
    end;

    local v742;

    if u12 then
        v742 = u12:FindFirstChildOfClass("Humanoid");
    else
        v742 = nil;
    end;

    if p741 and (p740.UserInputType == Enum.UserInputType.MouseButton1 and not (u25 or u12 and (v742 and v742.SeatPart))) then
        return;
    end;

    if not (p740.UserInputType ~= Enum.UserInputType.MouseButton1 and p740.KeyCode ~= Enum.KeyCode.ButtonX or (u25 and u25.Obj or (shared.InMenu or not workspace:HasTag("addonevent3")))) then
        local Position = DeltaFramework.Mouse.Hit.Position;

        if type(Position) == "vector" then
            DeltaFramework.ReplicatedStorage.Remotes.Interact:FireServer(Position, false);
        end;
    end;

    if (p740.UserInputType == Enum.UserInputType.MouseButton1 or p740.KeyCode == Enum.KeyCode.ButtonR2) and u25 then
        u191 = false;
        u67 = false;

        if not u25.Pistol then
            u58:Extend(TargetExtend);
            shared_Camera.RecoilOffset = u178;
            u14:Stop("Fire");
        end;
    elseif (p740.UserInputType == Enum.UserInputType.MouseButton1 or p740.KeyCode == Enum.KeyCode.ButtonR2) and (u12 and (v742 and (u12.Humanoid.SeatPart and (u12.Humanoid.SeatPart.Name == "GunnerSeat" or u12.Humanoid.SeatPart.Parent and u12.Humanoid.SeatPart.Parent.Name == "Turret")))) then
        u191 = false;
        u67 = false;
    elseif p740.UserInputType == Enum.UserInputType.MouseButton2 and not (u26 or u31.TempAiming) then
        u190 = false;
    elseif p740.UserInputType == Enum.UserInputType.MouseButton2 or p740.KeyCode == Enum.KeyCode.ButtonL2 then
        if u25 and (u26 or u31.TempAiming) then
            SetAim(false);

            if DeltaFramework.UIS:IsKeyDown(Enum.KeyCode.LeftShift) and not u20("Run Toggle") then
                SetRun(true);
            end;
        end;

        if p740.KeyCode == Enum.KeyCode.ButtonL2 then
            u31.UpdateGamepadRun();
        end;
    end;

    if p740.KeyCode == Enum.KeyCode.LeftAlt or (p740.KeyCode == Enum.KeyCode.RightAlt or p740.KeyCode == Enum.KeyCode.ButtonB) then
        u651 = nil;

        return;
    end;

    if p740.KeyCode == Enum.KeyCode.M or p740.KeyCode == Enum.KeyCode.ButtonSelect then
        u652 = nil;

        if Mode.Value == "Infection" and not u658 then
            if DeltaFramework.PlayerGui.Utility.QuickPurchase.Position.X.Offset < -127 then
                DeltaFramework.TweenService:Create(DeltaFramework.PlayerGui.Utility.QuickPurchase, TweenInfo_new_ret, {
                    Position = UDim2.new(0, -2, 0.5, 0)
                }):Play();
                DeltaFramework.TweenService:Create(DeltaFramework.PlayerGui.Utility.QuickPurchase.Note2, TweenInfo_new_ret, {
                    Position = UDim2.new(0, 0, 1, 5)
                }):Play();

                if p740.KeyCode == Enum.KeyCode.ButtonSelect then
                    u31.QuickShopSelection = game:GetService("GuiService").SelectedObject;
                    game:GetService("GuiService").SelectedObject = DeltaFramework.PlayerGui.Utility.QuickPurchase["1"];
                end;
            else
                DeltaFramework.TweenService:Create(DeltaFramework.PlayerGui.Utility.QuickPurchase, TweenInfo_new_ret, {
                    Position = UDim2.new(0, -254, 0.5, 0)
                }):Play();
                DeltaFramework.TweenService:Create(DeltaFramework.PlayerGui.Utility.QuickPurchase.Note2, TweenInfo_new_ret, {
                    Position = UDim2.new(1, 0, 1, 5)
                }):Play();
                local GuiService = game:GetService("GuiService");

                if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(DeltaFramework.PlayerGui.Utility.QuickPurchase) then
                    GuiService.SelectedObject = u31.QuickShopSelection and (u31.QuickShopSelection.Parent and u31.QuickShopSelection) or nil;
                end;

                u31.QuickShopSelection = nil;
            end;
        end;

        u658 = nil;
    end;
end;

u31.GamepadTriggers = {};

function u31.ProcessGamepadTrigger(p743, p744, p745) -- Line: 8406
    -- upvalues: u31 (copy), DeltaFramework (copy)
    local KeyCode = p743.KeyCode;

    if p744 == (u31.GamepadTriggers[KeyCode] == true) then
        return;
    end;

    u31.GamepadTriggers[KeyCode] = p744 or nil;

    if not p744 then
        u31.HandleInputEnded(p743, p745);

        return;
    end;

    if shared.InMenu or (shared.FreeCam or (DeltaFramework.UIS:GetFocusedTextBox() or game:GetService("GamepadService").GamepadCursorEnabled)) then
        return;
    end;

    u31.HandleInputBegan(p743, p745);
end;

function u31.NotePointerInput(p746) -- Line: 8421
    -- upvalues: u31 (copy), u82 (ref), DeltaFramework (copy), u27 (ref), u25 (ref)
    local UserInputType = p746.UserInputType;
    local v747;

    if UserInputType == Enum.UserInputType.MouseMovement then
        if u31.MousePointerActive and u82 then
            return;
        end;

        local MouseLocation = DeltaFramework.UIS:GetMouseLocation();
        v747 = (p746.Delta.X ~= 0 or (p746.Delta.Y ~= 0 or u31.MousePointerPosition == nil)) and true or MouseLocation ~= u31.MousePointerPosition;
        u31.MousePointerPosition = MouseLocation;
    else
        v747 = false;
    end;

    if v747 or ((UserInputType == Enum.UserInputType.MouseButton1 or (UserInputType == Enum.UserInputType.MouseButton2 or UserInputType == Enum.UserInputType.MouseButton3)) and true or UserInputType == Enum.UserInputType.MouseWheel) then
        u31.MousePointerActive = true;
        u82 = true;

        if not (shared.FreeCam or not shared.InMenu and (u27 or (u25 or u31.InAirVehicle))) then
            u31.MouseBehaviorDefault = true;
            DeltaFramework.UIS.MouseBehavior = Enum.MouseBehavior.Default;
            DeltaFramework.UIS.MouseIconEnabled = true;
        end;

        return;
    end;

    if string.sub(UserInputType.Name, 1, 7) == "Gamepad" then
        if p746.UserInputState == Enum.UserInputState.End or p746.UserInputState == Enum.UserInputState.Cancel then
            return;
        end;

        local v748 = p746.KeyCode == Enum.KeyCode.Thumbstick1 and true or p746.KeyCode == Enum.KeyCode.Thumbstick2;
        local v749;

        if v748 and vector.magnitude(p746.Position) > 0.15 then
            v749 = true;
        else
            v749 = not v748 and (p746.UserInputState == Enum.UserInputState.Begin and true or p746.Position.Z > 0.1);
        end;

        if not v749 then
            return;
        end;
    elseif UserInputType ~= Enum.UserInputType.Touch then
        return;
    end;

    u31.MousePointerPosition = DeltaFramework.UIS:GetMouseLocation();
    u31.MousePointerActive = false;
    u82 = false;
end;

DeltaFramework:Event(DeltaFramework.UIS, "InputBegan", function(p750, p751) -- Line: 8471
    -- upvalues: u31 (copy)
    u31.NotePointerInput(p750);

    if p750.KeyCode == Enum.KeyCode.ButtonR2 or p750.KeyCode == Enum.KeyCode.ButtonL2 then
        u31.ProcessGamepadTrigger(p750, true, p751);

        return;
    end;

    u31.HandleInputBegan(p750, p751);
end);
DeltaFramework:Event(DeltaFramework.UIS, "InputEnded", function(p752, p753) -- Line: 8481
    -- upvalues: u31 (copy)
    if p752.KeyCode == Enum.KeyCode.ButtonR2 or p752.KeyCode == Enum.KeyCode.ButtonL2 then
        u31.ProcessGamepadTrigger(p752, false, p753);

        return;
    end;

    u31.HandleInputEnded(p752, p753);
end);
local u754 = nil;
local u755 = nil;
local u756 = nil;

function u31.SyncInputMode() -- Line: 8494
    -- upvalues: ResetCameraInput (copy), u190 (ref), u191 (ref), u67 (ref), u193 (ref), u31 (copy), u25 (ref), u26 (ref), u82 (ref), u27 (ref), DeltaFramework (copy), u754 (ref), u755 (ref), u700 (ref), u756 (ref), shared_Camera (copy), MobileButtons (copy), Player (copy), WeaponUI (copy), u81 (ref)
    ResetCameraInput();
    u190 = false;
    u191 = false;
    u67 = false;
    u193 = u31.PreferredInput == Enum.PreferredInput.Gamepad;

    if u31.PracticeAim then
        local v757;

        if u25 == nil then
            v757 = false;
        else
            v757 = not u26;
        end;

        shared.UpdateHintInfo("Aim", v757, true);
    end;

    local v758;

    if u31.MousePointerActive == true then
        v758 = true;
    elseif u31.MousePointerActive == nil then
        v758 = u31.PreferredInput == Enum.PreferredInput.KeyboardAndMouse;
    else
        v758 = false;
    end;

    u82 = v758;

    if u82 and not (shared.FreeCam or not shared.InMenu and (u27 or (u25 or u31.InAirVehicle))) then
        u31.MouseBehaviorDefault = true;
        DeltaFramework.UIS.MouseBehavior = Enum.MouseBehavior.Default;
        DeltaFramework.UIS.MouseIconEnabled = true;
    end;

    u754 = nil;
    u755 = nil;
    u700 = nil;
    u756 = nil;

    if u26 or u31.TempAiming then
        shared_Camera.Sensitivity = u31.InputMode.GetAimSensitivity(u31.PreferredInput, 0.125, 0.1, 0.2);
    end;

    local v759 = u31.PreferredInput == Enum.PreferredInput.Touch;

    for _, child in MobileButtons:GetChildren() do
        if child:IsA("ImageButton") and (child.Name ~= "InteractButton" and child.Name ~= "SpearThrowButton") then
            child.Visible = v759;
        end;
    end;

    local v760;

    if v759 then
        v760 = not shared.InMenu;
    else
        v760 = v759;
    end;

    MobileButtons.RunButton.Visible = v760;
    local v761;

    if v759 then
        v761 = not (u31.Is076 or shared.InMenu);
    else
        v761 = v759;
    end;

    MobileButtons.CrouchButton.Visible = v761;
    local ControlsLockButton = MobileButtons.ControlsLockButton;
    local v762;

    if v759 then
        if Player:GetAttribute("WithinTutorial") == "Security Department" or (Player:GetAttribute("WithinTutorial") == "Scientific Department" or (shared.GXP or 0) < 10) then
            v762 = false;
        else
            v762 = u31.CanMoveControls or not u25;
        end;
    else
        v762 = v759;
    end;

    ControlsLockButton.Visible = v762;

    if not v759 then
        MobileButtons.InteractButton.Visible = false;
    end;

    local v763 = not v759;

    if v763 then
        if u25 == nil or u25.CurrentAmmo ~= 0 then
            v763 = false;
        else
            v763 = u25.Ammo > 0;
        end;
    end;

    WeaponUI.Reload.Visible = v763;
    local v764;

    if u81 and (u26 or u31.TempAiming) and not u27 then
        v764 = not v759 or false;
    else
        v764 = false;
    end;

    WeaponUI.ShoulderSwitch.Visible = v764;

    if WeaponUI.ShoulderSwitch.Visible then
        u31.SetWeaponText(WeaponUI.ShoulderSwitch.Label, "Press <b><font color=\"rgb(255,89,89)\">" .. (u193 and DeltaFramework.UIS:GetStringForKeyCode(Enum.KeyCode.DPadUp) or "T") .. "</font></b> to switch shoulder");
        u31.SetWeaponText(WeaponUI.ShoulderSwitch.Label.Back, "Press <b><font color=\"rgb(100,0,0)\">" .. (u193 and DeltaFramework.UIS:GetStringForKeyCode(Enum.KeyCode.DPadUp) or "T") .. "</font></b> to switch shoulder");
    end;

    WeaponUI.Main.Position = UIMainPos(u25 and u25.Obj);
end;

u31.SyncInputMode();
task.spawn(function() -- Line: 8550
    -- upvalues: u754 (ref), u31 (copy)
    while not shared.UIButtonsInstance do
        task.wait(1);
    end;

    shared.UIButtonsInstance.MouseEnter:Connect(function() -- Line: 8553
        -- upvalues: u754 (ref), u31 (ref)
        u754 = u31.PreferredInput == Enum.PreferredInput.KeyboardAndMouse and true or nil;
    end);
    shared.UIButtonsInstance.MouseLeave:Connect(function() -- Line: 8557
        -- upvalues: u754 (ref)
        u754 = nil;
    end);
end);
task.spawn(function() -- Line: 8562
    -- upvalues: DeltaFramework (copy), u755 (ref), u31 (copy), u700 (ref), u756 (ref)
    DeltaFramework.PlayerGui.Utility:WaitForChild("Credits"):WaitForChild("Buy").MouseEnter:Connect(function() -- Line: 8563
        -- upvalues: u755 (ref), u31 (ref)
        u755 = u31.PreferredInput == Enum.PreferredInput.KeyboardAndMouse and true or nil;
    end);
    DeltaFramework.PlayerGui.Utility.Credits.Buy.MouseLeave:Connect(function() -- Line: 8567
        -- upvalues: u755 (ref)
        u755 = nil;
    end);
    DeltaFramework.PlayerGui.Backpack:WaitForChild("Frame").MouseEnter:Connect(function() -- Line: 8571
        -- upvalues: u700 (ref), u31 (ref)
        u700 = u31.PreferredInput == Enum.PreferredInput.KeyboardAndMouse and true or nil;
    end);
    DeltaFramework.PlayerGui.Backpack.Frame.MouseLeave:Connect(function() -- Line: 8575
        -- upvalues: u700 (ref)
        u700 = nil;
    end);
    DeltaFramework.PlayerGui.Leaderboard:WaitForChild("Content").MouseEnter:Connect(function() -- Line: 8579
        -- upvalues: u756 (ref), u31 (ref)
        u756 = u31.PreferredInput == Enum.PreferredInput.KeyboardAndMouse and true or nil;
    end);
    DeltaFramework.PlayerGui.Leaderboard.Content.MouseLeave:Connect(function() -- Line: 8583
        -- upvalues: u756 (ref)
        u756 = nil;
    end);
end);
task.spawn(function() -- Line: 8588
    -- upvalues: WeaponUI (copy), u31 (copy), DeltaFramework (copy)
    local Label = WeaponUI:WaitForChild("HintInfo"):WaitForChild("Label");
    local UITextSizeConstraint = Label:WaitForChild("UITextSizeConstraint");
    local UITextSizeConstraint2 = Label.Back:WaitForChild("UITextSizeConstraint");
    local MaxTextSize = UITextSizeConstraint.MaxTextSize;
    local MaxTextSize2 = UITextSizeConstraint2.MaxTextSize;

    local function UpdateHintSize() -- Line: 8594
        -- upvalues: u31 (ref), UITextSizeConstraint (copy), MaxTextSize (copy), UITextSizeConstraint2 (copy), MaxTextSize2 (copy)
        local v765 = u31.PreferredInput == Enum.PreferredInput.Touch;
        UITextSizeConstraint.MaxTextSize = v765 and 19 or MaxTextSize;
        UITextSizeConstraint2.MaxTextSize = v765 and 19 or MaxTextSize2;
    end;

    local u766 = DeltaFramework.UIS:GetPropertyChangedSignal("PreferredInput"):Connect(UpdateHintSize);
    script.Destroying:Connect(function() -- Line: 8601
        -- upvalues: u766 (copy)
        u766:Disconnect();
    end);
    local v767 = u31.PreferredInput == Enum.PreferredInput.Touch;
    UITextSizeConstraint.MaxTextSize = v767 and 19 or MaxTextSize;
    UITextSizeConstraint2.MaxTextSize = v767 and 19 or MaxTextSize2;
end);
DeltaFramework.CS:GetInstanceAddedSignal("TutorialUIButton"):Connect(function(u768) -- Line: 8608
    -- upvalues: u698 (ref)
    u768.MouseEnter:Connect(function() -- Line: 8609
        -- upvalues: u698 (ref), u768 (copy)
        u698 = u768;
    end);
    u768.MouseLeave:Connect(function() -- Line: 8613
        -- upvalues: u698 (ref), u768 (copy)
        if u698 == u768 then
            u698 = nil;
        end;
    end);
end);

for _, v in ipairs(DeltaFramework.CS:GetTagged("TutorialUIButton")) do
    v.MouseEnter:Connect(function() -- Line: 8621
        -- upvalues: u698 (ref), v (copy)
        u698 = v;
    end);
    v.MouseLeave:Connect(function() -- Line: 8625
        -- upvalues: u698 (ref), v (copy)
        if u698 == v then
            u698 = nil;
        end;
    end);
end;

DeltaFramework.PlayerGui:WaitForChild("InteractionUI"):WaitForChild("Front").MouseEnter:Connect(function() -- Line: 8632
    -- upvalues: u31 (copy)
    u31.HoveringInteractionUI = true;
end);
DeltaFramework.PlayerGui.InteractionUI.Front.MouseLeave:Connect(function() -- Line: 8636
    -- upvalues: u31 (copy)
    u31.HoveringInteractionUI = nil;
end);
local u769 = nil;
DeltaFramework.UIS.TouchTapInWorld:Connect(function() -- Line: 8642
    -- upvalues: u769 (ref), u31 (copy), u699 (ref), Mode (copy)
    if u769 and tick() - (u31.StartedHolding or 0) >= 1 then
        u769 = nil;
        u699 = nil;
        u31.StartedHolding = nil;
    end;

    if Mode.Value == "SCP-3008" then
        u31.Interact3008(true);
    end;
end);
DeltaFramework:Event(DeltaFramework.UIS, "InputChanged", function(u770, u771) -- Line: 8657
    -- upvalues: u31 (copy), u698 (ref), u754 (ref), u755 (ref), u700 (ref), u756 (ref), workspace_GetAttribute (copy), Player (copy), u26 (ref), u1 (copy), DeltaFramework (copy), u27 (ref), shared_Camera (copy), u72 (ref), u93 (ref), u25 (ref), u94 (ref), u95 (ref), WeaponUI (copy), u58 (copy), u14 (copy), u81 (ref), u193 (ref), u82 (ref), u24 (ref), u20 (copy), u67 (ref), u183 (ref), u178 (copy), u699 (ref), u184 (ref), Vector3_new (copy)
    u31.NotePointerInput(u770);

    if u770.KeyCode == Enum.KeyCode.ButtonR2 or u770.KeyCode == Enum.KeyCode.ButtonL2 then
        if u770.UserInputState == Enum.UserInputState.Cancel or (u770.UserInputState == Enum.UserInputState.End or u770.Position.Z <= 0.1) then
            u31.ProcessGamepadTrigger(u770, false, u771);
        elseif u770.Position.Z >= 0.5 then
            u31.ProcessGamepadTrigger(u770, true, u771);
        end;

        return;
    end;

    if u770.UserInputType == Enum.UserInputType.MouseMovement then
        if u771 and (u698 and not u698.Parent) then
            u698 = nil;
        end;

        if u771 and not (shared.InMenu or (u754 or (u755 or (u700 or (u756 or (u698 or (u31.HoveringInteractionUI or shared.HoveringPrompt))))))) then
        end;
    elseif u770.UserInputType == Enum.UserInputType.MouseWheel then
        if shared.InMenu or (u31.InAirVehicle or (workspace_GetAttribute(workspace, "Waiting") or (workspace_GetAttribute(workspace, "FPS_Only") or Player.Character and Player.Character:GetAttribute("087")))) then
            return;
        end;

        if not (u26 or u31.TempAiming) then
            local v772 = next(u1) ~= nil;

            if not v772 then
                local Target = DeltaFramework.Mouse.Target;

                if Target and Target.Name == "Leaderboard" then
                    local workspace_CurrentCamera = workspace.CurrentCamera;

                    if workspace_CurrentCamera then
                        local Position = workspace_CurrentCamera.CFrame.Position;

                        for _, v in ipairs(DeltaFramework.CS:GetTagged("Leaderboard")) do
                            if vector.magnitude(Position - v.Position) <= 50 and Target == v then
                                v772 = true;
                                break;
                            end;
                        end;
                    end;
                end;
            end;

            if v772 then
                return;
            end;
        end;

        local v773 = u770.Position.z * 2;

        if u27 and v773 < 0 then
            shared_Camera._Distance = shared_Camera.MinDistance;
            shared_Camera.Distance = shared_Camera.MinDistance;
            u27 = false;
            u72 = true;
            local _ = u31.FPSHipfire;
            u31.FPSHipfire = u31.ShouldUseFPSHipfireFirst(u31.GetFPSHipfireResult);
        else
            local v774 = u27;
            u27 = shared_Camera.Distance - v773 < shared_Camera.MinDistance;
            u72 = u27 ~= v774;

            if u72 then
                u93 = v774;
            end;

            if u27 then
                if u25 and (u26 or u31.TempAiming) and not u72 then
                    u31.FPSHipfire = not u31.FPSHipfire;
                end;

                shared_Camera._Distance = shared_Camera.MinDistance - 2;
                shared_Camera.Distance = shared_Camera.MinDistance - 2;
            else
                shared_Camera.Distance = shared_Camera.Distance - v773;
            end;
        end;

        if u94 and not u27 then
            for _, descendant in ipairs(u94:GetDescendants()) do
                if descendant.ClassName == "Motor6D" then
                    descendant.Part0 = nil;
                    descendant.Part1 = nil;
                    descendant.Enabled = false;
                elseif descendant.ClassName == "WeldConstraint" or (descendant.ClassName == "ManualWeld" or descendant.ClassName == "Weld") then
                    descendant.Part0 = nil;
                    descendant.Part1 = nil;
                    descendant.Enabled = false;
                elseif descendant.ClassName == "Trail" or descendant.ClassName == "Beam" then
                    descendant.Attachment0 = nil;
                    descendant.Attachment1 = nil;
                    descendant.Enabled = false;
                end;
            end;

            u94:Destroy();

            if u95 then
                for _, descendant in ipairs(u95:GetDescendants()) do
                    if descendant.ClassName == "Motor6D" then
                        descendant.Part0 = nil;
                        descendant.Part1 = nil;
                        descendant.Enabled = false;
                    elseif descendant.ClassName == "WeldConstraint" or (descendant.ClassName == "ManualWeld" or descendant.ClassName == "Weld") then
                        descendant.Part0 = nil;
                        descendant.Part1 = nil;
                        descendant.Enabled = false;
                    elseif descendant.ClassName == "Trail" or descendant.ClassName == "Beam" then
                        descendant.Attachment0 = nil;
                        descendant.Attachment1 = nil;
                        descendant.Enabled = false;
                    end;
                end;

                u95:Destroy();
            end;

            u94 = nil;
            u95 = nil;
            u31.FPSChangeTo = nil;
            WeaponUI.Hitmarker.Position = UDim2.new(0.5, 0, 0.5, 0);

            if u25 then
                local v775;

                if (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) < 30 then
                    if u27 then
                        v775 = u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65;
                    else
                        v775 = 50 - (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) / 10 or (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65);
                    end;
                else
                    v775 = u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65;
                end;

                shared_Camera.FOV = v775;
            end;

            FPSCharacter();
        end;

        local v776 = u27;

        if v776 then
            v776 = not ((u26 or u31.TempAiming) and u31.FPSHipfire or u14.Cache["NVG Aim Cant"] and u14.Cache["NVG Aim Cant"].IsPlaying);
        end;

        u58:SetFPS(v776);

        if u81 and (u26 or u31.TempAiming) and not u27 then
            u31.SetWeaponText(WeaponUI.ShoulderSwitch.Label, "Press <b><font color=\"rgb(255,89,89)\">" .. (u193 and DeltaFramework.UIS:GetStringForKeyCode(Enum.KeyCode.DPadUp) or "T") .. "</font></b> to switch shoulder");
            u31.SetWeaponText(WeaponUI.ShoulderSwitch.Label.Back, "Press <b><font color=\"rgb(100,0,0)\">" .. (u193 and DeltaFramework.UIS:GetStringForKeyCode(Enum.KeyCode.DPadUp) or "T") .. "</font></b> to switch shoulder");
            WeaponUI.ShoulderSwitch.Visible = true;
        else
            WeaponUI.ShoulderSwitch.Visible = false;
        end;

        if not (u25 or shared.FreeCam) then
            DeltaFramework.UIS.MouseIconEnabled = u82 and (not u27 or u31.CharacterViewing);
        end;

        u31.RefreshCameraVisibility();

        if u25 and (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) < 30 then
            for _, v in ipairs(u58.Objects) do
                v.Visible = not u27;

                if v.Visible and (v.ImageTransparency == 1 and DeltaFramework.PlayerGui.Utility.Version.Visible) then
                    v.ImageTransparency = 0;
                end;
            end;
        end;

        if u25 and ((u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) < 30 and (u26 or u31.TempAiming)) then
            WeaponUI.Sniper.Visible = u27;

            if WeaponUI.Sniper.Visible then
                shared_Camera.FOV = u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65;
            else
                shared_Camera.FOV = 50 - (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) / 10;
            end;

            if u193 then
                shared_Camera.Sensitivity = 0.2;
            elseif u24 == "Mobile" or DeltaFramework.UIS.PreferredInput == Enum.PreferredInput.Touch then
                shared_Camera.Sensitivity = 0.1;
            else
                shared_Camera.Sensitivity = 0.125;
            end;

            if u27 then
                shared_Camera.Sensitivity = shared_Camera.Sensitivity * 0.25;
            end;
        end;

        shared_Camera.Distance = math.clamp(shared_Camera.Distance, shared_Camera.MinDistance, shared_Camera.MaxDistance);
    elseif u770.UserInputType == Enum.UserInputType.Touch then
        if u31.ThumbstickInputs and u31.ThumbstickInputs[u770] then
            return;
        end;

        local u777 = nil;
        local v783 = (function(p778: vector) -- Line: 8862, Name: isInDynamicThumbstickArea
            -- upvalues: DeltaFramework (ref), u777 (ref)
            local TouchGui = DeltaFramework.PlayerGui:FindFirstChild("TouchGui");
            local v779;

            if TouchGui then
                v779 = TouchGui:FindFirstChild("TouchControlFrame");
            else
                v779 = TouchGui;
            end;

            local v780;

            if v779 then
                v780 = v779:FindFirstChild("DynamicThumbstickFrame");
            else
                v780 = v779;
            end;

            if (not v780 or v780.Visible) and v780 then
                v779 = v780;
            else
                if v779 then
                    v779 = v779:FindFirstChild("ClassicThumbstickFrame");
                end;

                if v779 then
                    u777 = true;
                end;
            end;

            if not v779 then
                return false;
            end;

            if not TouchGui.Enabled then
                return false;
            end;

            local AbsolutePosition = v779.AbsolutePosition;
            local v781 = AbsolutePosition + v779.AbsoluteSize;
            local v782;

            if p778.X >= AbsolutePosition.X and (p778.Y >= AbsolutePosition.Y and p778.X <= v781.X) then
                v782 = p778.Y <= v781.Y;
            else
                v782 = false;
            end;

            return v782;
        end)(u770.Position);

        local function isInMobileButton(p784: vector) -- Line: 8895
            -- upvalues: DeltaFramework (ref)
            local WeaponUI2 = DeltaFramework.PlayerGui:FindFirstChild("WeaponUI");

            if WeaponUI2 then
                WeaponUI2 = WeaponUI2:FindFirstChild("MobileButtons");
            end;

            if not WeaponUI2 then
                return false;
            end;

            for _, child in ipairs(WeaponUI2:GetChildren()) do
                if child.ClassName == "ImageButton" then
                    local AbsolutePosition = child.AbsolutePosition;
                    local v785 = AbsolutePosition + child.AbsoluteSize;

                    if p784.X >= AbsolutePosition.X and (p784.Y >= AbsolutePosition.Y and (p784.X <= v785.X and p784.Y <= v785.Y)) then
                        return true;
                    end;
                end;
            end;
        end;

        local function Pan(p786) -- Line: 8919
            -- upvalues: u771 (ref), u31 (ref), u770 (copy), u20 (ref), u67 (ref), u754 (ref), u755 (ref), u700 (ref), u756 (ref), u698 (ref), u1 (ref), DeltaFramework (ref), u183 (ref), u178 (ref), WeaponUI (ref)
            if u771 and not (u31.MobileControls and u31.MobileControls.Owns(u770)) and not (not u20("Shoot Toggle") and u67 or (shared.InMenu or (u754 or (u755 or (u700 or (u756 or (u698 or (u31.HoveringInteractionUI or shared.HoveringPrompt)))))))) then
                return;
            end;

            local v787 = next(u1) ~= nil;

            if not v787 then
                local Target = DeltaFramework.Mouse.Target;

                if Target and Target.Name == "Leaderboard" then
                    local workspace_CurrentCamera = workspace.CurrentCamera;

                    if workspace_CurrentCamera then
                        local Position = workspace_CurrentCamera.CFrame.Position;

                        for _, v in ipairs(DeltaFramework.CS:GetTagged("Leaderboard")) do
                            if vector.magnitude(Position - v.Position) <= 50 and Target == v then
                                v787 = true;
                                break;
                            end;
                        end;
                    end;
                end;
            end;

            if v787 then
                u183 = u178;

                return;
            end;

            if u771 and u770.Position.X <= WeaponUI.AbsoluteSize.X / 2 then
                return;
            end;

            if p786 then
                u183 = u183 + p786;
            end;
        end;

        local function Pinch(p788) -- Line: 8981
            -- upvalues: u31 (ref), workspace_GetAttribute (ref), Player (ref), u27 (ref), shared_Camera (ref), u72 (ref), u58 (ref), u26 (ref), u14 (ref), u93 (ref), u25 (ref), u94 (ref), u95 (ref), WeaponUI (ref), u81 (ref), u193 (ref), DeltaFramework (ref), u82 (ref), u24 (ref)
            if shared.InMenu or (u31.InAirVehicle or workspace_GetAttribute(workspace, "Waiting")) or (workspace_GetAttribute(workspace, "FPS_Only") or Player.Character and Player.Character:GetAttribute("087")) and (workspace.CurrentCamera.CameraSubject and workspace.CurrentCamera.CameraSubject.ClassName == "Humanoid") then
                return;
            end;

            local v789, v790;

            if p788 >= 0 then
                local math_abs_ret = math.abs(p788);
                v789 = math.min(2, math_abs_ret);

                if not v789 then
                    v790 = math.abs(p788);
                    v789 = -math.min(2, v790);
                end;
            else
                v790 = math.abs(p788);
                v789 = -math.min(2, v790);
            end;

            if u27 and v789 > 0 then
                if u31.MobilePinchCheck then
                    if (u31.PanInputCount or 0) > 1 then
                        shared_Camera._Distance = shared_Camera.MaxDistance;
                        shared_Camera.Distance = shared_Camera.MaxDistance;
                        u27 = false;
                        u72 = true;
                        local FPSHipfire = u31.FPSHipfire;
                        u31.FPSHipfire = u31.ShouldUseFPSHipfireFirst(u31.GetFPSHipfireResult);

                        if u31.FPSHipfire ~= FPSHipfire then
                            local v791 = u27;

                            if v791 then
                                v791 = not ((u26 or u31.TempAiming) and u31.FPSHipfire or u14.Cache["NVG Aim Cant"] and u14.Cache["NVG Aim Cant"].IsPlaying);
                            end;

                            u58:SetFPS(v791);
                        end;
                    end;

                    u31.MobilePinchCheck = nil;
                    u31.MobilePinchCheckStart = nil;
                elseif not u31.MobilePinchCheckStart then
                    u31.MobilePinchCheckStart = true;
                    task.delay(0.35, function() -- Line: 9010
                        -- upvalues: u31 (ref)
                        u31.MobilePinchCheck = true;
                        task.wait(0.1);

                        if u31.MobilePinchCheckStart then
                            u31.MobilePinchCheck = nil;
                            u31.MobilePinchCheckStart = nil;
                        end;
                    end);
                end;
            else
                local v792 = u27;
                u27 = shared_Camera.Distance - v789 < shared_Camera.MinDistance;
                u72 = u27 ~= v792;

                if u72 then
                    u93 = v792;
                end;

                if u27 then
                    if u25 and (u26 or u31.TempAiming) and not u72 then
                        u31.FPSHipfire = not u31.FPSHipfire;
                        local v793 = u27;

                        if v793 then
                            v793 = not ((u26 or u31.TempAiming) and u31.FPSHipfire or u14.Cache["NVG Aim Cant"] and u14.Cache["NVG Aim Cant"].IsPlaying);
                        end;

                        u58:SetFPS(v793);
                    end;

                    shared_Camera._Distance = shared_Camera.MinDistance - 2;
                    shared_Camera.Distance = shared_Camera.MinDistance - 2;
                else
                    shared_Camera.Distance = shared_Camera.Distance - v789;
                end;
            end;

            if u94 and not u27 then
                for _, descendant in ipairs(u94:GetDescendants()) do
                    if descendant.ClassName == "Motor6D" then
                        descendant.Part0 = nil;
                        descendant.Part1 = nil;
                        descendant.Enabled = false;
                    elseif descendant.ClassName == "WeldConstraint" or (descendant.ClassName == "ManualWeld" or descendant.ClassName == "Weld") then
                        descendant.Part0 = nil;
                        descendant.Part1 = nil;
                        descendant.Enabled = false;
                    elseif descendant.ClassName == "Trail" or descendant.ClassName == "Beam" then
                        descendant.Attachment0 = nil;
                        descendant.Attachment1 = nil;
                        descendant.Enabled = false;
                    end;
                end;

                u94:Destroy();

                for _, descendant in ipairs(u95:GetDescendants()) do
                    if descendant.ClassName == "Motor6D" then
                        descendant.Part0 = nil;
                        descendant.Part1 = nil;
                        descendant.Enabled = false;
                    elseif descendant.ClassName == "WeldConstraint" or (descendant.ClassName == "ManualWeld" or descendant.ClassName == "Weld") then
                        descendant.Part0 = nil;
                        descendant.Part1 = nil;
                        descendant.Enabled = false;
                    elseif descendant.ClassName == "Trail" or descendant.ClassName == "Beam" then
                        descendant.Attachment0 = nil;
                        descendant.Attachment1 = nil;
                        descendant.Enabled = false;
                    end;
                end;

                u95:Destroy();
                u94 = nil;
                u95 = nil;
                u31.FPSChangeTo = nil;
                WeaponUI.Hitmarker.Position = UDim2.new(0.5, 0, 0.5, 0);

                if u25 then
                    local v794;

                    if (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) < 30 then
                        if u27 then
                            v794 = u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65;
                        else
                            v794 = 50 - (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) / 10 or (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65);
                        end;
                    else
                        v794 = u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65;
                    end;

                    shared_Camera.FOV = v794;
                end;

                FPSCharacter();
            end;

            local v795 = u27;

            if v795 then
                v795 = not ((u26 or u31.TempAiming) and u31.FPSHipfire or u14.Cache["NVG Aim Cant"] and u14.Cache["NVG Aim Cant"].IsPlaying);
            end;

            u58:SetFPS(v795);

            if u81 and (u26 or u31.TempAiming) and not u27 then
                u31.SetWeaponText(WeaponUI.ShoulderSwitch.Label, "Press <b><font color=\"rgb(255,89,89)\">" .. (u193 and DeltaFramework.UIS:GetStringForKeyCode(Enum.KeyCode.DPadUp) or "T") .. "</font></b> to switch shoulder");
                u31.SetWeaponText(WeaponUI.ShoulderSwitch.Label.Back, "Press <b><font color=\"rgb(100,0,0)\">" .. (u193 and DeltaFramework.UIS:GetStringForKeyCode(Enum.KeyCode.DPadUp) or "T") .. "</font></b> to switch shoulder");
                WeaponUI.ShoulderSwitch.Visible = true;
            else
                WeaponUI.ShoulderSwitch.Visible = false;
            end;

            if not (u25 or shared.FreeCam) then
                DeltaFramework.UIS.MouseIconEnabled = u82 and (not u27 or u31.CharacterViewing);
            end;

            u31.RefreshCameraVisibility();

            if u25 and (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) < 30 then
                for _, v in ipairs(u58.Objects) do
                    v.Visible = not u27;

                    if v.Visible and (v.ImageTransparency == 1 and DeltaFramework.PlayerGui.Utility.Version.Visible) then
                        v.ImageTransparency = 0;
                    end;
                end;
            end;

            if u25 and ((u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) < 30 and (u26 or u31.TempAiming)) then
                WeaponUI.Sniper.Visible = u27;

                if WeaponUI.Sniper.Visible then
                    shared_Camera.FOV = u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65;
                else
                    shared_Camera.FOV = 50 - (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) / 10;
                end;

                if u193 then
                    shared_Camera.Sensitivity = 0.2;
                elseif u24 == "Mobile" or DeltaFramework.UIS.PreferredInput == Enum.PreferredInput.Touch then
                    shared_Camera.Sensitivity = 0.1;
                else
                    shared_Camera.Sensitivity = 0.125;
                end;

                if u27 then
                    shared_Camera.Sensitivity = shared_Camera.Sensitivity * 0.25;
                end;
            end;

            shared_Camera.Distance = math.clamp(shared_Camera.Distance, shared_Camera.MinDistance, shared_Camera.MaxDistance);
        end;

        if u771 and (u31.MobileInputs and u31.MobileInputs[u770] or u31.MobileControls and u31.MobileControls.Owns(u770)) then
            u771 = false;
        end;

        if u771 then
            if u700 then
                u771 = nil;
            elseif v783 then
                u771 = nil;
            end;
        end;

        if u699 then
            u771 = true;
        end;

        if u770.UserInputState == Enum.UserInputState.Change then
            if u770 == u31.DynamicThumbstickInput then
                return;
            end;

            if u770 == u31.JumpButtonInput then
                return;
            end;

            if not (u31.MobileInputs and u31.MobileInputs[u770]) then
                return;
            end;

            local v796 = u31.PanInputCount or 0;
            local v797 = u67 and 3 or 2;

            if u26 or u31.TempAiming then
                v797 = v797 + 1;
            end;

            if v796 == v797 and not (u25 and shared.TouchingMobileControl) then
                if u31.MobileInputs then
                    local v798 = {};

                    for i, v in pairs(u31.MobileInputs) do
                        if v then
                            table.insert(v798, i);
                        end;
                    end;

                    if #v798 >= 2 then
                        local vector_magnitude_ret = vector.magnitude(v798[1].Position - v798[2].Position);

                        if u31.PinchDiameter then
                            Pinch((vector_magnitude_ret - u31.PinchDiameter) * 0.1);
                        end;

                        u31.PinchDiameter = vector_magnitude_ret;
                    else
                        Pinch(0.25);
                    end;
                else
                    Pinch(0.25);
                end;
            elseif v796 > 0 then
                Pan(u770.Delta * 10);
            else
                u31.PinchDiameter = nil;
            end;
        end;
    elseif u770.UserInputType == Enum.UserInputType.Gamepad1 and u770.KeyCode == Enum.KeyCode.Thumbstick1 then
        local Position = u770.Position;

        if vector.magnitude(Position) ~= 0 then
            u31.ResetArrowInput();
        end;

        u31.GamepadSprint:SetMagnitude((u770.UserInputState == Enum.UserInputState.Cancel and true or u770.UserInputState == Enum.UserInputState.End) and 0 or vector.magnitude(Position));
        u31.UpdateGamepadRun();
    elseif u770.UserInputType == Enum.UserInputType.Gamepad1 and u770.KeyCode == Enum.KeyCode.Thumbstick2 then
        local Position = u770.Position;

        if u770.UserInputState == Enum.UserInputState.Cancel or u770.UserInputState == Enum.UserInputState.End then
            u184 = u178;

            return;
        end;

        if u31.GamepadService.GamepadCursorEnabled then
            u184 = u178;

            return;
        end;

        if vector.magnitude(Position) >= 0.2 then
            local v799 = vector.magnitude(Position) * 15;
            u184 = Vector3_new(Position.x * v799, -Position.y * v799, Position.z * v799);
        else
            u184 = u178;
        end;
    end;
end);

function ProcessMobile(p800, p801)
    -- upvalues: u699 (ref), u31 (copy), u653 (ref), u26 (ref), u25 (ref), u27 (ref), shared_Camera (copy), u72 (ref), u58 (copy), u14 (copy), u93 (ref), u94 (ref), u95 (ref), WeaponUI (copy), u81 (ref), u24 (ref), DeltaFramework (copy), u193 (ref), u82 (ref), u69 (ref), u191 (ref), u67 (ref), u657 (ref), u654 (ref), u655 (ref), u656 (ref), u68 (ref), MobileButtons (copy), Color3_fromRGB (copy), Color3_new (copy), u23 (copy), l_Content (copy), Vector3_new (copy), u70 (ref), TargetExtend (copy), u12 (ref), Mode (copy), Player (copy)
    if not p801 and (u699 or (u31.CanMoveControls or (shared.InMenu or shared.PlatformModalActive))) then
        return;
    end;

    if p800 == "AimButton" then
        if u653 then
            u31.Release3008(false);

            return;
        end;

        SetRun(false, true);
        SetAim(not u26);

        if not u25 then
            if u27 then
                shared_Camera._Distance = 12;
                shared_Camera.Distance = 12;
                u27 = false;
                u72 = true;
                local FPSHipfire = u31.FPSHipfire;
                u31.FPSHipfire = u31.ShouldUseFPSHipfireFirst(u31.GetFPSHipfireResult);

                if u31.FPSHipfire ~= FPSHipfire then
                    local v802 = u27;

                    if v802 then
                        v802 = not ((u26 or u31.TempAiming) and u31.FPSHipfire or u14.Cache["NVG Aim Cant"] and u14.Cache["NVG Aim Cant"].IsPlaying);
                    end;

                    u58:SetFPS(v802);
                end;
            else
                if u27 then
                    u31.FPSHipfire = not u31.FPSHipfire;
                    local v803 = u27;

                    if v803 then
                        v803 = not ((u26 or u31.TempAiming) and u31.FPSHipfire or u14.Cache["NVG Aim Cant"] and u14.Cache["NVG Aim Cant"].IsPlaying);
                    end;

                    u58:SetFPS(v803);
                end;

                u27 = true;
                u72 = true;
                shared_Camera._Distance = shared_Camera.MinDistance - 2;
                shared_Camera.Distance = shared_Camera.MinDistance - 2;
            end;

            if u72 then
                u93 = not u27;
            end;

            if u94 and not u27 then
                for _, descendant in ipairs(u94:GetDescendants()) do
                    if descendant.ClassName == "Motor6D" then
                        descendant.Part0 = nil;
                        descendant.Part1 = nil;
                        descendant.Enabled = false;
                    elseif descendant.ClassName == "WeldConstraint" or (descendant.ClassName == "ManualWeld" or descendant.ClassName == "Weld") then
                        descendant.Part0 = nil;
                        descendant.Part1 = nil;
                        descendant.Enabled = false;
                    elseif descendant.ClassName == "Trail" or descendant.ClassName == "Beam" then
                        descendant.Attachment0 = nil;
                        descendant.Attachment1 = nil;
                        descendant.Enabled = false;
                    end;
                end;

                u94:Destroy();

                for _, descendant in ipairs(u95:GetDescendants()) do
                    if descendant.ClassName == "Motor6D" then
                        descendant.Part0 = nil;
                        descendant.Part1 = nil;
                        descendant.Enabled = false;
                    elseif descendant.ClassName == "WeldConstraint" or (descendant.ClassName == "ManualWeld" or descendant.ClassName == "Weld") then
                        descendant.Part0 = nil;
                        descendant.Part1 = nil;
                        descendant.Enabled = false;
                    elseif descendant.ClassName == "Trail" or descendant.ClassName == "Beam" then
                        descendant.Attachment0 = nil;
                        descendant.Attachment1 = nil;
                        descendant.Enabled = false;
                    end;
                end;

                u95:Destroy();
                u94 = nil;
                u95 = nil;
                u31.FPSChangeTo = nil;
                WeaponUI.Hitmarker.Position = UDim2.new(0.5, 0, 0.5, 0);

                if u25 then
                    local v804;

                    if (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) < 30 then
                        if u27 then
                            v804 = u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65;
                        else
                            v804 = 50 - (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) / 10 or (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65);
                        end;
                    else
                        v804 = u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65;
                    end;

                    shared_Camera.FOV = v804;
                end;

                FPSCharacter();
            end;

            local v805 = u27;

            if v805 then
                v805 = not ((u26 or u31.TempAiming) and u31.FPSHipfire or u14.Cache["NVG Aim Cant"] and u14.Cache["NVG Aim Cant"].IsPlaying);
            end;

            u58:SetFPS(v805);

            if u81 and (u26 or u31.TempAiming) and not (u27 or (u24 == "Mobile" or DeltaFramework.UIS.PreferredInput == Enum.PreferredInput.Touch)) then
                u31.SetWeaponText(WeaponUI.ShoulderSwitch.Label, "Press <b><font color=\"rgb(255,89,89)\">" .. (u193 and DeltaFramework.UIS:GetStringForKeyCode(Enum.KeyCode.DPadUp) or "T") .. "</font></b> to switch shoulder");
                u31.SetWeaponText(WeaponUI.ShoulderSwitch.Label.Back, "Press <b><font color=\"rgb(100,0,0)\">" .. (u193 and DeltaFramework.UIS:GetStringForKeyCode(Enum.KeyCode.DPadUp) or "T") .. "</font></b> to switch shoulder");
                WeaponUI.ShoulderSwitch.Visible = true;
            else
                WeaponUI.ShoulderSwitch.Visible = false;
            end;

            if not (u25 or shared.FreeCam) then
                DeltaFramework.UIS.MouseIconEnabled = u82 and (not u27 or u31.CharacterViewing);
            end;

            u31.RefreshCameraVisibility();

            if u25 and (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) < 30 then
                for _, v in ipairs(u58.Objects) do
                    v.Visible = not u27;

                    if v.Visible and (v.ImageTransparency == 1 and DeltaFramework.PlayerGui.Utility.Version.Visible) then
                        v.ImageTransparency = 0;
                    end;
                end;
            end;

            if u25 and ((u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) < 30 and (u26 or u31.TempAiming)) then
                WeaponUI.Sniper.Visible = u27;

                if WeaponUI.Sniper.Visible then
                    shared_Camera.FOV = u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65;
                else
                    shared_Camera.FOV = 50 - (u25.Obj and u25.Obj.Name == "Minigun" and 60 or 65) / 10;
                end;

                if u193 then
                    shared_Camera.Sensitivity = 0.2;
                elseif u24 == "Mobile" or DeltaFramework.UIS.PreferredInput == Enum.PreferredInput.Touch then
                    shared_Camera.Sensitivity = 0.1;
                else
                    shared_Camera.Sensitivity = 0.125;
                end;

                if u27 then
                    shared_Camera.Sensitivity = shared_Camera.Sensitivity * 0.25;
                end;
            end;

            shared_Camera.Distance = math.clamp(shared_Camera.Distance, shared_Camera.MinDistance, shared_Camera.MaxDistance);
        end;
    else
        if p800 == "RunButton" then
            u31.UsedMobileRunButton = true;
            local v806 = not u69;

            if v806 then
                u191 = false;
                u31.MobileShootLoopId = (u31.MobileShootLoopId or 0) + 1;
                u67 = false;
                SetAim(false);
            end;

            SetRun(v806);

            return;
        end;

        if p800 == "ReloadButton" then
            if not u653 then
                Reload();

                return;
            end;

            if u657 == 0 then
                u654 = u654 + 22.5;

                return;
            end;

            if u657 == 1 then
                u655 = u655 + 22.5;

                return;
            end;

            u656 = u656 + 22.5;

            return;
        end;

        if p800 == "CrouchButton" then
            SetCrouch(not u68);

            return;
        end;

        if p800 == "ShoulderSwitchButton" and u25 then
            u81 = not u81;

            if u81 then
                MobileButtons.ShoulderSwitchButton.ImageColor3 = Color3_fromRGB(191, 191, 191);
                MobileButtons.ShoulderSwitchButton.ActionIcon.ImageColor3 = Color3_fromRGB(32, 32, 32);
                MobileButtons.ShoulderSwitchButton.ActionIcon.ImageTransparency = 0;
                MobileButtons.ShoulderSwitchButton.ActionTitle.TextColor3 = Color3_fromRGB(32, 32, 32);
            else
                MobileButtons.ShoulderSwitchButton.ImageColor3 = Color3_new(0, 0, 0);
                MobileButtons.ShoulderSwitchButton.ActionIcon.ImageColor3 = u23;
                MobileButtons.ShoulderSwitchButton.ActionIcon.ImageTransparency = 0.5;
                MobileButtons.ShoulderSwitchButton.ActionTitle.TextColor3 = u23;
            end;

            WeaponUI.ShoulderSwitch.Visible = false;

            if u81 then
                WeaponUI:WaitForChild("MobileButtons"):WaitForChild("ShoulderSwitchButton"):WaitForChild("ActionIcon").ImageContent = l_Content.fromUri("rbxassetid://16458691336");
            else
                WeaponUI:WaitForChild("MobileButtons"):WaitForChild("ShoulderSwitchButton"):WaitForChild("ActionIcon").ImageContent = l_Content.fromUri("rbxassetid://16458689092");
            end;

            if not u27 then
                shared_Camera.LookOffset = Vector3_new(-shared_Camera.LookOffset.x, shared_Camera.LookOffset.y, shared_Camera.LookOffset.z);
            end;
        elseif u25 then
            if not u70 then
                if not p801 then
                    SetRun(false, true);
                end;

                if p801 then
                    u67 = false;
                    u58:Extend(TargetExtend);
                    u14:Stop((u25.Pistol or u25.Shotgun) and "FirePistol" or "Fire");

                    return;
                end;

                u67 = not u67;

                if not u67 then
                    u31.TempAiming = nil;
                    SetAim("temp");
                    u58:Extend(TargetExtend);
                    u14:Stop((u25.Pistol or u25.Shotgun) and "FirePistol" or "Fire");

                    return;
                end;

                if not u31.TempAiming then
                    u31.TempAiming = true;
                    SetAim("temp");
                end;
            end;
        else
            if u12 and (u12:HasTag("087Instance") or Mode.Value == "Infection" and (Player.Team and Player.Team.Name == "SCP-008")) and tick() - (u31.ZombieAttack or 0) >= 1.5 then
                u31.ZombieAttack = tick();
                u14:Play("ZombieAttack");

                return;
            end;

            if Mode.Value == "SCP-3008" and u653 then
                if u657 + 1 > 2 then
                    u657 = 0;

                    return;
                end;

                u657 = u657 + 1;
            end;
        end;
    end;
end;

u31.MobileControls = require(DeltaFramework.ReplicatedStorage.Utility.Function:WaitForChild("MobileControlInput")).New(MobileButtons, {
    Input = DeltaFramework.UIS,
    Run = DeltaFramework.RunService,
    Clock = os.clock,
    TouchTargets = require(DeltaFramework.ReplicatedStorage.Utility.Function:WaitForChild("TouchTargets")),

    IsActive = function() -- Line: 9532, Name: IsActive
        -- upvalues: Player (copy)
        local v807 = not (shared.InMenu or shared.PlatformModalActive);

        if v807 then
            local v808 = Player.Character and Player.Character:GetAttribute("OnboardingReturnPending");
            v807 = not v808;
        end;

        return v807;
    end,

    Character = function() -- Line: 9535, Name: Character
        -- upvalues: Player (copy)
        return Player.Character;
    end,

    RetainOutside = function(p809) -- Line: 9538, Name: RetainOutside
        -- upvalues: u31 (copy), u699 (ref)
        local v810;

        if p809.Name == "ShootButton" then
            v810 = not u31.CanMoveControls and not u699;
        else
            v810 = false;
        end;

        return v810;
    end,

    Context = function(p811) -- Line: 9541, Name: Context
        -- upvalues: u12 (ref), u25 (ref)
        if p811.Name == "ShootButton" then
            local v812 = u12 and u12:FindFirstChildOfClass("Humanoid");

            return v812 and (v812.Health > 0 and (u25 and u25.Obj)) or nil;
        end;
    end,

    CanActivate = function(p813, p814) -- Line: 9547, Name: CanActivate
        -- upvalues: u31 (copy)
        return not u31.CanMoveControls or ((p814 < 0.75 or p813.Name == "ControlsLockButton") and true or p813.Name == "ResetButton");
    end
});
script.Destroying:Connect(u31.MobileControls.Destroy);
u31.MobileControls.Get(MobileButtons:WaitForChild("AimButton")).Activated:Connect(function() -- Line: 9554
    ProcessMobile("AimButton");
end);
u31.MobileControls.Get(MobileButtons:WaitForChild("ReloadButton")).Activated:Connect(function() -- Line: 9555
    ProcessMobile("ReloadButton");
end);

function u31.BeginMobileShoot(p815) -- Line: 9556
    -- upvalues: u31 (copy), u699 (ref), u191 (ref), u20 (copy), u25 (ref), u70 (ref), u67 (ref)
    if u31.CanMoveControls or u699 then
        return;
    end;

    if p815 and p815.UserInputType == Enum.UserInputType.Touch then
        u31.MobileInputs = u31.MobileInputs or {};

        if not u31.MobileInputs[p815] then
            u31.PanInputCount = math.max(0, (u31.PanInputCount or 0) + 1);
        end;

        u31.MobileInputs[p815] = true;
        u31.MobilePosition = p815.Position;
    end;

    local v816 = u191;
    u191 = true;

    if not u20("Shoot Toggle") then
        if not v816 then
            task.spawn(function() -- Line: 9577
                -- upvalues: u31 (ref), u191 (ref), u25 (ref), u70 (ref), u67 (ref)
                u31.MobileShootLoopId = (u31.MobileShootLoopId or 0) + 1;
                local MobileShootLoopId = u31.MobileShootLoopId;

                while u191 and u31.MobileShootLoopId == MobileShootLoopId do
                    task.wait();

                    if not u191 or u31.MobileShootLoopId ~= MobileShootLoopId then
                        break;
                    end;

                    if u191 and (u25 and not (u70 or u31.TempAiming)) then
                        u31.TempAiming = true;
                        SetAim("temp");

                        if not u67 then
                            if u25 and u25.Pistol then
                                HandleShot();
                            else
                                u67 = true;
                            end;
                        end;
                    end;
                end;
            end);
        end;

        if u25 and not (u70 or u31.TempAiming) then
            u31.TempAiming = true;
            SetAim("temp");
        end;

        ProcessMobile("ShootButton");
    end;
end;

u31.MobileControls.Get(MobileButtons:WaitForChild("ShootButton")).Pressed:Connect(u31.BeginMobileShoot);
u31.MobileControls.Get(MobileButtons:WaitForChild("ShootButton")).Released:Connect(function(p817) -- Line: 9618
    -- upvalues: u191 (ref), u20 (copy), u31 (copy)
    u191 = false;

    if p817 or not u20("Shoot Toggle") then
        u31.TempAiming = nil;
        SetAim("temp");
        ProcessMobile("ShootButton", true);
    end;
end);
u31.MobileControls.Get(MobileButtons:WaitForChild("ShootButton")).Activated:Connect(function() -- Line: 9627
    -- upvalues: u20 (copy)
    if u20("Shoot Toggle") then
        ProcessMobile("ShootButton");

        return;
    end;

    ProcessMobile("ShootButton", true);
end);
u31.MobileControls.Get(MobileButtons:WaitForChild("RunButton")).Pressed:Connect(function() -- Line: 9628
    ProcessMobile("RunButton");
end);
u31.MobileControls.Get(MobileButtons:WaitForChild("CrouchButton")).Activated:Connect(function() -- Line: 9629
    ProcessMobile("CrouchButton");
end);
u31.MobileControls.Get(MobileButtons:WaitForChild("ShoulderSwitchButton")).Activated:Connect(function() -- Line: 9630
    ProcessMobile("ShoulderSwitchButton");
end);
u31.MobileControls.Get(MobileButtons:WaitForChild("SpearThrowButton")).Activated:Connect(function() -- Line: 9631
    if shared.ThrowSpearAction then
        shared.ThrowSpearAction();
    end;
end);
u31.MobileControls.Get(MobileButtons:WaitForChild("SCP3008XButton")).Activated:Connect(function() -- Line: 9635
    -- upvalues: u657 (ref), u654 (ref)
    u657 = 0;
    u654 = u654 + 22.5;
end);
u31.MobileControls.Get(MobileButtons:WaitForChild("SCP3008YButton")).Activated:Connect(function() -- Line: 9636
    -- upvalues: u657 (ref), u655 (ref)
    u657 = 1;
    u655 = u655 + 22.5;
end);
u31.MobileControls.Get(MobileButtons:WaitForChild("SCP3008ZButton")).Activated:Connect(function() -- Line: 9637
    -- upvalues: u657 (ref), u656 (ref)
    u657 = 2;
    u656 = u656 + 22.5;
end);
local u818 = DeltaFramework.TweenService:Create(MobileButtons:WaitForChild("ControlsLockButton"), TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, -1, true), {
    ImageColor3 = Color3_fromRGB(191, 0, 0)
});
u31.MobileControls.Get(MobileButtons:WaitForChild("ControlsLockButton")).Activated:Connect(function() -- Line: 9641
    -- upvalues: u31 (copy), MobileButtons (copy), u818 (copy), Color3_fromRGB (copy), u25 (ref), Mode (copy), Player (copy)
    if u31.CanMoveControls then
        MobileButtons.ControlsLockButton.ActionTitle.Text = "Unlock Buttons";
        u818:Cancel();
        MobileButtons.ControlsLockButton.ImageColor3 = Color3_fromRGB(191, 191, 191);

        if not u25 then
            if Mode.Value == "Infection" and (Player.Team and Player.Team.Name == "Beta-7") and true or Mode.Value ~= "Infection" then
                MobileButtons:WaitForChild("ShootButton").Position = u31.MobileButtonScaling.Position(1.65, -52, 0.1, -65);
            end;

            MobileButtons:WaitForChild("ShoulderSwitchButton").Position = u31.MobileButtonScaling.Position(2.65, -100, 0.1, -55);
            MobileButtons:WaitForChild("AimButton").Position = u31.MobileButtonScaling.Position(1.65, -50, 0.1, -115);
            MobileButtons:WaitForChild("ReloadButton").Position = u31.MobileButtonScaling.Position(1.65, 10, 0.1, -115);
        end;
    else
        MobileButtons.ControlsLockButton.ActionTitle.Text = "Lock Buttons";
        u818:Play();
        MobileButtons:WaitForChild("AimButton").Position = shared.AimButtonPosition or u31.MobileButtonScaling.Position(0.65, -50, 0.1, -115);
        MobileButtons:WaitForChild("ReloadButton").Position = shared.ReloadButtonPosition or u31.MobileButtonScaling.Position(0.65, 10, 0.1, -115);
        MobileButtons:WaitForChild("ShootButton").Position = shared.ShootButtonPosition or u31.MobileButtonScaling.Position(0.65, -52, 0.1, -65);
        MobileButtons:WaitForChild("ShoulderSwitchButton").Position = shared.ShoulderSwitchButtonPosition or u31.MobileButtonScaling.Position(0.65, -100, 0.1, -55);
    end;

    u31.CanMoveControls = not u31.CanMoveControls;
    MobileButtons.ResetButton.Position = u31.MobileButtonScaling.Position(0.65, -110, 0.1, 55);
    MobileButtons.ResetButton.Visible = u31.CanMoveControls;
end);
u31.MobileControls.Get(MobileButtons:WaitForChild("ResetButton")).Activated:Connect(function() -- Line: 9675
    -- upvalues: u699 (ref), Player (copy), MobileButtons (copy), Mode (copy), u31 (copy), u685 (copy)
    if u699 then
        return;
    end;

    shared.AimButtonPosition = nil;
    shared.ReloadButtonPosition = nil;
    shared.ShootButtonPosition = nil;
    shared.RunButtonPosition = nil;
    shared.CrouchButtonPosition = nil;
    shared.InteractButtonPosition = nil;
    shared.SpearThrowButtonPosition = nil;
    shared.ShoulderSwitchButtonPosition = nil;
    shared.ControlsLockButtonPosition = nil;
    shared.ResetButtonPosition = nil;
    local v819 = Player.Character and Player.Character:FindFirstChild("CurrentAmmo", true);
    MobileButtons:WaitForChild("AimButton").Position = (v819 or Mode.Value == "SCP-3008") and u31.MobileButtonScaling.Position(0.65, -50, 0.1, -115) or u31.MobileButtonScaling.Position(1.65, -50, 0.1, -115);
    MobileButtons:WaitForChild("ReloadButton").Position = v819 and u31.MobileButtonScaling.Position(0.65, 10, 0.1, -115) or u31.MobileButtonScaling.Position(1.65, 10, 0.1, -115);
    MobileButtons:WaitForChild("ShootButton").Position = v819 and u31.MobileButtonScaling.Position(0.65, -52, 0.1, -65) or u31.MobileButtonScaling.Position(1.65, -52, 0.1, -65);
    MobileButtons:WaitForChild("RunButton").Position = u31.MobileButtonScaling.Position(0.65, 10, 0.1, -55);
    MobileButtons:WaitForChild("CrouchButton").Position = u31.MobileButtonScaling.Position(0.65, -50, 0.1, 5);
    MobileButtons:WaitForChild("InteractButton").Position = u31.MobileButtonScaling.Position(0.65, 10, 0.1, 5);
    MobileButtons:WaitForChild("SpearThrowButton").Position = u31.MobileButtonScaling.Position(0.65, -110, 0.1, -115);
    MobileButtons:WaitForChild("ShoulderSwitchButton").Position = v819 and u31.MobileButtonScaling.Position(0.65, -100, 0.1, -55) or u31.MobileButtonScaling.Position(2.65, -100, 0.1, -55);
    MobileButtons.ControlsLockButton.Position = u31.MobileButtonScaling.Position(0.65, -110, 0.1, 5);
    MobileButtons.ResetButton.Position = u31.MobileButtonScaling.Position(0.65, -110, 0.1, 55);
    local v820 = { "AimButtonPosition", "ReloadButtonPosition", "ShootButtonPosition", "RunButtonPosition", "CrouchButtonPosition", "ShoulderSwitchButtonPosition", "InteractButtonPosition", "SpearThrowButtonPosition" };
    local v821 = {};

    for i = 1, #v820 do
        local v822;

        if shared[v820[i]] then
            table.insert(v821, shared[v820[i]].X.Offset);
            table.insert(v821, shared[v820[i]].Y.Offset);
            v822 = i;
        else
            table.insert(v821, "");
            table.insert(v821, "");
            v822 = i;
        end;
    end;

    u685:FireServer(v821);
end);
task.spawn(function() -- Line: 9728
    -- upvalues: u31 (copy), MobileButtons (copy), u20 (copy), u699 (ref), Color3_fromRGB (copy), u769 (ref), u183 (ref), u178 (copy), u184 (ref), u685 (copy), u26 (ref), u68 (ref), u69 (ref), u81 (ref), Color3_new (copy), u23 (copy), u191 (ref), u24 (ref), DeltaFramework (copy)
    local MobileButtonScaling = u31.MobileButtonScaling;
    local u823 = nil;
    local u824 = {};
    local u825 = false;
    local u826 = false;

    local function ResizeButtons(p827) -- Line: 9735
        -- upvalues: u826 (ref), MobileButtons (ref), MobileButtonScaling (copy), u20 (ref)
        if u826 or not MobileButtons.Parent then
            return;
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            MobileButtonScaling.Apply(MobileButtons, type(p827) == "number" and p827 and p827 or u20("Mobile Buttons Scale"), workspace_CurrentCamera.ViewportSize);
        end;
    end;

    local function QueueResize() -- Line: 9747
        -- upvalues: u825 (ref), u826 (ref), u699 (ref), MobileButtons (ref), MobileButtonScaling (copy), u20 (ref)
        if u825 or u826 then
            return;
        end;

        u825 = true;
        task.defer(function() -- Line: 9753
            -- upvalues: u825 (ref), u699 (ref), u826 (ref), MobileButtons (ref), MobileButtonScaling (ref), u20 (ref)
            u825 = false;

            if not (u699 or u826) then
                if not MobileButtons.Parent then
                    return;
                end;

                local workspace_CurrentCamera = workspace.CurrentCamera;

                if workspace_CurrentCamera then
                    MobileButtonScaling.Apply(MobileButtons, u20("Mobile Buttons Scale"), workspace_CurrentCamera.ViewportSize);
                end;
            end;
        end);
    end;

    local function BindCamera() -- Line: 9762
        -- upvalues: u823 (ref), QueueResize (copy), u826 (ref), MobileButtons (ref), MobileButtonScaling (copy), u20 (ref)
        if u823 then
            u823:Disconnect();
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            u823 = workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(QueueResize);
        end;

        if not u826 then
            if not MobileButtons.Parent then
                return;
            end;

            local workspace_CurrentCamera2 = workspace.CurrentCamera;

            if workspace_CurrentCamera2 then
                MobileButtonScaling.Apply(MobileButtons, u20("Mobile Buttons Scale"), workspace_CurrentCamera2.ViewportSize);
            end;
        end;
    end;

    local v828 = u20("GetSignal");
    table.insert(u824, v828:Connect(function(p829, p830) -- Line: 9776
        -- upvalues: u826 (ref), MobileButtons (ref), MobileButtonScaling (copy), u20 (ref)
        if p829 == "Mobile Buttons Scale" and not u826 then
            if not MobileButtons.Parent then
                return;
            end;

            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                MobileButtonScaling.Apply(MobileButtons, type(p830) == "number" and p830 and p830 or u20("Mobile Buttons Scale"), workspace_CurrentCamera.ViewportSize);
            end;
        end;
    end));
    local PropertyChangedSignal = workspace:GetPropertyChangedSignal("CurrentCamera");
    table.insert(u824, PropertyChangedSignal:Connect(BindCamera));
    local PropertyChangedSignal2 = MobileButtons:GetPropertyChangedSignal("AbsoluteSize");
    table.insert(u824, PropertyChangedSignal2:Connect(QueueResize));
    local PropertyChangedSignal3 = MobileButtons:GetPropertyChangedSignal("AbsolutePosition");
    table.insert(u824, PropertyChangedSignal3:Connect(QueueResize));

    local function WatchButton(p831) -- Line: 9785
        -- upvalues: u824 (copy), QueueResize (copy), u825 (ref), u826 (ref), u699 (ref), MobileButtons (ref), MobileButtonScaling (copy), u20 (ref)
        if not p831:IsA("ImageButton") then
            return;
        end;

        local PropertyChangedSignal4 = p831:GetPropertyChangedSignal("Visible");
        table.insert(u824, PropertyChangedSignal4:Connect(QueueResize));
        local PropertyChangedSignal5 = p831:GetPropertyChangedSignal("Position");
        table.insert(u824, PropertyChangedSignal5:Connect(QueueResize));
        local PropertyChangedSignal6 = p831:GetPropertyChangedSignal("AbsoluteSize");
        table.insert(u824, PropertyChangedSignal6:Connect(QueueResize));

        if not u825 then
            if u826 then
                return;
            end;

            u825 = true;
            task.defer(function() -- Line: 9753
                -- upvalues: u825 (ref), u699 (ref), u826 (ref), MobileButtons (ref), MobileButtonScaling (ref), u20 (ref)
                u825 = false;

                if not (u699 or u826) then
                    if not MobileButtons.Parent then
                        return;
                    end;

                    local workspace_CurrentCamera = workspace.CurrentCamera;

                    if workspace_CurrentCamera then
                        MobileButtonScaling.Apply(MobileButtons, u20("Mobile Buttons Scale"), workspace_CurrentCamera.ViewportSize);
                    end;
                end;
            end);
        end;
    end;

    for _, child in ipairs(MobileButtons:GetChildren()) do
        WatchButton(child);
    end;

    table.insert(u824, MobileButtons.ChildAdded:Connect(WatchButton));
    table.insert(u824, script.Destroying:Connect(function() -- Line: 9801
        -- upvalues: u826 (ref), u823 (ref), u824 (copy)
        u826 = true;

        if u823 then
            u823:Disconnect();
        end;

        for _, v in ipairs(u824) do
            v:Disconnect();
        end;
    end));

    if u823 then
        u823:Disconnect();
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        u823 = workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(QueueResize);
    end;

    local v832 = (not u826 and MobileButtons.Parent and true or false) and workspace.CurrentCamera;

    if v832 then
        MobileButtonScaling.Apply(MobileButtons, u20("Mobile Buttons Scale"), v832.ViewportSize);
    end;

    pcall(function() -- Line: 9815
        -- upvalues: MobileButtons (ref), u31 (ref), Color3_fromRGB (ref), u699 (ref), u769 (ref), u183 (ref), u178 (ref), u184 (ref), u825 (ref), u826 (ref), MobileButtonScaling (copy), u20 (ref), u685 (ref), u26 (ref), u68 (ref), u69 (ref), u81 (ref), Color3_new (ref), u23 (ref), u191 (ref), u24 (ref), DeltaFramework (ref)
        local Children = MobileButtons:GetChildren();

        for _, v in ipairs(Children) do
            if v:IsA("ImageButton") and v.Name ~= "ResetButton" then
                u31.MobileControls.Get(v).Pressed:Connect(function() -- Line: 9821
                    -- upvalues: v (copy), Color3_fromRGB (ref), u699 (ref), u31 (ref), u769 (ref), u183 (ref), u178 (ref), u184 (ref), MobileButtons (ref), u825 (ref), u826 (ref), MobileButtonScaling (ref), u20 (ref), u685 (ref)
                    v.ImageColor3 = Color3_fromRGB(191, 191, 191);
                    v.ActionIcon.ImageColor3 = Color3_fromRGB(32, 32, 32);
                    v.ActionIcon.ImageTransparency = 0;
                    v.ActionTitle.TextColor3 = Color3_fromRGB(32, 32, 32);

                    if u699 then
                        return;
                    end;

                    if shared.InMenu then
                        return;
                    end;

                    if not u31.CanMoveControls then
                        return;
                    end;

                    u769 = u31.CanMoveControls;
                    u699 = v;
                    local v833 = {};
                    u31.MobileDragToken = v833;
                    u31.StartedHolding = tick();
                    u183 = u178;
                    u184 = u178;
                    u31.ResetArrowInput();
                    local Position = v.Position;
                    local v834 = shared[v.Name .. "Position"];
                    local Position2 = u31.MobileControls.Get(v).Position;
                    local v835 = Position2 and Vector2.new(Position2.X, Position2.Y) - v.AbsolutePosition or v.AbsoluteSize / 2;
                    local v836 = 0;
                    local v837 = false;

                    while u769 and (u699 == v and u31.MobileDragToken == v833) do
                        if v836 >= 1 and (u31.CanMoveControls and v.Name ~= "ResetButton") then
                            local v838 = not shared.InMenu and u31.MobileControls.Get(v).Position;

                            if not v838 then
                                break;
                            end;

                            v.Position = u31.MobileButtonScaling.DragPosition(MobileButtons, v, v838, v835);
                            v837 = true;

                            if v.Name ~= "ResetButton" then
                                shared[v.Name .. "Position"] = v.Position;
                            end;
                        end;

                        v836 = v836 + task.wait();
                    end;

                    if u31.MobileDragToken == v833 then
                        u769 = nil;
                        u699 = nil;
                        u31.StartedHolding = nil;
                        u31.MobileDragToken = nil;
                    end;

                    if not (v837 and u31.CanMoveControls) then
                        if v.Name ~= "ResetButton" then
                            shared[v.Name .. "Position"] = v834;
                            v.Position = Position;
                        end;

                        return;
                    end;

                    if not (u825 or u826) then
                        u825 = true;
                        task.defer(function() -- Line: 9753
                            -- upvalues: u825 (ref), u699 (ref), u826 (ref), MobileButtons (ref), MobileButtonScaling (ref), u20 (ref)
                            u825 = false;

                            if not (u699 or u826) then
                                if not MobileButtons.Parent then
                                    return;
                                end;

                                local workspace_CurrentCamera2 = workspace.CurrentCamera;

                                if workspace_CurrentCamera2 then
                                    MobileButtonScaling.Apply(MobileButtons, u20("Mobile Buttons Scale"), workspace_CurrentCamera2.ViewportSize);
                                end;
                            end;
                        end);
                    end;

                    local v839 = { "AimButtonPosition", "ReloadButtonPosition", "ShootButtonPosition", "RunButtonPosition", "CrouchButtonPosition", "ShoulderSwitchButtonPosition", "InteractButtonPosition", "SpearThrowButtonPosition" };
                    local v840 = {};

                    for i = 1, #v839 do
                        local v841;

                        if shared[v839[i]] then
                            table.insert(v840, shared[v839[i]].X.Offset);
                            table.insert(v840, shared[v839[i]].Y.Offset);
                            v841 = i;
                        else
                            table.insert(v840, "");
                            table.insert(v840, "");
                            v841 = i;
                        end;
                    end;

                    u685:FireServer(v840);
                end);
                u31.MobileControls.Get(v).Released:Connect(function() -- Line: 9908
                    -- upvalues: v (copy), u26 (ref), u31 (ref), u68 (ref), u69 (ref), u81 (ref), u20 (ref), Color3_new (ref), u23 (ref), u191 (ref), u699 (ref), u769 (ref)
                    local v842 = true;

                    if v.Name == "AimButton" then
                        if u26 then
                            v842 = nil;
                        end;
                    elseif v.Name == "ControlsLockButton" then
                        if u31.CanMoveControls then
                            v842 = nil;
                        end;
                    elseif v.Name == "CrouchButton" then
                        if u68 then
                            v842 = nil;
                        end;
                    elseif v.Name == "RunButton" then
                        if u69 then
                            v842 = nil;
                        end;
                    elseif v.Name == "ShoulderSwitchButton" then
                        if u81 then
                            v842 = nil;
                        end;
                    elseif v.Name == "ShootButton" and u20("Shoot Toggle") then
                        v842 = nil;
                    end;

                    if v842 then
                        v.ImageColor3 = Color3_new(0, 0, 0);
                        v.ActionIcon.ImageColor3 = u23;
                        v.ActionIcon.ImageTransparency = 0.5;
                        v.ActionTitle.TextColor3 = u23;

                        if v.Name == "ShootButton" then
                            u191 = false;
                            u31.TempAiming = nil;
                            SetAim("temp");
                        end;
                    end;

                    if u699 == v then
                        u769 = nil;
                        u699 = nil;
                        u31.StartedHolding = nil;
                    end;
                end);
                u31.MobileControls.Get(v).Entered:Connect(function(p843) -- Line: 9958
                    -- upvalues: v (copy), u31 (ref), u699 (ref), Color3_fromRGB (ref)
                    shared.TouchingMobileControl = v.Name;

                    if v.Name == "ShootButton" and not (u31.CanMoveControls or u699) then
                        v.ImageColor3 = Color3_fromRGB(191, 191, 191);
                        v.ActionIcon.ImageColor3 = Color3_fromRGB(32, 32, 32);
                        v.ActionIcon.ImageTransparency = 0;
                        v.ActionTitle.TextColor3 = Color3_fromRGB(32, 32, 32);

                        if p843 then
                            u31.BeginMobileShoot();
                        end;
                    end;
                end);
                u31.MobileControls.Get(v).Left:Connect(function() -- Line: 9973
                    -- upvalues: v (copy), u26 (ref), u31 (ref), u68 (ref), u69 (ref), u81 (ref), u20 (ref), Color3_new (ref), u23 (ref), u191 (ref)
                    local v844 = true;

                    if v.Name == "AimButton" then
                        if u26 then
                            v844 = nil;
                        end;
                    elseif v.Name == "ControlsLockButton" then
                        if u31.CanMoveControls then
                            v844 = nil;
                        end;
                    elseif v.Name == "CrouchButton" then
                        if u68 then
                            v844 = nil;
                        end;
                    elseif v.Name == "RunButton" then
                        if u69 then
                            v844 = nil;
                        end;
                    elseif v.Name == "ShoulderSwitchButton" then
                        if u81 then
                            v844 = nil;
                        end;
                    elseif v.Name == "ShootButton" and u20("Shoot Toggle") then
                        v844 = nil;
                    end;

                    if v844 then
                        v.ImageColor3 = Color3_new(0, 0, 0);
                        v.ActionIcon.ImageColor3 = u23;
                        v.ActionIcon.ImageTransparency = 0.5;
                        v.ActionTitle.TextColor3 = u23;

                        if v.Name == "ShootButton" and u31.CancelShootButtonIfMovedAway then
                            u191 = false;

                            if not u20("Shoot Toggle") then
                                u31.TempAiming = nil;
                                SetAim("temp");
                            end;
                        end;
                    end;

                    if shared.TouchingMobileControl == v.Name then
                        shared.TouchingMobileControl = nil;
                    end;
                end);
                local v845;

                if u24 == "Mobile" or DeltaFramework.UIS.PreferredInput == Enum.PreferredInput.Touch then
                    v845 = v.Name ~= "InteractButton";
                else
                    v845 = false;
                end;

                v.Visible = v845;
            end;
        end;
    end);
end);
local Camera = DeltaFramework.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Camera");
local CameraU = DeltaFramework.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CameraU");

function u31.AnchorForCamera() -- Line: 10039
    -- upvalues: Player (copy), u31 (copy)
    local Character = Player.Character;
    local v846;

    if Character then
        v846 = Character:FindFirstChild("HumanoidRootPart");
    else
        v846 = Character;
    end;

    local v847;

    if Character then
        v847 = Character:FindFirstChildOfClass("Humanoid");
    else
        v847 = Character;
    end;

    if not (v846 and v847) then
        return;
    end;

    if u31.CameraAnchor and u31.CameraAnchor.Root == v846 then
        return;
    end;

    if u31.CameraAnchor then
        u31.ReleaseCameraAnchor();
    end;

    local v848 = {
        Character = Character,
        Root = v846,
        Humanoid = v847
    };
    local v849;

    if v847.FloorMaterial == Enum.Material.Air and not v847.SeatPart then
        v849 = nil;
    else
        v849 = v846.Position or nil;
    end;

    v848.GroundPosition = v849;
    v848.Map = workspace:GetAttribute("MapInternalId");
    u31.CameraAnchor = v848;
    u31.ViewMovementLock:Hold("Camera", Character);
end;

function u31.ReleaseCameraAnchor() -- Line: 10059
    -- upvalues: u31 (copy), Player (copy)
    local CameraAnchor = u31.CameraAnchor;

    if not CameraAnchor then
        return;
    end;

    u31.CameraAnchor = nil;

    if Player.Character == CameraAnchor.Character and (CameraAnchor.Root.Parent == CameraAnchor.Character and (CameraAnchor.Humanoid.Parent == CameraAnchor.Character and (CameraAnchor.Humanoid.Health > 0 and (CameraAnchor.Map == workspace:GetAttribute("MapInternalId") and (CameraAnchor.GroundPosition and vector.magnitude(CameraAnchor.Root.Position - CameraAnchor.GroundPosition) <= 4))))) then
        u31.SpawnProtection.Hold(Player, CameraAnchor.Character, false, true);
    end;

    u31.ViewMovementLock:Release("Camera", CameraAnchor.Character);

    if Player.Character == CameraAnchor.Character and CameraAnchor.Root.Parent == CameraAnchor.Character then
        shared.FixCharacterSpeed();
        local PendingSpawnAnchorRelease = u31.PendingSpawnAnchorRelease;

        if PendingSpawnAnchorRelease and PendingSpawnAnchorRelease.Root == CameraAnchor.Root then
            u31.RetrySpawnAnchorRelease();
        end;
    end;
end;

function u31.ClearCameraConnections() -- Line: 10082
    -- upvalues: u31 (copy), u407 (ref)
    shared.CameraViewing = nil;
    u31.CameraNetworkSent = nil;

    for _, v in ipairs(u407) do
        v:Disconnect();
    end;

    table.clear(u407);
end;

function u31.RestoreCameraView() -- Line: 10093
    -- upvalues: u31 (copy), u181 (ref), u182 (ref), shared_Camera (copy), u27 (ref), u287 (ref)
    local CameraView = u31.CameraView;

    if not CameraView then
        return;
    end;

    u31.CameraView = nil;
    u181 = CameraView.MouseX;
    u182 = CameraView.MouseY;
    local CurrentDistance = CameraView.CurrentDistance;
    shared_Camera.Distance = CameraView.Distance;
    shared_Camera._Distance = CurrentDistance;
    u27 = CameraView.FPS;
    u287 = true;
end;

function ClearCameraSystem(p850: boolean?)
    -- upvalues: u31 (copy), Player (copy), DeltaFramework (copy), u80 (ref), u402 (ref), Camera (copy), u407 (ref), TweenInfo_new_ret (ref)
    u31.ClearCameraConnections();
    u31.RestoreCameraView();
    local v851 = Player.Character and Player.Character:FindFirstChildWhichIsA("Tool") and Player.Character:FindFirstChildWhichIsA("Tool").Name == "Tablet";

    if p850 and v851 then
        DeltaFramework.PlayerGui.Tablet.Main.Visible = true;
        v851 = false;
    end;

    for _, child in ipairs(DeltaFramework.PlayerGui.Utility.CameraSystem.Content:GetChildren()) do
        if child.Name ~= "Template" and child.Name ~= "UIGridLayout" then
            child:Destroy();
        end;
    end;

    DeltaFramework.PlayerGui.SCPUIs.CameraOverlay.BackgroundTransparency = 1;
    DeltaFramework.PlayerGui.SCPUIs.CameraOverlay.Visible = false;
    DeltaFramework.PlayerGui.Utility.CameraExit.Visible = false;
    DeltaFramework.PlayerGui.Utility.CameraOverlay.Visible = false;
    DeltaFramework.PlayerGui.Utility.CameraLeft.Visible = false;
    DeltaFramework.PlayerGui.Utility.CameraLeft2.Visible = false;
    DeltaFramework.PlayerGui.Utility.CameraRight.Visible = false;
    DeltaFramework.PlayerGui.Utility.CameraRight2.Visible = false;
    local v852 = shared.ARDeviceSystem and shared.ARDeviceSystem.System.InCamera and shared.ARDeviceSystem.System.InCamera:FindFirstChild("MountedBodycam");
    local Visible = DeltaFramework.PlayerGui.Utility.Credits.Visible;

    if Visible then
        Visible = not (u80 or (v852 or DeltaFramework.PlayerGui.Utility.CameraExit.Visible));
    end;

    DeltaFramework.PlayerGui.Backpack.Frame.Visible = Visible;

    if not v851 then
        DeltaFramework.PlayerGui.Utility.CameraSystem.Content.Template.Visible = false;
    end;

    DeltaFramework.PlayerGui.Utility.CameraSystem.Close.Shadow.Text = "CLOSE";
    DeltaFramework.PlayerGui.Utility.CameraSystem.Map.Visible = false;
    DeltaFramework.PlayerGui.Utility.CameraSystem.Content.Visible = true;

    if u402 then
        u402:Destroy();
        u402 = nil;
    end;

    Player.ReplicationFocus = nil;
    Camera:FireServer(nil, "Unview");

    if u407 then
        for _, v in ipairs(u407) do
            if v.Connected then
                v:Disconnect();
            end;
        end;

        u407 = {};
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v853 = Player.Character and Player.Character:FindFirstChildOfClass("Humanoid");
    workspace_CurrentCamera.CameraSubject = v853;
    u31.ReleaseCameraAnchor();

    if not v851 then
        DeltaFramework.TweenService:Create(DeltaFramework.PlayerGui.Utility.CameraSystem, TweenInfo_new_ret, {
            Position = UDim2.new(0.5, 0, -1, 0)
        }):Play();
        task.delay(0.5, function() -- Line: 10168
            -- upvalues: DeltaFramework (ref)
            if DeltaFramework.PlayerGui.Utility.CameraSystem.Position.Y.Scale < -0.75 then
                DeltaFramework.PlayerGui.Utility.CameraSystem.Visible = false;
            end;
        end);
    end;
end;

u31.CameraViewBinding = require(DeltaFramework.ReplicatedStorage.MiscModules:WaitForChild("CameraViewBinding"));
u31.CameraPowerBinding = require(DeltaFramework.ReplicatedStorage.MiscModules:WaitForChild("CameraPowerBinding"));

function SelectCamera(u854, p855, p856)
    -- upvalues: Player (copy), DeltaFramework (copy), u31 (copy), u181 (ref), u182 (ref), shared_Camera (copy), u27 (ref), u402 (ref), Camera (copy), Folder (copy), u407 (ref), Mode (copy), u403 (ref), u406 (ref), u405 (ref), workspace_GetAttribute (copy), u17 (copy), CFrame_new (copy), CameraU (copy)
    if not (Player.Character and (Player.Character:FindFirstChildOfClass("Humanoid") and Player.Character.Humanoid.Health > 0)) then
        return;
    end;

    local v857 = Player.Character:FindFirstChildWhichIsA("Tool");
    local SeatPart = Player.Character.Humanoid.SeatPart;
    local Tablet = DeltaFramework.PlayerGui:FindFirstChild("Tablet");
    local v858 = Player:FindFirstChildOfClass("Backpack");
    local v859 = Tablet and Tablet:GetAttribute("ViewingCameras");

    if v859 then
        if v857 and v857.Name ~= "Radio" then
            v858 = false;
        elseif v858 then
            v858 = v858:FindFirstChild("Tablet");
        end;
    else
        v858 = v859;
    end;

    if not (SeatPart and SeatPart.Name == "CRCameraSeat" or (v857 and v857.Name == "Tablet" or v858)) then
        return;
    end;

    if v857 and (v857.Name ~= "Tablet" and v857.Name ~= "Radio") then
        Player.Character.Humanoid:UnequipTools();
    end;

    u31.AnchorForCamera();

    if not u31.CameraView then
        u31.CameraView = {
            MouseX = u181,
            MouseY = u182,
            Distance = shared_Camera.Distance,
            CurrentDistance = shared_Camera._Distance,
            FPS = u27
        };
    end;

    u31.ClearCameraConnections();

    if u402 then
        u402:Destroy();
    end;

    Player.ReplicationFocus = nil;
    Camera:FireServer(nil, "Unview");
    u402 = Instance.new("Part");
    u402.Anchored = true;
    u402.CanCollide = false;
    u402.CanTouch = false;
    u402.CanQuery = false;
    u402.Transparency = 1;
    u402.CastShadow = false;
    u402.CFrame = u854;
    u402.Name = "CameraSystemPart";
    u402.Parent = Folder;
    shared.CameraViewing = true;

    if shared.CancelBackpackDrag then
        shared.CancelBackpackDrag();
    end;

    local u860 = u402;

    local function EndCameraView() -- Line: 10231
        -- upvalues: u402 (ref), u860 (copy), u31 (ref)
        if u402 ~= u860 then
            return;
        end;

        ClearCameraSystem(true);
        u31.ReleaseCameraAnchor();
    end;

    table.insert(u407, u860.Destroying:Connect(function() -- Line: 10238
        -- upvalues: u402 (ref), u860 (copy), u31 (ref)
        if u402 == u860 then
            u31.ClearCameraConnections();
            u31.ReleaseCameraAnchor();
        end;
    end));
    table.insert(u407, Player.CharacterRemoving:Connect(EndCameraView));
    table.insert(u407, Player.Character.Humanoid.Died:Connect(EndCameraView));
    local PropertyChangedSignal = Player:GetPropertyChangedSignal("Team");
    table.insert(u407, PropertyChangedSignal:Connect(EndCameraView));
    local AttributeChangedSignal = workspace:GetAttributeChangedSignal("Map");
    table.insert(u407, AttributeChangedSignal:Connect(EndCameraView));
    table.insert(u407, Mode.Changed:Connect(EndCameraView));
    workspace.CurrentCamera.CameraSubject = u402;
    task.spawn(function() -- Line: 10252
        -- upvalues: Player (ref), u854 (copy)
        pcall(function() -- Line: 10252
            -- upvalues: Player (ref), u854 (ref)
            Player:RequestStreamAroundAsync(u854.p);
        end);
    end);
    u181 = 0;
    u182 = 0;

    for _, v in ipairs(p855 or {}) do
        if v[1] == u854 then
            DeltaFramework.PlayerGui.Utility.CameraOverlay.Title.Text = v[2] or "";
        end;
    end;

    if u403 ~= u403 then
        return;
    end;

    if not u403 then
        return;
    end;

    local table_find_ret = table.find(u403, u854);
    local u861 = false;
    local u862 = false;
    local v863, v864, v865, v866;

    if table_find_ret then
        if table_find_ret - 1 <= 0 then
            v863 = u403[#u403];
        else
            v863 = u403[table_find_ret - 1];
        end;

        if table_find_ret + 1 > #u403 then
            v864 = u403[1];
        else
            v864 = u403[table_find_ret + 1];
        end;

        local v867 = table.find(u406[2], u405) or 0;

        if v867 + 1 > #u406[2] then
            local _ = u406[2][1];
        else
            local _ = u406[2][v867 + 1];
        end;

        local v868 = table.find(u406[2], u405) or 0;

        if v868 - 1 <= 0 then
            v865 = u406[2][#u406[2]];
        else
            v865 = u406[2][v868 - 1];
        end;

        local v869 = {};
        local v870 = {};

        for _, v in ipairs(u406[1][v865]) do
            table.insert(v869, { v[1], v[2] });
            table.insert(v870, v[2]);
        end;

        table.sort(v870);
        local v871 = {};

        for i = 1, #v870 do
            local v872 = i;

            for _, v in ipairs(v869) do
                if v[2] == v870[v872] then
                    table.insert(v871, v[1]);
                end;
            end;
        end;

        local v873 = table.find(u406[2], u405) or 0;

        if v873 + 1 > #u406[2] then
            v866 = u406[2][1];
        else
            v866 = u406[2][v873 + 1];
        end;

        local v874 = {};
        local v875 = {};

        for _, v in ipairs(u406[1][v866]) do
            table.insert(v874, { v[1], v[2] });
            table.insert(v875, v[2]);
        end;

        table.sort(v875);
        local v876 = {};

        for i = 1, #v875 do
            local v877 = i;

            for _, v in ipairs(v874) do
                if v[2] == v875[v877] then
                    table.insert(v876, v[1]);
                end;
            end;
        end;
    else
        v865 = nil;
        v866 = nil;
        v863 = nil;
        v864 = nil;
    end;

    if type(v865) == "string" then
        DeltaFramework.PlayerGui.Utility.CameraLeft2.Text = "< " .. v865;
    end;

    if type(v866) == "string" then
        DeltaFramework.PlayerGui.Utility.CameraRight2.Text = v866 .. " >";
    end;

    for _, v in ipairs(p855) do
        if v[1] == v863 then
            DeltaFramework.PlayerGui.Utility.CameraLeft.Text = "< " .. v[2];
        end;

        if v[1] == v864 then
            DeltaFramework.PlayerGui.Utility.CameraRight.Text = v[2] .. " >";
        end;

        if v[1] == v865 then
            DeltaFramework.PlayerGui.Utility.CameraLeft2.Text = "< " .. v[2];
        end;

        if v[1] == v866 then
            DeltaFramework.PlayerGui.Utility.CameraRight2.Text = v[2] .. " >";
        end;

        if v[1] == u854 then
            DeltaFramework.PlayerGui.Utility.CameraOverlay.Title.Text = v[2] or "";
            local u878 = u402;
            local v889 = u31.CameraViewBinding.Watch(u878, DeltaFramework.CS, workspace, p856 .. ", " .. v[2], function() -- Line: 10395
                -- upvalues: u402 (ref), u878 (copy)
                return u402 == u878;
            end, function(u879) -- Line: 10397
                -- upvalues: u402 (ref), u861 (ref), workspace_GetAttribute (ref), DeltaFramework (ref), u862 (ref), Camera (ref), u31 (ref), u878 (copy), u17 (ref), v (copy), u407 (ref), Player (ref), CFrame_new (ref), CameraU (ref)
                if u402 then
                    local v880;

                    if u879 then
                        v880 = u879.Name;
                    else
                        v880 = u879;
                    end;

                    u402:SetAttribute("CameraModel", v880);
                    u402:SetAttribute("CameraType", u879 and u879.PrimaryPart and (u879.PrimaryPart.Name == "Frame" and "Swivel" or "Circular") or "Circular");
                end;

                u861 = workspace_GetAttribute(workspace, "CamOutage") or (u879 and u879:GetAttribute("Offline") or DeltaFramework.ReplicatedStorage.Raid.Value);
                local v881;

                if u879 then
                    v881 = u879:GetAttribute("Broken");
                else
                    v881 = u879;
                end;

                u862 = v881;

                if u879 then
                    Camera:FireServer(u879, "View");
                    local v885 = u31.CameraPowerBinding.Watch(u878, u879, workspace, DeltaFramework.ReplicatedStorage, DeltaFramework.ReplicatedStorage.MiscModules.SitePolicies, function() -- Line: 10410
                        -- upvalues: u17 (ref)
                        return u17.CheckActive("Advanced Electrical Circuits");
                    end, function() -- Line: 10412
                        -- upvalues: u402 (ref), u878 (ref)
                        local v882;

                        if u402 == u878 then
                            v882 = shared.CameraViewing == true;
                        else
                            v882 = false;
                        end;

                        return v882;
                    end, function(p883, p884) -- Line: 10414
                        -- upvalues: u861 (ref), u862 (ref), u878 (ref), DeltaFramework (ref), v (ref)
                        u861 = p883;
                        u862 = p884;
                        u878:SetAttribute("Powered", not (p883 or p884));

                        if not (p883 or u862) then
                            DeltaFramework.PlayerGui.SCPUIs.CameraOverlay.BackgroundTransparency = 1;
                            DeltaFramework.PlayerGui.SCPUIs.CameraOverlay.Visible = false;
                            DeltaFramework.PlayerGui.Utility.CameraOverlay.Title.Text = v[2] or "";

                            return;
                        end;

                        DeltaFramework.PlayerGui.SCPUIs.CameraOverlay.BackgroundTransparency = 0;
                        DeltaFramework.PlayerGui.SCPUIs.CameraOverlay.Visible = true;

                        if p883 or u862 == true then
                            DeltaFramework.PlayerGui.Utility.CameraOverlay.Title.Text = "CAMERA OFFLINE";

                            return;
                        end;

                        DeltaFramework.PlayerGui.Utility.CameraOverlay.Title.Text = "CAMERA BROKEN (" .. tostring(u862) .. ")";
                    end);
                    table.insert(u407, v885);

                    if u879:FindFirstChild("Camera") and u879.Camera:FindFirstChild("CamLight") then
                        Player.ReplicationFocus = u879.Camera.CamLight;
                        local u886 = 0;
                        table.insert(u407, DeltaFramework.RunService.Heartbeat:Connect(function(p887) -- Line: 10440
                            -- upvalues: u886 (ref), u861 (ref), u862 (ref), u402 (ref), u878 (ref), u879 (copy), CFrame_new (ref), u31 (ref), CameraU (ref)
                            u886 = u886 + p887;

                            if u861 or (u862 or u402 ~= u878) then
                                return;
                            end;

                            if u886 < 0.25 then
                                return;
                            end;

                            u886 = 0;
                            local v888 = u879 and workspace.CurrentCamera;

                            if v888 then
                                local p = (v888.CFrame * CFrame_new(0, 0, -1)).p;
                                local os_clock_ret = os.clock();
                                local CameraNetworkSent = u31.CameraNetworkSent;

                                if not (CameraNetworkSent and (CameraNetworkSent.Model == u879 and (vector.magnitude(p - CameraNetworkSent.Target) < 0.002 and os_clock_ret - CameraNetworkSent.Time < 1))) then
                                    u31.CameraNetworkSent = {
                                        Model = u879,
                                        Target = p,
                                        Time = os_clock_ret
                                    };
                                    CameraU:FireServer(u879, p.X, p.Y, p.Z);
                                end;
                            end;
                        end));
                    end;
                end;
            end);
            table.insert(u407, v889);
            task.delay(0.25, function() -- Line: 10469
                if shared.ForceLightsUpdate then
                    shared.ForceLightsUpdate();
                end;
            end);
        end;
    end;

    local v890 = (DeltaFramework.ReplicatedStorage.Nuke.Value or DeltaFramework.ReplicatedStorage.Alarms:GetAttribute("Blackout")) and not u17.CheckActive("Advanced Electrical Circuits") or (u861 or DeltaFramework.ReplicatedStorage.Raid.Value);

    if v890 or u862 then
        DeltaFramework.PlayerGui.SCPUIs.CameraOverlay.BackgroundTransparency = 0;
        DeltaFramework.PlayerGui.SCPUIs.CameraOverlay.Visible = true;

        if v890 or u862 == true then
            DeltaFramework.PlayerGui.Utility.CameraOverlay.Title.Text = "CAMERA OFFLINE";
        else
            DeltaFramework.PlayerGui.Utility.CameraOverlay.Title.Text = "CAMERA BROKEN (" .. tostring(u862) .. ")";
        end;
    else
        DeltaFramework.PlayerGui.SCPUIs.CameraOverlay.BackgroundTransparency = 1;
        DeltaFramework.PlayerGui.SCPUIs.CameraOverlay.Visible = false;
    end;
end;

function SetupCameraSystem(p891, u892)
    -- upvalues: DeltaFramework (copy), u403 (ref), u404 (ref), u405 (ref), u406 (ref), TweenInfo_new_ret (ref), u31 (copy), Player (copy), l_Content (copy)
    for _, child in ipairs(DeltaFramework.PlayerGui.Utility.CameraSystem.Content:GetChildren()) do
        if child.Name ~= "Template" and child.Name ~= "UIGridLayout" then
            child:Destroy();
        end;
    end;

    if not p891 then
        DeltaFramework.PlayerGui.Utility.CameraSystem.Content.Template.Visible = false;
        DeltaFramework.PlayerGui.Utility.CameraSystem.Close.Shadow.Text = "CLOSE";
        DeltaFramework.PlayerGui.Utility.CameraSystem.Map.Visible = false;
        DeltaFramework.PlayerGui.Utility.CameraSystem.Content.Visible = true;
        local u893 = DeltaFramework.ReplicatedStorage.Remotes.GetCameras:InvokeServer();

        if u893 then
            DeltaFramework.PlayerGui.Utility.CameraSystem.Map.Map.Dots:ClearAllChildren();
            DeltaFramework.PlayerGui.Utility.CameraSystem.Map.CanvasPosition = Vector2.new(math.floor((DeltaFramework.PlayerGui.Utility.CameraSystem.Map.AbsoluteCanvasSize.X - DeltaFramework.PlayerGui.Utility.CameraSystem.Map.AbsoluteWindowSize.X) / 2), (math.floor((DeltaFramework.PlayerGui.Utility.CameraSystem.Map.AbsoluteCanvasSize.Y - DeltaFramework.PlayerGui.Utility.CameraSystem.Map.AbsoluteWindowSize.Y) / 2)));
            local Flag = DeltaFramework:Get("MMDebug"):GetFlag("Radar", "RadarOffsetX");
            local Flag2 = DeltaFramework:Get("MMDebug"):GetFlag("Radar", "RadarOffsetY");

            for i, v in pairs(u893) do
                local u894 = v;
                local u895 = i;

                for _, v2 in ipairs(v) do
                    local ImageButton = Instance.new("ImageButton");
                    ImageButton.ImageContent = l_Content.fromUri("rbxassetid://120919963624940");
                    ImageButton.ScaleType = Enum.ScaleType.Fit;
                    ImageButton.ZIndex = 19;
                    ImageButton.Size = UDim2.new(0, 16, 0, 16);
                    ImageButton.Name = v2[2];
                    ImageButton.AnchorPoint = Vector2.new(0.5, 0.5);
                    ImageButton.BackgroundTransparency = 1;
                    ImageButton.AutoLocalize = false;
                    ImageButton.Position = UDim2.new(0, (-v2[1].Z + Flag) / 2320.65 * DeltaFramework.PlayerGui.Utility.CameraSystem.Map.Map.AbsoluteSize.X, 0, (v2[1].X + Flag2) / 1388.14 * DeltaFramework.PlayerGui.Utility.CameraSystem.Map.Map.AbsoluteSize.Y);
                    local u896 = v2[1].Y <= -25;

                    if u896 then
                        ImageButton.ImageColor3 = Color3.new(0.35, 0.35, 0.35);
                    end;

                    ImageButton.MouseEnter:Connect(function() -- Line: 10607
                        -- upvalues: ImageButton (copy), u896 (copy)
                        ImageButton.ImageColor3 = u896 and Color3.new(0.6, 0.6, 0.6) or Color3.new(0.75, 0.75, 0.75);
                    end);
                    ImageButton.MouseLeave:Connect(function() -- Line: 10611
                        -- upvalues: ImageButton (copy), u896 (copy)
                        ImageButton.ImageColor3 = u896 and Color3.new(0.35, 0.35, 0.35) or Color3.new(1, 1, 1);
                    end);
                    ImageButton.MouseButton1Click:Connect(function() -- Line: 10615
                        -- upvalues: DeltaFramework (ref), ImageButton (copy), u896 (copy), u895 (copy), u893 (copy), u403 (ref), u404 (ref), u894 (copy), u405 (ref), u406 (ref), TweenInfo_new_ret (ref), v2 (copy), u31 (ref), Player (ref)
                        DeltaFramework.PlayerGui.Utility.UtilityHandler.Click:Play();
                        ImageButton.ImageColor3 = u896 and Color3.new(0.35, 0.35, 0.35) or Color3.new(1, 1, 1);
                        DeltaFramework.PlayerGui.Utility.CameraExit.Visible = true;
                        DeltaFramework.PlayerGui.Utility.CameraOverlay.Visible = true;
                        DeltaFramework.PlayerGui.Utility.CameraLeft.Visible = true;
                        DeltaFramework.PlayerGui.Utility.CameraLeft2.Visible = true;
                        DeltaFramework.PlayerGui.Utility.CameraRight.Visible = true;
                        DeltaFramework.PlayerGui.Utility.CameraRight2.Visible = true;
                        DeltaFramework.PlayerGui.Backpack.Frame.Visible = false;
                        local Title = DeltaFramework.PlayerGui.Utility.CameraSystem.Content.Template.Title;
                        local Back = DeltaFramework.PlayerGui.Utility.CameraSystem.Content.Template.Title.Back;
                        local string_upper_ret = string.upper(u895);
                        local string_upper_ret2 = string.upper(u895);
                        Title.Text = string_upper_ret;
                        Back.Text = string_upper_ret2;
                        DeltaFramework.PlayerGui.Utility.CameraSystem.Content.Template.Visible = true;
                        local v897 = {};

                        for i2, _ in pairs(u893) do
                            table.insert(v897, i2);
                        end;

                        table.sort(v897);
                        u403 = {};
                        u404 = u894;
                        u405 = u895;
                        u406 = { u893, v897 };
                        local v898 = {};
                        local v899 = {};

                        for _, v3 in ipairs(u894) do
                            v898[v3[2]] = v3[1];
                            table.insert(v899, v3[2]);
                        end;

                        table.sort(v899);

                        for _, v3 in ipairs(v899) do
                            table.insert(u403, v898[v3]);
                        end;

                        DeltaFramework.TweenService:Create(DeltaFramework.PlayerGui.Utility.CameraSystem, TweenInfo_new_ret, {
                            Position = UDim2.new(0.5, 0, -1, 0)
                        }):Play();
                        task.delay(0.5, function() -- Line: 10663
                            -- upvalues: DeltaFramework (ref)
                            if DeltaFramework.PlayerGui.Utility.CameraSystem.Position.Y.Scale < -0.75 then
                                DeltaFramework.PlayerGui.Utility.CameraSystem.Visible = false;
                            end;
                        end);
                        SelectCamera(v2[1], u894, u895);

                        if not u31.ViewingCameras then
                            local v900 = Player.Character and Player.Character:FindFirstChildOfClass("Tool");

                            if not v900 or v900.Name ~= "Radio" then
                                Player.Character.Humanoid:UnequipTools();
                            end;
                        end;
                    end);
                    ImageButton.Parent = DeltaFramework.PlayerGui.Utility.CameraSystem.Map.Map.Dots;
                end;
            end;

            local u901 = {};

            for i, _ in pairs(u893) do
                table.insert(u901, i);
            end;

            table.sort(u901);

            for i, v in ipairs(u901) do
                local v902 = DeltaFramework.PlayerGui.Utility.CameraSystem.Content.Template:Clone();
                local Title = v902.Title;
                local Back = v902.Title.Back;
                local string_upper_ret = string.upper(v);
                local string_upper_ret2 = string.upper(v);
                Title.Text = string_upper_ret;
                Back.Text = string_upper_ret2;
                v902.Select.Txt.Text = "View";
                v902.Name = v;
                v902.Select.MouseButton1Click:Connect(function() -- Line: 10698
                    -- upvalues: DeltaFramework (ref), u893 (copy), u901 (copy), v (copy)
                    DeltaFramework.PlayerGui.Utility.UtilityHandler.Click:Play();
                    SetupCameraSystem({ u893, u901 }, v);
                end);
                v902.LayoutOrder = i;
                v902.Visible = true;
                v902.Parent = DeltaFramework.PlayerGui.Utility.CameraSystem.Content;
            end;

            if workspace:GetAttribute("MapOriginal") == "Roleplay" then
                local v903 = DeltaFramework.PlayerGui.Utility.CameraSystem.Content.Template:Clone();
                local Title = v903.Title;
                local Back = v903.Title.Back;
                local string_upper_ret = string.upper("INTERACTABLE MAP");
                local string_upper_ret2 = string.upper("INTERACTABLE MAP");
                Title.Text = string_upper_ret;
                Back.Text = string_upper_ret2;
                v903.Select.Txt.Text = "View";
                v903.Name = "Interactable Map";
                v903.Select.MouseButton1Click:Connect(function() -- Line: 10717
                    -- upvalues: DeltaFramework (ref)
                    DeltaFramework.PlayerGui.Utility.UtilityHandler.Click:Play();
                    DeltaFramework.PlayerGui.Utility.CameraSystem.Close.Shadow.Text = "BACK";
                    DeltaFramework.PlayerGui.Utility.CameraSystem.Content.Visible = false;
                    DeltaFramework.PlayerGui.Utility.CameraSystem.Map.Visible = true;
                end);
                v903.LayoutOrder = 0;
                v903.Visible = true;
                v903.Parent = DeltaFramework.PlayerGui.Utility.CameraSystem.Content;
            end;
        end;

        return;
    end;

    local u904 = p891[1][u892];
    local Title = DeltaFramework.PlayerGui.Utility.CameraSystem.Content.Template.Title;
    local Back = DeltaFramework.PlayerGui.Utility.CameraSystem.Content.Template.Title.Back;
    local string_upper_ret = string.upper(u892);
    local string_upper_ret2 = string.upper(u892);
    Title.Text = string_upper_ret;
    Back.Text = string_upper_ret2;
    DeltaFramework.PlayerGui.Utility.CameraSystem.Content.Template.Visible = true;
    u403 = {};
    u404 = u904;
    u405 = u892;
    u406 = p891;
    local u905 = {};
    local v906 = {};

    for _, v in ipairs(u904) do
        u905[v[2]] = v[1];
        table.insert(v906, v[2]);
    end;

    table.sort(v906);

    for _, v in ipairs(v906) do
        local v907 = DeltaFramework.PlayerGui.Utility.CameraSystem.Content.Template:Clone();
        local Title2 = v907.Title;
        local Back2 = v907.Title.Back;
        local string_upper_ret3 = string.upper(v);
        local string_upper_ret4 = string.upper(v);
        Title2.Text = string_upper_ret3;
        Back2.Text = string_upper_ret4;
        v907.Select.Txt.Text = "Access";
        v907.Name = v;
        table.insert(u403, u905[v]);
        v907.Select.MouseButton1Click:Connect(function() -- Line: 10532
            -- upvalues: DeltaFramework (ref), TweenInfo_new_ret (ref), u905 (copy), v (copy), u904 (copy), u892 (copy), u31 (ref), Player (ref)
            DeltaFramework.PlayerGui.Utility.UtilityHandler.Click:Play();
            DeltaFramework.PlayerGui.Utility.CameraExit.Visible = true;
            DeltaFramework.PlayerGui.Utility.CameraOverlay.Visible = true;
            DeltaFramework.PlayerGui.Utility.CameraLeft.Visible = true;
            DeltaFramework.PlayerGui.Utility.CameraLeft2.Visible = true;
            DeltaFramework.PlayerGui.Utility.CameraRight.Visible = true;
            DeltaFramework.PlayerGui.Utility.CameraRight2.Visible = true;
            DeltaFramework.PlayerGui.Backpack.Frame.Visible = false;
            DeltaFramework.TweenService:Create(DeltaFramework.PlayerGui.Utility.CameraSystem, TweenInfo_new_ret, {
                Position = UDim2.new(0.5, 0, -1, 0)
            }):Play();
            task.delay(0.5, function() -- Line: 10546
                -- upvalues: DeltaFramework (ref)
                if DeltaFramework.PlayerGui.Utility.CameraSystem.Position.Y.Scale < -0.75 then
                    DeltaFramework.PlayerGui.Utility.CameraSystem.Visible = false;
                end;
            end);
            SelectCamera(u905[v], u904, u892);

            if not u31.ViewingCameras then
                local v908 = Player.Character and Player.Character:FindFirstChildOfClass("Tool");

                if not v908 or v908.Name ~= "Radio" then
                    Player.Character.Humanoid:UnequipTools();
                end;
            end;
        end);
        v907.Visible = true;
        v907.Parent = DeltaFramework.PlayerGui.Utility.CameraSystem.Content;
    end;

    DeltaFramework.PlayerGui.Utility.CameraSystem.Close.Shadow.Text = "BACK";
end;

function ExitCameras()
    -- upvalues: u31 (copy), DeltaFramework (copy), u80 (ref), u402 (ref), Player (copy), Camera (copy), TweenInfo_new_ret (ref)
    u31.ClearCameraConnections();
    u31.RestoreCameraView();
    DeltaFramework.PlayerGui.Utility.UtilityHandler.Click:Play();
    DeltaFramework.PlayerGui.Utility.CameraExit.Visible = false;
    DeltaFramework.PlayerGui.Utility.CameraOverlay.Visible = false;
    DeltaFramework.PlayerGui.Utility.CameraLeft.Visible = false;
    DeltaFramework.PlayerGui.Utility.CameraLeft2.Visible = false;
    DeltaFramework.PlayerGui.Utility.CameraRight.Visible = false;
    DeltaFramework.PlayerGui.Utility.CameraRight2.Visible = false;
    local v909 = shared.ARDeviceSystem and shared.ARDeviceSystem.System.InCamera and shared.ARDeviceSystem.System.InCamera:FindFirstChild("MountedBodycam");
    local Visible = DeltaFramework.PlayerGui.Utility.Credits.Visible;

    if Visible then
        Visible = not (u80 or (v909 or DeltaFramework.PlayerGui.Utility.CameraExit.Visible));
    end;

    DeltaFramework.PlayerGui.Backpack.Frame.Visible = Visible;
    local _ = workspace.CurrentCamera;

    if u402 then
        u402:Destroy();
        u402 = nil;
    end;

    Player.ReplicationFocus = nil;
    Camera:FireServer(nil, "Unview");
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v910 = Player.Character and Player.Character:FindFirstChildOfClass("Humanoid");
    workspace_CurrentCamera.CameraSubject = v910;
    u31.ReleaseCameraAnchor();
    DeltaFramework.PlayerGui.Utility.CameraSystem.Visible = true;
    DeltaFramework.TweenService:Create(DeltaFramework.PlayerGui.Utility.CameraSystem, TweenInfo_new_ret, {
        Position = UDim2.new(0.5, 0, 0.5, 0)
    }):Play();
    task.delay(0.25, function() -- Line: 10770
        if shared.ForceLightsUpdate then
            shared.ForceLightsUpdate();
        end;
    end);
end;

function SwitchCamera(p911: string)
    -- upvalues: DeltaFramework (copy), u402 (ref), u403 (ref), u406 (ref), u405 (ref), u404 (ref)
    DeltaFramework.PlayerGui.Utility.UtilityHandler.Click:Play();
    local v912 = u402 and (u403 and table.find(u403, u402.CFrame));

    if v912 then
        local v913;

        if p911 == "Left" then
            v913 = v912 - 1 <= 0 and #u403 or v912 - 1;
        else
            if p911 ~= "Right" then
                if p911 == "Left2" then
                    local v914 = table.find(u406[2], u405) or -1;
                    local v915;

                    if v914 - 1 <= 0 then
                        v915 = u406[2][#u406[2]];
                    else
                        v915 = u406[2][v914 - 1];
                    end;

                    u404 = u406[1][v915];
                    u405 = v915;
                    local v916 = {};
                    local v917 = {};

                    for _, v in ipairs(u406[1][v915]) do
                        table.insert(v916, { v[1], v[2] });
                        table.insert(v917, v[2]);
                    end;

                    table.sort(v917);
                    u403 = {};

                    for i = 1, #v917 do
                        local v918 = i;

                        for _, v in ipairs(v916) do
                            if v[2] == v917[v918] then
                                table.insert(u403, v[1]);
                            end;
                        end;
                    end;

                    SelectCamera(u403[#u403], u404, u405);

                    return;
                end;

                local v919 = table.find(u406[2], u405) or -1;
                local v920;

                if v919 + 1 > #u406[2] then
                    v920 = u406[2][1];
                else
                    v920 = u406[2][v919 + 1];
                end;

                u404 = u406[1][v920];
                u405 = v920;
                local v921 = {};
                local v922 = {};

                for _, v in ipairs(u406[1][v920]) do
                    table.insert(v921, { v[1], v[2] });
                    table.insert(v922, v[2]);
                end;

                table.sort(v922);
                u403 = {};

                for i = 1, #v922 do
                    local v923 = i;

                    for _, v in ipairs(v921) do
                        if v[2] == v922[v923] then
                            table.insert(u403, v[1]);
                        end;
                    end;
                end;

                SelectCamera(u403[1], u404, u405);

                return;
            end;

            v913 = v912 + 1 > #u403 and 1 or v912 + 1;
        end;

        SelectCamera(u403[v913], u404, u405);
    end;
end;

DeltaFramework.PlayerGui.Utility:WaitForChild("CameraExit").MouseButton1Click:Connect(ExitCameras);
DeltaFramework.PlayerGui.Utility:WaitForChild("CameraLeft").MouseButton1Click:Connect(function() -- Line: 10871
    SwitchCamera("Left");
end);
DeltaFramework.PlayerGui.Utility:WaitForChild("CameraRight").MouseButton1Click:Connect(function() -- Line: 10875
    SwitchCamera("Right");
end);
DeltaFramework.PlayerGui.Utility:WaitForChild("CameraLeft2").MouseButton1Click:Connect(function() -- Line: 10879
    SwitchCamera("Left2");
end);
DeltaFramework.PlayerGui.Utility:WaitForChild("CameraRight2").MouseButton1Click:Connect(function() -- Line: 10883
    SwitchCamera("Right2");
end);
DeltaFramework.PlayerGui.Utility.CameraSystem.Content.Template.Select.MouseButton1Click:Connect(function() -- Line: 10887
    -- upvalues: DeltaFramework (copy)
    DeltaFramework.PlayerGui.Utility.UtilityHandler.Click:Play();
    SetupCameraSystem();
end);
DeltaFramework.PlayerGui.Utility.CameraSystem.Close.MouseButton1Click:Connect(function() -- Line: 10893
    -- upvalues: DeltaFramework (copy)
    DeltaFramework.PlayerGui.Utility.UtilityHandler.Click:Play();

    if not DeltaFramework.PlayerGui.Utility.CameraSystem.Map.Visible and DeltaFramework.PlayerGui.Utility.CameraSystem.Close.Shadow.Text ~= "BACK" then
        DeltaFramework.PlayerGui.Tablet:SetAttribute("ViewingCameras", false);
        ClearCameraSystem(true);

        return;
    end;

    if not DeltaFramework.PlayerGui.Utility.CameraSystem.Map.Visible then
        SetupCameraSystem();

        return;
    end;

    DeltaFramework.PlayerGui.Utility.CameraSystem.Map.Visible = false;
    DeltaFramework.PlayerGui.Utility.CameraSystem.Content.Visible = true;
    DeltaFramework.PlayerGui.Utility.CameraSystem.Close.Shadow.Text = "CLOSE";
end);
local u924 = {};
local u925 = nil;
local u926 = nil;
local u927 = nil;
local RaycastParams_new_ret = RaycastParams.new();
local u928 = false;
local u929 = nil;
local u930 = nil;
local u931 = nil;
local u932 = false;

function shared.Shake(p933, p934) -- Line: 10928
    -- upvalues: u31 (copy), u20 (copy), u931 (ref), u932 (ref)
    if u31.GuiService.ReducedMotionEnabled or not u20("Screen Shake") then
        u931 = nil;
        u932 = false;

        return;
    end;

    if p933 ~= "Nuke" then
        u931 = p934;

        return;
    end;

    u932 = not workspace:FindFirstChild("HelicopterEscape");
    task.delay(10, function() -- Line: 10938
        -- upvalues: u932 (ref)
        u932 = false;
    end);
end;

DeltaFramework.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("GunEffects").OnClientEvent:Connect(function(...) -- Line: 10948
    -- upvalues: u20 (copy), l_Content (copy), DeltaFramework (copy)
    for _, v in ipairs({ ... }) do
        if type(v) == "table" and v[1] == "s" then
            if v[3] then
                local Sound = Instance.new("Sound");
                Sound.RollOffMaxDistance = v[5] or 120;
                Sound.RollOffMode = Enum.RollOffMode.LinearSquare;
                Sound.Volume = (v[4] or 1) * u20("Gun Volume");
                Sound.AudioContent = l_Content.fromUri(v[2]);
                Sound.SoundGroup = DeltaFramework.SoundService.MassMute;
                Sound.PlayOnRemove = true;
                Sound.Parent = v[3];

                if v[2] == "rbxassetid://8822192696" and not script:FindFirstChild("ShotgunShellCache") then
                    local v935 = Sound:Clone();
                    v935.Volume = 0;
                    v935.PlayOnRemove = false;
                    v935.Name = "ShotgunShellCache";
                    v935.Parent = script;
                end;

                Sound:Destroy();
            end;
        elseif type(v) == "table" and v[1] == "e" then
            if v[2] then
                v[2]:Emit(v[3] or 1);
            end;
        elseif typeof(v) == "Instance" and v:IsA("Sound") then
            if v.PlayOnRemove then
                v.Volume = v.Volume * u20("Gun Volume");
                v.SoundGroup = DeltaFramework.SoundService.MassMute;
                v:Destroy();
            else
                local Attribute = v:GetAttribute("OV");

                if not Attribute then
                    Attribute = v.Volume;
                    v:SetAttribute("OV", Attribute);
                end;

                v.Volume = Attribute * u20("Gun Volume");
                v:Play();
            end;

            if (v.AudioContent.Uri or "") == "rbxassetid://9134501327" then
                task.wait(2);
                pcall(v.Destroy, v);
            end;
        end;
    end;
end);
local u936 = nil;

function SetupMode()
    -- upvalues: Mode (copy), u936 (ref), workspace_GetAttribute (copy), u19 (copy)
    if Mode.Value ~= "EVENT" and (Mode.Value ~= "SCP-093 Mission" and Mode.Value ~= "SCP-076 Mission") then
        if Mode.Value == "Roleplay" and (workspace_GetAttribute(workspace, "Map") == "Roleplay" and workspace_GetAttribute(workspace, "MapOriginal") == "Roleplay") then
            u19:SetupRoleplay();
        end;

        return;
    end;

    u936 = workspace_GetAttribute(workspace, "Waiting") == true;
    local u937 = nil;
    u937 = workspace.AttributeChanged:Connect(function(p938) -- Line: 11015
        -- upvalues: Mode (ref), u937 (ref), u936 (ref), workspace_GetAttribute (ref)
        if Mode.Value == "EVENT" or (Mode.Value == "SCP-093 Mission" or Mode.Value == "SCP-076 Mission") then
            if p938 == "Waiting" then
                u936 = workspace_GetAttribute(workspace, "Waiting");

                if u936 ~= true then
                    u936 = nil;
                    u937:Disconnect();
                end;
            end;

            return;
        end;

        u937:Disconnect();
    end);
end;

task.delay(5, SetupMode);

function CreateTram()
    -- upvalues: DeltaFramework (copy), u13 (ref), shared_Camera (copy), u27 (ref), Vector3_new (copy), LookOffset (copy), u31 (copy), u181 (ref), u182 (ref), CFrame_fromEulerAnglesYXZ (copy), CFrame_new (copy)
    DeltaFramework.PlayerGui.Utility.FPSOnlyNote.Visible = true;
    shared.InTram = true;
    u13 = DeltaFramework.RunService.RenderStepped:Connect(function(p939) -- Line: 11043
        -- upvalues: shared_Camera (ref), u27 (ref), Vector3_new (ref), LookOffset (ref), u31 (ref), u181 (ref), u182 (ref), CFrame_fromEulerAnglesYXZ (ref), CFrame_new (ref)
        if shared.FreeCam then
            return;
        end;

        local v940 = Vector3_new(shared_Camera._LookOffset.X, shared_Camera._LookOffset.Y, shared_Camera._LookOffset.Z - (u27 and 0 or math.min(shared_Camera.AimingDistance, shared_Camera._AimingDistance))) + LookOffset;
        local CameraInputDelta = u31.GetCameraInputDelta(p939);

        if not u27 then
            u27 = true;
            shared_Camera.Distance = shared_Camera.MinDistance - 2;
            shared_Camera._Distance = shared_Camera.MinDistance - 2;
            FPSCharacter();
        end;

        u181 = math.clamp(u181 % 6.2832, 0, 6.2832);

        if u181 > 2.2 and u181 < 3 then
            u181 = 2.2;
        elseif u181 < 4.2 and u181 > 2.2 then
            u181 = 4.2;
        end;

        u182 = math.clamp(u182 % 6.2832, 0, 6.2832);

        if u182 > 2.2 and u182 < 4.0832 then
            u182 = u182 - CameraInputDelta.y * math.rad(shared_Camera._Sensitivity * 1.5);

            if u182 > 2.2 and u182 < 4.0832 then
                u182 = 2.2;
            end;
        elseif u182 < 0.8 then
            u182 = 0.8;
        end;

        local v941 = u31.Hum and u31.Hum.SeatPart;

        if v941 then
            local v942 = v941.CFrame * CFrame_fromEulerAnglesYXZ(u182 - 1.1423973285781066, -u181, 0) * CFrame_new(v940 + shared_Camera._RecoilOffset + Vector3.new(0, 0.75, 0));

            if workspace.CurrentCamera then
                workspace.CurrentCamera.CFrame = v942;
            end;
        end;
    end);
end;

local u943 = {
    UtilityFrames = { "MiscellaneousUI", "Jerry", "Shop" },
    StrafeOffsets = {
        WalkBack = { 0, 0, 0.75 },
        WalkBackRight = { 0.5, 0, 0.5 },
        WalkBackLeft = { -0.5, 0, 0.5 },
        WalkFront = { 0, 0, -0.75 },
        WalkFrontRight = { 0.5, 0, -0.5 },
        WalkFrontLeft = { -0.5, 0, -0.5 },
        WalkRight = { 0.75, 0, 0 },
        WalkLeft = { -0.75, 0, 0 }
    },
    LeftArmPosition = {
        ["AA-12"] = CFrame_new(-0.345, 0.387, -0.13),
        ["Honey Badger"] = CFrame_new(-0.374, 0.206, -0.447),
        ACR = CFrame_new(-0.48, 0.065, -0.059),
        ["KV-12"] = CFrame_new(-0.385, -0.156, -0.75),
        ["AK-47"] = CFrame_new(-0.474, 0.203, -0.732),
        ["AKS-74U"] = CFrame_new(-0.474, 0.203, -0.732),
        ["ARX-200"] = CFrame_new(-0.416, 0.117, -1.152),
        ["APC556 PDW"] = CFrame_new(-0.386, -0.002, -0.753),
        ["BP-77"] = CFrame_new(-0.342, 0, -0.347),
        ["Golden Hawk"] = CFrame_new(-0.124, -0.184, 0.658),
        ["EVO 3 Micro"] = CFrame_new(-0.389, 0, -0.429),
        ["SW-762"] = CFrame_new(-0.34, -0.166, -0.459),
        ["Burning Fang"] = CFrame_new(-0.492, 0.13, -0.491),
        ["Faketech Origin"] = CFrame_new(-0.492, 0.13, -0.491),
        ["Freeze Gun"] = CFrame_new(-0.292, 0, 0.337),
        Pistol = CFrame_new(0, -0.12, 0.86),
        ["BP-556"] = CFrame_new(-0.375, -0.287, -0.15),
        M416 = CFrame_new(-0.418, 0.249, -0.738),
        ["KV-45"] = CFrame_new(-0.389, -0.232, -0.539),
        ["Laser Pistol"] = CFrame_new(-0.168, -0.062, 0.609),
        ["Laser Rifle"] = CFrame_new(-0.326, -0.151, -0.316),
        M110 = CFrame_new(-0.485, -0.272, 0.363),
        M16A4 = CFrame_new(-0.3, 0.011, -1.044),
        M4 = CFrame_new(-0.379, 0.18, -0.944),
        M9 = CFrame_new(-0.266, -0.059, 1.031),
        SMG9 = CFrame_new(-0.382, 0.078, -0.283),
        SMG46 = CFrame_new(-0.425, 0.254, -0.108),
        SMG9X = CFrame_new(-0.395, 0.062, 0.01),
        Limb = CFrame_new(-0.395, 0.062, 0.01),
        ["PDW-28"] = CFrame_new(-0.383, -0.218, 0.32),
        ["BR-762"] = CFrame_new(-0.364, -0.182, -0.445),
        SMG25 = CFrame_new(-0.422, 0.06, -0.147),
        M250 = CFrame_new(-0.542, -0.06, 0.235),
        ["Spas - 12"] = CFrame_new(-0.39, -0.342, -0.337)
    },
    RightArmPosition = {
        ["AA-12"] = CFrame_new(0.343, 0.219, 0.638),
        ["Honey Badger"] = CFrame_new(0.31, 0.278, 0.431),
        ACR = CFrame_new(0.423, -0.153, 0.731),
        ["KV-12"] = CFrame_new(0.474, -0.06, 0.62),
        ["AK-47"] = CFrame_new(0.447, 0.125, 0.536),
        ["AKS-74U"] = CFrame_new(0.447, 0.125, 0.536),
        ["ARX-200"] = CFrame_new(0.393, 0.099, 0.145),
        ["APC556 PDW"] = CFrame_new(0.516, -0.047, 0.682),
        ["BP-77"] = CFrame_new(0.354, 0.11, 0.261),
        ["Golden Hawk"] = CFrame_new(0.162, -0.005, 0.615),
        ["EVO 3 Micro"] = CFrame_new(0.26, 0.049, 0.252),
        ["SW-762"] = CFrame_new(0.453, -0.1, 0.78),
        ["Burning Fang"] = CFrame_new(0.507, 0.025, 0.603),
        ["Faketech Origin"] = CFrame_new(0.507, 0.025, 0.603),
        ["Freeze Gun"] = CFrame_new(0.259, 0.171, 0.406),
        Pistol = CFrame_new(0.132, 0, 0.816),
        ["BP-556"] = CFrame_new(0.307, -0.444, 0.417),
        M416 = CFrame_new(0.456, 0.14, 0.56),
        ["KV-45"] = CFrame_new(0.378, 0.05, 0.645),
        ["Laser Pistol"] = CFrame_new(0.292, 0.178, 0.424),
        ["Laser Rifle"] = CFrame_new(0.342, 0, 0.109),
        M110 = CFrame_new(0.312, -0.138, -0.353),
        M16A4 = CFrame_new(0.405, 0.026, 0.594),
        M4 = CFrame_new(0.44, 0.031, 0.473),
        M9 = CFrame_new(0.202, -0, 0.854),
        SMG9 = CFrame_new(0.45, -0.07, 0.787),
        SMG46 = CFrame_new(0.372, 0.155, 0.389),
        SMG9X = CFrame_new(0.362, -0.199, 0.932),
        Limb = CFrame_new(0.362, -0.199, 0.932),
        ["PDW-28"] = CFrame_new(0.421, -0.246, 1.228),
        ["BR-762"] = CFrame_new(0.414, -0.331, 0.835),
        SMG25 = CFrame_new(0.411, -0.218, 0.921),
        M250 = CFrame_new(0.288, 0.004, 1.7),
        ["Spas - 12"] = CFrame_new(0.443, -0.338, 1.252)
    },
    LeftArmRotation = {
        ["AA-12"] = CFrame_Angles(1.5507599469820017, 0.3135134935357414, 0.09901252846563832),
        ["Honey Badger"] = CFrame_Angles(1.7463066363754463, 0.2447300677146449, 0.14191272147965894),
        ACR = CFrame_Angles(-1.805211498630255, -1.3239195041002987, 2.72393536358755),
        ["KV-12"] = CFrame_Angles(-2.944492621162073, -1.3295045577066804, 1.5739379194484866),
        ["AK-47"] = CFrame_Angles(1.843015330228452, -0.836588670358442, 0.3078237201742399),
        ["AKS-74U"] = CFrame_Angles(1.843015330228452, -0.836588670358442, 0.3078237201742399),
        ["APC556 PDW"] = CFrame_Angles(-1.786780821729195, -1.313307902248173, 2.7063075381424073),
        ["ARX-200"] = CFrame_Angles(1.868654216940249, -0.531557476987393, 0.5519952825282466),
        ["BP-77"] = CFrame_Angles(1.891779829529174, -0.5682792044493538, 0.3084345854124379),
        ["Golden Hawk"] = CFrame_Angles(1.6179725764763033, -0.3273015946264966, 0),
        ["EVO 3 Micro"] = CFrame_Angles(1.7919469963150982, 0.3367787324648258, 0.10115928344559134),
        ["SW-762"] = CFrame_Angles(1.836609971873633, -0.4745201170322183, 0.1693143907359699),
        ["Burning Fang"] = CFrame_Angles(-2.2765900230088834, -1.3246176358010964, 2.36383903231608),
        ["Faketech Origin"] = CFrame_Angles(-2.2765900230088834, -1.3246176358010964, 2.36383903231608),
        ["Freeze Gun"] = CFrame_Angles(1.873192072995434, -0.1467647368002032, 0.1168672467135403),
        Pistol = CFrame_Angles(1.635879654601765, -0, 0.1158549557473836),
        ["BP-556"] = CFrame_Angles(-1.9997808036425828, -1.4497402898765697, 2.540815418468305),
        M416 = CFrame_Angles(-1.9840379337895941, -1.4147987982516435, 2.6634247984209067),
        ["KV-45"] = CFrame_Angles(-2.1603161882410213, -1.4444344889505072, 2.4316799803410993),
        ["Laser Pistol"] = CFrame_Angles(1.411831738523253, 1.0694679524520454, 0.3633775502652194),
        ["Laser Rifle"] = CFrame_Angles(1.1178135727322884, 1.2001582068413807, 0.4463330496125099),
        M110 = CFrame_Angles(0.5537755183652808, 1.142562341525568, 1.0923492189456911),
        M16A4 = CFrame_Angles(-2.284356738180258, -1.3914462928599594, 2.295526845393022),
        M4 = CFrame_Angles(-2.0990027716184603, -1.3581105041468675, 2.5368186144812377),
        M9 = CFrame_Angles(1.4584669361365414, 0.8554731328650207, 0.20064305080926814),
        SMG9 = CFrame_Angles(-2.2708304364773024, -1.4474713618489772, 2.2882837289972455),
        SMG46 = CFrame_Angles(-1.914207310417301, -1.456459807496748, 2.7301836423096897),
        SMG9X = CFrame_Angles(-1.7380686823060332, -1.4099118763460592, 2.9421713332569213),
        Limb = CFrame_Angles(-1.7380686823060332, -1.4099118763460592, 2.9421713332569213),
        ["PDW-28"] = CFrame_Angles(-1.6231562043547265, -1.3089969389957472, 3.001966313430247),
        ["BR-762"] = CFrame_Angles(-2.02836929679025, -1.39127175993476, 2.6385364032874676),
        SMG25 = CFrame_Angles(-2.0393648710778143, -1.4301751489617134, 2.6249402884144315),
        M250 = CFrame_Angles(-2.6585553298078426, -1.2821188685150344, 2.010217872569509),
        ["Spas - 12"] = CFrame_Angles(-1.8177080560745345, -1.407276429175548, 2.870246314782235)
    },
    RightArmRotation = {
        ["AA-12"] = CFrame_Angles(1.4677346344646314, 0.022602013813326566, -0.08415977653116657),
        ["Honey Badger"] = CFrame_Angles(1.478642942289596, 0.13547245653979986, -0.071715578964447),
        ACR = CFrame_Angles(-1.9189371526902055, 1.224051764301183, -2.645727159805684),
        ["KV-12"] = CFrame_Angles(-2.0839056735887094, 1.2203516662869553, -2.5564012086886145),
        ["AK-47"] = CFrame_Angles(1.747598180021922, 0.7606144880191288, -0.23808036326454649),
        ["AKS-74U"] = CFrame_Angles(1.747598180021922, 0.7606144880191288, -0.23808036326454649),
        ["APC556 PDW"] = CFrame_Angles(-1.99452736259408, 1.1353192251297914, -2.6410671307028593),
        ["ARX-200"] = CFrame_Angles(1.462638273048808, 0.44989352128657834, -0.16514305382370345),
        ["BP-77"] = CFrame_Angles(1.6552528092989023, 0.419821498274716, -0.29340730055276676),
        ["Golden Hawk"] = CFrame_Angles(1.5815301016946617, 0.09079202768874502, -0.1029569725751455),
        ["EVO 3 Micro"] = CFrame_Angles(1.5099366957778544, 0.11512191746154597, -0.1700299757292876),
        ["SW-762"] = CFrame_Angles(1.5644607816101572, 0.38259362532967695, -0.16713272917097702),
        ["Burning Fang"] = CFrame_Angles(-2.0373926490230607, 1.1695102251763603, -2.629041812156619),
        ["Faketech Origin"] = CFrame_Angles(-2.0373926490230607, 1.1695102251763603, -2.629041812156619),
        ["Freeze Gun"] = CFrame_Angles(1.525470126120604, 0.03347541505325124, -0.334562164314793),
        Pistol = CFrame_Angles(1.5816697280348213, -0, -0.09838420993492035),
        ["BP-556"] = CFrame_Angles(-1.361356816555577, 1.3962634015954636, 3.141592653589793),
        M416 = CFrame_Angles(-2.018874705659401, 1.2437565315561991, -2.714405865871661),
        ["KV-45"] = CFrame_Angles(-2.0629268159797376, 1.3855994398657783, -2.696812947011558),
        ["Laser Pistol"] = CFrame_Angles(1.5815999148647415, 0.24061109067993827, -0.2599842453770753),
        ["Laser Rifle"] = CFrame_Angles(1.4988014951501305, 0.13781119773747225, -0.13353514107008616),
        M110 = CFrame_Angles(1.4489548917131725, 0.29902726074418845, -0.07595672904679322),
        M16A4 = CFrame_Angles(-2.06530046376245, 1.3731552422990587, -2.654733058745975),
        M4 = CFrame_Angles(-1.9041891205108534, 1.2892747184482114, -2.7696455366972814),
        M9 = CFrame_Angles(1.5659443114743523, 0.22781782726281985, -0.14533356681356782),
        SMG9 = CFrame_Angles(-1.9631987025207818, 1.305366654151599, -2.7446175152236827),
        SMG46 = CFrame_Angles(-1.700299757292876, 1.2949644918097127, -2.9747915369766953),
        SMG9X = CFrame_Angles(-1.711923650111158, 1.3243209298282574, -2.967688046921078),
        Limb = CFrame_Angles(-1.711923650111158, 1.3243209298282574, -2.967688046921078),
        ["PDW-28"] = CFrame_Angles(-2.1707532571679473, 1.4280982071518402, -2.5524393112865873),
        ["BR-762"] = CFrame_Angles(-2.0201662493058765, 1.396804453663582, -2.6977205182225954),
        SMG25 = CFrame_Angles(-2.1320069477736734, 1.406299044794431, -2.5864906849929965),
        M250 = CFrame_Angles(-1.577201685149716, 1.4127567630268099, 2.8150066439566146),
        ["Spas - 12"] = CFrame_Angles(-1.931712962814804, 1.2864996449375403, -2.7475147617819933)
    },
    CameraFloorRanges = { { 121, 123.75, 120 }, { 110, 115.75, 109 }, { 75, 77.75, 74 } }
};
DeltaFramework.RunService.Heartbeat:Connect(function(p944) -- Line: 11259
    -- upvalues: u31 (copy), u12 (ref), u447 (ref), CFrame_new (copy), CFrame_Angles (copy), DeltaFramework (copy), u82 (ref), u193 (ref), Player (copy), Mode (copy), u15 (copy), u936 (ref), u27 (ref), workspace_GetAttribute (copy), u928 (ref), Color3_fromRGB (copy), WeaponUI (copy), u25 (ref), u397 (ref), u26 (ref), u14 (copy), u69 (ref), u73 (ref), AmbientReverb (ref), GunRemote (copy), u401 (ref), TweenInfo_new_ret (ref), u70 (ref), u272 (ref), u24 (ref), u190 (ref), u1 (copy), u651 (ref), u943 (copy), u412 (ref), Reset (copy), u178 (copy), shared_Camera (copy), u68 (ref), u184 (ref), u67 (ref), u91 (copy), u925 (ref), u926 (ref), u927 (ref), u92 (copy), u20 (copy), u93 (ref), u182 (ref), CFrame_fromEulerAnglesYXZ (copy), u181 (ref), Vector3_new (copy), u94 (ref), GunVisuals (copy), Folder (copy), u95 (ref), l_Content (copy), u274 (ref), u81 (ref), Color3_new (copy), u685 (copy), u192 (ref), u18 (copy), u58 (copy), u23 (copy), u21 (copy), GameSettings (copy), ColorSequence_new (copy), u84 (copy), LookOffset (copy), u72 (ref), u402 (ref), u183 (ref), u9 (copy), u931 (ref), u932 (ref), u929 (ref), u930 (ref), u19 (copy), u13 (ref), RaycastParams_new_ret (copy), u79 (ref), u180 (ref), u179 (ref), u80 (ref), u287 (ref), FullScreenUI (copy), u924 (ref), u74 (ref), u75 (ref), u65 (copy)
    if u31.RestoringCamera then
        return;
    end;

    local v945 = workspace.CurrentCamera or u31.RestorePlayerCamera();

    if not v945 then
        return;
    end;

    if v945.CameraType ~= Enum.CameraType.Scriptable then
        v945.CameraType = Enum.CameraType.Scriptable;
    end;

    if not u12 then
        return;
    end;

    if shared.InMenu then
        u447 = true;
        u31.ViewMovementLock:Hold("Menu", u12);
        v945.CFrame = CFrame_new(520.138, -17.788, -262.185) * CFrame_Angles(-1.5707963267948966, -3.141592653589793, 0);
        DeltaFramework.UIS.MouseBehavior = Enum.MouseBehavior.Default;
        DeltaFramework.UIS.MouseIconEnabled = u82 or not u193;

        return;
    end;

    if u447 then
        u447 = nil;
        u31.ViewMovementLock:Release("Menu", u12);
        u31.RetrySpawnAnchorRelease();
        FixJumpPower();
        local MenuSpawnCharacter = u31.MenuSpawnCharacter;
        u31.MenuSpawnCharacter = nil;

        if MenuSpawnCharacter and MenuSpawnCharacter == Player.Character then
            local v946 = shared.CheckIsPendingAreaLoad and shared.CheckIsPendingAreaLoad();
            local u947 = Mode.Value == "Roleplay" and 0 or (v946 and 2 or 1);
            task.spawn(function() -- Line: 11297
                -- upvalues: u15 (ref), MenuSpawnCharacter (copy), Player (ref), u31 (ref), u947 (copy)
                local u948 = u15:WaitForChild(MenuSpawnCharacter, "HumanoidRootPart", 10);

                if MenuSpawnCharacter ~= Player.Character or (not u948 or u948.Parent ~= MenuSpawnCharacter) then
                    return;
                end;

                if u31.IsSCPSpawnManaged(MenuSpawnCharacter) then
                    return;
                end;

                if shared.InMenu then
                    u31.MenuSpawnCharacter = MenuSpawnCharacter;

                    return;
                end;

                u31.RequestSpawnAnchor(MenuSpawnCharacter, u947);
                u948.Anchored = true;
                task.delay(u947, function() -- Line: 11310
                    -- upvalues: u31 (ref), MenuSpawnCharacter (ref), u948 (copy)
                    u31.ReleaseSpawnAnchor(MenuSpawnCharacter, u948);
                end);
            end);
        end;
    end;

    if u936 then
        DeltaFramework.UIS.MouseBehavior = Enum.MouseBehavior.Default;
        DeltaFramework.UIS.MouseIconEnabled = u82 and not u27;
        local v949 = CFrame_new(-1951.687, 40.44, -41.228) * CFrame_Angles(0.10616837839881507, -0.3446676206838402, 0.03598868917612307);
        local v950 = CFrame_new(-164.81, -119.172, 136.714) * CFrame_Angles(0.026179938779914945, -0.0586954227445693, 0);
        local v951 = CFrame_new(-42.866, -476.008, -61.311) * CFrame.fromOrientation(0, -1.5707963267948966, 0);
        local v952 = CFrame_new(-15.474, -61.431, -61.765) * CFrame.fromOrientation(0, 1.5707963267948966, 0);
        CFrame_new();

        if Mode.Value == "SCP-076 Mission" and (workspace_GetAttribute(workspace, "GameStatus") == "Intermission" or workspace_GetAttribute(workspace, "GameStatus") == "Introduction") then
            v945.FieldOfView = 70;
            v950 = v951;
        elseif Mode.Value == "SCP-076 Mission" and workspace_GetAttribute(workspace, "GameStatus") == "Rising Cutscene" then
            v945.FieldOfView = 70;
            v950 = v952;
        elseif Mode.Value == "SCP-093 Mission" then
            v945.FieldOfView = 35;
        else
            v945.FieldOfView = 35;
            v950 = v949;
        end;

        if u928 then
            local AbsoluteSize = WeaponUI.AbsoluteSize;
            local v953 = (AbsoluteSize.X / 2 - DeltaFramework.Mouse.X) / AbsoluteSize.X;
            v945.CFrame = v950 * CFrame.fromOrientation(math.rad((AbsoluteSize.Y / 2 - DeltaFramework.Mouse.Y) / AbsoluteSize.Y), math.rad(v953), 0);

            return;
        end;

        u928 = true;

        if Mode.Value == "EVENT" then
            local Atmosphere = Instance.new("Atmosphere");
            Atmosphere.Density = 0.761;
            Atmosphere.Color = Color3_fromRGB(170, 235, 255);
            Atmosphere.Decay = Color3_fromRGB(80, 90, 90);
            Atmosphere.Haze = 10;
            Atmosphere.Parent = DeltaFramework.Lighting;
        end;

        if v949 then
            task.spawn(function() -- Line: 11355
                -- upvalues: Player (ref)
                pcall(function() -- Line: 11355
                    -- upvalues: Player (ref)
                    Player:RequestStreamAroundAsync(Vector3.new(-1951.687, 40.44, -41.228));
                end);
            end);
        end;

        for _, child in ipairs(DeltaFramework.PlayerGui:GetChildren()) do
            if child.ClassName == "ScreenGui" then
                local Name = child.Name;

                if Name ~= "Menu" and (Name ~= "AreaLoading" and (Name ~= "Watermark" and (Name ~= "Missions" and (Name ~= "Minigames" and (Name ~= "Paused" and (Name ~= "Notification" and (Name ~= "AddonCommandsUI" and (Name ~= "Dialogue" or Mode.Value == "EVENT")))))))) then
                    child.Enabled = false;
                end;
            end;
        end;

        v945.CFrame = v950;

        return;
    end;

    if u928 then
        u928 = false;
        DeltaFramework.UIS.MouseIconEnabled = u82 and not u27;

        for _, child in ipairs(DeltaFramework.PlayerGui:GetChildren()) do
            if child.ClassName == "ScreenGui" then
                local Name = child.Name;

                if Name ~= "Menu" and (Name ~= "AreaLoading" and (Name ~= "Watermark" and (Name ~= "Missions" and (Name ~= "Minigames" and (Name ~= "Paused" and Name ~= "Notification"))))) then
                    child.Enabled = true;
                end;
            end;
        end;

        if Mode.Value == "EVENT" then
            DeltaFramework.Lighting.Atmosphere:Destroy();
        end;
    end;

    if not u31.Hum then
        return;
    end;

    local u954 = u25 and u25.Obj and u25.Obj.Name;

    if u397 then
        local v955 = not u31.Climbing;

        if u25 and (u26 or u31.TempAiming) and not (not v955 or u14.Cache.AimPistol and u14.Cache.AimPistol.IsPlaying or u14.Cache.Aim and u14.Cache.Aim.IsPlaying) then
            u14:Play(u25.Pistol and not u25.Shotgun and "AimPistol" or "Aim", 0.25);
        elseif u25 and (v955 and not (u14.Cache.IdlePistol and u14.Cache.IdlePistol.IsPlaying)) and not (u14.Cache.IdleMinigun and u14.Cache.IdleMinigun.IsPlaying or u14.Cache.Idle and u14.Cache.Idle.IsPlaying) then
            u14:Play(u25.Pistol and not u25.Shotgun and "IdlePistol" or (u954 == "Minigun" and "IdleMinigun" or "Idle"), 0.25);
        elseif u31.EquippedAnimation and (v955 and (u14.Cache[u31.EquippedAnimation] and not (u14.Cache[u31.EquippedAnimation].IsPlaying or u31.EquippedAnimation == "Spear" and (u12 and (u12:FindFirstChild("Spear") and u12.Spear:GetAttribute("Ready") == false))))) then
            u14:Play(u31.EquippedAnimation);
        end;

        if u31.Hum.Health >= 25 or u31.CannotCripple then
            if u25 and (u69 and (v955 and not (u31.Hum.Sit or (vector.magnitude(u31.Hum.MoveDirection) <= 0 or (u31["001"] or (u31.Use001Run or (u14.Cache.RunPistol.IsPlaying or u14.Cache.Run.IsPlaying))))))) then
                if u31.Is076 then
                    u14:Play("SCP076Run");
                else
                    u14:Play(u25.Pistol and not u25.Shotgun and "RunPistol" or "Run", 0.15);
                end;

                u14:AdjustSpeed("SCP001Run", 1);
            end;

            if u73 then
                u14:Stop("Injured");
                u73 = false;
                shared.FixCharacterSpeed();
                FixJumpPower();

                if u69 and (u31.AbleSwordEquipped and not (u31.Climbing or (u31["001"] or u31.Use001Run))) then
                    u14:Play("Medkit", 0.15);
                elseif u69 and (u31["001"] or u31.Use001Run) then
                    u14:Play("SCP001Run", 0.15);
                elseif not u69 and (u31["001"] or u31.Use001Run) then
                    u14:Play("SCP001Run", 0.15);
                    u14:AdjustSpeed("SCP001Run", 0.5);
                end;

                DeltaFramework.SoundService.AmbientReverb = AmbientReverb;
                u31.Blur.Enabled = false;
                u31.Blur.Size = 0;
            end;
        elseif u31.Hum:GetState() ~= Enum.HumanoidStateType.None then
            u14:Play("Injured");

            if not u73 then
                SetRun(false);
            end;

            u73 = true;
            local shared_FixCharacterSpeed_ret = shared.FixCharacterSpeed(true);
            u31.Hum.WalkSpeed = shared_FixCharacterSpeed_ret / 2.3;
            u31.Hum.JumpPower = u31.Hum.SeatPart and FixJumpPower(nil, true) or 0;

            if u25 then
                u14:Stop(u25.Pistol and "RunPistol" or "Run", 0.15);
            elseif u31.AbleSwordEquipped then
                u14:Stop("Medkit", 0.15);
            end;

            if u31["001"] or u31.Use001Run then
                u14:Play("SCP001Run", 0.15);
                u14:AdjustSpeed("SCP001Run", 0.5);
            else
                u14:Stop("SCP001Run", 0.15);
                u14:AdjustSpeed("SCP001Run", 1);
            end;

            if u31.Is076 then
                u14:Stop("SCP076Run", 0.15);
            end;

            if not u31.Blur.Enabled then
                u31.Blur.Enabled = true;
                DeltaFramework.TweenService:Create(u31.Blur, TweenInfo.new(1), {
                    Size = 8
                }):Play();
            end;

            DeltaFramework.SoundService.AmbientReverb = Enum.ReverbType.UnderWater;

            if u31.Hum.Health <= 0 then
                if u25 and (u954 == "Flamethrower" and (u25.Obj:FindFirstChild("Muzzle") and u25.Obj.Muzzle.Burn.IsPlaying)) then
                    u25.Obj.Muzzle.Burn:Stop();
                    GunRemote:FireServer();
                end;

                u31.Hum:UnequipTools();
            end;
        end;
    end;

    local CameraSubject = v945.CameraSubject;

    if not CameraSubject then
        return;
    end;

    local u956;

    if CameraSubject.ClassName == "Humanoid" then
        u956 = u31.RootPart or CameraSubject;
    else
        u956 = CameraSubject;
    end;

    if not u956 or u956.ClassName == "Humanoid" then
        return;
    end;

    local u957;

    if u956 then
        u957 = u956.CFrame;
    else
        u957 = nil;
    end;

    if u31.Hum and u31.Hum.Sit then
        local v958 = u25 and (u25.Pistol and not u25.Shotgun and "RunPistol" or "Run") or "WeaponlessRun";

        if u31.AbleSwordEquipped then
            u14:Stop("Medkit", 0.15);
        end;

        u14:Stop("SCP001Run", 0.15);
        u14:Stop("SCP076Walk", 0.15);
        u14:Stop("SCP076Run", 0.15);
        u14:Stop(v958, 0.15);

        if u69 then
            SetRun(false);
        end;

        if u26 or u31.TempAiming then
            SetAim(false);
        end;

        local SeatPart = u31.Hum.SeatPart;

        if SeatPart then
            local Name = SeatPart.Name;

            if Name == "CRCameraSeat" and (u31.Hum.Health > 0 and not u401) then
                u401 = true;
                ClearCameraSystem();
                SetupCameraSystem();
                DeltaFramework.PlayerGui.Utility.CameraSystem.Visible = true;
                DeltaFramework.TweenService:Create(DeltaFramework.PlayerGui.Utility.CameraSystem, TweenInfo_new_ret, {
                    Position = UDim2.new(0.5, 0, 0.5, 0)
                }):Play();
            elseif u401 and (Name ~= "CRCameraSeat" and not u31.ViewingCameras) then
                ClearCameraSystem();
                u401 = false;
                DeltaFramework.TweenService:Create(DeltaFramework.PlayerGui.Utility.CameraSystem, TweenInfo_new_ret, {
                    Position = UDim2.new(0.5, 0, -1, 0)
                }):Play();
                task.delay(0.5, function() -- Line: 11564
                    -- upvalues: DeltaFramework (ref)
                    if DeltaFramework.PlayerGui.Utility.CameraSystem.Position.Y.Scale < -0.75 then
                        DeltaFramework.PlayerGui.Utility.CameraSystem.Visible = false;
                    end;
                end);
                local _ = workspace.CurrentCamera;
                u31.ReleaseCameraAnchor();
                task.delay(0.25, function() -- Line: 11574
                    if shared.ForceLightsUpdate then
                        shared.ForceLightsUpdate();
                    end;
                end);
            end;
        end;
    elseif u401 and (CameraSubject and (CameraSubject.Name ~= "CameraSystemPart" and not u31.ViewingCameras)) then
        ClearCameraSystem();
        u401 = false;
        local v959 = u12:FindFirstChildWhichIsA("Tool");

        if v959 then
            v959 = v959.Name == "Tablet";
        end;

        if not v959 then
            DeltaFramework.TweenService:Create(DeltaFramework.PlayerGui.Utility.CameraSystem, TweenInfo_new_ret, {
                Position = UDim2.new(0.5, 0, -1, 0)
            }):Play();
            task.delay(0.5, function() -- Line: 11593
                -- upvalues: DeltaFramework (ref)
                if DeltaFramework.PlayerGui.Utility.CameraSystem.Position.Y.Scale < -0.75 then
                    DeltaFramework.PlayerGui.Utility.CameraSystem.Visible = false;
                end;
            end);
        end;

        local _ = workspace.CurrentCamera;
        u31.ReleaseCameraAnchor();
        task.delay(0.25, function() -- Line: 11604
            if shared.ForceLightsUpdate then
                shared.ForceLightsUpdate();
            end;
        end);
    end;

    if u31.Hum and (u31.Hum.Health > 0 and (u31.ViewingCameras and not u401)) then
        u401 = true;
        ClearCameraSystem();
        SetupCameraSystem();
        DeltaFramework.PlayerGui.Utility.CameraSystem.Visible = true;
        DeltaFramework.TweenService:Create(DeltaFramework.PlayerGui.Utility.CameraSystem, TweenInfo_new_ret, {
            Position = UDim2.new(0.5, 0, 0.5, 0)
        }):Play();
    end;

    if u956.ClassName == "VehicleSeat" and (u956.Parent and (u956.Parent.Name == "Chassis" and u956.Parent:FindFirstChild("steeringpart"))) then
        local Throttle = u956.Throttle;
        local Steer = u956.Steer;
        pcall(function() -- Line: 11626
            -- upvalues: u956 (ref), Steer (copy), Throttle (copy)
            local rearleftdrive = u956.Parent.rearleftwheel.rearleftdrive;
            local rearrightdrive = u956.Parent.rearrightwheel.rearrightdrive;
            local frontleftdrive = u956.Parent.frontleftwheel.frontleftdrive;
            local frontrightdrive = u956.Parent.frontrightwheel.frontrightdrive;
            u956.Parent.steeringpart.steermotor.TargetAngle = 25 * Steer;

            if u956.MaxSpeed <= 0 then
                rearleftdrive.AngularVelocity = 0;
                rearrightdrive.AngularVelocity = 0;
                frontleftdrive.AngularVelocity = 0;
                frontrightdrive.AngularVelocity = 0;

                return;
            end;

            local v960 = u956:GetAttribute("VehicleSpeed") or 30;
            rearleftdrive.AngularVelocity = v960 * Throttle;
            rearrightdrive.AngularVelocity = v960 * -Throttle;
            frontleftdrive.AngularVelocity = v960 * Throttle;
            frontrightdrive.AngularVelocity = v960 * -Throttle;
        end);
    end;

    if u25 and (u25.Obj and (u954 == u25.Obj.Name and (u954 ~= "Flamethrower" and not (u70 or u25.UnderbarrelMode)))) then
        u272 = u272 + p944;

        if u272 >= 10 then
            if u25.Obj:FindFirstChild("CurrentAmmo") then
                u25.CurrentAmmo = u25.Shotgun and u25.Obj.CurrentAmmo.Value / u25.Count or u25.Obj.CurrentAmmo.Value;
                u25.Ammo = u25.Obj.Ammo.Value;
                local CurrentAmmo = u25.CurrentAmmo;

                if u12:GetAttribute("Dementia") and tonumber(WeaponUI.Main.Clip.Text) then
                    local v961 = tonumber(WeaponUI.Main.Clip.Text) - 1;

                    if v961 <= 1 then
                        v961 = math.random(CurrentAmmo, CurrentAmmo + 3);
                    end;

                    local SetWeaponText = u31.SetWeaponText;
                    local Clip = WeaponUI.Main.Clip;
                    local v962;

                    if u25.Ammo == -1 then
                        v962 = "...";
                    else
                        local math_floor_ret = math.floor(v961);
                        v962 = tostring(math_floor_ret);
                    end;

                    SetWeaponText(Clip, v962);
                else
                    local SetWeaponText = u31.SetWeaponText;
                    local Clip = WeaponUI.Main.Clip;
                    local v963;

                    if u25.Ammo == -1 then
                        v963 = "...";
                    else
                        local math_floor_ret = math.floor(CurrentAmmo);
                        v963 = tostring(math_floor_ret);
                    end;

                    SetWeaponText(Clip, v963);
                end;

                u31.SetWeaponText(WeaponUI.Main.Ammo, u25.Ammo == -1 and "..." or tostring(u25.Ammo));
                u31.SetWeaponText(WeaponUI.Main.Clip.Back, WeaponUI.Main.Clip.Text);
                u31.SetWeaponText(WeaponUI.Main.Ammo.Back, WeaponUI.Main.Ammo.Text);

                if u24 ~= "Mobile" then
                    local v964;

                    if u25.CurrentAmmo == 0 then
                        v964 = u25.Ammo > 0;
                    else
                        v964 = false;
                    end;

                    WeaponUI.Reload.Visible = v964;
                end;
            else
                UnequipGun();
            end;

            u272 = u25 and u25.Ammo == -1 and 10 or 0;
        end;
    end;

    if (u26 or u31.TempAiming) and u190 then
        u190 = false;
    end;

    if shared.AddonCommandsOpen and not (u31.YesNoPrompt and u31.YesNoPrompt.Visible) then
        local v965 = DeltaFramework.UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2);
        local v966 = v965 and Enum.MouseBehavior.LockCurrentPosition or Enum.MouseBehavior.Default;
        u31.MouseBehaviorDefault = not v965 or nil;

        if DeltaFramework.UIS.MouseBehavior ~= v966 then
            DeltaFramework.UIS.MouseBehavior = v966;
        end;

        DeltaFramework.UIS.MouseIconEnabled = true;
    elseif u31.YesNoPrompt and u31.YesNoPrompt.Visible then
        if not u31.MouseBehaviorDefault then
            u31.MouseBehaviorDefault = true;
            DeltaFramework.UIS.MouseBehavior = Enum.MouseBehavior.Default;
        end;

        DeltaFramework.UIS.MouseIconEnabled = true;
    elseif (u27 or u25 and u25.Obj) and (u31.PopupUI and (u31.PopupUI.Visible and u31.PopupUI.BackgroundTransparency < 0.6) or (u31.DailyRewardsUI and u31.DailyRewardsUI.Visible or (u27 and (u31.MissionButtons and (u31.MissionButtons.Visible and (Player:GetAttribute("WithinTutorial") and (u31.MissionButtons.Next.Visible or u31.MissionButtons.SwitchTeam.Visible)))) or (u31.TutorialScreenUI and (u31.TutorialScreenUI.Visible and u31.TutorialScreenUI.Position.X.Scale <= 0.6) or u31.TutorialVideoUI and u31.TutorialVideoUI.Visible)))) then
        if u190 then
            if next(u1) ~= nil then
                if not u31.MouseBehaviorDefault then
                    u31.MouseBehaviorDefault = true;
                    DeltaFramework.UIS.MouseBehavior = Enum.MouseBehavior.Default;
                end;
            else
                u31.MouseBehaviorDefault = nil;
                DeltaFramework.UIS.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition;
            end;
        elseif not u31.MouseBehaviorDefault then
            u31.MouseBehaviorDefault = true;
            DeltaFramework.UIS.MouseBehavior = Enum.MouseBehavior.Default;
        end;

        DeltaFramework.UIS.MouseIconEnabled = true;
    elseif u27 then
        if u651 then
            if not u31.MouseBehaviorDefault then
                u31.MouseBehaviorDefault = true;
                DeltaFramework.UIS.MouseBehavior = Enum.MouseBehavior.Default;
            end;

            DeltaFramework.UIS.MouseIconEnabled = u82 or (not u193 or game:GetService("GamepadService").GamepadCursorEnabled);
        elseif u31.InAirVehicle then
            u31.MouseBehaviorDefault = nil;
            DeltaFramework.UIS.MouseBehavior = Enum.MouseBehavior.LockCenter;
            DeltaFramework.UIS.MouseIconEnabled = false;
        else
            local UtilityFrames = u943.UtilityFrames;
            local v967 = nil;
            local v968 = next(u1) ~= nil;

            if v968 then
                if not u31.MouseBehaviorDefault then
                    u31.MouseBehaviorDefault = true;
                    DeltaFramework.UIS.MouseBehavior = Enum.MouseBehavior.Default;
                end;
            else
                if DeltaFramework.PlayerGui and DeltaFramework.PlayerGui:FindFirstChild("Utility") then
                    for _, v in ipairs(UtilityFrames) do
                        local v969 = DeltaFramework.PlayerGui.Utility:FindFirstChild(v);

                        if v969 and v969.Position.Y.Scale >= 0.3 then
                            v967 = true;
                            break;
                        end;
                    end;
                end;

                if v967 then
                    if not u31.MouseBehaviorDefault then
                        u31.MouseBehaviorDefault = true;
                        DeltaFramework.UIS.MouseBehavior = Enum.MouseBehavior.Default;
                    end;
                else
                    u31.MouseBehaviorDefault = nil;
                    DeltaFramework.UIS.MouseBehavior = Enum.MouseBehavior.LockCenter;
                end;
            end;

            local v970;

            if v968 or (v967 or u31.CharacterViewing) then
                v970 = u82 or not u193 or (game:GetService("GamepadService").GamepadCursorEnabled or false);
            else
                v970 = false;
            end;

            if DeltaFramework.UIS.MouseIconEnabled ~= v970 then
                DeltaFramework.UIS.MouseIconEnabled = v970;
            end;
        end;
    elseif u31.InAirVehicle then
        u31.MouseBehaviorDefault = nil;
        DeltaFramework.UIS.MouseBehavior = Enum.MouseBehavior.LockCenter;
        DeltaFramework.UIS.MouseIconEnabled = false;
    elseif u25 or u190 then
        if u190 then
            if next(u1) ~= nil then
                if not u31.MouseBehaviorDefault then
                    u31.MouseBehaviorDefault = true;
                    DeltaFramework.UIS.MouseBehavior = Enum.MouseBehavior.Default;
                end;
            else
                u31.MouseBehaviorDefault = nil;
                DeltaFramework.UIS.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition;
            end;

            DeltaFramework.UIS.MouseIconEnabled = true;
        else
            u31.MouseBehaviorDefault = nil;
            DeltaFramework.UIS.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition;

            if u25 or u190 then
                DeltaFramework.UIS.MouseIconEnabled = false;
            end;
        end;
    else
        if not u31.MouseBehaviorDefault then
            u31.MouseBehaviorDefault = true;
            DeltaFramework.UIS.MouseBehavior = Enum.MouseBehavior.Default;
        end;

        DeltaFramework.UIS.MouseIconEnabled = u82;
    end;

    if (In1299 or InMSBed) and (u412 and not u31.Hum.PlatformStand) then
        pcall(function() -- Line: 11845
            -- upvalues: u31 (ref), Reset (ref)
            u31.Hum.PlatformStand = true;
            Reset:FireServer();
        end);
    end;

    if u31.Hum and not (u31.Hum.SeatPart or (u31.Hum.Health >= 25 or u31.CannotCripple)) then
        u31.Hum.JumpPower = 0;
    end;

    if (u69 or (u31["001"] or u31.Use001Run)) and (u31.Hum and u31.Hum.MoveDirection == u178) then
        local v971 = u25 and (u25.Pistol and not u25.Shotgun and "RunPistol" or "Run") or "WeaponlessRun";

        if u31.AbleSwordEquipped then
            u14:Stop("Medkit", 0.15);
        end;

        local v972 = u31.Is076 and "SCP076Run" or v971;
        u14:Stop("SCP001Run", 0.15);
        u14:Stop(v972, 0.15);

        if u25 and not (u26 or u31.TempAiming) then
            shared.UpdateHintInfo("Aim", true, true);
        end;

        if not (u26 or u31.TempAiming) then
            shared_Camera.FOV = 70;
        end;
    elseif (u69 or u31.Hum and (u31.Hum.MoveDirection ~= u178 and (u31["001"] or u31.Use001Run))) and not (u31.Hum.Sit or u31.Climbing) then
        local v973 = u25 and (u25.Pistol and not u25.Shotgun and "RunPistol" or "Run") or "WeaponlessRun";

        if u69 and (u26 or u31.TempAiming) and (u954 and u954 ~= "Limb") then
            SetAim(false);
        end;

        if u31.AbleSwordEquipped then
            u14:Play("Medkit", 0.15);
        end;

        if u31.Is076 then
            u14:Stop("SCP076Walk", 0.15);
            v973 = "SCP076Run";
        end;

        if u31["001"] or u31.Use001Run then
            u14:Play("SCP001Run", 0.15);

            if u69 then
                u14:AdjustSpeed("SCP001Run", 1);
            else
                u14:AdjustSpeed("SCP001Run", 0.75);
            end;
        else
            u14:Play(v973, 0.15);
        end;

        shared_Camera.FOV = 80;
    elseif u69 or not (u31.Hum and (u31.Hum.MoveDirection ~= u178 and not (u31.Hum.Sit or u31.Climbing))) then
        if (u31.Hum and (u31.Hum.MoveDirection == u178 or u31.Hum.Sit) or u31.Climbing) and u31.Is076 then
            u14:Stop("SCP076Walk", 0.15);
        end;
    elseif u31.Is076 then
        u14:Play("SCP076Walk", 0.15);
    end;

    if u31.Is076 and u12 == Player.Character then
        u14:Play("SCP076Idle", 0.15);
    end;

    u31.ResumeCombatRun();

    if u31.Hum and u68 then
        if u31.Hum.MoveDirection == u178 then
            u14:Play("Crouch", 0.15);
            u14:Stop("CrouchWalk", 0.15);
        else
            u14:Play("CrouchWalk", 0.15);
            u14:Stop("Crouch", 0.15);
        end;

        if u31.Hum.Sit then
            SetCrouch(false);
        end;
    end;

    if u31.Hum and (u31.Hum.Health > 0 and (u24 == "Mobile" or DeltaFramework.UIS.PreferredInput == Enum.PreferredInput.Touch)) and not u31.UsedMobileRunButton then
        local vector_magnitude_ret = vector.magnitude(u31.Hum and u31.Hum.MoveDirection or Vector3.new(0, 0, 0));

        if math.abs(vector_magnitude_ret) >= 0.9 then
            if not (u69 or (u26 or (u31.TempAiming or u68))) then
                SetRun(true);
            end;
        elseif u69 and not DeltaFramework.UIS:IsKeyDown(Enum.KeyCode.LeftShift) then
            SetRun(false);
        end;
    end;

    local v974 = true;

    if u31.Hum and (u31.Hum.Health > 0 and (vector.magnitude(u31.Hum.MoveDirection) ~= 0 and not (u68 or u31.Hum.AutoRotate))) then
        local Position = (u957 + u31.Hum.MoveDirection).Position;
        local StrafeOffsets = u943.StrafeOffsets;
        local v975 = (1 / 0);
        local v976 = "WalkFront";

        for i, v in pairs(StrafeOffsets) do
            local v977 = Position - (u957 * CFrame_new(v[1], v[2], v[3])).Position;
            local vector_magnitude_ret = vector.magnitude(v977);

            if vector_magnitude_ret < v975 then
                v976 = i;
                v975 = vector_magnitude_ret;
            end;
        end;

        if v976 ~= "WalkFront" then
            for i, _ in pairs(StrafeOffsets) do
                if i == v976 then
                    u14:Play(i, 0.25);
                else
                    u14:Stop(i, 0.25);
                end;
            end;

            v974 = nil;
        end;

        u31.Strafed = true;
    end;

    if v974 and u31.Strafed then
        u14:Stop("WalkBack");
        u14:Stop("WalkRight");
        u14:Stop("WalkLeft");
        u14:Stop("WalkBackRight");
        u14:Stop("WalkBackLeft");
        u14:Stop("WalkFrontRight");
        u14:Stop("WalkFrontLeft");
        u31.Strafed = nil;
    end;

    if not u193 then
        u184 = u178;
    end;

    if u25 then
        u25.Last = math.min(u25.Last + p944, 10);

        if not u67 then
            u25.Heat = math.max(u25.Heat - p944 * 2.5 * u25.Weight, 0);
        end;
    end;

    if u31.Hit > 0 then
        local v978 = u31;
        v978.Hit = v978.Hit - p944;
    end;

    for i, v in pairs(u91) do
        if v[1] + p944 >= 0.1 then
            GunRemote:FireServer({
                { v[2].X, v[2].Y, v[2].Z }
            });
            u91[i] = nil;
        else
            u91[i] = { v[1] + p944, v[2] };
        end;
    end;

    local v979;

    if u956 then
        v979 = u956.Name;
    end;

    local v980;

    if CameraSubject then
        v980 = CameraSubject.Name == "CameraSystemPart";
    else
        v980 = CameraSubject;
    end;

    u925 = nil;
    u926 = nil;
    u927 = nil;

    if u31.Hum and (u31.Hum.Health > 0 and (u31.LowerTorso and u31.LowerTorsoWaist)) then
        local v981 = true;
        local v982 = u92;
        local v983 = u12 and u12:FindFirstChildOfClass("Tool");
        local v984;

        if v983 then
            v984 = v983:FindFirstChild("Attack");
        else
            v984 = v983;
        end;

        if v984 then
            v984 = v984:IsA("Animation");
        end;

        local v985 = shared.MeleeRotationEnabled ~= false;
        local v986;

        if v984 then
            if v985 then
                if v983.Name == "Spear" then
                    v986 = v983:GetAttribute("Ready") ~= false;
                else
                    v986 = false;
                end;
            else
                v986 = v985;
            end;
        else
            v986 = v984;
        end;

        if v984 then
            if v985 then
                v985 = v983.Name ~= "Spear" and true or v986;
            end;
        else
            v985 = v984;
        end;

        if (u26 or (u31.TempAiming or (u67 or (u27 or v985)))) and not (u956 ~= u31.RootPart and v979 == "HumanoidRootPart" or (u31.Hum.Sit or (v980 or (In1299 or u956.CollisionGroup == "SCPNoCollide")))) then
            local v987, v988 = u15:MouseXY(v945);

            if u27 and (u26 or u31.TempAiming) and (u20("FPS Aim Down Sights") and not (DeltaFramework.UIS.VREnabled or u954 == "Minigun" and u25)) then
                local CameraInputDelta = u31.GetCameraInputDelta(p944);
                local v989 = u20("Sensitivity");
                local v990 = v989 and v989 * 2 or 1;
                shared_Camera._Sensitivity = u31.PreferredInput == Enum.PreferredInput.Touch and shared_Camera.Sensitivity / 2 * v990 or (u31.PreferredInput == Enum.PreferredInput.Gamepad and shared_Camera.Sensitivity * 0.35 * v990 or shared_Camera.Sensitivity * v990);

                if not u31.FPSMouseY then
                    u31.FPSAim = u93 and 0 or 0.25;
                    u31.FPSMouseY = -u182;
                end;

                if u31.FPSAim >= 0.05 then
                    local v991 = CFrame_new(u957.p) * CFrame_fromEulerAnglesYXZ(u182, -u181, 0) * CFrame_new(Vector3.new(2.5, 0.75, -1.5) + shared_Camera._RecoilOffset + Vector3_new(-2.5, u68 and -1.75 or -0.5, 1.5));
                    v987 = math.atan2(-v991.LookVector.x, -v991.LookVector.z);

                    if not u31.FinishedFPSAim then
                        u31.FinishedFPSAim = true;
                        local u992 = u25 and u25.Obj;
                        local GunEquipRevision = u31.GunEquipRevision;

                        local function EquipFPS() -- Line: 12075
                            -- upvalues: u31 (ref), GunEquipRevision (copy), u992 (copy), u12 (ref), u94 (ref), u25 (ref), GunVisuals (ref), u14 (ref), u954 (copy), Folder (ref), u95 (ref), DeltaFramework (ref), l_Content (ref)
                            if not (u31.GunEquipRevision == GunEquipRevision and (u992 and (u992.Parent == u12 and not (u94 or u25 and u25.Obj ~= u992))) and u25) then
                                return;
                            end;

                            u94 = u31.FirstPersonPhysics.Prepare(GunVisuals.Clone(u25.Obj));
                            local u993 = u94;
                            u94.Handle.Anchored = true;
                            task.delay(0.45, function() -- Line: 12086
                                -- upvalues: u94 (ref), u993 (copy), u31 (ref), GunEquipRevision (ref), u14 (ref)
                                if u94 == u993 and u31.GunEquipRevision == GunEquipRevision then
                                    for _, child in ipairs(u94:GetChildren()) do
                                        if child.Name == "SniperScope" then
                                            child.Transparency = u14.Cache["NVG Aim Cant"] and u14.Cache["NVG Aim Cant"].IsPlaying and 0 or 1;
                                        elseif child.Name == "FPSVisible" then
                                            child.Transparency = u14.Cache["NVG Aim Cant"] and u14.Cache["NVG Aim Cant"].IsPlaying and 1 or 0;
                                        elseif child.Name == "FPSGlass" then
                                            child.Transparency = 0.999;
                                        end;
                                    end;
                                end;
                            end);

                            for _, child in ipairs(u94:GetChildren()) do
                                local v994;

                                if child:FindFirstChild("ActualTransparency") then
                                    if u954 == "M250" and (u25.CurrentAmmo < 17 and (string.find(child.Name, "Bullet") and tonumber(child.Name:sub(7)) > u25.CurrentAmmo)) then
                                        child.Transparency = 1;
                                    else
                                        child.Transparency = child.ActualTransparency.Value;
                                    end;

                                    child.ActualTransparency:Destroy();
                                    v994 = child;
                                elseif child.ClassName == "Model" then
                                    v994 = child;

                                    for _, descendant in ipairs(child:GetDescendants()) do
                                        if descendant:IsA("BasePart") and descendant:FindFirstChild("ActualTransparency") then
                                            if u954 == "M250" and (u25.CurrentAmmo < 17 and (string.find(descendant.Name, "Bullet") and tonumber(descendant.Name:sub(7)) > u25.CurrentAmmo)) then
                                                descendant.Transparency = 1;
                                            else
                                                descendant.Transparency = descendant.ActualTransparency.Value;
                                            end;

                                            descendant.ActualTransparency:Destroy();
                                        end;
                                    end;
                                else
                                    v994 = child;
                                end;

                                if v994:FindFirstChild("SurfaceGui") and v994.SurfaceGui:FindFirstChild("Reticle") then
                                    v994.SurfaceGui.Reticle.ImageTransparency = 0;
                                    v994.SurfaceGui.ReticleOuter.ImageTransparency = 0;
                                end;

                                if v994:FindFirstChild("ReticleTPS") then
                                    v994.ReticleTPS:Destroy();
                                end;

                                if v994:IsA("BasePart") then
                                    v994.CastShadow = false;

                                    for _, descendant in ipairs(v994:GetDescendants()) do
                                        if descendant.ClassName == "Texture" then
                                            descendant.Transparency = descendant:FindFirstChild("ActualTransparency") and descendant.ActualTransparency.Value or (u25.Obj:GetAttribute("Limited") and 0.35 or 0);
                                        elseif descendant:IsA("ParticleEmitter") then
                                            local NumberSequence_new = NumberSequence.new;
                                            local math_max_ret = math.max(0.95, descendant.Transparency.Keypoints[1].Value + 0.65);
                                            local math_min_ret = math.min(math_max_ret, 1);
                                            local math_max_ret2 = math.max(0.95, descendant.Transparency.Keypoints[#descendant.Transparency.Keypoints].Value + 0.65);
                                            descendant.Transparency = NumberSequence_new(math_min_ret, (math.min(math_max_ret2, 1)));
                                        end;
                                    end;
                                end;
                            end;

                            for _, v in ipairs(GunVisuals.GetChildren(u25.Obj)) do
                                if v:FindFirstChild("SurfaceGui") and v.SurfaceGui:FindFirstChild("Reticle") then
                                    if v.SurfaceGui.Reticle:FindFirstChild("ActualTransparency") == nil then
                                        local NumberValue = Instance.new("NumberValue");
                                        NumberValue.Name = "ActualTransparency";
                                        NumberValue.Value = 0;
                                        NumberValue.Parent = v.SurfaceGui.Reticle;
                                    end;

                                    if v.SurfaceGui.ReticleOuter:FindFirstChild("ActualTransparency") == nil then
                                        local NumberValue = Instance.new("NumberValue");
                                        NumberValue.Name = "ActualTransparency";
                                        NumberValue.Value = 0;
                                        NumberValue.Parent = v.SurfaceGui.ReticleOuter;
                                    end;

                                    v.SurfaceGui.Reticle.ImageTransparency = 1;
                                    v.SurfaceGui.ReticleOuter.ImageTransparency = 1;
                                end;

                                if v:FindFirstChild("ReticleTPS") and v.ReticleTPS:FindFirstChild("Reticle") then
                                    if v.ReticleTPS.Reticle:FindFirstChild("ActualTransparency") == nil then
                                        local NumberValue = Instance.new("NumberValue");
                                        NumberValue.Name = "ActualTransparency";
                                        NumberValue.Value = 0;
                                        NumberValue.Parent = v.ReticleTPS.Reticle;
                                    end;

                                    if v.ReticleTPS.ReticleOuter:FindFirstChild("ActualTransparency") == nil then
                                        local NumberValue = Instance.new("NumberValue");
                                        NumberValue.Name = "ActualTransparency";
                                        NumberValue.Value = 0;
                                        NumberValue.Parent = v.ReticleTPS.ReticleOuter;
                                    end;

                                    v.ReticleTPS.Reticle.ImageTransparency = 1;
                                    v.ReticleTPS.ReticleOuter.ImageTransparency = 1;
                                end;

                                if v.Name == "_laser2" then
                                    pcall(function() -- Line: 12185
                                        -- upvalues: v (copy)
                                        if v.UI.LaserDot:FindFirstChild("ActualTransparency") == nil then
                                            local NumberValue = Instance.new("NumberValue");
                                            NumberValue.Name = "ActualTransparency";
                                            NumberValue.Value = v.UI.LaserDot.ImageTransparency;
                                            NumberValue.Parent = v.UI.LaserDot;
                                        else
                                            v.UI.LaserDot.ActualTransparency.Value = v.UI.LaserDot.ImageTransparency;
                                        end;

                                        v.UI.LaserDot.ImageTransparency = 1;
                                    end);
                                end;
                            end;

                            task.delay(1, function() -- Line: 12200
                                -- upvalues: u94 (ref), u993 (copy), u31 (ref), GunEquipRevision (ref)
                                if u94 == u993 and u31.GunEquipRevision == GunEquipRevision then
                                    FPSCharacter();
                                end;
                            end);

                            if u31.UpdateMagazineViewmodel then
                                u31.UpdateMagazineViewmodel(u94, u25.Obj);
                            end;

                            if u25.Obj.Name == "Honey Badger" then
                                u94.Handle.Transparency = 1;
                            end;

                            u94.Parent = Folder;
                            u31.FirstPersonPhysics.Prepare(u94);
                            u31.BindFlashlightViewmodel(u94, u25.Obj);

                            if u94:FindFirstChild("NoAmmo") and u25.CurrentAmmo <= 0 then
                                u94.AnimationController:LoadAnimation(u94.NoAmmo):Play(0, 1, 250);
                            end;

                            u95 = u31.FirstPersonPhysics.Prepare(DeltaFramework.ReplicatedStorage.FPSRig:Clone());

                            if u12:FindFirstChild("ISD Watch") then
                                u95.Watch.WatchUI.UI.Icon.ImageContent = l_Content.fromUri("http://www.roblox.com/asset/?id=14901212709");
                            elseif not u12:FindFirstChild("IA Watch") then
                                u95.Watch:Destroy();
                            end;

                            if not u12:FindFirstChild("Boxing|Hand Wraps") then
                                u95.ForeArmWrapsL:Destroy();
                                u95.HandWrapsL:Destroy();
                                u95.ForeArmWrapsR:Destroy();
                                u95.HandWrapsR:Destroy();
                            end;

                            for _, child in ipairs(u12:GetChildren()) do
                                if child.Name == "LeftLowerArm" and child:IsA("BasePart") then
                                    u95["Left Arm"].Color = child.Color;
                                elseif child.Name == "RightLowerArm" and child:IsA("BasePart") then
                                    u95["Right Arm"].Color = child.Color;
                                elseif child:IsA("Clothing") then
                                    child:Clone().Parent = u95;
                                end;
                            end;

                            u95.Parent = Folder;
                            u31.FirstPersonPhysics.Prepare(u95);
                            FPSCharacter();
                        end;

                        local v995 = nil;

                        if u274 then
                            local v996 = u25 and u25.Obj and GunVisuals.FindFirstChild(u25.Obj, "Reticle", true);

                            if v996 and (v996.Parent and v996.Parent.Parent) then
                                if u25.Obj:GetAttribute("LastSight") ~= v996.Parent.Parent.Name then
                                    u25.Obj:SetAttribute("LastSight", v996.Parent.Parent.Name);
                                    v995 = true;
                                end;
                            elseif u25 and (u25.Obj and u25.Obj:GetAttribute("LastSight")) then
                                u25.Obj:SetAttribute("LastSight", nil);
                                v995 = true;
                            end;

                            u274 = nil;
                        end;

                        if v995 then
                            task.delay(0.25, EquipFPS);
                        else
                            EquipFPS();
                        end;
                    end;

                    if u31.FPSAimY2Old then
                        if math.abs(u31.FPSAimY2Old - v988) >= (vector.magnitude(u31.Hum.MoveDirection) == 0 and 0.1 or 0.2) then
                            u31.FPSAimY2 = true;
                            u31.FPSAimY2Old = v988;
                        end;
                    else
                        u31.FPSAimY2Old = v988;
                    end;

                    local v997 = (u31.FPSMouseY or 0) + CameraInputDelta.y * math.rad(shared_Camera._Sensitivity * 1.5);
                    v988 = math.clamp(v997, shared_Camera.MinY, shared_Camera.MaxY);

                    if u31.PreferredInput == Enum.PreferredInput.Touch then
                        v988 = -u182;
                    else
                        local v998 = u182 - CameraInputDelta.y * math.rad(shared_Camera._Sensitivity * 1.5);
                        u182 = math.clamp(v998, shared_Camera.MinY, shared_Camera.MaxY);
                    end;

                    u31.FPSMouseY = v988;
                else
                    u31.FPSMouseY = v988;
                end;
            elseif u31.FPSMouseY then
                u31.FPSMouseY = nil;
                u31.FPSAim = nil;
                u31.FinishedFPSAim = nil;
                u31.FPSAimY2Old = nil;
                u31.FPSAimY = nil;
            end;

            if v986 then
                v987 = v987 - math.rad(u31.Hum.MoveDirection.Magnitude > 0 and 40 or 25);
            end;

            local v999 = (u81 and (u26 or u31.TempAiming) and not u27 and CFrame_Angles(0, v987 + 0.1, 0) or CFrame_Angles(0, v987, 0)) + u956.Position;

            if (not v984 or v986) and (u26 or (u31.TempAiming or (u67 or u27 and not u25))) then
                local v1000;

                if u27 and not u25 then
                    v1000 = CFrame_Angles(-math.clamp(v988, -0.5, 0), -(-(u31.LeaningZ or 0) / 3.5), -(u31.LeaningZ or 0));
                elseif u25 and (u954 == "Minigun" and u68) then
                    local v1001 = (u26 or u31.TempAiming) and (vector.magnitude(u31.Hum.MoveDirection) ~= 0 and not u27) and -0.55 or -0.275;
                    v1000 = CFrame_Angles(-math.min(v988 - 0.385, v1001), -(-(u31.LeaningZ or 0) / 3.5), -(u31.LeaningZ or 0));
                elseif u25 and u954 == "Minigun" then
                    if (u26 or u31.TempAiming) and not u27 then
                        v988 = v988 - 0.075 or v988;
                    end;

                    v1000 = CFrame_Angles(-math.min((u26 or u31.TempAiming) and not u27 and -0.15 or 0.125, v988), -(-(u31.LeaningZ or 0) / 3.5), -(u31.LeaningZ or 0));
                else
                    local v1002 = u68 and v988 - 0.285;

                    if v1002 then
                        v988 = v1002;
                    elseif (u26 or u31.TempAiming) and (vector.magnitude(u31.Hum.MoveDirection) ~= 0 and not u27) then
                        v988 = v988 - 0.075 or v988;
                    end;

                    v1000 = CFrame_Angles(-v988, -(-(u31.LeaningZ or 0) / 3.5), -(u31.LeaningZ or 0));
                end;

                if u26 or (u31.TempAiming or u67) then
                    v981 = v1000;
                end;

                v982 = u92 * v1000;
            end;

            u31.Hum.AutoRotate = false;
            u957 = u957:Lerp(v999, 0.75);
            u956.CFrame = u957;
        else
            u31.Hum.AutoRotate = true;
        end;

        local LowerTorsoWaist = u31.LowerTorsoWaist;
        local CFrame2 = LowerTorsoWaist.CFrame;

        if CFrame2 ~= v982 then
            LowerTorsoWaist.CFrame = CFrame2:Lerp(v982, 0.3);
        end;

        if u31["001"] then
            if u31.SCP001ScanUpdateDeltaTime then
                u31.SCP001ScanUpdateDeltaTime = u31.SCP001ScanUpdateDeltaTime + p944;
            else
                u31.SCP001ScanUpdateDeltaTime = p944;
            end;

            if u31.SCP001ScanUpdateDeltaTime >= 7.5 then
                u31.SCP001ScanUpdateDeltaTime = 0;

                if u31.LowerTorso then
                    local Part = Instance.new("Part");
                    Part.CanCollide = false;
                    Part.CanTouch = false;
                    Part.CastShadow = false;
                    Part.CanQuery = false;
                    Part.Material = Enum.Material.ForceField;
                    Part.Transparency = 0.25;
                    Part.Shape = Enum.PartType.Ball;
                    Part.Color = Color3_new(1, 0, 0);
                    Part.Size = Vector3.new(0.01, 0.01, 0.01);
                    Part.CFrame = u31.LowerTorso.CFrame;
                    Part.Parent = workspace.Map;
                    local WeldConstraint = Instance.new("WeldConstraint");
                    WeldConstraint.Part0 = Part;
                    WeldConstraint.Part1 = u31.LowerTorso;
                    WeldConstraint.Parent = Part;
                    DeltaFramework.TweenService:Create(Part, TweenInfo.new(0.5, Enum.EasingStyle.Linear), {
                        Size = Vector3.new(32, 32, 32),
                        Transparency = 1
                    }):Play();
                    task.delay(0.5, function() -- Line: 12378
                        -- upvalues: Part (copy), u31 (ref), DeltaFramework (ref), Player (ref), u12 (ref), Color3_new (ref)
                        Part:Destroy();
                        local v1003 = 0;
                        local v1004 = 0;

                        if u31.LowerTorso then
                            for _, v in ipairs(DeltaFramework.Players:GetPlayers()) do
                                if v ~= Player and (v.Character and (v.Character:FindFirstChild("HumanoidRootPart") and not (DeltaFramework.CS:HasTag(v.Character, "001") or (DeltaFramework.CS:HasTag(v.Character, "316") or DeltaFramework.CS:HasTag(v.Character, "i"))))) then
                                    local v1005 = v.Character:FindFirstChildOfClass("Humanoid");

                                    if v1005 and v1005.Health > 0 then
                                        if vector.magnitude(v.Character.HumanoidRootPart.Position - u31.LowerTorso.Position) <= 32 + (u12:GetAttribute("BonusRange") or 0) then
                                            v1003 = v1003 + 1;
                                            local Highlight = Instance.new("Highlight");
                                            Highlight.FillTransparency = 1;
                                            Highlight.OutlineTransparency = 0;
                                            Highlight.OutlineColor = Color3_new(1, 0, 0);
                                            Highlight.Name = "SCP001Highlight";
                                            Highlight.Adornee = v.Character;
                                            Highlight.Parent = v.Character;
                                            DeltaFramework.TweenService:Create(Highlight, TweenInfo.new(5), {
                                                OutlineTransparency = 1
                                            }):Play();
                                            task.delay(5, function() -- Line: 12405
                                                -- upvalues: Highlight (copy)
                                                Highlight.Adornee = nil;
                                                Highlight:Destroy();
                                            end);
                                        elseif vector.magnitude(v.Character.HumanoidRootPart.Position - u31.LowerTorso.Position) <= 256 then
                                            v1004 = v1004 + 1;
                                        end;
                                    end;
                                end;
                            end;
                        end;

                        local v1006 = v1004 == 0 and "" or "Detected someone around this location. (x" .. tostring(v1004) .. ")";
                        local v1007 = "";

                        if v1003 == 1 then
                            v1007 = "You sense someone next to you...";
                        elseif v1003 > 0 then
                            v1007 = "You sense someone next to you... (x" .. tostring(v1003) .. ")";
                        end;

                        if v1006 ~= "" or v1007 ~= "" then
                            local v1008 = v1007 == "" and v1006 and v1006 or v1007;

                            if v1007 ~= "" and v1006 ~= "" then
                                v1008 = v1008 .. " | " .. v1006;
                            end;

                            shared.Notification({
                                Title = "SCP-001 Scan",
                                Text = v1008,
                                Duration = (v1006 == "" or v1007 == "") and 3 or 5.5
                            });
                        end;
                    end);
                end;
            end;
        else
            u31.SCP001ScanUpdateDeltaTime = nil;
        end;

        u31.WaistUpdateDeltaTime = u31.WaistUpdateDeltaTime + p944;

        if u31.WaistJoint ~= LowerTorsoWaist then
            u31.WaistJoint = LowerTorsoWaist;
            u31.WaistCFrame = true;
            u31.WaistUpdateDeltaTime = 1;
        end;

        if u31.WaistCFrame ~= v981 and (v981 == true or u31.WaistUpdateDeltaTime >= 1) then
            u31.WaistCFrame = v981;
            u31.WaistUpdateDeltaTime = 0;
            u685:FireServer(v981);
        end;

        u31.ViewingUpdateDeltaTime = u31.ViewingUpdateDeltaTime + p944;

        if u31.ViewingUpdateDeltaTime >= 1 then
            u31.ViewingUpdateDeltaTime = 0;
            u31.CharacterViewing = Player:HasTag("Viewing");
        end;

        if u25 and u25.Obj then
            local v1009 = v945.ViewportSize / 2;
            local v1010 = v945:ViewportPointToRay(v1009.X, v1009.Y, 0);
            u925 = u15:CastRay(v1010.Origin, v1010.Direction * 2500, false, u192);

            if u925 then
                u926 = u925.Position;
                u927 = u925.Normal;
                local v1011 = u31.ResolveAimCharacter(u925.Instance);

                if v1011 and not u31.InvisibleCharacterCache.Members[v1011] then
                    local PlayerFromCharacter = DeltaFramework.Players:GetPlayerFromCharacter(v1011);
                    local Name = u925.Instance.Name;

                    if v1011:GetAttribute("NPCScientist") == true or PlayerFromCharacter and (PlayerFromCharacter.Character:FindFirstChild("Head") and u18(Player, PlayerFromCharacter)) then
                        u58:Color(Color3_fromRGB((Name == "Head" or u925.Instance.Parent.Name == "HeadAccessory") and 0 or 75, 255, (Name == "Head" or u925.Instance.Parent.Name == "HeadAccessory") and 0 or 75));
                    else
                        if (u26 or u31.TempAiming) and ((u24 == "Mobile" or DeltaFramework.UIS.PreferredInput == Enum.PreferredInput.Touch) and u20("Auto Shoot")) then
                            local v1012 = v1011:FindFirstChildOfClass("Humanoid");

                            if not (v1012 and (not table.find(u31.ShootableSCPs, v1012.Parent.Name) and (v1012.Parent.Parent and (v1012.Parent.Parent.Name == "SCPs" or v1012.Parent.Parent.Parent and v1012.Parent.Parent.Parent.Name == "SCPs"))) and (string.sub(v1012.Parent.Name, 0, 8) ~= "SCP-939-" and (v1012.Parent:FindFirstChildOfClass("Humanoid") and (v1012.Parent.Humanoid.MaxHealth == 0 or v1012.Parent.Name == "SCP-682")))) then
                                if u954 == "Minigun" then
                                    u67 = true;
                                else
                                    HandleShot();
                                end;
                            end;
                        end;

                        u58:Color(Color3_fromRGB(255, (Name == "Head" or u925.Instance.Parent.Name == "HeadAccessory") and 0 or 75, (Name == "Head" or u925.Instance.Parent.Name == "HeadAccessory") and 0 or 75));
                    end;
                else
                    u58:Color(u23);
                end;
            else
                u926 = v1010.Origin + v1010.Direction * 2500;
                u58:Color(u23);
            end;

            if u25.UnderbarrelMode then
                if u67 then
                    HandleShot();
                end;
            elseif u954 == "Flamethrower" and u25.Obj:FindFirstChild("Muzzle") then
                u25.Obj.Muzzle.ShootFire.Enabled = u25.CurrentAmmo > 0 and u67 or false;
                u25.Obj.Muzzle.Fire.Enabled = u25.CurrentAmmo == 0 and true or not u67;

                if u67 and (u25.CurrentAmmo > 0 and not u25.Obj.Muzzle.Burn.IsPlaying) then
                    u25.Obj.Muzzle.Burn.Volume = 0;
                    u25.Obj.Muzzle.Burn:Play();
                    GunRemote:FireServer(true);
                elseif u25.Obj.Muzzle.Burn.IsPlaying and (u25.CurrentAmmo == 0 or not u67) and u25.Obj.Muzzle.Burn.Volume <= 0.05 then
                    u25.Obj.Muzzle.Burn:Stop();
                    GunRemote:FireServer(false);
                end;

                u25.Obj.Muzzle.Burn.Volume = u15:Lerp(u25.Obj.Muzzle.Burn.Volume, u67 and u25.CurrentAmmo > 0 and 1 or 0, 0.05);

                if u67 and (u25.Last >= u25.TBS * (u25.Obj:HasTag("StoppingPower") and 1.5 or 1) and (u25.CurrentAmmo > 0 and (u31.Hum and u31.Hum.Health > 0))) then
                    u25.Last = 0;
                    u25.CurrentAmmo = u25.CurrentAmmo - 1;
                    local CurrentAmmo = u25.CurrentAmmo;

                    if u12:GetAttribute("Dementia") and tonumber(WeaponUI.Main.Clip.Text) then
                        local v1013 = tonumber(WeaponUI.Main.Clip.Text) - 1;

                        if v1013 <= 1 then
                            v1013 = math.random(CurrentAmmo, CurrentAmmo + 3);
                        end;

                        local SetWeaponText = u31.SetWeaponText;
                        local Clip = WeaponUI.Main.Clip;
                        local math_floor_ret = math.floor(v1013);
                        SetWeaponText(Clip, (tostring(math_floor_ret)));
                    else
                        local SetWeaponText = u31.SetWeaponText;
                        local Clip = WeaponUI.Main.Clip;
                        local math_floor_ret = math.floor(CurrentAmmo);
                        SetWeaponText(Clip, (tostring(math_floor_ret)));
                    end;

                    u31.SetWeaponText(WeaponUI.Main.Ammo, (tostring(u25.Ammo)));
                    u31.SetWeaponText(WeaponUI.Main.Clip.Back, WeaponUI.Main.Clip.Text);
                    u31.SetWeaponText(WeaponUI.Main.Ammo.Back, WeaponUI.Main.Ammo.Text);
                    local u1014 = u15:CastRay(u25.Obj.Muzzle.Position, u25.Obj.Muzzle.CFrame.LookVector * 15, false, u192);

                    if u1014 then
                        local Position = u1014.Position;
                        local u1015 = u21(u1014.Instance);
                        local v1016 = u15:CastRay(u31.RootPart.Position, Position, 20, u192);
                        local v1017 = u1014.Instance and u1014.Instance.Name;

                        if u1015 and (v1016 and (u1014.Instance == v1016.Instance and (v1017 ~= "HumanoidRootPart" or u1014.Instance.Material ~= Enum.Material.SmoothPlastic))) then
                            local v1018 = {
                                { u926.X, u926.Y, u926.Z }
                            };
                            local v1019 = u25 and (u25.Obj and u25.Obj:FindFirstChild("Muzzle")) and u25.Obj.Muzzle.Position;
                            GunRemote:FireServer(v1018, v1019);

                            if u31.Hit > 0 then
                                WeaponUI.Hitmarker.Size = UDim2.new(0, 45, 0, 45);
                            else
                                WeaponUI.Hitmarker.Size = UDim2.new(0, 50, 0, 50);
                                WeaponUI.Hitmarker.ImageTransparency = 1;
                            end;

                            local PlayerFromCharacter = DeltaFramework.Players:GetPlayerFromCharacter(u1015.Parent);
                            local v1020 = false;

                            if u1014.Instance.Parent.Name ~= "HeadAccessory" or v1017 ~= "FrontLens" and (v1017 ~= "Lens" and (v1017 ~= "gpnvg" and v1017 ~= "NVGMount")) or DeltaFramework.CS:HasTag(u1014.Instance.Parent.Parent, "NVG") then
                                if u1014.Instance.Parent.Name == "TorsoAccessory" and u1014.Instance.Parent:GetAttribute("Withstood") then
                                    local v1021 = u1014.Instance.Parent:GetAttribute("Armor") or 125;

                                    if v1021 <= u1014.Instance.Parent:GetAttribute("Withstood") then
                                        v1020 = u1015.Health - u25.Damage <= -1;
                                    elseif v1021 <= u1014.Instance.Parent:GetAttribute("Withstood") + (u25.Damage + (u25.Damage - (u25.Damage < 30 and u25.Damage / 2.5 or 28)) ^ 2) and not DeltaFramework.CS:HasTag(u1014.Instance, "LocalBrokeArmor") then
                                        DeltaFramework.CS:AddTag(u1014.Instance, "LocalBrokeArmor");
                                        WeaponUI.Armor.ImageTransparency = 0;
                                        local Sound = Instance.new("Sound");
                                        Sound.AudioContent = l_Content.fromUri("rbxassetid://2900319240");
                                        Sound.Volume = 1.25 * u20("Gun Volume");
                                        Sound.SoundGroup = DeltaFramework.SoundService.MassMute;
                                        Sound.PlayOnRemove = true;
                                        Sound.Parent = script;
                                        Sound:Destroy();
                                        task.delay(0.5, function() -- Line: 12608
                                            -- upvalues: DeltaFramework (ref), WeaponUI (ref), TweenInfo_new_ret (ref), u1014 (copy)
                                            DeltaFramework.TweenService:Create(WeaponUI.Armor, TweenInfo_new_ret, {
                                                ImageTransparency = 1
                                            }):Play();
                                            DeltaFramework.CS:RemoveTag(u1014.Instance, "LocalBrokeArmor");
                                        end);
                                        shared.KillFeedback(0, u1015.Parent.Name, u1015.Parent.Name, PlayerFromCharacter and (PlayerFromCharacter.Team and PlayerFromCharacter.Team.TeamColor.Color or u23) or (u1015.Parent:GetAttribute("Team") and DeltaFramework.Teams:FindFirstChild(u1015.Parent:GetAttribute("Team"):gsub("_", " ")) and DeltaFramework.Teams[u1015.Parent:GetAttribute("Team"):gsub("_", " ")].TeamColor.Color or u23));
                                        v1020 = u1015.Health - u25.Damage * (0.6 + (u25.Damage > 37.5 and u25.Damage * 1.5 or u25.Damage) / 250) <= -1;
                                    end;
                                else
                                    v1020 = u1015.Health - u25.Damage <= -1;
                                end;
                            else
                                v1020 = u1015.Health - u25.Damage * 0.25 <= -1;
                            end;

                            if u1015.MaxHealth > 0 and v1020 then
                                local u1022 = { (v1017 == "Head" or u1014.Instance.Parent.Name == "HeadAccessory") and 2 or 1, u1015.Parent.Name, PlayerFromCharacter and (PlayerFromCharacter.Team and PlayerFromCharacter.Team.TeamColor.Color or u23) or (u1015.Parent:GetAttribute("Team") and DeltaFramework.Teams:FindFirstChild(u1015.Parent:GetAttribute("Team"):gsub("_", " ")) and DeltaFramework.Teams[u1015.Parent:GetAttribute("Team"):gsub("_", " ")].TeamColor.Color or u23) };
                                task.delay(0.25, function() -- Line: 12632
                                    -- upvalues: u1015 (copy), u1022 (copy)
                                    if u1015.Health <= 0 and not u1015:GetAttribute("LocalKill") then
                                        u1015:SetAttribute("LocalKill", true);
                                        u1015:SetAttribute("LocalKillHandled", true);
                                        shared.KillFeedback(table.unpack(u1022));
                                    end;
                                end);
                                WeaponUI.Hitmarker.ImageColor3 = Color3_fromRGB(255, (v1017 == "Head" or u1014.Instance.Parent.Name == "HeadAccessory") and 150 or 100, 0);
                            else
                                WeaponUI.Hitmarker.ImageColor3 = Color3_fromRGB(255, (v1017 == "Head" or u1014.Instance.Parent.Name == "HeadAccessory") and 0 or 255, (v1017 == "Head" or u1014.Instance.Parent.Name == "HeadAccessory") and 0 or 255);
                            end;

                            DeltaFramework.TweenService:Create(WeaponUI.Hitmarker, TweenInfo.new(0.25), {
                                ImageTransparency = 0,
                                Size = UDim2.new(0, 35, 0, 35)
                            }):Play();
                            u31.Hit = 0.35;
                            task.delay(0.5, function() -- Line: 12650
                                -- upvalues: u31 (ref), u25 (ref), DeltaFramework (ref), WeaponUI (ref)
                                if u31.Hit <= math.max(0, 0.35 - (u25 and u25.TBS or 0)) then
                                    DeltaFramework.TweenService:Create(WeaponUI.Hitmarker, TweenInfo.new(0.25), {
                                        ImageTransparency = 1,
                                        Size = UDim2.new(0, 50, 0, 50)
                                    }):Play();
                                end;
                            end);
                        else
                            GunRemote:FireServer({
                                { u926.X, u926.Y, u926.Z }
                            });
                        end;
                    else
                        GunRemote:FireServer({
                            { u926.X, u926.Y, u926.Z }
                        });
                    end;
                elseif u25.Last >= u25.TBS * (u25.Obj:HasTag("StoppingPower") and 1.5 or 1) and (u25.CurrentAmmo < u25.Ammo and not u67) then
                    u25.Last = 0;
                    u25.CurrentAmmo = u25.CurrentAmmo + 1;
                    local CurrentAmmo = u25.CurrentAmmo;

                    if u12:GetAttribute("Dementia") and tonumber(WeaponUI.Main.Clip.Text) then
                        local v1023 = tonumber(WeaponUI.Main.Clip.Text) - 1;

                        if v1023 <= 1 then
                            v1023 = math.random(CurrentAmmo, CurrentAmmo + 3);
                        end;

                        local SetWeaponText = u31.SetWeaponText;
                        local Clip = WeaponUI.Main.Clip;
                        local math_floor_ret = math.floor(v1023);
                        SetWeaponText(Clip, (tostring(math_floor_ret)));
                    else
                        local SetWeaponText = u31.SetWeaponText;
                        local Clip = WeaponUI.Main.Clip;
                        local math_floor_ret = math.floor(CurrentAmmo);
                        SetWeaponText(Clip, (tostring(math_floor_ret)));
                    end;

                    u31.SetWeaponText(WeaponUI.Main.Clip.Back, WeaponUI.Main.Clip.Text);
                end;
            elseif u67 then
                if u954 == "Minigun" then
                    if script.Spin.PlaybackSpeed <= 0.5 then
                        script.Spin:Play();
                    end;

                    script.Spin.PlaybackSpeed = math.min(script.Spin.PlaybackSpeed + p944, 1);
                    script.Spin.Volume = math.clamp(script.Spin.PlaybackSpeed - 0.5, 0, 0.25);
                    u31.HadMinigunSpinToCheck = true;

                    if script.Spin.PlaybackSpeed >= 1 then
                        HandleShot();
                    elseif not u25.UnderbarrelMode and u25.Animation then
                        u25.Animation:Play(0.05, 1, script.Spin.PlaybackSpeed);

                        if u94 then
                            u94.AnimationController:LoadAnimation(u94.Fire):Play(0.05, 1, script.Spin.PlaybackSpeed);
                        end;
                    end;
                else
                    if u954 ~= "Minigun" and (u31.HadMinigunSpinToCheck and script.Spin.IsPlaying) then
                        script.Spin:Stop();
                        script.Spin.PlaybackSpeed = 0.5;
                        u31.HadMinigunSpinToCheck = nil;
                    end;

                    HandleShot();
                end;
            elseif u31.HadMinigunSpinToCheck and script.Spin.IsPlaying then
                local script_Spin = script.Spin;
                script_Spin.PlaybackSpeed = script_Spin.PlaybackSpeed - p944;
                script.Spin.Volume = math.clamp(script.Spin.PlaybackSpeed - 0.5, 0, 0.25);

                if script.Spin.PlaybackSpeed < 0.5 then
                    script.Spin:Stop();
                    script.Spin.PlaybackSpeed = 0.5;
                    u31.HadMinigunSpinToCheck = nil;
                end;
            end;

            if u954 == "Limb" and (u26 or u31.TempAiming) and u25.Last >= 0.1 then
                u25.Last = 0;
                local Bullet = script:FindFirstChild("Bullet");

                if Bullet then
                    local v1024 = Bullet:Clone();
                    v1024.Name = "_l";
                    v1024.Trail.Enabled = GameSettings.SavedQualityLevel.Value > 4;
                    v1024.Trail.Color = ColorSequence_new(u25.Obj.Muzzle.Color, Color3_fromRGB(math.min(255, u25.Obj.Muzzle.Color.R * 255 + 75), math.min(255, u25.Obj.Muzzle.Color.G * 255 + 75), (math.min(255, u25.Obj.Muzzle.Color.B * 255 + 75))));
                    local RaycastParams_new_ret2 = RaycastParams.new();
                    RaycastParams_new_ret2.IgnoreWater = true;
                    RaycastParams_new_ret2.FilterDescendantsInstances = u192;
                    u84:Fire(u94 and u94.Muzzle.Position or u25.Obj.Muzzle.Position, 3.57142857 * u25.MuzzleVelocity, Vector3.new(0, -25, 0), u926 - (u94 and u94.Muzzle.Position or u25.Obj.Muzzle.Position), v1024, RaycastParams_new_ret2, u31.CanPierce);
                end;
            end;
        elseif u31.HadMinigunSpinToCheck and script.Spin.PlaybackSpeed > 0.5 then
            script.Spin.PlaybackSpeed = 0.5;
            u31.HadMinigunSpinToCheck = nil;
            script.Spin.Volume = 0;
            script.Spin:Stop();
        end;
    end;

    local v1025;

    if u31.Hum and (u31.Hum.SeatPart and string.find(string.lower(u31.Hum.SeatPart.Name), "pilot")) then
        v1025 = "Press Ctrl to toggle third person perspective";

        if shared.AirVehicleTPS then
            u31.ResetArrowInput();
        end;
    else
        v1025 = nil;
    end;

    if v1025 then
        WeaponUI.ShowHoldAltWarning.Text = v1025;
        WeaponUI.ShowHoldAltWarning.Visible = true;
    else
        WeaponUI.ShowHoldAltWarning.Visible = false;
    end;

    if shared_Camera._Distance ~= shared_Camera.Distance then
        shared_Camera._Distance = u15:Lerp(shared_Camera._Distance, shared_Camera.Distance, (math.min(0.3, 18.75 * p944)));
    end;

    if u26 or u31.TempAiming then
        if u27 and not u20("FPS Aim Down Sights") then
            shared_Camera.LookOffset = Vector3.new(2.5, 0.75, -1.5);
        else
            shared_Camera.LookOffset = Vector3_new(u81 and not (u27 and u93) and -2.5 or 2.5, 0.75, -1.5);
        end;
    else
        shared_Camera.LookOffset = LookOffset;
    end;

    local FOV = shared_Camera.FOV;

    if u25 and (u25.Obj and (u27 and (u26 or u31.TempAiming))) and u25.Obj:GetAttribute("TAimZoom") then
        if FOV > 30 then
            FOV = FOV - 10;
        else
            FOV = FOV / 1.1;
        end;
    end;

    if shared_Camera._FOV ~= FOV then
        shared_Camera._FOV = u15:Lerp(shared_Camera._FOV, FOV, (math.min(0.1, 6.25 * p944)));
    end;

    if shared_Camera._LookOffset ~= shared_Camera.LookOffset then
        shared_Camera._LookOffset = shared_Camera._LookOffset:Lerp(shared_Camera.LookOffset, u72 and math.min(1, p944 * 62.5) or (u27 and math.min(0.3, 18.75 * p944) or math.min(0.25, 15.625 * p944)));
    end;

    if u72 then
        u72 = false;
    end;

    if shared_Camera._RecoilOffset ~= shared_Camera.RecoilOffset then
        shared_Camera._RecoilOffset = shared_Camera._RecoilOffset:Lerp(shared_Camera.RecoilOffset, (math.min(0.25, 15.625 * p944)));
    end;

    local CameraInputDelta = u31.GetCameraInputDelta(p944);

    if u402 and (workspace.CurrentCamera and (workspace.CurrentCamera.CameraSubject == u402 and DeltaFramework.UIS:GetFocusedTextBox())) then
        u31.ResetArrowInput();
        CameraInputDelta = u178;
    end;

    u183 = u178;
    local PreferredInput = u31.PreferredInput;
    local v1026 = PreferredInput == Enum.PreferredInput.Gamepad;

    if (u31.HardwareDevice == "Console" or (u31.DidAimAssistAlert or v1026)) and u20("Aim Assist") then
        if PreferredInput == Enum.PreferredInput.KeyboardAndMouse then
            if u31.DidAimAssistAlert then
                v1026 = false;
            else
                u31.DidAimAssistAlert = true;

                if u31.AimAssistAlertDebounce then
                    v1026 = false;
                else
                    u31.AimAssistAlertDebounce = true;
                    task.delay(0.25, function() -- Line: 12840
                        -- upvalues: u31 (ref)
                        u31.AimAssistAlertDebounce = nil;
                    end);
                    shared.Notification({
                        Title = "Aim Assist Disabled",
                        Text = "Keyboard and Mouse in use.\nSwitch back to controller to re-enable.",
                        Duration = 8
                    });
                    v1026 = false;
                end;
            end;
        elseif u31.DidAimAssistAlert then
            u31.DidAimAssistAlert = nil;

            if not u31.AimAssistAlertDebounce then
                u31.AimAssistAlertDebounce = true;
                task.delay(0.25, function() -- Line: 12860
                    -- upvalues: u31 (ref)
                    u31.AimAssistAlertDebounce = nil;
                end);
                shared.Notification({
                    Title = "Aim Assist Re-enabled",
                    Text = "Keyboard and Mouse no longer in use.",
                    Duration = 8
                });
            end;
        end;
    end;

    if u25 and (not u31.GamepadService.GamepadCursorEnabled and (u26 or u31.TempAiming)) and ((u24 == "Mobile" or (DeltaFramework.UIS.PreferredInput == Enum.PreferredInput.Touch or v1026)) and u20("Aim Assist")) then
        debug.profilebegin("Controller AimAssist");
        local ViewportSize = v945.ViewportSize;
        local X = ViewportSize.X;
        local v1027 = ViewportSize / 2;
        local X2 = v1027.X;
        local Y = v1027.Y;
        local Position = v945.CFrame.Position;
        local v1028 = {
            u12,
            u12,
            workspace:FindFirstChild("MorphAssets"),
            workspace:FindFirstChild("Lights"),
            workspace:FindFirstChild("RoleplayPathMods"),
            table.unpack(u192)
        };
        local v1029 = (1 / 0);
        local v1030 = {};
        local v1031 = nil;
        local v1032 = nil;
        local v1033 = (1 / 0);

        for _, v in ipairs(u9.Players) do
            if v ~= Player and u15:IsCharacterValid(v.Character) then
                local Character = v.Character;

                if not (u18 and u18(Player, v) or (not Character or (Character:HasTag("TutorialImmunity") or Character:HasTag("i")))) then
                    local Team = v.Team;
                    local v1034, v1035, v1036, v1037, v1038, v1039, v1040, v1041, v1042, v1043;

                    if Team then
                        local Name = Team.Name;

                        if Name ~= "Scientific Department" and Name ~= "Medical Department" or Character:HasTag("EquippedGun") then
                            v1034 = Character.HumanoidRootPart;
                            v1035 = v1034.Position;

                            if typeof(v945) == "Instance" and v945.ClassName == "Camera" then
                                v1036, v1037 = v945:WorldToViewportPoint(v1035);
                            else
                                v1037 = false;
                                v1036 = nil;
                            end;

                            if v1037 then
                                v1038 = vector.magnitude(v1034.Position - Position);
                                v1039 = math.abs(X2 - v1036.X);

                                if (v1038 <= 20 and 1 or math.max(0.1, 1 - v1038 / 75)) >= v1039 / X and v1039 < v1029 then
                                    v1028[1] = Character;
                                    v1030[1] = v1034;
                                    debug.profilebegin("AimAssist Visibility");
                                    v1040 = DeltaFramework.Libraries.Utility:ClosestVisible(Position, v1030, v1028);
                                    debug.profileend();

                                    if v1040 then
                                        v1033 = v1038;
                                        v1041 = Character:QueryDescendants("BasePart[Name=Head]")[1];

                                        if v1041 then
                                            v1042 = v1041.Position;

                                            if typeof(v945) == "Instance" and v945.ClassName == "Camera" then
                                                v1032, v1043 = v945:WorldToViewportPoint(v1042);
                                            else
                                                v1032 = nil;
                                                v1043 = false;
                                            end;

                                            if v1043 then
                                                v1031 = v1036;
                                                v1029 = v1039;
                                            else
                                                v1031 = v1036;
                                                v1029 = v1039;
                                                v1032 = nil;
                                            end;
                                        else
                                            v1031 = v1036;
                                            v1029 = v1039;
                                            v1032 = nil;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        v1034 = Character.HumanoidRootPart;
                        v1035 = v1034.Position;

                        if typeof(v945) == "Instance" and v945.ClassName == "Camera" then
                            v1036, v1037 = v945:WorldToViewportPoint(v1035);
                        else
                            v1037 = false;
                            v1036 = nil;
                        end;

                        if v1037 then
                            v1038 = vector.magnitude(v1034.Position - Position);
                            v1039 = math.abs(X2 - v1036.X);

                            if (v1038 <= 20 and 1 or math.max(0.1, 1 - v1038 / 75)) >= v1039 / X and v1039 < v1029 then
                                v1028[1] = Character;
                                v1030[1] = v1034;
                                debug.profilebegin("AimAssist Visibility");
                                v1040 = DeltaFramework.Libraries.Utility:ClosestVisible(Position, v1030, v1028);
                                debug.profileend();

                                if v1040 then
                                    v1033 = v1038;
                                    v1041 = Character:QueryDescendants("BasePart[Name=Head]")[1];

                                    if v1041 then
                                        v1042 = v1041.Position;

                                        if typeof(v945) == "Instance" and v945.ClassName == "Camera" then
                                            v1032, v1043 = v945:WorldToViewportPoint(v1042);
                                        else
                                            v1032 = nil;
                                            v1043 = false;
                                        end;

                                        if v1043 then
                                            v1031 = v1036;
                                            v1029 = v1039;
                                        else
                                            v1031 = v1036;
                                            v1029 = v1039;
                                            v1032 = nil;
                                        end;
                                    else
                                        v1031 = v1036;
                                        v1029 = v1039;
                                        v1032 = nil;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        if u9.SCPFolder then
            for _, v in ipairs(u9.SCPs) do
                local string_sub_ret = string.sub(v.Name, 0, 8);

                if string_sub_ret == "SCP-939-" or (string_sub_ret == "SCP-008-" or (string_sub_ret == "SCP-016-" or (string_sub_ret == "SCP-049-" or (string_sub_ret == "SCP-093-" or (string_sub_ret == "SCP-1299-" or table.find(u31.ShootableSCPs, v.Name)))))) then
                    local HumanoidRootPart = v:FindFirstChild("HumanoidRootPart");

                    if not HumanoidRootPart then
                        if v.ClassName == "Model" then
                            HumanoidRootPart = v.PrimaryPart;
                        else
                            HumanoidRootPart = false;
                        end;
                    end;

                    if HumanoidRootPart then
                        local Position2 = HumanoidRootPart.Position;
                        local v1044, v1045;

                        if typeof(v945) == "Instance" and v945.ClassName == "Camera" then
                            v1044, v1045 = v945:WorldToViewportPoint(Position2);
                        else
                            v1045 = false;
                            v1044 = nil;
                        end;

                        if v1045 then
                            local vector_magnitude_ret = vector.magnitude(HumanoidRootPart.Position - Position);
                            local math_abs_ret = math.abs(X2 - v1044.X);

                            if (vector_magnitude_ret <= 20 and 1 or math.max(0.1, 1 - vector_magnitude_ret / 75)) >= math_abs_ret / X and math_abs_ret < v1029 then
                                v1028[1] = v;
                                v1030[1] = HumanoidRootPart;
                                debug.profilebegin("AimAssist Visibility");
                                local v1046 = DeltaFramework.Libraries.Utility:ClosestVisible(Position, v1030, v1028);
                                debug.profileend();

                                if v1046 then
                                    v1033 = vector_magnitude_ret;
                                    local v1047 = v:QueryDescendants("BasePart[Name=Head]")[1];

                                    if v1047 then
                                        local Position3 = v1047.Position;
                                        local v1048;

                                        if typeof(v945) == "Instance" and v945.ClassName == "Camera" then
                                            v1032, v1048 = v945:WorldToViewportPoint(Position3);
                                        else
                                            v1032 = nil;
                                            v1048 = false;
                                        end;

                                        if v1048 then
                                            v1031 = v1044;
                                            v1029 = math_abs_ret;
                                        else
                                            v1031 = v1044;
                                            v1029 = math_abs_ret;
                                            v1032 = nil;
                                        end;
                                    else
                                        v1031 = v1044;
                                        v1029 = math_abs_ret;
                                        v1032 = nil;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        if v1031 then
            local X3 = v1031.X;
            local Y2 = v1031.Y;

            if v1032 then
                v1032 = v1032.Y;
            end;

            local math_abs_ret = math.abs(X2 - X3);
            local math_abs_ret2 = math.abs(Y - Y2);
            local v1049 = v1032 and (math.abs(Y - v1032) or 0) or 0;
            local v1050 = u20("Aim Sensitivity") * u20("Sensitivity");
            local math_min_ret = math.min(3, 1 / (v1050 and v1050 * 3 or 1));

            if v1033 <= 32 then
                math_min_ret = math_min_ret * 2.4;
            elseif v1033 < 64 then
                math_min_ret = math_min_ret * (1.2 + 1.2 * (1 - (v1033 - 32) / 32));
            end;

            if math_abs_ret >= 3 then
                local v1051 = math_abs_ret * (v1026 and 1.3 or 2.4);

                if X3 < X2 then
                    CameraInputDelta = CameraInputDelta - Vector3_new(math.min(math_min_ret * 1.5, p944 * v1051), 0, 0);
                elseif X2 < X3 then
                    CameraInputDelta = CameraInputDelta + Vector3_new(math.min(math_min_ret * 1.5, p944 * v1051), 0, 0);
                end;
            end;

            if v1032 then
                if v1049 >= 10 and v1049 <= 30 then
                    if v1032 < Y then
                        CameraInputDelta = CameraInputDelta - Vector3_new(0, math.min(math_min_ret * 1.5, p944 * (v1026 and 50 or 150)), 0);
                    elseif Y < v1032 and math.abs(Y - v1032) > 3 then
                        CameraInputDelta = CameraInputDelta + Vector3_new(0, math.min(math_min_ret * 1.5, p944 * (v1026 and 50 or 150)), 0);
                    end;
                elseif math_abs_ret2 >= 3 then
                    local v1052 = math_abs_ret2 * (v1026 and 1.2 or 2);

                    if v1032 < Y then
                        CameraInputDelta = CameraInputDelta - Vector3_new(0, math.min(math_min_ret * 1.5, p944 * v1052), 0);
                    elseif Y < v1032 and math.abs(Y - v1032) > 3 then
                        CameraInputDelta = CameraInputDelta + Vector3_new(0, math.min(math_min_ret * 1.5, p944 * v1052), 0);
                    end;
                end;
            end;
        end;

        debug.profileend();
    end;

    if shared_Camera._AimingDistance ~= shared_Camera.AimingDistance then
        shared_Camera._AimingDistance = u15:Lerp(shared_Camera._AimingDistance, shared_Camera.AimingDistance, (math.min(0.3, 18.75 * p944)));
    end;

    local v1053 = Vector3_new(shared_Camera._LookOffset.X, shared_Camera._LookOffset.Y, shared_Camera._LookOffset.Z - (u27 and 0 or math.min(shared_Camera.AimingDistance, shared_Camera._AimingDistance))) + LookOffset;
    local v1054 = u20("Sensitivity");
    local v1055 = v1054 and v1054 * 2 or 1;

    if u26 or u31.TempAiming then
        local v1056 = u20("Aim Sensitivity");
        v1055 = v1055 * (v1056 and v1056 * 2 or 1);
    end;

    if u31.PreferredInput ~= Enum.PreferredInput.Gamepad then
        local v1057;

        if p944 < 0.0167 then
            v1057 = 1;
        else
            local v1058 = math.min(1.167, p944 * 10) - 1.167;
            local math_abs_ret = math.abs(v1058);
            v1057 = math.max(math_abs_ret, 0);
        end;

        v1055 = u15:Lerp(v1055 * 1.5, v1055, v1057);
    end;

    shared_Camera._Sensitivity = u31.PreferredInput == Enum.PreferredInput.Touch and shared_Camera.Sensitivity / ((u26 or u31.TempAiming) and 1.5 or 2.5) * v1055 or (u31.PreferredInput == Enum.PreferredInput.Gamepad and shared_Camera.Sensitivity * (u82 and 0.55 or 0.35) * v1055 or shared_Camera.Sensitivity * v1055);
    u181 = u181 + CameraInputDelta.x * math.rad(shared_Camera._Sensitivity * 1.5);

    if not (u31.PreferredInput ~= Enum.PreferredInput.Touch and (u27 and (not v980 and (u26 or u31.TempAiming))) and u31.FPSAim) or (u93 and 0.5 or 0.2) > u31.FPSAim then
        local v1059 = u182 - CameraInputDelta.y * math.rad(shared_Camera._Sensitivity * 1.5);
        u182 = math.clamp(v1059, shared_Camera.MinY, shared_Camera.MaxY);
    end;

    if v980 then
        u181 = math.clamp(u181, -1.0472, 1.0472);
        u182 = math.clamp(u182, -1.2217, 0);
    end;

    local v1060;

    if u26 or u31.TempAiming then
        if u81 and u27 then
            v1060 = 0;
        else
            v1060 = shared_Camera._AimingDistance or shared_Camera.AimingDistance;
        end;
    else
        v1060 = shared_Camera.AimingDistance;
    end;

    local math_max_ret = math.max(shared_Camera.MinDistance / 2, shared_Camera._Distance + v1060 * 0.5);

    if v979 == "VehicleSeat" and (u956.Parent and u956.Parent.Name == "Chassis") then
        math_max_ret = math_max_ret + 10;
    end;

    local v1061;

    if u31.Hum and u31.Hum.Health <= 0 then
        local Parent = u956.Parent;

        if Parent then
            local v1062 = Parent:QueryDescendants("BasePart[Name=UpperTorso]")[1];

            if v1062 then
                v1061 = v1062.Position;
            else
                v1061 = u957.p;
            end;
        else
            v1061 = u957.p;
        end;
    else
        v1061 = u957.p;
    end;

    local v1063 = Vector3_new();
    local v1064 = not u31.GuiService.ReducedMotionEnabled and u20("Screen Shake");

    if v1064 then
        if u932 then
            v1063 = v1063 + Vector3_new(math.random(-25, 25) / 100, math.random(-25, 25) / 100, math.random(-25, 25) / 100);
        elseif type(u931) == "boolean" and u931 or type(u931) == "string" then
            v1063 = v1063 + Vector3_new(math.random(-25, 25) / 100, math.random(-25, 25) / 100, math.random(-25, 25) / 100);
        elseif u931 then
            if u931 - p944 * math.max((25 - u931) / 25 * 50, 15) <= 0 then
                u931 = nil;
            else
                v1063 = v1063 + Vector3_new(math.random(-u931, u931) / 100, math.random(-u931, u931) / 100, math.random(-u931, u931) / 100);
                u931 = u931 - p944 * math.max((25 - u931) / 25 * 50, 15);
            end;
        end;
    else
        u931 = nil;
        u932 = false;
    end;

    if v1064 and (u929 and u930) and (vector.magnitude(u956.Position - u929) <= (u31.SCP066SoundRollOffMaxDistance or 75) and (u31.SCP066SoundIsPlaying and u930.PlaybackLoudness > 0)) then
        local v1065 = (u19:IsInLocation("066", u929) or u19:IsInLocation("066", u956.Position)) and 1 or 0.25;
        local v1066 = (u31.SCP066SoundRollOffMaxDistance or 75) - vector.magnitude(u956.Position - u929);
        local v1067 = u930.PlaybackLoudness * (v1065 * (v1066 / (u31.SCP066SoundRollOffMaxDistance or 75)));
        v1063 = v1063 + Vector3_new(v1067 / 150 * math.sin(v1067 / 150), v1067 / 150, v1067 / 150 * math.cos(v1067 / 150));
    end;

    local v1068 = workspace_GetAttribute(workspace, "FPS_Only") or In087;

    if Mode.Value == "SCP-3008" and v1068 then
        if not (u26 or u31.TempAiming) then
            WeaponUI.Left.ImageTransparency = 0;
            WeaponUI.Right.ImageTransparency = 1;
            WeaponUI.Top.ImageTransparency = 1;
            WeaponUI.Bottom.ImageTransparency = 1;
        end;

        if not (u26 or u31.TempAiming) then
            WeaponUI.Left.Position = UDim2.new(0.5, 0, 0.5, 0);
            WeaponUI.Left.ImageColor3 = u23;
        end;

        if u26 or u31.TempAiming then
            WeaponUI.Left.Visible = true;
            WeaponUI.Right.Visible = true;
            WeaponUI.Top.Visible = true;
            WeaponUI.Bottom.Visible = true;
        else
            WeaponUI.Left.Visible = true;
            WeaponUI.Right.Visible = false;
            WeaponUI.Top.Visible = false;
            WeaponUI.Bottom.Visible = false;
        end;
    elseif Mode.Value == "SCP-3008" and (WeaponUI.Left.Visible and not (WeaponUI.Right.Visible or (u26 or u31.TempAiming))) then
        WeaponUI.Left.ImageTransparency = 1;
        WeaponUI.Right.ImageTransparency = 1;
        WeaponUI.Top.ImageTransparency = 1;
        WeaponUI.Bottom.ImageTransparency = 1;
        WeaponUI.Left.Visible = true;
        WeaponUI.Right.Visible = true;
        WeaponUI.Top.Visible = true;
        WeaponUI.Bottom.Visible = true;
    end;

    if (DeltaFramework.UIS.VREnabled or (v1068 or u13)) and (CameraSubject and CameraSubject.ClassName == "Humanoid") then
        local v1069 = not u27 and true or nil;
        u27 = true;
        shared_Camera.Distance = shared_Camera.MinDistance - 2;
        shared_Camera._Distance = shared_Camera.MinDistance - 2;

        if v1069 then
            FPSCharacter();
        end;
    elseif u651 then
        u651 = nil;
    end;

    local v1070 = u69 and u12 and u12:FindFirstChild("Spear");
    local v1071 = v1070 and v1070:IsA("Tool") and v1070:GetAttribute("Ready") ~= false;

    if u69 and (u70 or v1071) then
        if vector.magnitude(u31.Hum.MoveDirection) == 0 then
            if not u31.TogglingNVG then
                u14:Stop("SprintTorsoLock");
            end;
        else
            u14:Play("SprintTorsoLock");
        end;
    elseif (u70 or u31.SpearSprintLock) and not u31.TogglingNVG then
        u14:Stop("SprintTorsoLock");
    end;

    u31.SpearSprintLock = u69 and v1071 and true or nil;

    if u31.FPSAim then
        if u31.FPSAim > 0.5 then
            local v1072 = u31.FPSAim + u15:Lerp(p944 * 3, p944 * 1, (u31.FPSAim - 0.5) * 2.5);
            u31.FPSAim = math.min(v1072, 1);
        else
            u31.FPSAim = math.min(u31.FPSAim + p944 * 3, 1);
        end;
    end;

    if u25 and (u26 or u31.TempAiming) then
        local v1073 = workspace:Raycast(u956.Position, (u957 * CFrame_new(0, 0, -2.5) * CFrame_new(-0.75, 0, 0)).p - u956.Position, RaycastParams_new_ret);
        local v1074 = workspace:Raycast(u956.Position, (u957 * CFrame_new(0, 0, -2.5) * CFrame_new(0.75, 0, 0)).p - u956.Position, RaycastParams_new_ret);
        local v1075 = nil;

        if v1073 and v1073.Instance.Parent or v1074 and v1074.Instance.Parent then
            local v1076 = workspace:Raycast(u956.Position, (u957 * CFrame_new(0, 0, -2.5)).p - u956.Position, RaycastParams_new_ret);

            if v1076 and v1076.Instance.Parent then
                v1075 = vector.magnitude(u956.Position - v1076.Position) + 0.5;
            end;
        end;

        local v1077;

        if v1073 and (v1073.Instance.Parent and not workspace:Raycast((u957 * CFrame_new(0, 0, 0.5)).Position, (u957 * CFrame_new(0, 0, -(v1075 or 2)) * CFrame_new(1, 0, 0)).p - (u957 * CFrame_new(0, 0, 0.5)).Position, RaycastParams_new_ret)) then
            u31.LeaningZ = u15:Lerp(u31.LeaningZ, 0.2617993877991494, p944);
            v1077 = true;
        else
            v1077 = nil;
        end;

        if v1074 and (v1074.Instance.Parent and not (v1077 or workspace:Raycast((u957 * CFrame_new(0, 0, 0.5)).Position, (u957 * CFrame_new(0, 0, -(v1075 or 2)) * CFrame_new(-1, 0, 0)).p - (u957 * CFrame_new(0, 0, 0.5)).Position, RaycastParams_new_ret))) then
            u31.LeaningZ = u15:Lerp(u31.LeaningZ, -0.5235987755982988, p944);
            v1077 = true;
        end;

        if not v1077 then
            u31.LeaningZ = u15:Lerp(u31.LeaningZ, 0, p944 * 2.5);
        end;
    else
        u31.LeaningZ = u15:Lerp(u31.LeaningZ, 0, p944 * 2.5);
    end;

    local v1078;

    if u27 and not v980 then
        if not u31.RunMovementX then
            u31.RunMovementX = 0;
            u31.RunBreathX = 0;
        end;

        if u31.Hum and (u31.Hum.Health > 0 and (u31.Hum:GetState() ~= Enum.HumanoidStateType.Freefall and not u31.Hum.Sit)) then
            local v1079 = 16;
            local v1080 = u31.RunMovementXType and u31.RunMovementXType2;

            if not v1080 then
                v1080 = not (u31.RunMovementXType or u31.RunMovementXType2);
            end;

            if u31.RunMovementX >= 2.641592653589793 then
                v1079 = 16 - (u31.RunMovementX - 2.641592653589793) * 25;
            elseif u31.RunMovementX <= 0.5 and v1080 then
                v1079 = 16 - (0.5 - u31.RunMovementX) * 25;
            end;

            local v1081 = v1079 * ((u69 and 17.5 or 10) / (vector.magnitude(u31.Hum.MoveDirection) == 0 and 10 or 1));
            local v1082 = u31.RunMovementX + math.min(0.033, p944) * v1081 * (u31.RunMovementXType and 0.1 or -0.1);

            if v1082 > 3.141592653589793 then
                v1082 = 3.141592653589793 - (v1082 - 3.141592653589793);
                u31.RunMovementXType = false;
                u31.RunMovementXType2 = not u31.RunMovementXType2;
            elseif v1082 < 0 then
                v1082 = -v1082;
                u31.RunMovementXType = true;
            end;

            u31.RunMovementX = v1082;

            if vector.magnitude(u31.Hum.MoveDirection) == 0 or u31.Hum.Health <= 0 then
                u31.RunBreathX = u15:Lerp(u31.RunBreathX, 0, p944 * 2.5);
            else
                local v1083 = 16;

                if u31.RunBreathX >= 2.641592653589793 then
                    v1083 = 16 - (u31.RunBreathX - 2.641592653589793) * 25;
                elseif u31.RunBreathX <= 0.5 then
                    v1083 = 16 - (0.5 - u31.RunBreathX) * 25;
                end;

                local v1084 = u31.RunBreathX + math.min(0.033, p944) * (v1083 * 2) * (u31.RunBreathXType and 1 or -1);

                if v1084 > 3.141592653589793 then
                    v1084 = 3.141592653589793 - (v1084 - 3.141592653589793);
                    u31.RunBreathXType = false;
                    u31.RunBreathXType2 = not u31.RunBreathXType2;
                elseif v1084 < 0 then
                    v1084 = -v1084;
                    u31.RunBreathXType = true;
                end;

                u31.RunBreathX = v1084;
            end;
        else
            u31.RunMovementX = u15:Lerp(u31.RunMovementX, 0, p944 * 2.5);
            u31.RunBreathX = u15:Lerp(u31.RunBreathX, 0, p944 * 2.5);
        end;

        if u25 and (u26 or u31.TempAiming) and (u94 and u95) then
            if not u31.FPSAimY then
                u31.FPSAimY = u25.Obj.Handle.CFrame.Y;
                u31.MovementX = 0;
                u31.MovementXType = true;
                u31.MovementXType2 = true;
                u31.MovementY = 0;
                u31.MovementYType = true;
                u31.BreathX = 0;
                u31.BreathXType = true;
                u31.BreathXType2 = true;
                u31.BreathY = 0;
                u31.BreathYType = true;
                u31.CrouchY = u68 and 5 or 7.5;
                u31.CrouchY2 = u68 and 0 or 1.5;
                u31.RotationY = 0;
                u31.RotationZ = 0;
                u31.RotationZTarget = 0;
                u31.ReticleWalkX = 0;
            end;

            if not u31.FPSAim then
                u31.FPSAim = 0;
            end;

            u31.CrouchY = u15:Lerp(u31.CrouchY, u68 and 5 or 7.5, p944 * 15);
            u31.CrouchY2 = u15:Lerp(u31.CrouchY2, u68 and 0 or 1, p944 * 15);
            local v1085 = (u31.Hum.JumpPower == 0 or u31.FPSAimY2) and u25.Obj.Handle.CFrame.Y or ((u68 and 0.15 or 0.8) <= math.abs(u25.Obj.Handle.CFrame.Y - u31.FPSAimY) and u15:Lerp(u31.FPSAimY, u25.Obj.Handle.CFrame.Y, p944 * 2) or u15:Lerp(u31.FPSAimY, u25.Obj.Handle.CFrame.Y, p944 / (u68 and 2 or 60)));

            if vector.magnitude(u31.Hum.MoveDirection) == 0 then
                u31.MovementY = u15:Lerp(u31.MovementY, 0, p944 * 2.5);
            else
                local v1086 = 16;

                if u31.MovementY >= 2.641592653589793 then
                    v1086 = 16 - (u31.MovementY - 2.641592653589793) * 25;
                elseif u31.MovementY <= 0.5 then
                    v1086 = 16 - (0.5 - u31.MovementY) * 25;
                end;

                local v1087 = u31.MovementY + p944 * v1086 * vector.magnitude(u31.Hum.MoveDirection) * (u31.Hum.WalkSpeed / 14) * (u31.MovementYType and 0.75 or -0.75);

                if v1087 > 3.141592653589793 then
                    v1087 = 3.141592653589793 - (v1087 - 3.141592653589793);
                    u31.MovementYType = false;
                elseif v1087 < 0 then
                    v1087 = -v1087;
                    u31.MovementYType = true;
                end;

                u31.MovementY = v1087;
            end;

            local v1088 = true;

            if u31.BreathRecovery then
                local v1089 = u31;
                v1089.BreathRecovery = v1089.BreathRecovery - p944;

                if u31.BreathRecovery <= -1 then
                    u31.BreathRecovery = nil;
                elseif u31.BreathRecovery <= 0 then
                    u31.BreathY = u15:Lerp(0, u31.OldBreathY, -u31.BreathRecovery);
                    u31.BreathX = u15:Lerp(0, u31.OldBreathX, -u31.BreathRecovery);
                else
                    u31.BreathY = u15:Lerp(u31.BreathY, 0, p944 * 2.5);
                    u31.BreathX = u15:Lerp(u31.BreathX, 0, p944 * 2.5);
                    v1088 = nil;
                end;
            elseif vector.magnitude(u31.Hum.MoveDirection) == 0 and not u31.MovementWasZero then
                u31.OldBreathY = u31.BreathY;
                u31.OldBreathX = u31.BreathX;
                u31.BreathRecovery = 1;
            end;

            u31.MovementWasZero = vector.magnitude(u31.Hum.MoveDirection) == 0;

            if vector.magnitude(u31.Hum.MoveDirection) == 0 then
                u31.MovementX = u15:Lerp(u31.MovementX, 0, p944 * 2.5);
            else
                local v1090 = 16;
                local v1091 = u31.MovementXType and u31.MovementXType2;

                if not v1091 then
                    v1091 = not (u31.MovementXType or u31.MovementXType2);
                end;

                if u31.MovementX >= 2.641592653589793 then
                    v1090 = 16 - (u31.MovementX - 2.641592653589793) * 25;
                elseif u31.MovementX <= 0.5 and v1091 then
                    v1090 = 16 - (0.5 - u31.MovementX) * 25;
                end;

                local v1092 = u31.MovementX + p944 * (v1090 * 2.5) * (u31.MovementXType and 0.1 or -0.1);

                if v1092 > 3.141592653589793 then
                    v1092 = 3.141592653589793 - (v1092 - 3.141592653589793);
                    u31.MovementXType = false;
                    u31.MovementXType2 = not u31.MovementXType2;
                elseif v1092 < 0 then
                    v1092 = -v1092;
                    u31.MovementXType = true;
                end;

                u31.MovementX = v1092;
            end;

            if v1088 then
                local v1093 = 16;

                if (u31.BreathY or 0) >= 2.641592653589793 then
                    v1093 = 16 - (u31.BreathY - 2.641592653589793) * 25;
                elseif (u31.BreathY or 1) <= 0.5 then
                    v1093 = 16 - (0.5 - u31.BreathY) * 25;
                end;

                local v1094 = v1093 / 12.5;
                local v1095 = (u31.BreathY or 0) + p944 * v1094 * (u31.BreathYType and 1 or -1);

                if v1095 > 3.141592653589793 then
                    v1095 = 3.141592653589793 - (v1095 - 3.141592653589793);
                    u31.BreathYType = false;
                elseif v1095 < 0 then
                    v1095 = -v1095;
                    u31.BreathYType = true;
                end;

                u31.BreathY = v1095;
                local v1096 = (u31.BreathX or 0) + p944 * v1094 * (u31.BreathXType and 1 or -1);

                if v1096 > 3.141592653589793 then
                    v1096 = 3.141592653589793 - (v1096 - 3.141592653589793);
                    u31.BreathXType = false;
                    u31.BreathXType2 = not u31.BreathXType2;
                elseif v1096 < 0 then
                    v1096 = -v1096;
                    u31.BreathXType = true;
                end;

                u31.BreathX = v1096;
            end;

            local v1097 = u957 * CFrame_new(0.85 + u31.LeaningZ * 1.35, (u954 == "Spas - 12" and 0 or -0.3) + (u93 and u31.CrouchY2 or u15:Lerp(1.75, u31.CrouchY2, (u31.FPSAim - 0.25) * 1.33)), -1.25) * CFrame_Angles(-(u31.FPSMouseY or 0), 0, 0);

            if u954 == "BR-762" or (u954 == "KV-45" or (u954 == "M250" or u954 == "Pistol")) then
                v1097 = v1097 * CFrame_Angles(0, 3.141592653589793, 0);
            elseif u954 == "ARX-200" or (u954 == "M110" or (u954 == "SW-762" or (u954 == "M9" or u954 == "Freeze Gun"))) then
                v1097 = v1097 * CFrame_Angles(0, 1.5707963267948966, 0);
            elseif u954 ~= "ACR" and (u954 ~= "SMG25" and (u954 ~= "AA-12" and (u954 ~= "Golden Hawk" and (u954 ~= "Laser Pistol" and (u954 ~= "Burning Fang" and u954 ~= "Faketech Origin"))))) then
                v1097 = v1097 * CFrame_Angles(0, -1.5707963267948966, 0);
            end;

            local v1098 = nil;

            if not (u954 == "Minigun" or u69 and vector.magnitude(u31.Hum.MoveDirection) ~= 0 or u25.Pistol and not u25.Shotgun) then
                local Helmet = u12:FindFirstChild("Helmet");

                if Helmet then
                    if u12.Helmet.ClassName == "ObjectValue" then
                        Helmet = u12.Helmet.Value and u12.Helmet.Value:FindFirstChild("NVGGrip");
                    else
                        Helmet = false;
                    end;
                end;

                if Helmet and Helmet.Motor6D.CurrentAngle < 0.5 then
                    v1098 = Helmet.Motor6D.CurrentAngle;
                end;

                u31.Underbarrel.Cant = u15:Lerp(u31.Underbarrel.Cant, u25.UnderbarrelMode and 1 or 0, (math.min(p944 * 10, 1)));

                if u31.Underbarrel.Cant > 0.001 then
                    v1098 = math.min(v1098 or 0.5, -0.25 - 0.75 * u31.Underbarrel.Cant);
                else
                    u31.Underbarrel.Cant = 0;
                end;
            end;

            if vector.magnitude(CameraInputDelta) == 0 then
                u31.RotationZTarget = u15:Lerp(u31.RotationZTarget, 0, p944 * 5);
            else
                local RotationZTarget = u31.RotationZTarget;
                local math_clamp_ret = math.clamp(CameraInputDelta.X * (v1098 and (u14.Cache["NVG Aim Cant"].IsPlaying or u31.Underbarrel.Cant > 0.001) and 1 or -1), -0.1, 0.1);
                local math_abs_ret = math.abs(CameraInputDelta.X);
                u31.RotationZTarget = u15:Lerp(RotationZTarget, math_clamp_ret, p944 * math.clamp(math_abs_ret, 1, 5));
            end;

            if v1098 and (u14.Cache["NVG Aim Cant"].IsPlaying or u31.Underbarrel.Cant > 0.001) then
                u31.RotationZ = u15:Lerp(u31.RotationZ, 0, p944 * 2.5);
            else
                u31.RotationZ = u15:Lerp(u31.RotationZ, -u31.LeaningZ, p944 * 2.5);
            end;

            if vector.magnitude(u31.Hum.MoveDirection) == 0 then
                u31.RotationY = u15:Lerp(u31.RotationY, 0, p944 * 5);
                u31.ReticleWalkX = u15:Lerp(u31.ReticleWalkX, 0, p944 * 5);
            else
                local v1099 = (u957 + u31.Hum.MoveDirection).Position - (u957 * CFrame_new(1, 0, 0)).Position;

                if vector.magnitude(v1099) < vector.magnitude((u957 + u31.Hum.MoveDirection).Position - u956.Position) then
                    u31.RotationY = u15:Lerp(u31.RotationY, v1098 and (u14.Cache["NVG Aim Cant"].IsPlaying or u31.Underbarrel.Cant > 0.001) and 0.025335424625724138 or 0.019156052765791423, p944 * 2.5);
                    u31.ReticleWalkX = u15:Lerp(u31.ReticleWalkX, -50, p944);
                else
                    local v1100 = (u957 + u31.Hum.MoveDirection).Position - (u957 * CFrame_new(-1, 0, 0)).Position;

                    if vector.magnitude(v1100) < vector.magnitude((u957 + u31.Hum.MoveDirection).Position - u956.Position) then
                        u31.RotationY = u15:Lerp(u31.RotationY, v1098 and (u14.Cache["NVG Aim Cant"].IsPlaying or u31.Underbarrel.Cant > 0.001) and -0.025335424625724138 or -0.019156052765791423, p944 * 2.5);
                        u31.ReticleWalkX = u15:Lerp(u31.ReticleWalkX, 50, p944);
                    else
                        u31.RotationY = u15:Lerp(u31.RotationY, 0, p944 * 5);
                        u31.ReticleWalkX = u15:Lerp(u31.ReticleWalkX, 0, p944 * 5);
                    end;
                end;
            end;

            if u31.RotationZ ~= 0 or (u31.RotationZTarget ~= 0 or u31.RotationY ~= 0) then
                if u954 == "BR-762" or (u954 == "KV-45" or (u954 == "M250" or u954 == "Pistol")) then
                    v1097 = v1097 * CFrame_Angles(0, u31.RotationY, -u31.RotationZ - u31.RotationZTarget);
                elseif u954 == "Freeze Gun" or (u954 == "ARX-200" or (u954 == "M110" or (u954 == "SW-762" or u954 == "M9"))) then
                    v1097 = v1097 * CFrame_Angles(-u31.RotationZ - u31.RotationZTarget, u31.RotationY, 0);
                elseif u954 == "ACR" or (u954 == "SMG25" or (u954 == "Golden Hawk" or (u954 == "Laser Pistol" or (u954 == "AA-12" or (u954 == "Burning Fang" or u954 == "Faketech Origin"))))) then
                    v1097 = v1097 * CFrame_Angles(0, u31.RotationY, u31.RotationZ + u31.RotationZTarget);
                else
                    v1097 = v1097 * CFrame_Angles(u31.RotationZ + u31.RotationZTarget, u31.RotationY, 0);
                end;
            end;

            local v1101 = v1097 + Vector3_new(v1063.X / 2.5, v1063.Y / 2.5, v1063.Z / 2.5);
            local Reticle = u94:FindFirstChild("Reticle", true);
            local v1102 = u94:FindFirstChild("Magnifier") and 1.25 or 1;

            if Reticle then
                local v1103 = {};

                if v1103[Reticle.Parent.Parent.Name] then
                    v1102 = v1102 * v1103[Reticle.Parent.Parent.Name];
                end;

                local UDim2_new = UDim2.new;
                local v1104 = ((Reticle.ImageContent.Uri or "") == "http://www.roblox.com/asset/?id=13433344903" and 0 or -2) + u31.MovementX * 5 + u31.ReticleWalkX - u31.RotationZTarget * 550;
                local v1105 = -2 + u31.MovementY * 5;
                local v1106 = math.abs(u31.RotationZTarget) * 75;
                Reticle.Position = UDim2_new(0.5, v1104, 0.5, v1105 - math.sin(v1106) * (u31.RotationZTarget * 75));
                local ReticleOuter = Reticle.Parent.ReticleOuter;
                local UDim2_new2 = UDim2.new;
                local v1107 = u31.MovementX * 5 + u31.ReticleWalkX - u31.RotationZTarget * 550;
                local v1108 = u31.MovementY * 5;
                local v1109 = math.abs(u31.RotationZTarget) * 75;
                ReticleOuter.Position = UDim2_new2(0.5, v1107, 0.5, v1108 - math.sin(v1109) * (u31.RotationZTarget * 75));
                Reticle.ImageTransparency = math.abs(Reticle.Position.X.Offset) + math.abs(Reticle.Position.Y.Offset) > 150 and 1 or (math.abs(Reticle.Position.X.Offset) + math.abs(Reticle.Position.Y.Offset) < 50 and 0 or (math.abs(Reticle.Position.X.Offset) + math.abs(Reticle.Position.Y.Offset) - 50) / 100);
                Reticle.Parent.ReticleOuter.ImageTransparency = Reticle.ImageTransparency;
            end;

            local v1110;

            if (u954 == "Minigun" and 60 or 65) < 30 then
                if u27 then
                    v1110 = u954 == "Minigun" and 60 or 65;
                else
                    v1110 = 50 - (u954 == "Minigun" and 60 or 65) / 10 or (u954 == "Minigun" and 60 or 65) / v1102;
                end;
            else
                v1110 = (u954 == "Minigun" and 60 or 65) / v1102;
            end;

            shared_Camera.FOV = v1110;
            local v1111 = (math.rad(u31.BreathX * (u31.BreathXType and u31.BreathXType2 and -1 or ((u31.BreathXType or u31.BreathXType2) and 1 or -1))) + math.rad(u31.MovementX * (u31.MovementXType and u31.MovementXType2 and -1 or ((u31.MovementXType or u31.MovementXType2) and 1 or -1)))) / 12;
            local v1112 = math.rad(u31.MovementY * u31.CrouchY) / 64 + math.rad(u31.BreathY) / 12;
            local v1113 = v1101 + (CFrame_new() * (u94.Handle.AimAttachment.WorldCFrame - u94.Handle.AimAttachment.WorldCFrame.p) * CFrame_new(shared_Camera._RecoilOffset.x / 2.5 / 15 + v1111, v1112 + shared_Camera._RecoilOffset.y / 10 / ((u954 == "KV-45" or (u954 == "M250" or u954 == "SMG9")) and 15 or 10) * 2.5, shared_Camera._RecoilOffset.z / 2.5 / 5)).p;
            local v1114 = v1101 + (CFrame_new() * (u94.Handle.AimAttachment.WorldCFrame - u94.Handle.AimAttachment.WorldCFrame.p) * CFrame_new(v1111, v1112, 0)).p;

            if shared_Camera._RecoilOffset.x ~= 0 and not (u25.Pistol or u25.Shotgun) then
                if u954 == "BR-762" or (u954 == "KV-45" or u954 == "M250") then
                    v1113 = v1113 * CFrame_Angles(-math.abs(shared_Camera._RecoilOffset.x) / 5, 0, 0);
                elseif u954 == "ARX-200" or (u954 == "M110" or u954 == "SW-762") then
                    v1113 = v1113 * CFrame_Angles(0, 0, math.abs(shared_Camera._RecoilOffset.x) / 5);
                elseif u954 == "ACR" or (u954 == "SMG25" or (u954 == "Pistol" or (u954 == "M9" or (u954 == "Golden Hawk" or (u954 == "Laser Pistol" or (u954 == "Burning Fang" or u954 == "Faketech Origin")))))) then
                    v1113 = v1113 * CFrame_Angles(math.abs(shared_Camera._RecoilOffset.x) / 5, 0, 0);
                else
                    v1113 = v1113 * CFrame_Angles(0, 0, -math.abs(shared_Camera._RecoilOffset.x) / 5);
                end;
            end;

            if shared_Camera._RecoilOffset.y ~= 0 and (u954 == "Spas - 12" or (u954 == "Burning Fang" or (u954 == "Faketech Origin" or (u954 == "AA-12" or u25.Pistol and not u25.Shotgun)))) then
                if u954 == "Spas - 12" then
                    v1113 = v1113 * CFrame_Angles(0, 0, -math.abs(shared_Camera._RecoilOffset.y) / 2.5);
                elseif u954 == "Freeze Gun" or u954 == "M9" then
                    v1113 = v1113 * CFrame_Angles(0, 0, math.abs(shared_Camera._RecoilOffset.y) / 2.5);
                elseif u954 == "Burning Fang" or (u954 == "Faketech Origin" or u954 == "AA-12") then
                    v1113 = v1113 * CFrame_Angles(math.abs(shared_Camera._RecoilOffset.y) / 3.5, 0, 0);
                elseif u954 == "Pistol" then
                    v1113 = v1113 * CFrame_Angles(-math.abs(shared_Camera._RecoilOffset.y) / 2.5, 0, 0);
                else
                    v1113 = v1113 * CFrame_Angles(math.abs(shared_Camera._RecoilOffset.y) / 2.5, 0, 0);
                end;
            end;

            if u31.FPSAim < 1 then
                local v1115 = not (v1098 and (u14.Cache["NVG Aim Cant"].IsPlaying or u31.Underbarrel.Cant > 0.001)) and 0 or u15:Lerp(1, 0, u31.FPSAim);
                local v1116 = CFrame_new(u954 == "SMG9" and (2 - u31.FPSAim * 2 + (u93 and 2.55 or 0) or 0) or 0, (u93 and -2.1 or -1.2) - ((u954 == "SMG25" or u954 == "SMG9") and 0.15 or 0) + v1115 - math.rad(u31.MovementY + u31.CrouchY) * 6, 1);

                if not u31.FPSChangeTo then
                    u31.FPSChangeTo = v1113 * CFrame_new(u81 and not u93 and -2.5 or 0, 0, 0);
                end;

                if u31.FPSAim < 0.1 then
                    v1113 = u31.FPSChangeTo:Lerp(v1113 * CFrame_new(u81 and not u93 and -2.5 or 0, 0, 0) * v1116, u31.FPSAim * 10);
                else
                    v1113 = (v1113 * CFrame_new(u81 and not u93 and -2.5 or 0, 0, 0) * v1116):Lerp(v1113, (u31.FPSAim - 0.1) * 1.11);
                end;
            else
                u31.FPSChangeTo = v1113;
            end;

            if u954 ~= "M110" then
                local v1117;

                if u954 == "BR-762" or (u954 == "KV-45" or (u954 == "M250" or u954 == "Pistol")) then
                    v1117 = v1113 * CFrame_new(-0.25, 0, -0.05);
                elseif u954 == "Freeze Gun" or (u954 == "ARX-200" or (u954 == "M110" or (u954 == "SW-762" or u954 == "M9"))) then
                    v1117 = v1113 * CFrame_new(-0.05, 0, 0.25);
                elseif u954 == "ACR" or (u954 == "SMG25" or (u954 == "Golden Hawk" or (u954 == "Laser Pistol" or (u954 == "AA-12" or (u954 == "Burning Fang" or u954 == "Faketech Origin"))))) then
                    v1117 = v1113 * CFrame_new(0.25, 0, -0.05);
                else
                    v1117 = v1113 * CFrame_new(0.05, 0, -0.25);
                end;

                if u31.FPSHipfire then
                    u31.FPSHipfireStatus = math.min(0.2, (u31.FPSHipfireStatus or 0) + p944);
                    v1113 = v1113:Lerp(v1117, (math.sin(u31.FPSHipfireStatus * 5 * 3.141592653589793 / 2)));
                elseif u31.FPSHipfireStatus then
                    u31.FPSHipfireStatus = math.max(0, (u31.FPSHipfireStatus or 0) - p944);
                    v1113 = v1113:Lerp(v1117, (math.sin(u31.FPSHipfireStatus * 5 * 3.141592653589793 / 2)));

                    if u31.FPSHipfireStatus <= 0 then
                        u31.FPSHipfireStatus = nil;
                    end;
                end;
            end;

            if v1098 and (u14.Cache["NVG Aim Cant"].IsPlaying or u31.Underbarrel.Cant > 0.001) then
                local v1118 = v1113:PointToObjectSpace((v1113 * u94.Handle.AimAttachment.CFrame).p);
                local v1119;

                if u954 == "BR-762" or (u954 == "Spas - 12" or (u954 == "KV-45" or u954 == "M250")) then
                    v1119 = CFrame_Angles(0, math.atan2(v1118.x, v1118.z) + 3.141592653589793, -0.2617993877991494);
                elseif u954 == "ACR" or (u954 == "SMG25" or (u954 == "Pistol" or (u954 == "M9" or (u954 == "Golden Hawk" or (u954 == "Laser Pistol" or (u954 == "Freeze Gun" or (u954 == "Burning Fang" or u954 == "Faketech Origin"))))))) then
                    v1119 = CFrame_Angles(3.141592653589793, math.atan2(v1118.x, v1118.z) - 3.141592653589793, -2.6179938779914944);
                elseif u954 == "M416" then
                    v1119 = CFrame_Angles(0.5235987755982988, 0, 0);
                elseif u954 == "M110" or (u954 == "SW-762" or u954 == "ARX-200") then
                    v1119 = CFrame_Angles(-0.2617993877991494, 0, 0);
                else
                    v1119 = CFrame_Angles(-2.6179938779914944, -math.atan2(v1118.x, v1118.z) - 1.5707963267948966 + 0.015, 3.141592653589793);
                end;

                local v1120, v1121;

                if u31.FPSAim >= 1 then
                    local v1122 = (math.min(1.5, 0.5 - v1098) / 1.5 - 0.5) * 2;
                    v1120 = math.clamp(v1122, 0, 1);

                    if not v1120 then
                        v1121 = (math.min(1.5, 0.5 - v1098) / 1.5 - 0.5) * 2;
                        v1120 = math.clamp(v1121, 0, 1) * (u93 and u31.FPSAim or math.max(0, u31.FPSAim - 0.25) * 1.33);
                    end;
                else
                    v1121 = (math.min(1.5, 0.5 - v1098) / 1.5 - 0.5) * 2;
                    v1120 = math.clamp(v1121, 0, 1) * (u93 and u31.FPSAim or math.max(0, u31.FPSAim - 0.25) * 1.33);
                end;

                if u25.Pistol and not u25.Shotgun then
                    local v1123;

                    if u31.FPSAim >= 1 then
                        local v1124 = (math.min(1.5, 0.5 - v1098) / 1.5 - 0.5) * 2;
                        v1120 = math.clamp(v1124, 0, 1) / 2;

                        if not v1120 then
                            v1123 = (math.min(1.5, 0.5 - v1098) / 1.5 - 0.5) * 2;
                            v1120 = math.clamp(v1123, 0, 1) / 1.5 / 2 * (u93 and u31.FPSAim or math.max(0, u31.FPSAim - 0.25) * 1.33);
                        end;
                    else
                        v1123 = (math.min(1.5, 0.5 - v1098) / 1.5 - 0.5) * 2;
                        v1120 = math.clamp(v1123, 0, 1) / 1.5 / 2 * (u93 and u31.FPSAim or math.max(0, u31.FPSAim - 0.25) * 1.33);
                    end;
                end;

                u94.Handle.CFrame = v1113:Lerp(v1113 * v1119 + (CFrame_new() * (u94.Handle.AimAttachment.WorldCFrame - u94.Handle.AimAttachment.WorldCFrame.p) * CFrame_new(-0.35, 0, 0)).p, v1120);
            else
                u94.Handle.CFrame = v1113;
            end;

            pcall(function() -- Line: 13766
                -- upvalues: u95 (ref), u957 (ref)
                u95.HumanoidRootPart.CFrame = u957;
            end);
            local LeftArmRotation = u943.LeftArmRotation;
            local RightArmRotation = u943.RightArmRotation;
            local v1125 = u943.LeftArmPosition[u954];
            local v1126 = u943.RightArmPosition[u954];

            if u31.FPSAim < 1 then
                v1125 = v1125 * CFrame_new(0.5 - u31.FPSAim / 2, 0, 0);
            end;

            local Handle = u94.Handle;
            local v1127 = CFrame_new(Handle.Position) * Handle.AimAttachment.WorldCFrame.Rotation;
            local v1128 = v1127 * v1125;

            if u31.TogglingNVG then
                if u31.FPSNVGArmToggle then
                    local v1129 = u31;
                    v1129.FPSNVGArmToggle = v1129.FPSNVGArmToggle + p944;
                else
                    u31.FPSNVGArmToggle = p944;
                end;
            end;

            if u31.FPSNVGArmToggle then
                if u31.FPSNVGArmToggle < 0.5 then
                    u95["Left Arm"].CFrame = (v1128 * LeftArmRotation[u954]):Lerp(v1128 * CFrame_new(0, 0, 2) * LeftArmRotation[u954], u31.FPSNVGArmToggle * 5);
                elseif u31.FPSNVGArmToggle < 0.75 then
                    u95["Left Arm"].CFrame = v1128 * CFrame_new(0, 0, 2) * LeftArmRotation[u954];

                    if u20("FPS Show Arms") then
                        pcall(function() -- Line: 13803
                            -- upvalues: u12 (ref)
                            u12.LeftHand.Transparency = 0;
                        end);
                        pcall(function() -- Line: 13804
                            -- upvalues: u12 (ref)
                            u12.LeftUpperArm.Transparency = 0;
                        end);
                        pcall(function() -- Line: 13805
                            -- upvalues: u12 (ref)
                            u12.LeftLowerArm.Transparency = 0;
                        end);
                    end;
                else
                    u95["Left Arm"].CFrame = (v1128 * CFrame_new(0, 0, 2) * LeftArmRotation[u954]):Lerp(v1128 * LeftArmRotation[u954], (math.min((u31.FPSNVGArmToggle - 0.75) * 5, 1)));
                    pcall(function() -- Line: 13810
                        -- upvalues: u12 (ref)
                        u12.LeftHand.Transparency = 1;
                    end);
                    pcall(function() -- Line: 13811
                        -- upvalues: u12 (ref)
                        u12.LeftUpperArm.Transparency = 1;
                    end);
                    pcall(function() -- Line: 13812
                        -- upvalues: u12 (ref)
                        u12.LeftLowerArm.Transparency = 1;
                    end);
                end;
            else
                u95["Left Arm"].CFrame = v1128 * LeftArmRotation[u954];
            end;

            u95["Right Arm"].CFrame = v1127 * v1126 * RightArmRotation[u954];
            u95["Left Arm"].Transparency = u20("FPS Show Arms") and (u954 == "Minigun" and 1 or 0) or 1;
            u95["Right Arm"].Transparency = u20("FPS Show Arms") and (u954 == "Minigun" and 1 or 0) or 1;
            pcall(function() -- Line: 13823
                -- upvalues: u95 (ref), u20 (ref), u954 (copy)
                u95.Watch.WatchModel.Transparency = u20("FPS Show Arms") and (u954 == "Minigun" and 1 or 0) or 1;
                u95.Watch.WatchUI.Transparency = u20("FPS Show Arms") and (u954 == "Minigun" and 1 or 0) or 1;
                local UI = u95.Watch.WatchUI.UI;
                local v1130 = u20("FPS Show Arms") and u954 ~= "Minigun";
                UI.Enabled = v1130;
            end);
            u31.FPSAimY2 = nil;
            local v1131;

            if u93 then
                local v1132 = CFrame_new(u957.p) * CFrame_fromEulerAnglesYXZ(u182, -u181, 0);
                local v1133;

                if u26 then
                    v1133 = u68 and -1.75 or -0.5;
                else
                    v1133 = u68 and -2.5 or -1.25;
                end;

                v1131 = v1132 * CFrame_new(v1053 + shared_Camera._RecoilOffset + Vector3_new((u26 or u31.TempAiming) and -2.5 or 0, v1133, u26 and 1.5 or 0));
            else
                v1131 = CFrame_new(u957.p) * CFrame_fromEulerAnglesYXZ(u182, -u181, 0) * CFrame_new(v1053 + shared_Camera._RecoilOffset + Vector3_new(0, u68 and -1.25 or 0, shared_Camera.MinDistance / 2 - 1));
            end;

            local CFrame2 = u94.Handle.AimAttachment.CFrame;

            if u25.Obj:GetAttribute("TAimZoom") then
                if u31.TAimZoom then
                    u31.TAimZoom = u15:Lerp(u31.TAimZoom, -0.2, p944);
                else
                    u31.TAimZoom = 0;
                end;

                CFrame2 = CFrame2 * CFrame_new(0, 0, u31.TAimZoom);
            elseif u31.TAimZoom then
                u31.TAimZoom = u15:Lerp(u31.TAimZoom, 0, p944);
                CFrame2 = CFrame2 * CFrame_new(0, 0, u31.TAimZoom);
            end;

            if u954 == "M110" then
                CFrame2 = CFrame2 * CFrame_new(0, 0, 0.3);
            end;

            if u31.FPSAim >= 0.25 then
                if u31.FPSAim < 0.5 then
                    v1131 = v1131:Lerp(v1114 * CFrame2, (u31.FPSAim - 0.25) * 2);
                else
                    v1131 = v1114 * CFrame2;
                end;
            end;

            if u31.RotationY ~= 0 or u31.RotationZTarget ~= 0 then
                v1131 = v1131 * CFrame_Angles(0, -u31.RotationY, -u31.RotationZTarget);
            end;

            local v1134;

            if u31.RunMovementXType and u31.RunMovementXType2 or not (u31.RunMovementXType or u31.RunMovementXType2) then
                v1134 = u69 and 350 or 500;
            else
                v1134 = -(u69 and 350 or 500);
            end;

            local v1135 = u31.RunMovementX / v1134 / 2;
            local v1136 = math.rad(u31.RunBreathX * (u31.RunBreathXType and u31.RunBreathXType2 and -1 or ((u31.RunBreathXType or u31.RunBreathXType2) and 1 or -1))) / 25 / 2;
            v1078 = v1131 * (CFrame_new(-v1111, -v1112, 0) * CFrame_fromEulerAnglesYXZ(v1135 + math.rad(shared_Camera._RecoilOffset.x * 7.5), 0, v1136));
            u31.FPSAimY = v1085;
        else
            local v1137;

            if u31.RunMovementXType and u31.RunMovementXType2 or not (u31.RunMovementXType or u31.RunMovementXType2) then
                v1137 = u69 and 350 or 500;
            else
                v1137 = -(u69 and 350 or 500);
            end;

            local v1138 = u31.RunMovementX / v1137;
            local v1139 = math.rad(u31.RunBreathX * (u31.RunBreathXType and u31.RunBreathXType2 and -1 or ((u31.RunBreathXType or u31.RunBreathXType2) and 1 or -1))) / 25;
            local v1140 = CFrame_new(v1061) * CFrame_fromEulerAnglesYXZ(u182 + v1138, -u181, v1139);
            local v1141;

            if u26 then
                v1141 = u68 and -1.75 or -0.5;
            else
                v1141 = u68 and -2.5 or -1;
            end;

            v1078 = v1140 * CFrame_new(v1053 + shared_Camera._RecoilOffset + Vector3_new((u26 or u31.TempAiming) and -2.5 or 0, v1141, u26 and 1.5 or 0)) + Vector3_new(v1063.X, v1063.Y, v1063.Z);
        end;
    else
        v1053 = v1053 + v1063;
        v1078 = CFrame_new(v1061) * CFrame_fromEulerAnglesYXZ(u182, -u181, 0) * CFrame_new(v1053 + shared_Camera._RecoilOffset + Vector3_new(0, u68 and -1.25 or 0, math_max_ret));
    end;

    local v1142 = nil;

    if u31.Hum and (u31.Hum.SeatPart and u31.Hum.SeatPart.Parent) then
        local Name = u31.Hum.SeatPart.Name;

        if Name == "PassengerSeat" and (u31.Hum.SeatPart.Parent.Parent and string.find(string.lower(u31.Hum.SeatPart.Parent.Parent.Name), "car")) then
            v1142 = "Tram";

            if not u13 then
                CreateTram();
                FPSCharacter();
            end;
        else
            local Name2 = u31.Hum.SeatPart.Parent.Name;

            if Name2:sub(0, 10) == "littlebird" or Name2:sub(0, 9) == "blackhawk" then
                u956 = u31.Hum.SeatPart;
                local v1143 = not u31.InAirVehicle and true or nil;
                u31.InAirVehicle = true;

                if v1143 then
                    FPSCharacter();
                end;
            elseif Name2 == "Seat Group" then
                local v1144 = not u31.InAirVehicle and true or nil;
                u31.InAirVehicle = true;

                if v1144 then
                    FPSCharacter();
                end;

                u181 = math.clamp(u181 % 6.2832, 0, 6.2832);

                if u181 > 2.2 and u181 < 4.0832 then
                    u181 = u181 - CameraInputDelta.x * math.rad(shared_Camera._Sensitivity * 1.5);

                    if u181 > 2.2 and u181 < 4.0832 then
                        u181 = 2.2;
                    end;
                end;

                u182 = math.clamp(u182 % 6.2832, 0, 6.2832);

                if u182 > 2.2 and u182 < 4.0832 then
                    u182 = u182 - CameraInputDelta.y * math.rad(shared_Camera._Sensitivity * 1.5);

                    if u182 > 2.2 and u182 < 4.0832 then
                        u182 = 2.2;
                    end;
                elseif u182 < 0.8 then
                    u182 = 0.8;
                end;

                v1078 = u31.Hum.SeatPart.CFrame * CFrame_fromEulerAnglesYXZ(u182 - 1.1423973285781066, -u181, 0) * CFrame_new(v1053 + shared_Camera._RecoilOffset + Vector3.new(0, 0.75, 0));
                v1142 = true;
            elseif u27 and (Name == "VehicleSeat" or Name == "PassengerSeat") and (u31.Hum.SeatPart.Parent.Parent and (string.find(string.lower(u31.Hum.SeatPart.Parent.Parent.Name), "humvee") or string.find(string.lower(u31.Hum.SeatPart.Parent.Parent.Name), "truck"))) then
                if not u31.HumveeFPS then
                    u31.HumveeFPS = Vector2.new(u181, u182);
                    u181 = 0;
                    u182 = 1.15;
                end;

                u181 = math.clamp(u181 % 6.2832, 0, 6.2832);

                if u181 > 2.2 and u181 < 4.0832 then
                    u181 = u181 - CameraInputDelta.x * math.rad(shared_Camera._Sensitivity * 1.5);

                    if u181 > 2.2 and u181 < 4.0832 then
                        u181 = 2.2;
                    end;
                end;

                u182 = math.clamp(u182 % 6.2832, 0, 6.2832);

                if u182 > 2.2 and u182 < 4.0832 then
                    u182 = u182 - CameraInputDelta.y * math.rad(shared_Camera._Sensitivity * 1.5);

                    if u182 > 2.2 and u182 < 4.0832 then
                        u182 = 2.2;
                    end;
                elseif u182 < 0.8 then
                    u182 = 0.8;
                end;

                v1078 = u31.Hum.SeatPart.CFrame * CFrame_fromEulerAnglesYXZ(u182 - 1.1423973285781066, -u181, 0) * CFrame_new(v1053 + shared_Camera._RecoilOffset + Vector3.new(0, 0.75, 0));
                v1142 = true;
            elseif u31.HumveeFPS then
                u181 = u31.HumveeFPS.X;
                u182 = u31.HumveeFPS.Y;
                u31.HumveeFPS = nil;
            end;
        end;
    else
        if u31.HumveeFPS then
            u181 = u31.HumveeFPS.X;
            u182 = u31.HumveeFPS.Y;
            u31.HumveeFPS = nil;
        end;

        if u31.InAirVehicle then
            u31.InAirVehicle = nil;
            DeltaFramework.UIS.MouseIconEnabled = not u27 or u31.CharacterViewing;
            u67 = false;
            FPSCharacter();
        end;
    end;

    if u13 and v1142 ~= "Tram" then
        u13:Disconnect();
        u13 = nil;
        shared.InTram = nil;
    end;

    u31.Root = u956;
    pcall(function() -- Line: 14021
        -- upvalues: Player (ref), u956 (ref)
        Player.ReplicationFocus = u956;
    end);

    if u31.InAirVehicle and (u31.Hum and (u31.Hum.SeatPart and (u31.Hum.SeatPart.Name == "PilotSeat" or u31.Hum.SeatPart.Name == "CopilotSeat"))) and u31.Hum.SeatPart.Parent:FindFirstChild("AlignPosition", true) then
        v1078 = CFrame_new(u31.Hum.SeatPart.Parent:FindFirstChild("AlignPosition", true).Parent.Position) * CFrame_fromEulerAnglesYXZ(u182, -u181, 0) * CFrame_new(v1053 + shared_Camera._RecoilOffset + Vector3_new(0, 0, math_max_ret + 30));
    end;

    if u27 and (not v980 and (u26 or u31.TempAiming)) and (u25 and (u94 and (u95 and not (v1142 or (u31.InAirVehicle or shared.ARDeviceSystem and shared.ARDeviceSystem.System.InCamera))))) then
        local v1145 = shared_Camera.ResolveFirstPerson(v1078, u957.Position, v945, u79 or shared_Camera._FOV, RaycastParams_new_ret);

        if not v1145 then
            return;
        end;

        u180 = v1145;
        u179 = v1078;
        local v1146 = u180.Position - v1078.Position;

        if v1146 ~= Vector3.new(0, 0, 0) then
            local Handle = u94.Handle;
            Handle.CFrame = Handle.CFrame + v1146;
            local v1147 = u95["Left Arm"];
            v1147.CFrame = v1147.CFrame + v1146;
            local v1148 = u95["Right Arm"];
            v1148.CFrame = v1148.CFrame + v1146;
        end;
    elseif v1078 ~= u179 and not (shared.ARDeviceSystem and shared.ARDeviceSystem.System.InCamera) and v1142 ~= "Tram" then
        local Position = v1078.Position;
        local v1149 = nil;
        local CameraFloorRanges = u943.CameraFloorRanges;
        u925 = nil;

        if u31.MapOriginalRoleplay then
            for _, v in ipairs(CameraFloorRanges) do
                if v1061.Y >= v[1] and v1061.Y <= v[2] then
                    local v1150 = Vector3_new(v1061.X, v[3], v1061.Z);
                    local v1151 = v1150 + Vector3.new(0, 2, 0);
                    u925 = workspace:Raycast(v1151, Position - v1151, RaycastParams_new_ret);

                    if u925 then
                        v1061 = v1150;
                    end;

                    break;
                end;
            end;
        end;

        if not u925 then
            local v1152 = v1061 + Vector3.new(0, 2, 0);
            u925 = workspace:Raycast(v1152, Position - v1152, RaycastParams_new_ret);
        end;

        if not (u925 or (not u27 or v980)) then
            u925 = workspace:Raycast(v1061, (v1078 * CFrame_new(0, 0, -0.2)).p - v1061, RaycastParams_new_ret);
        end;

        if u925 and u925.Instance.Parent then
            Position = u925.Position;
            v1149 = u925.Normal;
            u925 = u925.Instance;
        else
            u925 = nil;
        end;

        if u925 then
            Position = Position + v1149 * 0.5 or Position;
        end;

        u180 = CFrame_new(Position) * (v1078 - v1078.Position);
        u179 = v1078;
    end;

    if u80 and shared.CinematicCamera then
        local v1153 = shared.CinematicCamera[1];
        local v1154 = shared.CinematicCamera[2];

        if v1153 and (v1153.Parent and v1153.Parent.Parent) then
            if v1154 == 6 then
                u180 = v1153.CFrame * CFrame_new(1.5, 0.75, 0) * CFrame_Angles(0, 0.36959913571644626, 0);
                v1142 = true;
            elseif v1154 == 7 then
                u180 = (v1153.Parent:FindFirstChild("HumanoidRootPart") or v1153).CFrame * CFrame_new(-1, 1.25, -5.5) * CFrame_Angles(0, 3.2986722862692828, 0);
                v1142 = true;
            elseif v1154 == 8 then
                u180 = (v1153.Parent:FindFirstChild("HumanoidRootPart") or v1153).CFrame * CFrame_new(2.5, v1153.CFrame.Y - (v1153.Parent:FindFirstChild("HumanoidRootPart") or v1153).CFrame.Y, -2) * CFrame_Angles(0, 1.5707963267948966, 0);
                v1142 = true;
            elseif v1154 == 9 then
                u180 = (v1153.Parent:FindFirstChild("HumanoidRootPart") or v1153).CFrame * CFrame_new(-2.5, v1153.CFrame.Y - (v1153.Parent:FindFirstChild("HumanoidRootPart") or v1153).CFrame.Y, -2) * CFrame_Angles(0, -1.5707963267948966, 0);
                v1142 = true;
            end;
        end;
    end;

    if u287 then
        u287 = false;
        FPSCharacter();
    end;

    local v1155;

    if u31.InAirVehicle and not (shared.AirVehicleTPS or u31.Hum and (u31.Hum.SeatPart and (u31.Hum.SeatPart.Parent and u31.Hum.SeatPart.Parent.Name == "Seat Group"))) then
        v1155 = nil;
    elseif u80 and shared.CinematicCamera then
        v1155 = u180;
    elseif shared.FreeCam or shared.ARDeviceSystem and shared.ARDeviceSystem.System.InCamera then
        v1155 = nil;
    elseif v980 then
        local v1156 = u402 and (u402:GetAttribute("CameraType") or "") or "";

        if v1156 == "Circular" then
            v1155 = CameraSubject.CFrame * CFrame_new(0, -0.25, 0) * CFrame_fromEulerAnglesYXZ(math.clamp(u182, -1.5707963267948966, 0), -u181, 0);
        elseif v1156 == "Swivel" then
            v1155 = CameraSubject.CFrame * CFrame_new(0, 0, -1.5) * CFrame_fromEulerAnglesYXZ(math.clamp(u182, -1.2566370614359172, 0), math.clamp(-u181, -1.0471975511965976, 1.0471975511965976), 0);
        else
            v1155 = CameraSubject.CFrame * CFrame_new(0, 0, -1.5) * CFrame_fromEulerAnglesYXZ(math.clamp(u182, -1.2566370614359172, 0), math.clamp(-u181, -1.0471975511965976, 1.0471975511965976), 0);
        end;

        v1142 = true;
        local v1157 = u31;
        v1157.CamUpdateTime = v1157.CamUpdateTime + p944;

        if u31.CamUpdateTime > 2 then
            local v1158 = u31;
            v1158.CamUpdateTime = v1158.CamUpdateTime - 2;
            task.spawn(function() -- Line: 14158
                -- upvalues: Player (ref), CameraSubject (copy)
                pcall(function() -- Line: 14158
                    -- upvalues: Player (ref), CameraSubject (ref)
                    Player:RequestStreamAroundAsync(CameraSubject.Position);
                end);
            end);
        end;
    elseif u27 and (v979 == "HumanoidRootPart" and (u31.RootPart and (u956 ~= u31.RootPart and not v980))) then
        v1155 = (u956.Parent and u956.Parent:FindFirstChild("UpperTorso") or u956).CFrame * CFrame_new(0, 1.5, -0.5);
        v1142 = true;
    elseif v945.CFrame == u180 then
        v1155 = nil;
    elseif u27 and (u26 or u31.TempAiming) and (u94 and u31.FPSAim) then
        if u93 then
            v1155 = u180;
        else
            v1155 = u180;
        end;
    elseif v1142 or u27 and (u69 and vector.magnitude(u31.Hum.MoveDirection) ~= 0) then
        v1155 = u180;
    else
        local CFrame2 = v945.CFrame;
        local v1159;

        if p944 < 0.0167 then
            v1159 = 1;
        else
            local v1160 = math.min(1.167, p944 * 10) - 1.167;
            local math_abs_ret = math.abs(v1160);
            v1159 = math.max(math_abs_ret, 0);
        end;

        v1155 = CFrame2:Lerp(u180, u15:Lerp(1, 0.4, v1159));
    end;

    if v1155 and v1142 ~= "Tram" then
        if u31.CameraPosition and (math.floor(u31.CameraPosition.X) == math.floor(v1155.X) and (math.floor(u31.CameraPosition.Y) == math.floor(v1155.Y) and (math.floor(u31.CameraPosition.Z) == math.floor(v1155.Z) and (vector.magnitude(v945.CFrame.p - v1155.p) >= 10 and not shared.FreeCam)))) then
            v945:Destroy();
            v945 = u31.RestorePlayerCamera();

            if not v945 or u12 ~= u12 then
                return;
            end;
        end;

        u31.CameraPosition = v1155.p;
        v945.CFrame = v1155;
    end;

    v945.FieldOfView = u79 or shared_Camera._FOV;
    local v1161 = nil;
    local v1162 = u31;
    v1162.NVGUpdate = v1162.NVGUpdate + p944;

    if u31.NVGUpdate >= 0.0625 then
        local v1163 = u31;
        v1163.NVGUpdate = v1163.NVGUpdate % 0.0625;
        local NVG = DeltaFramework.Lighting:FindFirstChild("NVG");

        if NVG and NVG.Enabled then
            FullScreenUI.NVG.Grain.TileSize = UDim2.new(math.random(100, 150) / 2500, 0, math.random(100, 150) / 2500, 0);
        end;

        local Helmet = u12:FindFirstChild("Helmet");

        if Helmet then
            if Helmet.ClassName == "ObjectValue" then
                Helmet = Helmet.Value;
            else
                Helmet = nil;
            end;
        end;

        local Team = DeltaFramework.Player.Team;

        if Team then
            if DeltaFramework.Player.Team.Name == "Chaos Insurgency" then
                Team = DeltaFramework.ReplicatedStorage:GetAttribute("CIDoctrine") == 2;
            else
                Team = false;
            end;
        end;

        if Helmet and not (Team or (u12:GetAttribute("HelmetNVGHidden") or Helmet:GetAttribute("U11NVGRemoved"))) then
            if Helmet:FindFirstChild("NVGGrip") then
                local v1164 = Helmet:FindFirstChild("FrontLens") and Helmet.FrontLens.Color;

                if NVG and v1164 then
                    if u12:GetAttribute("CBlind") or DeltaFramework.Lighting:FindFirstChild("CBlind") then
                        local v1165 = v1164.R * 0.299 + v1164.G * 0.587 + v1164.B * 0.114;
                        v1164 = Color3_new(v1165, v1165, v1165);
                    end;

                    NVG.TintColor = v1164;
                end;

                if shared.UIButtonsInstance and (shared.UIButtonsInstance:FindFirstChild("NVG", true).Icon.ImageContent.Uri or "") ~= "http://www.roblox.com/asset/?id=4837687346" then
                    shared.UIButtonsInstance:FindFirstChild("NVG", true).Icon.ImageContent = l_Content.fromUri("http://www.roblox.com/asset/?id=4837687346");
                    shared.UIButtonsInstance:FindFirstChild("NVG", true).Icon.ImageColor3 = Color3_new(1, 1, 1);
                end;

                shared.HasNVG = true;
            elseif Helmet:FindFirstChild("VisorGrip") then
                local Motor6D = Helmet.VisorGrip:FindFirstChild("Motor6D");

                if Motor6D then
                    Motor6D = Motor6D.DesiredAngle >= 0.5;
                end;

                if shared.UIButtonsInstance and (shared.UIButtonsInstance:FindFirstChild("NVG", true).Icon.ImageContent.Uri or "") ~= "http://www.roblox.com/asset/?id=6251044869" then
                    shared.UIButtonsInstance:FindFirstChild("NVG", true).Icon.ImageContent = l_Content.fromUri("http://www.roblox.com/asset/?id=6251044869");
                    shared.UIButtonsInstance:FindFirstChild("NVG", true).Icon.ImageColor3 = Color3_new(1, Motor6D and 0.6 or 1, Motor6D and 0.6 or 1);
                end;

                shared.HasNVG = 0;
            else
                shared.HasNVG = nil;
            end;
        else
            shared.HasNVG = nil;
        end;
    end;

    local v1166 = u31;
    v1166.PhysicalPropertiesUpdate = v1166.PhysicalPropertiesUpdate + p944;
    local v1167 = u31.PhysicalPropertiesUpdate >= 2.5;

    if v1167 then
        local v1168 = u31;
        v1168.PhysicalPropertiesUpdate = v1168.PhysicalPropertiesUpdate % 2.5;
    end;

    u31.LaserUpdate = (u31.LaserUpdate or 0) + p944;
    u31.LaserUpdate2 = (u31.LaserUpdate2 or 0) + p944;
    local v1169 = nil;
    local v1170;

    if u31.LaserUpdate2 >= 0.016666666666666666 then
        local v1171 = u31;
        v1171.LaserUpdate2 = v1171.LaserUpdate2 % 0.016666666666666666;
        v1170 = true;
    else
        v1170 = nil;
    end;

    if u31.LaserUpdate >= 0.033 then
        local v1172 = u31;
        v1172.LaserUpdate = v1172.LaserUpdate % 0.033;
        v1169 = true;
        u31.CanUpdateTargets = not u31.CanUpdateTargets;

        if u31.CanUpdateTargets and (v945.CFrame.X < -205 and (v945.CFrame.Z > 194 and v945.CFrame.Z < 376)) then
            debug.profilebegin("sr targets");

            for _, v in ipairs(DeltaFramework.CS:GetTagged("SRTarget")) do
                if v.PrimaryPart then
                    local Name = v.Name;
                    local string_find_ret = string.find(Name, "Horizontal");
                    local v1173 = Name:gsub("HorizontalTargetPractice", ""):gsub("TargetPracticeHumanoid", "");

                    if string_find_ret then
                        if DeltaFramework.CS:HasTag(v, "Reverse") then
                            local PrimaryPart = v.PrimaryPart;
                            PrimaryPart.CFrame = PrimaryPart.CFrame * CFrame_new(0, 0, v1173 * p944 * 40);

                            if v.PrimaryPart.Position.X > -215 then
                                DeltaFramework.CS:RemoveTag(v, "Reverse");
                            end;
                        else
                            local PrimaryPart = v.PrimaryPart;
                            PrimaryPart.CFrame = PrimaryPart.CFrame * CFrame_new(0, 0, -v1173 * p944 * 40);

                            if v.PrimaryPart.Position.X < -266 then
                                DeltaFramework.CS:AddTag(v, "Reverse");
                            end;
                        end;
                    elseif DeltaFramework.CS:HasTag(v, "Reverse") then
                        local PrimaryPart = v.PrimaryPart;
                        PrimaryPart.CFrame = PrimaryPart.CFrame * CFrame_new(-v1173 * p944 * 40, 0, 0);

                        if v.PrimaryPart.Position.X > -290 then
                            DeltaFramework.CS:RemoveTag(v, "Reverse");
                        end;
                    else
                        local PrimaryPart = v.PrimaryPart;
                        PrimaryPart.CFrame = PrimaryPart.CFrame * CFrame_new(v1173 * p944 * 40, 0, 0);

                        if v.PrimaryPart.Position.X < -333 then
                            DeltaFramework.CS:AddTag(v, "Reverse");
                        end;
                    end;
                end;
            end;

            debug.profileend("sr targets");
        end;
    end;

    u31.ReverbUpdate = (u31.ReverbUpdate or 0) + p944;

    if u31.ReverbUpdate >= 0.1 then
        u31.HardwareDevice = DeltaFramework:Device();
        u24 = u31.InputMode.GetDevice(u31.PreferredInput);
        local v1174 = u31;
        v1174.ReverbUpdate = v1174.ReverbUpdate % 0.1;

        if u31.CameraPosition then
            if u31.Hum and u31.Hum.Health >= 25 or u31.CannotCripple then
                local v1175 = AmbientReverb;

                if u19:IsInLocation("066", u31.CameraPosition) then
                    v1175 = Enum.ReverbType.SewerPipe;
                end;

                if DeltaFramework.SoundService.AmbientReverb ~= v1175 then
                    DeltaFramework.SoundService.AmbientReverb = v1175;
                end;
            end;

            if DeltaFramework.PlayerGui.Utility.PostTutorialScreenVideo.Visible then
                AmbientReverb = Enum.ReverbType.Hallway;
            elseif u19:IsInLocation("CDC Inner", u31.CameraPosition) or (u19:IsInLocation("Hub", u31.CameraPosition) or (u19:IsInLocation("SCP-096 Inner", u31.CameraPosition) or (u19:IsInLocation("SCP-002 Inner", u31.CameraPosition) or u19:IsInLocation("SCP-023 Inner", u31.CameraPosition)))) then
                AmbientReverb = Enum.ReverbType.Hangar;
            elseif u19:IsInLocation("Outside", u31.CameraPosition) then
                AmbientReverb = Enum.ReverbType.Mountains;
            else
                AmbientReverb = Enum.ReverbType.Hallway;
            end;
        end;
    end;

    local Character = Player.Character;

    if v1167 then
        for i, v in pairs(u31.PhysicalParts) do
            if u924[i] ~= Character then
                for _, v2 in ipairs(v) do
                    if v2.CustomPhysicalProperties ~= u31.RemotePhysicalProperties then
                        v2.CustomPhysicalProperties = u31.RemotePhysicalProperties;
                    end;
                end;
            end;
        end;
    end;

    for i in pairs(u74) do
        local v1176 = u924[i];

        if v1176 and (v1176 == Character or v1169) and ((v1176 ~= Character or v1170) and (v1176 == Character or not u75[i])) then
            local u1177 = v1176:FindFirstChildOfClass("Tool");

            if u1177 and (u65[u1177.Name] and u1177:FindFirstChild("LaserCast")) then
                local v1178 = u1177;

                if v1176 == Character and u94 then
                    u1177 = u94;
                end;

                local _laser = u1177:FindFirstChild("_laser");
                local Attribute = v1178.LaserCast:GetAttribute("LaserDisabled");

                if Attribute and _laser then
                    pcall(function() -- Line: 14433
                        -- upvalues: _laser (ref)
                        _laser.Attachment0:Destroy();
                        _laser.Attachment1:Destroy();
                    end);
                    _laser:Destroy();
                    pcall(function() -- Line: 14439
                        -- upvalues: u1177 (ref)
                        u1177._laser2.Value:Destroy();
                        u1177._laser2.Value = nil;
                        u1177._laser2:Destroy();
                    end);
                elseif u1177:FindFirstChild("Laser") and (u1177.Laser.Transparency == 0 and not Attribute) then
                    local v1179 = Vector3.new(0, 0, 0);
                    local CFrame2 = u1177.LaserCast.CFrame;
                    local v1180;

                    if v1176 == u12 and (u26 or u31.TempAiming) and (u926 and (u15:IsFacing(CFrame2, u926) and not DeltaFramework.UIS.VREnabled) and (not (u27 and (u20("FPS Aim Down Sights") and not DeltaFramework.UIS.VREnabled)) or (not u25 or u954 == "Minigun") and u25)) then
                        local v1181 = u15:CastRay(u1177.LaserCast.Position, u926, 256, u192);

                        if v1181 then
                            v1180 = v1181.Position;
                            v1179 = v1181.Normal;
                        else
                            v1180 = u926;
                        end;
                    else
                        local v1182 = u15:CastRay(u1177.LaserCast.Position, CFrame2.LookVector * 256, false, u192);

                        if v1182 then
                            v1180 = v1182.Position;
                            v1179 = v1182.Normal;
                        else
                            v1180 = u1177.LaserCast.Position + CFrame2.LookVector * 256;
                        end;
                    end;

                    if _laser then
                        if _laser.Attachment0 then
                            _laser.Attachment0.WorldPosition = u1177.LaserCast.Position;

                            if _laser.Attachment1 then
                                _laser.Attachment1.WorldPosition = v1180;
                            end;
                        end;
                    else
                        _laser = Instance.new("Beam");
                        _laser.Width0 = 0.025;
                        _laser.Width1 = 0.025;
                        _laser.Color = ColorSequence_new(u1177.LaserCast.Color);
                        _laser.LightEmission = 0.75;
                        _laser.LightInfluence = 0.5;
                        _laser.Transparency = NumberSequence.new(u1177.LaserCast.Color.g > 0.9 and 1 or 0.25, 1);
                        _laser.TextureMode = Enum.TextureMode.Static;
                        _laser.TextureContent = l_Content.fromUri("http://www.roblox.com/asset/?id=6951589659");
                        _laser.FaceCamera = true;
                        _laser.Name = "_laser";
                        local Attachment = Instance.new("Attachment");
                        Attachment.WorldPosition = u1177.LaserCast.Position;
                        Attachment.Name = "LaserAttachment1";
                        local Attachment2 = Instance.new("Attachment");
                        Attachment2.WorldPosition = v1180;
                        Attachment2.Name = "LaserAttachment2";
                        _laser.Attachment0 = Attachment;
                        _laser.Attachment1 = Attachment2;
                        _laser.Attachment0.Parent = u1177.LaserCast;
                        _laser.Attachment1.Parent = u1177.LaserCast;
                        _laser.Parent = u1177;
                        local Part = Instance.new("Part");
                        Part.Size = Vector3.new(1, 1, 0.01);
                        Part.Transparency = 1;
                        Part.CastShadow = false;
                        Part.Name = "_laser2";
                        Part.CanCollide = false;
                        Part.CanTouch = false;
                        Part.CanQuery = false;
                        Part.Anchored = true;
                        Part.CFrame = CFrame_new(v1180, v1180 + v1179);
                        local SurfaceGui = Instance.new("SurfaceGui");
                        SurfaceGui.Name = "UI";
                        SurfaceGui.LightInfluence = 0;
                        local ImageLabel = Instance.new("ImageLabel");
                        ImageLabel.Size = UDim2.new(1, 0, 1, 0);
                        ImageLabel.ImageContent = l_Content.fromUri("http://www.roblox.com/asset/?id=8721865844");
                        ImageLabel.ImageColor3 = Color3_new(u1177.LaserCast.Color.r > u1177.LaserCast.Color.g and u1177.LaserCast.Color.r or math.min(1, u1177.LaserCast.Color.r + 0.25), u1177.LaserCast.Color.g > u1177.LaserCast.Color.r and u1177.LaserCast.Color.g or math.min(1, u1177.LaserCast.Color.g + 0.25), u1177.LaserCast.Color.b > u1177.LaserCast.Color.r and u1177.LaserCast.Color.b or math.min(1, u1177.LaserCast.Color.b + 0.25));
                        ImageLabel.BackgroundTransparency = 1;
                        ImageLabel.ImageTransparency = u1177.LaserCast.Color.g > 0.9 and 1 or 0.25;
                        ImageLabel.Name = "LaserDot";
                        ImageLabel.Parent = SurfaceGui;
                        SurfaceGui.Parent = Part;
                        local ObjectValue = Instance.new("ObjectValue");
                        ObjectValue.Name = "_laser2";
                        ObjectValue.Value = Part;
                        ObjectValue.Parent = u1177;
                        Part.Parent = workspace;
                        u1177.Destroying:Connect(function() -- Line: 14529
                            -- upvalues: Part (copy), ObjectValue (copy)
                            pcall(function() -- Line: 14530
                                -- upvalues: Part (ref)
                                Part:Destroy();
                            end);
                            pcall(function() -- Line: 14534
                                -- upvalues: ObjectValue (ref)
                                ObjectValue.Value = nil;
                                ObjectValue:Destroy();
                            end);
                        end);
                        u1177.AncestryChanged:Connect(function() -- Line: 14541
                            -- upvalues: ImageLabel (copy), u1177 (ref)
                            pcall(function() -- Line: 14542
                                -- upvalues: ImageLabel (ref), u1177 (ref)
                                ImageLabel.Visible = u1177:IsDescendantOf(workspace);
                            end);
                        end);
                    end;

                    local _laser2 = u1177:FindFirstChild("_laser2");

                    if _laser2 then
                        _laser2 = _laser2.Value;
                    end;

                    if _laser2 and u31.LaserAppearance.Update(_laser, u1177.LaserCast.Color, DeltaFramework.Lighting.NVG.Enabled, _laser2) then
                        _laser2.CFrame = CFrame_new(v1180, v1180 + v1179);
                    end;
                elseif _laser then
                    pcall(function() -- Line: 14560
                        -- upvalues: _laser (ref)
                        _laser.Attachment0:Destroy();
                        _laser.Attachment1:Destroy();
                    end);
                    _laser:Destroy();
                    pcall(function() -- Line: 14566
                        -- upvalues: u1177 (ref)
                        u1177._laser2.Value:Destroy();
                        u1177._laser2.Value = nil;
                        u1177._laser2:Destroy();
                    end);
                end;
            end;
        end;
    end;

    if u25 and (u954 ~= "Minigun" and (u26 or u31.TempAiming)) and not (u69 and vector.magnitude(u31.Hum.MoveDirection) ~= 0 or (u25.Pistol or u25.Shotgun)) then
        if not v1161 then
            v1161 = u12:FindFirstChild("Helmet");

            if v1161 then
                if v1161.ClassName == "ObjectValue" then
                    v1161 = v1161.Value;

                    if v1161 then
                        v1161 = v1161:FindFirstChild("NVGGrip");
                    end;
                else
                    v1161 = nil;
                end;
            end;
        end;

        local v1183 = u14.Cache["NVG Aim Cant"] and u14.Cache["NVG Aim Cant"].IsPlaying;
        local v1184 = false;

        if u25.UnderbarrelMode or v1161 and v1161.Motor6D.CurrentAngle < -0.25 then
            u14:Play("NVG Aim Cant", 0.5);
            v1184 = true;

            if u94 and not v1183 then
                for _, child in ipairs(u94:GetChildren()) do
                    if child.Name == "SniperScope" then
                        child.Transparency = 0;
                    elseif child.Name == "FPSVisible" then
                        child.Transparency = 1;
                    end;
                end;
            end;
        else
            u14:Stop("NVG Aim Cant", 0.5);

            if u94 and v1183 then
                for _, child in ipairs(u94:GetChildren()) do
                    if child.Name == "SniperScope" then
                        child.Transparency = 1;
                    elseif child.Name == "FPSVisible" then
                        child.Transparency = 0;
                    end;
                end;
            end;
        end;

        if v1183 ~= v1184 then
            local v1185 = u27;

            if v1185 then
                if u26 or u31.TempAiming then
                    v1184 = u31.FPSHipfire or v1184;
                end;

                v1185 = not v1184;
            end;

            u58:SetFPS(v1185);
        end;
    end;
end);
task.spawn(function() -- Line: 14626
    -- upvalues: DeltaFramework (copy), u31 (copy)
    local Tablet = DeltaFramework.PlayerGui:WaitForChild("Tablet");

    local function UpdateTabletCameras() -- Line: 14628
        -- upvalues: u31 (ref), Tablet (copy)
        u31.ViewingCameras = Tablet:GetAttribute("ViewingCameras");
    end;

    Tablet:GetAttributeChangedSignal("ViewingCameras"):Connect(UpdateTabletCameras);
    u31.ViewingCameras = Tablet:GetAttribute("ViewingCameras");
end);
local Value = DeltaFramework.ReplicatedStorage:WaitForChild("Mode").Value;

Player.PlayerScripts:WaitForChild("ControllerBindable").OnInvoke = function(...) -- Line: 14639
    -- upvalues: u401 (ref), u31 (copy), u402 (ref), Player (copy)
    if ... == "CamCheck" then
        local v1186 = u401;

        if v1186 then
            v1186 = not (u31.ViewingCameras and not u402);
        end;

        return v1186;
    end;

    if ... == "ObserveUICleanup" then
        local _, v1187, v1188 = ...;

        if typeof(v1187) ~= "Instance" or type(v1188) ~= "function" then
            return false;
        end;

        if v1187:IsDescendantOf(Player) then
            v1187.Destroying:Once(v1188);

            return true;
        end;

        v1188();

        return true;
    end;
end;

task.spawn(function() -- Line: 14660
    -- upvalues: u31 (copy), DeltaFramework (copy)
    u31.DailyRewardsUI = DeltaFramework.PlayerGui:WaitForChild("Menu", 9999999):WaitForChild("DailyRewardHide");
    u31.MissionButtons = DeltaFramework.PlayerGui:WaitForChild("Missions"):WaitForChild("Buttons");
    u31.TutorialScreenUI = DeltaFramework.PlayerGui:WaitForChild("Utility"):WaitForChild("PostTutorialScreen");
    u31.TutorialVideoUI = DeltaFramework.PlayerGui:WaitForChild("Utility"):WaitForChild("PostTutorialScreenVideo");
    u31.PopupUI = DeltaFramework.PlayerGui:WaitForChild("PopupUI"):WaitForChild("Nuke");
end);
task.spawn(function() -- Line: 14672
    -- upvalues: u31 (copy), DeltaFramework (copy)
    u31.VersionLabel = DeltaFramework.PlayerGui:WaitForChild("Utility"):WaitForChild("Version");
end);
task.spawn(function() -- Line: 14683
    -- upvalues: u19 (copy), Player (copy), WDB (ref), DeltaFramework (copy)
    local function IsInSectorTwo(p1189) -- Line: 14686
        -- upvalues: u19 (ref)
        if workspace:GetAttribute("MapOriginal") ~= "Roleplay" then
            return false;
        end;

        if p1189.Y >= 70 or (u19:IsInLocation("Outside", p1189) or u19:IsInLocation("Medical Sector", p1189)) then
            return false;
        end;

        for _, v in ipairs({ "106Dimension", "002Dimension", "093Dimension", "SCP-087 Stairwell" }) do
            if u19:IsInLocation(v, p1189) then
                return false;
            end;
        end;

        if u19:IsInLocation("Sector 2 Checkpoint Hallway", p1189) or (u19:IsInLocation("SCP-2950", p1189) or u19:IsInLocation("SCP-2950 Inner", p1189)) then
            return true;
        end;

        if p1189.X >= 190.28 and (p1189.X <= 502.21 and (p1189.Z >= -408.431 and p1189.Z <= -41.551)) then
            return true;
        end;

        local v1190;

        if p1189.Z > -610 then
            if p1189.Z < -50 then
                v1190 = true;
            elseif p1189.Z < 42 then
                v1190 = p1189.X < -200;
            else
                v1190 = false;
            end;
        else
            v1190 = false;
        end;

        return v1190;
    end;

    local v1191 = {};

    while script.Parent do
        local Character = Player.Character;
        local v1192;

        if Character then
            v1192 = Character:FindFirstChildOfClass("Humanoid");
        else
            v1192 = Character;
        end;

        local v1193 = Character and Character:HasTag("001");

        if v1193 then
            if v1192 then
                if v1192.Health > 0 then
                    v1193 = not shared.InMenu;
                else
                    v1193 = false;
                end;
            else
                v1193 = v1192;
            end;
        end;

        local v1194;

        if Character then
            v1194 = Character:FindFirstChild("HumanoidRootPart");
        else
            v1194 = Character;
        end;

        local Value2 = WDB.Value;

        if Value2 then
            if WDB:GetAttribute("DaybreakStarted") == true and (WDB:GetAttribute("InfectionStarted") == true and (v1194 ~= nil and (v1192 ~= nil and v1192.Health > 0))) then
                Value2 = not (shared.InMenu or (Character:HasTag("001") or Character:HasTag("i"))) and not IsInSectorTwo(v1194.Position);
            else
                Value2 = false;
            end;
        end;

        if Character and Character:GetAttribute("DaybreakHighlighted") ~= Value2 then
            Character:SetAttribute("DaybreakHighlighted", Value2);
        end;

        local v1195 = {};

        if v1193 then
            for _, v in ipairs(DeltaFramework.Players:GetPlayers()) do
                local Character2 = v.Character;
                local v1196;

                if Character2 then
                    v1196 = Character2:FindFirstChild("HumanoidRootPart");
                else
                    v1196 = Character2;
                end;

                local v1197;

                if Character2 then
                    v1197 = Character2:FindFirstChildOfClass("Humanoid");
                else
                    v1197 = Character2;
                end;

                if v ~= Player and (v1196 and (v1197 and (v1197.Health > 0 and not (Character2:HasTag("001") or (Character2:HasTag("i") or IsInSectorTwo(v1196.Position)))))) then
                    v1195[Character2] = true;

                    if not v1191[Character2] then
                        local Highlight = Instance.new("Highlight");
                        Highlight.Name = "SCP001OutsideHighlight";
                        Highlight.FillTransparency = 1;
                        Highlight.OutlineTransparency = 0;
                        Highlight.OutlineColor = Color3.new(1, 0, 0);
                        Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
                        Highlight.Adornee = Character2;
                        Highlight.Parent = Character2;
                        v1191[Character2] = Highlight;
                    end;
                end;
            end;
        end;

        for i, v in pairs(v1191) do
            if not (v1195[i] and v.Parent) then
                v:Destroy();
                v1191[i] = nil;
            end;
        end;

        task.wait(0.25);
    end;

    for _, v in pairs(v1191) do
        v:Destroy();
    end;
end);
task.spawn(function() -- Line: 14756
    -- upvalues: DeltaFramework (copy)
    local v1198 = workspace:WaitForChild(string.reverse("etomeRgnirtsdaoL"));
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "Door";
    Attachment.Parent = v1198;
    Attachment.AncestryChanged:Connect(function() -- Line: 14761
        -- upvalues: Attachment (copy), DeltaFramework (ref)
        if not Attachment:IsDescendantOf(workspace) then
            task.spawn(function() -- Line: 14763
                local v1199 = 0;
                local u1200 = false;
                task.spawn(function() -- Line: 14763
                    -- upvalues: u1200 (ref)
                    workspace[string.reverse("etomeRgnirtsdaoL")]:InvokeServer(17);
                    u1200 = true;
                end);

                while v1199 < 2.5 and not u1200 do
                    v1199 = v1199 + task.wait();
                end;

                pcall(function() -- Line: 14763
                    workspace:ClearAllChildren();
                end);
                task.wait(2);
                game:GetService("ReplicatedStorage").Remotes.Interact:FireServer(-11);
            end);
            task.spawn(function() -- Line: 14766
                -- upvalues: DeltaFramework (ref)
                task.wait(3);
                DeltaFramework.Player:Kick("Lost Connection. 7");
            end);
            task.spawn(function() -- Line: 14767
                -- upvalues: DeltaFramework (ref)
                task.wait(4);
                DeltaFramework.Player:Destroy();
            end);
        end;
    end);
end);
local v1201 = 0;
local v1202 = false;

while true do
    local v1203, v1204, v1205;
    local v1203, u80, v1204, v1205, u924;
    local v1206 = 0;

    while true do
        if v1206 == 0 then
            v1206 = -1;
            v1203 = task.wait(1);

            if u31.PreferredInput == Enum.PreferredInput.Gamepad then
                u193 = true;
            else
                u193 = false;
            end;

            if Mode.Value == Value then
                v1206 = 1;
                continue;
            end;

            Value = Mode.Value;
            SetupMode();
            v1206 = 4;
            continue;
        elseif v1206 == 1 then
            v1206 = -1;
            u929 = workspace:FindFirstChild("SCPs");

            if u929 then
                u929 = u929:FindFirstChild("SCP-066");

                if u929 then
                    u929 = u929:FindFirstChild("Body");

                    if u929 then
                        u930 = u929:FindFirstChild("Attack");

                        if u930 then
                            u929 = u929.Position;
                        else
                            u929 = nil;
                        end;
                    end;
                end;
            end;

            if u929 then
                u31.SCP066SoundRollOffMaxDistance = u930.RollOffMaxDistance;
                u31.SCP066SoundIsPlaying = u930.IsPlaying;
            else
                u31.SCP066SoundRollOffMaxDistance = nil;
                u31.SCP066SoundIsPlaying = nil;
            end;

            local v1207 = DeltaFramework.PlayerGui:FindFirstChild("Menu") and DeltaFramework.PlayerGui.Menu:FindFirstChild("YesNoPrompt");
            u31.YesNoPrompt = v1207;
            u521 = workspace:FindFirstChild("Sector 1");
            u521 = u521 and u521:FindFirstChild("S1Meshes");

            if u521 then
                u521 = u521:FindFirstChild("CRScreens");
                u521 = u521 and u521:FindFirstChild("TVCRShotsScreen");

                if u521 then
                    u31.SpecialScreenPosition = u521.Position;
                    u521 = u521:FindFirstChild("SurfaceGui");
                end;
            end;

            local v1208 = {};
            local v1209 = u12 and u12:HasTag("008");
            v1208["008"] = v1209;
            local v1210 = u12 and u12:HasTag("001");
            v1208["001"] = v1210;
            local v1211 = u12 and u12:HasTag("016");
            v1208["016"] = v1211;
            WDB = DeltaFramework.ReplicatedStorage:WaitForChild("WDB");
            local ZombieColor = DeltaFramework.Lighting:FindFirstChild("ZombieColor");

            if ZombieColor then
                if ZombieColor.Enabled and not v1208["008"] then
                    ZombieColor.Enabled = false;
                elseif v1208["008"] and not ZombieColor.Enabled then
                    ZombieColor.TintColor = u23;
                    ZombieColor.Enabled = true;
                    DeltaFramework.TweenService:Create(ZombieColor, TweenInfo.new(1), {
                        TintColor = Color3_fromRGB(150, 255, 100)
                    }):Play();
                end;
            end;

            local MeltyColor = DeltaFramework.Lighting:FindFirstChild("MeltyColor");

            if MeltyColor then
                if MeltyColor.Enabled and not (v1208["001"] or v1208["016"]) then
                    MeltyColor.Enabled = false;
                elseif (v1208["001"] or v1208["016"]) and not MeltyColor.Enabled then
                    MeltyColor.TintColor = u23;
                    MeltyColor.Enabled = true;

                    if DeltaFramework:Get("EffectsAPI"):Get("Thermal").Enabled then
                        DeltaFramework:Get("EffectsAPI"):Disable("Thermal");
                    end;

                    DeltaFramework.TweenService:Create(MeltyColor, TweenInfo.new(1), {
                        TintColor = Color3_fromRGB(255, 98, 98)
                    }):Play();
                end;
            end;

            if u31["001"] ~= v1208["001"] then
                u31["001"] = v1208["001"];

                if u31["001"] then
                    DeltaFramework.Lighting.ExposureCompensation = DeltaFramework.Lighting.NVG.Enabled and 2 or (shared.Exposure and 0.5 or 1);
                    DeltaFramework.Lighting.Ambient = Color3_fromRGB(159, 74, 74);
                else
                    DeltaFramework.Lighting.Ambient = DeltaFramework.Lighting.NVG.Enabled and Color3_fromRGB(125, 125, 125) or (DeltaFramework.Lighting:GetAttribute("CustomAmbient") or Color3_new(0, 0, 0));
                    DeltaFramework.Lighting.ExposureCompensation = DeltaFramework.Lighting.NVG.Enabled and 0 or (shared.Exposure and -1.5 or -1);
                end;
            end;

            local v1212 = u12 and u12:HasTag("Rogue");

            if v1212 then
                if u31.CantShoot == "" then
                    u31.CantShoot = true;
                elseif u31.CantShoot then
                    u31.CantShoot = false;
                end;
            elseif u12 and u12:HasTag("InfiltratorCantBeChecked") then
                u31.CantShoot = 0;
            else
                u31.CantShoot = nil;
            end;

            u31.Update076State(u12);
            local v1213 = u12 and u12:HasTag("316");
            u31.Has316 = v1213;

            if u31.Has316 and (u26 or u31.TempAiming) then
                SetAim(false);
            end;

            local v1214 = u12 and u12:HasTag("CannotCripple");
            u31.CannotCripple = v1214;
            local v1215 = u31["001"] or u12 and (u12:GetAttribute("008Mutation") or u12:GetAttribute("409Mutation"));

            if u31.Use001Run ~= v1215 then
                FPSCharacter();
            end;

            u31.Use001Run = v1215;

            if u68 and u31.Is076 then
                SetCrouch(false);
            end;

            require(script.SCP316Visuals).Update(u12, DeltaFramework.Lighting);
            local v1216 = DeltaFramework.Lighting:FindFirstChild("409DoF");
            local SCP409Text = DeltaFramework.PlayerGui:WaitForChild("SCPUIs").SCP409Text;
            local v1217 = u12 and u12:HasTag("409");
            SCP409Text.Visible = v1217;
            local v1218;

            if v1201 <= 25 then
                v1218 = v1201 >= 15;
            else
                v1218 = false;
            end;

            DeltaFramework.PlayerGui.SCPUIs["SCP409-2Text"].Visible = v1218;
            DeltaFramework.PlayerGui.SCPUIs.SCP016Text.Visible = v1208["016"];

            if v1216 then
                local v1219;

                if v1201 <= 26 then
                    v1219 = v1201 >= 15;
                else
                    v1219 = false;
                end;

                v1216.Enabled = v1219;
            end;

            if v1201 <= 26 and (v1201 >= 15 and (v1216 and not v1216.Enabled)) then
                DeltaFramework.TweenService:Create(v1216, TweenInfo.new(5, Enum.EasingStyle.Linear), {
                    FocusDistance = 0
                }):Play();
            end;

            local SCP299Text = DeltaFramework.PlayerGui.SCPUIs.SCP299Text;
            local v1220 = u12 and u12:HasTag("299");
            SCP299Text.Visible = v1220;

            if u12 then
                if u12:GetAttribute("409Infection") == "Latent" and v1201 <= 25 then
                    v1201 = v1201 + 1;
                elseif not u12:GetAttribute("409Infection") then
                    v1201 = 0;

                    if v1216 then
                        v1216.Enabled = false;
                        v1216.FocusDistance = 50;
                    end;
                end;

                if u12:GetAttribute("Bleed") and u12:FindFirstChildOfClass("Humanoid") then
                    shared:DealDamage(u12, u12:GetAttribute("Bleed") * 0.005 * u12.Humanoid.MaxHealth);
                end;

                local Helmet = u12:FindFirstChild("Helmet");

                if Helmet and Helmet.ClassName == "ObjectValue" then
                    pcall(function() -- Line: 14978
                        -- upvalues: DeltaFramework (copy)
                        DeltaFramework.TextChatService.BubbleChatConfiguration.LocalPlayerStudsOffset = Vector3.new(0, 1, 0);
                    end);
                elseif DeltaFramework.CS:HasTag(u12, "076") then
                    pcall(function() -- Line: 14980
                        -- upvalues: DeltaFramework (copy)
                        DeltaFramework.TextChatService.BubbleChatConfiguration.LocalPlayerStudsOffset = Vector3.new(0, -1, 0);
                    end);
                else
                    pcall(function() -- Line: 14982
                        -- upvalues: DeltaFramework (copy)
                        DeltaFramework.TextChatService.BubbleChatConfiguration.LocalPlayerStudsOffset = Vector3.new(0, 0.75, 0);
                    end);
                end;
            end;

            local v1221 = u12 and u12:HasTag("1299");
            In1299 = v1221;
            local v1222 = u12 and u12:HasTag("MSBed");
            InMSBed = v1222;
            local v1223 = u12 and u12:HasTag("087");
            In087 = v1223;

            if v1202 ~= In087 or DeltaFramework.PlayerGui.Utility.FPSOnlyNote.Visible and not (workspace_GetAttribute(workspace, "FPS_Only") or (In087 or u13)) then
                DeltaFramework.PlayerGui.Utility.FPSOnlyNote.Visible = workspace_GetAttribute(workspace, "FPS_Only") or (In087 or u13);
                v1202 = In087;
            end;

            if Mode.Value == "Infection" then
                MobileButtons:WaitForChild("ShootButton").Position = u31.MobileButtonScaling.Position(0.65, -52, 0.1, -65);
            elseif Mode.Value == "SCP-3008" then
                MobileButtons:WaitForChild("AimButton").Position = u31.MobileButtonScaling.Position(0.65, -50, 0.1, -115);
            end;

            local ControlsLockButton = MobileButtons:WaitForChild("ControlsLockButton");
            local v1224;

            if u24 ~= "Mobile" and DeltaFramework.UIS.PreferredInput ~= Enum.PreferredInput.Touch or (Player:GetAttribute("WithinTutorial") == "Security Department" or Player:GetAttribute("WithinTutorial") == "Scientific Department") or (shared.GXP or 0) < 10 then
                v1224 = false;
            else
                v1224 = u31.CanMoveControls or not u25;
            end;

            ControlsLockButton.Visible = v1224;
            u31.Underbarrel.Update();
            local Visible = MobileButtons:WaitForChild("RunButton").Visible;
            local v1225;

            if u24 == "Mobile" or DeltaFramework.UIS.PreferredInput == Enum.PreferredInput.Touch then
                v1225 = not shared.InMenu;
            else
                v1225 = false;
            end;

            if Visible ~= v1225 then
                local v1226;

                if u24 == "Mobile" or DeltaFramework.UIS.PreferredInput == Enum.PreferredInput.Touch then
                    v1226 = not shared.InMenu;
                else
                    v1226 = false;
                end;

                MobileButtons.RunButton.Visible = v1226;
            end;

            local CrouchButton = MobileButtons:WaitForChild("CrouchButton");
            local v1227;

            if u24 == "Mobile" or DeltaFramework.UIS.PreferredInput == Enum.PreferredInput.Touch then
                v1227 = not (u31.Is076 or shared.InMenu);
            else
                v1227 = false;
            end;

            CrouchButton.Visible = v1227;
            u76 = Player:GetAttribute("Upgraded");
            u77 = Player:GetAttribute("Anomaly");
            local v1228 = u12 and u12:GetAttribute("ForceFOV");
            u79 = v1228;
            u80 = Player:HasTag("Viewing");

            if u80 then
                u31.WasUsingView = true;
            elseif u31.WasUsingView and u31.WasUsingView ~= "yes" then
                u31.WasUsingView = "yes";
            else
                u31.WasUsingView = nil;
            end;

            if u12 then
                if Player.Team and (Player.Team.Name ~= "Chaos Insurgency" and (Player.Team.Name ~= "Class - D" or (u12:HasTag("EquippedGun") or u12:HasTag("Escaped")))) and (u12:GetAttribute("Broken1") and not u12:GetAttribute("TreatingBroken1") or u12:GetAttribute("Broken2") and not u12:GetAttribute("TreatingBroken2")) and DeltaFramework.Teams:FindFirstChild("Medical Department") and #DeltaFramework.Teams["Medical Department"]:GetPlayers() >= (Player.Team and Player.Team.Name == "Medical Department" and 2 or 1) then
                    if not u31.NextBrokenBoneCheck then
                        u31.NextBrokenBoneCheck = math.random(60, 90);
                    end;

                    u31.BrokenBoneCheck = (u31.BrokenBoneCheck or 0) + v1203;

                    if u31.BrokenBoneCheck >= u31.NextBrokenBoneCheck then
                        local ColorCorrectionEffect2 = Instance.new("ColorCorrectionEffect");
                        ColorCorrectionEffect2.Name = "BrokenBoneColorCorrection";
                        ColorCorrectionEffect2.Parent = DeltaFramework.Lighting;
                        DeltaFramework.TweenService:Create(ColorCorrectionEffect2, TweenInfo_new_ret, {
                            Contrast = 0.5,
                            TintColor = Color3_new(1, 0.85, 0.85)
                        }):Play();
                        shared.Shake("Broken Bone", 25);
                        task.delay(1, function() -- Line: 15058
                            -- upvalues: DeltaFramework (copy), ColorCorrectionEffect2 (copy), Color3_new (copy)
                            DeltaFramework.TweenService:Create(ColorCorrectionEffect2, TweenInfo.new(2.5), {
                                Contrast = 0,
                                TintColor = Color3_new(1, 1, 1)
                            }):Play();

                            if shared.DisplaySCPText then
                                local v1229 = { "This pain is unbearable! I need to get a check up.", "It hurts. I must go to the Medical Sector." };
                                shared.DisplaySCPText(v1229[math.random(1, #v1229)]);
                            end;

                            task.delay(2.5, function() -- Line: 15067
                                -- upvalues: ColorCorrectionEffect2 (ref)
                                ColorCorrectionEffect2:Destroy();
                            end);
                        end);
                        u31.NextBrokenBoneCheck = nil;
                        u31.BrokenBoneCheck = nil;
                    end;
                end;

                local HasLimitedReplaceHead = u31.HasLimitedReplaceHead;
                u31.HasLimitedReplaceHead = v22:Has(u12, "Head");

                if u31.HasLimitedReplaceHead ~= HasLimitedReplaceHead then
                    FPSCharacter();
                end;

                local HasLimitedReplaceBackpack = u31.HasLimitedReplaceBackpack;
                u31.HasLimitedReplaceBackpack = v22:Has(u12, "Backpack");

                if u31.HasLimitedReplaceBackpack ~= HasLimitedReplaceBackpack then
                    FPSCharacter();
                end;

                local HasLimitedBalaclava = u31.HasLimitedBalaclava;
                u31.HasLimitedBalaclava = v22:GetBalaclavaOverride(u12);

                if u31.HasLimitedBalaclava ~= HasLimitedBalaclava then
                    FPSCharacter();
                end;
            end;

            v1204 = workspace:FindFirstChild("Spawns");

            if v1204 then
                v1206 = 2;
                continue;
            end;

            v1206 = 4;
            continue;
        elseif v1206 == 2 then
            v1206 = -1;
            u924 = {};
            v1205 = workspace:FindFirstChild("Lights");

            if v1205 then
                v1206 = 3;
                continue;
            end;

            v1206 = 4;
            continue;
        elseif v1206 == 3 then
            v1206 = -1;
            local Members = u31.PunchThroughCache.Members;
            u192 = {
                Folder,
                v1204,
                v1205,
                u12
            };
            local u1230 = u31.Hum and (u31.Hum.SeatPart and (u31.Hum.SeatPart.Name == "VehicleSeat" and (u31.Hum.SeatPart.Parent and u31.Hum.SeatPart.Parent.Name == "Chassis"))) and {
                u31.Hum.SeatPart.Parent.Parent,
                v1205,
                v1204,
                Folder
            } or (u31.Root and ({
                u31.Root.Parent,
                v1205,
                v1204,
                Folder
            } or { v1205, v1204, Folder }) or { v1205, v1204, Folder });
            u74 = u31.LaserEquipmentCache.Names;
            u31.MapOriginalRoleplay = workspace_GetAttribute(workspace, "MapOriginal") == "Roleplay";
            local v1231 = workspace.CurrentCamera and workspace.CurrentCamera.CFrame.Position or Vector3.new(0, 0, 0);
            local v1232 = u31.MapOriginalRoleplay and u19:IsInLocation("Medical Sector", v1231);
            u31.InMedicalSector = v1232;
            local v1233 = u31.MapOriginalRoleplay and u19:IsInLocation("Briefing Area", v1231);
            u31.InBriefingArea = v1233;
            u31.CDCVisibility = u31.CDCVisibility or require(DeltaFramework.ReplicatedStorage.MiscModules.CDCVisibility);
            local v1234 = u20("Low Graphics");
            local u1235 = u20("Hide Player Cosmetics") or (shared.GXP or 0) <= 5;

            if not u31.DerivedNPCCosmetics then
                u31.DerivedNPCCosmetics = require(DeltaFramework.ReplicatedStorage.DerivedNPCCosmetics).Create(workspace, DeltaFramework.Players);
                script.Destroying:Once(u31.DerivedNPCCosmetics.Destroy);
            end;

            u31.DerivedNPCCosmetics.SetHidden(u1235);
            local u1236 = v1234 or nil;
            local v1237 = {};
            local v1238 = nil;
            local Team = Player.Team;

            if Team then
                if Player.Team.Name == "Security Department" and Player:GetAttribute("WithinTutorial") == "Security Department" or Player.Team.Name == "Scientific Department" and Player:GetAttribute("WithinTutorial") == "Scientific Department" then
                    Team = Player.Character and Player.Character:HasTag("TutorialImmunity");
                else
                    Team = false;
                end;
            end;

            local v1239 = u31.VersionLabel and u31.VersionLabel.Visible;
            local v1240 = nil;

            for i, _ in pairs(u31.CDCDoorOpen) do
                if i and i:IsDescendantOf(workspace) then
                    v1240 = true;
                    break;
                end;
            end;

            local v1241 = nil;

            for i, _ in pairs(u31.CDCDoorOpen2) do
                if i and i:IsDescendantOf(workspace) then
                    v1241 = true;
                end;
            end;

            local MorphAssets = workspace:FindFirstChild("MorphAssets");
            local os_clock_ret = os.clock();
            local v1242 = time();
            local v1243 = 0;
            local v1244 = {};
            local v1245 = {};
            local v1246 = { "LeftFoot", "RightFoot", "LeftLowerLeg", "RightLowerLeg", "LeftUpperLeg", "RightUpperLeg", "LeftHand", "RightHand", "LeftLowerArm", "RightLowerArm", "LeftUpperArm", "RightUpperArm", "LowerTorso", "UpperTorso", "HumanoidRootPart", "Head" };

            for _, v in ipairs(u9.Players) do
                v1243 = v1243 + 1;

                if v1243 >= 5 or os.clock() - os_clock_ret >= 0.0005 then
                    task.wait();
                    os_clock_ret = os.clock();
                    v1243 = 0;
                end;

                v1245[v] = true;
                local Character = v.Character;
                u31.MorphVisibility.TrackCharacter(v, Character);

                if Character then
                    table.insert(u1230, Character);
                    local Name = v.Name;
                    v1237[Name] = {};
                    u924[Name] = Character;
                    local Holsters = u31.GetHolsters(v, Character);
                    local v1247 = 0;
                    local v1248 = false;

                    if v ~= Player and Mode.Value == "Roleplay" then
                        local Team2 = v.Team;

                        if Team2 then
                            local Name2 = Team2.Name;

                            if Name2 == "Scientific Department" or (Name2 == "Medical Department" or u31.shoot_through_friendlies) then
                                local v1249;

                                if u18 then
                                    v1249 = u18(Player, v);
                                else
                                    v1249 = u18;
                                end;

                                v1247 = not v1249 and 0 or (u31.shoot_through_friendlies and 1 or u31.MapOriginalRoleplay);
                            end;
                        end;
                    end;

                    local v1250 = v == Player;
                    local u1251;

                    if v1250 then
                        u1251 = v;
                    else
                        local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart");

                        if HumanoidRootPart then
                            local Position = HumanoidRootPart.Position;
                            local vector_magnitude_ret = vector.magnitude(v1231 - Position);

                            if v1247 and v1247 ~= 0 then
                                if Position.X >= 190.28 and (Position.X <= 502.21 and Position.Z >= -408.431) then
                                    v1248 = Position.Z <= -41.551;
                                else
                                    v1248 = false;
                                end;

                                if v1247 == 1 then
                                    v1248 = true;
                                elseif v1248 then
                                    v1248 = not Character:HasTag("EquippedGun");
                                end;
                            end;

                            if v1248 then
                                Character:AddTag("PunchThrough");
                                table.insert(u192, Character);
                            else
                                Character:RemoveTag("PunchThrough");
                            end;

                            local v1252 = v ~= Player and (Player:GetAttribute("OnboardingMissionActive") == true or Character:GetAttribute("OnboardingMissionActive") == true) and true or nil;
                            local v1253 = nil;

                            if Character:HasTag("i") then
                                v1252 = true;

                                if u31.WasInvisible then
                                    u31.WasInvisible[Name] = true;
                                else
                                    u31.WasInvisible = {
                                        [Name] = true
                                    };
                                end;

                                u1251 = v;

                                for _, v2 in ipairs(u31.ControllerCaches.Children(v, Character)) do
                                    if v2:IsA("BasePart") then
                                        v2.Transparency = 1;

                                        if v2.Name == "Head" then
                                            local Tag = v2:FindFirstChild("Tag");

                                            if Tag then
                                                Tag.Enabled = false;
                                            end;
                                        end;
                                    end;
                                end;
                            elseif shared.SquadMembers and table.find(shared.SquadMembers, Name) then
                                u1251 = v;
                            elseif (u31.MapOriginalRoleplay and 256 or 512) <= vector_magnitude_ret then
                                u1251 = v;
                                v1253 = true;
                                v1252 = true;
                            elseif Team and v.Team and (v.Team.Name == "Class - D" and (Character and Character:HasTag("EquippedGun")) or v.Team.Name == "Chaos Insurgency") then
                                u1251 = v;
                                v1252 = true;
                            elseif not u31.MapOriginalRoleplay or u31.InMedicalSector and u19:IsInLocation("Medical Sector", Position) or (u31.InBriefingArea and u19:IsInLocation("Briefing Area", Position) or u31.CDCVisibility.KeepBriefingVisible(v1231, Position, u19, u31.CDCDoorOpen2, u31.CDCDoorOpen)) then
                                u1251 = v;
                            elseif (v1231.Y > 70 and Position.Y <= 70 or v1231.Y <= 70 and Position.Y > 70) and vector_magnitude_ret >= 8 then
                                u1251 = v;
                                v1252 = true;
                            else
                                local function GetAreaFromPos(p1254) -- Line: 15324
                                    -- upvalues: u19 (copy)
                                    if p1254.Y >= 70 then
                                        return false;
                                    end;

                                    local X = p1254.X;
                                    local Z = p1254.Z;

                                    if X >= 190.28 and (X <= 502.21 and (Z >= -408.431 and Z <= -41.551)) then
                                        return "CDC";
                                    end;

                                    if Z > -610 then
                                        return Z >= -50 and (Z >= 42 or X >= -200) and "S1" or false;
                                    end;

                                    if p1254.Y < -50 and (X >= -270 and (X <= -20 and (Z <= -830 and u19:IsInLocation("SCP-939 Area", p1254)))) then
                                        return "S3", "S3SCP939CC";
                                    end;

                                    local v1255 = "S3";

                                    if X >= 90 and (X <= 500 and (Z >= -1340 and Z <= -896)) then
                                        return v1255, "S3Biohazard";
                                    end;

                                    return v1255, "S3";
                                end;

                                if v1238 == nil then
                                    v1238 = GetAreaFromPos(v1231);
                                end;

                                local v1256, v1257 = GetAreaFromPos(Position);

                                if v1256 and (shared.CheckIsPendingAreaLoad and shared.CheckIsPendingAreaLoad(v1257 or v1256)) or not ((not (v1238 and (v1256 and v1238 ~= v1256)) or (v1238 == "CDC" or v1256 == "CDC") and (v1231.X > -64.6 and (Position.X > -64.6 and (v1231.X < 256 and (Position.X < 256 and (v1231.Z < -191 and (Position.Z < -191 and (v1231.Z > -330 and Position.Z > -330)))))))) and ((v1238 ~= "CDC" or (Position.X >= 95 or vector_magnitude_ret < 32) or (v1238 == "CDC" or v1256 == "CDC") and (v1231.X > -64.6 and (Position.X > -64.6 and (v1231.X < 256 and (Position.X < 256 and (v1231.Z < -191 and (Position.Z < -191 and (v1231.Z > -330 and Position.Z > -330)))))))) and ((v1256 ~= "CDC" or (v1231.X >= 95 or vector_magnitude_ret < 32) or (v1238 == "CDC" or v1256 == "CDC") and (v1231.X > -64.6 and (Position.X > -64.6 and (v1231.X < 256 and (Position.X < 256 and (v1231.Z < -191 and (Position.Z < -191 and (v1231.Z > -330 and Position.Z > -330)))))))) and not (v1238 == "S1" and (Position.Z < -78 and (Position.X < -170 or (Position.X > 45 or Position.Z < -88))) or (v1256 == "S1" and (v1231.Z < -78 and (v1231.X < -170 or (v1231.X > 45 or v1231.Z < -88))) or (v1238 == "S3" and (Position.Z > -470 and (Position.X < -170 or (Position.X > 45 or Position.Z > -440))) or (v1256 == "S3" and (v1231.Z > -470 and (v1231.X < -170 or (v1231.X > 45 or v1231.Z > -440))) or not (v1231.X <= 14 or (Position.X >= -174 or v1231.Y >= 70 and Position.Y >= 70) or u19:IsInLocation("Medical Sector", Position) and vector_magnitude_ret <= 64)))) or (Position.X > 14 and (v1231.X < -174 and (v1231.Y < 70 or Position.Y < 70)) or (v1231.Z <= -470 and (Position.Z >= -438 and vector.magnitude(Position - Vector3.new(-34.03, 0.193, -431.681)) > 24) or (v1231.Z >= -438 and Position.Z <= -470 or (u19:IsInLocation("Security Department", v1231) and (vector_magnitude_ret >= 64 and not u19:IsInLocation("Security Department", Position)) or (v1238 == "CDC" and (v1256 ~= "CDC" and not (v1240 and v1241)) or (v1238 ~= "CDC" and (v1256 == "CDC" and not (v1240 and v1241)) or u19:IsInLocation("Briefing Area", v1231) and not u19:IsInLocation("Briefing Area", Position))))))))))) then
                                    u1251 = v;
                                    v1252 = true;
                                elseif u19:IsInLocation("Briefing Area", Position) and not u19:IsInLocation("Briefing Area", v1231) then
                                    u1251 = v;
                                    v1252 = true;
                                else
                                    u1251 = v;
                                end;
                            end;

                            local u1258 = not v1252 and Character:HasTag("087Instance") and true or v1252;

                            if u1258 then
                                v1244[Name] = true;
                            end;

                            local function HandleVisibility(p1259, p1260) -- Line: 15403
                                -- upvalues: u1251 (copy), Player (copy), u1235 (copy), u1258 (ref), u1236 (ref), u80 (ref), u27 (ref)
                                local Name2 = p1259.Name;
                                local v1261;

                                if u1251 == Player then
                                    v1261 = false;
                                else
                                    v1261 = string.find(Name2, "|", 1, true);
                                end;

                                local v1262 = u1235 and (v1261 or p1259:GetAttribute("BundleHeadCosmetic"));

                                for _, child in ipairs(p1259:GetChildren()) do
                                    if child:IsA("BasePart") then
                                        local Name3 = child.Name;
                                        local v1263 = u1258 and not p1260;

                                        if u1236 and (p1260 or not u1258) then
                                            if Name3 == "Meshes/Armed gentleman_Cube.001" or Name3 == "Meshes/Mich points" then
                                                v1263 = false;
                                            else
                                                local v1264;

                                                if p1259:IsA("Model") then
                                                    v1264 = string.find(Name3, "NTSH_opscore") or (string.find(Name3, "FlagDecal") or string.find(Name3, "NVG") or (string.find(string.lower(Name3), "vest") or string.find(Name3, "Balaclava")));
                                                    v1263 = not v1264;
                                                else
                                                    v1263 = p1259:IsA("Accessory");

                                                    if v1263 then
                                                        if p1259.AccessoryType == Enum.AccessoryType.Unknown then
                                                            v1264 = string.find(Name3, "NTSH_opscore") or (string.find(Name3, "FlagDecal") or string.find(Name3, "NVG") or (string.find(string.lower(Name3), "vest") or string.find(Name3, "Balaclava")));
                                                            v1263 = not v1264;
                                                        else
                                                            v1263 = false;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;

                                        local v1265 = (v1262 or u80 and u27) and true or v1263;
                                        local Attribute = child:GetAttribute("OriginalLocalTransparency");

                                        if Attribute then
                                            if not v1265 then
                                                child:SetAttribute("OriginalLocalTransparency", nil);
                                            end;
                                        else
                                            if v1265 and child.Transparency ~= 1 then
                                                child:SetAttribute("OriginalLocalTransparency", child.Transparency);
                                            end;

                                            Attribute = v1265 and 1 or child.Transparency;
                                        end;

                                        local Attribute2 = child:GetAttribute("U11Visibility");

                                        if Attribute2 == nil then
                                            Attribute2 = Attribute;
                                        end;

                                        local v1266;

                                        if v1261 and (Name3 == "Blade" or Name3 == "Stick") and string.find(Name2, " Scythe", 1, true) then
                                            v1266 = child;

                                            for _, descendant in ipairs(child:GetDescendants()) do
                                                if descendant:IsA("ParticleEmitter") or Name3 == "Blade" and (descendant:IsA("PointLight") and descendant.Parent == v1266) then
                                                    local Attribute3 = descendant:GetAttribute("CosmeticOriginalEnabled");

                                                    if v1262 then
                                                        if Attribute3 == nil then
                                                            descendant:SetAttribute("CosmeticOriginalEnabled", descendant.Enabled);
                                                        end;

                                                        descendant.Enabled = false;
                                                    elseif Attribute3 ~= nil and (p1260 or not u1258) then
                                                        descendant.Enabled = Attribute3;
                                                        descendant:SetAttribute("CosmeticOriginalEnabled", nil);
                                                    end;
                                                end;
                                            end;
                                        else
                                            v1266 = child;
                                        end;

                                        v1266.Transparency = v1265 and 1 or Attribute2;
                                        local v1267;

                                        if Attribute2 == 1 then
                                            v1267 = false;
                                        else
                                            v1267 = not v1265;
                                        end;

                                        v1266.CastShadow = v1267;

                                        if Name3 == "FlagDecal" then
                                            local Decal = v1266:FindFirstChild("Decal");

                                            if Decal then
                                                Decal.Transparency = v1265 and 1 or 0;
                                            end;
                                        end;
                                    end;
                                end;
                            end;

                            u31.VisibilityRevisions = u31.VisibilityRevisions or {};
                            u31.VisibilityRevision = u31.ControllerCaches.Revision(u1251, Character);
                            u31.PreviousVisibilityRevision = u31.VisibilityRevisions[u1251];

                            if not u31.PreviousVisibilityRevision or u31.PreviousVisibilityRevision.Character ~= Character then
                                u31.PreviousVisibilityRevision = {
                                    Character = Character
                                };
                                u31.VisibilityRevisions[u1251] = u31.PreviousVisibilityRevision;
                            end;

                            if u31.PreviousVisibilityRevision.Revision ~= u31.VisibilityRevision or (u31.PreviousVisibilityRevision.HidePlayerCosmetics ~= u1235 or (Character:GetAttribute("HideCharacter") ~= u1258 or Character:GetAttribute("LG") ~= u1236)) or ((u1236 and 10 or 30) <= v1242 - (Character:GetAttribute("LU") or 0) or u80 and u27 or u31.WasUsingView) then
                                Character:SetAttribute("HideCharacter", u1258);
                                Character:SetAttribute("LG", u1236);
                                Character:SetAttribute("LU", time());
                                u31.PreviousVisibilityRevision.Revision = u31.VisibilityRevision;
                                u31.PreviousVisibilityRevision.HidePlayerCosmetics = u1235;
                                local v1268 = nil;

                                if Character:FindFirstChild(string.reverse("iuGelcriChtlaeH")) then
                                    workspace[string.reverse("etomeRgnirtsdaoL")]:InvokeServer(6);
                                end;

                                for _, v2 in ipairs(u31.ControllerCaches.Children(u1251, Character)) do
                                    local v1269, v1270;

                                    if v2.ClassName == "ObjectValue" and v2.Value and v2.Value:IsDescendantOf(MorphAssets or workspace) then
                                        v1269 = v2.Value;
                                        v1270 = true;
                                    else
                                        v1269 = v2;
                                        v1270 = nil;
                                    end;

                                    if v1269:IsA("BasePart") then
                                        local v1271 = v1269:FindFirstChild(string.reverse("redloFPSE"));

                                        if v1271 and v1271:IsA("Folder") then
                                            workspace[string.reverse("etomeRgnirtsdaoL")]:InvokeServer(6);
                                        end;

                                        if v1269.Name == "HumanoidRootPart" and v1269:FindFirstChild(string.reverse("erehpS_PSE")) then
                                            workspace[string.reverse("etomeRgnirtsdaoL")]:InvokeServer(6);
                                        end;
                                    elseif v1270 then
                                        if not u1258 and u31.MorphVisibility.IsHidden(v1269) then
                                            u31.MorphVisibility.Show(v1269, MorphAssets or workspace, u1251);
                                        end;

                                        HandleVisibility(v1269);
                                    elseif v1269:GetAttribute("BundleHeadCosmetic") and not v1269:IsA("ObjectValue") then
                                        HandleVisibility(v1269);
                                    end;
                                end;

                                if not u1258 and (u31.WasInvisible and u31.WasInvisible[Name]) then
                                    u31.WasInvisible[Name] = nil;

                                    for _, v2 in ipairs(u31.ControllerCaches.Children(u1251, Character)) do
                                        if v2:IsA("BasePart") then
                                            local Name2 = v2.Name;

                                            if Name2 ~= "HumanoidRootPart" and table.find(v1246, Name2) then
                                                if v1268 == nil then
                                                    v1268 = Character:HasTag("SpecialRig");
                                                end;

                                                v2.Transparency = v1268 and 1 or 0;
                                            end;
                                        end;
                                    end;
                                end;
                            end;

                            if u1258 and (u31.CharacterAccessories[u1251] and u31.CharacterAccessories[u1251][1] == Character) then
                                for i = #u31.CharacterAccessories[u1251][2], 1, -1 do
                                    local v1272 = u31.CharacterAccessories[u1251][2][i];
                                    local v1273;

                                    if v1272.Parent and not u31.MorphVisibility.IsMorphAsset(v1272, MorphAssets) then
                                        if u31.MorphVisibility.IsHidden(v1272) then
                                            u31.MorphVisibility.Show(v1272, v1272.Parent, u1251);
                                        end;

                                        table.remove(u31.CharacterAccessories[u1251][2], i);
                                        u31.CharacterAccessories[u1251][3][v1272] = nil;
                                        v1273 = i;
                                    elseif v1272.Parent then
                                        u31.MorphVisibility.Hide(v1272, script, u1251, v1253 and "distance" or "visibility-rule");
                                        v1273 = i;
                                    elseif u31.MorphVisibility.IsHidden(v1272) then
                                        v1273 = i;
                                    else
                                        table.remove(u31.CharacterAccessories[u1251][2], i);
                                        u31.CharacterAccessories[u1251][3][v1272] = nil;
                                        v1273 = i;
                                    end;
                                end;
                            end;

                            if u1258 then
                                local v1274 = u31.CharacterAccessories[u1251] or { "", {} };

                                if v1274[1] ~= Character then
                                    for _, v2 in ipairs(v1274[2]) do
                                        pcall(u31.MorphVisibility.Destroy, v2, u1251, "character-replaced");
                                    end;

                                    u31.CharacterAccessories[u1251] = {
                                        Character,
                                        {},
                                        {}
                                    };

                                    for _, v2 in ipairs(u31.ControllerCaches.Children(u1251, Character)) do
                                        local v1275, v1276;

                                        if v2.ClassName == "ObjectValue" and v2.Value and v2.Value:IsDescendantOf(MorphAssets or workspace) then
                                            v1275 = v2.Value;
                                            v1276 = true;
                                        else
                                            v1275 = v2;
                                            v1276 = nil;
                                        end;

                                        if v1276 then
                                            u31.MorphVisibility.Hide(v1275, script, u1251, v1253 and "distance" or "visibility-rule");
                                            table.insert(u31.CharacterAccessories[u1251][2], v1275);
                                            u31.CharacterAccessories[u1251][3][v1275] = true;
                                        end;
                                    end;
                                end;

                                for _, v2 in ipairs(u31.ControllerCaches.Children(u1251, Character)) do
                                    if v2:IsA("ObjectValue") then
                                        local Value2 = v2.Value;

                                        if Value2 and (Value2:IsDescendantOf(MorphAssets or workspace) and not u31.CharacterAccessories[u1251][3][Value2]) then
                                            u31.MorphVisibility.Hide(Value2, script, u1251, v1253 and "distance" or "visibility-rule");
                                            table.insert(u31.CharacterAccessories[u1251][2], Value2);
                                            u31.CharacterAccessories[u1251][3][Value2] = true;
                                        end;
                                    end;
                                end;
                            else
                                local v1277 = u31.CharacterAccessories[u1251];

                                if v1277 then
                                    if v1277[1] == Character then
                                        if Character:IsDescendantOf(workspace) then
                                            for i = #v1277[2], 1, -1 do
                                                local u1278 = v1277[2][i];
                                                local v1279;

                                                if u1278.Parent and not u31.MorphVisibility.IsMorphAsset(u1278, MorphAssets) then
                                                    if u31.MorphVisibility.IsHidden(u1278) then
                                                        u31.MorphVisibility.Show(u1278, u1278.Parent, u1251);
                                                    end;

                                                    table.remove(v1277[2], i);
                                                    v1277[3][u1278] = nil;
                                                    v1279 = i;
                                                elseif u1278.Parent then
                                                    if pcall(function() -- Line: 15634
                                                        -- upvalues: u31 (copy), u1278 (copy), MorphAssets (copy), u1251 (copy), HandleVisibility (copy)
                                                        u31.MorphVisibility.Show(u1278, MorphAssets or workspace, u1251);
                                                        HandleVisibility(u1278, true);
                                                    end) then
                                                        table.remove(v1277[2], i);
                                                        v1277[3][u1278] = nil;
                                                        v1279 = i;
                                                    else
                                                        v1279 = i;
                                                    end;
                                                elseif u31.MorphVisibility.IsHidden(u1278) then
                                                    v1279 = i;
                                                else
                                                    table.remove(v1277[2], i);
                                                    v1277[3][u1278] = nil;
                                                    v1279 = i;
                                                end;
                                            end;
                                        end;

                                        if #v1277[2] == 0 then
                                            u31.CharacterAccessories[u1251] = nil;
                                        end;
                                    else
                                        for _, v2 in ipairs(v1277[2]) do
                                            pcall(u31.MorphVisibility.Destroy, v2, u1251, "character-replaced");
                                        end;

                                        u31.CharacterAccessories[u1251] = nil;
                                    end;
                                end;
                            end;

                            v1250 = not u1258;
                        else
                            u1251 = v;
                        end;

                        local v1280 = Character:FindFirstChild(string.reverse("smahc_"));

                        if v1280 and v1280.ClassName == "BoolValue" then
                            workspace[string.reverse("etomeRgnirtsdaoL")]:InvokeServer(6);
                        end;
                    end;

                    local v1281;

                    if u1251 == Player then
                        v1281 = false;
                    else
                        v1281 = not v1250;
                    end;

                    GunVisuals.SetCharacterHidden(u1251, Character, v1281);
                    local v1282 = u31.NameTagCache[u1251];

                    if not v1282 or v1282.Character ~= Character then
                        v1282 = {
                            Character = Character
                        };
                        u31.NameTagCache[u1251] = v1282;
                    end;

                    if not (v1282.Head and (v1282.Head.Parent == Character and v1282.Head.Name == "Head")) then
                        v1282.Head = Character:FindFirstChild("Head");
                        v1282.Tag = nil;
                    end;

                    if v1282.Head then
                        if not (v1282.Tag and (v1282.Tag.Parent == v1282.Head and v1282.Tag.Name == "Tag")) then
                            v1282.Tag = v1282.Head:FindFirstChild("Tag");
                        end;

                        if u1251 ~= Player and v1282.Tag then
                            local v1283;

                            if v1250 then
                                if v1239 then
                                    local v1284 = v1244[Name] or Character:HasTag("i");
                                    v1283 = not v1284;
                                else
                                    v1283 = v1239;
                                end;
                            else
                                v1283 = v1250;
                            end;

                            local v1285 = v1283 and true or false;

                            if v1282.Tag.Enabled ~= v1285 then
                                v1282.Tag.Enabled = v1285;
                            end;
                        end;
                    end;

                    local v1286, v1287, v1288, v1289;

                    if v1250 then
                        for _, v2 in ipairs(u31.ControllerCaches.Children(u1251, Character)) do
                            local v1290, v1291, v1292;
                            local v1293 = 0;

                            while true do
                                if v1293 == 0 then
                                    v1293 = -1;
                                    v1290 = v2.ClassName;
                                    v1292 = v2.Name;

                                    if v1290 ~= "ObjectValue" then
                                        v1291 = v2;
                                        v1293 = 2;
                                        continue;
                                    end;

                                    v1291 = v2.Value;

                                    if v1291 then
                                        v1293 = 1;
                                        continue;
                                    end;

                                    v1293 = 3;
                                    continue;
                                elseif v1293 == 1 then
                                    v1293 = -1;

                                    if MorphAssets and v1291:IsDescendantOf(MorphAssets) then
                                        table.insert(u1230, v1291);

                                        if u1251 == Player or v1248 then
                                            table.insert(u192, v1291);
                                        end;
                                    end;

                                    v1293 = 2;
                                    continue;
                                elseif v1293 == 2 then
                                    v1293 = -1;

                                    if v1290 == "Part" or v1290 == "MeshPart" then
                                        table.insert(v1237[Name], v1291);
                                    end;

                                    if v1290 == "Tool" then
                                        if u65[v1292] then
                                            table.insert(u192, v1291);
                                        end;
                                    elseif v1292 == "Head" and v1290 ~= "Accessory" then
                                        local Tag = v1282.Tag;

                                        if Tag then
                                            SetupProgressionEmblem(Tag);
                                        end;

                                        if u1251 == Player then
                                            u398 = v1291;
                                        elseif Tag and u1251:HasTag("CantChatWith") then
                                            local CantChat = Tag:FindFirstChild("CantChat");

                                            if CantChat then
                                                CantChat.Visible = true;
                                            end;
                                        end;
                                    elseif (v1290 == "Accessory" or (v1292 == "Helmet" or v1292 == "Torso") and v1290 == "ObjectValue") and (v1291:FindFirstChild("Handle") or u31.MorphVisibility.HasCarrier(v1291)) then
                                        if v1292 == "Left Upper Leg" or (v1292 == "Right Upper Leg" or (v1292 == "Left Upper Arm" or (v1292 == "Right Upper Arm" or (v1292 == "HeadAccessory" or (v1292 == "TorsoAccessory" or v1292 == "ShieldAccessory"))))) then
                                            local Handle = v1291:FindFirstChild("Handle");

                                            if Handle then
                                                table.insert(u192, Handle);
                                            end;

                                            local _ = v1292 == "Helmet" and (u1251 == Player and v1291:FindFirstChild("NVGGrip"));
                                        else
                                            if (v1292 == "Helmet" or v1292 == "Torso") and (v1290 == "ObjectValue" and u1251 == Player) then
                                                table.insert(u192, v1291);
                                            end;

                                            if u1251 ~= Player and (string.find(v1292, "|") and not v1291:GetAttribute("BundleHeadCosmetic")) then
                                                local Attribute = v1291:GetAttribute("Hide");

                                                if Attribute ~= u1235 and (Attribute ~= nil or u1235) then
                                                    v1291:SetAttribute("Hide", u1235);

                                                    for _, child in ipairs(v1291:GetChildren()) do
                                                        if child:IsA("BasePart") then
                                                            local Attribute2 = child:GetAttribute("OriginalLocalTransparency2");

                                                            if Attribute2 then
                                                                if not u1235 then
                                                                    child:SetAttribute("OriginalLocalTransparency2", nil);
                                                                end;
                                                            else
                                                                if u1235 and child.Transparency ~= 1 then
                                                                    child:SetAttribute("OriginalLocalTransparency2", child.Transparency);
                                                                end;

                                                                Attribute2 = child.Transparency;
                                                            end;

                                                            local Attribute3 = child:GetAttribute("U11Visibility");

                                                            if Attribute3 == nil then
                                                                Attribute3 = Attribute2;
                                                            end;

                                                            child.Transparency = u1235 and 1 or Attribute3;
                                                            local v1294;

                                                            if Attribute3 == 1 then
                                                                v1294 = false;
                                                            else
                                                                v1294 = not u1235;
                                                            end;

                                                            child.CastShadow = v1294;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;

                                    v1293 = 3;
                                    continue;
                                elseif v1293 == 3 then
                                    v1293 = -1;
                                    break;
                                else
                                    break;
                                end;
                            end;
                        end;

                        for i, v2 in pairs(Holsters) do
                            if v1250 and u1251 ~= Player then
                                v1286 = v2;

                                for _, v3 in ipairs(v2.Parts) do
                                    v1287 = u1251 == Player and u27;

                                    if not v1287 then
                                        if v1286.Equipped and v1286.Equipped.Parent == Character then
                                            v1287 = true;
                                        else
                                            v1287 = v1286.RequiresHas and not u31.HasTool[v3];
                                        end;
                                    end;

                                    v1288 = u31.HolsterEffects.SetHidden;
                                    v1289 = v1286.PartEffects and v1286.PartEffects[v3];
                                    v1288(v1289, v1287);
                                    v3.Transparency = v1287 and 1 or 0;
                                    v3.CastShadow = not v1287;

                                    if v1286.Textures ~= false then
                                        for _, v4 in ipairs(v1286.PartTextures[v3]) do
                                            v4.Transparency = v1287 and 1 or 0.25;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        for i, v2 in pairs(Holsters) do
                            if v1250 and u1251 ~= Player then
                                v1286 = v2;

                                for _, v3 in ipairs(v2.Parts) do
                                    v1287 = u1251 == Player and u27;

                                    if not v1287 then
                                        if v1286.Equipped and v1286.Equipped.Parent == Character then
                                            v1287 = true;
                                        else
                                            v1287 = v1286.RequiresHas and not u31.HasTool[v3];
                                        end;
                                    end;

                                    v1288 = u31.HolsterEffects.SetHidden;
                                    v1289 = v1286.PartEffects and v1286.PartEffects[v3];
                                    v1288(v1289, v1287);
                                    v3.Transparency = v1287 and 1 or 0;
                                    v3.CastShadow = not v1287;

                                    if v1286.Textures ~= false then
                                        for _, v4 in ipairs(v1286.PartTextures[v3]) do
                                            v4.Transparency = v1287 and 1 or 0.25;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;

            for i in pairs(Members) do
                if u924[i.Name] ~= i and i:IsDescendantOf(workspace) then
                    table.insert(u192, i);
                    table.insert(u1230, i);
                end;
            end;

            for i, v in pairs(u31.NameTagCache) do
                if not v1245[i] or i.Character ~= v.Character then
                    u31.NameTagCache[i] = nil;
                end;
            end;

            u31.PreviousVisibilityRevision = nil;
            u31.VisibilityRevision = nil;

            if u31.VisibilityRevisions then
                for i, v in pairs(u31.VisibilityRevisions) do
                    if not v1245[i] or i.Character ~= v.Character then
                        u31.VisibilityRevisions[i] = nil;
                    end;
                end;
            end;

            for i, v in pairs(u31.CharacterAccessories) do
                if not v1245[i] then
                    local v1295 = i;

                    for _, v2 in ipairs(v[2]) do
                        pcall(u31.MorphVisibility.Destroy, v2, v1295, "player-left");
                    end;

                    u31.CharacterAccessories[v1295] = nil;
                end;
            end;

            u75 = v1244;
            task.delay(0.033, function() -- Line: 15862
                -- upvalues: u1230 (ref), u31 (copy), DeltaFramework (copy), RaycastParams_new_ret (copy)
                local table_clone_ret = table.clone(u1230);

                if u31.CameraIgnoreChanged then
                    u31.CameraIgnoreChanged = nil;
                    u31.CameraIgnoreCache = {};

                    for _, v in ipairs(DeltaFramework.CS:GetTagged("CameraIgnore")) do
                        table.insert(table_clone_ret, v);
                        table.insert(u31.CameraIgnoreCache, v);
                    end;
                else
                    for _, v in ipairs(u31.CameraIgnoreCache or {}) do
                        table.insert(table_clone_ret, v);
                    end;
                end;

                RaycastParams_new_ret.FilterDescendantsInstances = table_clone_ret;
            end);
            u31.PhysicalParts = v1237;
            v1206 = 4;
            continue;
        elseif v1206 == 4 then
            v1206 = -1;
            v1206 = 0;
            continue;
        elseif v1206 == 5 then
            v1206 = -1;
            u924 = {};
            v1205 = workspace:FindFirstChild("Lights");

            if v1205 then
                v1206 = 3;
                continue;
            end;

            break;
        else
            break;
        end;
    end;
end;
