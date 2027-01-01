-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local UserInputService = game:GetService("UserInputService");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local Chairs = require(Shared.Chairs);
local Arranger = require(Shared.Arranger);
local Signal = require(Shared.Signal);
local Timing = require(Shared.Timing);
local SoloTurn = require(Shared.SoloTurn);
local SoloCast = require(Shared.SoloCast);
local EncoreCurtain = require(Shared.EncoreCurtain);

local function musicalBeat(p1, p2) -- Line: 61
    -- upvalues: Timing (copy)
    if Timing.MusicalBeat then
        return Timing.MusicalBeat(p1, p2);
    end;

    return p2;
end;

local Core = script.Parent.Parent.Core;
local State = require(Core.State);
local Settings = require(Core.Settings);
local Clock = require(Core.Clock);
local Input = require(script.Parent.Input);
local SpotWatch = require(script.Parent.SpotWatch);
local u3 = {
    Modes = { "Free", "Stage", "Front", "Audience", "Orbit", "Section", "Cinematic", "Musician", "Instrument", "Follow" },
    AudienceCycle = { "Stage", "Front", "Orbit", "Section", "Cinematic", "Follow", "Free" },
    Mode = "Stage",
    AudienceMode = "Stage",
    BandMode = "Musician",
    Forced = nil,
    Changed = Signal.new(),
    Gameplay = nil,
    Watching = false,
    WatchChanged = Signal.new()
};
local LocalPlayer = Players.LocalPlayer;
local u4 = false;
local u5 = 70;
local u6 = false;
local u7 = nil;
local u8 = nil;
local u9 = nil;
local u10 = -1;
local u11 = nil;

local function args(p12, ...) -- Line: 96
    -- upvalues: u3 (copy)
    if p12 == u3 then
        return ...;
    end;

    return p12, ...;
end;

local function positionOf(p13) -- Line: 104
    if not p13 then
        return nil;
    end;

    if p13:IsA("BasePart") then
        return p13.Position;
    end;

    if p13:IsA("Attachment") then
        return p13.WorldPosition;
    end;

    if p13:IsA("Model") then
        return p13:GetPivot().Position;
    end;

    return nil;
end;

local function flatLookOf(p14) -- Line: 118
    local v15 = nil;

    if p14:IsA("BasePart") then
        v15 = p14.CFrame;
    elseif p14:IsA("Attachment") then
        v15 = p14.WorldCFrame;
    elseif p14:IsA("Model") then
        v15 = p14:GetPivot();
    end;

    if v15 then
        v15 = v15.LookVector * Vector3.new(1, 0, 1);
    end;

    if v15 and v15.Magnitude > 0.1 then
        return v15.Unit;
    end;

    return nil;
end;

local u16 = nil;
SpotWatch.Changed:Connect(function() -- Line: 135
    -- upvalues: u16 (ref)
    u16 = nil;
end);

local function geometry() -- Line: 138
    -- upvalues: u16 (ref), Chairs (copy), flatLookOf (copy)
    if u16 and (u16.Valid and os.clock() - u16.At < 5) then
        return u16;
    end;

    local JazzClub = workspace:FindFirstChild("JazzClub");
    local v17;

    if JazzClub then
        v17 = JazzClub:FindFirstChild("Stage");
    else
        v17 = JazzClub;
    end;

    local v18;

    if v17 then
        v18 = v17:FindFirstChild("Markers");
    else
        v18 = v17;
    end;

    local v19 = {};
    local v20 = Vector3.new(0, 0, 0);
    local v21 = 0;
    local v22 = {};
    local v23 = {};
    local v24 = {};

    for _, v in Chairs.List do
        local v25;

        if v18 then
            v25 = v18:FindFirstChild(v.Id);
        else
            v25 = v18;
        end;

        local v26;

        if v25 then
            if v25:IsA("BasePart") then
                v26 = v25.Position;
            elseif v25:IsA("Attachment") then
                v26 = v25.WorldPosition;
            elseif v25:IsA("Model") then
                v26 = v25:GetPivot().Position;
            else
                v26 = nil;
            end;
        else
            v26 = nil;
        end;

        if v26 then
            v22[v.Id] = v26;
            v23[v.Id] = flatLookOf(v25);
            v24[v.Id] = tonumber(v25:GetAttribute("SeatHeight"));
            v19[v.Id] = v25:GetAttribute("Spot") == "Piano";
            v20 = v20 + v26;
            v21 = v21 + 1;
        end;
    end;

    local v27 = v21 <= 0 and Vector3.new(0, 5, 0) or v20 / v21;
    local v28 = Vector3.new(0, 0, 1);

    if v23.ALTO_LEAD then
        v28 = v23.ALTO_LEAD;
    else
        local v29 = JazzClub and JazzClub:FindFirstChild("Spawns");

        if v29 then
            local Floor = JazzClub.Spawns:FindFirstChild("Floor");

            if Floor then
                if Floor:IsA("BasePart") then
                    v29 = Floor.Position;
                elseif Floor:IsA("Attachment") then
                    v29 = Floor.WorldPosition;
                elseif Floor:IsA("Model") then
                    v29 = Floor:GetPivot().Position;
                else
                    v29 = nil;
                end;
            else
                v29 = nil;
            end;
        end;

        if v29 then
            local v30 = (v29 - v27) * Vector3.new(1, 0, 1);

            if v30.Magnitude > 1 then
                v28 = v30.Unit;
            end;
        end;
    end;

    local Unit = v28:Cross(Vector3.new(0, 1, 0)).Unit;
    local v31 = {};
    local v32 = {};
    local v33;

    if v17 then
        v33 = v17:FindFirstChild("Cameras");
    else
        v33 = v17;
    end;

    if v33 then
        for _, child in v33:GetChildren() do
            if child:IsA("BasePart") then
                local Attribute = child:GetAttribute("Target");

                if typeof(Attribute) ~= "Vector3" then
                    Attribute = child.Position + child.CFrame.LookVector * 10;
                end;

                v31[child.Name] = CFrame.lookAt(child.Position, Attribute);
                v32[child.Name] = Attribute;
            end;
        end;
    end;

    u16 = {
        Valid = v21 > 0,
        At = os.clock(),
        Pos = v22,
        Look = v23,
        Seat = v24,
        Center = v27,
        Front = v28,
        Right = Unit,
        Cams = v31,
        CamTargets = v32,
        Stage = v17,
        Piano = v19
    };

    return u16;
end;

local function mark(p34, p35, p36, p37, p38, p39) -- Line: 195
    local v40 = p34.Cams[p35];

    if not v40 then
        return nil;
    end;

    if p39 and v40.Position.Y < p39 then
        local Position = v40.Position;
        v40 = CFrame.lookAt(Vector3.new(Position.X, p39, Position.Z), p34.CamTargets[p35] or Position + v40.LookVector * 10);
    end;

    if p37 then
        return v40;
    end;

    return v40 * CFrame.new(math.sin(p36 * 0.21) * (p38 or 1.2), math.sin(p36 * 0.17) * 0.3, 0);
end;

local u41 = {
    Saxophones = "Saxes",
    Trombones = "Brass",
    Trumpets = "Brass",
    Rhythm = "Rhythm"
};

local function sectionCenter(p42, p43) -- Line: 214
    -- upvalues: Chairs (copy)
    local v44 = Vector3.new(0, 0, 0);
    local v45 = 0;

    for _, v in Chairs.List do
        if v.Section == p43 and p42.Pos[v.Id] then
            v44 = v44 + p42.Pos[v.Id];
            v45 = v45 + 1;
        end;
    end;

    if v45 > 0 then
        return v44 / v45;
    end;

    return p42.Center;
end;

local function reducedMotion() -- Line: 226
    -- upvalues: Settings (copy)
    if Settings.Get().ReducedMotion == true then
        return true;
    end;

    local success, result = pcall(function() -- Line: 230
        return game:GetService("GuiService").ReducedMotionEnabled;
    end);

    if success then
        success = result == true;
    end;

    return success;
end;

