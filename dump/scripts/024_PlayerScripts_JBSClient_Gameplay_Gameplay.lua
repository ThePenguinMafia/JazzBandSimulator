-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local UserInputService = game:GetService("UserInputService");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local Config = require(Shared.Config);
local Songs = require(Shared.Songs);
local Arranger = require(Shared.Arranger);
local Charts = require(Shared.Charts);
local Timing = require(Shared.Timing);
local Progression = require(Shared.Progression);
local Instruments = require(Shared.Instruments);
local Signal = require(Shared.Signal);
local Net = require(Shared.Net);
local SoloCast = require(Shared.SoloCast);
local Core = script.Parent.Parent.Core;
local State = require(Core.State);
local Clock = require(Core.Clock);
local Settings = require(Core.Settings);
local Actions = require(Core.Actions);
local AudioEngine = require(script.Parent.Parent.Audio.AudioEngine);
local Conductor = require(script.Parent.Parent.Audio.Conductor);
local FirstSong = require(script.Parent.Parent.Audio.FirstSong);
local Input = require(script.Parent.Input);
local RhythmHUD = require(script.Parent.RhythmHUD);
local ImprovHUD = require(script.Parent.ImprovHUD);
local SpotWatch = require(script.Parent.SpotWatch);
local TimingTest = require(script.Parent.TimingTest);
local HitTiming = require(script.Parent.HitTiming);
local Cues = require(script.Parent:WaitForChild("Cues"));
local LeadRule = require(script.Parent.LeadRule);
local ReplayRules = require(script.Parent.ReplayRules);
local PracticeLoop = require(script.Parent:WaitForChild("PracticeLoop"));
local PracticeSections = require(Shared:WaitForChild("PracticeSections"));
local PreviewRules = require(script.Parent:WaitForChild("PreviewRules"));
local PreviewWindow = require(Shared:WaitForChild("PreviewWindow"));
local LocalPlayer = Players.LocalPlayer;
local u1 = {
    Mode = "Idle",
    ModeChanged = Signal.new(),
    LiveStarted = Signal.new(),
    LiveEnded = Signal.new(),
    PracticeFinished = Signal.new(),
    PracticeLoopChanged = PracticeLoop.Changed,
    ReplayEnded = Signal.new(),
    PreviewChanged = Signal.new(),
    CastChanged = Signal.new(),
    Live = nil,
    Local = nil,
    PreStep = nil,
    SettleGate = nil
};
local ImprovLead = Config.Audio.ImprovLead;

local function setMode(p2) -- Line: 86
    -- upvalues: u1 (copy)
    if u1.Mode ~= p2 then
        u1.Mode = p2;
        u1.ModeChanged:Fire(p2);
    end;
end;

local function musicalBeat(p3, p4) -- Line: 97
    -- upvalues: Timing (copy)
    if Timing.MusicalBeat then
        return Timing.MusicalBeat(p3, p4);
    end;

    return p4;
end;

local function clockBeat(p5, p6) -- Line: 100
    -- upvalues: Timing (copy)
    if Timing.ClockBeat then
        return Timing.ClockBeat(p5, p6);
    end;

    return p6;
end;

local function secPerBeatAt(p7, p8) -- Line: 103
    -- upvalues: Timing (copy)
    if Timing.SecPerBeatAt then
        return Timing.SecPerBeatAt(p7, p8);
    end;

    return p7.SecPerBeat;
end;

local function args(p9, ...) -- Line: 108
    -- upvalues: u1 (copy)
    if p9 == u1 then
        return ...;
    end;

    return p9, ...;
end;

local function applyCalibration() -- Line: 117
    -- upvalues: Input (copy), Clock (copy), Settings (copy)
    local v10 = Input.DeviceKind();
    Clock.AudioOffset = Settings.JudgeOffsetFor(v10) / 1000;
    Clock.VisualOffset = Settings.VisualOffsetFor(v10) / 1000;
end;

local function buildPlan(p11, u12, u13, p14, p15) -- Line: 123
    -- upvalues: Songs (copy), Arranger (copy), Charts (copy)
    local u16 = Songs.ById[p11];

    if not u16 then
        return nil, "Unknown song " .. tostring(p11);
    end;

    local u17 = p15 and {
        Jam = true
    } or nil;
    local success, result = pcall(function() -- Line: 130
        -- upvalues: u12 (copy), Arranger (ref), u16 (copy), u17 (copy), u13 (copy)
        local v18 = u12 or Arranger.DefaultAssignments(u16, Arranger.Plan(u16, u17));

        return Arranger.Build(u16, v18, u13 or Arranger.ResolveVariants(u16), u17);
    end);

    if success then
        return Charts.AtTempo(result, p14);
    end;

    return nil, result;
end;

function u1.LivePlans(u19) -- Line: 150
    -- upvalues: SoloCast (copy), buildPlan (copy)
    return SoloCast.CompositePlans(function(p20) -- Line: 151
        -- upvalues: buildPlan (ref), u19 (copy)
        local v21, v22 = buildPlan(u19.SongId, p20, u19.Variants, nil, u19.Jam);

        if not v21 then
            error(v22, 0);
        end;

        return v21;
    end, u19.Assignments, u19.Id);
end;

function u1.LiveChart(p23, p24, p25, p26) -- Line: 160
    -- upvalues: SoloCast (copy), Charts (copy), u1 (copy)
    if p26 and #SoloCast.Pieces(p23.Assignments) == 0 then
        return Charts.Build(p26, p24, p25);
    end;

    return SoloCast.CompositeChart(u1.LivePlans(p23), p24, p25);
end;

local function soloTurns(p27, p28, p29, p30) -- Line: 175
    -- upvalues: SoloCast (copy), Arranger (copy), Timing (copy)
    local SecPerBeat = p27.SecPerBeat;
    local v31 = p27.Meter or 4;
    local v32 = {};

    for i, v in p27.Assignments or {} do
        if not SoloCast.IsSealed(v) then
            local v33;

            if v.Chair == p28 then
                v33 = v.Mode ~= "Improv";
            else
                v33 = false;
            end;

            local v34;

            if v.Partner == p28 then
                v34 = (v.PartnerMode or v.Mode) ~= "Improv";
            else
                v34 = false;
            end;

            if v33 or v34 then
                local v35 = Arranger.TurnPlan(p27, i, v);

                if v35 then
                    local v36 = i;

                    for _, v2 in v35.Turns do
                        local v37 = v2.Roles[p28];

                        if v37 then
                            table.insert(v32, {
                                Slot = v36,
                                StartT = (v2.StartBeat - (v2.Pickup[p28] or 0)) * SecPerBeat,
                                EndT = v2.EndBeat * SecPerBeat,
                                Role = v37
                            });
                        end;
                    end;
                end;
            end;
        end;
    end;

    for _, v in p29 do
        table.insert(v32, {
            Improv = true,
            Slot = v.Slot,
            StartT = v.StartT,
            EndT = v.EndT,
            Role = v.Role
        });
    end;

    table.sort(v32, function(p38, p39) -- Line: 203
        return p38.StartT < p39.StartT;
    end);
    local v40 = {};

    for _, v in v32 do
        local v41 = v.StartT / SecPerBeat;
        local v42;

        if Timing.SecPerBeatAt then
            v42 = Timing.SecPerBeatAt(p27, v41);
        else
            v42 = p27.SecPerBeat;
        end;

        local v43 = v31 * v42;
        local v44 = math.clamp(2 * v43, 3, 8) / v43 + 0.5;
        local math_floor_ret = math.floor(v44);
        local math_max_ret = math.max(1, math_floor_ret);
        local StartT = v.StartT;
        local v45 = v.StartT / SecPerBeat;

        if Timing.MusicalBeat then
            v45 = Timing.MusicalBeat(p27, v45);
        end;

        local v46 = v45 - math_max_ret * v31;

        if Timing.ClockBeat then
            v46 = Timing.ClockBeat(p27, v46);
        end;

        v.Lead = StartT - v46 * SecPerBeat;

        if not (v40[v.Slot] or p30) then
            v40[v.Slot] = true;
            v.First = true;
        end;
    end;

    return v32;
end;

local function loopPlan(p47, p48, p49) -- Line: 223
    local table_clone_ret = table.clone(p47);
    table_clone_ret.Parts = {};
    table_clone_ret.Backing = p47.Backing and {} or nil;

    for _, v in { "Parts", "Backing" } do
        local v50 = v;

        for i, v2 in p47[v] or {} do
            local table_clone_ret2 = table.clone(v2);
            local v51 = {};

            for _, v3 in v2.Events do
                if v3.b >= p48 - 1e-6 and v3.b < p49 - 1e-6 then
                    local v52;

                    if v3.d and p49 < v3.b + v3.d then
                        v52 = table.clone(v3);
                        v52.d = p49 - v3.b;
                    else
                        v52 = v3;
                    end;

                    table.insert(v51, v52);
                end;
            end;

            table_clone_ret2.Events = v51;
            table_clone_ret[v50][i] = table_clone_ret2;
        end;
    end;

    return table_clone_ret;
end;

local function improvSpans(p53, p54, p55) -- Line: 251
    local SecPerBeat = p53.SecPerBeat;
    local v56 = {};
    local v57 = {};

    for _, v in p55 do
        if v.PartnerChair and (v.Format ~= "Solo" and not v56[v.Slot]) then
            v56[v.Slot] = true;
            local v58 = v.SlotStart * SecPerBeat;
            local v59 = v.SlotEnd * SecPerBeat;
            local v60 = v;
            local v61 = true;

            for _, v2 in p54.Notes do
                if v58 < v2.T + v2.Hold and v2.T < v59 then
                    local v62 = v2;
                    local v63 = false;

                    for _, v3 in p55 do
                        if v3.Slot == v60.Slot and (v62.T >= v3.StartT - 0.05 and v62.T < v3.EndT) then
                            v63 = true;
                        end;
                    end;

                    if not v63 then
                        v61 = false;
                        break;
                    end;
                end;
            end;

            if v61 then
                table.insert(v57, {
                    Slot = v60.Slot,
                    StartT = v58,
                    EndT = v59
                });
            end;
        end;
    end;

    return v57;
end;

local u64 = setmetatable({}, {
    __mode = "k"
});

