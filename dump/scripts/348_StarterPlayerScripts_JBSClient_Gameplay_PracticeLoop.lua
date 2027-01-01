-- Decompiled with Potassium's decompiler.

local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Songs = require(Shared.Songs);
local Arranger = require(Shared.Arranger);
local Chairs = require(Shared.Chairs);
local Signal = require(Shared.Signal);
local PracticeSections = require(Shared:WaitForChild("PracticeSections"));
local Instruments = require(Shared.Instruments);
local Charts = require(Shared.Charts);
local Timing = require(Shared.Timing);
local OwnBeat = require(Shared.OwnBeat);
local Clock = require(script.Parent.Parent.Core.Clock);
local AudioEngine = require(script.Parent.Parent.Audio.AudioEngine);
local Conductor = require(script.Parent.Parent.Audio.Conductor);
local ImprovHUD = require(script.Parent.ImprovHUD);
local u1 = {
    Changed = Signal.new(),
    _Deps = {
        Clock = Clock,
        AudioEngine = AudioEngine,
        Conductor = Conductor,
        ImprovHUD = ImprovHUD
    }
};
local u2 = {};
local u3 = {};

local function songInfo(p4) -- Line: 59
    -- upvalues: u2 (copy), Songs (copy), Arranger (copy), PracticeSections (copy), u3 (copy)
    local v5 = u2[p4];

    if v5 then
        return v5;
    end;

    local u6 = Songs.Active[p4] or Songs.ById[p4];

    if not u6 then
        return nil;
    end;

    local success, result = pcall(Arranger.Plan, u6);

    if not success or type(result) ~= "table" then
        warn("[JBS] practice sections: no plan for " .. tostring(p4) .. ": " .. tostring(result));

        return nil;
    end;

    local u7 = {};
    pcall(function() -- Line: 74
        -- upvalues: u7 (ref), Arranger (ref), u6 (copy)
        u7 = Arranger.ResolveVariants(u6);
    end);
    local u8 = {};
    local u9 = {};
    pcall(function() -- Line: 79
        -- upvalues: Arranger (ref), u6 (copy), result (copy), u9 (ref), u8 (copy)
        local v10 = Arranger.DefaultAssignments(u6, result);
        u9 = v10;

        for i, v in result.Slots or {} do
            local v11 = v10[i];

            if not v.Original and type(v11) == "table" then
                u8[i] = { v11.Chair, v11.Partner };
            end;
        end;
    end);
    local v12 = {
        List = PracticeSections.List(result),
        Plan = result,
        Variants = u7,
        Recorded = u8,
        Defaults = u9,
        Picks = {},
        Solos = {},
        Song = u6,
        Notes = {}
    };
    u2[p4] = v12;
    table.insert(u3, p4);

    while #u3 > 4 do
        u2[table.remove(u3, 1)] = nil;
    end;

    return v12;
end;

function u1.SongSections(p13) -- Line: 100
    -- upvalues: songInfo (copy)
    local v14 = songInfo(p13);

    return not v14 and {} or v14.List;
end;

function u1.SongImprov(p15, p16) -- Line: 106
    -- upvalues: songInfo (copy), Chairs (copy), PracticeSections (copy)
    local u17 = songInfo(p15);

    if not u17 then
        return nil;
    end;

    local v18 = tostring(p16);

    if u17.Picks[v18] == nil then
        u17.Picks[v18] = PracticeSections.ImprovPick(u17.Plan, p16, function(p19) -- Line: 113, Name: instOf
            -- upvalues: Chairs (ref), u17 (copy)
            local v20 = Chairs.ById[p19];
            local v21 = u17.Variants[p19];

            if v21 then
                v20 = v21;
            elseif v20 then
                v20 = v20.Default;
            end;

            return v20;
        end, u17.Recorded) or false;
    end;

    return u17.Picks[v18] or nil;
end;