local function liveInfo() -- Line: 237
    -- upvalues: u3 (copy), Clock (copy), Arranger (copy), SoloCast (copy), Timing (copy)
    local Gameplay = u3.Gameplay;

    if Gameplay then
        Gameplay = Gameplay.Live;
    end;

    if not Gameplay then
        return nil;
    end;

    local v46 = (Clock.ServerNow() - Gameplay.Session.StartTime) / Gameplay.Plan.SecPerBeat;
    local v47 = Arranger.SectionAt(Gameplay.Plan, v46);
    local v48 = nil;
    local v49 = nil;

    if v47 and (v47.Slot and Gameplay.Session.Assignments) then
        local v50 = Gameplay.Session.Assignments[v47.Slot];

        if not SoloCast.IsSealed(v50) then
            local Chair = v50.Chair;

            if v50.Partner or v47.Kind == "Solo" and (Gameplay.Plan.Slots[v47.Slot] and Gameplay.Plan.Slots[v47.Slot].Kind == "Trade") then
                v48 = v50.Partner or "DRUMS";
                v49 = v48 ~= v50.Chair and { v50.Chair, v48 } or v49;
                local Plan = Gameplay.Plan;
                local v51;

                if Timing.MusicalBeat then
                    v51 = Timing.MusicalBeat(Plan, v46);
                else
                    v51 = v46;
                end;

                local Plan2 = Gameplay.Plan;
                local StartBeat = v47.StartBeat;

                if Timing.MusicalBeat then
                    StartBeat = Timing.MusicalBeat(Plan2, StartBeat);
                end;

                if math.floor((v51 - StartBeat) / (4 * Gameplay.Plan.Meter)) % 2 ~= 1 then
                    v48 = Chair;
                end;
            else
                v48 = Chair;
            end;
        end;
    end;

    local v52;

    if Timing.BarAt then
        v52 = Timing.BarAt(Gameplay.Plan, v46);
    else
        v52 = math.floor(v46 / Gameplay.Plan.Meter);
    end;

    return {
        Live = Gameplay,
        Beat = v46,
        Bar = v52,
        Section = v47,
        Soloist = v48,
        Duet = v49
    };
end;

local function showOn() -- Line: 270
    -- upvalues: State (copy), EncoreCurtain (copy), Clock (copy)
    local v53 = State.Phase();

    if v53 == "Prepare" or (v53 == "Performing" or v53 == "Applause") then
        return true;
    end;

    if v53 ~= "EncoreIntro" and v53 ~= "EncoreOutro" then
        return false;
    end;

    local Encore = State.Current.Encore;
    local v54;

    if type(Encore) == "table" then
        v54 = EncoreCurtain.Closed(Clock.ServerNow(), (tonumber(Encore.FadeAt)));
    else
        v54 = false;
    end;

    return v54 == (v53 == "EncoreIntro");
end;

local function watchingShow() -- Line: 284
    -- upvalues: State (copy), showOn (copy), u3 (copy)
    if State.MyChair() ~= nil or not showOn() then
        return false;
    end;

    local Gameplay = u3.Gameplay;

    return not (Gameplay and Gameplay.Local and Gameplay.Local.Kind == "Practice");
end;

local function wantControl() -- Line: 292
    -- upvalues: u3 (copy), showOn (copy), geometry (copy)
    if u3.Mode == "Free" or not showOn() then
        return false;
    end;

    local Gameplay = u3.Gameplay;

    if Gameplay and (Gameplay.Local and Gameplay.Local.Kind == "Practice") then
        return false;
    end;

    return geometry().Valid;
end;

local function look(p55, p56) -- Line: 304
    return CFrame.lookAt(p55, p56);
end;

local function stageShot(p57, p58, p59) -- Line: 308
    -- upvalues: look (copy)
    local Wide = p57.Cams.Wide;

    if Wide then
        if not p59 then
            Wide = Wide * CFrame.new(math.sin(p58 * 0.21) * 1.6, math.sin(p58 * 0.17) * 0.3, 0);
        end;
    else
        Wide = nil;
    end;

    if Wide then
        return Wide;
    end;

    local v60 = p59 and 0 or math.sin(p58 * 0.21) * 1.6;

    return look(p57.Center + p57.Front * 46 + Vector3.new(0, 15, 0) + p57.Right * v60, p57.Center + Vector3.new(0, 3, 0) - p57.Front * 2);
end;

local function frontShot(p61, p62, p63) -- Line: 318
    -- upvalues: look (copy)
    local Front = p61.Cams.Front;

    if Front then
        if not p63 then
            Front = Front * CFrame.new(math.sin(p62 * 0.21) * 1, math.sin(p62 * 0.17) * 0.3, 0);
        end;
    else
        Front = nil;
    end;

    if Front then
        return Front;
    end;

    local v64 = p63 and 0 or math.sin(p62 * 0.3) * 1.2;

    return look(p61.Center + p61.Front * 24 + Vector3.new(0, 4.5, 0) + p61.Right * v64, p61.Center + Vector3.new(0, 5, 0));
end;

local function orbitShot(p65, p66, p67) -- Line: 328
    -- upvalues: look (copy)
    local v68 = p67 and 0 or math.sin(p66 * 0.06) * 0.8377580409572782;
    local v69 = p65.Front * math.cos(v68) + p65.Right * math.sin(v68);

    return look(p65.Center + v69 * 38 + Vector3.new(0, 10, 0), p65.Center + Vector3.new(0, 4, 0));
end;

local function sectionShot(p70, p71, p72, p73) -- Line: 335
    -- upvalues: sectionCenter (copy), mark (copy), u41 (copy), look (copy)
    local v74 = sectionCenter(p70, p71);
    local v75;

    if p71 == "Trumpets" then
        v75 = false;
    else
        v75 = mark(p70, u41[p71] or "", p72, p73, 0.8, v74.Y + 6);
    end;

    if v75 then
        return v75;
    end;

    local v76 = p73 and 0 or math.sin(p72 * 0.25) * 1;

    return look(v74 + p70.Front * 20 + Vector3.new(0, 8.5, 0) + p70.Right * v76, v74 + Vector3.new(0, 4.2, 0));
end;

local function chairShot(p77, p78, p79, p80, p81) -- Line: 348
    -- upvalues: look (copy)
    local v82 = p77.Pos[p78] or p77.Center;
    local v83 = p80 and 0 or p79 % 12 / 12;

    if p81 == "Dolly" then
        return look(v82 + p77.Front * (16 - v83 * 6) + Vector3.new(0, 6.5, 0), v82 + Vector3.new(0, 4.4, 0));
    end;

    if p81 == "LowHero" then
        return look(v82 + p77.Front * 7 + p77.Right * 2.5 + Vector3.new(0, 6, 0), v82 + Vector3.new(0, 4.6, 0));
    end;

    return look(v82 + p77.Front * 10 + p77.Right * 2.5 + Vector3.new(0, 6.5, 0), v82 + Vector3.new(0, 4.4, 0));
end;

local function craneShot(p84, p85, p86) -- Line: 363
    -- upvalues: look (copy)
    local v87 = p86 and 0.5 or (math.sin(p85 * 0.12) + 1) / 2;

    return look(p84.Center + p84.Front * 30 + Vector3.new(0, v87 * 18 + 6, 0) + p84.Right * (v87 * 10 - 5), p84.Center + Vector3.new(0, 3, 0));
end;

local function overheadShot(p88) -- Line: 369
    -- upvalues: look (copy)
    return look(p88.Center + Vector3.new(0, 34, 0) + p88.Front * 6, p88.Center);
end;

local function balconyShot(p89) -- Line: 373
    -- upvalues: look (copy)
    if p89.Cams.Balcony then
        return p89.Cams.Balcony;
    end;

    return look(p89.Center + p89.Front * 62 + Vector3.new(0, 24, 0) + p89.Right * 14, p89.Center + Vector3.new(0, 4, 0));
end;

local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
pcall(function() -- Line: 385
    -- upvalues: RaycastParams_new_ret (copy)
    RaycastParams_new_ret.RespectCanCollide = true;
end);
local u90 = {};
local u91 = -10;

local function refreshRayFilter(p92) -- Line: 390
    -- upvalues: u90 (ref), Players (copy), RaycastParams_new_ret (copy)
    u90 = {};

    for _, v in Players:GetPlayers() do
        if v.Character then
            table.insert(u90, v.Character);
        end;
    end;

    for _, v in { "BandNpcs", "MusicStands", "Markers" } do
        local v93 = p92.Stage and p92.Stage:FindFirstChild(v);

        if v93 then
            table.insert(u90, v93);
        end;
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = u90;
end;

