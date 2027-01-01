-- Decompiled with Potassium's decompiler.

local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Config = require(Shared.Config);
local Instruments = require(Shared.Instruments);
local Articulation = require(Shared.Articulation);
local Chairs = require(Shared.Chairs);
local Charts = require(Shared.Charts);
local MistakeMix = require(Shared.MistakeMix);
local BandLevels = require(Shared.BandLevels);
local NearMiss = require(Shared.NearMiss);
local OwnBeat = require(Shared.OwnBeat);
local Timing = require(Shared.Timing);
local Net = require(Shared.Net);
local SoloPhrase = require(Shared.SoloPhrase);
local SoloTakeover = require(Shared.SoloTakeover);
local SoloCast = require(Shared.SoloCast);
local DuetBeat = require(Shared.DuetBeat);
require(Shared.OwnNeed);
local MistakeBurst = require(Shared.MistakeBurst);
local Clock = require(script.Parent.Parent.Core.Clock);
local AudioEngine = require(script.Parent.AudioEngine);
local SoloStatic = require(script.Parent:WaitForChild("SoloStatic"));
local u1 = {};
u1.__index = u1;
u1.HearMistakes = true;
local Lookahead = Config.Audio.Lookahead;
local u2 = Config.Audio.LiveOwnMaxOffset or 0.12;
local u3 = Config.Audio.LiveOwnMaxTouch or 0.3;
local u4 = Config.Audio.OwnFillVolume or 0.6;

local function pressLag() -- Line: 96
    -- upvalues: AudioEngine (copy)
    return AudioEngine.DeviceTag() == "pc" and 0.15 or 0;
end;

local Mistake = Config.Audio.Mistake;
local u5 = Mistake.Own or 0.85;

local function cancelPending(p6) -- Line: 118
    -- upvalues: AudioEngine (copy)
    local v7 = AudioEngine.MixerNow();

    for _, v in p6 or {} do
        local v8 = AudioEngine.NoteTimes(v);

        if v8 and v7 + 0.01 < v8 then
            AudioEngine.Cancel(v);
        end;
    end;
end;

local u9 = { "Kick", "Snare", "HatClosed", "Ride" };
local u10 = {
    HatClosed = "HatOpen",
    HatPedal = "HatOpen"
};
local u11 = { "Cover", "TrackOwn", "TrackMiss", "TrackHeard", "TrackLetGo" };

local function trackHook(p12, p13, ...) -- Line: 159
    -- upvalues: u11 (copy)
    local success, result = pcall(p12[p13], ...);

    if success then
        return result;
    end;

    for _, v in u11 do
        p12[v] = nil;
    end;

    p12.TrackFailed = string.gsub(p13 .. ": " .. tostring(result), "Players%.[%w_]+", "Players.Player");
    warn("[JBS] band tracks: a conductor hook failed; the show plays live from here:", p12.TrackFailed);

    return nil;
end;

function u1.new(p14) -- Line: 172
    -- upvalues: u1 (copy), AudioEngine (copy), Lookahead (copy)
    local v15 = setmetatable({}, u1);
    v15.Plan = p14.Plan;
    v15.StartTime = p14.StartTime;
    v15.MyChair = p14.MyChair;
    v15.Chart = nil;
    v15.Spatial = p14.Spatial ~= false;
    v15.Muted = p14.Muted or {};
    v15.Soft = {};
    v15.SilentOf = {};
    v15.SoloOf = {};
    v15.Cursor = {};
    v15.Hit = {};
    v15.Missed = {};
    v15.StandIn = {};
    v15.FromT = nil;
    v15.GroupEvents = {};
    v15.GroupHandles = {};
    v15.OwnOn = true;
    v15.Cut = {};
    v15.OwnHandles = {};
    v15.LastOwn = {};
    v15.NextOwn = nil;
    v15.KitRing = {};
    v15.Drums = AudioEngine.Drums.new();
    v15.ExprHandles = {};
    v15.StrayAt = {};
    v15.LiveOwn = true;
    v15.ArmInfo = {};
    v15.AtPress = {};
    v15.LiveDelay = 0;
    v15.AutoLast = 0;
    v15.AutoAt = 0;
    v15.Auto = {};
    v15.Beat = nil;
    v15.ArmLead = Lookahead;
    v15.Live = p14.Live == true;
    v15.SoloFrame = 0.016666666666666666;
    v15.SoloFire = 0.019333333333333334;
    v15.RemoteMusician = p14.RemoteMusician;
    v15.ChartFor = p14.ChartFor;
    v15.RemoteCharts = {};
    v15.RemoteDiff = {};
    v15.SoloQueue = {};
    v15.SoloHeld = {};
    v15.SoloLast = {};
    v15.SoloArmAt = (-1 / 0);
    v15.SlotList = nil;
    v15.MistakeAt = {};
    v15.NoiseAt = {};
    v15.SentAt = (-1 / 0);
    v15.Counts = {
        Played = 0,
        Cracked = 0,
        Flubbed = 0,
        Stray = 0,
        LetGo = 0,
        Notes = 0,
        Dropped = 0,
        Cut = 0,
        Armed = 0,
        Raised = 0,
        AtPress = 0,
        Quiet = 0,
        OnBeat = 0,
        Hushed = 0,
        Sent = 0,
        Heard = 0,
        SoloSent = 0,
        SoloNotes = 0,
        SoloArmed = 0,
        SoloLate = 0,
        SoloDue = 0,
        Clipped = 0,
        Early = 0
    };
    v15.Activity = {};
    v15.RemoteHeld = {};
    v15.RemoteLast = {};
    v15.LastFlub = 0;
    v15.Stopped = false;
    v15.ChordFirst = {};

    for i in v15.Plan.Parts do
        v15.Cursor[i] = 1;
    end;

    for i in v15.Plan.Backing or {} do
        v15.Cursor[i] = 1;
    end;

    AudioEngine.Lean.Songs[v15] = true;

    return v15;
end;

function u1.BindChart(p16, p17, p18, p19) -- Line: 252
    -- upvalues: AudioEngine (copy), u2 (copy), u3 (copy), Clock (copy), Timing (copy), Lookahead (copy), OwnBeat (copy), Instruments (copy)
    p16.Chart = p17;
    p16.MyChair = p18;
    p16.ChordFirst = {};
    local v20 = {};

    for i, v in p17.Notes do
        if v.Chord then
            v20[v.Chord] = v20[v.Chord] or i;
            p16.ChordFirst[i] = v20[v.Chord];
        end;
    end;

    p16.GroupEvents = {};
    local v21 = p16.Plan.Parts[p18];

    if v21 then
        for _, v in v21.Events do
            local v22 = p17.Group[v.i] or 0;

            if v22 > 0 then
                local v23 = p16.GroupEvents[v22];

                if not v23 then
                    v23 = {};
                    p16.GroupEvents[v22] = v23;
                end;

                table.insert(v23, v);
            end;
        end;
    end;

    local v24;

    if AudioEngine.DeviceTag() == "pc" then
        v24 = u2;
    else
        v24 = u3;
    end;

    p16.LiveOwn = (Clock.AudioOffset or 0) <= v24;
    p16.LiveDelay = math.clamp(Clock.AudioOffset or 0, 0, v24);
    local success, result = pcall(Timing.MaxWindow, p17.Windows);
    local v25 = (not success or type(result) ~= "number") and 0.25 or result;
    p16.ArmLead = math.max(Lookahead, v25 + 0.1);
    p16.OwnOn = true;
    p16.Cut = {};
    p16.ArmInfo = {};
    p16.AtPress = {};
    p16.Auto = {};
    p16.AutoLast = 0;
    p16.AutoAt = 0;
    local v26;

    if p16.LiveOwn and AudioEngine.DeviceTag() ~= "pc" then
        v26 = OwnBeat.new();
    else
        v26 = nil;
    end;

    p16.Beat = v26;
    p16.GroupHandles = {};
    AudioEngine.OwnCheckReset();
    AudioEngine.Lean.Own = p16.Counts;
    p16.RunLead = nil;

    if v21 then
        local success2, result2 = pcall(Instruments.Get, v21.Instrument);

        if success2 then
            if result2 == nil then
                success2 = false;
            else
                success2 = result2.Mono == true;
            end;
        end;

        p16.RunLead = AudioEngine.Lean.RunLead(success2, AudioEngine.Lean.Press(v25, Clock.AudioOffset), (math.max(p16.ArmLead, AudioEngine.OwnLead())));
        local KeepOwnSpares = AudioEngine.KeepOwnSpares;
        local Instrument = v21.Instrument;
        local v27;

        if AudioEngine.Lean.On then
            v27 = AudioEngine.Drums.OwnNeed(p19 or v21, p16.Plan.SecPerBeat, p16.RunLead);
        else
            v27 = nil;
        end;

        KeepOwnSpares(Instrument, 10, v27);
    end;
end;

function u1.RebindChart(p28, p29, p30) -- Line: 315
    -- upvalues: AudioEngine (copy)
    local v31 = tonumber(p30) or 1;

    for _, v in {
        p28.Hit,
        p28.Missed,
        p28.StandIn,
        p28.Cut,
        p28.AtPress,
        p28.OwnHandles,
        p28.ExprHandles
    } do
        local v32 = v;

        for i in v do
            if v31 <= i then
                v32[i] = nil;
            end;
        end;
    end;

    for i, v in p28.GroupHandles do
        if v31 <= i then
            local v33 = i;

            for _, v2 in v do
                if p28.ArmInfo[v2] or p28.Auto[v33] then
                    p28.ArmInfo[v2] = nil;
                    AudioEngine.Cancel(v2);
                end;
            end;

            p28.GroupHandles[v33] = nil;
        end;
    end;

    for i in p28.Auto do
        if v31 <= i then
            p28.Auto[i] = nil;
        end;
    end;

    p28.AutoLast = math.min(p28.AutoLast, v31 - 1);
    p28.Chart = p29;
    p28.ChordFirst = {};
    local v34 = {};

    for i, v in p29.Notes do
        if v.Chord then
            v34[v.Chord] = v34[v.Chord] or i;
            p28.ChordFirst[i] = v34[v.Chord];
        end;
    end;

    p28.GroupEvents = {};
    local v35 = p28.Plan.Parts[p28.MyChair];

    for _, v in not v35 and {} or v35.Events do
        local v36 = p29.Group[v.i] or 0;

        if v36 > 0 then
            local v37 = p28.GroupEvents[v36];

            if not v37 then
                v37 = {};
                p28.GroupEvents[v36] = v37;
            end;

            table.insert(v37, v);
        end;
    end;

    p28:ForgetSolos();
end;

function u1.ForgetSolos(p38) -- Line: 368
    p38.SilentOf = {};
    p38.SoloOf = {};
    p38.SoloTurns = nil;
end;

function u1.SetStandIn(p39, p40) -- Line: 375
    p39.StandIn[p40] = true;
    p39.Hit[p40] = true;
end;

function u1.SeekBeat(p41, p42) -- Line: 381
    for _, v in { p41.Plan.Parts, p41.Plan.Backing or {} } do
        for i, v2 in v do
            local Events = v2.Events;
            local v43 = 1;

            while v43 <= #Events and Events[v43].b < p42 - 1e-6 do
                v43 = v43 + 1;
            end;

            p41.Cursor[i] = v43;
        end;
    end;
end;

local u44 = {
    DRUMS = true,
    BASS = true,
    PIANO = true,
    BARI_1 = true,
    TROMBONE_1 = true,
    TROMBONE_4 = true,
    TRUMPET_1 = true,
    ALTO_LEAD = true
};
u1.THROUGH = u44;

function u1.SetSilent(p45, p46) -- Line: 407
    -- upvalues: AudioEngine (copy)
    if p46 and not p45.Silent then
        for _, v in p45.RemoteHeld do
            p45:EndSolo(v, AudioEngine.MixerNow());
        end;

        table.clear(p45.RemoteHeld);
        table.clear(p45.RemoteLast);
    end;

    p45.Silent = p46 and true or false;
    p45.Through = false;
end;

function u1.SetThrough(p47, p48) -- Line: 421
    p47.Through = p48 and true or false;
    p47.Silent = false;
