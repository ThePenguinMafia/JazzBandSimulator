-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Players = game:GetService("Players");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local Config = require(Shared.Config);
local SoloTurn = require(Shared.SoloTurn);
local Core = script.Parent.Parent:WaitForChild("Core");
local Clock = require(Core.Clock);
local Detail = require(Core.Detail);
local State = require(Core.State);
local u1 = {};
local u2 = { "Shell.Sconces", "Shell.Ceiling", "Shell.BrassChandelier", "AudienceSeats", "Lobby.Diner", "Balcony.Structure", "Balcony.Stairs", "Balcony.Lounge" };
local u3 = { "Stage.Lights.Wash", "Stage.Backlights", "Stage.Lights.Soloist" };
u1.Paths = {
    Hall = u2,
    Stage = u3
};

function u1.Move(p4, p5, p6, p7, p8) -- Line: 60
    if p5 then
        local v9 = p4 + p6 / math.max(p7, 0.01);

        return math.min(1, v9);
    end;

    local v10 = p4 - p6 / math.max(p8, 0.01);

    return math.max(0, v10);
end;

function u1.Scale(p11, p12) -- Line: 68
    local math_clamp_ret = math.clamp(p11, 0, 1);

    return 1 - math.clamp(p12, 0, 1) * (math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2));
end;

function u1.SoloAt(p13, p14, p15, p16) -- Line: 75
    -- upvalues: SoloTurn (copy)
    local v17 = SoloTurn.Any(p13, p14, p15);

    if v17 == nil and p16 > 0 then
        v17 = SoloTurn.Any(p13, p14, p15 + p16);
    end;

    return v17;
end;

function u1.InHall(p18, p19, p20) -- Line: 84
    local v21 = p20 and 3 or 0;
    local v22;

    if -56 - v21 <= p18 and (p18 <= 50 + v21 and -36 - v21 <= p19) then
        v22 = p19 <= 61 + v21;
    else
        v22 = false;
    end;

    return v22;
end;

function u1.Wants(p23, p24) -- Line: 90
    local v25 = p23 ~= nil;
    local v26;

    if v25 then
        v26 = not p24;
    else
        v26 = v25;
    end;

    return v25, v26;
end;

function u1.Goal(p27, p28) -- Line: 96
    -- upvalues: u1 (copy)
    return not p27 and 1 or u1.Scale(1, p28);
end;

function u1.GoalOf(p29, p30, p31, p32, p33) -- Line: 103
    -- upvalues: u1 (copy)
    if p31 then
        return u1.Goal(p33, p30);
    end;

    return p29;
end;

function u1.Follow(p34, p35, p36, p37, p38) -- Line: 116
    local math_min_ret = math.min(p34, p36);
    local math_max_ret = math.max(p34, p36);
    local math_clamp_ret = math.clamp(p35, math_min_ret, math_max_ret);

    return math_clamp_ret + (p34 - math_clamp_ret) * math.exp(-p37 * p38);
end;

function u1.NewChannel() -- Line: 123
    return {
        Level = 0,
        Scale = 1,
        Lights = {}
    };
end;

function u1.Track(p39, p40) -- Line: 128
    if p39.Lights[p40] then
        return;
    end;

    p39.Lights[p40] = p40.Brightness;

    if p39.Scale ~= 1 then
        p40.Brightness = p39.Lights[p40] * p39.Scale;
    end;
end;

function u1.Untrack(p41, p42) -- Line: 138
    local v43 = p41.Lights[p42];

    if v43 then
        p41.Lights[p42] = nil;
        p42.Brightness = v43;
    end;
end;

function u1.SetLevel(p44, p45, p46, p47) -- Line: 148
    -- upvalues: u1 (copy)
    local v48 = u1.Scale(p45, p46);
    p44.Level = p45;
    p44.Scale = v48;

    for i, v in p44.Lights do
        if p47 or i.Enabled then
            i.Brightness = v * p44.Scale;
        end;
    end;
end;

function u1.StepChannel(p49, p50, p51, p52, p53) -- Line: 159
    -- upvalues: u1 (copy)
    local v54 = u1.Move(p49.Level, p50, p52, p53.In, p53.Out);

    if v54 == p49.Level then
        return false;
    end;

    local v55 = v54 == (p50 and 1 or 0);
    u1.SetLevel(p49, v54, p51, v55);

    return not v55;
end;