local function newRun(u65, p66, u67, p68, p69, u70, p71, p72) -- Line: 290
    -- upvalues: Input (copy), Clock (copy), Settings (copy), u1 (copy), Charts (copy), soloTurns (copy), Players (copy), ImprovLead (copy), improvSpans (copy), Cues (copy), LocalPlayer (copy), u64 (copy), PracticeLoop (copy), RhythmHUD (copy), Instruments (copy), HitTiming (copy), ImprovHUD (copy)
    local v73 = Input.DeviceKind();
    Clock.AudioOffset = Settings.JudgeOffsetFor(v73) / 1000;
    Clock.VisualOffset = Settings.VisualOffsetFor(v73) / 1000;
    local v74 = nil;

    if u65 == "Live" and (u67 and u67.Assignments) then
        local success, result = pcall(u1.LiveChart, u67, p68, p69, p66);

        if success and type(result) == "table" then
            v74 = result;
        else
            warn("[JBS] could not build your live chart, the plain one is used:", result);
        end;
    end;

    local v75 = v74 or (p71 and p71.Chart or Charts.Build(p66, p68, p69));
    local v76;

    if p71 and p71.Windows then
        v76 = p71.Windows;
    else
        v76 = Charts.ImprovWindows(p66, p68);
    end;

    if p71 or p72 then
        local v77;

        if p71 then
            v77 = p71.FromT;
        else
            v77 = p72;
        end;

        local v78 = not p71 and (1 / 0) or p71.ToT;
        v76 = {};

        for _, v in v76 do
            if v.EndT > v77 + 1e-6 and v.StartT < v78 - 1e-6 then
                table.insert(v76, v);
            end;
        end;
    end;

    local v79;

    if u65 == "Live" then
        v79 = u67.Featured ~= nil;
    else
        v79 = false;
    end;

    local v80 = soloTurns(p66, p68, v76, v79);

    if v79 and #Players:GetPlayers() > 1 then
        Clock.Lead = ImprovLead;
        Clock.LeadTarget = ImprovLead;
    elseif u65 ~= "Live" then
        Clock.Lead = 0;
        Clock.LeadTarget = 0;
    end;

    if p71 or p72 then
        local v81;

        if p71 then
            v81 = p71.FromT;
        else
            v81 = p72;
        end;

        local v82 = not p71 and (1 / 0) or p71.ToT;
        v80 = {};

        for _, v in v80 do
            if v.EndT > v81 + 1e-6 and v.StartT < v82 - 1e-6 then
                table.insert(v80, v);
            end;
        end;
    end;

    local u83 = {
        CueNext = 1,
        LastFlush = 0,
        Ended = false,
        Kind = u65,
        Plan = p66,
        Session = u67,
        Chair = p68,
        Difficulty = p69,
        Chart = v75,
        Sheet = v75,
        Windows = v76,
        Conductor = u70,
        Turns = v80,
        Cued = {},
        Queue = {},
        Tails = {},
        Spans = improvSpans(p66, v75, v76),
        Featured = v79,
        Loop = p71
    };
    local v84 = nil;
    local u85;

    if u65 == "Live" then
        local new = Cues.new;
        local SecPerBeat = p66.SecPerBeat;
        local v86 = Cues.Seed(tostring(u67.Id) .. p68, LocalPlayer.UserId);
        local v87;
        v87, u85 = pcall(new, v75, SecPerBeat, v76, v86, p72);

        if v87 then
            local Chart = u85.Chart;
            u64[u83] = u85;
            u83.Chart = Chart;
        else
            warn("[JBS] cues:", u85);
            u85 = v84;
        end;
    else
        u85 = v84;
    end;

    local v88;

    if p71 then
        v88 = p71.FromT;
    else
        v88 = p72;
    end;

    if v88 then
        local v89 = #v75.Notes + 1;

        for i, v in v75.Notes do
            if v.T >= v88 - 1e-6 then
                v89 = i;
                break;
            end;
        end;

        u83.AutoNext = v89;
    end;

    if p71 and p71.Chart then
        PracticeLoop.BindPass(p71, u70, v75, p68, Clock.AudioOffset);
    else
        local v90;

        if p71 then
            v90 = p71.OwnPart;
        else
            v90 = p71;
        end;

        u70:BindChart(v75, p68, v90);
    end;

    if p72 then
        u70.FromT = p72;

        for i, v in v75.Notes do
            if v.T < p72 - 1e-6 then
                u70:SetStandIn(i);
            end;
        end;
    end;

    local function mistake(p91, p92) -- Line: 392
        -- upvalues: RhythmHUD (ref), u65 (copy), u83 (copy)
        RhythmHUD.BreakCombo(p91);

        if u65 == "Live" then
            table.insert(u83.Queue, p92 and { 0, p92, 1 } or { 0, 0 });
        end;
    end;

    local v93 = p66.Parts and p66.Parts[p68];

    if v93 then
        v93 = Instruments.All[v93.Instrument];
    end;

    local Begin = RhythmHUD.Begin;
    local v94 = {
        Chart = v75,
        Session = u67,
        Plan = p66,
        Turns = v80,
        FromT = v88
    };
    local v95;

    if p71 then
        v95 = p71.ToT;
    else
        v95 = p71;
    end;

    v94.ToT = v95;
    v94.CountIn = u65 ~= "Live" and true or p72 ~= nil;
    v94.JoinIn = p72 ~= nil;
    v94.Featured = v79;
    local v96;

    if v93 == nil then
        v96 = false;
    else
        v96 = not v93.Mono;
    end;

    v94.Poly = v96;
    v94.Callbacks = {
        Hit = function(p97, p98, p99) -- Line: 409, Name: Hit
            -- upvalues: u83 (copy), u70 (copy), HitTiming (ref), u1 (ref), u65 (copy)
            local v100 = u83.Sheet.Notes[p97].T + p98 / 1000;

            if p99 then
                u70:OnHit(p97, v100);
            else
                u70:OnMiss(p97, true, v100);
            end;

            HitTiming.Add(u83, p97, p98 / 1000, u1.Autoplay);

            if u65 == "Live" or u83.ServerTracked then
                local Queue = u83.Queue;
                local v101 = {};

                if not p99 then
                    p98 = false;
                end;

                v101[1], v101[2] = p97, p98;
                table.insert(Queue, v101);
            end;
        end,

        Miss = function(p102) -- Line: 421, Name: Miss
            -- upvalues: u70 (copy), u65 (copy), u83 (copy)
            u70:OnMiss(p102);

            if u65 == "Live" or u83.ServerTracked then
                table.insert(u83.Queue, { p102, false });
            end;
        end,

        Near = function(p103, p104, p105, p106, p107) -- Line: 429, Name: Near
            -- upvalues: u70 (copy), HitTiming (ref), u83 (copy), u1 (ref), mistake (copy), u85 (ref)
            if (p103 == "spend" or p103 == "late") and p104 then
                u70:OnMiss(p104, true, p106);
                HitTiming.Add(u83, p104, p106 - u83.Sheet.Notes[p104].T, u1.Autoplay);

                if p103 == "late" then
                    mistake();
                end;
            elseif p103 == "free" then
                if u85 and u85:Press(p105, p106) then
                    return;
                end;

                if u70:Stray(p105, p106, p107) then
                    mistake("Wrong note", p106);
                end;
            end;
        end,

        Tail = function(p108, p109, p110) -- Line: 444, Name: Tail
            -- upvalues: RhythmHUD (ref), u70 (copy), u65 (copy), u83 (copy), u67 (copy), Clock (ref)
            if not (p109 or RhythmHUD.ChordHeld(p108)) then
                u70:OnLetGo(p108);
            end;

            if u65 == "Live" then
                local v111 = u83.Sheet.Notes[p108];
                local v112 = tonumber(p110) or (p109 and 1 or 0);
                local v113 = math.clamp(v112, 0, 1) * 1000 + 0.5;
                local math_floor_ret = math.floor(v113);
                local v114 = u67.StartTime + v111.T + v111.Hold - 0.5;
                local v115 = { p108, math_floor_ret, p109 and 1 or 0 };

                if v114 <= Clock.ServerNow() then
                    table.insert(u83.Queue, v115);

                    return;
                end;

                table.insert(u83.Tails, {
                    Due = v114,
                    Item = v115
                });
            end;
        end,

        Express = function(p116) -- Line: 466, Name: Express
            -- upvalues: u70 (copy)
            u70:Express(p116);
        end
    };
    Begin(v94);

    if #v76 > 0 then
        ImprovHUD.Begin({
            Plan = p66,
            Session = u67,
            Chair = p68,
            Windows = v76,
            Conductor = u70,
            Live = u65 == "Live",
            Wrap = p71 and p71.Seamless and {
                FromBeat = p71.FromBeat,
                ToBeat = p71.ToBeat
            } or nil
        });
    end;

    Input.SetMode("Rhythm");

    return u83;
end;

local function ownCheckLine(p117, p118, p119) -- Line: 487
    -- upvalues: PracticeLoop (copy), AudioEngine (copy), Input (copy)
    local Conductor2 = p117.Conductor;

    if not (Conductor2 and (Conductor2.Counts and type(p119) == "table")) then
        return nil;
    end;

    local v120;

    if p117.Loop and p117.Loop.Binding then
        v120 = p117.Loop;
    else
        v120 = nil;
    end;

    local v121;

    if v120 then
        v121 = v120.CheckBase;
    else
        v121 = v120;
    end;

    local v122 = PracticeLoop.CheckPass(p119, v121);
    local Counts = Conductor2.Counts;

    if (v122.Expect or 0) == 0 and (Counts.Played or 0) == 0 then
        return nil;
    end;

    local v123 = p117.Session and (p117.Session.SongId or "?") or "?";
    local v124 = AudioEngine.MixHealth();
    local v125 = v124.Probe or {};
    local Lean = AudioEngine.Lean;

    return string.format("%s (%s), %s %s %s%s, %s sound: %s. Presses: %d played, %d fluffed, %d missed, %d let go, %d locked out, %d on the beat (%d of them missed), %d at the press, %d early taps at the tap. Device: lead %.2f s, start delay %s ms, band level %d, %d band notes thinned (%s), %d notes started frozen since you joined (%d late); start by player: %s; %s; %s", AudioEngine.DeviceTag(), tostring(Input.DeviceKind()), tostring(v123), tostring(p117.Chair), tostring(p117.Difficulty), not v120 and "" or string.format(", pass %d", (tonumber(v120.Loops) or 0) + 1), Conductor2.LiveOwn and "live" or "delayed", PracticeLoop.OwnWords(v122, Counts, AudioEngine.HeldText()), Counts.Played or 0, Counts.Cracked or 0, Counts.Flubbed or 0, Counts.LetGo or 0, p118 and p118.Locked or 0, Counts.OnBeat or 0, Counts.Hushed or 0, Counts.AtPress or 0, Counts.Early or 0, v125.Lead or 0, tostring(v125.NeedMs or "?"), v124.Level or 0, v124.Thinned or 0, Lean.SkipText(), v124.Frozen or 0, v124.FrozenLate or 0, tostring(v125.KindsText or "?"), Lean.CapText(), Lean.StockText());
end;

local function endRun(p126) -- Line: 517
    -- upvalues: RhythmHUD (copy), AudioEngine (copy), ownCheckLine (copy), LocalPlayer (copy), ImprovHUD (copy), Input (copy), Clock (copy)
    if p126 and not p126.Ended then
        p126.Ended = true;
        pcall(RhythmHUD.Settle, p126.Session);
        local v127 = RhythmHUD.Stats();
        local success, result = pcall(AudioEngine.OwnCheckStats);

        if not success or type(result) ~= "table" then
            result = nil;
        end;

        local success2, result2 = pcall(ownCheckLine, p126, v127, result);

        if success2 and result2 then
            print("[JBS] audio: own-note check: " .. result2);
            pcall(function() -- Line: 531
                -- upvalues: LocalPlayer (ref), result2 (copy)
                LocalPlayer:SetAttribute("JBS_AudioCheck", os.date("!%H:%M UTC ") .. result2);
            end);
        end;

        if result and (p126.Loop and p126.Loop.Binding) then
            p126.Loop.CheckBase = result;
        end;

        if p126.Conductor and AudioEngine.Lean.Own == p126.Conductor.Counts then
            AudioEngine.Lean.Own = {};
        end;

        RhythmHUD.End();
        ImprovHUD.End();
        Input.SetMode(nil);
        Clock.LeadTarget = 0;

        return v127;
    end;
end;

