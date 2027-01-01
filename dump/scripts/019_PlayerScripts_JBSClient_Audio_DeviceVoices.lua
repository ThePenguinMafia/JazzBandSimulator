-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local Config = require(Shared.Config);
local SampleBanks = require(Shared.SampleBanks);
local u1 = {
    Limit = nil,
    Budget = nil,
    NoSignal = false,
    State = "Wait",
    Tries = 0,
    Why = nil,
    Text = nil,
    Saturated = false
};

local function cfg() -- Line: 67
    -- upvalues: Config (copy)
    local Lean = Config.Audio.Phone.Lean;

    return Lean and Lean.Test or {};
end;

function u1.BudgetOf(p2: number?, p3: any) -- Line: 74
    -- upvalues: Config (copy)
    if not p3 then
        local Lean = Config.Audio.Phone.Lean;
        p3 = Lean and Lean.Test or {};
    end;

    if type(p2) ~= "number" or p2 ~= p2 then
        return p3.NoSignalBudget;
    end;

    local math_floor_ret = math.floor(p3.Factor * p2);

    return math.clamp(math_floor_ret, p3.Min, p3.Most);
end;

function u1.SaturatedOf(p4: string?, p5: number, p6: number) -- Line: 85
    local v7;

    if (p4 == "time" or p4 == "max") and p6 > 0 then
        v7 = p6 <= p5;
    else
        v7 = false;
    end;

    return v7;
end;