function u1.SectionSolo(p22, p23, p24) -- Line: 125
    -- upvalues: songInfo (copy), Chairs (copy), Instruments (copy), PracticeSections (copy)
    if type(p24) ~= "table" or (not p24.Slot or type(p23) ~= "string") then
        return "Part";
    end;

    local u25 = songInfo(p22);
    local v26 = u25 and u25.Plan.Slots and u25.Plan.Slots[p24.Slot];

    if not v26 then
        return "Part";
    end;

    local v27 = tostring(p23) .. "#" .. tostring(p24.Slot);
    local v28 = u25.Solos[v27];

    if v28 == nil then
        local v33, v34 = PracticeSections.SoloRole(u25.Defaults[p24.Slot], v26, p23, function(p29) -- Line: 137, Name: isKit
            -- upvalues: Chairs (ref), Instruments (ref), u25 (copy)
            local v30 = Chairs.ById[p29];
            local v31 = Instruments.All[u25.Variants[p29] or (v30 and v30.Default or "")];
            local v32;

            if v31 == nil then
                v32 = false;
            else
                v32 = v31.Kit == true;
            end;

            return v32;
        end);
        v28 = { v33 or false, v34 };
        u25.Solos[v27] = v28;
    end;

    return v28[1] or nil, v28[2];
end;

function u1.Span(u35, p36) -- Line: 151
    -- upvalues: Timing (copy), PracticeSections (copy)
    local function musical(p37) -- Line: 152
        -- upvalues: Timing (ref), u35 (copy)
        if Timing.MusicalBeat then
            return Timing.MusicalBeat(u35, p37);
        end;

        return p37;
    end;

    local function clock(p38) -- Line: 155
        -- upvalues: Timing (ref), u35 (copy)
        if Timing.ClockBeat then
            return Timing.ClockBeat(u35, p38);
        end;

        return p38;
    end;

    local v39 = u35.Meter or 4;
    local Range = PracticeSections.Range;
    local EndBeat = u35.EndBeat;

    if Timing.MusicalBeat then
        EndBeat = Timing.MusicalBeat(u35, EndBeat);
    end;

    local v40, v41 = Range(p36, v39, EndBeat);

    if not v40 then
        return nil;
    end;

    if Timing.ClockBeat then
        v40 = Timing.ClockBeat(u35, v40);
    end;

    local EndBeat2 = u35.EndBeat;

    if Timing.ClockBeat then
        v41 = Timing.ClockBeat(u35, v41);
    end;

    local math_min_ret = math.min(EndBeat2, v41);
    local v42;

    if Timing.MusicalBeat then
        v42 = Timing.MusicalBeat(u35, math_min_ret);
    else
        v42 = math_min_ret;
    end;

    local v43;

    if Timing.MusicalBeat then
        v43 = Timing.MusicalBeat(u35, v40);
    else
        v43 = v40;
    end;

    if v42 - v43 < v39 - 1e-6 then
        return nil;
    end;

    return v40, math_min_ret;
end;

function u1.CountIn(p44, p45, p46) -- Line: 171
    local v47 = 0;

    for _, v in p44.Notes do
        if v.T >= p45 - 1e-6 and v.T < p46 - 1e-6 then
            v47 = v47 + 1;
        end;
    end;

    return v47;
end;

local u48 = {
    SongId = nil,
    Plan = nil
};

