-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local Pitch = require(script_Parent.MusicTheory.Pitch);
local Chords = require(script_Parent.MusicTheory.Chords);
local HarmonicTimeline = require(script_Parent.MusicTheory.HarmonicTimeline);
local TempoMap = require(script_Parent.MusicTheory.TempoMap);
local Instruments = require(script_Parent.Instruments);
local SoloCast = require(script_Parent.SoloCast);
local u1 = {};
local u2 = {};
local u3 = {};
local u4 = game:GetService("RunService"):IsServer() and (1 / 0) or 5;
local u5 = {};

local function used(p6) -- Line: 51
    -- upvalues: u4 (copy), u5 (copy), u2 (copy), u3 (copy)
    if u4 == (1 / 0) then
        return;
    end;

    local table_find_ret = table.find(u5, p6);

    if table_find_ret == #u5 and table_find_ret ~= nil then
        return;
    end;

    if table_find_ret then
        table.remove(u5, table_find_ret);
    end;

    table.insert(u5, p6);

    while u4 < #u5 do
        local table_remove_ret = table.remove(u5, 1);
        u2[table_remove_ret] = nil;
        u3[table_remove_ret] = nil;
    end;
end;

local function parseEvent(p7, p8) -- Line: 71
    local string_split_ret = string.split(p7, ",");
    local v9 = {
        b = tonumber(string_split_ret[1]) / p8,
        d = tonumber(string_split_ret[2]) / p8,
        v = tonumber(string_split_ret[4]) / 100
    };
    local v10 = tonumber(string_split_ret[3]);

    if v10 then
        v9.p = v10;
    else
        v9.h = string_split_ret[3];
    end;

    local v11;

    if string_split_ret[5] == nil or string_split_ret[5] == "" then
        v11 = v9.b;
    else
        v11 = tonumber(string_split_ret[5]) / p8;
    end;

    v9.q = v11;
    local string_match_ret, v12 = string.match(string_split_ret[6] or "", "^([sal]*)(.*)$");

    if string.find(string_match_ret, "s", 1, true) then
        v9.solo = true;
    end;

    if string.find(string_match_ret, "a", 1, true) then
        v9.acc = true;
    end;

    if string.find(string_match_ret, "l", 1, true) then
        v9.leg = true;
    end;

    local string_match_ret2, v13 = string.match(v12, "^x(%a+):(%-?%d+)");

    if string_match_ret2 then
        local v14 = tonumber(v13);
        v9.x = string_match_ret2;
        v9.xp = v14;
    end;

    return v9;
end;

function u1.Events(p15) -- Line: 99
    -- upvalues: used (copy), u2 (copy), parseEvent (copy)
    used(p15);
    local v16 = u2[p15];

    if v16 then
        return v16;
    end;

    local v17 = {};

    for i, v in p15.Parts do
        local v18 = {};

        for _, v2 in v do
            for _, v3 in string.split(v2, ";") do
                if v3 ~= "" then
                    local v19 = parseEvent(v3, p15.TPB);
                    table.insert(v18, v19);
                end;
            end;
        end;

        v17[i] = v18;
    end;

    u2[p15] = v17;

    return v17;
end;

function u1.DrumSolo(p20, p21) -- Line: 125
    -- upvalues: used (copy), u3 (copy), parseEvent (copy)
    local DrumSolos = p20.DrumSolos;
    local v22;

    if type(DrumSolos) == "table" and p21 ~= nil then
        v22 = DrumSolos[p21] or nil;
    else
        v22 = nil;
    end;

    if type(v22) ~= "table" then
        return nil;
    end;

    used(p20);
    local v23 = u3[p20];

    if not v23 then
        v23 = {};
        u3[p20] = v23;
    end;

    local v24 = v23[p21];

    if v24 then
        return v24;
    end;

    local v25 = {};

    for _, v in v22 do
        for _, v2 in string.split(v, ";") do
            if v2 ~= "" then
                local v26 = parseEvent(v2, p20.TPB);
                table.insert(v25, v26);
            end;
        end;
    end;

    v23[p21] = v25;

    return v25;
end;

