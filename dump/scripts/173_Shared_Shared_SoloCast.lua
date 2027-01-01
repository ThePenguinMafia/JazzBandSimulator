-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local Config = require(script_Parent.Config);
local Timing = require(script_Parent.Timing);
local u1 = {
    DefaultLeadSeconds = 8,
    DefaultMarginSeconds = 5,
    DefaultSpliceSeconds = 5
};

local function setting(p2, p3) -- Line: 41
    -- upvalues: Config (copy)
    local Solo = Config.Solo;
    local v4;

    if type(Solo) == "table" then
        v4 = tonumber(Solo[p2]) or nil;
    else
        v4 = nil;
    end;

    if v4 == nil or (v4 ~= v4 or v4 < 0) then
        return p3;
    end;

    return v4;
end;

local function arranger() -- Line: 48
    -- upvalues: script_Parent (copy)
    return require(script_Parent.Arranger);
end;

local function charts() -- Line: 51
    -- upvalues: script_Parent (copy)
    return require(script_Parent.Charts);
end;

local function takeover() -- Line: 54
    -- upvalues: script_Parent (copy)
    return require(script_Parent.SoloTakeover);
end;

function u1.IsSealed(p5) -- Line: 59
    return (type(p5) ~= "table" or p5.Sealed == true) and true or p5.Chair == nil;
end;

function u1.Sealed(p6) -- Line: 64
    local v7 = {};

    for i in type(p6) == "table" and (p6.Slots or {}) or {} do
        v7[i] = {
            Sealed = true
        };
    end;

    return v7;
end;

local function firstBeat(p8, p9) -- Line: 74
    -- upvalues: script_Parent (copy)
    local v10 = p8.Slots[p9];
    local StartBeat = v10.StartBeat;
    local Original = v10.Original;

    if type(Original) == "table" and (type(Original.Chairs) == "table" and Original.Chairs[1]) then
        local v11 = require(script_Parent.Arranger).TurnPlan(p8, p9, {
            Mode = "Written",
            Chair = Original.Chairs[1],
            Partner = Original.Chairs[2],
            Format = Original.Format
        });

        for _, v in not v11 and {} or v11.Turns do
            local v12 = 0;

            for _, v2 in v.Pickup or {} do
                v12 = math.max(v12, v2);
            end;

            StartBeat = math.min(StartBeat, v.StartBeat - v12);
        end;
    end;

    return StartBeat;
end;

function u1.SlotStartT(p13, p14) -- Line: 93
    -- upvalues: firstBeat (copy)
    local v15;

    if type(p13) == "table" and type(p13.Slots) == "table" then
        v15 = p13.Slots[tonumber(p14) or p14];
    else
        v15 = false;
    end;

    return type(v15) ~= "table" and (1 / 0) or firstBeat(p13, tonumber(p14) or p14) * p13.SecPerBeat;
end;

function u1.CastT(p16, p17) -- Line: 103
    -- upvalues: u1 (copy), Timing (copy), Config (copy)
    local v18 = u1.SlotStartT(p16, p17);

    if v18 == (1 / 0) then
        return (1 / 0);
    end;

    local v19 = p16.Meter or 4;
    local MusicalBeat = Timing.MusicalBeat;
    local DefaultLeadSeconds = u1.DefaultLeadSeconds;
    local Solo = Config.Solo;
    local v20;

    if type(Solo) == "table" then
        v20 = tonumber(Solo.CastLeadSeconds) or nil;
    else
        v20 = nil;
    end;

    if v20 ~= nil and (v20 == v20 and v20 >= 0) then
        DefaultLeadSeconds = v20;
    end;

    local v21 = MusicalBeat(p16, (v18 - DefaultLeadSeconds) / p16.SecPerBeat) / v19 + 1e-6;
    local math_floor_ret = math.floor(v21);

    return Timing.BeatTime(p16, math_floor_ret * v19);
end;