end;

function u1.SetSoft(p49, p50, p51) -- Line: 426
    p49.Soft[p50] = p51 or nil;
end;

function u1.InSilent(p52, p53, p54) -- Line: 433
    -- upvalues: Charts (copy)
    local v55 = p52.SilentOf[p53];

    if v55 == nil then
        local v56, _, v57 = pcall(Charts.SoloLayout, p52.Plan, p53);
        v55 = (not v56 or type(v57) ~= "table") and {} or v57;
        p52.SilentOf[p53] = v55;
    end;

    for _, v in v55 do
        if v.StartBeat - 0.001 <= p54 and p54 < v.EndBeat - 0.001 then
            return true;
        end;
    end;

    return false;
end;

local function ownSolos(p58, p59) -- Line: 449
    -- upvalues: Charts (copy)
    local v60 = p58.SoloOf[p59];

    if v60 == nil then
        local success, result = pcall(Charts.SoloLayout, p58.Plan, p59);
        v60 = (not success or type(result) ~= "table") and {} or result;
        p58.SoloOf[p59] = v60;
    end;

    return v60;
end;

function u1.InSolo(p61, p62, p63) -- Line: 463
    -- upvalues: ownSolos (copy)
    for _, v in ownSolos(p61, p62) do
        if v.StartBeat - 0.001 <= p63 and p63 < v.EndBeat - 0.001 then
            return true;
        end;
    end;

    return false;
end;

function u1.SoloAt(p64, p65) -- Line: 475
    -- upvalues: SoloCast (copy), Charts (copy)
    local Plan = p64.Plan;
    local SoloTurns = p64.SoloTurns;

    if not SoloTurns or SoloTurns.Assignments ~= Plan.Assignments then
        SoloTurns = {
            Assignments = Plan.Assignments,
            List = {}
        };

        for i, v in Plan.Assignments or {} do
            local v66 = Plan.Slots and Plan.Slots[i];

            if v66 and not SoloCast.IsSealed(v) then
                for _, v2 in { v.Chair or false, v.Partner or false } do
                    if v2 then
                        local success, result = pcall(Charts.SoloLayout, Plan, v2);
                        local success2, result2 = pcall(Charts.ImprovWindows, Plan, v2);
                        local v67 = v2;

                        for _, v3 in { (not success or type(result) ~= "table") and {} or result, (not success2 or type(result2) ~= "table") and {} or result2 } do
                            for _, v4 in v3 do
                                if v4.Role ~= "Comp" and (v4.StartBeat < v66.EndBeat and v4.EndBeat > v66.StartBeat) then
                                    table.insert(SoloTurns.List, {
                                        StartBeat = v4.StartBeat,
                                        EndBeat = v4.EndBeat,
                                        Lift = v66.Lift,
                                        Chair = v67
                                    });
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        p64.SoloTurns = SoloTurns;
    end;

    for _, v in SoloTurns.List do
        if v.StartBeat - 0.001 <= p65 and p65 < v.EndBeat - 0.001 then
            return v;
        end;
    end;

    return nil;
end;

function u1.MySoloAt(p68, p69) -- Line: 509
    local MyChair = p68.MyChair;

    if not (MyChair and p68:SoloAt(p69)) then
        return false;
    end;

    for _, v in p68.SoloTurns.List do
        if v.Chair == MyChair and (v.StartBeat - 0.001 <= p69 and p69 < v.EndBeat - 0.001) then
            return true;
        end;
    end;

    return false;
end;

function u1.SoloMix(p70, p71, p72, p73, p74, p75) -- Line: 528
    -- upvalues: BandLevels (copy), AudioEngine (copy)
    local v76 = p70:SoloAt(p72);
    local Song = p70.Plan.Song;
    local Stage = BandLevels.Stage;
    local v77 = p70:SongMix(p71);
    local v78;

    if Song == nil then
        v78 = false;
    else
        v78 = Song.EncoreFor ~= nil;
    end;

    local v79 = Stage(p71, v77, v76 ~= nil, v78);

    if not v76 then
        return v79;
    end;

    local v80;

    if p74 == true then
        v80 = p70:InSolo(p71, p72);
    else
        v80 = false;
    end;

    local SoloLevel = AudioEngine.SoloLevel;
    local Lift = v76.Lift;
    local v81;

    if v80 then
        v81 = p75 == true;
    else
        v81 = v80;
    end;

    local v82 = not v80 and p70:MySoloAt(p72);

    return SoloLevel(p73, v80, Lift, v81, v82) * (v80 and 1 or v79);
end;

function u1.SoloLift(p83, p84, p85, p86) -- Line: 540
    -- upvalues: AudioEngine (copy)
    local v87 = p83:SoloAt(p84);

    if v87 then
        v87 = v87.Lift;
    end;

    return AudioEngine.SoloLevel(p85, true, v87, p86 == true);
end;

function u1.RemotePart(p88, p89) -- Line: 547
    -- upvalues: Charts (copy)
    local v90 = p88.RemoteMusician and p88.RemoteMusician(p89);

    if not v90 then
        p88.RemoteCharts[p89] = nil;

        return nil;
    end;

    local v91 = p88.Plan.Parts[p89];
    local v92 = p88.RemoteDiff[p89] or v90.Difficulty;
    local v93 = p88.RemoteCharts[p89];

    if v93 and (v93.Difficulty == v92 and (v93.Part == v91 and v93.Assignments == p88.Plan.Assignments)) then
        v93.FromT = v90.FromT;

        if v93.Chart then
            return v93;
        end;

        return nil;
    end;

    local v94 = {
        Difficulty = v92,
        Part = v91,
        Assignments = p88.Plan.Assignments,
        FromT = v90.FromT,
        Groups = {},
        First = {}
    };
    p88.RemoteCharts[p89] = v94;
    local success, result = pcall(p88.ChartFor or Charts.Build, p88.Plan, p89, v92);

    if not (success and v91) then
        return nil;
    end;

    v94.Chart = result;

    for _, v in v91.Events do
        local v95 = result.Group[v.i] or 0;

        if v95 > 0 then
            local v96 = v94.Groups[v95];

            if not v96 then
                v96 = {};
                v94.Groups[v95] = v96;
            end;

            table.insert(v96, v);
        end;
    end;

    return v94;
end;

function u1.RelaySolo(p97, p98, p99) -- Line: 582
    -- upvalues: ownSolos (copy)
    if not p97.RemoteMusician then
        return false;
    end;

    if #ownSolos(p97, p98) == 0 then
        return false;
    end;

    local v100 = p97:RemotePart(p98);

    if not v100 then
        return false;
    end;

    local v101 = v100.Chart.Group[p99.i] or 0;
    local v102;

    if v101 > 0 then
        v102 = v100.Chart.Notes[v101] or nil;
    else
        v102 = nil;
    end;

    local v103;

    if v102 == nil then
        v103 = false;
    else
        v103 = p97:InSolo(p98, v102.T / p97.Plan.SecPerBeat);

        if v103 then
            v103 = not (v100.FromT and v102.T < v100.FromT - 1e-6);
        end;
    end;

    return v103;
end;

function u1.ReplacePart(p104, p105, p106, p107) -- Line: 604
    -- upvalues: SoloTakeover (copy)
    local v108 = p104.Plan.Parts[p105];

    if v108 then
        v108 = v108.Events;
    end;

    p104.Cursor[p105] = SoloTakeover.ResumeIndex(v108, p104.Cursor[p105], p106.Events, p107);
    p104.Plan.Parts[p105] = p106;
    p104.SilentOf[p105] = nil;
    p104.SoloOf[p105] = nil;
end;

function u1.BeatToServer(p109, p110) -- Line: 612
    return p109.StartTime + p110 * p109.Plan.SecPerBeat;
end;

local function kitGain(p111, p112) -- Line: 616
    return p111.Kit and p112 == "DRUMS" and 0.85 or 0.9;
end;

function u1.SongMix(p113, p114) -- Line: 623
    local v115 = p113.Plan and p113.Plan.Song;

    if v115 then
        v115 = v115.Mix;
    end;

    if v115 then
        v115 = v115[p114];
    end;

    return type(v115) ~= "number" and 1 or math.clamp(v115, 0.25, 3);
end;

function u1.SongId(p116) -- Line: 632
    local v117 = p116.Plan and p116.Plan.Song;

    if v117 then
        v117 = v117.Id;
    end;

    return v117;
end;

function u1.OwnLevel(p118, p119) -- Line: 639
    -- upvalues: AudioEngine (copy)
    local v120 = p118.Plan and p118.Plan.Parts[p118.MyChair];

    if v120 then
        v120 = v120.Instrument;
    end;

    return AudioEngine.ChairLevel(p118.MyChair, v120, p119 == nil and true or p118:SoloAt(p119) ~= nil, p118:SongId(), true);
end;

function u1.RingKit(p121, p122, p123, p124) -- Line: 646
    -- upvalues: u10 (copy), AudioEngine (copy)
    local KitRing = p121.KitRing;
    local v125 = u10[p122];

    if v125 and KitRing[v125] then
        local v126 = {};

        for _, v in KitRing[v125] do
            local v127 = AudioEngine.NoteTimes(v);

            if v127 and p124 < v127 then
                table.insert(v126, v);
            else
                AudioEngine.Release(v, p124);
            end;
        end;

        if #v126 <= 0 then
            v126 = nil;
        end;

        KitRing[v125] = v126;
    end;

    local v128 = KitRing[p122];

    if not v128 then
        v128 = {};
        KitRing[p122] = v128;
    end;

    table.insert(v128, p123);
    local v129;

    if AudioEngine.DeviceTag() == "pc" then
        v129 = 3;
    else
        v129 = 2;
    end;

    while v129 < #v128 do
        AudioEngine.Release(table.remove(v128, 1), p124 + 0.1);
    end;
end;

local u130 = {
    HatClosed = "Hat",
    HatOpen = "Hat",
    HatPedal = "Hat",
    Ride = "Ride",
    RideBell = "Ride",
    Snare = "Snare",
    SnareGhost = "Snare",
    CrossStick = "Snare",
    BrushTap = "Snare"
};

function u1.ChokeBand(p131, p132, p133, p134, p135) -- Line: 679
    -- upvalues: AudioEngine (copy), u130 (copy)
    if not (p134 and (AudioEngine.Lean.On and (type(p132) == "string" and type(p133) == "string"))) then
        return;
    end;

    p131.BandRing = p131.BandRing or {};
    local v136 = p132 .. ":" .. (u130[p133] or p133);
    local v137 = p131.BandRing[v136];
    local v138;

    if v137 and v137 ~= p134 then
        v138 = AudioEngine.NoteTimes(v137);
    else
        v138 = nil;
    end;

    if v138 and p135 < v138 then
        AudioEngine.Lean.Choke(p134, v138);

        return;
    end;

    p131.BandRing[v136] = p134;

    if v138 then
        AudioEngine.Lean.Choke(v137, p135);
    end;
end;

function u1.HandOverBand(p139, p140, p141, p142) -- Line: 698
    -- upvalues: AudioEngine (copy)
    if not (p141 and AudioEngine.Lean.On) then
        return;
    end;

    p139.BandLast = p139.BandLast or {};
    local v143 = p139.BandLast[p140];
    p139.BandLast[p140] = p141;

    if v143 and v143 ~= p141 then
        AudioEngine.Lean.HandOver(v143, p142);
    end;
end;