function u1.SectionNotes(u49, u50, u51, p52) -- Line: 189
    -- upvalues: songInfo (copy), u48 (copy), Arranger (copy), Charts (copy), u1 (copy)
    if type(p52) ~= "table" or type(u50) ~= "string" then
        return nil;
    end;

    local u53 = songInfo(u49);

    if not u53 then
        return nil;
    end;

    local Id = p52.Id;

    if Id == nil then
        for _, v in u53.List do
            if v.FromQ == p52.FromQ and v.ToQ == p52.ToQ then
                Id = v.Id;
                break;
            end;
        end;
    end;

    if Id == nil then
        return nil;
    end;

    local v54 = u50 .. "#" .. tostring(u51);
    local v55 = u53.Notes[v54];

    if v55 == nil then
        local v56;
        v56, v55 = pcall(function() -- Line: 212
            -- upvalues: u48 (ref), u49 (copy), u53 (copy), Arranger (ref), Charts (ref), u50 (copy), u51 (copy), u1 (ref)
            if u48.SongId ~= u49 or not u48.Plan then
                local v57 = {};

                for i, v in u53.Defaults do
                    local v58;

                    if type(v) == "table" then
                        v58 = table.clone(v);
                    else
                        v58 = v;
                    end;

                    v57[i] = v58;
                end;

                u48.SongId = nil;
                u48.Plan = nil;
                u48.Plan = Arranger.Build(u53.Song, v57, u53.Variants);
                u48.SongId = u49;
            end;

            local Plan = u48.Plan;
            local v59 = Charts.Build(Plan, u50, u51);
            local SecPerBeat = Plan.SecPerBeat;
            local v60 = {};

            for _, v in u53.List do
                local v61, v62 = u1.Span(Plan, v);

                if v61 then
                    v60[v.Id] = u1.CountIn(v59, v61 * SecPerBeat, v62 * SecPerBeat);
                end;
            end;

            return v60;
        end);

        if not v56 then
            warn("[JBS] practice sections: your notes in " .. tostring(u49) .. " not counted: " .. tostring(v55));
        end;

        if not v56 or type(v55) ~= "table" then
            v55 = false;
        end;

        u53.Notes[v54] = v55;
    end;

    if v55 then
        return v55[Id];
    end;

    return nil;
end;

function u1.WithoutChair(p63, p64, p65, p66) -- Line: 247
    local v67 = p63.Parts and p63.Parts[p64];

    if not v67 then
        return p63;
    end;

    local table_clone_ret = table.clone(p63);
    table_clone_ret.Parts = table.clone(p63.Parts);
    local table_clone_ret2 = table.clone(v67);
    local v68 = {};

    for _, v in v67.Events do
        if v.b < p65 - 1e-6 or v.b >= p66 - 1e-6 then
            table.insert(v68, v);
        end;
    end;

    table_clone_ret2.Events = v68;
    table_clone_ret.Parts[p64] = table_clone_ret2;

    return table_clone_ret;
end;

function u1.FreeWindow(p69, p70, p71) -- Line: 268
    local SecPerBeat = p69.SecPerBeat;

    return {
        Slot = 0,
        Role = "Solo",
        Pickup = 0,
        Turn = 1,
        Format = "Solo",
        StartBeat = p70,
        EndBeat = p71,
        StartT = p70 * SecPerBeat,
        EndT = p71 * SecPerBeat,
        SlotStart = p70,
        SlotEnd = p71
    };
end;

function u1.Begin(p72) -- Line: 275
    local Loop = p72.Loop;
    Loop.Start0 = p72.Session.StartTime;
    Loop.Round = 0;
    Loop.Built = 0;
    Loop.Old = {};
    Loop.Passes = 0;

    if p72.Metro then
        local Metro = p72.Metro;
        p72.Metro.StartT = Loop.Start0;
        Metro.Round = 0;
    end;
end;

function u1.RoundStart(p73, p74) -- Line: 289
    -- upvalues: PracticeSections (copy)
    return PracticeSections.RoundStart(p73.Start0, p73.FromT, p73.ToT, p74);
end;

function u1.MetroRound(p75, p76) -- Line: 296
    -- upvalues: PracticeSections (copy)
    local Loop = p75.Loop;
    local Metro = p75.Metro;

    if not (Loop and (Loop.Seamless and (Metro and Metro.StartT))) then
        return false;
    end;

    Metro.Round = (Metro.Round or 0) + 1;
    Metro.StartT = PracticeSections.RoundStart(Loop.Start0, Loop.FromT, Loop.ToT, Metro.Round);
    Metro.Next = p76;
    Metro.CountFrom = nil;
    Metro.CountTo = nil;

    return true;
end;

u1.SHARED = { "MyChair", "Chart", "ChordFirst", "GroupEvents", "LiveOwn", "LiveDelay", "ArmLead", "RunLead" };