local function unclip(p94, p95, p96) -- Line: 406
    -- upvalues: u91 (ref), refreshRayFilter (copy), RaycastParams_new_ret (copy), u90 (ref)
    local os_clock_ret = os.clock();

    if os_clock_ret - u91 > 1 then
        u91 = os_clock_ret;
        refreshRayFilter(p94);
    end;

    local v97 = p96 - p95;

    if v97.Magnitude < 0.05 then
        return p96;
    end;

    for i = 1, 4 do
        local v98 = workspace:Raycast(p95, v97, RaycastParams_new_ret);

        if not v98 then
            return p96;
        end;

        local Instance2 = v98.Instance;

        if not Instance2:IsA("BasePart") or Instance2.Transparency < 0.9 then
            local math_max_ret = math.max(1.2, (v98.Position - p95).Magnitude - 0.4);

            return p95 + v97.Unit * math_max_ret;
        end;

        table.insert(u90, Instance2);
        RaycastParams_new_ret.FilterDescendantsInstances = u90;
        local _ = i;
    end;

    return p96;
end;

local u99 = {};
local u100 = 0;

local function nearBox(p101, p102, p103) -- Line: 439
    local v104 = p101.CFrame:PointToObjectSpace(p102);
    local v105 = p101.Size / 2;
    local math_clamp_ret = math.clamp(v104.X, -v105.X, v105.X);
    local math_clamp_ret2 = math.clamp(v104.Y, -v105.Y, v105.Y);
    local math_clamp_ret3 = math.clamp(v104.Z, -v105.Z, v105.Z);

    return (v104 - Vector3.new(math_clamp_ret, math_clamp_ret2, math_clamp_ret3)).Magnitude < p103;
end;

local function restorePart(p106) -- Line: 446
    -- upvalues: u99 (copy)
    u99[p106] = nil;

    if p106.Parent and math.abs(p106.LocalTransparencyModifier - 0.7) < 0.001 then
        p106.LocalTransparencyModifier = 0;
    end;
end;

local function unfadeAll() -- Line: 454
    -- upvalues: u99 (copy)
    for i in u99 do
        u99[i] = nil;

        if i.Parent and math.abs(i.LocalTransparencyModifier - 0.7) < 0.001 then
            i.LocalTransparencyModifier = 0;
        end;
    end;
end;

local function fadeNear(p107, p108) -- Line: 460
    -- upvalues: u100 (ref), Players (copy), LocalPlayer (copy), nearBox (copy), u99 (copy)
    local os_clock_ret = os.clock();

    if os_clock_ret - u100 < 0.2 then
        return;
    end;

    u100 = os_clock_ret;
    local v109 = {};

    for _, v in Players:GetPlayers() do
        if v ~= LocalPlayer and v.Character then
            table.insert(v109, v.Character);
        end;
    end;

    for _, v in { "BandNpcs", "MusicStands" } do
        local v110 = p107.Stage and p107.Stage:FindFirstChild(v);

        if v110 then
            for _, child in v110:GetChildren() do
                table.insert(v109, child);
            end;
        end;
    end;

    for _, child in workspace:GetChildren() do
        if child.Name == "JBS_StageSwap" then
            table.insert(v109, child);
        end;
    end;

    local v111 = {};

    for _, v in v109 do
        local v112;

        if v:IsA("Model") then
            v112 = v:GetPivot().Position;
        elseif v:IsA("BasePart") then
            v112 = v.Position;
        else
            v112 = nil;
        end;

        if v112 and (v112 - p108).Magnitude < 14 then
            local Descendants = v:GetDescendants();

            if v:IsA("BasePart") then
                table.insert(Descendants, v);
            end;

            for _, v2 in Descendants do
                if v2:IsA("BasePart") and nearBox(v2, p108, 3) then
                    local LocalTransparencyModifier = v2.LocalTransparencyModifier;

                    if LocalTransparencyModifier <= 0.701 then
                        if LocalTransparencyModifier < 0.699 then
                            v2.LocalTransparencyModifier = 0.7;
                        end;

                        u99[v2] = true;
                        v111[v2] = true;
                    end;
                end;
            end;
        end;
    end;

    for i in u99 do
        if not v111[i] then
            u99[i] = nil;

            if i.Parent and math.abs(i.LocalTransparencyModifier - 0.7) < 0.001 then
                i.LocalTransparencyModifier = 0;
            end;
        end;
    end;
end;

local function musicianShot(p113, p114, p115) -- Line: 515
    -- upvalues: State (copy), LocalPlayer (copy), unclip (copy), fadeNear (copy), look (copy)
    local v116 = State.MyChair();
    local v117;

    if v116 then
        v117 = p113.Pos[v116];
    else
        v117 = v116;
    end;

    if not v117 then
        return nil;
    end;

    local v118 = p113.Look[v116] or p113.Front;
    local v119;

    if v118:Dot(p113.Front) < 0.5 then
        v118 = (v118 + p113.Front * 0.6).Unit;

        if v118:Cross(Vector3.new(0, 1, 0)):Dot(p113.Front) > 0 then
            v119 = 2;
        else
            v119 = -2;
        end;
    else
        v119 = 2.6;
    end;

    local Unit = v118:Cross(Vector3.new(0, 1, 0)).Unit;
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("HumanoidRootPart");
    end;

    local v120;

    if Character then
        v120 = Character.Position;
    else
        v120 = v117 + Vector3.new(0, (p113.Seat[v116] or 0) + 3, 0);
    end;

    local v121 = v120 - v118 * 6 + Vector3.new(0, 4.2, 0) + Unit * v119;

    if not p115 and p114 then
        local math_sin_ret = math.sin(p114.Beat * 3.141592653589793);
        local v122 = math.abs(math_sin_ret) * 0.05;
        v121 = v121 + (Unit * (math_sin_ret * 0.12) + Vector3.new(0, v122, 0));
    end;

    local v123 = unclip(p113, v120 + Vector3.new(0, 1.6, 0), v121);
    fadeNear(p113, v123);

    return look(v123, v120 + v118 * 30 + Vector3.new(0, -2.6, 0));
end;

local u124 = {
    Chair = nil,
    Char = nil,
    Offset = nil
};

local function instrumentShot(p125, p126, p127) -- Line: 553
    -- upvalues: State (copy), LocalPlayer (copy), u124 (copy), unclip (copy), fadeNear (copy)
    local v128 = State.MyChair();
    local v129;

    if v128 then
        v129 = p125.Pos[v128];
    else
        v129 = v128;
    end;

    if not v129 then
        return nil, nil;
    end;

    local v130 = p125.Look[v128] or p125.Front;
    local Unit = v130:Cross(Vector3.new(0, 1, 0)).Unit;
    local Character = LocalPlayer.Character;
    local v131;

    if Character then
        v131 = Character:FindFirstChild("HumanoidRootPart");
    else
        v131 = Character;
    end;

    local v132;

    if Character then
        v132 = Character:FindFirstChild("Head");
    else
        v132 = Character;
    end;

    local v133;

    if v131 then
        v133 = v131.Position;
    else
        v133 = v129 + Vector3.new(0, (p125.Seat[v128] or 0) + 3, 0);
    end;

    local v134;

    if v132 then
        v134 = v132.Position;
    else
        v134 = v133 + Vector3.new(0, 1.5, 0);
    end;

    if p127 and (v131 and v132) then
        if u124.Chair ~= v128 or (u124.Char ~= Character or not u124.Offset) then
            local v135 = v132.Position - v131.Position;
            u124.Chair = v128;
            u124.Char = Character;
            u124.Offset = v135;
        end;

        v134 = v133 + u124.Offset;
    else
        u124.Offset = nil;
    end;

    local v136 = v133:Lerp(v134, 0.35) + v130 * 1.1;
    local v137 = Unit * 3.6 + v130 * 1.8 + Vector3.new(0, 1.3, 0);
    local v138 = v136 + v137 + v137.Unit * 0.5;

    if not p127 and p126 then
        v138 = v138 + v130 * (math.sin(p126.Beat * 3.141592653589793 * 0.5) * 0.15);
    end;

    local v139 = unclip(p125, v134, v138);
    fadeNear(p125, v139);

    return CFrame.lookAt(v139, v136), v136;
