-- Decompiled with Potassium's decompiler.

local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Songs = require(Shared.Songs);
local Arranger = require(Shared.Arranger);
local Charts = require(Shared.Charts);
local SoloTakeover = require(Shared.SoloTakeover);
local SoloCast = require(Shared.SoloCast);
local Core = script.Parent.Parent.Core;
local State = require(Core.State);
local Clock = require(Core.Clock);
local Device = require(Core.Device);
local u1 = {
    Count = 0,
    Last = nil,
    Events = {},
    Dropped = 0
};
local u2 = Device.Touch or Device.Console;
local u3 = {};
local u4 = {};

local function build(p5) -- Line: 88
    -- upvalues: Songs (copy), Arranger (copy)
    local v6 = Songs.ById[p5.SongId];

    if not v6 then
        return nil, "Unknown song " .. tostring(p5.SongId);
    end;

    local v7 = p5.Jam and {
        Jam = true
    } or nil;
    local Build = Arranger.Build;
    local Assignments = p5.Assignments;
    local v8 = p5.Variants or Arranger.ResolveVariants(v6);
    local success, result = pcall(Build, v6, Assignments, v8, v7);

    if success then
        return result;
    end;

    return nil, result;
end;

local function replacePart(p9, p10, p11, p12) -- Line: 105
    -- upvalues: SoloTakeover (copy)
    if type(p9.ReplacePart) == "function" then
        p9:ReplacePart(p10, p11, p12);

        return;
    end;

    local v13 = p9.Plan.Parts[p10];

    if v13 then
        v13 = v13.Events;
    end;

    local v14 = SoloTakeover.ResumeIndex(v13, p9.Cursor[p10], p11.Events, p12);
    p9.Plan.Parts[p10] = p11;
    p9.Cursor[p10] = v14;

    if type(p9.SilentOf) == "table" then
        p9.SilentOf[p10] = nil;
    end;
end;

local function entry(p15, p16) -- Line: 120
    local v17 = p15[p16];

    if v17 == nil then
        v17 = p15[tostring(p16)];
    end;

    return v17;
end;

local function castKey(p18) -- Line: 129
    -- upvalues: SoloCast (copy)
    return SoloCast.IsSealed(p18) and "sealed" or table.concat({
        tostring(p18.Chair),
        tostring(p18.Partner or ""),
        tostring(p18.Mode or "Written"),
        tostring(p18.PartnerMode or ""),
        (tostring(p18.Format or ""))
    }, "|");
end;

local function nameKey(p19) -- Line: 135
    return type(p19) ~= "table" and "" or table.concat({ tostring(p19.UserId or ""), tostring(p19.PartnerUserId or ""), (tostring(p19.CastAt or "")) }, "|");
end;

local function changes(p20, p21) -- Line: 143
    -- upvalues: castKey (copy), nameKey (copy)
    local v22 = {};
    local v23 = {};

    for i in p20 do
        v22[tonumber(i) or i] = true;
    end;

    for i in p21 do
        v22[tonumber(i) or i] = true;
    end;

    for i in v22 do
        local v24 = p20[i];

        if v24 == nil then
            v24 = p20[tostring(i)];
        end;

        local v25 = p21[i];

        if v25 == nil then
            v25 = p21[tostring(i)];
        end;

        local v26 = castKey(v24) ~= castKey(v25);

        if v26 or nameKey(v24) ~= nameKey(v25) then
            table.insert(v23, {
                Slot = i,
                Build = v26
            });
        end;
    end;

    table.sort(v23, function(p27, p28) -- Line: 158
        return (tonumber(p27.Slot) or (1 / 0)) < (tonumber(p28.Slot) or (1 / 0));
    end);

    return v23;
end;

local function meter() -- Line: 165
    local os_clock_ret = os.clock();

    return {
        Work = 0,
        Max = 0,
        Frames = 1,
        Start = os_clock_ret,
        Seg = os_clock_ret
    };
end;