local function flush(p128, p129) -- Line: 550
    -- upvalues: RhythmHUD (copy), Clock (copy), u64 (copy), Net (copy)
    if p129 and (p128 and not p128.Ended) then
        pcall(RhythmHUD.Settle, p128.Session);
    end;

    if not (p128 and (p128.Kind == "Live" or p128.ServerTracked)) then
        return;
    end;

    local v130 = Clock.ServerNow();

    if not p129 and v130 - p128.LastFlush < 0.25 then
        return;
    end;

    p128.LastFlush = v130;
    local v131 = u64[p128];

    if v131 then
        for _, v in v131:Take(Clock.JudgeTime(p128.Session, v130), p129) do
            table.insert(p128.Queue, {
                0,
                v,
                2,
                #v131.Marks
            });
        end;
    end;

    local v132 = {};

    for _, v in p128.Tails do
        if v.Due <= v130 or p129 then
            table.insert(p128.Queue, v.Item);
        else
            table.insert(v132, v);
        end;
    end;

    p128.Tails = v132;

    while #p128.Queue > 0 do
        local v133 = {};

        for i = 1, math.min(64, #p128.Queue) do
            v133[i] = p128.Queue[i];
            local _ = i;
        end;

        local v134 = {};

        for i = 65, #p128.Queue do
            table.insert(v134, p128.Queue[i]);
            local _ = i;
        end;

        p128.Queue = v134;
        Net.Event("Hits"):FireServer(v133, p128.Kind == "Practice" and "Practice" or nil);
    end;
end;

local function registerPractice(u135, u136) -- Line: 596
    -- upvalues: Actions (copy), u1 (copy)
    if u135.NoTrack then
        return;
    end;

    local Loop = u135.Loop;
    local u137 = {
        song = u135.Session.SongId,
        chair = u135.Chair,
        difficulty = u135.Difficulty,
        tempo = u135.Tempo,
        start = u135.Session.StartTime,
        from = Loop and Loop.FromT or nil,
        solo = u135.Solo
    };
    task.spawn(function() -- Line: 606
        -- upvalues: Actions (ref), u137 (copy), u1 (ref), u135 (copy), u136 (copy)
        local v138 = Actions.Call("PracticeRun", u137);
        local v139;

        if type(v138) == "table" and v138.ok then
            v139 = v138.data or (v138 or nil);
        else
            v139 = nil;
        end;

        if type(v139) == "table" and (v139.Tracked == true and (u1.Local == u135 and (u135.Run == u136 and not u136.Ended))) then
            u136.ServerTracked = true;
        end;
    end);
end;

local function fakeSoloChair() -- Line: 617
    -- upvalues: RunService (copy), LocalPlayer (copy)
    if not RunService:IsStudio() then
        return nil;
    end;

    local Attribute = LocalPlayer:GetAttribute("JBS_FakeSolo");

    if type(Attribute) == "string" and Attribute ~= "" then
        return Attribute;
    end;

    return nil;
end;

local function remoteMusician(p140) -- Line: 627
    -- upvalues: RunService (copy), LocalPlayer (copy), Config (copy), u1 (copy), State (copy)
    local v141;

    if RunService:IsStudio() then
        v141 = LocalPlayer:GetAttribute("JBS_FakeSolo");

        if type(v141) ~= "string" or v141 == "" then
            v141 = nil;
        end;
    else
        v141 = nil;
    end;

    if v141 == p140 then
        return {
            Difficulty = Config.DefaultDifficulty
        };
    end;

    local Live = u1.Live;
    local v142 = State.Current and State.Current.Band;
    local v143;

    if type(v142) == "table" and type(v142.Roster) == "table" then
        v143 = v142.Roster[p140] or nil;
    else
        v143 = nil;
    end;

    if type(v143) ~= "table" or (not v143.UserId or v143.UserId == LocalPlayer.UserId) then
        return nil;
    end;

    local Late = v143.Late;
    local v144;

    if Live and (type(Late) == "table" and (Late.Session == Live.Session.Id and type(Late.T) == "number")) then
        v144 = Late.T;
    else
        v144 = nil;
    end;

    return {
        Difficulty = v143.Difficulty or Config.DefaultDifficulty,
        FromT = v144
    };
end;

local function steer(p145) -- Line: 643
    -- upvalues: Clock (copy), LeadRule (copy), Players (copy), RunService (copy), LocalPlayer (copy), ImprovLead (copy), Input (copy), ImprovHUD (copy), RhythmHUD (copy)
    local v146 = Clock.ServerNow() - p145.Session.StartTime + Clock.Lead;
    local v147 = v146 - math.max(0, Clock.AudioOffset);
    local v148 = false;

    for _, v in p145.Windows do
        if v.StartT - 1.2 <= v147 and v147 <= v.EndT + 0.4 then
            v148 = true;
        end;
    end;

    for _, v in p145.Spans or {} do
        if v.StartT - 1.2 <= v147 and v147 <= v.EndT + 0.4 then
            v148 = true;
        end;
    end;

    local Listeners = LeadRule.Listeners;
    local Kind = p145.Kind;
    local v149 = #Players:GetPlayers();
    local v150;

    if RunService:IsStudio() then
        v150 = LocalPlayer:GetAttribute("JBS_FakeSolo");

        if type(v150) ~= "string" or v150 == "" then
            v150 = nil;
        end;
    else
        v150 = nil;
    end;

    local v151 = Listeners(Kind, v149, v150 ~= nil);
    Clock.LeadTarget = (not LeadRule.Want(p145, v146, Clock.Lead, v151) or p145.Ended) and 0 or ImprovLead;

    if v148 then
        if Input.Mode ~= "Improv" then
            Input.SetMode("Improv");
        end;

        ImprovHUD.Show(true);
        RhythmHUD.SetVisible(false);

        return;
    end;

    if Input.Mode ~= "Rhythm" then
        Input.SetMode("Rhythm");
    end;

    ImprovHUD.Show(false);
    RhythmHUD.SetVisible(true);
end;

local function soloCue(p152) -- Line: 685
    -- upvalues: AudioEngine (copy), Clock (copy)
    local Turns = p152.Turns;

    if not Turns or p152.Ended then
        return;
    end;

    local v153 = AudioEngine.MixerNow();
    local v154 = v153 + 0.25;

    while p152.CueNext <= #Turns do
        local v155 = Turns[p152.CueNext];

        if v155.First and not p152.Cued[v155.Slot] then
            local v156 = Clock.MixerAt(p152.Session.StartTime + v155.StartT - (v155.Lead or 0));

            if v154 < v156 then
                break;
            end;

            p152.CueNext = p152.CueNext + 1;
            p152.Cued[v155.Slot] = true;

            if v153 - 0.05 <= v156 then
                AudioEngine.PlayUIAt("SoloCue", v156, 0.75);
            elseif Clock.MixerAt(p152.Session.StartTime + v155.StartT) > v153 + 1 then
                AudioEngine.PlayUIAt("SoloCue", v153 + 0.03, 0.75);
            end;
        else
            p152.CueNext = p152.CueNext + 1;
        end;
    end;
end;

local function stopShow(p157) -- Line: 722
    -- upvalues: u1 (copy), PracticeLoop (copy)
    local Local = u1.Local;

    if Local and (Local.Kind == "Preview" and (Local.Hush and p157.Silent)) then
        p157:Halt();

        return;
    end;

    PracticeLoop.StopShow(p157, Local);
end;

local function stopLive() -- Line: 732
    -- upvalues: u1 (copy), Clock (copy), flush (copy), endRun (copy), PracticeLoop (copy), AudioEngine (copy)
    local Live = u1.Live;

    if not Live then
        return;
    end;

    u1.Live = nil;
    Clock.SetDriftActive(false);

    if Live.Run then
        local v158 = not Live.Run.Ended;
        flush(Live.Run, true);
        endRun(Live.Run);

        if v158 then
            PracticeLoop.DropWaiting();
        end;
    end;

    local Conductor2 = Live.Conductor;
    local Local = u1.Local;

    if Local and (Local.Kind == "Preview" and (Local.Hush and Conductor2.Silent)) then
        Conductor2:Halt();
    else
        PracticeLoop.StopShow(Conductor2, Local);
    end;

    AudioEngine.SetPerforming(false);

    if u1.Mode == "Performing" and u1.Mode ~= "Idle" then
        u1.Mode = "Idle";
        u1.ModeChanged:Fire("Idle");
    end;

    u1.LiveEnded:Fire();
end;

u1._StopLive = stopLive;

local function inPracticeRoom() -- Line: 763
    -- upvalues: LocalPlayer (copy)
    return LocalPlayer:GetAttribute("JBS_PracticeRoom") ~= nil;
end;

local function showDuringPractice(p159) -- Line: 766
    p159:SetSilent(true);
end;

local function resting(p160, p161) -- Line: 772
    if p160 then
        p160 = p160.Late;
    end;

    local v162;

    if type(p160) == "table" and p160.Rest == true then
        v162 = p160.Session == p161.Id;
    else
        v162 = false;
    end;

    return v162;
end;

local function letOwnVoicesGo() -- Line: 779
    -- upvalues: u1 (copy), LocalPlayer (copy), AudioEngine (copy)
    local Live = u1.Live;

    if Live and not (Live.Run or u1.Local) and LocalPlayer:GetAttribute("JBS_PracticeRoom") == nil then
        AudioEngine.DropOwnVoices();
    end;
end;

local function hushShow(p163, p164) -- Line: 789
    -- upvalues: Clock (copy)
    p163:SetSilent(true);
    p163.HushUntil = p164;
    Clock.SetDriftActive(false);
end;

local function unhushShow() -- Line: 797
    -- upvalues: u1 (copy), ReplayRules (copy), LocalPlayer (copy), TimingTest (copy), Clock (copy)
    local Live = u1.Live;

    if not (Live and Live.Conductor) then
        return;
    end;

    Live.Conductor.HushUntil = nil;
    local Local = u1.Local;
    local v165;

    if Local == nil then
        v165 = false;
    else
        v165 = Local.Kind == "Practice" and true or Local.Kind == "Replay";
    end;

    if not ReplayRules.KeepShowSilent(LocalPlayer:GetAttribute("JBS_PracticeRoom") ~= nil, TimingTest.IsOpen(), v165) then
        Live.Conductor:SetSilent(false);
        Clock.SetDriftActive(not Live.Stopped);
    end;
end;

local function startLive(u166) -- Line: 811
    -- upvalues: stopLive (copy), buildPlan (copy), State (copy), u1 (copy), Conductor (copy), remoteMusician (copy), Clock (copy), newRun (copy), Config (copy), AudioEngine (copy), LocalPlayer (copy), TimingTest (copy)
    stopLive();

    if not u166 then
        return;
    end;

    local v167, v168 = buildPlan(u166.SongId, u166.Assignments, u166.Variants, nil, u166.Jam);

    if not v167 then
        warn("[JBS] could not rebuild the arrangement:", v168);

        return;
    end;

    local v169, v170 = State.MyChair();
    local v171;

    if v170 then
        v171 = v170.Late;
    else
        v171 = v170;
    end;

    local v172;

    if type(v171) == "table" and v171.Rest == true then
        v172 = v171.Session == u166.Id;
    else
        v172 = false;
    end;

    if v172 then
        v169 = nil;
        v170 = nil;
    end;

    if v169 and v170 then
        u1.StopReplay();
        u1.StopPreview();
    end;

    local v177 = Conductor.new({
        Spatial = true,
        Live = true,
        Plan = v167,
        StartTime = u166.StartTime,
        MyChair = v169,
        RemoteMusician = remoteMusician,

        ChartFor = function(p173, p174, p175) -- Line: 834, Name: ChartFor
            -- upvalues: u1 (ref), u166 (copy)
            local Live = u1.Live;
            local v176;

            if Live and Live.Plan == p173 then
                v176 = Live.Session;
            else
                v176 = u166;
            end;

            return u1.LiveChart(v176, p174, p175, p173);
        end
    });
    local v178 = Clock.ServerNow() - u166.StartTime;

    if v178 > 0 then
        v177:SeekBeat(v178 / v167.SecPerBeat);
    end;

    local v179 = {
        Session = u166,
        Plan = v167,
        Conductor = v177,
        Chair = v169
    };
    u1.Live = v179;

    if v169 and v170 then
        if u1.Local then
            u1.StopPractice();
        end;

        u1.CloseCalibrationForSong();
        local Late = v170.Late;
        local v180;

        if type(Late) == "table" and (Late.Session == u166.Id and type(Late.T) == "number") then
            v180 = Late.T;
        else
            v180 = nil;
        end;

        v179.Run = newRun("Live", v167, u166, v169, v170.Difficulty or Config.DefaultDifficulty, v177, nil, v180);
        v179.FromT = v180;
        AudioEngine.SetPerforming(true);

        if u1.Mode ~= "Performing" then
            u1.Mode = "Performing";
            u1.ModeChanged:Fire("Performing");
        end;
    elseif u1.Local and u1.Local.Kind == "Practice" then
        v177:SetSilent(true);
    elseif u1.Local and u1.Local.Kind == "Preview" then
        if u1.Local.Hush then
            local HushUntil = u1.Local.HushUntil;
            v177:SetSilent(true);
            v177.HushUntil = HushUntil;
            Clock.SetDriftActive(false);
        else
            u1.StopPreview();
        end;
    end;

    if not (v179.Run or LocalPlayer:GetAttribute("JBS_PracticeRoom") == nil and not TimingTest.IsOpen()) then
        v177:SetSilent(true);
    end;

    if not (v179.Run or (not u1.Local or u1.Local.Kind ~= "Replay")) then
        v177:SetSilent(true);
    end;

    local Live = u1.Live;

    if Live and not (Live.Run or u1.Local) and LocalPlayer:GetAttribute("JBS_PracticeRoom") == nil then
        AudioEngine.DropOwnVoices();
    end;

    Clock.SetDriftActive(not v177.Silent and not v177.Through);
    local LiveStarted = u1.LiveStarted;
    local v181 = {
        Plan = v167,
        Session = u166,
        Chair = v169
    };
    v181.Chart = v179.Run and v179.Run.Sheet;
    LiveStarted:Fire(v181);
end;

u1._StartLive = startLive;

function u1.RebindOwnChart(...) -- Line: 895
    -- upvalues: args (copy), u1 (copy), Clock (copy), Charts (copy), soloTurns (copy), RhythmHUD (copy), u64 (copy), improvSpans (copy), ImprovHUD (copy)
    local v182, v183 = args(...);
    local Live = u1.Live;
    local v184;

    if Live then
        v184 = Live.Run;
    else
        v184 = Live;
    end;

    if not (v184 and (not v184.Ended and v184.Kind == "Live")) then
        return false, "no live run";
    end;

    if type(v183) ~= "table" or (type(v183.Notes) ~= "table" or type(v183.Group) ~= "table") then
        return false, "no chart";
    end;

    local v185 = v182 or v184.Plan;
    local FromT = Live.FromT;
    local v186 = Clock.ServerNow() - v184.Session.StartTime + Clock.Lead;
    local v187 = {};

    for _, v in v184.Windows do
        if v.StartT - 1.2 <= v186 then
            table.insert(v187, v);
        end;
    end;

    for _, v in Charts.ImprovWindows(v185, v184.Chair) do
        if v186 < v.StartT - 1.2 and (not FromT or v.EndT > FromT + 1e-6) then
            table.insert(v187, v);
        end;
    end;

    table.sort(v187, function(p188, p189) -- Line: 918
        return p188.StartBeat < p189.StartBeat;
    end);
    local v190 = soloTurns(v185, v184.Chair, v187, v184.Featured);

    if FromT then
        v190 = {};

        for _, v in v190 do
            if v.EndT > FromT + 1e-6 then
                table.insert(v190, v);
            end;
        end;
    end;

    local v191 = RhythmHUD.ReplaceChart(v183, v190) or RhythmHUD.FirstChange(v184.Sheet, v183);
    v184.Conductor:RebindChart(v183, v191);

    if FromT then
        for i = v191, #v183.Notes do
            local v192;

            if v183.Notes[i].T < FromT - 1e-6 then
                v184.Conductor:SetStandIn(i);
                v192 = i;
            else
                v192 = i;
            end;
        end;
    end;

    v184.Chart = v183;
    v184.Sheet = v183;
    v184.Plan = v185;
    v184.Windows = v187;
    v184.Turns = v190;
    local v193 = u64[v184];

    if v193 then
        local success, result = pcall(v193.Relay, v193, v183, v187, v186);

        if success then
            v184.Chart = v193.Chart;
        else
            u64[v184] = nil;
            warn("[JBS] cues:", result);
        end;
    end;

    v184.Spans = improvSpans(v185, v183, v187);
    v184.CueNext = 1;

    if v184.AutoNext and v191 < v184.AutoNext then
        v184.AutoNext = v191;
    end;

    for _, v in { v184.AutoRush or {}, v184.AutoJit or {} } do
        local v194 = v;

        for i in v do
            if v191 <= i then
                v194[i] = nil;
            end;
        end;
    end;

    local v195 = nil;

    if #v187 > 0 and not ImprovHUD.Active then
        ImprovHUD.Begin({
            Live = true,
            Plan = v185,
            Session = v184.Session,
            Chair = v184.Chair,
            Windows = v187,
            Conductor = v184.Conductor
        });
        v195 = "Begin";
    elseif #v187 > 0 then
        ImprovHUD.SetWindows(v187);
        v195 = "Set";
    elseif ImprovHUD.Active then
        ImprovHUD.End();
        v195 = "End";
    end;

    return true, {
        FirstDiff = v191,
        Notes = #v183.Notes,
        Windows = #v187,
        Turns = #v190,
        Improv = v195
    };
end;

local function practiceLoop(p196, p197) -- Line: 984
    -- upvalues: PracticeLoop (copy), Timing (copy)
    local Loop = p196.Loop;
    local v198 = p197.Meter or 4;
    local v199 = nil;
    local v200 = nil;
    local v201;

    if type(p196.ImprovOnly) == "table" then
        v201 = p196.ImprovOnly;
    elseif type(p196.Section) == "table" then
        v201 = p196.Section;
    else
        v201 = nil;
    end;

    if v201 then
        v199, v200 = PracticeLoop.Span(p197, v201);
    elseif Loop == "Solo" then
        local v202 = p197.Slots and p197.Slots[1];

        if v202 then
            v199 = v202.StartBeat;
            v200 = v202.EndBeat;
        end;
    elseif Loop == "Bars" or type(Loop) == "table" then
        local v203 = type(Loop) ~= "table" and {
            From = p196.FromBar,
            To = p196.ToBar
        } or Loop;
        local EndBeat = p197.EndBeat;

        if Timing.MusicalBeat then
            EndBeat = Timing.MusicalBeat(p197, EndBeat);
        end;

        local math_floor_ret = math.floor(EndBeat / v198 + 0.5);
        local math_max_ret = math.max(1, math_floor_ret);
        local v204 = tonumber(v203.From) or 1;
        local math_floor_ret2 = math.floor(v204);
        local math_clamp_ret = math.clamp(math_floor_ret2, 1, math_max_ret);
        local v205 = tonumber(v203.To) or math_clamp_ret;
        local math_floor_ret3 = math.floor(v205);
        local math_clamp_ret2 = math.clamp(math_floor_ret3, math_clamp_ret, math_max_ret);
        v199 = (math_clamp_ret - 1) * v198;

        if Timing.ClockBeat then
            v199 = Timing.ClockBeat(p197, v199);
        end;

        local EndBeat2 = p197.EndBeat;
        local v206 = math_clamp_ret2 * v198;

        if Timing.ClockBeat then
            v206 = Timing.ClockBeat(p197, v206);
        end;

        v200 = math.min(EndBeat2, v206);
    end;

    if v199 then
        local v207;

        if Timing.MusicalBeat then
            v207 = Timing.MusicalBeat(p197, v200);
        else
            v207 = v200;
        end;

        local v208;

        if Timing.MusicalBeat then
            v208 = Timing.MusicalBeat(p197, v199);
        else
            v208 = v199;
        end;

        if v207 - v208 >= v198 - 1e-6 then
            local SecPerBeat = p197.SecPerBeat;

            if not v201 then
                return {
                    Passes = 0,
                    FromBeat = v199,
                    ToBeat = v200,
                    FromT = v199 * SecPerBeat,
                    ToT = v200 * SecPerBeat,
                    Kind = Loop == "Solo" and "Solo" or "Bars"
                };
            end;

            local v209 = v201 == p196.ImprovOnly;

            return {
                Passes = 0,
                FromBeat = v199,
                ToBeat = v200,
                FromT = v199 * SecPerBeat,
                ToT = v200 * SecPerBeat,
                Kind = v209 and "Improv" or "Section",
                Name = type(v201.Name) ~= "string" and "" or string.sub(v201.Name, 1, 60),
                Seamless = v209 or nil
            };
        end;
    end;

    return nil;
end;

local function practiceRefusal(p210) -- Line: 1021
    -- upvalues: u1 (copy), State (copy), FirstSong (copy), Songs (copy), Progression (copy), Timing (copy), RunService (copy), PracticeLoop (copy), PracticeSections (copy), Settings (copy), Config (copy)
    if u1.Live and u1.Live.Run then
        return "You are performing right now.";
    end;

    if State.EncoreOn() and State.AmFeatured() then
        return State.DuetOn() and "Your Duet is on. You can practice after it." or "Your Featured Encore is on. You can practice after it.";
    end;

    if not FirstSong.In(p210.SongId) then
        return "That song is still loading.";
    end;

    if not Songs.ById[p210.SongId] then
        return "Choose a song.";
    end;

    if not (p210.Improv ~= true and p210.Mode ~= "Improv" or State.HasPass("ImprovPass")) then
        return "Improvising needs the Improvised Solos pass.";
    end;

    local DifficultyLock = Progression.DifficultyLock;
    local v211 = Timing.CurrentDifficultyId(p210.Difficulty);
    local v212 = DifficultyLock(v211, State.Profile and State.Profile.Reputation);

    if v212 and (p210.Unlock ~= true or not RunService:IsStudio()) then
        return string.format("%s opens at the rank %s.", Timing.DifficultyName(p210.Difficulty), v212);
    end;

    if type(p210.Section) == "table" and (type(p210.ImprovOnly) ~= "table" and (p210.Improv ~= true and p210.Mode ~= "Improv")) then
        local v213 = p210.Chair or "ALTO_LEAD";
        local v214, v215 = PracticeLoop.SectionSolo(p210.SongId, v213, {
            Slot = PracticeSections.SlotToTake(p210.Section)
        });

        if not v214 then
            return "Your instrument can\'t take that solo (" .. tostring(v215) .. ").";
        end;

        local v216 = Timing.CurrentDifficultyId(p210.Difficulty) or (Timing.CurrentDifficultyId(Settings.Get().Difficulty) or Config.DefaultDifficulty);

        if v214 == "Part" and PracticeLoop.SectionNotes(p210.SongId, v213, v216, p210.Section) == 0 then
            return PracticeSections.REST_REFUSAL;
        end;
    end;

    return nil;
end;

function u1.CanPractice(...) -- Line: 1065
    -- upvalues: practiceRefusal (copy), args (copy)
    local v217 = practiceRefusal(args(...) or {});

    return v217 == nil, v217;
end;

function u1.PracticeInstrument(...) -- Line: 1074
    -- upvalues: args (copy), u1 (copy), Shared (copy), Songs (copy), Arranger (copy)
    local v218, v219 = args(...);
    local Local = u1.Local;

    if Local and (Local.Kind == "Practice" and (Local.Session.SongId == v218 and (Local.Chair == v219 and Local.Plan.Parts[v219]))) then
        return Local.Plan.Parts[v219].Instrument;
    end;

    local v220 = require(Shared.Chairs).ById[v219];
    local v221 = Songs.ById[v218];

    if not (v220 and v221) then
        return v220 and v220.Default or nil;
    end;

    local success, result = pcall(Arranger.ResolveVariants, v221);

    return success and type(result) == "table" and result[v219] or v220.Default;
end;

function u1.StartPractice(...) -- Line: 1089
    -- upvalues: args (copy), practiceRefusal (copy), Timing (copy), Settings (copy), Config (copy), Songs (copy), u1 (copy), Arranger (copy), PracticeSections (copy), PracticeLoop (copy), Charts (copy), practiceLoop (copy), Clock (copy), loopPlan (copy), Conductor (copy), Input (copy), newRun (copy), registerPractice (copy)
    local v222 = args(...) or {};
    local v223 = practiceRefusal(v222);

    if v223 then
        return false, v223;
    end;

    local SongId = v222.SongId;
    local v224 = v222.Chair or "ALTO_LEAD";
    local v225 = Timing.CurrentDifficultyId(v222.Difficulty) or (Timing.CurrentDifficultyId(Settings.Get().Difficulty) or Config.DefaultDifficulty);
    local v226 = tonumber(v222.Tempo) or 1;
    local math_clamp_ret = math.clamp(v226, 0.6, 1);
    local v227 = Songs.ById[SongId];
    u1.StopPractice();
    u1.StopPreview();
    u1.StopReplay();
    local v228 = v222.Improv == true and true or v222.Mode == "Improv";
    local v229 = Arranger.Plan(v227);
    local u230 = Arranger.DefaultAssignments(v227, v229);
    local v231 = nil;
    local v232;

    if type(v222.ImprovOnly) == "table" then
        v232 = v222.ImprovOnly;
    elseif type(v222.Section) == "table" then
        v232 = v222.Section;
    else
        v232 = nil;
    end;

    if not v228 then
        if v232 == nil then
            v228 = false;
        else
            v228 = v232 == v222.ImprovOnly;
        end;
    end;

    local v233 = PracticeSections.SlotToTake(v222.ImprovOnly);

    if v233 and not u230[v233] then
        v233 = nil;
    end;

    if v222.Improv == nil and not (v222.Solo or (v228 or (v222.Loop == "Solo" or v233))) then
        if v232 and v232 == v222.Section then
            local v234 = PracticeSections.SlotToTake(v222.Section);

            if v234 and u230[v234] then
                local v235, v236 = PracticeLoop.SectionSolo(SongId, v224, {
                    Slot = v234
                });

                if v235 == "Take" then
                    u230[v234] = PracticeSections.TakeSolo(u230[v234], v224);
                elseif not v235 then
                    return false, "Your instrument can\'t take that solo (" .. tostring(v236) .. ").";
                end;
            end;
        end;
    else
        local v237 = v233 or 1;

        if u230[v237] then
            v231 = v228 and "Improv" or "Written";
            u230[v237] = {
                Chair = v224,
                Mode = v231
            };
        end;
    end;

    local u238 = Songs.ById[SongId];
    local v239, v240;

    if u238 then
        local u241 = nil;
        local u242 = nil;
        local v243;
        v243, v239 = pcall(function() -- Line: 130
            -- upvalues: u230 (copy), Arranger (ref), u238 (copy), u241 (copy), u242 (copy)
            local v244 = u230 or Arranger.DefaultAssignments(u238, Arranger.Plan(u238, u241));

            return Arranger.Build(u238, v244, u242 or Arranger.ResolveVariants(u238), u241);
        end);

        if v243 then
            v240, v239 = Charts.AtTempo(v239, math_clamp_ret);
        else
            v240 = nil;
        end;
    else
        v239 = "Unknown song " .. tostring(SongId);
        v240 = nil;
    end;

    if not v240 then
        return false, tostring(v239);
    end;

    local SecPerBeat = v240.SecPerBeat;
    local v245 = practiceLoop(v222, v240);

    if v232 and not v245 then
        return false, "That part of the song could not be found.";
    end;

    if v245 and v245.Kind == "Section" then
        local v246 = Charts.Build(v240, v224, v225);

        if PracticeLoop.CountIn(v246, v245.FromT, v245.ToT) == 0 then
            return false, PracticeSections.REST_REFUSAL;
        end;

        v245.Chart = v246;
    end;

    if v245 and v245.Seamless then
        v245.OwnPart = v240.Parts[v224];
        v240 = PracticeLoop.WithoutChair(v240, v224, v245.FromBeat, v245.ToBeat);

        if not v233 then
            v245.Windows = { PracticeLoop.FreeWindow(v240, v245.FromBeat, v245.ToBeat) };
        end;
    end;

    local v247 = v240.Meter or 4;
    local v248 = not v245 and 0 or v245.FromBeat;
    local v249;

    if Timing.SecPerBeatAt then
        v249 = Timing.SecPerBeatAt(v240, v248);
    else
        v249 = v240.SecPerBeat;
    end;

    local v250 = 1.5 + v247 * v249;
    local v251 = {
        Id = "practice",
        SongId = SongId
    };

    if v245 then
        v251.StartTime = Clock.ServerNow() + v250 - v245.FromT;
        v251.EndTime = v251.StartTime + v245.ToT;
    else
        v251.StartTime = Clock.ServerNow() + v250;
        v251.EndTime = v251.StartTime + v240.EndBeat * SecPerBeat;
    end;

    local v252 = {};

    if v222.Isolate then
        for i in v240.Parts do
            if i ~= v224 and i ~= "DRUMS" then
                v252[i] = true;
            end;
        end;

        for i in v240.Backing or {} do
            v252[i] = true;
        end;
    end;

    local v253;

    if v245 then
        v253 = loopPlan(v240, v245.FromBeat, v245.ToBeat);
    else
        v253 = v240;
    end;

    local v254 = Conductor.new({
        Spatial = false,
        Plan = v253,
        StartTime = v251.StartTime,
        Muted = v252
    });

    if v245 then
        v254:SeekBeat(v245.FromBeat);
    end;

    local v255 = v240.Meter or 4;
    local v256;

    if v245 then
        local FromBeat = v245.FromBeat;

        if Timing.MusicalBeat then
            FromBeat = Timing.MusicalBeat(v240, FromBeat);
        end;

        v256 = math.floor(FromBeat + 0.5);
    else
        v256 = 0;
    end;

    local v257 = {
        On = v222.Metronome == true,
        Next = v256 - v255
    };

    if v245 then
        v257.CountFrom = v256 - v255;
        v257.CountTo = v256;
    end;

    local v258 = {
        Kind = "Practice",
        Plan = v240,
        CondPlan = v253,
        Session = v251,
        Conductor = v254,
        Chair = v224,
        Tempo = math_clamp_ret,
        Difficulty = v225,
        Muted = v252,
        Loop = v245,
        Metro = v257,
        Solo = v231,
        Room = tonumber(v222.Room),
        NoTrack = v232 ~= nil and true or nil
    };
    u1.Local = v258;
    Input.SetContext("Practice", true);
    v258.Run = newRun("Practice", v240, v251, v224, v225, v254, v245);

    if v245 and v245.Seamless then
        PracticeLoop.Begin(v258);
    end;

    registerPractice(v258, v258.Run);

    if u1.Live then
        u1.Live.Conductor:SetSilent(true);
        Clock.SetDriftActive(false);
    end;

    if u1.Mode ~= "Practice" then
        u1.Mode = "Practice";
        u1.ModeChanged:Fire("Practice");
    end;

    return true;
end;

function u1.SetMetronome(...) -- Line: 1224
    -- upvalues: args (copy), u1 (copy)
    local v259 = args(...);
    local Local = u1.Local;

    if not (Local and (Local.Kind == "Practice" and Local.Metro)) then
        return false;
    end;

    Local.Metro.On = v259 == true;

    return Local.Metro.On;
end;

function u1.PracticeInfo() -- Line: 1234
    -- upvalues: u1 (copy)
    local Local = u1.Local;

    if not Local or Local.Kind ~= "Practice" then
        return nil;
    end;

    local Loop = Local.Loop;
    local v260 = {
        SongId = Local.Session.SongId,
        Chair = Local.Chair,
        Tempo = Local.Tempo,
        Metronome = Local.Metro and Local.Metro.On or false
    };
    local v261;

    if Loop then
        v261 = Loop.Kind;
    else
        v261 = Loop;
    end;

    v260.Loop = v261;
    local v262;

    if Loop then
        v262 = Loop.FromBeat;
    else
        v262 = Loop;
    end;

    v260.FromBeat = v262;
    local v263;

    if Loop then
        v263 = Loop.ToBeat;
    else
        v263 = Loop;
    end;

    v260.ToBeat = v263;
    v260.Passes = Loop and (Loop.Passes or 0) or 0;
    v260.Best = Loop and Loop.Best and Loop.Best.Accuracy;
    v260.Last = Loop and Loop.Last and Loop.Last.Accuracy;
    local v264;

    if Loop then
        v264 = Loop.Name;
    else
        v264 = Loop;
    end;

    v260.Name = v264;
    v260.Loops = Loop and (Loop.Loops or (Loop.Passes or 0)) or 0;

    if Loop then
        Loop = Loop.Round;
    end;

    v260.Round = Loop;

    return v260;
end;

local function updateMetronome(p265) -- Line: 1250
    -- upvalues: AudioEngine (copy), Timing (copy), Clock (copy), PracticeLoop (copy), updateMetronome (copy)
    local Metro = p265.Metro;

    if not Metro then
        return;
    end;

    local Plan = p265.Plan;
    local v266 = Plan.Meter or 4;
    local v267 = Metro.StartT or p265.Session.StartTime;
    local v268 = AudioEngine.MixerNow();
    local v269 = v268 + math.max(0.35, AudioEngine.BandLead());
    local v270;

    if p265.Loop then
        v270 = p265.Loop.ToBeat;
    else
        v270 = Plan.EndBeat;
    end;

    if Timing.MusicalBeat then
        v270 = Timing.MusicalBeat(Plan, v270);
    end;

    local v271 = math.ceil(v270 - 1e-6) - 1;
    local v272 = Metro.CountTo or 0;
    local v273;

    if Timing.BeatTime then
        v273 = Timing.BeatTime(Plan, v272);
    else
        v273 = v272 * Plan.SecPerBeat;
    end;

    local v274;

    if Timing.ClockBeat then
        v274 = Timing.ClockBeat(Plan, v272);
    else
        v274 = v272;
    end;

    local v275;

    if Timing.SecPerBeatAt then
        v275 = Timing.SecPerBeatAt(Plan, v274);
    else
        v275 = Plan.SecPerBeat;
    end;

    while Metro.Next <= v271 do
        local Next = Metro.Next;
        local v276;

        if Next < v272 then
            v276 = v273 - (v272 - Next) * v275;
        elseif Timing.BeatTime then
            v276 = Timing.BeatTime(Plan, Next);
        else
            v276 = Next * Plan.SecPerBeat;
        end;

        local v277 = Clock.MixerAt(v267 + v276);

        if v269 < v277 then
            break;
        end;

        Metro.Next = Metro.Next + 1;
        local v278;

        if Metro.CountFrom == nil or Metro.CountFrom > Next then
            v278 = false;
        else
            v278 = Next < Metro.CountTo;
        end;

        if (Metro.On or v278) and v268 - 0.03 <= v277 then
            AudioEngine.PlayUIAt(Next % v266 == 0 and "MetroHigh" or "MetroLow", v277, 0.8);
        end;
    end;

    if v271 < Metro.Next and (p265.Loop and p265.Loop.Seamless) then
        local MetroRound = PracticeLoop.MetroRound;
        local FromBeat = p265.Loop.FromBeat;

        if Timing.MusicalBeat then
            FromBeat = Timing.MusicalBeat(Plan, FromBeat);
        end;

        if MetroRound(p265, (math.floor(FromBeat + 0.5))) then
            updateMetronome(p265);
        end;
    end;
end;

local function restartLoop(p279) -- Line: 1289
    -- upvalues: flush (copy), endRun (copy), Timing (copy), State (copy), PracticeLoop (copy), Clock (copy), Conductor (copy), newRun (copy), registerPractice (copy)
    local Loop = p279.Loop;
    flush(p279.Run, true);
    local v280 = endRun(p279.Run);

    if v280 and v280.Count > 0 then
        Loop.Passes = Loop.Passes + 1;
        local v281 = Timing.Accuracy(v280.WeightSum, v280.Count);
        Loop.Last = {
            Accuracy = v281,
            MaxCombo = v280.MaxCombo,
            Stats = v280
        };
        local v282 = not Loop.Best or Loop.Best.Accuracy < v281;

        if v282 then
            Loop.Best = Loop.Last;
        end;

        if Loop.Kind ~= "Section" then
            State.Notified:Fire({
                Kind = "Toast",
                Style = v282 and Loop.Passes > 1 and "Success" or "Info",
                Text = string.format("Pass %d: %s  %.2f%%%s", Loop.Passes, Timing.Grade(v281), v281, Loop.Passes <= 1 and "" or string.format("  ·  best %.2f%%", Loop.Best.Accuracy))
            });
        end;
    end;

    Loop.Loops = (Loop.Loops or 0) + 1;
    local Changed = PracticeLoop.Changed;
    local v283 = {
        Kind = Loop.Kind,
        Name = Loop.Name,
        Loops = Loop.Loops
    };
    v283.Last = Loop.Last and Loop.Last.Accuracy;
    Changed:Fire(v283);
    p279.Conductor.Stopped = true;
    local Plan = p279.Plan;
    local v284 = Plan.Meter or 4;
    local v285 = {
        Id = "practice",
        SongId = p279.Session.SongId
    };
    local v286 = Clock.ServerNow() + 0.3;
    local FromBeat = Loop.FromBeat;
    local v287;

    if Timing.SecPerBeatAt then
        v287 = Timing.SecPerBeatAt(Plan, FromBeat);
    else
        v287 = Plan.SecPerBeat;
    end;

    v285.StartTime = v286 + v284 * v287 - Loop.FromT;
    v285.EndTime = v285.StartTime + Loop.ToT;
    p279.Session = v285;
    local v288 = Conductor.new({
        Spatial = false,
        Plan = p279.CondPlan,
        StartTime = v285.StartTime,
        Muted = p279.Muted
    });
    v288:SeekBeat(Loop.FromBeat);
    p279.Conductor = v288;

    if p279.Metro then
        local FromBeat2 = Loop.FromBeat;

        if Timing.MusicalBeat then
            FromBeat2 = Timing.MusicalBeat(Plan, FromBeat2);
        end;

        local math_floor_ret = math.floor(FromBeat2 + 0.5);
        p279.Metro.Next = math_floor_ret - v284;
        local Metro = p279.Metro;
        p279.Metro.CountFrom = math_floor_ret - v284;
        Metro.CountTo = math_floor_ret;
    end;

    p279.Run = newRun("Practice", Plan, v285, p279.Chair, p279.Difficulty, v288, Loop);
    registerPractice(p279, p279.Run);
end;

function u1.StopPractice(...) -- Line: 1330
    -- upvalues: u1 (copy), flush (copy), endRun (copy), PracticeLoop (copy), Input (copy), LocalPlayer (copy), Clock (copy), letOwnVoicesGo (copy), Timing (copy), State (copy)
    local Local = u1.Local;

    if not Local or Local.Kind ~= "Practice" then
        return;
    end;

    u1.Local = nil;
    pcall(flush, Local.Run, true);
    local v289 = endRun(Local.Run);
    PracticeLoop.DropWaiting();
    Input.SetContext("Practice", false);
    Local.Conductor:Stop();
    PracticeLoop.Stop(Local);

    if u1.Live and LocalPlayer:GetAttribute("JBS_PracticeRoom") == nil then
        u1.Live.Conductor:SetSilent(false);
        Clock.SetDriftActive(not u1.Live.Stopped);
    end;

    task.delay(10, letOwnVoicesGo);

    if u1.Mode == "Practice" and u1.Mode ~= "Idle" then
        u1.Mode = "Idle";
        u1.ModeChanged:Fire("Idle");
    end;

    local Loop = Local.Loop;

    if Loop and (Loop.Last and (not v289 or v289.Count < 8)) then
        v289 = Loop.Last.Stats;
    end;

    if v289 and v289.Count > 0 then
        local v290 = Timing.Accuracy(v289.WeightSum, v289.Count);
        local v291 = {
            SongId = Local.Session.SongId,
            Chair = Local.Chair,
            Difficulty = Local.Run.Difficulty,
            Tempo = Local.Tempo,
            Accuracy = v290,
            Grade = Timing.Grade(v290),
            MaxCombo = v289.MaxCombo,
            Counts = v289.Counts
        };
        local v292;

        if Loop then
            v292 = Loop.Passes > 0;
        else
            v292 = Clock.ServerNow() >= Local.Session.EndTime - 1;
        end;

        v291.Complete = v292;
        local v293;

        if Loop then
            v293 = Loop.Kind;
        else
            v293 = Loop;
        end;

        v291.Loop = v293;
        local v294;

        if Loop then
            v294 = Loop.Passes;
        else
            v294 = Loop;
        end;

        v291.Passes = v294;
        v291.Best = Loop and Loop.Best and Loop.Best.Accuracy;
        u1.PracticeFinished:Fire(v291);

        if not (Local.Room and (v291.Complete and not Loop or Local.NoTrack)) then
            local string_format_ret = string.format("Practice: %s  %.2f%%  max combo %d", v291.Grade, v290, v289.MaxCombo);

            if Loop and Loop.Passes > 0 then
                string_format_ret = string_format_ret .. string.format("  ·  %d pass%s, best %.2f%%", Loop.Passes, Loop.Passes == 1 and "" or "es", Loop.Best.Accuracy);
            end;

            if Local.Tempo < 0.999 then
                string_format_ret = string_format_ret .. string.format("  ·  at %d%% tempo", (math.floor(Local.Tempo * 100 + 0.5)));
            end;

            State.Notified:Fire({
                Kind = "Toast",
                Style = "Info",
                Text = string_format_ret
            });
        end;
    end;
end;

local u295 = Config.Duet and Config.Duet.HushHold or 20;

local function previewInfo() -- Line: 1395
    -- upvalues: u1 (copy), Clock (copy)
    local Local = u1.Local;

    if not (Local and (Local.Kind == "Preview" and Local.Hush)) then
        return {
            State = "Idle",
            Progress = 0
        };
    end;

    local v296 = {
        State = "Playing",
        SongId = Local.SongId,
        Start = Local.Start,
        Stop = Local.Stop,
        Seconds = Local.Seconds
    };
    local v297 = (Clock.ServerNow() - Local.Start) / math.max(0.001, Local.Stop - Local.Start);
    v296.Progress = math.clamp(v297, 0, 1);

    return v296;
end;

local function firePreview(p298) -- Line: 1404
    -- upvalues: previewInfo (copy), u1 (copy)
    local v299 = previewInfo();
    v299.Why = p298;
    u1.PreviewChanged:Fire(v299);
end;

local function previewFacts(p300) -- Line: 1411
    -- upvalues: u1 (copy), Songs (copy), State (copy), TimingTest (copy), FirstSong (copy)
    local Live = u1.Live;
    local Local = u1.Local;
    local v301;

    if type(p300) == "string" then
        v301 = Songs.ById[p300] ~= nil;
    else
        v301 = false;
    end;

    local v302 = {
        Known = v301
    };
    local v303;

    if Live == nil or Live.Run == nil then
        v303 = false;
    else
        v303 = not Live.Run.Ended;
    end;

    v302.Playing = v303;
    local v304 = State.EncoreOn() and State.AmFeatured();
    v302.MyMoment = v304;
    local v305;

    if Local == nil then
        v305 = false;
    else
        v305 = Local.Kind == "Practice";
    end;

    v302.Practicing = v305;
    v302.TimingTest = TimingTest.IsOpen();

    if v301 then
        v301 = FirstSong.In(p300);
    end;

    v302.Loaded = v301;

    return v302;
end;

local function stopPreview(p306) -- Line: 1425
    -- upvalues: u1 (copy), PreviewRules (copy), Clock (copy), unhushShow (copy)
    local Local = u1.Local;

    if not Local or Local.Kind ~= "Preview" then
        return nil;
    end;

    u1.Local = nil;
    local success, result = pcall(function() -- Line: 1432
        -- upvalues: Local (copy), PreviewRules (ref), Clock (ref)
        if Local.Hush and PreviewRules.StopKind(Clock.ServerNow(), Local.ClipEnd) == "Halt" then
            Local.Conductor:Halt();

            return;
        end;

        Local.Conductor:Stop();
    end);

    if not success then
        warn("[JBS] preview stop:", result);
    end;

    if Local.Hush and not p306 then
        unhushShow();
    end;

    if u1.Mode == "Preview" and u1.Mode ~= "Idle" then
        u1.Mode = "Idle";
        u1.ModeChanged:Fire("Idle");
    end;

    return Local;
end;

function u1.PreviewSong(...) -- Line: 1453
    -- upvalues: args (copy), PreviewRules (copy), previewFacts (copy), u1 (copy), State (copy), FirstSong (copy), Songs (copy), Arranger (copy), Charts (copy), PreviewWindow (copy), stopPreview (copy), Clock (copy), Conductor (copy), loopPlan (copy), u295 (copy), previewInfo (copy)
    local v307, v308 = args(...);
    local v309;

    if type(v308) == "table" then
        v309 = v308.Hush == true;
    else
        v309 = false;
    end;

    if v309 then
        local v310, v311 = PreviewRules.Refusal((previewFacts(v307)));

        if v310 then
            local Local = u1.Local;

            if v311 == PreviewRules.CODE.Loading and (Local and (Local.Kind == "Preview" and (Local.Hush and Local.SongId ~= v307))) then
                u1.StopPreview();
            end;

            return false, v310, v311;
        end;
    else
        if State.EncoreOn() or u1.Live and (u1.Live.Run or State.Phase() == "Performing") then
            return false, "Previews are paused while the band is playing.";
        end;

        if u1.Local and u1.Local.Kind == "Practice" then
            return false, "Finish practicing first.";
        end;

        if not FirstSong.In(v307) then
            return false, "That song is still loading.";
        end;
    end;

    local u312 = Songs.ById[v307];
    local v313;

    if u312 then
        local u314 = nil;
        local u315 = nil;
        local u316 = nil;
        local success, result = pcall(function() -- Line: 130
            -- upvalues: u314 (copy), Arranger (ref), u312 (copy), u315 (copy), u316 (copy)
            local v317 = u314 or Arranger.DefaultAssignments(u312, Arranger.Plan(u312, u315));

            return Arranger.Build(u312, v317, u316 or Arranger.ResolveVariants(u312), u315);
        end);

        if success then
            v313 = Charts.AtTempo(result, nil);
        else
            v313 = nil;
        end;
    else
        local _ = "Unknown song " .. tostring(v307);
        v313 = nil;
    end;

    if not v313 then
        return false, "Unknown song.", PreviewRules.CODE.Unknown;
    end;

    local v318 = nil;
    local v319;

    if v309 then
        v318 = PreviewWindow.For(Songs.ById[v307], v313);

        if not v318 then
            return false, PreviewRules.UNKNOWN, PreviewRules.CODE.Unknown;
        end;

        v319 = v318.FromBeat;
    else
        v319 = (v313.Sections[2] or v313.Sections[1]).StartBeat;
    end;

    stopPreview(v309);
    u1.StopReplay();
    local SecPerBeat = v313.SecPerBeat;
    local v320 = Clock.ServerNow();
    local v321 = v320 + 0.35 - v319 * SecPerBeat;
    local new = Conductor.new;
    local v322 = {
        Spatial = false
    };
    local v323;

    if v318 then
        v323 = loopPlan(v313, v318.FromBeat, v318.ToBeat);
    else
        v323 = v313;
    end;

    v322.Plan = v323;
    v322.StartTime = v321;
    local v324 = new(v322);
    v324:SeekBeat(v319);
    local v325 = {
        Kind = "Preview",
        Plan = v313,
        Conductor = v324,
        Stop = v320 + 20,
        SongId = v307
    };

    if v318 then
        local v326 = v321 + v318.ToBeat * SecPerBeat;
        local v327 = PreviewRules.HushUntil(v320, v326, u295);
        local FromBeat = v318.FromBeat;
        local ToBeat = v318.ToBeat;
        local Seconds = v318.Seconds;
        local v328 = v321 + v318.FromBeat * SecPerBeat;
        v325.Hush = true;
        v325.FromBeat = FromBeat;
        v325.ToBeat = ToBeat;
        v325.Seconds = Seconds;
        v325.Start = v328;
        v325.ClipEnd = v326;
        v325.HushUntil = v327;
        v325.Stop = math.min(v326 + 0.6, v327);
    end;

    u1.Local = v325;

    if v318 and u1.Live then
        local Conductor2 = u1.Live.Conductor;
        local HushUntil = v325.HushUntil;
        Conductor2:SetSilent(true);
        Conductor2.HushUntil = HushUntil;
        Clock.SetDriftActive(false);
    end;

    if u1.Mode ~= "Preview" then
        u1.Mode = "Preview";
        u1.ModeChanged:Fire("Preview");
    end;

    if v318 then
        local v329 = previewInfo();
        v329.Why = "Start";
        u1.PreviewChanged:Fire(v329);
    end;

    return true;
end;

function u1.StopPreview(...) -- Line: 1519
    -- upvalues: stopPreview (copy), Clock (copy), previewInfo (copy), u1 (copy)
    local v330 = stopPreview(false);

    if v330 and v330.Hush then
        local v331 = v330.ClipEnd and Clock.ServerNow() >= v330.ClipEnd and "End" or "Stop";
        local v332 = previewInfo();
        v332.Why = v331;
        u1.PreviewChanged:Fire(v332);
    end;
end;

function u1.PreviewStart(...) -- Line: 1528
    -- upvalues: args (copy), u1 (copy)
    local v333 = args(...);

    return u1.PreviewSong(v333, {
        Hush = true
    });
end;

function u1.PreviewStop() -- Line: 1533
    -- upvalues: u1 (copy)
    u1.StopPreview();
end;

function u1.CanPreview(...) -- Line: 1537
    -- upvalues: args (copy), PreviewRules (copy), previewFacts (copy)
    local v334 = args(...);
    local v335, v336 = PreviewRules.Refusal((previewFacts(v334)));

    return v335 == nil, v335, v336;
end;

function u1.PreviewInfo() -- Line: 1543
    -- upvalues: previewInfo (copy)
    return previewInfo();
end;

local function hushWatch() -- Line: 1548
    -- upvalues: u1 (copy), PreviewRules (copy), unhushShow (copy)
    local Live = u1.Live;
    local Local = u1.Local;

    if Live and Live.Conductor then
        local v337;

        if Local == nil or Local.Kind ~= "Preview" then
            v337 = false;
        else
            v337 = Local.Hush == true;
        end;

        if PreviewRules.Stale(Live.Conductor.HushUntil, v337) then
            unhushShow();
        end;
    end;
end;

u1._HushWatch = hushWatch;

function u1.CanPlayReplay(...) -- Line: 1566
    -- upvalues: u1 (copy), ReplayRules (copy), State (copy), TimingTest (copy)
    local Live = u1.Live;
    local Refusal = ReplayRules.Refusal;
    local v338 = {};
    local v339;

    if Live == nil or Live.Run == nil then
        v339 = false;
    else
        v339 = not Live.Run.Ended;
    end;

    v338.Playing = v339;
    local v340 = State.EncoreOn() and State.AmFeatured();
    v338.MyEncore = v340;
    local v341;

    if u1.Local == nil then
        v341 = false;
    else
        v341 = u1.Local.Kind == "Practice";
    end;

    v338.Practicing = v341;
    v338.TimingTest = TimingTest.IsOpen();
    local v342 = Refusal(v338);

    return v342 == nil, v342;
end;

function u1.PlayReplay(...) -- Line: 1577
    -- upvalues: args (copy), u1 (copy), FirstSong (copy), buildPlan (copy), Instruments (copy), Clock (copy), Conductor (copy)
    local v343 = args(...);

    if type(v343) ~= "table" or (type(v343.Events) ~= "table" or (not v343.SongId or type(v343.Chair) ~= "string")) then
        return false, "That replay could not be read.";
    end;

    local v344, v345 = u1.CanPlayReplay();

    if not v344 then
        return false, v345;
    end;

    if type(v343.Arrangement) == "table" and v343.Arrangement.Encore then
        return false, "That replay is of an old encore. It can\'t be played any more.";
    end;

    if not FirstSong.In(v343.SongId) then
        return false, "That song is still loading.";
    end;

    u1.StopPreview();
    u1.StopReplay();
    local v346 = v343.Arrangement or {};
    local v347, v348 = buildPlan(v343.SongId, v346.Assignments, v346.Variants, nil, v346.Jam);

    if not v347 then
        warn("[JBS] replay: could not rebuild the arrangement:", v348);

        return false, "That replay could not be played.";
    end;

    local v349 = v347.Parts[v343.Chair];
    local Instrument = v343.Instrument;

    if Instrument then
        v349 = Instrument;
    elseif v349 then
        v349 = v349.Instrument;
    end;

    local v350;

    if v349 then
        v350 = Instruments.Get(v349);
    else
        v350 = v349;
    end;

    if not v350 then
        return false, "That instrument is no longer available.";
    end;

    local SecPerBeat = v347.SecPerBeat;
    local math_max_ret = math.max(0, (v343.StartBeat or 0) - v347.Meter);
    local v351 = (v343.EndBeat or math_max_ret) + v347.Meter;
    local v352 = Clock.ServerNow() + 0.5 - math_max_ret * SecPerBeat;
    local v353 = Conductor.new({
        Spatial = false,
        Plan = v347,
        StartTime = v352,
        Muted = {
            [v343.Chair] = true
        }
    });
    v353:SeekBeat(math_max_ret);
    local Events = v343.Events;
    local v354 = {};

    for i = 1, #Events - 3, 4 do
        local v355, v356, v357, v358;
        local v359 = 0;

        while true do
            if v359 == 0 then
                v359 = -1;
                v356 = Events[i + 2] == 1;
                v357 = {
                    u = 0,
                    c = v343.Chair,
                    l = Events[i + 1],
                    on = v356,
                    at = v352 + ((v343.StartBeat or 0) + Events[i] / 48) * SecPerBeat
                };

                if not v350.Kit then
                    local v360;

                    if Events[i + 3] == 0 then
                        v360 = nil;
                    else
                        v360 = Events[i + 3];
                    end;

                    v357.p = v360;
                    v359 = 2;
                    continue;
                end;

                v355 = v350.Lanes8 and v350.Lanes8[v357.l];

                if v355 then
                    v359 = 1;
                    continue;
                end;

                v358 = i;
                v359 = 3;
                continue;
            elseif v359 == 1 then
                v359 = -1;

                if v356 then
                    local Speed = v355.Speed;
                    local Vol = v355.Vol;
                    v357.h = v355.Hit;
                    v357.s = Speed;
                    v357.v = Vol;
                end;

                v359 = 2;
                continue;
            elseif v359 == 2 then
                v359 = -1;
                table.insert(v354, v357);
                v358 = i;
                v359 = 3;
                continue;
            elseif v359 == 3 then
                v359 = -1;
                break;
            else
                break;
            end;
        end;
    end;

    u1.Local = {
        Kind = "Replay",
        Next = 1,
        Plan = v347,
        Conductor = v353,
        Events = v354,
        InstId = v349,
        Stop = v352 + v351 * SecPerBeat,
        Replay = v343,
        SongId = v343.SongId
    };

    if u1.Live then
        u1.Live.Conductor:SetSilent(true);
        Clock.SetDriftActive(false);
    end;

    if u1.Mode ~= "Preview" then
        u1.Mode = "Preview";
        u1.ModeChanged:Fire("Preview");
    end;

    return true;
end;

function u1.StopReplay(...) -- Line: 1645
    -- upvalues: u1 (copy), ReplayRules (copy), LocalPlayer (copy), TimingTest (copy), Clock (copy), letOwnVoicesGo (copy)
    local Local = u1.Local;

    if not Local or Local.Kind ~= "Replay" then
        return;
    end;

    u1.Local = nil;
    local Live = u1.Live;
    local u361;

    if Live == nil or Live.Run == nil then
        u361 = false;
    else
        u361 = not Live.Run.Ended;
    end;

    local u362;

    if Live == nil then
        u362 = false;
    else
        u362 = not (Live.Stopped or Live.Conductor.Stopped) and not Live.Conductor.Silent;
    end;

    local success, result = pcall(function() -- Line: 1658
        -- upvalues: ReplayRules (ref), u361 (copy), u362 (copy), Local (copy)
        if ReplayRules.MayStopAll(u361, u362) then
            Local.Conductor:Stop();

            return;
        end;

        Local.Conductor:Halt();
    end);

    if not success then
        warn("[JBS] replay stop:", result);
    end;

    if Live and not ReplayRules.KeepShowSilent(LocalPlayer:GetAttribute("JBS_PracticeRoom") ~= nil, TimingTest.IsOpen()) then
        Live.Conductor:SetSilent(false);
        Clock.SetDriftActive(not Live.Stopped);
    end;

    task.delay(10, letOwnVoicesGo);

    if u1.Mode == "Preview" and u1.Mode ~= "Idle" then
        u1.Mode = "Idle";
        u1.ModeChanged:Fire("Idle");
    end;

    u1.ReplayEnded:Fire(Local.Replay and Local.Replay.Id);
end;

function u1.ReplayProgress() -- Line: 1682
    -- upvalues: u1 (copy), Clock (copy)
    local Local = u1.Local;

    if not Local or Local.Kind ~= "Replay" then
        return nil;
    end;

    local v363 = Local.Stop - Local.Conductor.StartTime;
    local v364 = (Clock.ServerNow() - Local.Conductor.StartTime) / v363;

    return math.clamp(v364, 0, 1), Local.Replay;
end;

local function updateReplay(p365) -- Line: 1692
    -- upvalues: Clock (copy), AudioEngine (copy)
    p365.Conductor:Update();
    local v366 = Clock.ServerNow() + AudioEngine.BandLead();

    while p365.Next <= #p365.Events and p365.Events[p365.Next].at <= v366 do
        local v367 = p365.Events[p365.Next];
        p365.Next = p365.Next + 1;
        p365.Conductor:RemoteImprov(v367, p365.InstId);
    end;
end;

function u1.CloseCalibrationForSong() -- Line: 1707
    -- upvalues: TimingTest (copy), State (copy)
    if TimingTest.Close() then
        State.Notified:Fire({
            Kind = "Toast",
            Style = "Info",
            Text = "Your song is starting, so the timing test stopped. Try it again between songs."
        });
    end;
end;

function u1.StartCalibration(...) -- Line: 1715
    -- upvalues: args (copy), u1 (copy), TimingTest (copy), Clock (copy), LocalPlayer (copy)
    local v368 = args(...);

    if u1.Live and (u1.Live.Run and not u1.Live.Run.Ended) then
        return false, "Set your timing between songs.";
    end;

    if TimingTest.IsOpen() then
        return false, "The timing test is open already.";
    end;

    u1.StopPractice();
    u1.StopPreview();
    u1.StopReplay();
    Clock.Lead = 0;
    Clock.LeadTarget = 0;
    local v369, v370 = TimingTest.Open({
        OnDone = v368,

        OnClose = function() -- Line: 1730, Name: OnClose
            -- upvalues: u1 (ref), LocalPlayer (ref), Clock (ref)
            local Live = u1.Live;

            if Live and LocalPlayer:GetAttribute("JBS_PracticeRoom") == nil then
                Live.Conductor:SetSilent(false);
                Clock.SetDriftActive(not Live.Stopped);
            end;

            if u1.Mode == "Calibrating" and u1.Mode ~= "Idle" then
                u1.Mode = "Idle";
                u1.ModeChanged:Fire("Idle");
            end;
        end
    });

    if not v369 then
        return false, v370;
    end;

    if u1.Live then
        u1.Live.Conductor:SetSilent(true);
        Clock.SetDriftActive(false);
    end;

    if u1.Mode ~= "Calibrating" then
        u1.Mode = "Calibrating";
        u1.ModeChanged:Fire("Calibrating");
    end;

    return true;
end;

function u1.HitTimingFor(...) -- Line: 1754
    -- upvalues: args (copy), HitTiming (copy)
    local v371 = args(...);

    return HitTiming.Read(v371);
end;

function u1.IsPlaying() -- Line: 1760
    -- upvalues: u1 (copy)
    return (u1.Mode == "Performing" or u1.Mode == "Practice") and true or u1.Mode == "Calibrating";
end;

function u1.ChairActive(p372) -- Line: 1765
    -- upvalues: u1 (copy), Clock (copy)
    local Live = u1.Live;

    if Live then
        return Live.Conductor:IsActive(p372, Clock.ServerNow() + Clock.Lead);
    end;

    return false;
end;

function u1.LivePlan() -- Line: 1773
    -- upvalues: u1 (copy)
    return u1.Live and u1.Live.Plan;
end;

u1.Autoplay = false;
u1.AutoplayMissEvery = 0;
u1.AutoplayKit = nil;

function u1.SetAutoplay(...) -- Line: 1787
    -- upvalues: args (copy), u1 (copy), Input (copy)
    local v373 = args(...) == true;
    local AutoplayKit = u1.AutoplayKit;

    if AutoplayKit then
        return AutoplayKit.Set(v373);
    end;

    if u1.Autoplay then
        u1.Autoplay = false;
        Input.SetHandsOff(false);
    end;

    return false;
end;

u1.ReadyEnabled = true;
u1.LastReady = nil;
local u374 = {};

local function audioSettled(p375) -- Line: 1813
    -- upvalues: u1 (copy), AudioEngine (copy)
    local SettleGate = u1.SettleGate;

    if SettleGate then
        local success, result = pcall(SettleGate, p375);

        if success and result == false then
            return false;
        end;
    end;

    return AudioEngine.SongIn();
end;

local function chartCheck(p376) -- Line: 1824
    -- upvalues: Songs (copy), Arranger (copy)
    local v377 = Songs.ById[p376];

    if v377 then
        return pcall(Arranger.Plan, v377);
    end;

    return false;
end;

local function sendReady(u378, u379) -- Line: 1832
    -- upvalues: u374 (copy), Songs (copy), Arranger (copy), u1 (copy), AudioEngine (copy), Actions (copy)
    u374[u378] = true;
    task.spawn(function() -- Line: 1834
        -- upvalues: u378 (copy), u379 (copy), Songs (ref), Arranger (ref), u1 (ref), AudioEngine (ref), Actions (ref)
        local os_clock_ret = os.clock();
        local v380 = {
            Ballot = u378,
            Song = u379
        };
        local v381 = Songs.ById[u379];
        local v382;

        if v381 then
            v382 = pcall(Arranger.Plan, v381);
        else
            v382 = false;
        end;

        v380.Chart = v382;

        while true do
            local v383;

            if true then
                local v384 = u379;
                local SettleGate = u1.SettleGate;

                if SettleGate then
                    local success, result = pcall(SettleGate, v384);

                    if success and result == false then
                        v383 = false;
                    else
                        v383 = AudioEngine.SongIn();
                    end;
                else
                    v383 = AudioEngine.SongIn();
                end;
            end;

            if v383 or os.clock() - os_clock_ret >= 4 then
                break;
            end;

            task.wait(0.1);
        end;

        local v385 = u379;
        local SettleGate = u1.SettleGate;
        local v386;

        if SettleGate then
            local success, result = pcall(SettleGate, v385);

            if success and result == false then
                v386 = false;
            else
                v386 = AudioEngine.SongIn();
            end;
        else
            v386 = AudioEngine.SongIn();
        end;

        v380.Audio = v386;
        local v387 = (os.clock() - os_clock_ret) * 1000 + 0.5;
        v380.Waited = math.floor(v387) / 1000;
        local v388 = Actions.Call("Ready", {
            ballot = u378,
            song = u379
        });
        v380.Reply = v388 and (v388.ok and "ok" or tostring(v388.err) or "none") or "none";
        u1.LastReady = v380;
    end);
end;

local function checkReady(p389) -- Line: 1848
    -- upvalues: u1 (copy), u374 (copy), State (copy), Songs (copy), Arranger (copy), AudioEngine (copy), Actions (copy)
    if not (u1.ReadyEnabled and (type(p389) == "table" and p389.Phase == "Reveal")) then
        return;
    end;

    local Ballot = p389.Ballot;

    if type(Ballot) ~= "table" or (type(Ballot.Id) ~= "number" or (Ballot.Winner == nil or u374[Ballot.Id])) then
        return;
    end;

    local v390;

    if type(Ballot.Options) == "table" then
        v390 = Ballot.Options[Ballot.Winner];
    else
        v390 = false;
    end;

    local u391;

    if type(v390) == "table" then
        u391 = v390.SongId;
    else
        u391 = false;
    end;

    if type(u391) ~= "string" then
        return;
    end;

    if not State.MyChair() then
        return;
    end;

    local Id = Ballot.Id;
    u374[Id] = true;
    task.spawn(function() -- Line: 1834
        -- upvalues: Id (copy), u391 (copy), Songs (ref), Arranger (ref), u1 (ref), AudioEngine (ref), Actions (ref)
        local os_clock_ret = os.clock();
        local v392 = {
            Ballot = Id,
            Song = u391
        };
        local v393 = Songs.ById[u391];
        local v394;

        if v393 then
            v394 = pcall(Arranger.Plan, v393);
        else
            v394 = false;
        end;

        v392.Chart = v394;

        while true do
            local v395;

            if true then
                local v396 = u391;
                local SettleGate = u1.SettleGate;

                if SettleGate then
                    local success, result = pcall(SettleGate, v396);

                    if success and result == false then
                        v395 = false;
                    else
                        v395 = AudioEngine.SongIn();
                    end;
                else
                    v395 = AudioEngine.SongIn();
                end;
            end;

            if v395 or os.clock() - os_clock_ret >= 4 then
                break;
            end;

            task.wait(0.1);
        end;

        local v397 = u391;
        local SettleGate = u1.SettleGate;
        local v398;

        if SettleGate then
            local success, result = pcall(SettleGate, v397);

            if success and result == false then
                v398 = false;
            else
                v398 = AudioEngine.SongIn();
            end;
        else
            v398 = AudioEngine.SongIn();
        end;

        v392.Audio = v398;
        local v399 = (os.clock() - os_clock_ret) * 1000 + 0.5;
        v392.Waited = math.floor(v399) / 1000;
        local v400 = Actions.Call("Ready", {
            ballot = Id,
            song = u391
        });
        v392.Reply = v400 and (v400.ok and "ok" or tostring(v400.err) or "none") or "none";
        u1.LastReady = v392;
    end);
end;

local u401 = false;

local function runNeedsTouchHidden() -- Line: 1884
    -- upvalues: UserInputService (copy), u1 (copy), LocalPlayer (copy)
    if not UserInputService.TouchEnabled then
        return false;
    end;

    local Live = u1.Live;
    local v402;

    if Live and (Live.Run and not Live.Run.Ended) then
        v402 = Live.Run;
    else
        v402 = nil;
    end;

    local Local = u1.Local;

    if not v402 and (Local and (Local.Kind == "Practice" and (Local.Run and not Local.Run.Ended))) then
        v402 = Local.Run;
    end;

    if not (v402 and (not v402.FailSince or os.clock() - v402.FailSince <= 1)) then
        return false;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    local v403;

    if Character == nil then
        v403 = false;
    else
        v403 = Character.Health > 0;
    end;

    return v403;
end;

local function updateRunTouch() -- Line: 1905
    -- upvalues: runNeedsTouchHidden (copy), u401 (ref), Input (copy)
    local v404 = runNeedsTouchHidden();

    if v404 ~= u401 then
        u401 = v404;
        Input.HideTouchControls("Run", v404);
    end;
end;

function u1.DevStatus() -- Line: 1913
    -- upvalues: u1 (copy), RhythmHUD (copy), Input (copy), Clock (copy), u401 (ref), AudioEngine (copy), Timing (copy), ImprovHUD (copy), previewInfo (copy)
    local Live = u1.Live;
    local Local = u1.Local;
    local v405 = Live and Live.Run;

    if not v405 then
        if Local then
            v405 = Local.Run;
        else
            v405 = Local;
        end;
    end;

    local v406 = RhythmHUD.Stats();
    local success, result = pcall(require, script.Parent.Camera);
    local v407 = {
        Calibration = {
            Device = Input.DeviceKind(),
            JudgeMs = math.floor(Clock.AudioOffset * 1000 + 0.5),
            VisualMs = math.floor(Clock.VisualOffset * 1000 + 0.5)
        },
        Context = Input.Context(),
        TouchHidden = Input.TouchControlsHidden(),
        RunTouchHidden = u401,
        Touch = RhythmHUD.TouchInfo(),
        Camera = success and (result.Status and result.Status()) or nil,
        Ready = {
            Enabled = u1.ReadyEnabled,
            Last = u1.LastReady
        },
        Mode = u1.Mode,
        AudioReady = AudioEngine.Ready,
        HasMixer = Clock.HasMixer(),
        MixerOffset = Clock.MixerOffset,
        MixerNow = AudioEngine.MixerNow(),
        Lead = Clock.Lead,
        LeadTarget = Clock.LeadTarget,
        Live = Live and {
            Session = Live.Session.Id,
            Song = Live.Session.SongId,
            Chair = Live.Chair,
            StartIn = Live.Session.StartTime - Clock.ServerNow(),
            FromT = Live.FromT,
            SongT = Clock.ServerNow() - Live.Session.StartTime
        }
    };
    local v408;

    if Local then
        v408 = Local.Kind;
    else
        v408 = Local;
    end;

    v407.Local = v408;
    v407.Run = v405 and {
        Kind = v405.Kind,
        Chair = v405.Chair,
        Notes = #v405.Sheet.Notes,
        Windows = #v405.Windows,
        Ended = v405.Ended,
        Queue = #v405.Queue
    };
    local v409;

    if v406 then
        v409 = {
            Count = v406.Count,
            WeightSum = v406.WeightSum,
            MaxCombo = v406.MaxCombo,
            Counts = v406.Counts
        };
        local v410;

        if v406.Count > 0 then
            v410 = Timing.Accuracy(v406.WeightSum, v406.Count) or nil;
        else
            v410 = nil;
        end;

        v409.Accuracy = v410;
        v409.Expressive = v406.Expressive;
        v409.Expressed = v406.Expressed;
        v409.Swiped = v406.Swiped;
        v409.SwipeEarly = v406.SwipeEarly;
        v409.Locked = v406.Locked;
        v409.HeldIgnored = v406.HeldIgnored;
    else
        v409 = v406;
    end;

    v407.Stats = v409;
    v407.Improv = {
        Notes = ImprovHUD.NotesPlayed,
        Echo = ImprovHUD.EchoStats(),
        Duet = ImprovHUD.DuetStatus(),
        Hud = ImprovHUD.HudStatus(),
        Arm = ImprovHUD.ArmStats()
    };
    local v411;

    if v405 and (v405.Windows and #v405.Windows > 0) then
        v411 = {
            Format = v405.Windows[1].Format,
            Partner = v405.Windows[1].PartnerChair,
            Spans = v405.Spans and (#v405.Spans or 0) or 0
        };
        local v412 = {};

        for _, v in v405.Windows do
            table.insert(v412, string.format("%s %.0f-%.0f", v.Role or "?", v.StartBeat, v.EndBeat));
        end;

        v411.Roles = v412;

        if not v411 then
            v411 = nil;
        end;
    else
        v411 = nil;
    end;

    v407.Duet = v411;
    v407.Drift = {
        Active = Clock.DriftActive,
        Last = Clock.Drift.Last,
        Reports = Clock.Drift.Reports,
        Fixes = Clock.Drift.Fixes,
        Snaps = Clock.Drift.Snaps,
        Samples = #Clock.Drift.Samples
    };
    v407.InputMode = Input.Mode;
    v407.Presses = Input.PressCount and Input.PressCount() or nil;
    local v413 = {
        On = u1.Autoplay == true,
        HandsOff = Input.HandsOff == true
    };
    local v414;

    if v405 then
        v414 = v405.AutoNext or nil;
    else
        v414 = nil;
    end;

    v413.Next = v414;
    v407.Autoplay = v413;
    v407.Practice = u1.PracticeInfo();
    local v415;

    if Local and Local.Kind == "Replay" then
        local v416 = {
            Sent = Local.Next - 1,
            Events = #Local.Events,
            SoloNotes = Local.Conductor.Counts.SoloNotes,
            SoloLate = Local.Conductor.Counts.SoloLate
        };
        v416.Id = Local.Replay and Local.Replay.Id;
        v415 = v416 or nil;
    else
        v415 = nil;
    end;

    v407.Replay = v415;
    v407.Preview = previewInfo();
    local v417;

    if u1.Live and u1.Live.Conductor then
        local v418 = {
            Silent = u1.Live.Conductor.Silent == true,
            Hush = u1.Live.Conductor.HushUntil,
            Through = u1.Live.Conductor.Through == true
        };
        v418.Heard = u1.Live.Conductor.Counts and u1.Live.Conductor.Counts.Heard;
        v418.SoloNotes = u1.Live.Conductor.Counts and u1.Live.Conductor.Counts.SoloNotes;
        v418.SoloArmed = u1.Live.Conductor.Counts and u1.Live.Conductor.Counts.SoloArmed;
        v418.SoloLate = u1.Live.Conductor.Counts and u1.Live.Conductor.Counts.SoloLate;
        v418.SoloWorst = u1.Live.Conductor.Counts and u1.Live.Conductor.Counts.SoloWorst;
        v417 = v418 or nil;
    else
        v417 = nil;
    end;

    v407.Show = v417;
    v407.SoloTurns = v405 and v405.Turns and (#v405.Turns or 0) or 0;
    v407.LaneProbe = RhythmHUD.ProbeStats and RhythmHUD.ProbeStats() or nil;
    v407.Readout = RhythmHUD.Readout and {
        Shown = RhythmHUD.Readout.Shown,
        Last = RhythmHUD.Readout.Last,
        Counts = RhythmHUD.Readout.Counts
    } or nil;
    v407.Probe = v405 and ({
        Rushed = v405.AutoRushed or 0
    } or nil) or nil;
    v407.OwnSound = v405 and (v405.Conductor and v405.Conductor.Counts) and ({
        Live = v405.Conductor.LiveOwn,
        Played = v405.Conductor.Counts.Played,
        Cracked = v405.Conductor.Counts.Cracked,
        Flubbed = v405.Conductor.Counts.Flubbed,
        Stray = v405.Conductor.Counts.Stray,
        LetGo = v405.Conductor.Counts.LetGo,
        Notes = v405.Conductor.Counts.Notes,
        Dropped = v405.Conductor.Counts.Dropped,
        Cut = v405.Conductor.Counts.Cut,
        On = v405.Conductor.OwnOn,
        Armed = v405.Conductor.Counts.Armed,
        Raised = v405.Conductor.Counts.Raised,
        AtPress = v405.Conductor.Counts.AtPress,
        OnBeat = v405.Conductor.Counts.OnBeat,
        Hushed = v405.Conductor.Counts.Hushed,
        Quiet = v405.Conductor.Counts.Quiet,
        LiveDelay = v405.Conductor.LiveDelay,
        SoloSent = v405.Conductor.Counts.SoloSent,
        Mine = AudioEngine.GetVolume("Mine")
    } or nil) or nil;
    v407.Solo = v405 and ({
        Silent = v405.Sheet.Silent and (#v405.Sheet.Silent or 0) or 0,
        Own = v405.Sheet.SoloTurns and #v405.Sheet.SoloTurns or 0,
        RestText = RhythmHUD.RestText and RhythmHUD.RestText() or nil,
        Duck = RhythmHUD.DuckState and RhythmHUD.DuckState() or nil
    } or nil) or nil;
    v407.Audio = AudioEngine.Status and {
        State = AudioEngine.Status.State,
        Failed = AudioEngine.Status.Failed,
        Seconds = AudioEngine.Status.Seconds
    };

    return v407;
end;

local u419 = {};

local function safe(p420, p421, ...) -- Line: 1991
    -- upvalues: u419 (copy)
    debug.profilebegin(p420);
    local success, result = pcall(p421, ...);
    debug.profileend();

    if not (success or u419[result]) then
        u419[result] = true;
        warn("[JBS] " .. p420 .. ":", result);
    end;

    return success;
end;

local function noteRunUpdate(p422, p423) -- Line: 2003
    if p423 then
        p422.FailSince = nil;

        return;
    end;

    if not p422.FailSince then
        p422.FailSince = os.clock();
    end;
end;

local function step() -- Line: 2011
    -- upvalues: safe (copy), updateRunTouch (copy), u1 (copy), steer (copy), RhythmHUD (copy), ImprovHUD (copy), soloCue (copy), flush (copy), Clock (copy), endRun (copy), AudioEngine (copy), PracticeLoop (copy), updateMetronome (copy), restartLoop (copy), updateReplay (copy), hushWatch (copy), TimingTest (copy)
    safe("run touch", updateRunTouch);

    if u1.PreStep then
        safe("band tracks", u1.PreStep, u1.Live);
    end;

    local Live = u1.Live;

    if Live then
        safe("conductor", Live.Conductor.Update, Live.Conductor);
        local Run = Live.Run;

        if Run and not Run.Ended then
            safe("steer", steer, Run);

            if u1.Autoplay and u1.AutoplayKit then
                safe("autoplay", u1.AutoplayKit.Drive, Run);
            end;

            if safe("rhythm", RhythmHUD.Update) then
                Run.FailSince = nil;
            elseif not Run.FailSince then
                Run.FailSince = os.clock();
            end;

            safe("improv", ImprovHUD.Update);
            safe("solo cue", soloCue, Run);
            safe("flush", flush, Run, false);

            if Clock.ServerNow() > Live.Session.EndTime + 0.6 then
                flush(Run, true);
                endRun(Run);
                AudioEngine.SetPerforming(false);

                if u1.Mode ~= "Idle" then
                    u1.Mode = "Idle";
                    u1.ModeChanged:Fire("Idle");
                end;
            end;
        end;

        if Clock.ServerNow() > Live.Session.EndTime + 6 and not Live.Stopped then
            Live.Stopped = true;
            Clock.SetDriftActive(false);
            local Conductor2 = Live.Conductor;
            local Local = u1.Local;

            if Local and (Local.Kind == "Preview" and (Local.Hush and Conductor2.Silent)) then
                Conductor2:Halt();
            else
                PracticeLoop.StopShow(Conductor2, Local);
            end;
        end;
    end;

    local Local = u1.Local;

    if Local then
        if Local.Kind == "Practice" then
            safe("conductor", Local.Conductor.Update, Local.Conductor);

            if Local.Run and not Local.Run.Ended then
                safe("steer", steer, Local.Run);

                if u1.Autoplay and u1.AutoplayKit then
                    safe("autoplay", u1.AutoplayKit.Drive, Local.Run);
                end;

                local Run = Local.Run;

                if safe("rhythm", RhythmHUD.Update) then
                    Run.FailSince = nil;
                elseif not Run.FailSince then
                    Run.FailSince = os.clock();
                end;

                safe("improv", ImprovHUD.Update);
                safe("solo cue", soloCue, Local.Run);
                safe("flush", flush, Local.Run, false);
            end;

            safe("metronome", updateMetronome, Local);

            if Local.Loop then
                if Local.Loop.Seamless then
                    local v424, v425;

                    if u1.Local == Local then
                        v424, v425 = pcall(PracticeLoop.Step, Local);
                    else
                        v424 = true;
                        v425 = nil;
                    end;

                    if not v424 then
                        warn("[JBS] practice loop:", v425);
                        u1.StopPractice();
                    end;
                elseif Clock.ServerNow() > Local.Session.EndTime + 0.4 and u1.Local == Local then
                    local success, result = pcall(restartLoop, Local);

                    if not success then
                        warn("[JBS] practice loop:", result);
                        u1.StopPractice();
                    end;
                end;
            elseif Clock.ServerNow() > Local.Session.EndTime + 1.5 then
                u1.StopPractice();
            end;
        elseif Local.Kind == "Preview" then
            safe("conductor", Local.Conductor.Update, Local.Conductor);

            if Clock.ServerNow() > Local.Stop then
                u1.StopPreview();
            end;
        elseif Local.Kind == "Replay" then
            safe("replay", updateReplay, Local);

            if u1.Local == Local and Clock.ServerNow() > Local.Stop then
                u1.StopReplay();
            end;
        end;
    end;

    safe("preview hush", hushWatch);
    safe("timing test", TimingTest.Step);
end;

function u1.Start() -- Line: 2098
    -- upvalues: Settings (copy), applyCalibration (copy), Input (copy), Clock (copy), HitTiming (copy), Conductor (copy), RhythmHUD (copy), ImprovHUD (copy), State (copy), startLive (copy), stopLive (copy), LocalPlayer (copy), u1 (copy), TimingTest (copy), letOwnVoicesGo (copy), SpotWatch (copy), AudioEngine (copy), checkReady (copy), Net (copy), safe (copy), Players (copy), RunService (copy), step (copy)
    Settings.Changed:Connect(applyCalibration);
    Input.DeviceChanged:Connect(applyCalibration);
    local v426 = Input.DeviceKind();
    Clock.AudioOffset = Settings.JudgeOffsetFor(v426) / 1000;
    Clock.VisualOffset = Settings.VisualOffsetFor(v426) / 1000;
    Settings.Changed:Connect(function(p427, p428) -- Line: 2102
        -- upvalues: HitTiming (ref), Input (ref)
        if p428 and p428.VisualOffsets then
            HitTiming.Clear(Input.DeviceKind());
        end;
    end);
    Settings.Changed:Connect(function() -- Line: 2107, Name: applyMistakes
        -- upvalues: Conductor (ref), Settings (ref)
        Conductor.HearMistakes = Settings.Get().Mistakes ~= false;
    end);
    Conductor.HearMistakes = Settings.Get().Mistakes ~= false;
    Input.Pressed:Connect(function(p429, p430, p431) -- Line: 2112
        -- upvalues: RhythmHUD (ref), ImprovHUD (ref)
        if p429 == "Rhythm" then
            RhythmHUD.Press(p430, p431);

            return;
        end;

        if p429 == "Improv" then
            ImprovHUD.Press(p430, p431);
        end;
    end);
    Input.Released:Connect(function(p432, p433, p434) -- Line: 2119
        -- upvalues: RhythmHUD (ref), ImprovHUD (ref)
        if p432 == "Rhythm" then
            RhythmHUD.Release(p433, p434);

            return;
        end;

        if p432 == "Improv" then
            ImprovHUD.Release(p433, p434);
        end;
    end);
    State.SessionChanged:Connect(function(p435) -- Line: 2126
        -- upvalues: startLive (ref), stopLive (ref)
        if p435 then
            startLive(p435);

            return;
        end;

        stopLive();
    end);
    LocalPlayer:GetAttributeChangedSignal("JBS_PracticeRoom"):Connect(function() -- Line: 2135
        -- upvalues: u1 (ref), LocalPlayer (ref), TimingTest (ref), Clock (ref), letOwnVoicesGo (ref)
        local Live = u1.Live;

        if not Live or (Live.Run or Live.Stopped) then
            return;
        end;

        local v436 = LocalPlayer:GetAttribute("JBS_PracticeRoom") ~= nil or TimingTest.IsOpen();

        if not v436 then
            if u1.Local == nil or u1.Local.Kind ~= "Practice" and u1.Local.Kind ~= "Replay" then
                if u1.Local == nil or u1.Local.Kind ~= "Preview" then
                    v436 = false;
                else
                    v436 = u1.Local.Hush == true;
                end;
            else
                v436 = true;
            end;
        end;

        if v436 ~= (Live.Conductor.Silent == true) then
            Live.Conductor:SetSilent(v436);
            Clock.SetDriftActive(not v436);
        end;

        task.delay(10, letOwnVoicesGo);
    end);
    SpotWatch.Changed:Connect(AudioEngine.RefreshEmitters);
    SpotWatch.Start();
    State.Changed:Connect(checkReady);
    checkReady(State.Current);
    State.Changed:Connect(function(p437) -- Line: 2159
        -- upvalues: u1 (ref), State (ref), Clock (ref), startLive (ref)
        local Live = u1.Live;

        if Live and not (Live.Run or (not p437.Session or p437.Session.Id ~= Live.Session.Id)) then
            local v438, v439 = State.MyChair();
            local v440;

            if v439 then
                v440 = v439.Late;
            else
                v440 = v439;
            end;

            local v441;

            if type(v440) == "table" then
                v441 = v440.Session == Live.Session.Id;
            else
                v441 = false;
            end;

            if v438 then
                local Session = Live.Session;

                if v439 then
                    v439 = v439.Late;
                end;

                local v442;

                if type(v439) == "table" and v439.Rest == true then
                    v442 = v439.Session == Session.Id;
                else
                    v442 = false;
                end;

                if not (v442 or not v441 and Clock.ServerNow() >= Live.Session.StartTime + 2) then
                    startLive(p437.Session);
                end;
            end;
        elseif Live and (Live.Run and (not Live.Run.Ended and (p437.Session and (p437.Session.Id == Live.Session.Id and (p437.Band and (p437.Band.Roster and State.MyChair() ~= Live.Chair)))))) then
            startLive(p437.Session);
        end;
    end);
    Net.Event("HitsRelay").OnClientEvent:Connect(function(p443) -- Line: 2176
        -- upvalues: u1 (ref)
        local Live = u1.Live;

        if not Live or type(p443) ~= "table" then
            return;
        end;

        for i, v in p443 do
            if i ~= Live.Chair then
                Live.Conductor:SetSoft(i, v == 1);
            end;
        end;
    end);
    Net.Event("SoloRelay").OnClientEvent:Connect(function(p444) -- Line: 2188
        -- upvalues: u1 (ref), safe (ref)
        local Live = u1.Live;

        if Live and (Live.Conductor and (type(p444) == "table" and (type(p444.c) == "string" and p444.c ~= Live.Chair))) then
            safe("solo relay", Live.Conductor.RemoteSoloNote, Live.Conductor, p444);
        end;
    end);
    Net.Unreliable("MistakeRelay").OnClientEvent:Connect(function(p445) -- Line: 2195
        -- upvalues: u1 (ref), Players (ref)
        local Live = u1.Live;

        if Live and (Live.Conductor and (type(p445) == "table" and (type(p445.c) == "string" and p445.u ~= Players.LocalPlayer.UserId))) then
            Live.Conductor:RemoteMistake(p445.c, p445.k);
        end;
    end);
    Net.Event("ImprovRelay").OnClientEvent:Connect(function(p446) -- Line: 2201
        -- upvalues: u1 (ref), ImprovHUD (ref)
        local Live = u1.Live;

        if not Live or type(p446) ~= "table" then
            return;
        end;

        if p446.echo then
            ImprovHUD.OnEcho(p446);

            return;
        end;

        local v447 = Live.Plan.Parts[p446.c];

        if v447 then
            Live.Conductor:RemoteImprov(p446, v447.Instrument);
        end;

        if p446.c ~= Live.Chair and ImprovHUD.Active then
            ImprovHUD.PartnerNote(p446);
        end;
    end);
    RunService.RenderStepped:Connect(step);
    local v448 = State.Session();

    if v448 then
        startLive(v448);
    end;
end;

return u1;