function u1.Update(p144) -- Line: 710
    -- upvalues: AudioEngine (copy), Clock (copy), Instruments (copy), u44 (copy), trackHook (copy), u4 (copy), u1 (copy), Config (copy), Articulation (copy)
    if p144.Stopped or not AudioEngine.Ready then
        return;
    end;

    local v145 = AudioEngine.MixerNow();
    local SecPerBeat = p144.Plan.SecPerBeat;
    local v146 = p144:SongId();

    if not (p144.Silent or p144.Through) then
        AudioEngine.OwnKeys.Step(v146, (v145 - Clock.MixerAt(p144.StartTime)) / SecPerBeat, v145);
    end;

    p144:StepDuet();
    p144:StepSolo(Clock.MixerNow());

    for i, v in AudioEngine.Lean.Order(p144.Plan.Parts, p144.MyChair, AudioEngine.NotePrio) do
        local Events = v.Events;
        local v147 = p144.Cursor[i];
        local v148 = i == p144.MyChair;
        local v149 = Instruments.Get(v.Instrument);
        local v150 = not p144.Spatial and "Band2D" or i;
        local v151 = v148 and "Mine" or v150;
        local v152 = AudioEngine.ChairGain(i, false, v.Instrument);
        local v153 = AudioEngine.ChairGain(i);
        local v154;

        if v148 then
            v154 = AudioEngine.ChairGain(i, true, v.Instrument);
        else
            v154 = v152;
        end;

        local v155 = AudioEngine.BandLead();

        if v148 and (p144.LiveOwn and p144.Chart) then
            v155 = math.max(p144.ArmLead, v155);
        end;

        local v156 = v145 + v155;
        local v157, v158;

        if v148 and AudioEngine.DeviceTag() ~= "pc" then
            v156 = v145 + (p144.RunLead or math.max(p144.ArmLead, AudioEngine.OwnLead()));
            v157 = i;
            v158 = v;
        elseif v148 then
            local v159 = v145 + AudioEngine.OwnLead();
            v156 = math.max(v156, v159);
            v157 = i;
            v158 = v;
        else
            v157 = i;
            v158 = v;
        end;

        while v147 <= #Events do
            local v160 = Events[v147];
            local v161 = p144.StartTime + v160.b * SecPerBeat;
            local v162 = Clock.MixerAt(v161);

            if v156 < v162 then
                break;
            end;

            v147 = v147 + 1;
            p144.Cursor[v157] = v147;

            if not (p144.Silent or p144.Muted[v157] and not v148 or p144.Through and not u44[v157]) then
                if v148 or not (p144.Cover and trackHook(p144, "Cover", v157, v160, v162)) then
                    local v163, v164, v165, v166, v167, v168;
                    local v169 = 0;

                    while true do
                        if v169 == 0 then
                            v169 = -1;
                            v164 = 1;
                            v163 = nil;
                            v165 = false;
                            v166 = false;
                            v167 = false;

                            if not (v148 and p144.Chart) then
                                if u1.HearMistakes and (p144.Soft[v157] and not (p144:InSilent(v157, v160.b) or p144:InSolo(v157, v160.b))) then
                                    v168 = v151;
                                    v164 = 0.35;
                                else
                                    v168 = v151;
                                end;

                                v169 = 2;
                                continue;
                            end;

                            v163 = p144.Chart.Group[v160.i] or 0;

                            if v163 == 0 then
                                v169 = 5;
                                continue;
                            end;

                            if p144.StandIn[v163] then
                                v168 = v151;
                                v169 = 2;
                                continue;
                            end;

                            if not (p144.Cut[v163] or (p144.AtPress[v163] or (p144.Auto[v163] or "On") ~= "On")) then
                                v169 = 1;
                                continue;
                            end;

                            v169 = 4;
                            continue;
                        elseif v169 == 1 then
                            v169 = -1;

                            if p144.TrackOwn and not (p144.Auto[v163] or (p144.Hit[v163] or (p144.GroupHandles[v163] or not trackHook(p144, "TrackOwn", v163, v160, v162)))) then
                                v169 = 3;
                                continue;
                            end;

                            v165 = true;
                            v166 = not p144.Hit[v163];
                            v167 = p144.LiveOwn;

                            if v167 then
                                if v166 then
                                    v167 = not p144.Auto[v163];
                                else
                                    v167 = v166;
                                end;
                            end;

                            v168 = v151;
                            v169 = 2;
                            continue;
                        elseif v169 == 2 then
                            v169 = -1;

                            if v148 or not p144:RelaySolo(v157, v160) then
                                local v170 = v160.d * SecPerBeat;
                                local v171;

                                if v168 == "Mine" then
                                    v171 = false;
                                else
                                    v171 = p144:InSolo(v157, v160.b);
                                end;

                                local v172;

                                if v171 then
                                    v172 = v160.solo == true;
                                else
                                    v172 = v171;
                                end;

                                local v173;

                                if v168 == "Mine" then
                                    v173 = false;
                                else
                                    v173 = v172 or p144:SoloAt(v160.b) ~= nil;
                                end;

                                local v174;

                                if v168 == "Mine" then
                                    v174 = v154;
                                elseif v173 then
                                    v174 = v153;
                                else
                                    v174 = v152;
                                end;

                                local v175 = (v160.v or 0.7) * v174 * v164;
                                local v176;

                                if v171 then
                                    v176 = v160.bg == true;
                                else
                                    v176 = v171;
                                end;

                                local v177;

                                if v168 == "Mine" then
                                    v177 = AudioEngine.ChairLevel(v157, v158.Instrument, p144:SoloAt(v160.b) ~= nil, v146, true);
                                elseif v176 then
                                    v177 = AudioEngine.SoloLevel(v158.Instrument, true, (p144:SoloAt(v160.b) or {}).Lift) * (Config.Audio.SoloMix.CompShare or 0.8);
                                else
                                    v177 = p144:SoloMix(v157, v160.b, v158.Instrument, v160.solo, v160.h ~= nil) * AudioEngine.ChairLevel(v157, v158.Instrument, v173, v146);
                                end;

                                local v178 = v177 * ((v172 or v176) and 1 or p144:SongMix(v157));
                                local v179 = nil;
                                local v180 = false;

                                if v160.p then
                                    local v181 = nil;
                                    local v182;

                                    if v148 then
                                        if v163 then
                                            if v163 > 0 then
                                                v182 = p144.Chart.Notes[v163];
                                            else
                                                v182 = false;
                                            end;
                                        else
                                            v182 = v163;
                                        end;
                                    else
                                        v182 = v148;
                                    end;

                                    local v183;

                                    if v160.x == nil then
                                        v183 = false;
                                    else
                                        v183 = v182 and v182.Expr and v182.ExprEv == v160.i;
                                    end;

                                    if not v183 then
                                        if v165 then
                                            if v182 then
                                                v182 = v160.b * SecPerBeat - v182.T <= 0.05;
                                            end;
                                        else
                                            v182 = v165;
                                        end;

                                        v181 = Articulation.Of(Events, v147 - 1, SecPerBeat, v157, v149, v148, v182);
                                    end;

                                    v179 = AudioEngine.Note(v158.Instrument, v160.p, v162, v170, v175, v168, v181, v157, v171, v178, v167);

                                    if v183 and v179 then
                                        p144.ExprHandles[v163] = { v179, v160.xp };
                                        v180 = true;
                                    end;

                                    if v179 and (v149.Mono and v168 ~= "Mine") then
                                        p144:HandOverBand(v157, v179, v162);
                                    end;
                                elseif v160.h then
                                    local v184 = v168 == "Mine";
                                    local v185, v186 = p144.Drums:Stroke(p144.Plan, v157, v158, v160, v184);
                                    local v187 = v186 and (1 / 0) or v170;
                                    local v188;

                                    if v184 then
                                        v188 = nil;
                                    else
                                        v188 = v187 + 0.25;
                                    end;

                                    v179 = AudioEngine.Hit(v160.h, v162, v188, v175, v168, 1, (v149.Kit and v157 == "DRUMS" and 0.85 or 0.9) * v178, v157, v171, v167, v185);

                                    if v179 and (v184 and not v167) then
                                        p144:RingKit(v160.h, v179, v162);
                                    elseif v179 and not v184 then
                                        p144:ChokeBand(v157, v160.h, v179, v162);

                                        if v186 then
                                            p144.Drums:Ring(v157, v160.h, v179, v162);
                                        end;
                                    end;
                                end;

                                if v179 and v167 then
                                    AudioEngine.SetGain(v179, 0);
                                    local v189 = p144.Chart.Notes[v163];
                                    p144.ArmInfo[v179] = {
                                        At = v162,
                                        End = v162 + v170 + AudioEngine.NoteTail(v179),
                                        Rel = math.max(0, v160.b * SecPerBeat - (not v189 and 0 or v189.T)),
                                        Kit = v160.h,
                                        Flick = v180
                                    };
                                    local Counts = p144.Counts;
                                    Counts.Armed = Counts.Armed + 1;
                                elseif v179 and (v165 and (p144.LiveOwn or p144.OwnOn)) then
                                    AudioEngine.OwnExpect(v179, v162);
                                end;

                                if v179 and v165 then
                                    local v190 = p144.OwnHandles[v163];

                                    if not v190 then
                                        v190 = {};
                                        p144.OwnHandles[v163] = v190;
                                    end;

                                    table.insert(v190, v179);

                                    if v166 then
                                        local v191 = p144.GroupHandles[v163];

                                        if not v191 then
                                            v191 = {};
                                            p144.GroupHandles[v163] = v191;
                                        end;

                                        table.insert(v191, v179);

                                        if not (p144.OwnOn or p144.LiveOwn) then
                                            AudioEngine.SetGain(v179, 0);
                                        end;
                                    end;
                                end;

                                p144.Activity[v157] = math.max(p144.Activity[v157] or 0, v161 + v170);
                            end;

                            v169 = 4;
                            continue;
                        elseif v169 == 3 then
                            v169 = -1;
                            p144.Auto[v163] = "Track";

                            for _, v2 in p144.GroupEvents[v163] or { v160 } do
                                p144.Activity[v157] = math.max(p144.Activity[v157] or 0, p144.StartTime + (v2.b + v2.d) * SecPerBeat);
                            end;

                            v169 = 4;
                            continue;
                        elseif v169 == 4 then
                            v169 = -1;
                            v169 = 6;
                            continue;
                        elseif v169 == 5 then
                            v169 = -1;

                            if not (p144.TrackOwn and trackHook(p144, "TrackOwn", 0, v160, v162)) then
                                if p144:InSilent(v157, v160.b) then
                                    v168 = v150;
                                else
                                    v164 = u4;
                                    v168 = v151;
                                end;

                                v169 = 2;
                                continue;
                            end;

                            p144.Activity[v157] = math.max(p144.Activity[v157] or 0, v161 + v160.d * SecPerBeat);
                            v169 = 6;
                            continue;
                        elseif v169 == 6 then
                            v169 = -1;
                            break;
                        else
                            break;
                        end;
                    end;
                else
                    p144.Activity[v157] = math.max(p144.Activity[v157] or 0, v161 + v160.d * SecPerBeat);
                end;
            end;
        end;

        p144.Cursor[v157] = v147;
    end;

    p144:PlayBacking(v145);
    p144:StepOwn(v145);
end;

function u1.PlayBacking(p192, p193) -- Line: 911
    -- upvalues: AudioEngine (copy), Instruments (copy), Clock (copy)
    local SecPerBeat = p192.Plan.SecPerBeat;
    local v194 = p193 + AudioEngine.BandLead();

    for i, v in p192.Plan.Backing or {} do
        local Events = v.Events;
        local v195 = p192.Cursor[i] or 1;
        local v196 = Instruments.Get(v.Instrument);
        local v197, v198;

        if p192.Spatial then
            v197 = i;
            v198 = "DRUMS";
        else
            v197 = i;
            v198 = "Band2D";
        end;

        while v195 <= #Events do
            local v199 = Events[v195];
            local v200 = Clock.MixerAt(p192.StartTime + v199.b * SecPerBeat);

            if v194 < v200 then
                break;
            end;

            v195 = v195 + 1;
            p192.Cursor[v197] = v195;

            if not (p192.Silent or (p192.Through or (p192.Muted[v197] or not v199.h))) then
                local v201 = (v196.Kit and v197 == "DRUMS" and 0.85 or 0.9) * p192:SoloMix(v197, v199.b, v196.Id, false, true) * p192:SongMix(v197);
                p192:ChokeBand(v197, v199.h, AudioEngine.Hit(v199.h, v200, v199.d * SecPerBeat + 0.25, v199.v or 0.7, v198, 1, v201, v197, false), v200);
            end;
        end;

        p192.Cursor[v197] = v195;
    end;
end;