local function lap(p29) -- Line: 171
    local v30 = os.clock() - p29.Seg;
    p29.Work = p29.Work + v30;
    p29.Max = math.max(p29.Max, v30);
end;

local function record(p31, p32) -- Line: 177
    -- upvalues: u1 (copy)
    local v33 = os.clock() - p32.Seg;
    p32.Work = p32.Work + v33;
    p32.Max = math.max(p32.Max, v33);
    p31.Ms = math.floor(p32.Work * 1000 + 0.5);
    p31.MaxMs = math.floor(p32.Max * 1000 + 0.5);
    p31.Frames = p32.Frames;
    local v34 = (os.clock() - p32.Start) * 1000 + 0.5;
    p31.WaitMs = math.floor(v34);
    local v35 = u1;
    v35.Count = v35.Count + 1;
    u1.Last = p31;
    table.insert(u1.Events, p31);

    while #u1.Events > 12 do
        table.remove(u1.Events, 1);
    end;
end;

local function livePlans(p36, p37) -- Line: 193
    if type(p36.LivePlans) ~= "function" then
        return nil, "no Gameplay.LivePlans";
    end;

    local success, result = pcall(p36.LivePlans, p37);

    if success and (type(result) == "table" and type(result.Final) == "table") then
        return result;
    end;

    return nil, result;
end;

local function chainSessions(p38) -- Line: 210
    -- upvalues: SoloCast (copy)
    local v39 = SoloCast.Pieces(p38.Assignments);
    local v40 = {};

    for i, v in p38.Assignments do
        local v41 = tonumber(i);

        if v41 then
            v40[v41] = v;
        end;
    end;

    for _, v in v39 do
        if v.Step == 1 then
            local Prior = v.Entry.Prior;
            v40[v.Slot] = type(Prior) ~= "table" and {
                Sealed = true
            } or Prior;
        end;
    end;

    local v42 = {};

    for _, v in v39 do
        local table_clone_ret = table.clone(p38);
        table_clone_ret.Assignments = table.clone(v40);
        table.insert(v42, table_clone_ret);
        v40[v.Slot] = v.Entry;
    end;

    return v42;
end;

local function swapList(p43, p44, p45, p46) -- Line: 239
    -- upvalues: SoloCast (copy), SoloTakeover (copy)
    local v47 = SoloCast.ChangedChairs(p46, p44.Assignments, p45);

    for _, v in SoloTakeover.ChangedChairs(p43.Plan, p45) do
        v47[v] = true;
    end;

    local v48 = {};

    for i in v47 do
        table.insert(v48, i);
    end;

    table.sort(v48);

    return v48;
end;

local function ownChart(p49, p50, p51) -- Line: 255
    -- upvalues: SoloCast (copy), Charts (copy)
    local v52, v53;

    if p51 then
        v52, v53 = pcall(SoloCast.CompositeChart, p51, p49.Chair, p49.Run.Difficulty);
    else
        v52, v53 = pcall(Charts.Build, p50, p49.Chair, p49.Run.Difficulty);
    end;

    return v52 and {
        Composite = p51 ~= nil,
        Chart = v53
    } or {
        Composite = p51 ~= nil,
        Error = tostring(v53)
    };
end;