end;

local function twoShot(p140, p141, p142, p143) -- Line: 588
    local v144;

    if p141 then
        v144 = p140.Pos[p141[1]];
    else
        v144 = p141;
    end;

    if p141 then
        p141 = p140.Pos[p141[2]];
    end;

    if not (v144 and p141) then
        return nil, nil;
    end;

    local v145 = (v144 + p141) / 2;
    local Magnitude = ((v144 - p141) * Vector3.new(1, 0, 1)).Magnitude;
    local v146 = p143 and 0 or math.sin(p142 * 0.2) * 0.8;
    local math_max_ret = math.max(12, Magnitude * 0.9 + 8);
    local v147 = v145 + Vector3.new(0, 4.4, 0);
    local v148 = v145 + p140.Front * math_max_ret + Vector3.new(0, 6.5 + Magnitude * 0.08, 0) + p140.Right * v146;

    return CFrame.lookAt(v148, v147), v147, Magnitude;
end;

local u149 = { "Saxophones", "Trombones", "Trumpets", "Rhythm" };

local function chooseShot(p150, p151, p152) -- Line: 605
    -- upvalues: Chairs (copy), State (copy), u149 (copy)
    local Random_new_ret = Random.new(p152 * 7919 + 17);
    local v153 = {};
    local v154;

    if p150 then
        v154 = p150.Section;
    else
        v154 = p150;
    end;

    local v155;

    if p150 then
        v155 = p150.Soloist;
    else
        v155 = p150;
    end;

    if v155 then
        table.insert(v153, {
            Kind = "Chair",
            W = 5,
            Chair = v155
        });
        local v156 = {
            Kind = "Section",
            W = 1
        };
        v156.Section = Chairs.ById[v155] and Chairs.ById[v155].Section;
        table.insert(v153, v156);

        if p150.Duet then
            table.insert(v153, {
                Kind = "TwoShot",
                W = 4,
                Pair = p150.Duet
            });
        end;

        if p151 then
            table.insert(v153, {
                Kind = "Dolly",
                W = 3,
                Chair = v155
            });
            table.insert(v153, {
                Kind = "LowHero",
                W = 2,
                Chair = v155
            });
        end;
    else
        local v157 = State.Session();

        if v157 then
            v157 = v157.Spotlight;
        end;

        local v158 = v157 and (v157.Section and (p150 and (v157.StartBeat and (v157.EndBeat and (p150.Beat >= v157.StartBeat and (p150.Beat < v157.EndBeat and v157.Section)))))) or nil or (v154 and v154.Kind == "Shout" and "Trumpets" or (v154 and v154.Kind == "Intro" and "Rhythm" or u149[Random_new_ret:NextInteger(1, 4)]));
        table.insert(v153, {
            Kind = "Stage",
            W = 2
        });
        table.insert(v153, {
            Kind = "Section",
            W = 3,
            Section = v158
        });
        table.insert(v153, {
            Kind = "Front",
            W = 1
        });

        if p151 then
            table.insert(v153, {
                Kind = "Crane",
                W = 2
            });
            table.insert(v153, {
                Kind = "Overhead",
                W = 1
            });
            table.insert(v153, {
                Kind = "Balcony",
                W = 1
            });
        end;
    end;

    local v159 = 0;

    for _, v in v153 do
        v159 = v159 + v.W;
    end;

    local v160 = Random_new_ret:NextNumber() * v159;

    for _, v in v153 do
        v160 = v160 - v.W;

        if v160 <= 0 then
            return v;
        end;
    end;

    return v153[1];
end;

local function cinematic(p161, p162, p163, p164) -- Line: 653
    -- upvalues: Settings (copy), u9 (ref), u10 (ref), chooseShot (copy), chairShot (copy), sectionShot (copy), twoShot (copy), stageShot (copy), frontShot (copy), craneShot (copy), overheadShot (copy), balconyShot (copy)
    local v165 = Settings.Get();
    local v166;

    if p162 then
        v166 = p162.Soloist;
    else
        v166 = p162;
    end;

    local v167 = p162 and p162.Bar or math.floor(p163 / 2);

    if v165.CameraCuts == false then
        if p162 then
            p162 = p162.Duet;
        end;

        local v168;

        if p162 then
            v168 = p162[1] .. "+" .. p162[2];
        else
            v168 = v166;
        end;

        if not u9 or u9.Subject ~= v168 then
            u9 = p162 and {
                Kind = "TwoShot",
                Pair = p162
            } or (v166 and {
                Kind = "Chair",
                Chair = v166
            } or {
                Kind = "Stage"
            });
            u9.Subject = v168;
            u9.Soloist = v166;
            u9.Started = p163;
            u9.Cut = false;
        end;
    else
        local v169 = v165.ReducedFlashing == true;

        if not (u9 and (v167 == u10 or v167 % ((v166 or v169) and 4 or 2) ~= 0) and u9.Soloist == v166 or v167 == u10 and u9) then
            u9 = chooseShot(p162, true, v167);
            u9.Soloist = v166;
            u9.Started = p163;
            u9.Cut = not v169;
            u9.Glide = v169;
        end;
    end;

    u10 = v167;
    local Kind = u9.Kind;

    if Kind == "Chair" or (Kind == "Dolly" or Kind == "LowHero") then
        return chairShot(p161, u9.Chair, p163 - u9.Started, p164, Kind);
    end;

    if Kind == "Section" then
        return sectionShot(p161, u9.Section or "Saxophones", p163, p164);
    end;

    if Kind == "TwoShot" then
        return twoShot(p161, u9.Pair, p163, p164) or stageShot(p161, p163, p164);
    end;

    if Kind == "Front" then
        return frontShot(p161, p163, p164);
    end;

    if Kind == "Crane" then
        return craneShot(p161, p163 - u9.Started, p164);
    end;

    if Kind == "Overhead" then
        return overheadShot(p161);
    end;

    if Kind == "Balcony" then
        return balconyShot(p161);
    end;

    return stageShot(p161, p163, p164);
end;

local function mySection(p170) -- Line: 702
    -- upvalues: State (copy), Chairs (copy)
    local v171 = State.MyChair();

    if v171 and Chairs.ById[v171] then
        return Chairs.ById[v171].Section;
    end;

    if p170 and (p170.Soloist and Chairs.ById[p170.Soloist]) then
        return Chairs.ById[p170.Soloist].Section;
    end;

    local v172 = State.Session();

    if v172 and (v172.Show and v172.Show.Section) then
        return v172.Show.Section;
    end;

    return not (v172 and (v172.Spotlight and v172.Spotlight.Section)) and "Saxophones" or v172.Spotlight.Section;
end;

local u173 = nil;

function u3.Focus(...) -- Line: 723
    -- upvalues: args (copy), Chairs (copy), Settings (copy), u173 (ref), u9 (ref)
    local v174, v175 = args(...);

    if type(v174) ~= "string" or not Chairs.ById[v174] then
        return;
    end;

    if Settings.Get().CameraCuts == false then
        return;
    end;

    u173 = {
        Chair = v174,
        Until = os.clock() + (tonumber(v175) or 4),
        Started = os.clock()
    };
    u9 = nil;
end;

local function followTarget(p176) -- Line: 737
    -- upvalues: Settings (copy), Chairs (copy)
    local FollowChair = Settings.Get().FollowChair;

    if type(FollowChair) == "string" and (FollowChair ~= "Soloist" and Chairs.ById[FollowChair]) then
        return FollowChair, false;
    end;

    if p176 then
        p176 = p176.Soloist;
    end;

    return p176, true;
end;

local function followList(p177) -- Line: 746
    -- upvalues: geometry (copy), Chairs (copy)
    local v178 = geometry();
    local v179 = p177 and (p177.Live and p177.Live.Plan) and p177.Live.Plan.Parts;
    local v180 = {};

    for _, v in Chairs.List do
        if v178.Pos[v.Id] and (not v179 or v179[v.Id]) then
            table.insert(v180, v.Id);
        end;
    end;

    return v180;
end;