function u1.ReleaseOwn(p202, p203) -- Line: 940
    -- upvalues: AudioEngine (copy)
    p202.NextOwn = nil;
    local v204 = {};

    for _, v in p202.LastOwn do
        for _, v2 in v do
            local v205, v206 = AudioEngine.NoteTimes(v2);

            if v205 and (p202.Beat and p203 < v205) then
                table.insert(v204, v2);
                p202.NextOwn = math.min(p202.NextOwn or v205, v205);
            elseif v205 and (v206 == nil or p203 < v206) then
                local Counts = p202.Counts;
                Counts.Clipped = Counts.Clipped + (p203 - v205 < 0.04 and 1 or 0);
                AudioEngine.Release(v2, p203);
            end;
        end;
    end;

    p202.LastOwn = #v204 > 0 and { v204 } or {};
end;

function u1.TakeOwn(p207, p208) -- Line: 959
    -- upvalues: AudioEngine (copy)
    local NextOwn = p207.NextOwn;

    for _, v in not NextOwn and {} or p208 do
        local v209, v210 = AudioEngine.NoteTimes(v);

        if v209 and (v209 < NextOwn and (v210 == nil or NextOwn < v210)) then
            local Counts = p207.Counts;
            Counts.Clipped = Counts.Clipped + (NextOwn - v209 < 0.04 and 1 or 0);
            AudioEngine.Release(v, NextOwn);
        end;
    end;

    p207.NextOwn = nil;
    table.insert(p207.LastOwn, p208);
end;

function u1.StepOwn(p211, p212) -- Line: 973
    -- upvalues: OwnBeat (copy)
    local v213 = p212 - (p211.StepAt or p212);
    p211.StepAt = p212;

    if not (p211.Beat and (p211.Beat.On and (p211.Chart and not p211.Silent))) then
        return;
    end;

    local v214 = {};

    for i, v in p211.GroupHandles do
        if not (p211.Hit[i] or (p211.Cut[i] or p211.Auto[i])) then
            local v215 = v;
            local v216 = i;
            local v217 = (1 / 0);

            for _, v2 in v do
                local v218 = p211.ArmInfo[v2];

                if v218 then
                    v217 = math.min(v217, v218.At - v218.Rel);
                end;
            end;

            if OwnBeat.Due(p211.Beat, v217 - p212, p211.SoloFrame, v213) then
                table.insert(v214, { v216, v215, v217 });
            end;
        end;
    end;

    if #v214 > 1 then
        table.sort(v214, function(p219, p220) -- Line: 994
            return p219[3] < p220[3];
        end);
    end;

    for _, v in v214 do
        p211:AutoGroup(v[1], v[2], v[3]);
    end;
end;

function u1.AutoGroup(p221, p222, p223, p224) -- Line: 1004
    -- upvalues: Instruments (copy), AudioEngine (copy), Articulation (copy)
    local v225 = p221.Plan.Parts[p221.MyChair];
    local v226 = Instruments.Get(v225.Instrument);
    p221.Auto[p222] = "On";
    p221.AutoLast = math.max(p221.AutoLast, p222);
    p221.AutoAt = p224;
    local Counts = p221.Counts;
    Counts.OnBeat = Counts.OnBeat + 1;

    if v226.Mono then
        p221:ReleaseOwn(p224);
    end;

    for _, v in p223 do
        local v227 = p221.ArmInfo[v];
        p221.ArmInfo[v] = nil;

        if v227 then
            AudioEngine.Fire(v, 1, v227.At);
            local v228 = p221.Chart.Notes[p222];

            if v227.Flick and (v228.Expr == "Gliss" and p221.LiveDelay > 0.15) then
                AudioEngine.Shape(v, Articulation.Of(v225.Events, v228.ExprEv, p221.Plan.SecPerBeat, p221.MyChair, v226, true, v227.Rel <= 0.05), v227.At);
                p221.ExprHandles[p222] = { false };
                v227.Flick = false;
            end;

            if v227.Kit then
                p221:RingKit(v227.Kit, v, v227.At);
            else
                AudioEngine.Release(v, v227.End + (not v227.Flick and 0 or p221.LiveDelay));
            end;

            AudioEngine.OwnExpect(v, v227.At);
        end;
    end;

    p221:OwnSounds(p222, p221.OwnHandles[p222] or {}, v226, false);
end;

function u1.HushAuto(p229, p230, p231) -- Line: 1040
    -- upvalues: AudioEngine (copy)
    p229.Auto[p230] = "Gone";
    local Counts = p229.Counts;
    Counts.Hushed = Counts.Hushed + 1;
    local v232 = AudioEngine.MixerNow();
    local v233 = false;

    for _, v in p229.GroupHandles[p230] or {} do
        local v234, v235 = AudioEngine.NoteTimes(v);

        if v234 and v234 < v232 then
            p229.Auto[p230] = "Heard";
        end;

        if p231 and (v234 and (v234 < v232 and (v235 and (v232 + 0.06 < v235 and AudioEngine.Detune(v, -0.6))))) then
            AudioEngine.Release(v, (math.min(v235, v232 + 0.18)));
            v233 = true;
        else
            AudioEngine.Release(v, v232 + 0.004);
        end;
    end;

    local OwnHandles = p229.OwnHandles;
    p229.GroupHandles[p230] = nil;
    OwnHandles[p230] = nil;

    return v233;
end;