local function rebindOwn(p54, p55, p56, p57, p58) -- Line: 268
    -- upvalues: SoloCast (copy), Clock (copy), u3 (copy), u4 (copy)
    local Run = p55.Run;
    local v59 = {
        Chair = p55.Chair,
        Composite = p57.Composite
    };
    p56.Own = v59;

    if p57.Error then
        v59.Error = p57.Error;
        warn("[JBS] solo cast: could not build your chart again:", p57.Error);

        return;
    end;

    local Chart = p57.Chart;
    local v60 = SoloCast.ChangeT(p58, p55.Session.Assignments);
    local v61 = Clock.ServerNow() - p55.Session.StartTime + Clock.Lead;
    local v62, v63 = SoloCast.ChartPrefixEqual(Run.Sheet or Run.Chart, Chart, v60);
    v59.PrefixOk = v62 == true;
    v59.PrefixAt = v63;
    local v64 = math.abs(v60) < (1 / 0);
    local v65;

    if v64 then
        v65 = math.floor(v60 * 100) / 100;
    else
        v65 = v60 > 0 and "unchanged" or "unspliced";
    end;

    v59.Cut = v65;
    local v66;

    if v64 then
        v66 = math.floor((v60 - v61) * 100) / 100;
    else
        v66 = v59.Cut;
    end;

    v59.Ahead = v66;

    if not (v62 or u3[p55.Session.Id]) then
        u3[p55.Session.Id] = true;
        warn(string.format("[JBS] solo cast: your chart changed before the splice at %s s (note %s); your run follows it anyway", tostring(v59.Cut), (tostring(v63))));
    end;

    if v60 < v61 + 3.6 and not u4[p55.Session.Id] then
        u4[p55.Session.Id] = true;
        warn(string.format("[JBS] solo cast: your chart changed from %s s, %s s ahead of your song time", tostring(v59.Cut), (tostring(v59.Ahead))));
    end;

    local v67, v68, v68 = pcall(p54.RebindOwnChart, p55.Plan, Chart);
    local v69;

    if v67 then
        v69 = v68 == true;
    else
        v69 = v67;
    end;

    v59.Rebound = v69;

    if not v59.Rebound or type(v68) ~= "table" then
        v59.Error = tostring(v68);
        warn("[JBS] solo cast: your run could not follow it:", v59.Error);

        return;
    end;

    local Notes = v68.Notes;
    local Turns = v68.Turns;
    local Windows = v68.Windows;
    local Improv = v68.Improv;
    v59.FirstDiff = v68.FirstDiff;
    v59.Notes = Notes;
    v59.Turns = Turns;
    v59.Windows = Windows;
    v59.Improv = Improv;
end;

local function follow(p70, p71, p72, p73, p74, p75, p76, p77, p78) -- Line: 306
    -- upvalues: Clock (copy), swapList (copy), replacePart (copy), rebindOwn (copy), ownChart (copy)
    local Conductor = p71.Conductor;
    local v79 = (Clock.ServerNow() - p71.Session.StartTime) / p71.Plan.SecPerBeat;

    for _, v in p78 or swapList(p71, p72, p73, p74) do
        local v80 = p73.Parts[v];

        if v80 then
            if Conductor then
                replacePart(Conductor, v, v80, v79);
            end;

            p71.Plan.Parts[v] = v80;
            table.insert(p75.Swapped, v);
        end;
    end;

    p71.Plan.Assignments = p72.Assignments;
    p71.Session = p72;

    if Conductor and type(Conductor.ForgetSolos) == "function" then
        Conductor:ForgetSolos();
    end;

    local Run = p71.Run;

    if Run and not (Run.Ended or (Run.Kind ~= "Live" or not p71.Chair)) then
        rebindOwn(p70, p71, p75, p77 or ownChart(p71, p73, p76), p74);
    end;
end;