local u56 = u1.NewChannel();
local u57 = u1.NewChannel();
local u58 = { u56, u57 };
local u59 = setmetatable({}, {
    __mode = "k"
});
local u60 = false;
local u61 = false;
local u62 = nil;
local u63 = false;
local u64 = nil;
local u65 = nil;
local u66 = nil;
local u67 = nil;

local function cfg() -- Line: 182
    -- upvalues: Config (copy)
    return Config.SoloLights;
end;

function u1.StageGoalFor(p68) -- Line: 191
    -- upvalues: u1 (copy), u57 (copy), Config (copy), u67 (ref)
    return u1.GoalOf(u57.Scale, Config.SoloLights.StageDim or Config.SoloLights.Dim, pcall(u67, p68));
end;

function u1.StageGoal() -- Line: 196
    -- upvalues: u61 (ref), u66 (ref), u57 (copy), u1 (copy)
    if u61 and u66 ~= nil then
        return u1.StageGoalFor(u66);
    end;

    return u57.Scale;
end;

function u1.StageScale() -- Line: 205
    -- upvalues: u57 (copy), u1 (copy)
    return u57.Scale, u1.StageGoal();
end;

local function watch(p69, u70) -- Line: 209
    -- upvalues: u59 (copy), u62 (ref), u1 (copy)
    if not u59[p69] then
        u59[p69] = true;
        p69.DescendantAdded:Connect(function(p71) -- Line: 212
            -- upvalues: u62 (ref), u1 (ref), u70 (copy)
            if p71:IsA("Light") and not u62 then
                u1.Track(u70, p71);
            end;
        end);
        p69.DescendantRemoving:Connect(function(p72) -- Line: 217
            -- upvalues: u1 (ref), u70 (copy)
            if p72:IsA("Light") then
                u1.Untrack(u70, p72);
            end;
        end);
    end;

    for _, descendant in p69:GetDescendants() do
        if descendant:IsA("Light") and not u62 then
            u1.Track(u70, descendant);
        end;
    end;
end;

local function find(p73, p74, u75) -- Line: 231
    -- upvalues: find (copy)
    local string_match_ret, u76 = string.match(p74, "^([^%.]+)%.?(.*)$");
    p73.ChildAdded:Connect(function(p77) -- Line: 233, Name: got
        -- upvalues: string_match_ret (copy), u76 (copy), u75 (copy), find (ref)
        if p77.Name ~= string_match_ret then
            return;
        end;

        if u76 == "" then
            u75(p77);

            return;
        end;

        find(p77, u76, u75);
    end);

    for _, child in p73:GetChildren() do
        if child.Name == string_match_ret then
            if u76 == "" then
                u75(child);
            else
                find(child, u76, u75);
            end;
        end;
    end;
end;

local function prune() -- Line: 249
    -- upvalues: u58 (copy), u1 (copy)
    for _, v in u58 do
        local v78 = v;

        for i in table.clone(v.Lights) do
            if not i:IsDescendantOf(workspace) then
                u1.Untrack(v78, i);
            end;
        end;
    end;
end;

local function soloNow(p79) -- Line: 260
    -- upvalues: State (copy), Config (copy), Players (copy), u63 (ref), u1 (copy), Clock (copy), u56 (copy)
    local Live = p79.Live;

    if not (Live and (State.Phase() == "Performing" and (not Live.Session.Featured or Config.SoloLights.Encore ~= false))) then
        return nil;
    end;

    local Local = p79.Local;

    if Local and Local.Kind == "Practice" or Players.LocalPlayer:GetAttribute("JBS_PracticeRoom") ~= nil then
        return nil;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera.CFrame.Position;
    end;

    local v80;

    if workspace_CurrentCamera == nil then
        v80 = false;
    else
        v80 = u1.InHall(workspace_CurrentCamera.X, workspace_CurrentCamera.Z, u63);
    end;

    u63 = v80;

    if not u63 then
        return nil;
    end;

    local SecPerBeat = Live.Plan.SecPerBeat;
    local v81 = (Clock.ServerNow() - Live.Session.StartTime) / SecPerBeat;
    local v82 = u1.SoloAt(Live.Plan, Live.Session.Assignments, v81, u56.Level <= 0 and 0 or Config.SoloLights.Hold / SecPerBeat);

    if Live.Session.Featured then
        return v82, true;
    end;

    return v82, false;
end;