local function segmentsFor(p27, p28) -- Line: 154
    local Meter = p27.Meter;
    local v29 = p28 and p28.Encore and p27.Encore;
    local v30;

    if v29 or p28 and p28.Full then
        v30 = nil;
    else
        v30 = p27.Main or nil;
    end;

    local v31 = 0;
    local v32 = {};

    for _, v in v29 or (v30 or {
        { 1, p27.Bars }
    }) do
        local v33 = (v[1] - 1) * Meter;
        local v34 = v[2] * Meter;
        table.insert(v32, {
            From = v33,
            To = v34,
            Offset = v31 - v33
        });
        v31 = v31 + (v34 - v33);
    end;

    local v35;

    if v30 then
        local v36 = tonumber(p27.MainHold) or 0;
        v35 = math.max(0, v36);
    else
        v35 = 0;
    end;

    if v35 > 0 and #v32 > 0 then
        v32[#v32].Hold = v35;
    end;

    return v32, v31, v35;
end;

function u1.Plan(p37, p38) -- Line: 173
    -- upvalues: Pitch (copy), segmentsFor (copy), HarmonicTimeline (copy), Chords (copy), TempoMap (copy)
    local Data = p37.Data;
    local v39;

    if type(Data) == "table" then
        v39 = Data.Parts;
    else
        v39 = false;
    end;

    local v40 = "Songs." .. tostring(p37.Id) .. ": a Midi song needs its Data module";
    assert(v39, v40);
    local Meter = Data.Meter;
    local v41 = string.sub(p37.Key, -1) == "m";
    local v42;

    if v41 then
        v42 = string.sub(p37.Key, 1, -2);
    else
        v42 = p37.Key;
    end;

    local v43 = Pitch.PrefersFlats(p37.Key) or p37.Key == "C";
    local v44, v45, v46 = segmentsFor(Data, p38);
    local v47 = {
        FormBars = 16,
        Source = "Midi",
        Song = p37,
        Meter = Meter,
        BPM = p37.BPM,
        Flats = v43,
        Letters = Data.Letters or {},
        Sections = {},
        Slots = {},
        ChordList = {},
        Tonic = Pitch.Pc(v42),
        Minor = v41
    };
    local v48;

    if p38 then
        v48 = p38.Encore or false;
    else
        v48 = false;
    end;

    v47.Encore = v48;
    v47.Jam = p38 and p38.Jam or false;
    v47.Segments = v44;

    for _, v in v44 do
        local v49 = v;

        for _, v2 in Data.Sections do
            local v50 = (v2.Bar - 1) * Meter;
            local v51 = (v2.Bar - 1 + v2.Bars) * Meter;
            local math_max_ret = math.max(v50, v49.From);
            local math_min_ret = math.min(v51, v49.To);

            if math_max_ret < math_min_ret then
                local v52 = {
                    FormStart = 1,
                    Kind = v2.Kind,
                    Name = v2.Name,
                    StartBeat = math_max_ret + v49.Offset,
                    EndBeat = math_min_ret + v49.Offset,
                    Bars = (math_min_ret - math_max_ret) / Meter
                };
                local v53 = v2.Slot and Data.Slots[v2.Slot];

                if v53 and (math_max_ret == v50 and math_min_ret == v51) then
                    local v54 = #v47.Slots + 1;
                    local v55 = {};

                    for _, v3 in v53.Turns do
                        table.insert(v55, {
                            StartBeat = v3[1] / Data.TPB + v49.Offset,
                            EndBeat = v3[2] / Data.TPB + v49.Offset,
                            Chairs = v3[3]
                        });
                    end;

                    v52.Slot = v54;
                    table.insert(v47.Slots, {
                        Index = v54,
                        Kind = v53.Kind,
                        StartBeat = v52.StartBeat,
                        EndBeat = v52.EndBeat,
                        Bars = v52.Bars,
                        Section = v52,
                        Original = {
                            Chairs = v53.Chairs,
                            Format = v53.Format,
                            Turns = v55
                        },
                        Lift = v53.Lift,
                        DataSlot = v2.Slot,
                        DataOffset = v49.Offset
                    });
                elseif v53 then
                    v52.Kind = "Head";
                end;

                table.insert(v47.Sections, v52);
            end;
        end;

        for i = v49.From / Meter + 1, v49.To / Meter do
            local v56 = (i - 1) * Meter + v49.Offset;
            local _ = i;

            for i2 in string.gmatch(Data.Chords[i], "%S+") do
                local string_match_ret, v57 = string.match(i2, "^(.-):([%d%.]+)$");
                local v58 = tonumber(v57);
                table.insert(v47.ChordList, { string_match_ret, v56, v58 });
                v56 = v56 + v58;
            end;
        end;
    end;

    if v46 > 0 then
        local v59 = v47.Sections[#v47.Sections];

        if v59 then
            v59.EndBeat = v59.EndBeat + v46;
            v59.Bars = (v59.EndBeat - v59.StartBeat) / Meter;
            local v60 = v59.Slot and v47.Slots[v59.Slot];

            if v60 then
                local Bars = v59.Bars;
                v60.EndBeat = v59.EndBeat;
                v60.Bars = Bars;
            end;
        end;

        local v61 = v47.ChordList[#v47.ChordList];

        if v61 then
            v61[3] = v61[3] + v46;
        end;

        v45 = v45 + v46;
    end;

    v47.TotalBeats = v45;
    v47.EndBeat = v45;
    local v62 = HarmonicTimeline.new(v43);

    for _, v in v47.ChordList do
        local v63 = Chords.Parse(v[1]);
        local v64;

        if p37.ScaleByKind then
            v64 = p37.ScaleByKind[v63.Quality.Kind] or nil;
        else
            v64 = nil;
        end;

        v62:Add(v[1], v[2], v[3], v64, nil);
    end;

    v47.Timeline = v62;
    v47.SecPerBeat = 60 / p37.BPM;
    v47.Tempo = TempoMap.Build(p37.TempoMap, v47.Sections, p37.TempoBase or p37.BPM);

    return v47;
end;

function u1.Register(p65, p66) -- Line: 258
    local v67 = {};

    for _, v in p66 do
        if v.p then
            table.insert(v67, v.p);
        end;
    end;

    if #v67 == 0 or p65.Kit then
        return 0;
    end;

    table.sort(v67);
    local v68 = v67[math.floor((#v67 + 1) / 2)];
    local v69 = p65.ImprovCenter + 5;
    local v70 = p65.Range[1];
    local v71 = p65.Range[2];
    local v72 = (1 / 0);
    local v73 = 0;

    for i = -4, 4 do
        local v74 = i * 12;
        local _ = i;
        local v75 = 0;

        for _, v in v67 do
            if v + v74 < v70 or v71 < v + v74 then
                v75 = v75 + 1;
            end;
        end;

        local v76 = v75 * 100 + math.abs(v68 + v74 - v69);

        if v76 < v72 then
            v73 = v74;
            v72 = v76;
        end;
    end;

    return v73;
end;

local u77 = {
    Drums = { "TomFloor", "TomMid", "TomHigh", "Snare" },
    Brushes = { "TomFloor", "TomMid", "TomHigh", "BrushTap" }
};

local function kitVoices(p78) -- Line: 296
    -- upvalues: u77 (copy)
    if u77[p78.Id] then
        return u77[p78.Id];
    end;

    if p78.SoloHits and #p78.SoloHits > 0 then
        return p78.SoloHits;
    end;

    local v79 = {};

    for i = 1, math.min(#(p78.Lanes8 or {}), 5) do
        local Hit = p78.Lanes8[i].Hit;
        local v80;

        if table.find(v79, Hit) then
            v80 = i;
        else
            table.insert(v79, Hit);
            v80 = i;
        end;
    end;

    return v79;
end;

local function soloHitsLine(p81, p82, p83, p84, p85, p86) -- Line: 321
    local v87 = {};
    local v88 = {};

    for _, v in p84 do
        if v.p then
            table.insert(v87, v.p);

            if v.b >= p85 - 1e-6 and v.b < p86 - 1e-6 then
                table.insert(v88, v);
            end;
        end;
    end;

    if #v88 == 0 then
        return;
    end;

    table.sort(v87);
    local v89 = v87[math.floor((#v87 + 1) / 2)];
    table.sort(v88, function(p90, p91) -- Line: 336
        if math.abs(p90.b - p91.b) > 1e-6 then
            return p90.b < p91.b;
        end;

        return p90.p > p91.p;
    end);
    local v92 = p83[1];
    local v93 = p83[#p83];
    local v94 = 1;
    local v95 = nil;
    local v96 = nil;

    while v94 <= #v88 do
        local v97 = v88[v94];
        local math_floor_ret = math.floor(v97.b * 96 + 0.5);
        local v = v97.v;
        local acc = v97.acc;
        v94 = v94 + 1;

        while v94 <= #v88 and math.floor(v88[v94].b * 96 + 0.5) == math_floor_ret do
            v = math.max(v, v88[v94].v);
            acc = acc or v88[v94].acc;
            v94 = v94 + 1;
        end;

        if #p83 == 1 then
            v96 = v92;
        elseif v95 == nil then
            if v89 <= v97.p then
                v96 = v93;
            else
                v96 = v92;
            end;
        elseif v97.p ~= v95 then
            if v95 < v97.p then
                v96 = v93;
            else
                v96 = v92;
            end;
        end;

        p81.hit(p82.Events, v97.b, math.min(v97.d, 0.5), v96, v, {
            solo = true,
            acc = acc,
            q = v97.q
        });
        v95 = v97.p;
    end;
end;

local u98 = {
    Snare = { "BrushTap", 1 },
    SnareGhost = { "BrushTap", 0.85 },
    CrossStick = { "BrushTap", 1 },
    HatClosed = { "HatPedal", 1 },
    HatOpen = { "HatPedal", 1 }
};
u1.BrushSolo = u98;

function u1.Transfer(p99, p100, p101, p102, p103, p104, p105, p106) -- Line: 383
    -- upvalues: u77 (copy), u98 (copy), soloHitsLine (copy), kitVoices (copy)
    if p101.Kit and (p106 and u77[p101.Id]) then
        local v107 = p101.Id == "Brushes";

        for _, v in p106 do
            if v.h and (v.b >= p103 - 1e-6 and v.b < p104 - 1e-6) then
                local h = v.h;
                local v2 = v.v;
                local v108;

                if v107 then
                    v108 = u98[h];
                else
                    v108 = v107;
                end;

                if v108 then
                    h = v108[1];
                    v2 = v2 * v108[2];
                end;

                p99.hit(p100.Events, v.b, v.d, h, v2, {
                    solo = true,
                    acc = v.acc,
                    q = v.q
                });
            end;
        end;

        return;
    end;

    if p101.Kit and (p101.SoloHits and #p101.SoloHits > 0) then
        soloHitsLine(p99, p100, p101.SoloHits, p102, p103, p104);

        return;
    end;

    if not p101.Kit then
        for _, v in p102 do
            if v.p and (v.b >= p103 - 1e-6 and v.b < p104 - 1e-6) then
                local v109 = {
                    solo = true,
                    b = v.b,
                    d = v.d,
                    p = v.p + p105,
                    v = v.v,
                    q = v.q,
                    acc = v.acc
                };

                if p101.Mono and v.x then
                    local xp = v.xp;
                    v109.x = v.x;
                    v109.xp = xp;
                elseif v.x == "Gliss" then
                    v109.gl = v.xp;
                end;

                if p101.Mono and v.leg then
                    v109.leg = true;
                end;

                table.insert(p100.Events, v109);
            end;
        end;

        return;
    end;

    local v110 = kitVoices(p101);

    if #v110 == 0 then
        return;
    end;

    local v111 = (1 / 0);
    local v112 = (-1 / 0);

    for _, v in p102 do
        if v.p then
            v111 = math.min(v111, v.p);
            v112 = math.max(v112, v.p);
        end;
    end;

    local v113 = u77[p101.Id] ~= nil;
    local v114 = {};
    local v115 = true;

    for _, v in p102 do
        if v.p and (v.b >= p103 - 1e-6 and v.b < p104 - 1e-6) then
            local v116 = math.floor((v111 >= v112 and 0.5 or (v.p - v111) / (v112 - v111)) * #v110) + 1;
            local v117 = v110[math.clamp(v116, 1, #v110)];
            local math_min_ret = math.min(v.d, 0.5);
            local v118 = math.floor(v.b * 96 + 0.5) .. v117;

            if not v114[v118] then
                v114[v118] = true;
                p99.hit(p100.Events, v.b, math_min_ret, v117, v.v, {
                    solo = true,
                    acc = v.acc,
                    q = v.q
                });

                if v113 and (v115 or v.acc) then
                    p99.hit(p100.Events, v.b, math_min_ret, "Kick", math.min(1, v.v * 0.9), {
                        solo = true,
                        q = v.q
                    });

                    if v115 then
                        p99.hit(p100.Events, v.b, 1, "Crash", math.min(1, v.v), {
                            solo = true,
                            q = v.q
                        });
                    end;
                end;

                v115 = false;
            end;
        end;
    end;
end;

local function clearBeforeKitSolo(p119, p120, p121, p122, p123) -- Line: 459
    -- upvalues: TempoMap (copy)
    local v124 = nil;

    for _, v in p121 do
        if v.b >= p122 - 1e-6 and v.b < p123 - 1e-6 then
            v124 = v.b;
            break;
        end;
    end;

    if v124 == nil then
        return;
    end;

    local SecPerBeat = p119.SecPerBeat;
    local v125 = TempoMap.ToClock(p119.Tempo, v124) * SecPerBeat;
    local v126 = {};

    for _, v in p120.Events do
        if v.ci or (v.b >= v124 - 1e-6 or v125 - TempoMap.ToClock(p119.Tempo, v.b) * SecPerBeat >= 0.29999999899999996) then
            table.insert(v126, v);
        end;
    end;

    p120.Events = v126;
end;

local function strip(p127, p128, p129, p130) -- Line: 482
    local v131 = {};

    for _, v in p127.Events do
        local v132;

        if v.b >= p128 - 1e-6 then
            v132 = v.b < p129 - 1e-6;
        else
            v132 = false;
        end;

        if not (v132 and (not p130 or v.solo)) then
            table.insert(v131, v);
        end;
    end;

    p127.Events = v131;
end;

local u133 = {
    Piano = true,
    EPiano = true,
    Organ = true,
    Accordion = true,
    Vibraphone = true
};
local u134 = {
    Swing = true,
    Shuffle = true,
    Bebop = true
};
local u135 = {
    Latin = true,
    Funk = true,
    Fusion = true
};
local u136 = {
    Ballad = true,
    Smooth = true,
    Waltz = true
};
local u137 = {
    Keys = {
        Top = 62,
        Floor = 41,
        Centre = 52
    },
    Vibes = {
        Top = 65,
        Floor = 53,
        Centre = 59
    }
};
u1.CompKeys = u133;

local function compVoicings(p138, p139) -- Line: 527
    -- upvalues: Chords (copy)
    local Quality = p138.Quality;
    local v140 = {};

    if not p139 then
        local v141 = Quality.Kind == "hdim" and true or Quality.Kind == "dim";

        for _, v in { "A", "B" } do
            local v142;

            if v == "A" then
                v142 = v141 and 4 or 2;
            else
                v142 = v141 and 2 or 4;
            end;

            local v143 = {};

            for i, v2 in Chords.Rootless(p138, 52, v) do
                if i ~= v142 then
                    table.insert(v143, v2);
                end;
            end;

            table.insert(v140, v143);
        end;

        return v140;
    end;

    local v144 = (p138.Root + Quality.Guide[1]) % 12;
    local v145 = (p138.Root + Quality.Guide[2]) % 12;

    for _, v in {
        { v144, v145 },
        { v145, v144 }
    } do
        local v146 = v[1] + 60;
        table.insert(v140, { v146, v146 + (v[2] - v[1]) % 12 });
    end;

    return v140;
end;

local function placeVoicing(p147, p148) -- Line: 554
    local v149 = (1 / 0);
    local v150 = nil;

    for i = -3, 3 do
        local v151 = p147[1] + i * 12;
        local v152 = p147[#p147] + i * 12;
        local math_abs_ret = math.abs((v151 + v152) / 2 - p148.Centre);
        local v153;

        if p148.Floor <= v151 and (v152 <= p148.Top and math_abs_ret < v149 - 1e-9) then
            v150 = i;
            v149 = math_abs_ret;
            v153 = v150;
            local v154 = v150;
            v150 = v153;
            v154 = v153;
        else
            v153 = i;
        end;
    end;

    if v150 == nil then
        return nil;
    end;

    local v155 = {};

    for i, v in p147 do
        v155[i] = v + 12 * v150;
    end;

    return v155;
end;

local function compVoicing(p156, p157, p158, p159) -- Line: 574
    -- upvalues: compVoicings (copy), placeVoicing (copy)
    local v160 = (1 / 0);
    local v161 = nil;

    for _, v in compVoicings(p156, p158) do
        local v162 = placeVoicing(v, p157);

        if v162 then
            local v163;

            if p159 then
                v163 = math.abs(v162[1] - p159[1]) + math.abs(v162[#v162] - p159[#p159]);
            else
                v163 = math.abs((v162[1] + v162[#v162]) / 2 - p157.Centre);
            end;

            if v163 < v160 - 1e-9 then
                v161 = v162;
                v160 = v163;
            end;
        end;
    end;

    return v161;
end;

function u1.SoloComp(p164, p165, p166, u167, p168) -- Line: 591
    -- upvalues: u137 (copy), u134 (copy), u135 (copy), u136 (copy), Instruments (copy), compVoicing (copy)
    local Meter = p164.Meter;
    local Timeline = p164.Timeline;
    local v169 = p164.Song and p164.Song.Feel or "Swing";
    local v170 = p166.Id == "Vibraphone";
    local v171;

    if v170 then
        v171 = u137.Vibes;
    else
        v171 = u137.Keys;
    end;

    local v172;

    if u134[v169] == true then
        v172 = Meter == 4;
    else
        v172 = false;
    end;

    local v173;

    if u135[v169] == true then
        v173 = Meter == 4;
    else
        v173 = false;
    end;

    local v174 = u136[v169] == true;
    local u175 = p168 - 0.05;
    local u176 = {};

    local function strike(p177) -- Line: 600
        -- upvalues: u167 (copy), u175 (copy), u176 (copy)
        if u167 - 1e-6 <= p177 and p177 < u175 - 1e-6 then
            table.insert(u176, p177);
        end;
    end;

    for i = math.floor(u167 / Meter + 1e-6) * Meter, p168 - 1e-6, Meter do
        if u167 - 1e-6 <= i and i < u175 - 1e-6 then
            table.insert(u176, i);
        end;

        local v178;

        if v172 and Timeline:IndexAt(i + 0.01) == Timeline:IndexAt(i + Meter - 0.01) then
            local v179 = i + 1.5;

            if u167 - 1e-6 <= v179 and v179 < u175 - 1e-6 then
                table.insert(u176, v179);
                v178 = i;
            else
                v178 = i;
            end;
        elseif v173 then
            local v180 = i + 2.5;

            if u167 - 1e-6 <= v180 and v180 < u175 - 1e-6 then
                table.insert(u176, v180);
                v178 = i;
            else
                v178 = i;
            end;
        else
            v178 = i;
        end;
    end;

    for _, v in Timeline.Segments do
        local StartBeat = v.StartBeat;

        if u167 - 1e-6 <= StartBeat and StartBeat < u175 - 1e-6 then
            table.insert(u176, StartBeat);
        end;
    end;

    table.sort(u176);
    local v181 = {};

    for _, v in u176 do
        if #v181 == 0 or v - v181[#v181] > 0.001 then
            table.insert(v181, v);
        end;
    end;

    local v182 = {};

    for _, v in p165.Events do
        if v.solo and (v.p and (v.b < p168 and u167 < v.b + v.d)) then
            local v183 = {
                From = v.b,
                To = v.b + v.d,
                P = Instruments.Fit(p166, v.p)
            };
            table.insert(v182, v183);
        end;
    end;

    local v184 = nil;

    for i, v in v181 do
        local v185 = v - math.floor(v / Meter + 1e-6) * Meter;
        local v186 = v174 and 4 or (v173 and 0.9 or (v172 and math.abs(v185 - 1.5) < 0.001 and 0.9 or 1.2));
        local math_min_ret = math.min(v186, (v181[i + 1] or u175) - v - 0.05, u175 - v);

        if math_min_ret >= 0.1 then
            local v187 = compVoicing(Timeline:At(v + 0.001).Chord, v171, v170, v184);

            if v187 then
                v184 = v187;
                local v188 = v;
                local v189 = (1 / 0);
                local v190 = {};

                for _, v2 in v182 do
                    if v2.From < v188 + math_min_ret - 1e-6 and v2.To > v188 + 1e-6 then
                        v189 = math.min(v189, v2.P);
                        table.insert(v190, v2.P);
                    end;
                end;

                local v191 = {};

                for _, v2 in v187 do
                    local v192 = v2;

                    while v189 - 2 < v192 and v192 - 12 >= v171.Floor do
                        v192 = v192 - 12;
                    end;

                    local v193 = v189 - 2 < v192;

                    for _, v3 in v190 do
                        local v194 = (v192 - v3) % 12;
                        v193 = v193 or (v194 == 1 and true or v194 == 11);
                    end;

                    if not (v193 or table.find(v191, v192)) then
                        table.insert(v191, v192);
                    end;
                end;

                if #v191 >= 2 then
                    local v195 = (math.abs(v185) < 0.001 or math.abs(v185 - Meter) < 0.001) and 0.5 or 0.45;

                    for _, v2 in v191 do
                        table.insert(p165.Events, {
                            bg = true,
                            b = v188,
                            d = math_min_ret,
                            p = v2,
                            v = v195
                        });
                    end;
                end;
            end;
        end;
    end;
end;

function u1.OwnLeftHand(p196, p197, p198, p199) -- Line: 676
    local v200 = {};
    local v201 = 0;

    for _, v in p196.Events do
        if v.p and not (v.ci or (v.bg or (v.b < p197 - 1e-6 or v.b >= p198 - 1e-6))) then
            if v.solo then
                local math_floor_ret = math.floor(v.b * 96 + 0.5);
                v200[math_floor_ret] = (v200[math_floor_ret] or 0) + 1;
            else
                v201 = v201 + 1;
            end;
        end;
    end;

    local v202 = 0;
    local v203 = 0;

    for _, v in v200 do
        v202 = v202 + 1;
        v203 = v203 + (v >= 2 and 1 or 0);
    end;

    local v204;

    if (p198 - p197) / p199 - 1e-6 <= v201 then
        v204 = true;
    elseif v202 > 0 then
        v204 = v202 * 0.25 <= v203;
    else
        v204 = false;
    end;

    return v204;
end;

function u1.Build(u205, p206, p207, p208, p209) -- Line: 698
    -- upvalues: u1 (copy), Instruments (copy), SoloCast (copy), strip (copy), u77 (copy), clearBeforeKitSolo (copy), u133 (copy)
    local u210 = u1.Plan(u205, p208);
    local Meter = u210.Meter;
    local v211 = p209.newParts(u210, p207);
    local Backing = u205.Data.Backing;
    local v212 = {};
    local v213 = p206 or {};

    for i, v in type(Backing) ~= "table" and {} or Backing do
        local v214;

        if type(v) == "string" then
            v214 = Instruments.All[v];
        else
            v214 = false;
        end;

        if type(i) == "string" and (v211[i] == nil and (v214 and v214.Kit)) then
            v211[i] = {
                Backing = true,
                Chair = i,
                Instrument = v,
                Events = {}
            };
            table.insert(v212, i);
        end;
    end;

    table.sort(v212);

    for i, v in u1.Events(u205.Data) do
        local v215 = v211[i];

        if v215 then
            local v216 = Instruments.Get(v215.Instrument).Kit == true;
            local v217 = v;

            for _, v2 in u210.Segments do
                local v218 = v2;

                for _, v3 in v217 do
                    if v3.b >= v218.From - 1e-6 and v3.b < v218.To - 1e-6 and v3.h ~= nil == v216 then
                        local table_clone_ret = table.clone(v3);
                        table_clone_ret.b = table_clone_ret.b + v218.Offset;
                        table_clone_ret.q = table_clone_ret.q + v218.Offset;

                        if v218.Hold and (v3.p and v3.b + v3.d >= v218.To - 0.25) then
                            table_clone_ret.d = v218.To - v3.b + v218.Hold;
                        else
                            table_clone_ret.d = math.min(table_clone_ret.d, v218.To - v3.b);
                        end;

                        table.insert(v215.Events, table_clone_ret);
                    end;
                end;
            end;
        end;
    end;

    local v219 = {};

    for i, v in u210.Slots do
        local v220 = v;
        local v221 = {};

        for _, v2 in v.Original.Chairs do
            local v222 = {};
            local v223;

            if v211[v2] then
                v223 = v2;

                for _, v3 in v211[v2].Events do
                    if v3.solo and (v3.b >= v220.StartBeat - 1e-6 and v3.b < v220.EndBeat - 1e-6) then
                        table.insert(v222, v3);
                    end;
                end;
            else
                v223 = v2;
            end;

            v221[v223] = v222;
        end;

        v219[i] = v221;
    end;

    local u224 = {};

    local function kitSoloFor(p225) -- Line: 771
        -- upvalues: u224 (copy), u210 (copy), u1 (ref), u205 (copy)
        local v226 = u224[p225];

        if v226 == nil then
            local v227 = u210.Slots[p225];
            local v228 = u1.DrumSolo(u205.Data, v227.DataSlot);

            if v228 then
                local v229 = v227.DataOffset or 0;
                v226 = {};

                for _, v in v228 do
                    local table_clone_ret = table.clone(v);
                    table_clone_ret.b = table_clone_ret.b + v229;
                    table_clone_ret.q = table_clone_ret.q + v229;
                    table.insert(v226, table_clone_ret);
                end;
            else
                v226 = false;
            end;

            u224[p225] = v226;
        end;

        return v226 or nil;
    end;

    for i = 1, #u210.Slots do
        local v230 = v213[i];
        local v231;

        if type(v230) == "table" and SoloCast.IsSealed(v230) then
            v231 = i;

            for _, v in u210.Slots[i].Original.Turns do
                local v232 = v;

                for _, v2 in v.Chairs do
                    if v211[v2] then
                        strip(v211[v2], v232.StartBeat, v232.EndBeat, true);
                    end;
                end;
            end;
        elseif type(v230) == "table" and (v230.Chair and v211[v230.Chair]) then
            local v233 = p209.TurnPlan(u210, i, v230);

            if v233 then
                v231 = i;
                local v234 = {};

                for _, v in v233.Turns do
                    local v235 = v;
                    local v236 = {};

                    for i2 in v.Roles do
                        if v235.Src and (v235.Src[i2] == i2 and p209.writtenMode(v230, i2)) then
                            v236[i2] = true;
                        end;
                    end;

                    for i2 in v235.Roles do
                        local v237 = v211[i2];
                        local v238;

                        if v235.Src then
                            v238 = v235.Src[i2] or i2;
                        else
                            v238 = i2;
                        end;

                        if v237 and not v236[i2] then
                            strip(v237, v235.StartBeat - (v235.Pickup[i2] or 0), v235.EndBeat, false);
                        end;

                        if v238 ~= i2 and (v211[v238] and not v236[v238]) then
                            strip(v211[v238], v235.StartBeat, v235.EndBeat, true);
                        end;

                        if v237 and (v238 ~= i2 and p209.writtenMode(v230, i2)) then
                            local v239 = i2 .. "<" .. v238;
                            local v240 = Instruments.Get(v237.Instrument);

                            if v234[v239] == nil then
                                v234[v239] = u1.Register(v240, v219[v231][v238] or {});
                            end;

                            local v241;

                            if v240.Kit and u77[v240.Id] then
                                v241 = kitSoloFor(v231);
                            else
                                v241 = nil;
                            end;

                            u1.Transfer(p209, v237, v240, v219[v231][v238] or {}, v235.StartBeat, v235.EndBeat, v234[v239], v241);

                            if v241 then
                                clearBeforeKitSolo(u210, v237, v241, v235.StartBeat, v235.EndBeat);
                            end;
                        end;
                    end;

                    if not u205.EncoreFor then
                        local v242 = false;
                        local v243 = nil;

                        for _, v2 in v235.Order or {} do
                            local v244 = v211[v2];

                            if v244 and (u133[v244.Instrument] and (v235.Roles[v2] ~= "Comp" and p209.writtenMode(v230, v2))) then
                                local v245 = v235.StartBeat - (v235.Pickup and (v235.Pickup[v2] or 0) or 0);
                                v242 = v242 or u1.OwnLeftHand(v244, v245, v235.EndBeat, Meter);
                                v243 = v243 or { v244, v245 };
                            end;
                        end;

                        if v243 and not v242 then
                            u1.SoloComp(u210, v243[1], Instruments.Get(v243[1].Instrument), v243[2], v235.EndBeat);
                        end;
                    end;
                end;
            else
                v231 = i;
            end;
        else
            v231 = i;
        end;
    end;

    for i = 1, Meter do
        p209.hit(v211.DRUMS.Events, -(Meter - i + 1), 0.3, "Sticks", 0.75, {
            ci = true
        });
        local _ = i;
    end;

    p209.finalise(u210, v211);
    p209.keysVariantPass(u210, v211);
    p209.markExpression(u210, v211);
    p209.warpPlan(u210);
    p209.warpEvents(u210, v211);
    u210.Backing = {};

    for _, v in v212 do
        u210.Backing[v] = v211[v];
        v211[v] = nil;
    end;

    u210.Parts = v211;
    u210.Assignments = v213;
    u210.Variants = p207;

    return u210;
end;

function u1.DefaultAssignments(p246) -- Line: 885
    local v247 = {};

    for _, v in p246.Slots do
        local Chairs = v.Original.Chairs;
        local v248;

        if Chairs[2] then
            v248 = {
                Mode = "Written",
                PartnerMode = "Written",
                Npc = true,
                Chair = Chairs[1],
                Partner = Chairs[2],
                Format = v.Original.Format
            };
        else
            v248 = {
                Mode = "Written",
                Npc = true,
                Chair = Chairs[1]
            };
        end;

        v247[v.Index] = v248;
    end;

    return v247;
end;

return u1;