function u1.Follow(u81, p82, u83, p84) -- Line: 338
    -- upvalues: changes (copy), SoloTakeover (copy), SoloCast (copy), Clock (copy), u1 (copy), chainSessions (copy), build (copy), record (copy), ownChart (copy), swapList (copy), follow (copy)
    local u85;

    if u81 then
        u85 = u81.Live;
    else
        u85 = u81;
    end;

    if p82 then
        p82 = p82.Session;
    end;

    if not (u85 and (u85.Session and (type(p82) == "table" and (p82.Id == u85.Session.Id and type(p82.Assignments) == "table")))) then
        return nil;
    end;

    local Assignments = u85.Session.Assignments;

    if p82.Assignments == Assignments then
        return nil;
    end;

    local v86 = type(Assignments) ~= "table" and {} or Assignments;
    local v87 = changes(v86, p82.Assignments);
    local v88 = SoloTakeover.Key(p82.Assignments) ~= SoloTakeover.Key(v86);

    for _, v in v87 do
        v88 = v88 or v.Build;
    end;

    local u89 = SoloCast.ChangeT(v86, p82.Assignments);
    local v90 = v88 or u89 ~= (1 / 0);

    if not v90 and #v87 == 0 then
        return nil;
    end;

    local os_clock_ret = os.clock();
    local u91 = {
        Work = 0,
        Max = 0,
        Frames = 1,
        Start = os_clock_ret,
        Seg = os_clock_ret
    };
    local v92 = {
        Session = p82.Id,
        Kind = v90 and "Cast" or "Names",
        Slots = {},
        Swapped = {}
    };
    local v93 = (Clock.ServerNow() - u85.Session.StartTime) * 100;
    v92.SongT = math.floor(v93) / 100;

    for _, v in v87 do
        table.insert(v92.Slots, v.Slot);
    end;

    if v90 then
        local u94 = p84 or 0.002;
        local Session = u85.Session;
        local Plan = u85.Plan;
        local Run = u85.Run;

        local function step(p95) -- Line: 376
            -- upvalues: u83 (ref), u89 (copy), Clock (ref), u85 (copy), u91 (copy), u94 (ref), u1 (ref), u81 (copy), Session (copy), Plan (copy), Run (copy)
            if u83 and u89 < Clock.ServerNow() - u85.Session.StartTime + Clock.Lead + 3.6 + 0.5 then
                u83 = nil;
            end;

            if not (u83 and (p95 or os.clock() - u91.Seg >= u94)) then
                return true;
            end;

            local v96 = u91;
            local v97 = os.clock() - v96.Seg;
            v96.Work = v96.Work + v97;
            v96.Max = math.max(v96.Max, v97);
            local v98 = u83();
            u91.Seg = os.clock();
            local v99 = u91;
            v99.Frames = v99.Frames + 1;

            if v98 then
                local v100 = u1;
                v100.Dropped = v100.Dropped + 1;

                return false, "Newer";
            end;

            if u81.Live == u85 and (u85.Session == Session and (u85.Plan == Plan and u85.Run == Run)) then
                return true;
            end;

            local v101 = u1;
            v101.Dropped = v101.Dropped + 1;

            return false, "Stale";
        end;

        local v102, v103 = step(true);

        if not v102 then
            return nil, v103;
        end;

        if u83 then
            for _, v in chainSessions(p82) do
                if type(u81.LivePlans) == "function" then
                    local success, result = pcall(u81.LivePlans, v);

                    if success and type(result) == "table" then
                        local _ = type(result.Final) == "table";
                    end;
                end;

                local v104, v105 = step();

                if not v104 then
                    return nil, v105;
                end;

                if not u83 then
                    break;
                end;
            end;
        end;

        local v106, v107;

        if type(u81.LivePlans) == "function" then
            local v108;
            v108, v106 = pcall(u81.LivePlans, p82);

            if v108 and (type(v106) == "table" and type(v106.Final) == "table") then
                v107 = nil;
            else
                v107 = v106;
                v106 = nil;
            end;
        else
            v107 = "no Gameplay.LivePlans";
            v106 = nil;
        end;

        local v109 = nil;
        local v110;

        if v106 then
            v110 = v106.Final;
        else
            warn("[JBS] solo cast: the live arrangements could not be built:", v107);
            v110, v109 = build(p82);
        end;

        if not v110 then
            warn("[JBS] could not rebuild the arrangement after a solo cast or hand-over:", v109);
            u85.Session = p82;
            v92.Error = tostring(v109);
            record(v92, u91);

            return nil;
        end;

        local v111, v112 = step();

        if not v111 then
            return nil, v112;
        end;

        local Run2 = u85.Run;
        local v113;

        if Run2 and not (Run2.Ended or (Run2.Kind ~= "Live" or not u85.Chair)) then
            v113 = ownChart(u85, v110, v106);
            local v114, v115 = step();

            if not v114 then
                return nil, v115;
            end;
        else
            v113 = nil;
        end;

        local success, result = pcall(swapList, u85, p82, v110, v86);
        local v116, v117 = step();

        if not v116 then
            return nil, v117;
        end;

        if not success then
            result = nil;
        end;

        local success2, result2 = pcall(follow, u81, u85, p82, v110, v86, v92, v106, v113, result);

        if not success2 then
            warn("[JBS] solo cast:", result2);
            v92.Error = tostring(result2);
            u85.Session = p82;
        end;
    else
        u85.Plan.Assignments = p82.Assignments;
        u85.Session = p82;
    end;

    record(v92, u91);

    if u81.CastChanged then
        for _, v in v87 do
            local CastChanged = u81.CastChanged;
            local Slot = v.Slot;
            local Assignments2 = p82.Assignments;
            local Slot2 = v.Slot;
            local v118 = Assignments2[Slot2];

            if v118 == nil then
                v118 = Assignments2[tostring(Slot2)];
            end;

            CastChanged:Fire(Slot, v118);
        end;
    end;

    return v92.Swapped;