u67 = function(p83) -- Line: 284
    -- upvalues: u64 (ref), soloNow (copy), u65 (ref), u1 (copy)
    local v84, v85;

    if u64 == nil then
        v84, v85 = soloNow(p83);
    else
        v84 = nil;
        v85 = false;
    end;

    local v86;

    if v84 then
        v86 = v84.Chair;
    else
        v86 = v84;
    end;

    u65 = v86;

    if u64 == nil then
        return u1.Wants(v84, v85);
    end;

    return u64 ~= false, u64 == true;
end;

local function update(p87, p88) -- Line: 297
    -- upvalues: u67 (ref), u56 (copy), u57 (copy), prune (copy), Config (copy), u1 (copy)
    local v89, v90 = u67(p87);

    if (v89 or v90) and (u56.Level == 0 and u57.Level == 0) then
        prune();
    end;

    local SoloLights = Config.SoloLights;

    return u1.StepChannel(u56, v89, SoloLights.Dim, p88, SoloLights) or u1.StepChannel(u57, v90, SoloLights.StageDim or SoloLights.Dim, p88, SoloLights);
end;

local function reset() -- Line: 309
    -- upvalues: u58 (copy)
    for _, v in u58 do
        v.Level = 0;
        v.Scale = 1;

        for i, v2 in v.Lights do
            pcall(function() -- Line: 313
                -- upvalues: i (copy), v2 (copy)
                i.Brightness = v2;
            end);
        end;
    end;
end;

function u1.Start(u91, p92) -- Line: 322
    -- upvalues: u60 (ref), Config (copy), u66 (ref), u1 (copy), u62 (ref), u2 (copy), find (copy), watch (copy), u56 (copy), u3 (copy), u57 (copy), u61 (ref), Detail (copy), update (copy), reset (copy)
    if u60 or (type(Config.SoloLights) ~= "table" or Config.SoloLights.On ~= true) then
        return;
    end;

    u60 = true;
    u66 = u91;
    p92.SoloDim = u1.StageScale;
    p92.SoloCanFollow = u1.Follow;
    task.spawn(function() -- Line: 330
        -- upvalues: u62 (ref), u2 (ref), find (ref), watch (ref), u56 (ref), u3 (ref), u57 (ref), u61 (ref), Detail (ref), update (ref), u91 (copy), reset (ref)
        local JazzClub = workspace:WaitForChild("JazzClub", 60);

        if not JazzClub then
            u62 = "no JazzClub in 60 s";

            return;
        end;

        for _, v in u2 do
            find(JazzClub, v, function(p93) -- Line: 337
                -- upvalues: watch (ref), u56 (ref)
                watch(p93, u56);
            end);
        end;

        for _, v in u3 do
            find(JazzClub, v, function(p94) -- Line: 342
                -- upvalues: watch (ref), u57 (ref)
                watch(p94, u57);
            end);
        end;

        local v95 = 0;
        u61 = true;
        local v96;

        while true do
            local v97 = Detail.Low() and 0.1 or 0.05;
            local math_min_ret = math.min(v95, v97 * 1.5);
            local v98;
            v98, v96 = pcall(update, u91, math_min_ret);

            if not v98 then
                break;
            end;

            v95 = task.wait(not v96 and 0.2 or v97);
        end;

        u62 = tostring(v96);
        u61 = false;
        reset();
        warn("[JBS] solo lights: off for this visit: " .. u62);
    end);
end;

function u1.DevState(p99) -- Line: 365
    -- upvalues: u64 (ref), u60 (ref), u61 (ref), u62 (ref), u65 (ref), u63 (ref), u56 (copy), u57 (copy), u1 (copy)
    if type(p99) == "boolean" or p99 == "encore" then
        u64 = p99;
    elseif p99 == "auto" then
        u64 = nil;
    end;

    local function count(p100) -- Line: 371
        local v101 = 0;
        local v102 = 0;

        for i in p100.Lights do
            v101 = v101 + 1;
            v102 = v102 + (i.Enabled and 1 or 0);
        end;

        return {
            Level = p100.Level,
            Scale = p100.Scale,
            Lights = v101,
            Lit = v102
        };
    end;

    return {
        Started = u60,
        Running = u61,
        Stopped = u62,
        Forced = u64,
        Soloist = u65,
        InHall = u63,
        House = count(u56),
        Stage = count(u57),
        StageGoal = u1.StageGoal()
    };
end;

return u1;