function u1.ShareBinding(p77, p78) -- Line: 319
    -- upvalues: u1 (copy)
    if p78 then
        for _, v in u1.SHARED do
            p77[v] = p78[v];
        end;
    end;

    return p77;
end;

function u1.Binding(p79, p80) -- Line: 339
    -- upvalues: u1 (copy)
    local v81 = u1.ShareBinding({}, p79);
    v81.Beat = p79.Beat;
    v81.Offset = tonumber(p80) or 0;

    return v81;
end;

function u1.ShareRun(p82, p83) -- Line: 345
    -- upvalues: u1 (copy), OwnBeat (copy)
    if not p83 then
        return p82;
    end;

    u1.ShareBinding(p82, p83);
    local v84;

    if p83.Beat == nil then
        v84 = nil;
    else
        v84 = OwnBeat.new();
    end;

    p82.Beat = v84;
    local Lean = u1._Deps.AudioEngine.Lean;

    if type(Lean) == "table" then
        Lean.Own = p82.Counts;
    end;

    return p82;
end;

function u1.Fits(p85, p86) -- Line: 364
    local v87;

    if type(p85) == "table" and type(p85.Offset) == "number" then
        local v88 = p85.Offset - (tonumber(p86) or 0);
        v87 = math.abs(v88) < 1e-9;
    else
        v87 = false;
    end;

    return v87;
end;

function u1.BindPass(p89, p90, p91, p92, p93) -- Line: 367
    -- upvalues: u1 (copy)
    if u1.Fits(p89.Binding, p93) then
        u1.ShareRun(p90, p89.Binding);

        return "Shared";
    end;

    p90:BindChart(p91, p92, p89.OwnPart);
    p89.Binding = u1.Binding(p90, p93);
    p89.CheckBase = nil;

    return "Bound";
end;

u1.CHECK = { "Expect", "Heard", "Silent", "Late", "Skipped", "Cold", "Waiting" };

function u1.CheckPass(p94, p95) -- Line: 386
    -- upvalues: u1 (copy)
    if type(p94) ~= "table" or type(p95) ~= "table" then
        return p94;
    end;

    for _, v in u1.CHECK do
        if v ~= "Waiting" and (tonumber(p94[v]) or 0) < (tonumber(p95[v]) or 0) then
            return p94;
        end;
    end;

    local table_clone_ret = table.clone(p94);

    for _, v in u1.CHECK do
        table_clone_ret[v] = (tonumber(p94[v]) or 0) - (tonumber(p95[v]) or 0);
    end;

    table_clone_ret.SoFar = true;

    return table_clone_ret;
end;

function u1.OwnWords(p96, p97, p98) -- Line: 407
    local v99 = p96.SoFar and "earlier passes included: " or "";

    return string.format("your notes %d of %d heard (%d late; %smid %s ms, 90%% %s ms), %d silent, %d cold, %d left out of the count (%d cut under 40 ms); %s%s", p96.Heard, p96.Expect - p96.Skipped - p96.Waiting, p96.Late, v99, tostring(p96.MidMs or "-"), tostring(p96.P90Ms or "-"), p96.Silent, p96.Cold, p96.Skipped or 0, p97.Clipped or 0, v99, (tostring(p98)));
end;