end;

function u1.DevState(p119) -- Line: 473
    -- upvalues: u1 (copy), Clock (copy)
    if p119 then
        p119 = p119.Live;
    end;

    local v120 = {};

    if p119 and p119.Plan then
        local Conductor = p119.Conductor;

        for i, v in p119.Plan.Assignments or {} do
            local v121 = p119.Plan.Slots and p119.Plan.Slots[i];
            local v122 = v;
            local v123 = i;

            for _, v2 in { v.Chair or false, v.Partner or false } do
                local v124;

                if v121 then
                    if v2 then
                        v124 = p119.Plan.Parts[v2];
                    else
                        v124 = v2;
                    end;
                else
                    v124 = v121;
                end;

                if v124 then
                    local v125 = v2;
                    local v126 = 0;
                    local v127 = 0;

                    for i2, v3 in v124.Events do
                        if v3.b >= v121.StartBeat - 1e-6 and v3.b < v121.EndBeat - 1e-6 then
                            v126 = v126 + 1;

                            if Conductor and (Conductor.Cursor and i2 < (Conductor.Cursor[v125] or 1)) then
                                v127 = v127 + 1;
                            end;
                        end;
                    end;

                    local v128 = tostring(v123) .. ":" .. v125;
                    local v129 = {
                        InSlot = v126,
                        Scheduled = v127
                    };
                    local v130;

                    if v125 == v122.Chair then
                        v130 = v122.Mode;
                    else
                        v130 = v122.PartnerMode or v122.Mode;
                    end;

                    v129.Mode = v130;
                    v120[v128] = v129;
                end;
            end;
        end;
    end;

    local v131 = {
        Count = u1.Count,
        Last = u1.Last
    };
    v131.Session = p119 and p119.Session and p119.Session.Id;
    local v132 = p119 and p119.Session and Clock.ServerNow() - p119.Session.StartTime;
    v131.SongT = v132;
    v131.Parts = v120;

    return v131;
end;