function u1.Judge(p8: any, p9: number, p10: any) -- Line: 92
    -- upvalues: Config (copy)
    if not p10 then
        local Lean = Config.Audio.Phone.Lean;
        p10 = Lean and Lean.Test or {};
    end;

    local Players2 = p8.Players;

    while (p8.Judged or 0) < #p8.Batches and p9 - p8.Batches[(p8.Judged or 0) + 1].At >= p10.Grace do
        p8.Judged = (p8.Judged or 0) + 1;
        local v11 = p8.Batches[p8.Judged];
        local v12 = 0;

        for i = v11.From, v11.To do
            v12 = v12 + (Players2[i] and Players2[i].First and 1 or 0);
            local _ = i;
        end;

        v11.Sounding = v12;

        if p8.Judged > 1 then
            p8.Low = v12 >= p10.Flat and 0 or (p8.Low or 0) + 1;
        end;
    end;

    local v13 = false;
    local v14 = false;

    for _, v in Players2 do
        if v.First then
            v13 = true;

            if p9 - (v.Heard or v.First) > p10.DropAfter then
                v14 = true;
            end;
        end;
    end;

    return not (v13 or (p8.Signal or p9 - p8.T0 < p10.NoSignalAfter)) and "nosignal" or ((p8.Low or 0) >= 2 and "flat" or (v14 and "drop" or (#Players2 >= p10.Max and "max" or (p9 - p8.T0 >= p10.Secs and "time" or nil))));
end;

function u1.Sounding(p15: any, p16: number, p17: any) -- Line: 131
    -- upvalues: Config (copy)
    if not p17 then
        local Lean = Config.Audio.Phone.Lean;
        p17 = Lean and Lean.Test or {};
    end;

    local v18 = 0;

    for _, v in p15.Players do
        if v.Heard and p16 - v.Heard <= p17.Fresh then
            v18 = v18 + 1;
        end;
    end;

    return v18;
end;

local u19 = nil;
local u20 = nil;
local u21 = nil;
local u22 = {};
local u23 = nil;
local u24 = false;

function u1.Setup(p25) -- Line: 154
    -- upvalues: u19 (ref)
    u19 = p25;
end;

local function make(p26) -- Line: 159
    -- upvalues: u19 (ref)
    if u19.Pretend then
        return u19.Pretend(p26);
    end;

    return Instance.new(p26);
end;

local function onFrame() -- Line: 164
    -- upvalues: u1 (copy), u24 (ref)
    local success, result = pcall(u1.Drain);

    if not (success or u24) then
        u24 = true;
        warn("[JBS] audio: the device voice test\'s teardown:", result);
    end;
end;

local function tearLater(p27) -- Line: 172
    -- upvalues: u22 (copy), u23 (ref), RunService (copy), onFrame (copy)
    table.insert(u22, p27);

    if not u23 then
        u23 = RunService.Heartbeat:Connect(onFrame);
    end;
end;

local function loops() -- Line: 180
    -- upvalues: SampleBanks (copy), u19 (ref)
    local v28 = {};

    for _, v in { "AltoSax", "TenorSax", "Trumpet", "Trombone", "BariSax", "Clarinet", "Flute" } do
        local v29 = SampleBanks.Instruments[v];

        for _, v2 in v29 and (v29.Slots or {}) or {} do
            local v30 = v2.File or v29.File;

            if v2.LoopStart and (v2.LoopEnd and (v2.LoopEnd - v2.LoopStart > 0.3 and u19.Has(v30))) then
                table.insert(v28, {
                    File = v30,
                    Min = v2.LoopStart,
                    Max = v2.LoopEnd
                });
            end;
        end;
    end;

    return v28;
end;

local function destroy() -- Line: 200
    -- upvalues: u20 (ref), u22 (copy), u23 (ref), RunService (copy), onFrame (copy)
    local v31 = u20;
    u20 = nil;

    if not v31 then
        return;
    end;

    table.insert(u22, {
        Next = 1,
        Players = v31.Players,
        Folder = v31.Folder,
        Eng = v31.Eng
    });

    if not u23 then
        u23 = RunService.Heartbeat:Connect(onFrame);
    end;

    for _, v in v31.Players do
        pcall(v.P.Stop, v.P);
    end;
end;

function u1.Drain() -- Line: 215
    -- upvalues: u22 (copy), u23 (ref)
    local v32 = 0;

    while u22[1] do
        local v33 = u22[1];

        if v33.Next <= #v33.Players then
            if v32 >= 8 then
                break;
            end;

            local v34 = v33.Players[v33.Next];
            v33.Next = v33.Next + 1;
            v32 = v32 + 1;
            local v35 = v33.Eng and v33.Eng.Unkeep;

            if v35 then
                pcall(v35, v34.An);
            end;

            v34.P:Destroy();
            v34.Gate:Destroy();
            v34.An:Destroy();
        else
            table.remove(u22, 1);

            if v33.Folder then
                v33.Folder:Destroy();
            end;
        end;
    end;

    if not u22[1] and u23 then
        u23:Disconnect();
        u23 = nil;
    end;

    return u22[1] ~= nil;
end;

function u1.Tearing() -- Line: 248
    -- upvalues: u22 (copy)
    local v36 = 0;

    for _, v in u22 do
        v36 = v36 + (#v.Players - v.Next + 1);
    end;

    return v36;
end;

function u1.Draining() -- Line: 257
    -- upvalues: u23 (ref)
    return u23 ~= nil;
end;

local function addPlayers(p37, p38) -- Line: 261
    -- upvalues: u20 (ref), u19 (ref)
    local v39 = u20;
    local v40 = {
        From = #v39.Players + 1,
        At = p38
    };

    for i = 1, p37 do
        local v41 = v39.Loops[(#v39.Players + 1) * 7 % #v39.Loops + 1];
        local v42;

        if u19.Pretend then
            v42 = u19.Pretend("AudioPlayer");
        else
            v42 = Instance.new("AudioPlayer");
        end;

        v42.Name = "VoiceTest";
        v42.Asset = u19.Asset(v41.File);
        v42.Looping = true;
        v42.LoopRegion = NumberRange.new(v41.Min, v41.Max);
        v42.Volume = 1;
        v42.Parent = v39.Folder;
        local v43;

        if u19.Pretend then
            v43 = u19.Pretend("AudioFader");
        else
            v43 = Instance.new("AudioFader");
        end;

        v43.Name = "VoiceTestGate";
        v43.Volume = 0;
        v43.Parent = v39.Folder;
        local v44;

        if u19.Pretend then
            v44 = u19.Pretend("AudioAnalyzer");
        else
            v44 = Instance.new("AudioAnalyzer");
        end;

        v44.Name = "VoiceTestEar";
        v44.SpectrumEnabled = false;
        v44.Parent = v39.Folder;
        table.insert(v39.Players, {
            P = v42,
            Gate = v43,
            An = v44
        });
        u19.Wire(v42, v43, "VoiceTest");
        u19.Wire(v43, u19.Dest, "VoiceTest");
        u19.Wire(v42, v44, "VoiceTest");
        u19.Keep(v44);
        v42.TimePosition = v41.Min;
        v42:Play();
        local _ = i;
    end;

    v40.To = #v39.Players;
    table.insert(v39.Batches, v40);
end;

local function finish(p45, p46) -- Line: 294
    -- upvalues: Config (copy), u20 (ref), destroy (copy), u1 (copy), u19 (ref), Players (copy)
    local Lean = Config.Audio.Phone.Lean;
    local v47 = Lean and Lean.Test or {};
    local v48 = u20;
    local v49 = v48 and (v48.Fewest or 0) or 0;
    local v50 = v49 == (1 / 0) and 0 or v49;
    local v51 = v48 and (#v48.Players or 0) or 0;
    local v52 = not v48 and 0 or p46 - v48.T0;
    destroy();
    u1.State = "Done";
    u1.Why = p45;
    local v53 = u19.HeldOk();

    if p45 == "nosignal" then
        u1.NoSignal = true;
        u1.Limit = nil;
    else
        u1.Limit = v50 + v53;
    end;

    local v54 = not u1.NoSignal and u1.SaturatedOf(p45, v50, v51);
    u1.Saturated = v54;
    u1.Budget = u1.BudgetOf(u1.Limit, v47);

    if u1.NoSignal then
        u1.Text = string.format("device voices: no analyzer signal on this device (none of %d test players heard within %.1f s): budget %d, your held voices are not proven", v51, v47.NoSignalAfter, u1.Budget);
    elseif u1.Saturated then
        u1.Text = string.format("device voices: limit >= %d (saturated: %d test players sounding + %d of your held voices), budget %d (%.0f%%, kept within %d-%d); the ramp stopped: %s, %d players, %.1f s, every one still sounding: the device\'s edge was not found (the budget still counts %d)", u1.Limit, v50, v53, u1.Budget, v47.Factor * 100, v47.Min, v47.Most, p45, v51, v52, u1.Limit);
    else
        u1.Text = string.format("device voices: limit %d (%d test players sounding + %d of your held voices), budget %d (%.0f%%, kept within %d-%d); the ramp stopped: %s, %d players, %.1f s", u1.Limit, v50, v53, u1.Budget, v47.Factor * 100, v47.Min, v47.Most, p45, v51, v52);
    end;

    u19.Measured(u1.Budget, u1.Limit, u1.NoSignal, u1.Text);
    pcall(function() -- Line: 324
        -- upvalues: Players (ref), u1 (ref)
        local LocalPlayer = Players.LocalPlayer;

        if LocalPlayer then
            LocalPlayer:SetAttribute("JBS_VoiceLimit", os.date("!%H:%M UTC ") .. u1.Text);
        end;
    end);
    u19.Report("AudioHealth", string.format("lim%s_b%d%s", not u1.Limit and "none" or tostring(u1.Limit), u1.Budget, u1.Saturated and "_sat" or ""));
end;

function u1.Set(p55) -- Line: 334
    -- upvalues: destroy (copy), u1 (copy), u19 (ref)
    destroy();
    u1.State = "Done";
    u1.Why = "set";
    u1.NoSignal = false;
    u1.Saturated = false;
    u1.Limit = p55;
    u1.Budget = u1.BudgetOf(p55);
    u1.Text = string.format("device voices: limit %d set by a Studio test, budget %d", p55, u1.Budget);
    u19.Measured(u1.Budget, u1.Limit, false, u1.Text);
end;

function u1.Step(p56) -- Line: 344
    -- upvalues: u1 (copy), u19 (ref), Config (copy), u20 (ref), u21 (ref), loops (copy), addPlayers (copy), destroy (copy), finish (copy)
    if u1.State == "Done" or not u19 then
        return;
    end;

    local Lean = Config.Audio.Phone.Lean;
    local v57 = Lean and Lean.Test or {};
    local v58 = u19.Quiet();

    if not u20 then
        local v59;

        if v58 then
            v59 = u21 or p56;
        else
            v59 = nil;
        end;

        u21 = v59;

        if not u21 or p56 - u21 < v57.Quiet then
            return;
        end;

        local v60 = loops();

        if #v60 == 0 then
            return;
        end;

        local v61;

        if u19.Pretend then
            v61 = u19.Pretend("Folder");
        else
            v61 = Instance.new("Folder");
        end;

        v61.Name = "JBS_VoiceTest";
        v61.Parent = u19.Root;
        u20 = {
            Judged = 0,
            Low = 0,
            T0 = p56,
            Players = {},
            Batches = {},
            Folder = v61,
            Eng = u19,
            Loops = v60,
            Step = p56 + v57.Every,
            Signal = u19.ProbeHeard()
        };
        u1.State = "Ramp";
        local v62 = u1;
        v62.Tries = v62.Tries + 1;
        addPlayers(v57.First, p56);

        return;
    end;

    if not v58 then
        destroy();
        u21 = nil;
        u1.Why = "interrupted";

        if u1.Tries < 2 then
            u1.State = "Wait";

            return;
        end;

        u1.State = "Done";
        u1.Text = "device voices: not measured (interrupted twice); the budget stays " .. tostring(Config.Audio.Phone.Budget);
        u19.Measured(nil, nil, false, u1.Text);

        return;
    end;

    for _, v in u20.Players do
        local PeakLevel = v.An.PeakLevel;

        if type(PeakLevel) == "number" and v57.Hear < PeakLevel then
            v.Heard = p56;
            v.First = v.First or p56;
        end;
    end;

    if u1.State ~= "Ramp" then
        u20.Fewest = math.min(u20.Fewest, u1.Sounding(u20, p56, v57));

        if p56 - u20.HoldFrom >= v57.Hold then
            finish(u20.Why, p56);
        end;

        return;
    end;

    if p56 < u20.Step then
        return;
    end;

    u20.Step = p56 + v57.Every;
    local v63 = u1.Judge(u20, p56, v57);

    if v63 == "nosignal" then
        finish(v63, p56);

        return;
    end;

    if not v63 then
        addPlayers(math.min(v57.Step, v57.Max - #u20.Players), p56);

        return;
    end;

    u1.State = "Hold";
    u20.Why = v63;
    u20.HoldFrom = p56;
    u20.Fewest = (1 / 0);
end;

function u1.Busy() -- Line: 414
    -- upvalues: u20 (ref)
    return u20 ~= nil;
end;

function u1.Cancel() -- Line: 421
    -- upvalues: u20 (ref), destroy (copy), u1 (copy), u21 (ref)
    if u20 then
        destroy();
        u1.Tries = math.max(0, u1.Tries - 1);
    end;

    u21 = nil;

    if u1.State ~= "Done" then
        u1.State = "Wait";
    end;
end;

function u1.Stop() -- Line: 433
    -- upvalues: u1 (copy), destroy (copy)
    u1.State = "Done";
    u1.Why = "error";
    destroy();
end;

return u1;