function u1.PlayGroup(p236, p237, p238, p239) -- Line: 1064
    -- upvalues: Instruments (copy), AudioEngine (copy), Clock (copy), OwnBeat (copy), Articulation (copy), u5 (copy)
    local v240 = p236.GroupEvents[p237];
    local v241 = p236.Chart and p236.Chart.Notes[p237];
    local v242 = p236.Plan.Parts[p236.MyChair];

    if not (v240 and (v241 and (v242 and not (p236.Stopped or p236.Silent)))) then
        return;
    end;

    local v243 = Instruments.Get(v242.Instrument);
    local SecPerBeat = p236.Plan.SecPerBeat;
    local v244 = AudioEngine.MixerNow() + 0.004;
    local v245 = AudioEngine.ChairGain(p236.MyChair, true, v242.Instrument);
    local v246 = p236:SongMix(p236.MyChair);
    local v247 = p238 == "Miss";
    local v248 = v247 or p238 == "Crack";

    if v243.Mono and not v247 then
        p236:ReleaseOwn(v244);
    end;

    local v249 = Clock.ServerNow();
    local v250 = Clock.MixerAt(p236.StartTime + v241.T);
    local v251 = 0;
    local v252 = {};

    for i, v in v240 do
        local math_max_ret = math.max(0, v.b * SecPerBeat - v241.T);

        if not (v248 and math_max_ret > 0.05 or p239 and p239 <= v.i) then
            v251 = v251 + 1;
            local v253;

            if v248 then
                v253 = v244 + math_max_ret;
            else
                local v254 = v250 + OwnBeat.Place(math_max_ret, v244 - v250);
                v253 = math.max(v244, v254);
            end;

            local v255 = v.d * SecPerBeat;
            local v256 = (v.v or 0.7) * v245;
            local v257 = v246 * p236:OwnLevel(v.b);
            local v258 = nil;

            if v.p then
                local p = v.p;
                local v259;

                if v248 or v.x and (v241.Expr and v241.ExprEv == v.i) or v242.Events[v.i] ~= v then
                    v259 = nil;
                else
                    v259 = Articulation.Of(v242.Events, v.i, SecPerBeat, p236.MyChair, v243, true, math_max_ret <= 0.05);
                end;

                if v248 then
                    p = p - (v247 and 0.6 or 0.45);

                    if v247 then
                        v255 = 0.18;
                    else
                        v255 = math.min(v255, 0.3);
                    end;
                elseif v243.Mono and v240[i + 1] then
                    local v260 = v240[i + 1];
                    local v261 = v250 + OwnBeat.Place(math.max(0, v260.b * SecPerBeat - v241.T), v244 - v250);
                    local v262 = math.max(v244, v261) - v253;

                    if v262 > 0.02 then
                        local v263 = v262 + math.max(0, (v.b + v.d - v260.b) * SecPerBeat);
                        v255 = math.min(v255, v263);
                    end;
                end;

                if math_max_ret < 0.15 then
                    v255 = v255 + (AudioEngine.DeviceTag() == "pc" and 0.15 or 0);
                end;

                v258 = AudioEngine.Note(v242.Instrument, p, v253, v255, v256, "Mine", v259, nil, nil, (not v248 and 1 or u5) * v257);

                if v258 and (not v248 and (v.x and (v241.Expr and v241.ExprEv == v.i))) then
                    p236.ExprHandles[p237] = { v258, v.xp };
                end;
            elseif v.h then
                local v264;

                if v248 then
                    v264 = v255 + 0.25;
                else
                    v264 = nil;
                end;

                v258 = AudioEngine.Hit(v.h, v253, v264, v256, "Mine", 1, (v243.Kit and p236.MyChair == "DRUMS" and 0.85 or 0.9) * (not v248 and 1 or u5) * v257);

                if v258 and not v248 then
                    p236:RingKit(v.h, v258, v253);
                end;
            end;

            if v258 then
                table.insert(v252, v258);

                if not v248 then
                    AudioEngine.OwnExpect(v258, v253);
                end;
            end;

            p236.Activity[p236.MyChair] = math.max(p236.Activity[p236.MyChair] or 0, v249 + math_max_ret + v255);
        end;
    end;

    p236:OwnSounds(p237, v252, v243, v247);
    local Counts = p236.Counts;

    if v247 then
        Counts.Flubbed = Counts.Flubbed + 1;
    elseif v248 then
        Counts.Cracked = Counts.Cracked + 1;
    else
        Counts.Played = Counts.Played + 1;
    end;

    Counts.Notes = Counts.Notes + #v252;
    Counts.Dropped = Counts.Dropped + (v251 - #v252);
end;

function u1.OwnSounds(p265, p266, p267, p268, p269) -- Line: 1148
    p265.OwnHandles[p266] = p267;

    if not p268.Mono then
        return;
    end;

    if p269 then
        table.insert(p265.LastOwn, p267);

        return;
    end;

    p265:TakeOwn(p267);
end;

function u1.RaiseGroup(p270, p271, p272, p273) -- Line: 1164
    -- upvalues: AudioEngine (copy), Instruments (copy), OwnBeat (copy), u5 (copy)
    local v274 = p270.GroupHandles[p271];
    p270.GroupHandles[p271] = nil;
    local v275 = {};
    local v276 = nil;

    for _, v in v274 or {} do
        local v277 = p270.ArmInfo[v];

        if v277 and AudioEngine.NoteTimes(v) then
            table.insert(v275, v);
            v276 = math.min(v276 or (1 / 0), v277.At - v277.Rel);
        end;
    end;

    local v278 = p272 == "Miss";
    local v279 = v278 or p272 == "Crack";

    if #v275 == 0 then
        local v280 = p270.GroupEvents[p271];
        local v281 = p270.Cursor[p270.MyChair] or 1;
        local v282;

        if p270.Beat == nil or (p272 ~= "Hit" or v280 == nil) then
            v282 = false;
        else
            v282 = v280[1].i < v281;
        end;

        p270.AtPress[p271] = not v282 and true or nil;
        local Counts = p270.Counts;
        Counts.AtPress = Counts.AtPress + 1;

        if not v282 then
            v281 = nil;
        end;

        p270:PlayGroup(p271, p272, v281);

        return;
    end;

    local v283 = Instruments.Get(p270.Plan.Parts[p270.MyChair].Instrument);
    local v284 = AudioEngine.MixerNow();
    local v285 = v284 - v276;

    if p270.Beat and p272 == "Hit" then
        v285 = OwnBeat.Shift(v285, p273 or 0);
        local Counts = p270.Counts;
        Counts.Early = Counts.Early + (v285 < 0 and 1 or 0);
    end;

    if v283.Mono and not v278 then
        p270:ReleaseOwn((math.max(v284 + 0.004, v276 + v285)));
    end;

    local v286 = {};

    for i, v in v275 do
        local v287 = p270.ArmInfo[v];
        p270.ArmInfo[v] = nil;

        if v279 and v287.Rel > 0.05 then
            AudioEngine.Cancel(v);
        else
            local v288 = v276 + OwnBeat.Place(v287.Rel, v285);
            local math_max_ret = math.max(v284, v288);
            local v289;

            if v279 then
                v289 = u5;

                if not v283.Kit then
                    AudioEngine.Detune(v, v278 and -0.6 or -0.45);
                end;
            else
                v289 = 1;
            end;

            AudioEngine.Fire(v, v289, math_max_ret);

            if v287.Kit and not v279 then
                p270:RingKit(v287.Kit, v, math_max_ret);
            else
                local v290 = v287.End - v287.At;
                local v291;

                if v283.Mono and (not v279 and v275[i + 1]) then
                    v291 = p270.ArmInfo[v275[i + 1]];
                else
                    v291 = nil;
                end;

                if v291 then
                    local v292 = v276 + OwnBeat.Place(v291.Rel, v285);
                    local v293 = math.max(v284, v292) - math_max_ret;

                    if v293 > 0.02 then
                        local v294 = v293 + math.max(0, v287.End - v291.At);
                        v290 = math.min(v290, v294);
                    end;
                end;

                local Release = AudioEngine.Release;

                if v278 then
                    v290 = 0.18;
                elseif v279 then
                    v290 = math.min(v290, 0.3);
                end;

                Release(v, math_max_ret + v290);
            end;

            table.insert(v286, v);

            if not v279 then
                AudioEngine.OwnExpect(v, math_max_ret);
            end;
        end;
    end;

    p270:OwnSounds(p271, v286, v283, v278);
    local Counts = p270.Counts;

    if v278 then
        Counts.Flubbed = Counts.Flubbed + 1;
    elseif v279 then
        Counts.Cracked = Counts.Cracked + 1;
    else
        Counts.Played = Counts.Played + 1;
    end;

    Counts.Raised = Counts.Raised + #v286;
    Counts.Notes = Counts.Notes + #v286;
end;

function u1.DropGroup(p295, p296) -- Line: 1247
    -- upvalues: AudioEngine (copy)
    for _, v in p295.GroupHandles[p296] or {} do
        if p295.ArmInfo[v] then
            p295.ArmInfo[v] = nil;
            AudioEngine.Cancel(v);
        end;
    end;

    p295.GroupHandles[p296] = nil;
    p295.OwnHandles[p296] = nil;
end;

function u1.OnHit(p297, p298, p299) -- Line: 1261
    -- upvalues: OwnBeat (copy), trackHook (copy), AudioEngine (copy)
    local v300 = p297.ChordFirst[p298] or p298;

    if p297.Hit[v300] then
        return;
    end;

    p297.Hit[v300] = true;

    if p297.StandIn[v300] then
        return;
    end;

    p297:SendSolo("h", p299, v300);

    if not p297.LiveOwn then
        local Counts = p297.Counts;
        Counts.Played = Counts.Played + 1;

        if not p297.OwnOn then
            p297.OwnOn = true;

            for i, v in p297.GroupHandles do
                if v300 <= i then
                    for _, v2 in v do
                        AudioEngine.SetGain(v2, 1);
                    end;
                end;
            end;
        end;

        p297.GroupHandles[v300] = nil;

        return;
    end;

    local v301 = p297.Chart and p297.Chart.Notes[v300];
    local v302 = not (v301 and p299) and 0 or p299 - v301.T;
    local v303 = p297.Auto[v300];

    if p297.Beat then
        OwnBeat.Judged(p297.Beat, true);
    end;

    if v303 == "Track" then
        if p297.TrackHeard and trackHook(p297, "TrackHeard", v300) then
            local Counts = p297.Counts;
            Counts.Played = Counts.Played + 1;

            return;
        end;

        p297.Auto[v300] = nil;
        v303 = nil;
    end;

    if v303 ~= "On" then
        if v303 == "Heard" then
            p297.Cut[v300] = true;
            p297:DropGroup(v300);

            return;
        end;

        if not (p297.Beat and (v300 < p297.AutoLast and AudioEngine.MixerNow() > p297.AutoAt - 0.03)) then
            p297:RaiseGroup(v300, "Hit", v302);

            return;
        end;

        p297.Cut[v300] = true;
        p297:DropGroup(v300);

        return;
    end;

    local Counts = p297.Counts;
    Counts.Played = Counts.Played + 1;
    Counts.Notes = Counts.Notes + #(p297.GroupHandles[v300] or {});
    local Auto = p297.Auto;
    p297.GroupHandles[v300] = nil;
    Auto[v300] = nil;
end;

function u1.CutOwn(p304, p305) -- Line: 1326
    -- upvalues: AudioEngine (copy)
    p304.Cut[p305] = true;
    p304.OwnOn = false;
    local Counts = p304.Counts;
    Counts.Cut = Counts.Cut + 1;
    local v306 = AudioEngine.MixerNow() + 0.004;

    for _, v in p304.GroupHandles[p305] or {} do
        AudioEngine.Release(v, v306);
    end;

    p304.GroupHandles[p305] = nil;
    p304.OwnHandles[p305] = nil;

    for i, v in p304.GroupHandles do
        if p305 < i then
            for _, v2 in v do
                AudioEngine.SetGain(v2, 0);
            end;
        end;
    end;
end;

function u1.OnLetGo(p307, p308) -- Line: 1349
    -- upvalues: trackHook (copy), AudioEngine (copy)
    local v309 = p307.ChordFirst[p308] or p308;
    p307.Cut[v309] = true;

    if p307.TrackLetGo then
        trackHook(p307, "TrackLetGo", v309);
    end;

    p307:SendSolo("o", nil, v309);
    local v310 = p307.OwnHandles[v309];

    if not v310 then
        return;
    end;

    local v311 = AudioEngine.MixerNow() + 0.004;

    for _, v in v310 do
        AudioEngine.Release(v, v311);
    end;

    p307.OwnHandles[v309] = nil;
    local Counts = p307.Counts;
    Counts.LetGo = Counts.LetGo + 1;
end;

function u1.Express(p312, p313) -- Line: 1369
    -- upvalues: AudioEngine (copy)
    local v314 = p312.Chart and p312.Chart.Notes[p313];
    local v315 = p312.ExprHandles[p313];

    if not (v314 and (v314.Expr and v315)) then
        return false;
    end;

    p312.ExprHandles[p313] = nil;
    p312:SendSolo("x", nil, p313);

    return not v315[1] and true or AudioEngine.Express(v315[1], v314.Expr, v315[2] or v314.ExprSemis);
end;

function u1.OnMiss(p316, p317, p318, p319) -- Line: 1387
    -- upvalues: OwnBeat (copy), trackHook (copy), u1 (copy)
    local v320 = p316.ChordFirst[p317] or p317;
    local v321 = p316.Missed[v320] == true;
    local Missed = p316.Missed;
    p316.Missed[p317] = true;
    Missed[v320] = true;

    if v321 and not p318 then
        return;
    end;

    if not (p316.Hit[v320] or p316.StandIn[v320]) then
        if p316.Beat and not v321 then
            OwnBeat.Judged(p316.Beat, false);
        end;

        if p318 then
            p316:SendSolo("c", p319, v320);
        end;

        if p316.LiveOwn then
            p316.Cut[v320] = true;
        elseif not p316.Cut[v320] then
            p316:CutOwn(v320);
        end;

        if p316.Auto[v320] == "Track" then
            p316.Auto[v320] = p316.TrackMiss and (trackHook(p316, "TrackMiss", v320, p318 == true) == "Heard" and "Heard" or "Gone") or "Gone";
        end;

        local v322 = not u1.HearMistakes or p316:Splat(p317, v320);
        local v323;

        if p316.Auto[v320] == "On" then
            v323 = p316:HushAuto(v320, not v322 and not p318);
        else
            v323 = false;
        end;

        if v322 then
            p316:DropGroup(v320);
        elseif v323 then
            p316.MistakeAt[p316.MyChair] = os.clock();
            local Counts = p316.Counts;
            Counts.Flubbed = Counts.Flubbed + 1;
        elseif p318 then
            if p316.LiveOwn then
                p316:RaiseGroup(v320, "Crack");
            else
                p316:PlayGroup(v320, "Crack");
            end;
        else
            p316:SoundMiss(v320);
        end;

        p316:SendMistake(p318 and "crack" or "miss");
    end;
end;

function u1.OwnVelocities(p324, p325) -- Line: 1430
    local v326 = p325 and p324.Chart and p324.Chart.Notes[p325];
    local v327 = {};

    if v326 then
        for _, v in p324.GroupEvents[p325] or {} do
            if v.b * p324.Plan.SecPerBeat - v326.T <= 0.05 then
                table.insert(v327, v.v or 0.7);
            end;
        end;
    end;

    return v327;
end;

function u1.OwnMistake(p328, p329, p330) -- Line: 1445
    -- upvalues: MistakeMix (copy), u5 (copy), AudioEngine (copy)
    local v331, v332 = MistakeMix.Level(p328:OwnVelocities(p329), u5, p330 and 1.4 or 1.5, not p330);
    local v333 = p328.Plan and p328.Plan.Parts[p328.MyChair];
    local v334 = p328.Chart and p328.Chart.Notes[p329];

    if v333 then
        v333 = v333.Instrument;
    end;

    local v335 = v331 * AudioEngine.ChairGain(p328.MyChair, true, v333);

    if v334 then
        v334 = v334.T / p328.Plan.SecPerBeat;
    end;

    return v335, v332 * p328:OwnLevel(v334);
end;

function u1.Splat(p336, p337, p338) -- Line: 1454
    -- upvalues: Chairs (copy), AudioEngine (copy)
    local v339 = p336.Chart and p336.Chart.Notes[p337];
    local v340 = Chairs.ById[p336.MyChair];

    if not (v339 and (v339.Solo or v339.Acc) and (v340 and (v340.Section == "Trumpets" or v340.Section == "Trombones"))) then
        return false;
    end;

    local os_clock_ret = os.clock();

    if os_clock_ret - p336.LastFlub < 4 or math.random() > 0.2 then
        return false;
    end;

    p336.LastFlub = os_clock_ret;
    local v341, v342 = p336:OwnMistake(p338, false);

    return AudioEngine.MistakeNoise("Brass", AudioEngine.MixerNow() + 0.004, (0.5 * v342 * v341 ^ 1.5) ^ 0.7142857142857143, "Mine", p336.MyChair) ~= nil;
end;

function u1.SoundMiss(p343, p344) -- Line: 1473
    -- upvalues: AudioEngine (copy), Instruments (copy), u9 (copy)
    local v345 = p343.Plan.Parts[p343.MyChair];
    local os_clock_ret = os.clock();

    if not v345 or (p343.Stopped or (p343.Silent or (not AudioEngine.Ready or os_clock_ret - (p343.MistakeAt[p343.MyChair] or -1) < 0.15))) then
        p343:DropGroup(p344);

        return;
    end;

    p343.MistakeAt[p343.MyChair] = os_clock_ret;
    local v346 = Instruments.Get(v345.Instrument);

    if not v346.Kit then
        p343:RaiseGroup(p344, "Miss");

        return;
    end;

    p343:DropGroup(p344);
    local v347, v348 = p343:OwnMistake(p344, true);
    local v349;

    if v346.Family == "Drums" then
        v349 = u9[math.random(1, #u9)];
    else
        v349 = nil;
    end;

    local v350 = p343.Chart and p343.Chart.Notes[p344];

    if not v349 and (v350 and p343:InSolo(p343.MyChair, v350.T / p343.Plan.SecPerBeat)) then
        v349 = Instruments.SoloStrayHit(v346, math.random(1, 8));
    end;

    if not v349 and v346.Lanes8 then
        v349 = v346.Lanes8[math.random(1, #v346.Lanes8)];

        if v349 then
            v349 = v349.Hit;
        end;
    end;

    if v349 and AudioEngine.Hit(v349, AudioEngine.MixerNow() + 0.004, 0.25 + (AudioEngine.DeviceTag() == "pc" and 0.15 or 0), v347, "Mine", 1, (v346.Kit and p343.MyChair == "DRUMS" and 0.85 or 0.9) * v348) then
        local Counts = p343.Counts;
        Counts.Flubbed = Counts.Flubbed + 1;
    end;
end;

local function nearestNote(p351, p352) -- Line: 1503
    local v353 = #p351;

    if v353 == 0 then
        return nil;
    end;

    local v354 = 1;

    while v354 < v353 do
        local math_floor_ret = math.floor((v354 + v353) / 2);

        if p351[math_floor_ret].T < p352 then
            v354 = math_floor_ret + 1;
        else
            v353 = math_floor_ret;
        end;
    end;

    if v354 > 1 and math.abs(p351[v354 - 1].T - p352) < math.abs(p351[v354].T - p352) then
        v354 = v354 - 1;
    end;

    return v354;
end;

function u1.Stray(p355, p356, p357, p358) -- Line: 1528
    -- upvalues: NearMiss (copy), Instruments (copy), AudioEngine (copy), nearestNote (copy), u9 (copy), u1 (copy)
    if not p355.Chart or (p355.Stopped or p355.Silent) then
        return;
    end;

    local v359 = p355.Plan.Parts[p355.MyChair];

    if not v359 then
        return;
    end;

    local v360 = not p358 and not NearMiss.Playable(p355.Chart.Notes, p357, nil, p355.FromT);

    for _, v in p355.Chart.Silent or {} do
        if not v360 then
            if v.StartT <= p357 then
                v360 = p357 < v.EndT;
            else
                v360 = false;
            end;
        end;
    end;

    if v360 then
        local Counts = p355.Counts;
        Counts.Quiet = Counts.Quiet + 1;

        return false;
    end;

    local os_clock_ret = os.clock();

    if os_clock_ret - (p355.StrayAt[p356] or -1) >= 0.06 then
        p355.StrayAt[p356] = os_clock_ret;
        local Counts = p355.Counts;
        Counts.Stray = Counts.Stray + 1;
        p355:SendMistake("wrong");
        local v361 = Instruments.Get(v359.Instrument);
        local v362 = AudioEngine.MixerNow() + 0.004;
        local v363 = nearestNote(p355.Chart.Notes, p357);
        local v364;

        if v363 then
            v364 = p355.Chart.Notes[v363];
        else
            v364 = v363;
        end;

        if v363 then
            v363 = p355.ChordFirst[v363] or v363;
        end;

        local v365, v366 = p355:OwnMistake(v363, v361.Kit);

        if v361.Kit then
            local v367;

            if v361.Family == "Drums" then
                v367 = false;
            else
                v367 = p355:InSolo(p355.MyChair, p357 / p355.Plan.SecPerBeat);
            end;

            local v368;

            if v361.Family == "Drums" then
                v368 = u9[p356];
            else
                v368 = v367 and Instruments.SoloStrayHit(v361, p356) or v361.Lanes8 and v361.Lanes8[p356] and v361.Lanes8[p356].Hit;
            end;

            if v368 then
                if u1.HearMistakes then
                    AudioEngine.Hit(v368, v362, 0.3 + (AudioEngine.DeviceTag() == "pc" and 0.15 or 0), v365, "Mine", 1, (v361.Kit and p355.MyChair == "DRUMS" and 0.85 or 0.9) * v366);
                end;

                p355:SendSolo("s", p357, nil, {
                    l = p356
                });
            end;

            return true;
        end;

        local v369 = nil;

        for _, v in v363 and (p355.GroupEvents[v363] or {}) or {} do
            if v.p and (v369 == nil or v369 < v.p) then
                v369 = v.p;
            end;
        end;

        local v370 = not v364 and 0 or p356 - v364.Lane;
        local v371 = Instruments.Fit(v361, (v369 or v361.ImprovCenter) + (v370 == 0 and 1 or v370 * 2 - (v370 > 0 and 1 or -1)));
        p355:SendSolo("s", p357, nil, {
            p = v371
        });

        if not u1.HearMistakes then
            return true;
        end;

        if v361.Mono and not p358 then
            p355:ReleaseOwn(v362);
        end;

        local v372 = AudioEngine.Note(v359.Instrument, v371, v362, 0.25 + (AudioEngine.DeviceTag() == "pc" and 0.15 or 0), v365, "Mine", nil, nil, nil, v366);

        if v372 and v361.Mono then
            if p358 then
                table.insert(p355.LastOwn, { v372 });
            else
                p355:TakeOwn({ v372 });
            end;
        end;

        return true;
    end;
end;

function u1.SendSolo(p373, p374, p375, p376, p377) -- Line: 1606
    -- upvalues: Clock (copy), Net (copy)
    if not (p373.Live and (not p373.Stopped and p373.MyChair)) then
        return;
    end;

    local SecPerBeat = p373.Plan.SecPerBeat;
    local v378 = p376 and p373.Chart and p373.Chart.Notes[p376];
    local v379 = p375 or Clock.JudgeTime(p373, Clock.ServerNow());
    local v380;

    if v378 then
        v380 = v378.T;
    else
        v380 = v379;
    end;

    if not p373:InSolo(p373.MyChair, v380 / SecPerBeat) then
        return;
    end;

    local u381 = {
        k = p374,
        n = p376,
        t = p373.StartTime + v379
    };

    for i, v in p377 or {} do
        u381[i] = v;
    end;

    local Counts = p373.Counts;
    Counts.SoloSent = Counts.SoloSent + 1;
    pcall(function() -- Line: 1623
        -- upvalues: Net (ref), u381 (copy)
        Net.Event("SoloNote"):FireServer(u381);
    end);
end;

function u1.SendMistake(p382, u383) -- Line: 1629
    -- upvalues: Net (copy)
    if not p382.Live or p382.Stopped then
        return;
    end;

    local os_clock_ret = os.clock();

    if os_clock_ret - p382.SentAt < 0.15 then
        return;
    end;

    p382.SentAt = os_clock_ret;
    local Counts = p382.Counts;
    Counts.Sent = Counts.Sent + 1;
    pcall(function() -- Line: 1639
        -- upvalues: Net (ref), u383 (copy)
        Net.Unreliable("Mistake"):FireServer({
            k = u383
        });
    end);
end;

function u1.PitchNow(p384, p385) -- Line: 1645
    -- upvalues: Clock (copy)
    local v386 = p384.Plan.Parts[p385];

    if not v386 then
        return nil;
    end;

    local Events = v386.Events;
    local v387 = (Clock.ServerNow() - p384.StartTime) / p384.Plan.SecPerBeat;
    local math_min_ret = math.min(p384.Cursor[p385] or 1, #Events);

    for i = math_min_ret, math.max(1, math_min_ret - 24), -1 do
        local v388 = Events[i];

        if v388 and (v388.p and v388.b <= v387 + 0.25) then
            return v388.p;
        end;

        local _ = i;
    end;

    for i = math_min_ret, math.min(#Events, math_min_ret + 8) do
        local v389 = Events[i];

        if v389 and v389.p then
            return v389.p;
        end;

        local _ = i;
    end;

    return nil;
end;

function u1.RemoteMistake(p390, p391, p392) -- Line: 1673
    -- upvalues: AudioEngine (copy), u1 (copy), u44 (copy), Instruments (copy), Clock (copy), Mistake (copy), BandLevels (copy), MistakeBurst (copy), cancelPending (copy), u9 (copy)
    if p390.Stopped or (p390.Silent or not (AudioEngine.Ready and (u1.HearMistakes and type(p391) == "string"))) then
        return;
    end;

    if p391 == p390.MyChair then
        return;
    end;

    local v393 = p390.Plan.Parts[p391];

    if not v393 or (p390.Muted[p391] or p390.Through and not u44[p391]) then
        return;
    end;

    local os_clock_ret = os.clock();

    if os_clock_ret - (p390.MistakeAt[p391] or -1) < 0.15 then
        return;
    end;

    p390.MistakeAt[p391] = os_clock_ret;
    local Counts = p390.Counts;
    Counts.Heard = Counts.Heard + 1;
    local v394 = Instruments.Get(v393.Instrument);
    local v395 = not p390.Spatial and "Band2D" or p391;
    local v396 = AudioEngine.MixerNow() + math.max(0.3, AudioEngine.BandLead());
    local v397 = (Clock.ServerNow() - p390.StartTime) / p390.Plan.SecPerBeat;
    local v398 = p390:SoloAt(v397) ~= nil;
    local v399;

    if v398 then
        v399 = nil;
    else
        v399 = v393.Instrument;
    end;

    local v400 = Mistake.Sour * (Mistake.Kind[p392] or 1) * AudioEngine.ChairGain(p391, false, v399);
    local v401 = BandLevels.OtherMistake(AudioEngine.DeviceTag(), p390.MyChair);
    local v402 = AudioEngine.ChairLevel(p391, v393.Instrument, v398, p390:SongId()) * v401;
    local v403;

    if os_clock_ret - (p390.NoiseAt[p391] or -1) >= Mistake.NoiseGap then
        p390.NoiseAt[p391] = os_clock_ret;
        v403 = true;
    else
        v403 = false;
    end;

    local u404;

    if AudioEngine.Lean.On then
        p390.Burst = p390.Burst or MistakeBurst.new();
        u404 = MistakeBurst.Admit(p390.Burst, os_clock_ret, p391, AudioEngine.ChairDistance(p391));

        if u404.Cancel then
            cancelPending(u404.Cancel.Handles);
            cancelPending(u404.Cancel.Extras);
        end;

        for _, v in u404.CancelExtras do
            cancelPending(v.Extras);
            table.clear(v.Extras);
        end;

        if not u404.Play then
            local Count = AudioEngine.Lean.Count;
            Count.Burst = Count.Burst + 1;

            return;
        end;

        if v403 and not u404.Extras then
            local Count = AudioEngine.Lean.Count;
            Count.Extras = Count.Extras + 1;
            v403 = false;
        end;
    else
        u404 = nil;
    end;

    local function heard(p405, p406) -- Line: 1728
        -- upvalues: u404 (ref)
        if u404 and p405 then
            local v407;

            if p406 then
                v407 = u404.Entry.Extras;
            else
                v407 = u404.Entry.Handles;
            end;

            table.insert(v407, p405);
        end;

        return p405;
    end;

    if v394.Kit then
        local v408;

        if v394.Family == "Drums" then
            v408 = u9[math.random(1, #u9)];
        else
            v408 = nil;
        end;

        if not v408 and p390:InSolo(p391, v397) then
            v408 = Instruments.SoloStrayHit(v394, math.random(1, 8));
        end;

        if not v408 and v394.Lanes8 then
            v408 = v394.Lanes8[math.random(1, #v394.Lanes8)];

            if v408 then
                v408 = v408.Hit;
            end;
        end;

        local v409 = v400 * (Mistake.Kit or 1);

        if v408 then
            local v410, v411 = AudioEngine.Hit(v408, v396, 0.25, v409, v395, 1, (v394.Kit and p391 == "DRUMS" and 0.85 or 0.9) * v401, p391, "mistake");

            if u404 and v410 then
                local v412;

                if v411 then
                    v412 = u404.Entry.Extras;
                else
                    v412 = u404.Entry.Handles;
                end;

                table.insert(v412, v410);
            end;

            p390:ChokeBand(p391, v408, v410, v396);
        end;

        if v403 then
            local v413 = AudioEngine.Hit("Sticks", v396, 0.2, v409, v395, 0.9, (v394.Kit and p391 == "DRUMS" and 0.85 or 0.9) * v401, p391, "mistake");

            if u404 and v413 then
                table.insert(u404.Entry.Extras, v413);
            end;
        end;

        return;
    end;

    local v414 = p390:PitchNow(p391) or v394.ImprovCenter;

    if not v414 then
        return;
    end;

    local v415;

    if p392 == "miss" then
        v415 = Instruments.Fit(v394, v414) - 0.6;
    elseif p392 == "crack" then
        v415 = Instruments.Fit(v394, v414) - 0.45;
    else
        local v416 = { -2, -1, 1, 2 };
        v415 = Instruments.Fit(v394, v414 + v416[math.random(1, #v416)]);
    end;

    local v417;

    if p392 == "miss" or p390.RemoteMusician == nil then
        v417 = false;
    else
        v417 = p390:InSolo(p391, v397);
    end;

    local v418 = p392 == "miss" and 0.18 or 0.24;

    if not v417 then
        local v419, v420 = AudioEngine.Note(v393.Instrument, v415, v396, v418, v400, v395, nil, p391, "mistake", v402);

        if u404 and v419 then
            local v421;

            if v420 then
                v421 = u404.Entry.Extras;
            else
                v421 = u404.Entry.Handles;
            end;

            table.insert(v421, v419);
        end;
    end;

    if v403 then
        local v422 = (v394.Sample == "Trumpet" or (v394.Sample == "Trombone" or v394.Sample == "BassTrombone")) and "Brass" or nil;
        local v423 = AudioEngine.MistakeNoise(v422, v396, (Mistake.Noise[v422 or ""] or 0.5) * v401 ^ 0.7142857142857143, v395, p391);

        if u404 and v423 then
            table.insert(u404.Entry.Extras, v423);
        end;

        if not v423 then
            local v424 = AudioEngine.Note(v393.Instrument, v415 + 1.1, v396, v418, v400 * 0.85, v395, nil, p391, "mistake", v402);

            if u404 and v424 then
                table.insert(u404.Entry.Extras, v424);
            end;
        end;
    end;
end;

function u1.QueueSolo(p425, p426) -- Line: 1785
    -- upvalues: Clock (copy)
    local Counts = p425.Counts;
    Counts.SoloNotes = Counts.SoloNotes + 1;

    if not p425:DueSolo(p426, Clock.MixerNow()) then
        table.insert(p425.SoloQueue, p426);
    end;
end;

function u1.DueSolo(p427, p428, p429) -- Line: 1794
    -- upvalues: AudioEngine (copy)
    if p428.Dead then
        return true;
    end;

    local math_max_ret = math.max(0.3, AudioEngine.BandLead());
    local v430 = p428.At - p429;

    if math_max_ret + 0.1 < v430 then
        return false;
    end;

    if math_max_ret <= v430 or p427.SoloFire < v430 and not AudioEngine.HasArmed(p428.Inst, p428.P, p428.H, p428.Where) then
        p427:PlaySolo(p428, p428.At, false);

        return true;
    end;

    if v430 > p427.SoloFire then
        return false;
    end;

    p427:PlaySolo(p428, p429, true);

    return true;
end;

function u1.PlaySolo(p431, p432, p433, p434) -- Line: 1813
    -- upvalues: Clock (copy), AudioEngine (copy), SoloStatic (copy)
    local v435 = nil;
    local v436 = Clock.MixerNow() - p432.At;

    if v436 > 0.02 then
        local Counts = p431.Counts;
        Counts.SoloLate = Counts.SoloLate + 1;
        local Counts2 = p431.Counts;
        local v437 = p431.Counts.SoloWorst or 0;
        local math_floor_ret = math.floor(v436 * 1000);
        Counts2.SoloWorst = math.max(v437, math_floor_ret);
    end;

    if p432.Dead or p432.EndAt and p432.EndAt <= p432.At + 0.005 then
        return;
    end;

    if p434 then
        if p432.H then
            v435 = AudioEngine.PlayArmedHit(p432.H, p432.Vel, p432.Where, p432.S or 1, (p432.Gain or 1) * (p432.Level or 1));
        else
            v435 = AudioEngine.PlayArmed(p432.Inst, p432.P, p432.Vel, p432.Where, p432.Level);
        end;

        if v435 then
            local Counts = p431.Counts;
            Counts.SoloArmed = Counts.SoloArmed + 1;
        end;
    end;

    local Dur = p432.Dur;

    if v435 then
        if Dur and not p432.H then
            AudioEngine.Release(v435, math.max(p432.At, p433) + Dur);
            AudioEngine.Shape(v435, p432.Expr, p432.At);
        end;
    else
        local v438 = AudioEngine.MixerNow() + 0.004;
        local math_max_ret = math.max(p433, v438);
        p432.From = math_max_ret;

        if p434 and Dur then
            Dur = Dur + 0.15;
        end;

        if p432.H then
            v435 = AudioEngine.Hit(p432.H, math_max_ret, nil, p432.Vel, p432.Where, p432.S or 1, (p432.Gain or 1) * (p432.Level or 1), p432.Chair, true);
        else
            v435 = AudioEngine.Note(p432.Inst, p432.P, math_max_ret, Dur, p432.Vel, p432.Where, p432.Expr, p432.Chair, true, p432.Level);
        end;
    end;

    p432.Handle = v435;
    p432.Played = true;
    p432.From = p432.From or math.max(p432.At, p433);

    if v435 and (p432.H and (AudioEngine.Lean.On and SoloStatic.Choke())) then
        p431:ChokeBand(p432.Chair, p432.H, v435, p432.From);
    end;

    if v435 and p432.X then
        AudioEngine.Express(v435, p432.X, p432.XP, p432.XAt);
    end;

    if p432.EndAt then
        p431:EndSolo(p432, p432.EndAt);
    end;
end;

function u1.EndSolo(p439, p440, p441) -- Line: 1866
    -- upvalues: AudioEngine (copy)
    if p440.Dur and (p440.From or p440.At) + p440.Dur <= p441 then
        return;
    end;

    if p441 <= p440.At + 0.005 then
        p440.Dead = true;
    end;

    if p440.Played then
        if p440.Handle then
            AudioEngine.Release(p440.Handle, p441);
        end;
    else
        p440.EndAt = p441;
    end;
end;

function u1.CutSolo(p442, p443, p444, p445) -- Line: 1887
    -- upvalues: AudioEngine (copy), Clock (copy), SoloPhrase (copy)
    local v446 = AudioEngine.MixerNow();
    local v447 = Clock.MixerAt(p442.StartTime + p444);
    local v448 = {};

    for _, v in p442.SoloLast[p443] or {} do
        local v449 = SoloPhrase.Cut(v.T or v.At - v447 + p444, v.Dur, p444);

        if not v.Dead then
            if v449 == "end" then
                local v450;

                if v.T then
                    v450 = (v.From or v.At) + (p444 - v.T);
                else
                    v450 = v447;
                end;

                p442:EndSolo(v, (math.max(v450, v446)));
            elseif v449 == "cancel" then
                if p445 then
                    table.insert(v448, v);
                elseif v.Played then
                    if v.Handle then
                        AudioEngine.Cancel(v.Handle);
                    end;
                else
                    v.Dead = true;
                end;
            end;
        end;
    end;

    p442.SoloLast[p443] = nil;

    return v448;
end;

function u1.StepSolo(p451, p452) -- Line: 1915
    -- upvalues: AudioEngine (copy)
    local math_clamp_ret = math.clamp(p452 - (p451.SoloStepAt or p452), 0, 0.1);
    p451.SoloStepAt = p452;
    p451.SoloFrame = p451.SoloFrame + (math_clamp_ret - p451.SoloFrame) * 0.1;
    p451.SoloFire = math.min(p451.SoloFrame, 0.07) / 2 + 0.011;
    local SoloQueue = p451.SoloQueue;

    if #SoloQueue > 0 then
        local Counts = p451.Counts;
        Counts.SoloDue = Counts.SoloDue + 1;

        for i = #SoloQueue, 1, -1 do
            local v453;

            if p451:DueSolo(SoloQueue[i], p452) then
                table.remove(SoloQueue, i);
                v453 = i;
            else
                v453 = i;
            end;
        end;
    end;

    if p451.RemoteMusician and os.clock() - p451.SoloArmAt >= 0.15 then
        p451.SoloArmAt = os.clock();
        AudioEngine.ArmSolo(p451:SoloAhead());
    end;
end;

function u1.StepDuet(u454) -- Line: 1940
    -- upvalues: AudioEngine (copy), Clock (copy), DuetBeat (copy)
    local MyChair = u454.MyChair;

    if not (u454.Live and (MyChair and (not u454.Silent and (u454.RemoteMusician and (AudioEngine.Ready and Clock.Lead >= DuetBeat.LEAD))))) then
        u454.Duets = nil;

        return;
    end;

    local Plan = u454.Plan;
    local SecPerBeat = Plan.SecPerBeat;
    local v455 = Clock.ServerNow() - u454.StartTime + Clock.Lead;
    local v456 = math.max(0.3, AudioEngine.BandLead()) + 0.1 + 0.1;
    local v457 = v456 / SecPerBeat + 1;

    for _, v in Plan.Assignments or {} do
        local u458;

        if type(v) == "table" then
            if v.Chair == MyChair then
                u458 = v.Partner;
            elseif v.Partner == MyChair then
                u458 = v.Chair;
            else
                u458 = nil;
            end;
        else
            u458 = nil;
        end;

        if u458 and (not u454.Muted[u458] and DuetBeat.Together(Plan.Slots, Plan.Assignments, MyChair, u458, v455 / SecPerBeat, v457)) then
            local u459 = u454:RemotePart(u458);

            if u459 then
                u454.Duets = u454.Duets or {};
                local v460 = u454.Duets[u458];

                if not v460 or v460.Notes ~= u459.Chart.Notes then
                    v460 = DuetBeat.new(u459.Chart.Notes);
                    u454.Duets[u458] = v460;
                end;

                for _, v2 in DuetBeat.Due(v460, v455, v456, function(p461, p462) -- Line: 1966
                    -- upvalues: u454 (copy), u458 (copy), SecPerBeat (copy), u459 (copy)
                    local v463 = u454:InSolo(u458, p462.T / SecPerBeat);

                    if v463 then
                        v463 = not (u459.FromT and p462.T < u459.FromT - 1e-6);
                    end;

                    return v463;
                end) do
                    u454.Counts.DuetAhead = (u454.Counts.DuetAhead or 0) + 1;
                    u454:RemoteSoloNote({
                        k = "h",
                        Ahead = true,
                        c = u458,
                        n = v2,
                        t = u454.StartTime + u459.Chart.Notes[v2].T
                    });
                end;
            end;
        end;
    end;

    for i, v in u454.Duets or {} do
        local v464 = i;

        for _, v2 in DuetBeat.Overdue(v, v455, 0.14) do
            u454.Counts.DuetMissed = (u454.Counts.DuetMissed or 0) + 1;
            local v465 = u454.SoloHeld[v464];

            for _, v3 in v465 and v465[v2] or {} do
                u454:EndSolo(v3, AudioEngine.MixerNow());
            end;
        end;
    end;
end;

function u1.DuetHeard(p466, p467, p468) -- Line: 1986
    -- upvalues: DuetBeat (copy), Clock (copy)
    local v469 = p466.Duets and p466.Duets[p467];

    if v469 and not (p468.Ahead or p468.k ~= "h" and p468.k ~= "c") and type(p468.n) == "number" then
        return DuetBeat.Heard(v469, p468.n, Clock.ServerNow() - p466.StartTime + Clock.Lead);
    end;

    return false;
end;

function u1.SoloAhead(p470) -- Line: 1996
    -- upvalues: Clock (copy), SoloCast (copy), Instruments (copy), Charts (copy)
    local u471 = {};

    if p470.Silent then
        return u471;
    end;

    local Plan = p470.Plan;
    local SecPerBeat = Plan.SecPerBeat;
    local v472 = (Clock.ServerNow() - p470.StartTime + Clock.Lead) / SecPerBeat;
    local v473 = v472 + 2.2 / SecPerBeat;
    local u474 = {};

    local function add(p475, p476, p477, p478) -- Line: 2007
        -- upvalues: u474 (copy), u471 (copy)
        local v479 = tostring(p476 or p477) .. p478;
        local v480 = u474[v479];

        if v480 then
            v480.N = math.min(3, v480.N + 1);

            return;
        end;

        if #u471 < 22 then
            local v481 = {
                N = 1,
                Inst = p475,
                P = p476,
                H = p477,
                Where = p478
            };
            u474[v479] = v481;
            table.insert(u471, v481);
        end;
    end;

    local v482 = {};

    for i, v in Plan.Assignments or {} do
        local v483 = Plan.Slots and Plan.Slots[i];

        if v483 and not (SoloCast.IsSealed(v) or (v473 < v483.StartBeat or v483.EndBeat < v472 - 1)) then
            local v484 = i;

            for _, v2 in { v.Chair or false, v.Partner or false } do
                local v485;

                if v2 then
                    if v2 == p470.MyChair then
                        v485 = false;
                    else
                        v485 = Plan.Parts[v2];
                    end;
                else
                    v485 = v2;
                end;

                if v485 and p470.RemoteMusician(v2) then
                    local v486 = not p470.Spatial and "Band2D" or v2;
                    local v487 = Instruments.Get(v485.Instrument);
                    local Events = v485.Events;
                    local v488 = v2;

                    for i2 = math.max(1, (p470.Cursor[v2] or 1) - 40), #Events do
                        local v489 = Events[i2];

                        if v473 < v489.b then
                            break;
                        end;

                        local v490;

                        if v489.b >= v472 - 0.5 and p470:RelaySolo(v488, v489) then
                            add(v485.Instrument, v489.p, v489.h, v486);
                            v490 = i2;
                        else
                            v490 = i2;
                        end;
                    end;

                    local success, result = pcall(Charts.ImprovWindows, Plan, v488);

                    for _, v3 in (not success or type(result) ~= "table") and {} or result do
                        if v3.Slot == v484 and (v3.StartBeat <= v473 and v472 <= v3.EndBeat) then
                            local v491 = v3;

                            for i2, v4 in { math.max(v472, v3.StartBeat), (math.max(v472 + 1, v3.StartBeat)) } do
                                local v492 = i2;
                                local v493 = v4;

                                for i3 = 1, 8 do
                                    local v494;

                                    if v487.Kit then
                                        local v495 = v487.Lanes8 and v487.Lanes8[i3];

                                        if v495 then
                                            add(v485.Instrument, nil, v495.Hit, v486);
                                            v494 = i3;
                                        else
                                            v494 = i3;
                                        end;
                                    elseif v491.Role == "Comp" then
                                        v494 = i3;
                                    else
                                        local success2, result2 = pcall(Charts.ImprovPitch, Plan, v487, v491, v493, i3, 0);

                                        if success2 and result2 then
                                            add(v485.Instrument, result2, nil, v486);

                                            if v492 == 1 then
                                                v494 = i3;

                                                for _, v5 in { 1, -1 } do
                                                    local v496 = Instruments.OctaveFit(v487, result2, v5);

                                                    if v496 ~= result2 then
                                                        table.insert(v482, { v485.Instrument, v496, v486 });
                                                    end;
                                                end;
                                            else
                                                v494 = i3;
                                            end;
                                        else
                                            v494 = i3;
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

    for _, v in v482 do
        if not u474[tostring(v[2]) .. v[3]] then
            add(v[1], v[2], nil, v[3]);
        end;
    end;

    return u471;
end;

function u1.RemoteSoloNote(p497, p498) -- Line: 2083
    -- upvalues: AudioEngine (copy), u44 (copy), Instruments (copy), Clock (copy), u1 (copy), BandLevels (copy), SoloPhrase (copy), u9 (copy), Articulation (copy)
    if p497.Stopped or (p497.Silent or not AudioEngine.Ready) then
        return;
    end;

    local c = p498.c;
    local v499 = p497.Plan.Parts[c];

    if not v499 or (p497.Muted[c] or p497.Through and not u44[c]) or type(p498.t) ~= "number" then
        return;
    end;

    if p497:DuetHeard(c, p498) then
        return;
    end;

    local v500 = Instruments.Get(v499.Instrument);
    local v501 = not p497.Spatial and "Band2D" or c;
    local v502 = p498.t - p497.StartTime;
    local v503 = Clock.MixerNow() - Clock.MixerAt(p497.StartTime);
    local math_max_ret = math.max(v502, v503);
    local v504 = Clock.MixerAt(p497.StartTime + math_max_ret);
    local v505 = p497:SoloLift((p498.t - p497.StartTime) / p497.Plan.SecPerBeat, v499.Instrument, v500.Kit == true);
    local v506 = AudioEngine.ChairGain(c);
    local v507 = p497.SoloHeld[c];

    if not v507 then
        v507 = {};
        p497.SoloHeld[c] = v507;
    end;

    if p498.k == "s" or p498.k == "c" then
        if not u1.HearMistakes then
            return;
        end;

        v505 = v505 * BandLevels.OtherMistake(AudioEngine.DeviceTag(), p497.MyChair);
    end;

    if p498.k == "s" then
        local v508 = {
            At = v504,
            T = math_max_ret,
            Inst = v499.Instrument,
            Vel = 0.55 * v506,
            Dur = SoloPhrase.WrongLen,
            Where = v501,
            Chair = c,
            Level = v505
        };

        if v500.Kit then
            local v509;

            if v500.Family == "Drums" then
                v509 = u9[p498.l];
            else
                v509 = type(p498.l) == "number" and Instruments.SoloStrayHit(v500, p498.l) or v500.Lanes8 and v500.Lanes8[p498.l] and v500.Lanes8[p498.l].Hit;
            end;

            v508.H = v509;
            v508.Gain = v500.Kit and c == "DRUMS" and 0.85 or 0.9;

            if not v508.H then
                return;
            end;
        else
            v508.P = p498.p;

            if type(v508.P) ~= "number" then
                return;
            end;

            if v500.Mono then
                local v510 = false;

                for _, v in p497.SoloLast[c] or {} do
                    if not v510 then
                        v510 = v.Held;

                        if v510 then
                            if v.At <= v504 then
                                v510 = v504 < v.At + (v.Dur or 0);
                            else
                                v510 = false;
                            end;
                        end;
                    end;
                end;

                if v510 then
                    p497.SoloLast[c] = table.clone(p497.SoloLast[c]);
                    table.insert(p497.SoloLast[c], v508);
                else
                    v508.Dur = SoloPhrase.WrongDur(v508.T, p497.SoloLast[c]);
                    local v511 = p497:CutSolo(c, v508.T, true);
                    table.insert(v511, v508);
                    p497.SoloLast[c] = v511;
                end;
            end;
        end;

        p497:QueueSolo(v508);

        return;
    end;

    if type(p498.d) == "string" then
        p497.RemoteDiff[c] = p498.d;
    end;

    local v512 = p497:RemotePart(c);
    local v513;

    if v512 then
        v513 = v512.Chart.Notes[p498.n];
    else
        v513 = v512;
    end;

    if not v513 then
        return;
    end;

    if p498.k == "o" then
        for _, v in v507[p498.n] or {} do
            p497:EndSolo(v, (math.max(v504, AudioEngine.MixerNow())));
        end;

        return;
    end;

    if p498.k == "x" then
        for _, v in v507[p498.n] or {} do
            if v.Ev == v513.ExprEv and v513.Expr then
                if v.Handle then
                    AudioEngine.Express(v.Handle, v513.Expr, v.XPv or v513.ExprSemis, v504);
                else
                    local v514 = v.XPv or v513.ExprSemis;
                    v.X = v513.Expr;
                    v.XP = v514;
                    v.XAt = v504;
                end;
            end;
        end;

        return;
    end;

    local SecPerBeat = p497.Plan.SecPerBeat;
    local v515 = p498.k == "c";
    local v516 = {};

    if v500.Mono then
        math_max_ret = SoloPhrase.Wait(math_max_ret, v513.T, p497.SoloLast[c]);
        p497:CutSolo(c, math_max_ret);
        p497.SoloLast[c] = v516;
    end;

    for _, v in SoloPhrase.Sounds(v512.Groups[p498.n] or {}, v513.T, math_max_ret, SecPerBeat, v515) do
        local E = v.E;
        local math_max_ret2 = math.max(0, E.b * SecPerBeat - v513.T);
        local v517 = {
            At = Clock.MixerAt(p497.StartTime + v.T),
            T = v.T,
            Inst = v499.Instrument,
            Vel = (E.v or 0.7) * v506,
            Dur = v.Dur,
            Where = v501,
            Chair = c,
            Level = v505,
            Ev = E.i,
            XPv = E.xp
        };
        v517.Held = not v515 and (v513.Hold or 0) > 0;

        if E.p then
            v517.P = E.p;

            if v515 then
                v517.P = v517.P - 0.45;
                v517.Vel = v517.Vel * 0.8;
            elseif not (E.x and (v513.Expr and v513.ExprEv == E.i)) and v499.Events[E.i] == E then
                v517.Expr = Articulation.Of(v499.Events, E.i, SecPerBeat, c, v500, false, math_max_ret2 <= 0.05);
            end;
        else
            v517.H = E.h;
            v517.Gain = v500.Kit and c == "DRUMS" and 0.85 or 0.9;

            if v515 then
                v517.Vel = v517.Vel * 0.7;
            else
                v517.Vel = v517.Vel * (p497.Drums:Stroke(p497.Plan, c, v499, E, false) or 1);
            end;
        end;

        table.insert(v516, v517);
        p497:QueueSolo(v517);
    end;

    v507[p498.n] = v516;
    local Activity = p497.Activity;
    local v518 = p497.Activity[c] or 0;
    local v519 = p498.t + math.max(v513.Hold or 0, 0.3);
    Activity[c] = math.max(v518, v519);
end;

function u1.RemoteImprov(p520, p521, p522) -- Line: 2221
    -- upvalues: AudioEngine (copy), Clock (copy), Instruments (copy)
    if p520.Stopped or (p520.Silent or not AudioEngine.Ready) then
        return;
    end;

    local v523 = Clock.MixerAt(p521.at);
    local v524 = tostring(p521.u) .. ":" .. p521.l;
    local v525 = not p520.Spatial and "Band2D" or p521.c;
    local v526 = Instruments.Get(p522);
    local v527 = p521.r == "c" and 1 or p520:SoloLift((p521.at - p520.StartTime) / p520.Plan.SecPerBeat, p522);
    local v528 = Instruments.ImprovPoly(v526);

    if p521.on then
        if p521.h then
            local v529 = {
                At = v523,
                Inst = p522,
                H = p521.h,
                S = p521.s or 1,
                Vel = 0.85 * (p521.v or 1),
                Where = v525,
                Chair = p521.c,
                Level = v527
            };

            if not v528 then
                local v530 = tostring(p521.u) .. ":hit";
                local v531 = p520.RemoteHeld[v530];

                if v531 then
                    p520:EndSolo(v531, v523);
                end;

                p520.RemoteHeld[v530] = v529;
            end;

            p520:QueueSolo(v529);
        elseif p521.p then
            if not v528 then
                local v532 = p520.RemoteLast[p521.u];

                if v532 and p520.RemoteHeld[v532] then
                    p520:EndSolo(p520.RemoteHeld[v532], v523);
                    p520.RemoteHeld[v532] = nil;
                end;
            end;

            local v533 = {
                At = v523,
                Inst = p522,
                P = p521.p,
                Vel = (p521.r == "c" and 0.55 or 0.8) * AudioEngine.ChairGain(p521.c),
                Where = v525,
                Chair = p521.c,
                Level = v527
            };
            p520:QueueSolo(v533);
            p520.RemoteHeld[v524] = v533;
            p520.RemoteLast[p521.u] = v524;
        end;

        p520.Activity[p521.c] = math.max(p520.Activity[p521.c] or 0, p521.at + 0.4);

        return;
    end;

    local v534 = p520.RemoteHeld[v524];

    if v534 then
        p520:EndSolo(v534, (math.max(v523, v534.At + 0.04)));
        p520.RemoteHeld[v524] = nil;
    end;
end;

function u1.IsActive(p535, p536, p537) -- Line: 2271
    return (p535.Activity[p536] or 0) > p537 - 0.15;
end;

function u1.Stop(p538) -- Line: 2275
    -- upvalues: AudioEngine (copy)
    p538.Stopped = true;
    table.clear(p538.SoloQueue);
    AudioEngine.ArmSolo({});
    AudioEngine.StopAll();
end;

function u1.Halt(p539) -- Line: 2287
    -- upvalues: AudioEngine (copy)
    if not p539.Silent then
        p539:SetSilent(true);
    end;

    p539.Stopped = true;
    table.clear(p539.SoloQueue);

    if p539.RemoteMusician then
        AudioEngine.ArmSolo({});
    end;
end;

return u1;