function u1.DevCast(p133) -- Line: 504
    -- upvalues: SoloCast (copy), u1 (copy), u2 (copy), Clock (copy)
    if p133 then
        p133 = p133.Live;
    end;

    local v134;

    if p133 then
        v134 = p133.Run;
    else
        v134 = p133;
    end;

    local v135 = {};

    if p133 and p133.Plan then
        for i, v in p133.Plan.Assignments or {} do
            local v136 = {
                Slot = i,
                Sealed = SoloCast.IsSealed(v)
            };

            if not v136.Sealed then
                local Partner = v.Partner;
                local Mode = v.Mode;
                local UserId = v.UserId;
                local CastAt = v.CastAt;
                v136.Chair = v.Chair;
                v136.Partner = Partner;
                v136.Mode = Mode;
                v136.UserId = UserId;
                v136.CastAt = CastAt;
            end;

            local success, result = pcall(SoloCast.SlotStartT, p133.Plan, i);
            local success2, result2 = pcall(SoloCast.CastT, p133.Plan, i);
            local success3, result3 = pcall(SoloCast.CutT, p133.Plan, i);
            v136.StartT = success and result and result or nil;
            v136.CastT = success2 and result2 and result2 or nil;
            v136.CutT = success3 and result3 and result3 or nil;
            table.insert(v135, v136);
        end;
    end;

    local v137 = {};
    local v138 = {};

    for _, v in v134 and (v134.Turns or {}) or {} do
        local string_format = string.format;
        local v139 = tostring(v.Slot);
        table.insert(v137, string_format("%s %.1f-%.1f%s%s", v139, v.StartT, v.EndT, v.Improv and " improv" or "", v.First and " first" or ""));
    end;

    for i in v134 and (v134.Cued or {}) or {} do
        table.insert(v138, i);
    end;

    local v140 = {
        Count = u1.Count,
        Dropped = u1.Dropped,
        Split = u2,
        Events = u1.Events
    };
    v140.Session = p133 and p133.Session and p133.Session.Id;
    local v141;

    if p133 then
        v141 = p133.Chair;
    else
        v141 = p133;
    end;

    v140.Chair = v141;
    local v142 = p133 and p133.Session;

    if v142 then
        local v143 = (Clock.ServerNow() - p133.Session.StartTime) * 100;
        v142 = math.floor(v143) / 100;
    end;

    v140.SongT = v142;
    v140.Slots = v135;
    v140.Run = v134 and ({
        Notes = #(v134.Sheet or v134.Chart).Notes,
        Turns = v137,
        Windows = #v134.Windows,
        Cued = v138,
        Ended = v134.Ended,
        Sum = SoloCast.ChartSum(v134.Sheet or v134.Chart)
    } or nil) or nil;
    v140.Pieces = p133 and (p133.Session and #SoloCast.Pieces(p133.Session.Assignments)) or nil;

    return v140;
end;

function u1.Queue(u144, u145, p146, p147) -- Line: 545
    -- upvalues: u1 (copy)
    local u148 = p146 or task.defer;
    local u149 = p147 or task.wait;
    local u150;

    if type(u145) == "number" then
        u150 = u145;
    else
        u150 = nil;
    end;

    local u151 = {
        Waiting = nil,
        Busy = false
    };

    local function drain() -- Line: 550
        -- upvalues: u151 (copy), u145 (copy), u149 (ref), u1 (ref), u144 (copy), u150 (copy)
        local v152 = 0;

        while u151.Waiting ~= nil do
            local Waiting = u151.Waiting;
            u151.Waiting = nil;
            local v153, v154, v155 = pcall(u1.Follow, u144, Waiting, u145 and v152 < 4 and function() -- Line: 557
                -- upvalues: u149 (ref), u151 (ref), Waiting (copy)
                u149();
                local Waiting2 = u151.Waiting;

                if type(Waiting2) == "table" and (type(Waiting) == "table" and Waiting2.Session == Waiting.Session) then
                    u151.Waiting = nil;
                end;

                return u151.Waiting ~= nil;
            end or nil, u150);

            if v153 then
                if v154 == nil and v155 ~= nil then
                    v152 = v152 + 1;

                    if v155 == "Stale" and u151.Waiting == nil then
                        u151.Waiting = Waiting;
                    end;
                end;
            else
                warn("[JBS] solo cast or hand-over:", v154);
            end;
        end;

        u151.Busy = false;
    end;

    function u151.Push(p156) -- Line: 578
        -- upvalues: u151 (copy), u148 (ref), drain (copy)
        u151.Waiting = p156;

        if not u151.Busy then
            u151.Busy = true;
            u148(drain);
        end;
    end;

    return u151;
end;

function u1.Start(p157) -- Line: 588
    -- upvalues: u1 (copy), u2 (copy), State (copy)
    local u158 = u1.Queue(p157, u2);
    State.Changed:Connect(function(p159) -- Line: 590
        -- upvalues: u158 (copy)
        u158.Push(p159);
    end);
end;

return u1;