function u1.Step(p100) -- Line: 415
    -- upvalues: u1 (copy), PracticeSections (copy)
    local _Deps = u1._Deps;
    local Loop = p100.Loop;
    local v101 = _Deps.Clock.ServerNow();
    local v102 = _Deps.AudioEngine.BandLead() + 0.25 + 0.25;
    local math_max_ret = math.max(2, v102);

    for i = 1, 8 do
        local v103 = PracticeSections.SeamAt(Loop.Start0, Loop.FromT, Loop.ToT, Loop.Built);

        if v101 < v103 - math_max_ret then
            break;
        end;

        local v104 = Loop.Built + 1;
        local v105 = _Deps.Conductor.new({
            Spatial = false,
            Plan = p100.CondPlan,
            StartTime = PracticeSections.RoundStart(Loop.Start0, Loop.FromT, Loop.ToT, v104),
            Muted = p100.Muted
        });
        v105:SeekBeat(Loop.FromBeat);
        u1.ShareBinding(v105, p100.Conductor);
        table.insert(Loop.Old, {
            Cond = p100.Conductor,
            Seam = v103,
            Round = Loop.Built
        });
        p100.Conductor = v105;
        Loop.Built = v104;
        local _ = i;
    end;

    for i = #Loop.Old, 1, -1 do
        local v106 = Loop.Old[i];
        local v107;

        if v106.Seam + 0.25 < v101 then
            table.remove(Loop.Old, i);
            local success, result = pcall(v106.Cond.Halt, v106.Cond);

            if success then
                v107 = i;
            else
                warn("[JBS] practice loop: an earlier round\'s band would not stop:", result);
                v107 = i;
            end;
        else
            local success, result = pcall(v106.Cond.Update, v106.Cond);

            if success or v106.Warned then
                v107 = i;
            else
                v106.Warned = true;
                warn("[JBS] practice loop: an earlier round\'s band:", result);
                v107 = i;
            end;
        end;
    end;

    if PracticeSections.WrapDue(v101 + (_Deps.Clock.Lead or 0) - (_Deps.Clock.AudioOffset or 0), Loop.Start0, Loop.FromT, Loop.ToT, Loop.Round, p100.Plan.SecPerBeat) and Loop.Round < Loop.Built then
        Loop.Round = Loop.Round + 1;
        Loop.Passes = Loop.Round;
        p100.Session.StartTime = PracticeSections.RoundStart(Loop.Start0, Loop.FromT, Loop.ToT, Loop.Round);
        p100.Session.EndTime = p100.Session.StartTime + Loop.ToT;
        local Conductor2 = p100.Conductor;

        for _, v in Loop.Old do
            if v.Round == Loop.Round then
                Conductor2 = v.Cond;
            end;
        end;

        _Deps.ImprovHUD.SetConductor(Conductor2);
        u1.Changed:Fire({
            Kind = Loop.Kind,
            Name = Loop.Name,
            Loops = Loop.Passes
        });
    end;
end;

function u1.Stop(p108) -- Line: 472
    if p108 then
        p108 = p108.Loop;
    end;

    for _, v in p108 and (p108.Old or {}) or {} do
        pcall(v.Cond.Halt, v.Cond);
    end;

    if p108 then
        p108.Old = {};
    end;
end;

function u1.StopShow(p109, p110) -- Line: 493
    local v111;

    if type(p110) == "table" then
        v111 = p110.Kind;
    else
        v111 = nil;
    end;

    if v111 == "Practice" or v111 == "Replay" and p109.Silent then
        p109:Halt();

        return "Halt";
    end;

    p109:Stop();

    return "Stop";
end;

function u1.DropWaiting() -- Line: 513
    -- upvalues: u1 (copy)
    local AudioEngine2 = u1._Deps.AudioEngine;
    local success, result = pcall(AudioEngine2.OwnCheckStats);
    local v112 = success and type(result) == "table" and (tonumber(result.Waiting) or 0) or 0;

    if v112 <= 0 or not pcall(AudioEngine2.OwnCheckDrop or AudioEngine2.OwnCheckReset) then
        return 0;
    end;

    print(string.format("[JBS] audio: own-note check: the run was stopped; %d note%s still listened for dropped, not judged", v112, v112 == 1 and "" or "s"));

    return v112;
end;

function u1.DevState(p113) -- Line: 526
    local v114;

    if p113 then
        v114 = p113.Loop;
    else
        v114 = p113;
    end;

    if not v114 then
        return nil;
    end;

    local v115 = {
        Kind = v114.Kind,
        Seamless = v114.Seamless == true,
        Round = v114.Round,
        Built = v114.Built,
        Passes = v114.Passes,
        Old = v114.Old and (#v114.Old or 0) or 0,
        Start0 = v114.Start0,
        FromT = v114.FromT,
        ToT = v114.ToT
    };
    v115.SessionStart = p113.Session and p113.Session.StartTime;

    return v115;
end;

return u1;