function u1.CutT(p22, p23) -- Line: 115
    -- upvalues: u1 (copy), Config (copy)
    local v24 = u1.SlotStartT(p22, p23);

    if v24 == (1 / 0) then
        return (1 / 0);
    end;

    local DefaultMarginSeconds = u1.DefaultMarginSeconds;
    local Solo = Config.Solo;
    local v25;

    if type(Solo) == "table" then
        v25 = tonumber(Solo.RecastMarginSeconds) or nil;
    else
        v25 = nil;
    end;

    if v25 ~= nil and (v25 == v25 and v25 >= 0) then
        DefaultMarginSeconds = v25;
    end;

    return v24 - DefaultMarginSeconds;
end;

local function near(p26, p27) -- Line: 123
    local v28 = (tonumber(p26) or 0) - (tonumber(p27) or 0);

    return math.abs(v28) < 1e-6;
end;

local function sameList(p29, p30) -- Line: 127
    if type(p29) ~= "table" or (type(p30) ~= "table" or #p29 ~= #p30) then
        return p29 == p30;
    end;

    for i, v in p29 do
        if p30[i] ~= v then
            return false;
        end;
    end;

    return true;
end;

function u1.ChartPrefixEqual(p31, p32, p33) -- Line: 142
    local v34;

    if type(p31) == "table" then
        v34 = p31.Notes;
    else
        v34 = false;
    end;

    local v35;

    if type(p32) == "table" then
        v35 = p32.Notes;
    else
        v35 = false;
    end;

    if type(v34) ~= "table" or type(v35) ~= "table" then
        return false, 1;
    end;

    local v36 = p31.Group or {};
    local v37 = p32.Group or {};
    local v38 = 1;

    while true do
        local v39, v40, v41;

        if true then
            v39 = v34[v38];
            v40 = v35[v38];

            if v39 == nil then
                v41 = false;
            else
                v41 = v39.T < p33 - 1e-9;
            end;
        end;

        local v42;

        if v40 == nil then
            v42 = false;
        else
            v42 = v40.T < p33 - 1e-9;
        end;

        if not (v41 or v42) then
            return true;
        end;

        if not (v41 and v42) then
            return false, v38;
        end;

        local T = v40.T;
        local v43 = (tonumber(v39.T) or 0) - (tonumber(T) or 0);

        if math.abs(v43) >= 1e-6 or v39.Lane ~= v40.Lane then
            break;
        end;

        local Hold = v40.Hold;
        local v44 = (tonumber(v39.Hold) or 0) - (tonumber(Hold) or 0);

        if math.abs(v44) >= 1e-6 or v39.Chord ~= v40.Chord or v39.Solo == true ~= (v40.Solo == true) then
            break;
        end;

        local Ev = v39.Ev;
        local Ev2 = v40.Ev;
        local v45;

        if type(Ev) == "table" and (type(Ev2) == "table" and #Ev == #Ev2) then
            v45 = true;

            for i, v in Ev do
                if Ev2[i] ~= v then
                    v45 = false;
                    break;
                end;
            end;
        else
            v45 = Ev == Ev2;
        end;

        if not v45 then
            break;
        end;

        for _, v in v39.Ev or {} do
            if v36[v] ~= v37[v] then
                return false, v38;
            end;
        end;

        v38 = v38 + 1;
    end;

    return false, v38;
end;

local function castKey(p46) -- Line: 174
    -- upvalues: u1 (copy)
    return u1.IsSealed(p46) and "sealed" or table.concat({
        tostring(p46.Chair),
        tostring(p46.Partner or ""),
        tostring(p46.Mode or "Written"),
        tostring(p46.PartnerMode or ""),
        (tostring(p46.Format or ""))
    }, "|");
end;

function u1.ChangedChairs(p47, p48, p49) -- Line: 186
    -- upvalues: castKey (copy), u1 (copy), script_Parent (copy)
    local v50 = type(p47) ~= "table" and {} or p47;
    local v51 = type(p48) ~= "table" and {} or p48;
    local v52 = {};
    local v53 = {};

    for i in v50 do
        v52[tonumber(i) or i] = true;
    end;

    for i in v51 do
        v52[tonumber(i) or i] = true;
    end;

    local function entry(p54, p55) -- Line: 197
        local v56 = p54[p55];

        if v56 == nil then
            v56 = p54[tostring(p55)];
        end;

        return v56;
    end;

    for i in v52 do
        local v57 = v50[i];

        if v57 == nil then
            v57 = v50[tostring(i)];
        end;

        local v58 = v51[i];

        if v58 == nil then
            v58 = v51[tostring(i)];
        end;

        if (v57 ~= nil or v58 ~= nil) and (v57 == nil or (v58 == nil or castKey(v57) ~= castKey(v58))) then
            local v59 = i;

            for _, v in { v57, v58 } do
                if type(v) == "table" and not u1.IsSealed(v) then
                    for _, v2 in { v.Chair, v.Partner } do
                        if type(v2) == "string" then
                            v53[v2] = true;
                        end;
                    end;
                end;
            end;

            local v60;

            if type(p49) == "table" and type(p49.Slots) == "table" then
                v60 = p49.Slots[v59];
            else
                v60 = false;
            end;

            if type(v60) == "table" then
                local Original = v60.Original;

                for _, v in (type(Original) ~= "table" or type(Original.Chairs) ~= "table") and {} or Original.Chairs do
                    v53[v] = true;
                end;

                if v60.Kind == "Trade" and Original == nil then
                    v53.DRUMS = true;
                end;

                for _, v in { v57, v58 } do
                    if type(v) == "table" and not u1.IsSealed(v) then
                        local v61 = require(script_Parent.Arranger).TurnPlan(p49, v59, v);

                        for _, v2 in not v61 and {} or v61.Turns do
                            for i2 in v2.Roles do
                                v53[i2] = true;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;

    return v53;
end;

local function spliceOf(p62) -- Line: 249
    local v63;

    if type(p62) == "table" then
        v63 = tonumber(p62.SpliceT);
    else
        v63 = nil;
    end;

    if v63 == nil or v63 ~= v63 then
        return nil;
    end;

    return v63;
end;

function u1.SpliceAhead() -- Line: 256
    -- upvalues: u1 (copy), Config (copy)
    local DefaultSpliceSeconds = u1.DefaultSpliceSeconds;
    local Solo = Config.Solo;
    local v64;

    if type(Solo) == "table" then
        v64 = tonumber(Solo.SpliceAheadSeconds) or nil;
    else
        v64 = nil;
    end;

    if v64 == nil or (v64 ~= v64 or v64 < 0) then
        return DefaultSpliceSeconds;
    end;

    return v64;
end;

function u1.SpliceT(p65, p66, p67, p68) -- Line: 262
    -- upvalues: u1 (copy)
    local v69 = u1.CutT(p65, p66);
    local v70 = (tonumber(p67) or 0) + u1.SpliceAhead();
    local math_max_ret = math.max(v69, v70);
    local v71;

    if type(p68) == "table" then
        v71 = tonumber(p68.SpliceT);
    else
        v71 = nil;
    end;

    if v71 == nil or v71 ~= v71 then
        v71 = nil;
    end;

    if v71 == nil then
        v71 = math_max_ret;
    elseif math_max_ret >= v71 then
        v71 = math_max_ret;
    end;

    return v71;
end;

local function slotList(p72) -- Line: 272
    local v73 = {};

    if type(p72) ~= "table" then
        return v73;
    end;

    for i, v in p72 do
        local v74 = tonumber(i);

        if v74 then
            table.insert(v73, {
                N = v74,
                A = v
            });
        end;
    end;

    table.sort(v73, function(p75, p76) -- Line: 283
        return p75.N < p76.N;
    end);

    return v73;
end;

local function analyse(p77) -- Line: 293
    -- upvalues: slotList (copy)
    local v78 = {};
    local v79 = {};
    local v80 = {};

    for _, v in slotList(p77) do
        table.insert(v78, v.N);
        local A = v.A;
        local v81 = v;
        local v82 = {};

        while true do
            local v83;

            if true then
                if type(A) == "table" then
                    v83 = tonumber(A.SpliceT);
                else
                    v83 = nil;
                end;
            end;

            if v83 == nil or v83 ~= v83 then
                v83 = nil;
            end;

            if v83 == nil or #v82 >= 32 then
                break;
            end;

            table.insert(v82, 1, A);
            A = A.Prior;
        end;

        if #v82 == 0 then
            v80[v81.N] = v81.A;
        else
            v80[v81.N] = type(A) ~= "table" and {
                Sealed = true
            } or A;
            local v84 = (-1 / 0);

            for i, v2 in v82 do
                local v85;

                if type(v2) == "table" then
                    v85 = tonumber(v2.SpliceT);
                else
                    v85 = nil;
                end;

                if v85 == nil or v85 ~= v85 then
                    v85 = nil;
                end;

                v84 = math.max(v84, v85 or v84);
                table.insert(v79, {
                    Slot = v81.N,
                    SpliceT = v84,
                    Entry = v2,
                    Step = i
                });
            end;
        end;
    end;

    table.sort(v79, function(p86, p87) -- Line: 314
        if p86.SpliceT ~= p87.SpliceT then
            return p86.SpliceT < p87.SpliceT;
        end;

        if p86.Slot == p87.Slot then
            return p86.Step < p87.Step;
        end;

        return p86.Slot < p87.Slot;
    end);

    return v79, v80, v78;
end;

function u1.Pieces(p88) -- Line: 328
    -- upvalues: analyse (copy)
    return analyse(p88);
end;

local function baseKey(p89) -- Line: 333
    -- upvalues: castKey (copy)
    return p89 == nil and "none" or castKey(p89);
end;

function u1.ChangeT(p90, p91) -- Line: 340
    -- upvalues: analyse (copy), castKey (copy)
    local v92, v93, v94 = analyse(p90);
    local v95, v96, v97 = analyse(p91);
    local v98 = {};

    for _, v in { v94, v97 } do
        for _, v2 in v do
            v98[v2] = true;
        end;
    end;

    for i in v98 do
        local v99 = v93[i];
        local v100 = v99 == nil and "none" or castKey(v99);
        local v101 = v96[i];

        if v100 ~= (v101 == nil and "none" or castKey(v101)) then
            return (-1 / 0);
        end;
    end;

    for i = 1, math.max(#v92, #v95) do
        local v102 = v92[i];
        local v103 = v95[i];

        if v102 == nil or (v103 == nil or (v102.Slot ~= v103.Slot or (v102.SpliceT ~= v103.SpliceT or castKey(v102.Entry) ~= castKey(v103.Entry)))) then
            return math.min(not v102 and (1 / 0) or v102.SpliceT, not v103 and (1 / 0) or v103.SpliceT);
        end;

        local _ = i;
    end;

    return (1 / 0);
end;

function u1.ChartSum(p104) -- Line: 365
    if type(p104) ~= "table" or type(p104.Notes) ~= "table" then
        return "none";
    end;

    local v105 = 0;

    for i, v in p104.Notes do
        local v106 = (tonumber(v.T) or 0) * 1000 + 0.5;
        local v107 = math.floor(v106) * 7 + (tonumber(v.Lane) or 0) * 13;
        local v108 = (tonumber(v.Hold) or 0) * 1000 + 0.5;
        v105 = (v105 + i * (v107 + math.floor(v108))) % 1000000007;
    end;

    return string.format("%d/%s/%d", #p104.Notes, tostring(p104.Judged), v105);
end;

local u109 = {
    Tag = nil,
    Gen = 0,
    States = {}
};

function u1.ClearMemo() -- Line: 382
    -- upvalues: u109 (ref)
    u109 = {
        Tag = nil,
        Gen = 0,
        States = {}
    };
end;

function u1.CompositePlans(p110, p111, p112) -- Line: 391
    -- upvalues: analyse (copy), u109 (ref), script_Parent (copy)
    local v113, v114, v115 = analyse(p111);
    local v116 = {};

    for _, v in v115 do
        v116[v] = v114[v];
    end;

    local v117 = { table.clone(v116) };

    for _, v in v113 do
        v116[v.Slot] = v.Entry;
        table.insert(v117, table.clone(v116));
    end;

    local v118;

    if p112 == nil then
        v118 = {};
    else
        if u109.Tag ~= p112 then
            u109 = {
                Gen = 0,
                Tag = p112,
                States = {}
            };
        end;

        local v119 = u109;
        v119.Gen = v119.Gen + 1;
        v118 = u109.States;
    end;

    local v120 = p112 == nil and 0 or u109.Gen;
    local v121 = {};
    local v122 = {};
    local v123 = {};

    for i, v in v117 do
        local v124 = require(script_Parent.SoloTakeover).Key(v);
        local v125 = v118[v124];

        if not v125 then
            local v126, v127 = p110(v);

            if type(v126) ~= "table" then
                error("composite arrangement " .. tostring(i) .. ": " .. tostring(v127), 0);
            end;

            v125 = {
                Plan = v126,
                Charts = {},
                Index = {}
            };
            v118[v124] = v125;
        end;

        v125.Gen = v120;
        v121[i] = v125.Plan;
        v122[i] = v124;
        v123[i] = v125;
    end;

    if p112 ~= nil then
        for i, v in v118 do
            if (v.Gen or 0) < v120 - 1 then
                v118[i] = nil;
            end;
        end;
    end;

    return {
        Pieces = v113,
        Plans = v121,
        Final = v121[#v121],
        Keys = v122,
        States = v123
    };
end;

local function eventIndex(p128, p129) -- Line: 440
    local v130 = p128.Index[p129];

    if v130 then
        return v130;
    end;

    local v131 = p128.Plan.Parts[p129];
    local v132 = {};
    local v133 = {
        ByKey = {},
        Keys = {}
    };

    for i, v in not v131 and {} or v131.Events do
        local string_format_ret = string.format("%.6f|%s|%s", v.b, tostring(v.p), (tostring(v.h)));
        local v134 = (v132[string_format_ret] or 0) + 1;
        v132[string_format_ret] = v134;
        local v135 = string_format_ret .. "#" .. v134;
        v133.Keys[i] = v135;
        v133.ByKey[v135] = i;
    end;

    p128.Index[p129] = v133;

    return v133;
end;

function u1.CompositeChart(p136, u137, p138) -- Line: 467
    -- upvalues: script_Parent (copy), Timing (copy), eventIndex (copy)
    local Charts = require(script_Parent.Charts);
    local Pieces = p136.Pieces;
    local States = p136.States;
    local v139 = #Pieces;

    if v139 == 0 then
        return Charts.Build(p136.Plans[1], u137, p138);
    end;

    local v140 = tostring(u137) .. "|" .. tostring(Timing.DifficultyIndex(p138));
    local v141 = {};

    for i = 1, v139 + 1 do
        local v142 = States[i];
        local v143 = v142.Charts[v140];

        if not v143 then
            v143 = Charts.Build(v142.Plan, u137, p138);
            v142.Charts[v140] = v143;
        end;

        v141[i] = v143;
        local _ = i;
    end;

    local u144 = States[v139 + 1];
    local v145 = u144.Plan.Parts[u137];
    local u146 = not v145 and {} or v145.Events;
    local v147 = {};
    local v148 = {};
    local v149 = {};
    local v150 = 0;
    local v151 = {};

    for i = 1, v139 + 1 do
        local v152 = v141[i];
        local u153 = States[i];
        local v154 = i == 1 and (-1 / 0) or Pieces[i - 1].SpliceT;
        local v155 = i > v139 and (1 / 0) or Pieces[i].SpliceT;
        local v156;

        if v155 <= v154 then
            v156 = i;
        else
            local v157 = u153.Plan.Parts[u137];
            local u158 = not v157 and {} or v157.Events;
            local SecPerBeat = u153.Plan.SecPerBeat;

            local function toFinal(p159) -- Line: 501
                -- upvalues: u158 (copy), u146 (copy), eventIndex (ref), u153 (copy), u137 (copy), u144 (copy)
                local v160 = u158[p159];

                if v160 == nil then
                    return nil;
                end;

                local v161 = u146[p159];

                if v161 ~= nil and (v161.b == v160.b and (v161.p == v160.p and v161.h == v160.h)) then
                    return p159;
                end;

                local v162 = eventIndex(u153, u137).Keys[p159];

                if v162 then
                    return eventIndex(u144, u137).ByKey[v162];
                end;

                return nil;
            end;

            local Notes = v152.Notes;
            v156 = i;
            local v163 = 1;

            while v163 <= #Notes and Notes[v163].T < v154 do
                v163 = v163 + 1;
            end;

            while v163 <= #Notes and Notes[v163].T < v155 do
                local v164 = Notes[v163];
                local v165;

                if v164.Chord == nil then
                    v165 = v163;
                else
                    v165 = v163;

                    while v163 < #Notes and Notes[v163 + 1].Chord == v164.Chord do
                        v163 = v163 + 1;
                    end;
                end;

                local v166 = v164.Ev and v164.Ev[1];
                local v167;

                if v166 == nil then
                    v167 = nil;
                else
                    v167 = toFinal(v166);
                end;

                if v167 == nil or v151[v167] == nil then
                    local v168 = #v148 + 1;

                    for i2 = v165, v163 do
                        local v169 = Notes[i2];
                        local table_clone_ret = table.clone(v169);
                        table_clone_ret.Ev = {};

                        if v169.Chord ~= nil then
                            local v170 = v156 .. ":" .. v169.Chord;
                            local v171 = v149[v170];

                            if not v171 then
                                v171 = v150 + 1;
                                v149[v170] = v171;
                                v150 = v171;
                            end;

                            table_clone_ret.Chord = v171;
                        end;

                        if v169.ExprEv ~= nil then
                            table_clone_ret.ExprEv = toFinal(v169.ExprEv);
                        end;

                        table.insert(v148, table_clone_ret);
                        local _ = i2;
                    end;

                    for _, v in v164.Ev or {} do
                        local v172 = toFinal(v);

                        if v172 ~= nil and v151[v172] == nil then
                            v151[v172] = true;
                            v147[v172] = v168;
                            table.insert(v148[v168].Ev, v172);
                        end;
                    end;

                    table.sort(v148[v168].Ev);
                end;

                v163 = v163 + 1;
            end;

            for i2, v in v152.Group do
                if v == 0 then
                    local v173 = u158[i2];
                    local v174;

                    if v173 then
                        v174 = v173.b * SecPerBeat;
                    else
                        v174 = nil;
                    end;

                    if v174 ~= nil and (v154 <= v174 and v174 < v155) then
                        local v175 = toFinal(i2);

                        if v175 ~= nil and v151[v175] == nil then
                            v151[v175] = true;
                            v147[v175] = 0;
                        end;
                    end;
                end;
            end;
        end;
    end;

    local v176 = {};

    for i, v in v141[v139 + 1] do
        if i ~= "Notes" and i ~= "Group" then
            local v177;

            if type(v) == "table" then
                v177 = table.clone(v);
            else
                v177 = v;
            end;

            v176[i] = v177;
        end;
    end;

    v176.Notes = v148;
    v176.Group = v147;
    v176.Judged = #v148;

    return v176;
end;

return u1;