function u3.SetFollow(...) -- Line: 759
    -- upvalues: args (copy), Chairs (copy), Settings (copy)
    local v181 = args(...);

    if v181 ~= "Soloist" and (type(v181) ~= "string" or not Chairs.ById[v181]) then
        return false;
    end;

    Settings.Set({
        FollowChair = v181
    });

    return true;
end;

local function stepFollow(p182) -- Line: 770
    -- upvalues: u3 (copy), Settings (copy), followList (copy), liveInfo (copy)
    if u3.Mode ~= "Follow" then
        Settings.Set({
            Camera = "Follow"
        });
        u3.SetWatching(true);

        return;
    end;

    local v183 = followList((liveInfo()));

    if #v183 == 0 then
        return;
    end;

    table.insert(v183, 1, "Soloist");
    local v184 = table.find(v183, Settings.Get().FollowChair) or 1;
    Settings.Set({
        FollowChair = v183[(v184 - 1 + p182) % #v183 + 1]
    });
end;

local function cycleAudienceMode() -- Line: 787
    -- upvalues: u3 (copy), Settings (copy)
    if not u3.Watching then
        u3.SetWatching(true);

        return;
    end;

    local AudienceCycle = u3.AudienceCycle;
    local v185 = AudienceCycle[(table.find(AudienceCycle, u3.Mode) or 0) % #AudienceCycle + 1];

    if v185 == "Free" then
        u3.SetWatching(false);

        return;
    end;

    Settings.Set({
        Camera = v185
    });
end;

local u186 = nil;
local u187 = 0;
local success, result = pcall(function() -- Line: 812
    return UserSettings():GetService("UserGameSettings");
end);
local Detail = require(Core.Detail);

local function lowGraphics() -- Line: 818
    -- upvalues: Detail (copy), success (copy), result (copy)
    if Detail.Low() then
        return true;
    end;

    if not (success and result) then
        return false;
    end;

    local Value = result.SavedQualityLevel.Value;
    local v188;

    if Value > 0 then
        v188 = Value <= 3;
    else
        v188 = false;
    end;

    return v188;
end;

local function updateDof(p189, p190, p191, p192) -- Line: 829
    -- upvalues: Settings (copy), Detail (copy), success (copy), result (copy), u186 (ref), u187 (ref)
    local v193;

    if p191 == nil or Settings.Get().SoloDepthOfField == false then
        v193 = false;
    else
        local v194;

        if Settings.Get().ReducedMotion == true then
            v194 = true;
        else
            local v195;
            v194, v195 = pcall(function() -- Line: 230
                return game:GetService("GuiService").ReducedMotionEnabled;
            end);

            if v194 then
                v194 = v195 == true;
            end;
        end;

        v193 = not v194;

        if v193 then
            local v196;

            if Detail.Low() then
                v196 = true;
            elseif success and result then
                local Value = result.SavedQualityLevel.Value;

                if Value > 0 then
                    v196 = Value <= 3;
                else
                    v196 = false;
                end;
            else
                v196 = false;
            end;

            v193 = not v196;
        end;
    end;

    if not (v193 or u186) then
        return;
    end;

    if v193 and not u186 then
        u186 = Instance.new("DepthOfFieldEffect");
        u186.Name = "JBS_SoloDepthOfField";
        u186.NearIntensity = 0;
        u186.FarIntensity = 0;
        u186.Enabled = false;
    end;

    if u186.Parent ~= p190 then
        u186.Parent = p190;
    end;

    local v197;

    if Settings.Get().ReducedMotion == true then
        v197 = true;
    else
        local v198;
        v197, v198 = pcall(function() -- Line: 230
            return game:GetService("GuiService").ReducedMotionEnabled;
        end);

        if v197 then
            v197 = v198 == true;
        end;
    end;

    if v197 then
        u187 = 0;
    else
        u187 = u187 + ((v193 and 1 or 0) - u187) * (1 - math.exp(-p189 * 4));
    end;

    if v193 then
        u186.FocusDistance = math.clamp((p191 - p190.CFrame.Position).Magnitude, 1, 200);
        u186.InFocusRadius = math.clamp(p192 or 6, 3, 30);
    end;

    u186.FarIntensity = u187 * 0.6;
    u186.Enabled = u187 > 0.01;
end;

local function dofOff() -- Line: 860
    -- upvalues: u187 (ref), u186 (ref)
    u187 = 0;

    if u186 then
        u186.Enabled = false;
        u186.FarIntensity = 0;
    end;
end;

function u3.DepthOfField() -- Line: 868
    -- upvalues: u186 (ref)
    local v199;

    if u186 == nil then
        v199 = false;
    else
        v199 = u186.Enabled;
    end;

    return v199, u186 and u186.FocusDistance, u186 and u186.FarIntensity;
end;

local function validMode(p200) -- Line: 873
    -- upvalues: u3 (copy)
    local v201;

    if type(p200) == "string" then
        v201 = table.find(u3.Modes, p200) ~= nil;
    else
        v201 = false;
    end;

    return v201;
end;

local function refreshMode() -- Line: 877
    -- upvalues: State (copy), u11 (ref), u3 (copy), u99 (copy), u9 (ref), u7 (ref)
    local v202 = State.MyChair() ~= nil;

    if v202 ~= u11 then
        u11 = v202;
        u3.Forced = nil;
    end;

    local Forced = u3.Forced;

    if not Forced then
        if v202 then
            Forced = u3.BandMode;
        else
            Forced = not u3.Watching and "Free" or (u3.AudienceMode == "Free" and "Stage" or u3.AudienceMode);
        end;
    end;

    if Forced ~= u3.Mode then
        if u3.Mode == "Musician" or u3.Mode == "Instrument" then
            for i in u99 do
                u99[i] = nil;

                if i.Parent and math.abs(i.LocalTransparencyModifier - 0.7) < 0.001 then
                    i.LocalTransparencyModifier = 0;
                end;
            end;
        end;

        u3.Mode = Forced;
        u9 = nil;
        u7 = nil;
        u3.Changed:Fire(Forced);
    end;
end;

local function takeControl(p203) -- Line: 907
    -- upvalues: u4 (ref), u5 (ref)
    u4 = true;
    u5 = p203.FieldOfView;
end;

local function release() -- Line: 912
    -- upvalues: u99 (copy), u187 (ref), u186 (ref), u4 (ref), u7 (ref), u8 (ref), u9 (ref), u5 (ref), LocalPlayer (copy)
    for i in u99 do
        u99[i] = nil;

        if i.Parent and math.abs(i.LocalTransparencyModifier - 0.7) < 0.001 then
            i.LocalTransparencyModifier = 0;
        end;
    end;

    u187 = 0;

    if u186 then
        u186.Enabled = false;
        u186.FarIntensity = 0;
    end;

    if not u4 then
        return;
    end;

    u4 = false;
    u7 = nil;
    u8 = nil;
    u9 = nil;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    workspace_CurrentCamera.FieldOfView = u5;
    workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
    local v204 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid");

    if v204 then
        workspace_CurrentCamera.CameraSubject = v204;
    end;
end;

local u205 = {
    PIANO = {
        Angle = 55,
        Dist = 10.5,
        Up = 6.6
    }
};
local u206 = nil;
local u207 = {
    At = (-1 / 0),
    Chair = nil,
    Pair = nil
};

local function soloNow(p208) -- Line: 947
    -- upvalues: State (copy), u3 (copy), LocalPlayer (copy), SoloTurn (copy), geometry (copy), SoloCast (copy)
    if State.Phase() ~= "Performing" or not (p208 and p208.Live) then
        return nil;
    end;

    if p208.Live.Session and p208.Live.Session.Featured then
        return nil;
    end;

    local Gameplay = u3.Gameplay;

    if Gameplay and (Gameplay.Local and Gameplay.Local.Kind == "Practice") then
        return nil;
    end;

    if State.MyChair() == nil then
        if not u3.Watching then
            return nil;
        end;

        local v209 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid");

        if not (v209 and v209.SeatPart) then
            return nil;
        end;
    end;

    local Live = p208.Live;
    local v210 = State.Session();
    local v211;

    if v210 and (Live.Session and v210.Id == Live.Session.Id) then
        v211 = v210.Assignments;
    else
        v211 = Live.Session and Live.Session.Assignments;
    end;

    if v211 then
        v211 = SoloTurn.Any(Live.Plan, v211, p208.Beat);
    end;

    local v212 = geometry();

    if not (v211 and (v211.Assignment == nil or not SoloCast.IsSealed(v211.Assignment)) and v212.Pos[v211.Chair]) then
        return nil;
    end;

    local v213 = State.MyChair();

    if v213 and table.find(v211.Sides, v213) then
        return nil;
    end;

    local Pair = v211.Pair;

    if Pair and not (v212.Pos[Pair[1]] and v212.Pos[Pair[2]]) then
        Pair = nil;
    end;

    return v211.Chair, Pair;
end;

local function soloSide(p214, p215) -- Line: 999
    -- upvalues: u205 (copy)
    local v216 = p214.Look[p215] or p214.Front;
    local Unit = v216:Cross(Vector3.new(0, 1, 0)).Unit;
    local v217 = u205[p215];

    if not v217 then
        if p214.Piano and p214.Piano[p215] then
            v217 = u205.PIANO;
        else
            v217 = nil;
        end;
    end;

    if v217 then
        local v218 = p214.Front:Dot(Unit);

        if math.abs(v218) > 0.5 then
            if v218 <= 0 then
                Unit = -Unit;
            end;
        elseif (p214.Center - p214.Pos[p215]):Dot(Unit) < 0 then
            Unit = -Unit;
        end;

        local math_rad_ret = math.rad(v217.Angle);
        v216 = (v216 * math.cos(math_rad_ret) + Unit * math.sin(math_rad_ret)).Unit;
        Unit = v216:Cross(Vector3.new(0, 1, 0)).Unit;
    end;

    return v216, Unit, v217;
end;

function u3.SoloView(...) -- Line: 1017
    -- upvalues: args (copy), geometry (copy), soloSide (copy)
    local v219 = args(...);
    local v220 = geometry();

    if type(v219) == "string" and (v220.Valid and v220.Pos[v219]) then
        return soloSide(v220, v219);
    end;

    return nil;
end;

local function soloShot(p221, p222, p223, p224, p225) -- Line: 1027
    -- upvalues: twoShot (copy), soloSide (copy)
    if p223 then
        local v226, v227, v228 = twoShot(p221, p223, p224, p225);

        if v226 then
            return v226, v227, (v228 or 8) / 2 + 4, 55;
        end;
    end;

    local v229 = p221.Pos[p222];
    local v230, v231, v232 = soloSide(p221, p222);
    local v233 = p225 and 0 or math.sin(p224 * 0.25) * 0.35;
    local v234 = v229 + v230 * (v232 and (v232.Dist or 11) or 11) + Vector3.new(0, v232 and v232.Up or 6.4, 0) + v231 * v233;
    local v235 = v229 + Vector3.new(0, 4.4, 0);

    return CFrame.lookAt(v234, v235), v235, 5, 48;
end;

local function stepTakeover(p236, p237, p238) -- Line: 1042
    -- upvalues: Settings (copy), u206 (ref), u4 (ref), u7 (ref), u8 (ref), u5 (ref), geometry (copy), soloShot (copy), fadeNear (copy), updateDof (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v239 = Settings.Get();
    local v240 = v239.CameraCuts == false and true or v239.ReducedFlashing == true;
    local v241 = false;

    if u206 then
        if u206.Chair ~= p237 then
            u206.Chair = p237;
            v241 = not v240;
        end;
    else
        u206 = {
            Chair = p237,
            Started = os.clock()
        };

        if u4 then
            v241 = not v240;
        else
            u206.Saved = {
                Type = workspace_CurrentCamera.CameraType,
                Subject = workspace_CurrentCamera.CameraSubject,
                CFrame = workspace_CurrentCamera.CFrame,
                Fov = workspace_CurrentCamera.FieldOfView
            };
            u7 = workspace_CurrentCamera.CFrame;
            u8 = workspace_CurrentCamera.FieldOfView;
            u4 = true;
            u5 = workspace_CurrentCamera.FieldOfView;
            v241 = not v240;
        end;
    end;

    if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
        workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
    end;

    local v242 = geometry();
    local v243 = os.clock() - u206.Started;
    local v244;

    if Settings.Get().ReducedMotion == true then
        v244 = true;
    else
        local v245;
        v244, v245 = pcall(function() -- Line: 230
            return game:GetService("GuiService").ReducedMotionEnabled;
        end);

        if v244 then
            v244 = v245 == true;
        end;
    end;

    local v246, v247, v248, v249 = soloShot(v242, p237, p238, v243, v244);

    if v241 or not u7 then
        u7 = v246;
        u8 = v249;
    else
        local v250 = 1 - math.exp(-p236 * (v239.ReducedFlashing == true and 7 or 4));
        u7 = u7:Lerp(v246, v250);
        u8 = (u8 or v249) + (v249 - (u8 or v249)) * v250;
    end;

    fadeNear(v242, u7.Position);
    workspace_CurrentCamera.CFrame = u7;
    workspace_CurrentCamera.FieldOfView = u8;
    workspace_CurrentCamera.Focus = CFrame.new(v247);
    updateDof(p236, workspace_CurrentCamera, v247, v248);
end;

local function endTakeover(p251) -- Line: 1081
    -- upvalues: u206 (ref), u99 (copy), u9 (ref), u187 (ref), u186 (ref), u4 (ref), u7 (ref), u8 (ref), LocalPlayer (copy)
    local v252 = u206;
    u206 = nil;

    for i in u99 do
        u99[i] = nil;

        if i.Parent and math.abs(i.LocalTransparencyModifier - 0.7) < 0.001 then
            i.LocalTransparencyModifier = 0;
        end;
    end;

    if not (v252 and (v252.Saved and not p251)) then
        u9 = nil;

        return;
    end;

    u187 = 0;

    if u186 then
        u186.Enabled = false;
        u186.FarIntensity = 0;
    end;

    u4 = false;
    u7 = nil;
    u8 = nil;
    u9 = nil;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local Saved = v252.Saved;
    workspace_CurrentCamera.CFrame = Saved.CFrame;
    workspace_CurrentCamera.FieldOfView = Saved.Fov;
    workspace_CurrentCamera.CameraType = Saved.Type;
    local Subject = Saved.Subject;

    if not (Subject and (Subject.Parent and Subject:IsDescendantOf(workspace))) then
        Subject = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid");
    end;

    if Subject then
        workspace_CurrentCamera.CameraSubject = Subject;
    end;
end;

local function leftOnMove() -- Line: 1107
    -- upvalues: u3 (copy), State (copy), LocalPlayer (copy)
    if not (u3.Watching or u3.Forced) or State.MyChair() ~= nil then
        return;
    end;

    local v253 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid");

    if v253 and (v253.MoveDirection.Magnitude > 0.2 or v253.Jump) then
        u3.Forced = nil;
        u3.SetWatching(false);
    end;
end;

local function leftSeat() -- Line: 1120
    -- upvalues: LocalPlayer (copy), State (copy), u6 (ref), u3 (copy), u207 (copy)
    local v254 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid");
    local v255;

    if v254 == nil or v254.SeatPart == nil then
        v255 = false;
    else
        v255 = State.MyChair() == nil;
    end;

    if u6 and (u3.Watching and not (v255 or (State.MyChair() ~= nil or State.EncoreOn()))) then
        u3.SetWatching(false);
        u207.At = (-1 / 0);
    end;

    u6 = u3.Watching and v255;
end;

local function step(p256) -- Line: 1131
    -- upvalues: u3 (copy), leftSeat (copy), u206 (ref), leftOnMove (copy), refreshMode (copy), Input (copy), State (copy), showOn (copy), u173 (ref), geometry (copy), u207 (copy), soloNow (copy), liveInfo (copy), stepTakeover (copy), endTakeover (copy), release (copy), u4 (ref), u5 (ref), u7 (ref), Settings (copy), u9 (ref), u99 (copy), musicianShot (copy), stageShot (copy), instrumentShot (copy), Chairs (copy), twoShot (copy), frontShot (copy), sectionShot (copy), mySection (copy), cinematic (copy), u8 (ref), updateDof (copy)
    if u3.Held then
        return;
    end;

    leftSeat();

    if not u206 then
        leftOnMove();
    end;

    refreshMode();
    local SetContext = Input.SetContext;
    local v257;

    if State.MyChair() == nil and showOn() then
        local Gameplay = u3.Gameplay;
        v257 = not (Gameplay and Gameplay.Local and Gameplay.Local.Kind == "Practice");
    else
        v257 = false;
    end;

    SetContext("Camera", v257);
    local v258 = nil;
    local v259 = nil;

    if u173 or not geometry().Valid then
        u207.At = (-1 / 0);
    else
        local os_clock_ret = os.clock();

        if os_clock_ret - u207.At >= 0.1 then
            u207.At = os_clock_ret;
            local v260, v261 = soloNow((liveInfo()));
            u207.Chair = v260;
            u207.Pair = v261;
        end;

        v258 = u207.Chair;
        v259 = u207.Pair;
    end;

    if v258 then
        stepTakeover(p256, v258, v259);

        return;
    end;

    if u206 then
        local v262;

        if u3.Mode == "Free" or not showOn() then
            v262 = false;
        else
            local Gameplay = u3.Gameplay;

            if Gameplay and (Gameplay.Local and Gameplay.Local.Kind == "Practice") then
                v262 = false;
            else
                v262 = geometry().Valid;
            end;
        end;

        endTakeover(v262);
    end;

    local v263;

    if u3.Mode == "Free" or not showOn() then
        v263 = false;
    else
        local Gameplay = u3.Gameplay;

        if Gameplay and (Gameplay.Local and Gameplay.Local.Kind == "Practice") then
            v263 = false;
        else
            v263 = geometry().Valid;
        end;
    end;

    if not v263 then
        release();

        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not u4 then
        u4 = true;
        u5 = workspace_CurrentCamera.FieldOfView;
        u7 = nil;
    end;

    if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
        workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
    end;

    local v264 = geometry();
    local os_clock_ret = os.clock();
    local v265;

    if Settings.Get().ReducedMotion == true then
        v265 = true;
    else
        local v266;
        v265, v266 = pcall(function() -- Line: 230
            return game:GetService("GuiService").ReducedMotionEnabled;
        end);

        if v265 then
            v265 = v266 == true;
        end;
    end;

    local v267 = v265 or Settings.Get().HeadBob == false;
    local v268 = liveInfo();
    local v269 = nil;
    local Mode = u3.Mode;
    local v270 = 62;

    if u173 and u173.Until < os_clock_ret then
        u173 = nil;
        u9 = nil;
    end;

    local v271 = Mode == "Musician" and true or Mode == "Instrument";

    if not v271 or u173 then
        for i in u99 do
            u99[i] = nil;

            if i.Parent and math.abs(i.LocalTransparencyModifier - 0.7) < 0.001 then
                i.LocalTransparencyModifier = 0;
            end;
        end;
    end;

    local v272;

    if v268 then
        v272 = v268.Soloist;
    else
        v272 = v268;
    end;

    local v273 = nil;
    local v274 = 6;

    if u173 then
        local v275 = os_clock_ret - u173.Started;
        local v276 = v264.Pos[u173.Chair] or v264.Center;

        if not v265 then
            local _ = v275 % 12 / 12;
        end;

        v269 = CFrame.lookAt(v276 + v264.Front * 7 + v264.Right * 2.5 + Vector3.new(0, 6, 0), v276 + Vector3.new(0, 4.6, 0));
    elseif Mode == "Musician" then
        v269 = musicianShot(v264, v268, v267);

        if v269 then
            v270 = 70;
        else
            v269 = stageShot(v264, os_clock_ret, v265);
        end;
    elseif Mode == "Instrument" then
        local v277;
        v269, v277 = instrumentShot(v264, v268, v267);

        if v269 then
            v270 = 50;

            if v272 and v272 == State.MyChair() then
                v273 = v277;
                v274 = 3;
            end;
        else
            v269 = stageShot(v264, os_clock_ret, v265);
        end;
    elseif Mode == "Follow" then
        local FollowChair = Settings.Get().FollowChair;
        local v278;

        if type(FollowChair) == "string" and (FollowChair ~= "Soloist" and Chairs.ById[FollowChair]) then
            v278 = false;
        else
            if v268 then
                FollowChair = v268.Soloist;
            else
                FollowChair = v268;
            end;

            v278 = true;
        end;

        if v278 and (v268 and v268.Duet) then
            local v279;
            v269, v273, v279 = twoShot(v264, v268.Duet, os_clock_ret, v265);
            v274 = (v279 or 8) / 2 + 4;
            v270 = 55;
        end;

        if not v269 and (FollowChair and v264.Pos[FollowChair]) then
            local v280 = v264.Pos[FollowChair] or v264.Center;

            if not v265 then
                local _ = os_clock_ret % 12 / 12;
            end;

            v269 = CFrame.lookAt(v280 + v264.Front * 10 + v264.Right * 2.5 + Vector3.new(0, 6.5, 0), v280 + Vector3.new(0, 4.4, 0));
            v270 = 50;

            if FollowChair == v272 then
                v273 = v264.Pos[FollowChair] + Vector3.new(0, 4.4, 0);
            end;
        end;

        if not v269 then
            v269 = stageShot(v264, os_clock_ret, v265);
        end;
    elseif Mode == "Front" or Mode == "Audience" then
        v269 = frontShot(v264, os_clock_ret, v265);
    elseif Mode == "Orbit" then
        local v281 = v265 and 0 or math.sin(os_clock_ret * 0.06) * 0.8377580409572782;
        local v282 = v264.Front * math.cos(v281) + v264.Right * math.sin(v281);
        v269 = CFrame.lookAt(v264.Center + v282 * 38 + Vector3.new(0, 10, 0), v264.Center + Vector3.new(0, 4, 0));
    elseif Mode == "Section" then
        v269 = sectionShot(v264, mySection(v268), os_clock_ret, v265);
    elseif Mode == "Cinematic" then
        v269 = cinematic(v264, v268, os_clock_ret, v265);
        local v283 = u9 and u9.Kind;
        v270 = (v283 == "Chair" or v283 == "Dolly") and 50 or (v283 == "TwoShot" and 55 or v270);

        if v272 and (v283 == "Chair" or (v283 == "Dolly" or v283 == "LowHero")) and (u9.Chair == v272 and v264.Pos[v272]) then
            v273 = v264.Pos[v272] + Vector3.new(0, 4.4, 0);
        elseif v272 and (v283 == "TwoShot" and (u9.Pair and (v264.Pos[u9.Pair[1]] and v264.Pos[u9.Pair[2]]))) then
            local v284 = v264.Pos[u9.Pair[1]];
            local v285 = v264.Pos[u9.Pair[2]];
            v273 = (v284 + v285) / 2 + Vector3.new(0, 4.4, 0);
            v274 = ((v284 - v285) * Vector3.new(1, 0, 1)).Magnitude / 2 + 4;
        end;
    else
        v269 = stageShot(v264, os_clock_ret, v265);
    end;

    if not u7 or u9 and u9.Cut then
        u7 = v269;
        u8 = v270;

        if u9 then
            u9.Cut = false;
        end;
    else
        local v286 = 1 - math.exp(-p256 * (u9 and u9.Glide and 7 or 4));
        u7 = u7:Lerp(v269, v286);
        u8 = (u8 or v270) + (v270 - (u8 or v270)) * v286;
    end;

    workspace_CurrentCamera.CFrame = u7;
    workspace_CurrentCamera.FieldOfView = u8;
    local v287;

    if v271 and not u173 then
        v287 = 8;
    else
        local v288 = (v264.Center - u7.Position):Dot(u7.LookVector);
        v287 = math.clamp(v288, 8, 80);
    end;

    workspace_CurrentCamera.Focus = CFrame.new(u7.Position + u7.LookVector * v287);
    updateDof(p256, workspace_CurrentCamera, v273, v274);
end;

function u3.SetMode(...) -- Line: 1280
    -- upvalues: args (copy), u3 (copy), refreshMode (copy)
    local v289 = args(...);
    local v290;

    if type(v289) == "string" then
        v290 = table.find(u3.Modes, v289) ~= nil;
    else
        v290 = false;
    end;

    if not v290 then
        return false;
    end;

    u3.Forced = v289;
    refreshMode();

    return true;
end;

function u3.GetMode() -- Line: 1290
    -- upvalues: u3 (copy)
    return u3.Mode;
end;

function u3.SetWatching(...) -- Line: 1296
    -- upvalues: args (copy), u3 (copy), refreshMode (copy)
    local v291 = args(...) == true;

    if not v291 then
        u3.Forced = nil;
    end;

    if u3.Watching ~= v291 then
        u3.Watching = v291;
        refreshMode();
        u3.WatchChanged:Fire(v291);
    end;

    return true;
end;

function u3.Hold(...) -- Line: 1311
    -- upvalues: args (copy), u3 (copy), u206 (ref), endTakeover (copy), release (copy), u207 (copy), Input (copy)
    local v292 = args(...) == true;

    if v292 and not u3.Held then
        if u206 then
            endTakeover(false);
        end;

        release();
        u207.At = (-1 / 0);
        Input.SetContext("Camera", false);
    end;

    u3.Held = v292;
end;

local function fromSettings(p293) -- Line: 1324
    -- upvalues: u3 (copy)
    local Camera = p293.Camera;
    local v294;

    if type(Camera) == "string" then
        v294 = table.find(u3.Modes, Camera) ~= nil;
    else
        v294 = false;
    end;

    u3.AudienceMode = not v294 and "Stage" or p293.Camera;
    local BandCamera = p293.BandCamera;
    local v295;

    if type(BandCamera) == "string" then
        v295 = table.find(u3.Modes, BandCamera) ~= nil;
    else
        v295 = false;
    end;

    u3.BandMode = not v295 and "Musician" or p293.BandCamera;
end;

function u3.Start(p296) -- Line: 1329
    -- upvalues: u3 (copy), Settings (copy), refreshMode (copy), RunService (copy), step (copy), UserInputService (copy), Input (copy), stepFollow (copy), cycleAudienceMode (copy)
    u3.Gameplay = p296;
    local v297 = Settings.Get();
    local Camera = v297.Camera;
    local v298;

    if type(Camera) == "string" then
        v298 = table.find(u3.Modes, Camera) ~= nil;
    else
        v298 = false;
    end;

    u3.AudienceMode = not v298 and "Stage" or v297.Camera;
    local BandCamera = v297.BandCamera;
    local v299;

    if type(BandCamera) == "string" then
        v299 = table.find(u3.Modes, BandCamera) ~= nil;
    else
        v299 = false;
    end;

    u3.BandMode = not v299 and "Musician" or v297.BandCamera;
    Settings.Changed:Connect(function(p300, p301) -- Line: 1332
        -- upvalues: u3 (ref), refreshMode (ref)
        if p301 == nil or type(p301) == "table" and (p301.Camera or (p301.BandCamera or (table.find(p301, "Camera") or table.find(p301, "BandCamera")))) then
            local Camera2 = p300.Camera;
            local v302;

            if type(Camera2) == "string" then
                v302 = table.find(u3.Modes, Camera2) ~= nil;
            else
                v302 = false;
            end;

            u3.AudienceMode = not v302 and "Stage" or p300.Camera;
            local BandCamera2 = p300.BandCamera;
            local v303;

            if type(BandCamera2) == "string" then
                v303 = table.find(u3.Modes, BandCamera2) ~= nil;
            else
                v303 = false;
            end;

            u3.BandMode = not v303 and "Musician" or p300.BandCamera;
            u3.Forced = nil;

            if p300.Camera == "Free" and u3.Watching then
                u3.SetWatching(false);
            end;

            refreshMode();
        end;

        if type(p301) == "table" and (p301.FollowChair and u3.Mode == "Follow") then
            u3.Changed:Fire(u3.Mode);
        end;
    end);
    refreshMode();
    RunService:BindToRenderStep("JBS_Camera", Enum.RenderPriority.Camera.Value + 1, step);

    local function onKey(u304) -- Line: 1350
        -- upvalues: UserInputService (ref)
        return function(p305, p306) -- Line: 1351
            -- upvalues: UserInputService (ref), u304 (copy)
            if p306 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            end;

            if UserInputService:GetFocusedTextBox() then
                return Enum.ContextActionResult.Pass;
            end;

            u304();

            return Enum.ContextActionResult.Sink;
        end;
    end;

    local function u307() -- Line: 1362
        -- upvalues: stepFollow (ref)
        stepFollow(-1);
    end;

    Input.BindContextAction("JBS_CamPrev", "Camera", function(p308, p309) -- Line: 1351
        -- upvalues: UserInputService (ref), u307 (copy)
        if p309 ~= Enum.UserInputState.Begin then
            return Enum.ContextActionResult.Pass;
        end;

        if UserInputService:GetFocusedTextBox() then
            return Enum.ContextActionResult.Pass;
        end;

        u307();

        return Enum.ContextActionResult.Sink;
    end, nil, Enum.KeyCode.Z, Enum.KeyCode.DPadLeft);

    local function u310() -- Line: 1365
        -- upvalues: stepFollow (ref)
        stepFollow(1);
    end;

    Input.BindContextAction("JBS_CamNext", "Camera", function(p311, p312) -- Line: 1351
        -- upvalues: UserInputService (ref), u310 (copy)
        if p312 ~= Enum.UserInputState.Begin then
            return Enum.ContextActionResult.Pass;
        end;

        if UserInputService:GetFocusedTextBox() then
            return Enum.ContextActionResult.Pass;
        end;

        u310();

        return Enum.ContextActionResult.Sink;
    end, nil, Enum.KeyCode.X, Enum.KeyCode.DPadRight);
    local u313 = cycleAudienceMode;
    Input.BindContextAction("JBS_CamCycle", "Camera", function(p314, p315) -- Line: 1351
        -- upvalues: UserInputService (ref), u313 (copy)
        if p315 ~= Enum.UserInputState.Begin then
            return Enum.ContextActionResult.Pass;
        end;

        if UserInputService:GetFocusedTextBox() then
            return Enum.ContextActionResult.Pass;
        end;

        u313();

        return Enum.ContextActionResult.Sink;
    end, nil, Enum.KeyCode.C, Enum.KeyCode.ButtonR3);
end;

function u3.Status() -- Line: 1372
    -- upvalues: liveInfo (copy), Settings (copy), Chairs (copy), u3 (copy), u4 (ref), u9 (ref), Detail (copy), success (copy), result (copy), Input (copy), u206 (ref)
    local v316 = liveInfo();
    local FollowChair = Settings.Get().FollowChair;
    local v317;

    if type(FollowChair) == "string" and (FollowChair ~= "Soloist" and Chairs.ById[FollowChair]) then
        v317 = false;
    else
        if v316 then
            FollowChair = v316.Soloist;
        else
            FollowChair = v316;
        end;

        v317 = true;
    end;

    local v318, v319, v320 = u3.DepthOfField();
    local v321 = {
        Mode = u3.Mode,
        Audience = u3.AudienceMode,
        Band = u3.BandMode,
        Controlling = u4,
        Watching = u3.Watching,
        Follow = FollowChair,
        FollowSoloist = v317
    };
    local v322;

    if v316 then
        v322 = v316.Soloist;
    else
        v322 = v316;
    end;

    v321.Soloist = v322;

    if v316 then
        v316 = v316.Duet;
    end;

    v321.Duet = v316;
    v321.Shot = u9 and u9.Kind;
    v321.Dof = v318;
    v321.DofDistance = v319;
    v321.DofFar = v320;
    local v323;

    if Detail.Low() then
        v323 = true;
    elseif success and result then
        local Value = result.SavedQualityLevel.Value;

        if Value > 0 then
            v323 = Value <= 3;
        else
            v323 = false;
        end;
    else
        v323 = false;
    end;

    v321.LowGraphics = v323;
    v321.Context = Input.Context();
    v321.Takeover = u206 and u206.Chair;
    local v324;

    if u206 == nil then
        v324 = false;
    else
        v324 = u206.Saved ~= nil;
    end;

    v321.TakeoverSaved = v324;
    v321.Type = workspace.CurrentCamera.CameraType.Name;
    v321.Fov = math.floor(workspace.CurrentCamera.FieldOfView * 10 + 0.5) / 10;

    return v321;
end;

return u3;