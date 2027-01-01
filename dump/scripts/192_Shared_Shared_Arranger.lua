-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local Instruments = require(script_Parent.Instruments);
local Chairs = require(script_Parent.Chairs);
local Pitch = require(script_Parent.MusicTheory.Pitch);
local Chords = require(script_Parent.MusicTheory.Chords);
local Scales = require(script_Parent.MusicTheory.Scales);
local HarmonicTimeline = require(script_Parent.MusicTheory.HarmonicTimeline);
local TempoMap = require(script_Parent.MusicTheory.TempoMap);
local Articulation = require(script_Parent.Articulation);
local SoloCast = require(script_Parent.SoloCast);
local u1 = {};
local u2 = {
    Swing = true,
    Shuffle = true,
    Bebop = true,
    Ballad = true,
    Waltz = true,
    TwoBeat = true
};
local u3 = {
    Ballad = true,
    Smooth = true
};
local u4 = {
    Swing = true,
    Bebop = true,
    Shuffle = true
};

local function push(p5, p6, p7, p8, p9, p10) -- Line: 36
    local v11 = {
        b = p6,
        d = p7,
        p = p8,
        v = p9
    };

    if p10 then
        for i, v in p10 do
            v11[i] = v;
        end;
    end;

    table.insert(p5, v11);

    return v11;
end;

local function clamp(p12, p13, p14) -- Line: 58
    local math_min_ret = math.min(p14, p12);

    return math.max(p13, math_min_ret);
end;

local function pick(p15, p16) -- Line: 62
    return p16[p15:NextInteger(1, #p16)];
end;

local function chance(p17, p18) -- Line: 66
    return p17:NextNumber() < p18;
end;

local function pcsInRange(p19, p20, p21) -- Line: 71
    local v22 = {};

    for i = p20, p21 do
        local v23;

        if table.find(p19, i % 12) then
            table.insert(v22, i);
            v23 = i;
        else
            v23 = i;
        end;
    end;

    return v22;
end;

local function scalePcs(p24) -- Line: 81
    -- upvalues: Scales (copy)
    local v25 = {};

    for _, v in Scales.ById[p24.Scale].Tones do
        table.insert(v25, (p24.Chord.Root + v) % 12);
    end;

    return v25;
end;

local function chordPcs(p26) -- Line: 89
    -- upvalues: Chords (copy)
    return Chords.PitchClasses(p26);
end;

local function guidePcs(p27) -- Line: 93
    local v28 = {};

    for _, v in p27.Quality.Guide do
        table.insert(v28, (p27.Root + v) % 12);
    end;

    return v28;
end;

local function nearestDir(p29, p30, p31) -- Line: 102
    -- upvalues: nearestDir (copy)
    local v32 = (1 / 0);
    local v33 = nil;

    for _, v in p29 do
        local v34 = v - p30;
        local v35;

        if p31 == 0 or p31 > 0 and v34 > 0 then
            v35 = true;
        elseif p31 < 0 then
            v35 = v34 < 0;
        else
            v35 = false;
        end;

        if v35 and math.abs(v34) < v32 then
            v32 = math.abs(v34);
            v33 = v;
        end;
    end;

    if v33 or p31 == 0 then
        return v33 or p30;
    end;

    return nearestDir(p29, p30, -p31);
end;

local function rootName(p36, p37) -- Line: 117
    -- upvalues: Pitch (copy)
    return Pitch.Name(p36, p37);
end;

local u38 = {
    Swing = {
        { { 0, 0.5, "C", 0 }, { 0.5, 0.5, "S", 1 }, { 1, 0.5, "C", 1 }, { 1.5, 1.5, "T", 0, true }, { 4, 0.5, "C", -1 }, { 4.5, 0.5, "S", -1 }, { 5, 0.5, "S", -1 }, { 5.5, 2, "T", 0, true } },
        { { 0, 1, "T", 0, true }, { 1.5, 0.5, "S", 1 }, { 2, 0.5, "C", 1 }, { 2.5, 1, "C", 1, true }, { 4, 0.5, "R", 0 }, { 4.5, 1.5, "C", -1 }, { 6.5, 1, "T", -1 } },
        { { 0, 0.5, "C", 0, true }, { 0.5, 0.5, "R", 0 }, { 1, 0.5, "S", -1 }, { 1.5, 1, "C", -1 }, { 3.5, 0.5, "A", 0 }, { 4, 1.5, "T", 0, true }, { 6, 0.5, "S", 1 }, { 6.5, 1, "C", 1 } },
        { { 0, 1.5, "T", 0 }, { 1.5, 0.5, "S", 1 }, { 2, 1, "C", 1 }, { 3, 0.5, "S", -1 }, { 3.5, 2.5, "C", -1, true }, { 6.5, 0.5, "S", 1 }, { 7, 0.5, "S", 1 }, { 7.5, 0.5, "A", 0 } },
        { { 0, 0.5, "C", 0 }, { 0.5, 0.5, "S", 1 }, { 1, 1, "C", 1, true }, { 2, 0.5, "R", 0 }, { 2.5, 1, "C", -1 }, { 4, 0.5, "C", 0 }, { 4.5, 0.5, "S", 1 }, { 5, 1, "C", 1, true }, { 6, 1.5, "T", -1 } },
        { { 0.5, 1, "T", 0, true }, { 1.5, 0.5, "S", -1 }, { 2, 2, "C", -1 }, { 4.5, 0.5, "S", 1 }, { 5, 0.5, "S", 1 }, { 5.5, 2, "T", 1, true } }
    },
    Ballad = { { { 0, 1.5, "T", 0 }, { 1.5, 0.5, "S", -1 }, { 2, 2, "C", -1 }, { 4, 1, "S", 1 }, { 5, 0.5, "S", 1 }, { 5.5, 2.5, "T", 1 } }, { { 0, 3, "C", 0 }, { 3, 0.5, "S", 1 }, { 3.5, 0.5, "S", 1 }, { 4, 3, "T", 1 }, { 7, 1, "S", -1 } }, { { 0, 1, "C", 0 }, { 1, 1, "S", 1 }, { 2, 2, "T", 1 }, { 4.5, 0.5, "S", -1 }, { 5, 3, "C", -1 } } },
    Latin = { { { 0, 1.5, "C", 0, true }, { 1.5, 1, "S", 1 }, { 2.5, 1.5, "C", 1 }, { 4.5, 0.5, "S", -1 }, { 5, 1, "C", -1 }, { 6, 0.5, "S", 1 }, { 6.5, 1.5, "T", 1, true } }, { { 0, 0.5, "C", 0 }, { 0.5, 0.5, "S", 1 }, { 1, 0.5, "S", 1 }, { 1.5, 1, "C", 1, true }, { 3, 1, "T", -1 }, { 4, 1.5, "C", 0 }, { 5.5, 0.5, "S", -1 }, { 6, 2, "T", -1 } } },
    Funk = { { { 0, 0.25, "C", 0, true }, { 0.75, 0.25, "R", 0 }, { 1.5, 0.5, "S", 1 }, { 2, 0.25, "C", 1 }, { 2.5, 0.5, "C", -1, true }, { 3.5, 0.25, "S", -1 }, { 4, 0.75, "C", 0 }, { 5.25, 0.25, "S", 1 }, { 5.5, 0.5, "C", 1, true }, { 6.5, 1, "T", -1 } }, { { 0, 0.5, "C", 0, true }, { 0.75, 0.25, "S", -1 }, { 1, 0.25, "S", -1 }, { 1.5, 0.5, "C", 0 }, { 2.75, 0.75, "T", 1, true }, { 4, 0.25, "C", 0 }, { 4.25, 0.25, "R", 0 }, { 4.75, 0.5, "S", 1 }, { 5.5, 1.5, "C", 1 } } },
    Waltz = { { { 0, 2, "T", 0 }, { 2, 1, "S", 1 }, { 3, 1.5, "C", 1 }, { 4.5, 0.5, "S", -1 }, { 5, 1, "S", -1 } }, { { 0, 1, "C", 0 }, { 1, 1, "S", 1 }, { 2, 1, "C", 1 }, { 3, 3, "T", 0 } } },
    TwoBeat = { { { 0, 1, "C", 0, true }, { 1, 0.5, "S", 1 }, { 1.5, 0.5, "S", 1 }, { 2, 1, "C", 1 }, { 3, 1, "R", 0 }, { 4, 1.5, "T", -1 }, { 5.5, 0.5, "S", -1 }, { 6, 2, "C", -1 } }, { { 0, 0.5, "C", 0 }, { 0.5, 0.5, "S", 1 }, { 1, 1, "C", 1, true }, { 2, 1, "C", -1 }, { 3, 0.5, "S", -1 }, { 3.5, 0.5, "S", -1 }, { 4, 3, "T", 0, true } } },
    Shout = { { { 0, 0.5, "C", 0, true }, { 0.5, 1, "C", 1, true }, { 2, 0.5, "S", -1 }, { 2.5, 0.5, "C", -1 }, { 3.5, 1, "T", 1, true }, { 4.5, 0.5, "R", 0 }, { 5, 0.5, "S", -1 }, { 5.5, 1.5, "C", 1, true }, { 7.5, 0.5, "A", 0 } }, { { 0, 1.5, "H", 0, true }, { 1.5, 0.5, "S", -1 }, { 2, 0.5, "S", -1 }, { 2.5, 1, "C", -1, true }, { 4, 0.5, "C", 1 }, { 4.5, 0.5, "C", 1 }, { 5, 0.5, "S", 1 }, { 5.5, 2, "H", 0, true } }, { { 0.5, 0.5, "C", 0, true }, { 1, 0.5, "C", 1 }, { 1.5, 1.5, "H", 0, true }, { 3.5, 0.5, "C", -1, true }, { 4, 0.5, "S", -1 }, { 4.5, 0.5, "S", -1 }, { 5, 2.5, "C", 1, true } } }
};
u38.Shuffle = u38.Swing;
u38.Bebop = u38.Swing;
u38.Smooth = u38.Ballad;
u38.Fusion = u38.Funk;
u38.Five = { { { 0, 0.25, "C", 0, true }, { 0.75, 0.25, "R", 0 }, { 1.5, 0.5, "S", 1 }, { 2, 0.5, "C", 1 }, { 3, 0.75, "T", -1, true }, { 4, 0.5, "S", -1 }, { 5, 0.25, "C", 0, true }, { 5.75, 0.25, "R", 0 }, { 6.5, 0.5, "S", 1 }, { 7, 0.5, "C", 1 }, { 8, 1.5, "T", -1, true } }, { { 0, 0.5, "C", 0, true }, { 0.75, 0.25, "S", -1 }, { 1, 0.25, "S", -1 }, { 1.5, 0.5, "C", 0 }, { 3, 0.75, "T", 1, true }, { 4.5, 0.5, "S", 1 }, { 5, 0.5, "C", 1, true }, { 6, 0.25, "S", -1 }, { 6.5, 0.5, "C", -1 }, { 8, 1.75, "H", 0, true } }, { { 0, 0.75, "H", 0, true }, { 1, 0.25, "S", -1 }, { 1.5, 0.5, "C", -1 }, { 2.5, 0.5, "A", 0 }, { 3, 1, "T", 0, true }, { 5, 0.25, "C", 0, true }, { 5.5, 0.25, "S", 1 }, { 6, 0.5, "C", 1 }, { 7.5, 0.5, "S", -1 }, { 8, 1.5, "C", -1, true } } };
local u39 = { { 0, 1, "C", 0 }, { 1, 0.5, "S", -1 }, { 1.5, 0.5, "S", -1 }, { 2, 4, "K", 0, true } };
local u40 = { { 0, 1, "C", 0 }, { 1, 1, "S", -1 }, { 2, 4, "K", 0, true } };

local function tonicOf(p41) -- Line: 180
    -- upvalues: Pitch (copy)
    local Key = p41.Key;
    local v42 = string.sub(Key, -1) == "m";

    if v42 then
        Key = string.sub(Key, 1, -2);
    end;

    return Pitch.Pc(Key), v42, Key;
end;

local function formBars(p43) -- Line: 187
    -- upvalues: HarmonicTimeline (copy)
    local v44 = {};
    local v45 = {};
    local v46 = {};

    for _, v in p43.Form do
        local v47 = HarmonicTimeline.ParseChart(p43.Sections[v], p43.Meter);
        local v48 = #v44 + 1;
        local v49 = v;
        local v50 = {};
        local v51 = 0;

        for _, v2 in v47 do
            table.insert(v50, v2);
            v51 = v51 + v2[2];

            if p43.Meter - 1e-6 <= v51 then
                table.insert(v44, v50);
                v45[v50] = {
                    Letter = v49,
                    Bar = #v44 - v48 + 1
                };
                v50 = {};
                v51 = 0;
            end;
        end;

        table.insert(v46, {
            Letter = v49,
            Start = v48,
            Bars = #v44 - v48 + 1
        });
    end;

    return v44, v46, v45;
end;

local function lanesFor(p52, p53, p54) -- Line: 211
    local Lanes = p52.Lanes;

    if not Lanes then
        return nil;
    end;

    local v55 = -1;
    local v56 = nil;

    for _, v in Lanes do
        local v57;

        if (v.Chord == nil or v.Chord == p54) and (v.Section == nil or p53 ~= nil and p53.Letter == v.Section) then
            if v.Bar == nil then
                v57 = true;
            elseif p53 == nil then
                v57 = false;
            else
                v57 = p53.Bar == v.Bar;
            end;
        else
            v57 = false;
        end;

        if v57 then
            local v58 = (v.Bar and 2 or 0) + (v.Section and 1 or 0);

            if v55 < v58 then
                v56 = v.Lanes;
                v55 = v58;
            end;
        end;
    end;

    return v56;
end;

function u1.SectionAt(p59, p60) -- Line: 378
    for _, v in p59.Sections do
        if v.StartBeat <= p60 and p60 < v.EndBeat then
            return v;
        end;
    end;

    return nil;
end;

local function realiseCell(p61, p62, p63, p64, p65, p66) -- Line: 388
    -- upvalues: nearestDir (copy), pcsInRange (copy), Chords (copy), guidePcs (copy), scalePcs (copy)
    local tl = p61.tl;
    local v67 = {};

    for i, v in p62 do
        local v68 = p63 + v[1];
        local v69 = tl:At(v68 + 0.01);
        local Chord = v69.Chord;
        local v70 = v[3];
        local v71 = v[4];
        local prev = p61.prev;
        local v72 = p61.lo + p64;
        local v73 = p61.hi + p64;
        local v74, v75;

        if v70 == "C" then
            prev = nearestDir(pcsInRange(Chords.FourTones(Chord, true), v72, v73), p61.prev, v71);
            v74 = i;
            v75 = v;
        elseif v70 == "T" then
            prev = nearestDir(pcsInRange(guidePcs(Chord), v72, v73), p61.prev, v71);
            v74 = i;
            v75 = v;
        elseif v70 == "S" then
            prev = nearestDir(pcsInRange(scalePcs(v69), v72, v73), p61.prev, v71 == 0 and 1 or v71);
            v74 = i;
            v75 = v;
        elseif v70 == "R" then
            prev = p61.prev;
            v74 = i;
            v75 = v;
        elseif v70 == "H" then
            local v76 = pcsInRange(Chords.FourTones(Chord, true), v72, v73);
            prev = v76[#v76] or p61.prev;
            v74 = i;
            v75 = v;
        elseif v70 == "K" then
            local v77 = p66 or Chord;
            local v78 = pcsInRange({ v77.Root, (v77.Root + v77.Quality.Guide[1]) % 12, (v77.Root + 7) % 12 }, v72, v73);
            local prev2 = p61.prev;
            v74 = i;
            v75 = v;
            local v79 = (1 / 0);
            local v80 = nil;

            for _, v2 in v78 do
                local v81 = v2 - prev2;

                if math.abs(v81) < v79 then
                    v79 = math.abs(v81);
                    v80 = v2;
                end;
            end;

            prev = v80 or prev2;
        elseif v70 == "A" then
            v74 = i;
            v75 = v;
            prev = nil;
        else
            v74 = i;
            v75 = v;
        end;

        if prev then
            local math_min_ret = math.min(v73, prev);
            prev = math.max(v72, math_min_ret);
            p61.prev = prev;
        end;

        v67[v74] = {
            b = v68,
            d = v75[2],
            p = prev,
            acc = v75[5]
        };
    end;

    for i, v in v67 do
        if v.p == nil then
            local v82 = v67[i + 1];
            local v83;

            if v82 and v82.p then
                v83 = v82.p;
            else
                v83 = p61.prev;
            end;

            v.p = v83 + (p61.rng:NextNumber() < 0.7 and -1 or 1);
        end;

        local v84 = {
            acc = v.acc
        };
        local v85 = {
            b = v.b,
            d = v.d,
            p = v.p,
            v = v.acc and 0.9 or 0.72
        };

        if v84 then
            for i2, v2 in v84 do
                v85[i2] = v2;
            end;
        end;

        table.insert(p65, v85);
    end;
end;

local function close4(p86, p87, p88) -- Line: 483
    -- upvalues: Chords (copy)
    local v89 = p87 % 12;
    local v90 = Chords.FourTones(p86, v89 ~= p86.Root);

    if not table.find(v90, v89) then
        if p88 <= 0.75 then
            return {
                p87,
                p87 - 3,
                p87 - 6,
                p87 - 9
            };
        end;

        v90 = {};

        for _, v in v90 do
            local v91 = (v89 - v) % 12;

            if v91 ~= 1 and v91 ~= 2 then
                table.insert(v90, v);
            end;
        end;
    end;

    local v92 = {
        [v89] = true
    };
    local v93 = { p87 };

    for i = 2, 4 do
        local v94 = p87 - 1;

        while p87 - v94 <= 12 do
            local v95 = v94 % 12;

            if table.find(v90, v95) and not v92[v95] then
                break;
            end;

            v94 = v94 - 1;
        end;

        if p87 - v94 > 12 then
            p87 = p87 - 3;
        else
            p87 = v94;
        end;

        v92[p87 % 12] = true;
        v93[i] = p87;
    end;

    return v93;
end;

local function padVoicing(p96, p97, p98) -- Line: 521
    -- upvalues: Chords (copy), pcsInRange (copy), close4 (copy)
    local v99 = p98 or p97;
    local v100 = (1 / 0);
    local v101 = nil;

    for _, v in pcsInRange(Chords.FourTones(p96, true), p97 - 4, p97 + 4) do
        local v102 = v - v99;

        if math.abs(v102) < v100 then
            v100 = math.abs(v102);
            v101 = v;
        end;
    end;

    local v103 = v101 or v99;

    return close4(p96, v103, 4), v103;
end;

local u104 = { "ALTO_LEAD", "ALTO_2", "ALTO_3", "TENOR_1", "TENOR_2", "BARI_1", "BARI_2" };
local u105 = { "TRUMPET_1", "TRUMPET_2", "TRUMPET_3", "TRUMPET_4" };
local u106 = { "TROMBONE_1", "TROMBONE_2", "TROMBONE_3", "TROMBONE_4" };

local function brassHit(p107, p108, p109, p110, p111, p112, p113, p114) -- Line: 604
    -- upvalues: Chords (copy), pcsInRange (copy), close4 (copy), u105 (copy), Pitch (copy), u106 (copy)
    local v115 = p107.Timeline:At(p109 + (p114 and 0.6 or 0.01));
    local v116 = (1 / 0);
    local v117 = nil;

    for _, v in pcsInRange(Chords.FourTones(v115.Chord, true), p112 - 3, p112 + 3) do
        local v118 = v - p112;

        if math.abs(v118) < v116 then
            v116 = math.abs(v118);
            v117 = v;
        end;
    end;

    local v119 = close4(v115.Chord, v117 or p112, 4);

    for i, v in u105 do
        if not (p113 and p113[v]) then
            local Events = p108[v].Events;
            local v120 = {
                acc = true
            };
            local v121 = {
                b = p109,
                d = p110,
                p = v119[i],
                v = p111
            };

            if v120 then
                for i2, v2 in v120 do
                    v121[i2] = v2;
                end;
            end;

            table.insert(Events, v121);
        end;
    end;

    local v122 = {
        v119[2] - 12,
        v119[3] - 12,
        v119[4] - 12,
        Pitch.Nearest(v115.Chord.Root, 41)
    };

    for i, v in u106 do
        if not (p113 and p113[v]) then
            local Events = p108[v].Events;
            local v123 = {
                acc = true
            };
            local v124 = {
                b = p109,
                d = p110,
                p = v122[i],
                v = p111 * 0.9
            };

            if v123 then
                for i2, v2 in v123 do
                    v124[i2] = v2;
                end;
            end;

            table.insert(Events, v124);
        end;
    end;
end;

local u125 = {
    Swing = { { { 0, 0.4 }, { 1.5, 1.2 } }, { { 1.5, 0.4 }, { 3.5, 1.5 } }, { { 1, 0.45 }, { 2.5, 0.45 } }, { { 0, 1.5 } }, { { 2.5, 1.2 } }, { { 0.5, 0.4 }, { 2, 0.4 }, { 3.5, 0.9 } } },
    Ballad = { { { 0, 3.5 } }, { { 0, 1.8 }, { 2, 1.8 } }, { { 0, 2.5 }, { 3.5, 0.9 } } },
    Latin = { { { 0, 0.4 }, { 1.5, 0.4 }, { 2.5, 0.4 }, { 3.5, 0.4 } }, { { 0.5, 0.4 }, { 1.5, 0.4 }, { 3, 0.4 }, { 3.5, 0.4 } } },
    Funk = { { { 0.75, 0.2 }, { 1.5, 0.2 }, { 2.75, 0.2 }, { 3.5, 0.4 } }, { { 0, 0.2 }, { 1.75, 0.2 }, { 2.5, 0.4 } } },
    Waltz = { { { 0, 0.9 }, { 1.5, 0.4 } }, { { 1, 0.9 } }, { { 0, 2.5 } } },
    TwoBeat = { { { 1, 0.4 }, { 3, 0.4 } }, { { 0, 0.4 }, { 1, 0.4 }, { 2, 0.4 }, { 3, 0.4 } } }
};
local Swing = u125.Swing;
local Ballad = u125.Ballad;
local Funk = u125.Funk;
u125.Shuffle = u125.Swing;
u125.Bebop = Swing;
u125.Smooth = Ballad;
u125.Fusion = Funk;
u125.Five = { { { 0.75, 0.2 }, { 1.5, 0.2 }, { 3.75, 0.2 }, { 4.5, 0.4 } }, { { 0, 0.2 }, { 1.75, 0.2 }, { 3, 0.2 }, { 4.25, 0.4 } }, { { 0.5, 0.2 }, { 2, 0.4 }, { 3.5, 0.2 }, { 4.5, 0.3 } } };
local u126 = {
    Congas = {
        Latin = { { 0, "CongaHigh", 0.35 }, { 1, "CongaSlap", 0.8 }, { 2, "CongaHigh", 0.35 }, { 3, "CongaHigh", 0.8 }, { 3.5, "CongaLow", 0.85 } },
        Default = { { 0, "CongaLow", 0.6 }, { 1, "CongaSlap", 0.7 }, { 2.5, "CongaHigh", 0.6 }, { 3, "CongaHigh", 0.7 } }
    },
    Bongos = {
        Default = { { 0, "BongoHigh", 0.8 }, { 0.5, "BongoHigh", 0.35 }, { 1, "BongoLow", 0.5 }, { 1.5, "BongoHigh", 0.35 }, { 2, "BongoHigh", 0.7 }, { 2.5, "BongoHigh", 0.35 }, { 3, "BongoLow", 0.6 }, { 3.5, "BongoLow", 0.7 } }
    },
    Tambourine = {
        Shuffle = { { 1, "Tambourine", 0.75 }, { 3, "Tambourine", 0.75 } },
        Default = { { 0, "Tambourine", 0.35 }, { 0.5, "Tambourine", 0.28 }, { 1, "Tambourine", 0.8 }, { 1.5, "Tambourine", 0.28 }, { 2, "Tambourine", 0.35 }, { 2.5, "Tambourine", 0.28 }, { 3, "Tambourine", 0.8 }, { 3.5, "Tambourine", 0.3 } }
    },
    Shaker = {
        Default = { { 0, "Shaker", 0.6 }, { 0.25, "Shaker", 0.3 }, { 0.5, "Shaker", 0.45 }, { 0.75, "Shaker", 0.3 }, { 1, "Shaker", 0.6 }, { 1.25, "Shaker", 0.3 }, { 1.5, "Shaker", 0.45 }, { 1.75, "Shaker", 0.3 }, { 2, "Shaker", 0.6 }, { 2.25, "Shaker", 0.3 }, { 2.5, "Shaker", 0.45 }, { 2.75, "Shaker", 0.3 }, { 3, "Shaker", 0.6 }, { 3.25, "Shaker", 0.3 }, { 3.5, "Shaker", 0.45 }, { 3.75, "Shaker", 0.3 } }
    },
    Cowbell = {
        Default = { { 0, "Cowbell", 0.75 }, { 1, "Cowbell", 0.5 }, { 2, "Cowbell", 0.7 }, { 3, "Cowbell", 0.5 } }
    },
    Claves = {
        Default = { { 0, "Claves", 0.7 }, { 1.5, "Claves", 0.7 }, { 3, "Claves", 0.7 } },
        Alt = { { 1, "Claves", 0.7 }, { 2, "Claves", 0.7 } }
    },
    Cabasa = {
        Default = { { 0, "Cabasa", 0.5 }, { 0.5, "Cabasa", 0.35 }, { 1, "Cabasa", 0.6 }, { 1.5, "Cabasa", 0.35 }, { 2, "Cabasa", 0.5 }, { 2.5, "Cabasa", 0.35 }, { 3, "Cabasa", 0.6 }, { 3.5, "Cabasa", 0.35 } }
    },
    Maracas = {
        Default = { { 0, "Maracas", 0.5 }, { 0.5, "Maracas", 0.35 }, { 1, "Maracas", 0.6 }, { 1.5, "Maracas", 0.35 }, { 2, "Maracas", 0.5 }, { 2.5, "Maracas", 0.35 }, { 3, "Maracas", 0.6 }, { 3.5, "Maracas", 0.35 } }
    },
    Triangle = {
        Default = { { 0, "Triangle", 0.5 } }
    },
    Woodblock = {
        Default = { { 1, "Woodblock", 0.6 }, { 3, "Woodblock", 0.6 } }
    }
};

local function writtenSolo(p127, p128, p129, p130, p131, p132) -- Line: 1027
    -- upvalues: u3 (copy), pcsInRange (copy), guidePcs (copy), Chords (copy), nearestDir (copy), scalePcs (copy)
    local Timeline = p127.Timeline;
    local v133 = p128.ImprovCenter + 5;
    local math_max_ret = math.max(p128.Range[1], v133 - 9);
    local math_min_ret = math.min(p128.Range[2], v133 + 12);
    local v134 = p129 + (p131:NextNumber() < 0.5 and 0.5 or 0);
    local v135 = p130 - p129;
    local Density = p127.Song.Character.Density;
    local v136 = v133;
    local v137 = {};

    while v134 < p130 - 1 do
        local math_min_ret2 = math.min(1, p132 + (v134 - p129) / v135 * 0.6);
        local math_max_ret2 = math.max(0, math_min_ret2);
        local v138 = { 2, 3, 4, 4, 6, 7 };
        local v139 = v138[p131:NextInteger(1, #v138)];
        local math_min_ret3 = math.min(p130 - 0.5, v134 + v139);
        local v140;

        if v133 + 4 < v136 then
            v140 = -1;
        elseif v136 < v133 - 3 then
            v140 = 1;
        elseif p131:NextNumber() < 0.5 then
            v140 = 1;
        else
            v140 = -1;
        end;

        while v134 < math_min_ret3 - 1e-6 do
            local v141 = Timeline:At(v134 + 0.01);
            local v142 = v134 % 1 < 0.01;
            local v143 = p131:NextNumber();
            local v144 = v143 < 0.12 + math_max_ret2 * 0.12 and Density > 0.5 and 0.3333333333333333 or (v143 < 0.62 + Density * 0.2 and 0.5 or (v143 < 0.9 and 1 or 1.5));
            local v145 = u3[p127.Song.Feel] and v144 < 0.5 and 0.5 or v144;
            local EndBeat = v141.EndBeat;
            local v146;

            if EndBeat - v134 <= v145 + 0.01 and EndBeat < p130 and p131:NextNumber() < 0.6 then
                local v147 = (1 / 0);
                local v148 = nil;

                for _, v in pcsInRange(guidePcs(Timeline:At(EndBeat + 0.01).Chord), math_max_ret, math_min_ret) do
                    local v149 = v - v136;

                    if math.abs(v149) < v147 then
                        v147 = math.abs(v149);
                        v148 = v;
                    end;
                end;

                v146 = (v148 or v136) + (p131:NextNumber() < 0.6 and -1 or 1);
            elseif v142 then
                local v150;

                if p131:NextNumber() < 0.5 then
                    v150 = guidePcs(v141.Chord);
                else
                    v150 = Chords.PitchClasses(v141.Chord);
                end;

                v146 = nearestDir(pcsInRange(v150, math_max_ret, math_min_ret), v136, v140);
            elseif p131:NextNumber() < 0.3 then
                v146 = nearestDir(pcsInRange(Chords.PitchClasses(v141.Chord), math_max_ret, math_min_ret), v136, v140);
            else
                v146 = nearestDir(pcsInRange(scalePcs(v141), math_max_ret, math_min_ret), v136, v140);
            end;

            if math_min_ret - 1 <= v146 then
                v140 = -1;
            elseif v146 <= math_max_ret + 1 then
                v140 = 1;
            elseif p131:NextNumber() < 0.15 then
                v140 = -v140;
            end;

            local math_min_ret4 = math.min(math_min_ret, v146);
            v136 = math.max(math_max_ret, math_min_ret4);
            local v151 = v134 + v145 >= math_min_ret3 - 1e-6;
            local v152;

            if v151 then
                local v153 = { 1, 1.5, 2 };
                local v154 = v153[p131:NextInteger(1, #v153)];
                v152 = math.max(v145, v154);
            else
                v152 = v145;
            end;

            local v155 = {
                solo = true
            };

            if v142 then
                v142 = p131:NextNumber() < 0.3;
            end;

            v155.acc = v142;
            local v156 = {
                b = v134,
                d = v152 * 0.95,
                p = v136,
                v = 0.68 + math_max_ret2 * 0.25
            };

            if v155 then
                for i, v in v155 do
                    v156[i] = v;
                end;
            end;

            table.insert(v137, v156);

            if v151 then
                v145 = v152;
            end;

            v134 = v134 + v145;
        end;

        local v157 = math_max_ret2 > 0.7 and { 0.5, 0.5, 1 } or { 0.5, 1, 1.5, 2 };
        local v158 = (v134 + v157[p131:NextInteger(1, #v157)]) * 2 + 0.5;
        v134 = math.floor(v158) / 2;
    end;

    for i = #v137, 1, -1 do
        local v159 = v137[i];
        local v160;

        if v159.b >= p130 - 0.1 then
            table.remove(v137, i);
            v160 = i;
        elseif p130 < v159.b + v159.d then
            v159.d = p130 - v159.b - 0.05;
            v160 = i;
        else
            v160 = i;
        end;
    end;

    return v137;
end;

local function swingRatio(p161) -- Line: 1139
    -- upvalues: u2 (copy)
    if type(p161.Swing) == "number" then
        return p161.Swing;
    end;

    if p161.Feel == "Shuffle" then
        return 0.6666666666666666;
    end;

    if not u2[p161.Feel] then
        return 0.5;
    end;

    local math_min_ret = math.min(0.67, 0.69 - (p161.BPM - 100) * 0.0011);

    return math.max(0.57, math_min_ret);
end;

local function swingTime(p162, p163) -- Line: 1151
    local v164 = p162 - math.floor(p162) - 0.5;

    if math.abs(v164) < 1e-6 then
        return math.floor(p162) + p163;
    end;

    return p162;
end;

u1.DuetFormats = {
    {
        Id = "TradeFours",
        Name = "Trade fours",
        Short = "trading fours",
        Blurb = "Four bars each, back and forth across the solo chorus."
    },
    {
        Id = "TradeTwos",
        Name = "Trade twos",
        Short = "trading twos",
        Blurb = "Two bars each: a quick-fire conversation."
    },
    {
        Id = "Together",
        Name = "Together",
        Short = "playing together",
        Blurb = "You both solo over the whole chorus at the same time."
    },
    {
        Id = "CallResponse",
        Name = "Call and response",
        Short = "in call and response",
        Blurb = "One of you plays a two-bar call and the other answers it. Halfway through, you swap who calls."
    },
    {
        Id = "AltPhrases",
        Name = "Alternating phrases",
        Short = "alternating phrases",
        Blurb = "Take turns phrase by phrase along the song\'s form (A, A, B, A). The next player gets a one-beat pickup into their phrase."
    },
    {
        Id = "MelodyComp",
        Name = "Melody and accompaniment",
        Short = "as melody and accompaniment",
        Blurb = "One of you plays the melody while the other comps on chord tones, then you swap at the section boundary. Both of you need a pitched instrument.",
        NeedsPitched = true
    },
    {
        Id = "Battle",
        Name = "Jazz Battle (free)",
        Short = "as a friendly Jazz Battle",
        Blurb = "Trade fours as a friendly contest while the crowd cheers for a favourite. Always free; scores are never affected."
    }
};
u1.DuetFormatById = {};

local function drumTime(p165, p166, p167, p168, p169, p170, p171, p172, p173) -- Line: 802
    local Meter = p165.Meter;
    local Events = p166.Events;
    local v174 = p167 == "Brushes";
    local v175 = 0;

    if p173 then
        table.insert(Events, {
            d = 1,
            h = "Crash",
            v = 0.75,
            b = p168
        });
        table.insert(Events, {
            d = 0.5,
            h = "Kick",
            v = 0.7,
            b = p168
        });
    end;

    while p168 < p169 - 1e-6 do
        if v174 then
            table.insert(Events, {
                d = 1.8,
                h = "BrushSweep",
                v = 0.5,
                b = p168
            });

            if Meter >= 4 then
                table.insert(Events, {
                    d = 1.8,
                    h = "BrushSweep",
                    v = 0.45,
                    b = p168 + 2
                });
            end;

            for i = 1, Meter - 1, 2 do
                table.insert(Events, {
                    d = 0.5,
                    h = "BrushTap",
                    v = 0.55,
                    b = p168 + i
                });
                table.insert(Events, {
                    d = 0.3,
                    h = "HatPedal",
                    v = 0.35,
                    b = p168 + i
                });
                local _ = i;
            end;

            if p172 > 0.6 then
                table.insert(Events, {
                    d = 0.5,
                    h = "Ride",
                    v = 0.25,
                    b = p168
                });
            end;
        elseif p171 == "Latin" then
            for i = 0, Meter - 1 do
                table.insert(Events, {
                    d = 0.5,
                    h = "RideBell",
                    b = p168 + i,
                    v = i % 2 == 0 and 0.6 or 0.45
                });
                table.insert(Events, {
                    d = 0.25,
                    h = "HatClosed",
                    v = 0.3,
                    b = p168 + i + 0.5
                });
                local _ = i;
            end;

            table.insert(Events, {
                d = 0.5,
                h = "Kick",
                v = 0.55,
                b = p168 + 1.5
            });
            table.insert(Events, {
                d = 0.5,
                h = "Kick",
                v = 0.6,
                b = p168 + 3
            });

            for _, v in v175 % 2 == 0 and { 1, 2 } or { 0, 1.5, 3 } do
                table.insert(Events, {
                    d = 0.3,
                    h = "CrossStick",
                    v = 0.6,
                    b = p168 + v
                });
            end;
        elseif Meter == 5 then
            local v176 = (p171 == "Funk" or p171 == "Fusion") and 0.25 or 0.5;
            local v177 = p171 == "Fusion" and "Ride" or "HatClosed";

            for i = 0, Meter - v176, v176 do
                table.insert(Events, {
                    b = p168 + i,
                    d = v176,
                    h = v177,
                    v = i % 1 == 0 and ((i == 0 or i == 3) and 0.55 or 0.48) or 0.3
                });
                local _ = i;
            end;

            for _, v in { 0, 0.75, 3 } do
                table.insert(Events, {
                    d = 0.5,
                    h = "Kick",
                    v = 0.8,
                    b = p168 + v
                });
            end;

            if v175 % 2 == 1 then
                table.insert(Events, {
                    d = 0.5,
                    h = "Kick",
                    v = 0.65,
                    b = p168 + 2.5
                });
            end;

            local v178 = {
                acc = true
            };
            local v179 = {
                d = 0.5,
                h = "Snare",
                v = 0.82,
                b = p168 + 1
            };

            if v178 then
                for i, v in v178 do
                    v179[i] = v;
                end;
            end;

            table.insert(Events, v179);
            local v180 = {
                acc = true
            };
            local v181 = {
                d = 0.5,
                h = "Snare",
                v = 0.82,
                b = p168 + 4
            };

            if v180 then
                for i, v in v180 do
                    v181[i] = v;
                end;
            end;

            table.insert(Events, v181);
            table.insert(Events, {
                d = 0.25,
                h = "SnareGhost",
                v = 0.4,
                b = p168 + 1.75
            });
            table.insert(Events, {
                d = 0.25,
                h = "SnareGhost",
                v = 0.35,
                b = p168 + 3.5
            });

            if v175 % 2 == 1 then
                table.insert(Events, {
                    d = 0.5,
                    h = "HatOpen",
                    v = 0.45,
                    b = p168 + 4.5
                });
            end;
        elseif p171 == "Funk" or (p171 == "Fusion" or p171 == "Smooth") then
            local v182 = p171 == "Funk" and 0.25 or 0.5;
            local v183 = p171 == "Fusion" and "Ride" or "HatClosed";

            for i = 0, Meter - v182, v182 do
                table.insert(Events, {
                    b = p168 + i,
                    d = v182,
                    h = v183,
                    v = i % 1 == 0 and 0.5 or 0.3
                });
                local _ = i;
            end;

            for _, v in p171 == "Funk" and { 0, 0.75, 2.5 } or (p171 == "Fusion" and { 0, 1.75, 2.5 } or { 0, 2.5 }) do
                table.insert(Events, {
                    d = 0.5,
                    h = "Kick",
                    v = 0.8,
                    b = p168 + v
                });
            end;

            local v184 = p171 == "Smooth" and "CrossStick" or "Snare";
            local v185 = {
                acc = true
            };
            local v186 = {
                d = 0.5,
                v = 0.82,
                b = p168 + 1,
                h = v184
            };

            if v185 then
                for i, v in v185 do
                    v186[i] = v;
                end;
            end;

            table.insert(Events, v186);
            local v187 = {
                acc = true
            };
            local v188 = {
                d = 0.5,
                v = 0.82,
                b = p168 + 3,
                h = v184
            };

            if v187 then
                for i, v in v187 do
                    v188[i] = v;
                end;
            end;

            table.insert(Events, v188);

            if p171 == "Funk" then
                table.insert(Events, {
                    d = 0.25,
                    h = "SnareGhost",
                    v = 0.4,
                    b = p168 + 1.75
                });
                table.insert(Events, {
                    d = 0.25,
                    h = "SnareGhost",
                    v = 0.35,
                    b = p168 + 3.5
                });

                if v175 % 2 == 1 then
                    table.insert(Events, {
                        d = 0.5,
                        h = "HatOpen",
                        v = 0.45,
                        b = p168 + 3.5
                    });
                end;
            end;
        elseif p171 == "TwoBeat" then
            table.insert(Events, {
                d = 0.5,
                h = "Kick",
                v = 0.7,
                b = p168
            });
            table.insert(Events, {
                d = 0.5,
                h = "Kick",
                v = 0.65,
                b = p168 + 2
            });

            for i = 0, Meter - 0.5, 0.5 do
                local v189 = (i == 1 or i == 3) and true or i == 3.5;
                table.insert(Events, {
                    d = 0.4,
                    b = p168 + i,
                    h = v189 and "Snare" or "SnareGhost",
                    v = v189 and 0.7 or 0.4
                });
                local _ = i;
            end;

            table.insert(Events, {
                d = 0.3,
                h = "HatPedal",
                v = 0.4,
                b = p168 + 1
            });
            table.insert(Events, {
                d = 0.3,
                h = "HatPedal",
                v = 0.4,
                b = p168 + 3
            });
        elseif p171 == "Shuffle" then
            for i = 0, Meter - 1 do
                table.insert(Events, {
                    d = 0.6,
                    h = "Ride",
                    b = p168 + i,
                    v = i % 2 == 0 and 0.55 or 0.48
                });
                table.insert(Events, {
                    d = 0.3,
                    h = "Ride",
                    v = 0.38,
                    b = p168 + i + 0.667
                });
                local _ = i;
            end;

            table.insert(Events, {
                d = 0.5,
                h = "Kick",
                v = 0.6,
                b = p168
            });
            table.insert(Events, {
                d = 0.5,
                h = "Kick",
                v = 0.55,
                b = p168 + 2
            });
            local v190 = {
                acc = true
            };
            local v191 = {
                d = 0.5,
                h = "Snare",
                v = 0.62,
                b = p168 + 1
            };

            if v190 then
                for i, v in v190 do
                    v191[i] = v;
                end;
            end;

            table.insert(Events, v191);
            local v192 = {
                acc = true
            };
            local v193 = {
                d = 0.5,
                h = "Snare",
                v = 0.62,
                b = p168 + 3
            };

            if v192 then
                for i, v in v192 do
                    v193[i] = v;
                end;
            end;

            table.insert(Events, v193);
        else
            for _, v in Meter == 3 and { 0, 1, 1.5, 2 } or { 0, 1, 1.5, 2, 3, 3.5 } do
                table.insert(Events, {
                    d = 0.9,
                    h = "Ride",
                    b = p168 + v,
                    v = v % 1 > 0 and 0.36 or (v % 2 == 0 and 0.55 or 0.5)
                });
            end;

            for i = 1, Meter - 1, 2 do
                table.insert(Events, {
                    d = 0.3,
                    h = "HatPedal",
                    v = 0.5,
                    b = p168 + i
                });
                local _ = i;
            end;

            if Meter == 3 then
                table.insert(Events, {
                    d = 0.3,
                    h = "HatPedal",
                    v = 0.4,
                    b = p168 + 2
                });
            end;

            for i = 0, Meter - 1 do
                table.insert(Events, {
                    d = 0.3,
                    h = "Kick",
                    v = 0.16,
                    b = p168 + i
                });
                local _ = i;
            end;

            local v194 = p172 * 3 + p170:NextNumber() * 1.5;

            for i = 1, math.floor(v194) do
                local v195 = {
                    d = 0.3,
                    h = "SnareGhost",
                    b = p168 + p170:NextInteger(0, Meter * 2 - 1) / 2,
                    v = 0.3 + p172 * 0.35
                };
                table.insert(Events, v195);
                local _ = i;
            end;

            if p172 > 0.7 and p170:NextNumber() < 0.35 then
                local v196 = { 1.5, 2.5, 3.5 };
                local v197 = {
                    d = 0.4,
                    h = "Kick",
                    v = 0.65,
                    b = p168 + v196[p170:NextInteger(1, #v196)]
                };
                table.insert(Events, v197);
            end;
        end;

        if (v175 % 8 == 7 and true or p168 + Meter >= p169 - 1e-6) and (not v174 and p171 ~= "Latin") then
            local v198 = p168 + Meter - (p172 > 0.6 and 2 or 1);

            for i = #Events, 1, -1 do
                local v199 = Events[i];
                local v200;

                if v199.b >= v198 - 1e-6 and (v199.b < p168 + Meter - 1e-6 and (v199.h ~= "Kick" and v199.h ~= "HatPedal")) then
                    table.remove(Events, i);
                    v200 = i;
                else
                    v200 = i;
                end;
            end;

            local v201 = (p171 == "Funk" or p171 == "Fusion") and 0.25 or (p171 == "Bebop" and 0.3333333333333333 or 0.5);
            local v202 = v198;
            local v203 = { "Snare", "Snare", "TomHigh", "TomMid", "TomFloor" };
            local v204 = 0;

            while v198 < p168 + Meter - 1e-6 do
                local v205 = math.floor(v204 * #v203 / ((p168 + Meter - v202) / v201)) + 1;
                local v206 = {
                    b = v198,
                    d = v201,
                    h = v203[math.min(#v203, v205)],
                    v = 0.55 + 0.3 * (v204 / ((p168 + Meter - v202) / v201))
                };
                table.insert(Events, v206);
                v198 = v198 + v201;
                v204 = v204 + 1;
            end;
        end;

        p168 = p168 + Meter;
        v175 = v175 + 1;
    end;
end;

local function percussion(p207, p208, p209, p210, p211, p212, p213) -- Line: 993
    -- upvalues: u126 (copy)
    local v214 = u126[p209];

    if not v214 then
        return;
    end;

    local Meter = p207.Meter;
    local v215 = 0;

    for i = p210, p211 - 1e-6, Meter do
        local v216 = v214[p212];

        if not v216 then
            if v214.Alt and v215 % 2 == 1 then
                v216 = v214.Alt;
            else
                v216 = v214.Default;
            end;
        end;

        local v217;

        if Meter == 5 then
            v217 = i;

            for _, v in v216 do
                if v[1] < 3 then
                    table.insert(p208.Events, {
                        d = 0.4,
                        b = v217 + v[1],
                        h = v[2],
                        v = v[3] * p213
                    });
                end;

                if v[1] >= 2 and v[1] < 4 then
                    table.insert(p208.Events, {
                        d = 0.4,
                        b = v217 + v[1] + 1,
                        h = v[2],
                        v = v[3] * p213
                    });
                end;
            end;
        else
            v217 = i;

            for _, v in v216 do
                if v[1] < Meter then
                    table.insert(p208.Events, {
                        d = 0.4,
                        b = v217 + v[1],
                        h = v[2],
                        v = v[3] * p213
                    });
                end;
            end;
        end;

        v215 = v215 + 1;
    end;
end;

local function drumSolo(p218, p219, p220, p221, p222) -- Line: 947
    local Events = p219.Events;
    local v223 = p221 - p220;
    table.insert(Events, {
        d = 1,
        h = "Crash",
        v = 0.8,
        b = p220
    });
    table.insert(Events, {
        d = 0.5,
        h = "Kick",
        v = 0.8,
        b = p220
    });
    local v224 = p220;
    local v225 = { { { 0, "Snare" }, { 0.3333333333333333, "Snare" }, { 0.6666666666666666, "TomHigh" } }, { { 0, "Kick" }, { 0.5, "Snare" } }, { { 0, "TomHigh" }, { 0.3333333333333333, "TomMid" }, { 0.6666666666666666, "TomFloor" } }, { { 0, "Snare" }, { 0.25, "SnareGhost" }, { 0.5, "Snare" }, { 0.75, "TomHigh" } }, { { 0, "Crash" }, { 0, "Kick" } }, { { 0, "TomFloor" }, { 0.5, "Kick" } }, { { 0, "Snare" }, { 0.5, "TomMid" } } };

    while p220 < p221 - 1e-6 do
        local v226 = (p220 - v224) / v223;

        if 0.15 + v226 * 0.5 > p222:NextNumber() or (p220 - v224) % p218.Meter == 0 then
            for _, v in v225[p222:NextInteger(1, #v225)] do
                local v227 = {
                    solo = true
                };
                local v228 = {
                    d = 0.3,
                    b = p220 + v[1],
                    h = v[2],
                    v = 0.5 + 0.4 * v226
                };

                if v227 then
                    for i, v2 in v227 do
                        v228[i] = v2;
                    end;
                end;

                table.insert(Events, v228);
            end;
        else
            local v229 = {
                solo = true
            };
            local v230 = {
                d = 0.3,
                h = "HatPedal",
                v = 0.45,
                b = p220
            };

            if v229 then
                for i, v in v229 do
                    v230[i] = v;
                end;
            end;

            table.insert(Events, v230);
            local v231 = {
                solo = true
            };
            local v232 = {
                d = 0.3,
                h = "SnareGhost",
                v = 0.35,
                b = p220 + 0.5
            };

            if v231 then
                for i, v in v231 do
                    v232[i] = v;
                end;
            end;

            table.insert(Events, v232);
        end;

        p220 = p220 + 1;
    end;
end;

local function freddieGreen(p233, p234, p235, p236) -- Line: 788
    -- upvalues: Pitch (copy)
    local Timeline = p233.Timeline;

    for i = p235, p236 - 1 do
        local Chord = Timeline:At(i + 0.01).Chord;
        local v237 = Pitch.Nearest(Chord.Root, 45);
        local v238 = i;

        for _, v in { v237, v237 + Chord.Quality.Guide[2], v237 + Chord.Quality.Guide[1] + 12 } do
            table.insert(p234.Events, {
                d = 0.38,
                b = v238,
                p = v,
                v = (v238 - p235) % 2 == 1 and 0.5 or 0.42
            });
        end;
    end;
end;

local function comping(p239, p240, p241, p242, p243, p244, p245, p246) -- Line: 752
    -- upvalues: u125 (copy), Chords (copy)
    local Timeline = p239.Timeline;
    local Meter = p239.Meter;
    local v247 = nil;
    local v248;

    if Meter == 5 then
        v248 = u125.Five;
    else
        v248 = u125[p244] or u125.Swing;
    end;

    while p241 < p242 - 1e-6 do
        for _, v in v248[p243:NextInteger(1, #v248)] do
            if v[1] < Meter and (p245 >= 1 or p243:NextNumber() < p245) then
                local v249 = p241 + v[1];

                if v249 < p242 then
                    local v250;

                    if v[1] % 1 > 0.4 then
                        v250 = v[1] >= Meter - 0.6;
                    else
                        v250 = false;
                    end;

                    local v251 = Timeline:At(v249 + (v250 and 0.6 or 0.01));
                    local v252 = Chords.Rootless(v251.Chord, 58, "A");
                    local v253 = Chords.Rootless(v251.Chord, 58, "B");

                    if v247 then
                        if math.abs(v252[1] - v247[1]) + math.abs(v252[4] - v247[4]) > math.abs(v253[1] - v247[1]) + math.abs(v253[4] - v247[4]) then
                            v252 = v253;
                        end;
                    elseif p243:NextNumber() < 0.5 then
                        v252 = v253;
                    end;

                    local math_min_ret = math.min(v[2], p242 - v249);

                    for _, v2 in v252 do
                        local Events = p240.Events;
                        local v254 = {
                            b = v249,
                            d = math_min_ret,
                            p = v2,
                            v = p246 * p243:NextNumber(0.85, 1.05)
                        };
                        table.insert(Events, v254);
                    end;

                    v247 = v252;
                end;
            end;
        end;

        p241 = p241 + Meter;
    end;
end;

local function pads(p255, p256, p257, p258, p259, p260, p261, p262, p263) -- Line: 577
    -- upvalues: Chords (copy), pcsInRange (copy), close4 (copy), Pitch (copy)
    local Timeline = p255.Timeline;
    local v264 = Timeline:IndexAt(p258);
    local v265 = nil;

    while v264 <= #Timeline.Segments do
        local v266 = Timeline.Segments[v264];

        if p259 <= v266.StartBeat then
            break;
        end;

        local math_max_ret = math.max(v266.StartBeat, p258);
        local math_min_ret = math.min(v266.EndBeat, p259);

        if math_min_ret - math_max_ret >= 0.99 then
            local Chord = v266.Chord;
            local v267 = v265 or p260;
            local v268 = (1 / 0);
            local v269 = nil;

            for _, v in pcsInRange(Chords.FourTones(Chord, true), p260 - 4, p260 + 4) do
                local v270 = v - v267;

                if math.abs(v270) < v268 then
                    v268 = math.abs(v270);
                    v269 = v;
                end;
            end;

            v265 = v269 or v267;
            local v271 = close4(Chord, v265, 4);
            local v272 = {};
            local v273 = v271[1];
            local v274 = v271[2];
            local v275 = v271[3];
            local v276;

            if p263 then
                v276 = Pitch.Nearest(v266.Chord.Root, p260 - 19);
            else
                v276 = v271[4];
            end;

            v272[1], v272[2], v272[3], v272[4] = v273, v274, v275, v276;

            for i, v in p257 do
                if not (p262 and p262[v]) then
                    table.insert(p256[v].Events, {
                        b = math_max_ret,
                        d = math_min_ret - math_max_ret - 0.15,
                        p = v272[(i - 1) % 4 + 1] - (i > 4 and 12 or 0),
                        v = p261
                    });
                end;
            end;
        end;

        v264 = v264 + 1;
    end;
end;

local function brassMelody(p277, p278, p279, p280, p281, p282) -- Line: 556
    -- upvalues: close4 (copy), u105 (copy), Pitch (copy), u106 (copy)
    for _, v in p279 do
        local v283 = p277.Timeline:At(v.b + 0.01);
        local v284 = close4(v283.Chord, v.p, v.d);
        local v285 = v;

        for i, v2 in u105 do
            if not (p282 and p282[v2]) then
                local Events = p278[v2].Events;
                local v286 = {
                    acc = v285.acc
                };
                local v287 = {
                    b = v285.b,
                    d = v285.d,
                    p = v284[i],
                    v = (p280 or 1) * v285.v
                };

                if v286 then
                    for i2, v3 in v286 do
                        v287[i2] = v3;
                    end;
                end;

                table.insert(Events, v287);
            end;
        end;

        if p281 then
            local v288 = {
                v284[1] - 12,
                v284[2] - 12,
                v284[3] - 12,
                Pitch.Nearest(v283.Chord.Root, 41)
            };

            for i, v2 in u106 do
                if not (p282 and p282[v2]) then
                    local Events = p278[v2].Events;
                    local v289 = {
                        acc = v285.acc
                    };
                    local v290 = {
                        b = v285.b,
                        d = v285.d,
                        p = v288[i],
                        v = (p280 or 1) * v285.v * 0.92
                    };

                    if v289 then
                        for i2, v3 in v289 do
                            v290[i2] = v3;
                        end;
                    end;

                    table.insert(Events, v290);
                end;
            end;
        end;
    end;
end;

local function planMusical(u291, p292) -- Line: 233
    -- upvalues: formBars (copy), Pitch (copy), lanesFor (copy), Chords (copy), u3 (copy), u4 (copy), HarmonicTimeline (copy), TempoMap (copy)
    local Meter = u291.Meter;
    local v293 = Meter * 60 / u291.BPM;
    local u294, v295, u296 = formBars(u291);
    local u297 = #u294;
    local u298 = {};
    local Key = u291.Key;
    local v299 = string.sub(Key, -1) == "m";

    if v299 then
        Key = string.sub(Key, 1, -2);
    end;

    local v300 = Pitch.Pc(Key);
    local v301 = Pitch.PrefersFlats(u291.Key) or u291.Key == "C";
    local u302 = {
        Song = u291,
        Meter = Meter,
        BPM = u291.BPM,
        Flats = v301,
        FormBars = u297,
        Letters = v295,
        Sections = {},
        Slots = {},
        ChordList = {},
        Tonic = v300,
        Minor = v299
    };
    local u303 = 0;

    local function add(p304, p305, p306, p307, p308) -- Line: 247
        -- upvalues: u303 (ref), u302 (copy), u298 (copy), lanesFor (ref), u291 (copy), u296 (copy)
        local v309 = {
            Kind = p304,
            Name = p305,
            StartBeat = u303,
            Bars = #p306,
            FormStart = p307
        };

        for _, v in p306 do
            local v310 = v;

            for _, v2 in v do
                table.insert(u302.ChordList, { v2[1], u303, v2[2] });
                u298[#u302.ChordList] = lanesFor(u291, u296[v310], v2[1]);
                u303 = u303 + v2[2];
            end;
        end;

        v309.EndBeat = u303;

        if p308 then
            for i, v in p308 do
                v309[i] = v;
            end;
        end;

        table.insert(u302.Sections, v309);

        return v309;
    end;

    local function slice(p311, p312) -- Line: 265
        -- upvalues: u294 (copy), u297 (copy)
        local v313 = {};

        for i = 0, p312 - 1 do
            table.insert(v313, u294[(p311 - 1 + i) % u297 + 1]);
            local _ = i;
        end;

        return v313;
    end;

    local v314 = Chords.Parse(u294[u297][#u294[u297]][1]).Root == v300;
    local v315 = u3[u291.Feel] and 2 or 4;
    local v316;

    if u291.Feel == "Funk" or (u291.Feel == "Fusion" or u291.Feel == "Latin") then
        v316 = {};
        table.insert(v316, u294[0 % u297 + 1]);

        while #v316 < v315 do
            table.insert(v316, v316[1]);
        end;
    elseif v314 then
        v316 = {};

        while #v316 < v315 do
            table.insert(v316, u294[#v316 % 2 + 1]);
        end;
    else
        v316 = slice(u297 - v315 + 1, v315);
    end;

    local v317;

    if u297 >= 24 then
        v317 = u297 // 2;
    else
        v317 = u297;
    end;

    local v318 = u3[u291.Feel] and 3 or 4;
    local v319;

    if p292 then
        v319 = p292.Encore or false;
    else
        v319 = false;
    end;

    u302.Encore = v319;

    if u302.Encore then
        local v320 = {};
        table.insert(v320, u294[0 % u297 + 1]);
        table.insert(v320, u294[1 % u297 + 1]);
        add("Intro", "Intro", v320, 0);
        local v321 = add("Solo", "Encore Solo", slice(1, v317), 1, {
            Slot = 1
        });
        table.insert(u302.Slots, {
            Index = 1,
            Kind = "Solo",
            StartBeat = v321.StartBeat,
            EndBeat = v321.EndBeat,
            Bars = v317,
            Section = v321
        });

        if not u3[u291.Feel] then
            add("Shout", "Shout Chorus", slice(1, (math.min(u297, 16))), 1);
        end;
    end;

    if not u302.Encore then
        add("Intro", "Intro", v316, 0);
        add("Head", "Head", slice(1, u297), 1);
        local v322;

        if u3[u291.Feel] then
            v322 = u297 - u297 // 2;
        else
            v322 = u297;
        end;

        local math_floor_ret = math.floor(((u3[u291.Feel] and 190 or (u291.Feel == "Bebop" and 165 or 175)) / v293 - (v315 + u297 + v322 + v318)) / v317 + 0.5);
        local v323 = u3[u291.Feel] and 1 or 2;
        local math_min_ret = math.min(4, math_floor_ret);
        local math_max_ret = math.max(v323, math_min_ret);

        if v317 ~= u297 and (math_max_ret % 2 == 1 and not u3[u291.Feel]) then
            math_max_ret = math_max_ret + (math_max_ret < 4 and 1 or -1);
        end;

        local v324 = u3[u291.Feel] and 1 or math_max_ret;
        local v325 = p292 and p292.Jam or false;
        u302.Jam = v325;

        if v325 then
            if u3[u291.Feel] then
                v324 = 2;
            else
                local math_max_ret2 = math.max(4, v324 + 2);
                v324 = math.min(6, math_max_ret2);
            end;

            if v317 ~= u297 and v324 % 2 == 1 then
                v324 = v324 - 1;
            end;
        end;

        local v326 = (u4[u291.Feel] or v325 and not u3[u291.Feel]) and v324 >= 2;
        local v327 = 1;

        for i = 1, v324 do
            local v328 = v326 and i == v324 and "Trade" or "Solo";
            local v329 = add("Solo", v328 == "Trade" and "Trading Fours" or "Solo " .. i, slice(v327, v317), v327, {
                Slot = i
            });
            table.insert(u302.Slots, {
                Index = i,
                Kind = v328,
                StartBeat = v329.StartBeat,
                EndBeat = v329.EndBeat,
                Bars = v317,
                Section = v329
            });
            v327 = (v327 - 1 + v317) % u297 + 1;
            local _ = i;
        end;

        if u3[u291.Feel] then
            add("HeadOut", "Head Out", slice(u297 // 2 + 1, u297 - u297 // 2), u297 // 2 + 1);
        elseif u297 >= 24 then
            add("Shout", "Shout Chorus", slice(1, u297 // 2), 1);
            add("HeadOut", "Head Out", slice(u297 // 2 + 1, u297 - u297 // 2), u297 // 2 + 1);
        else
            add("Shout", "Shout Chorus", slice(1, u297), 1);
            add("HeadOut", "Head Out", slice(1, u297), 1);
        end;
    end;

    local v330 = Pitch.Name((v300 + 2) % 12, v301) .. (v299 and "m7b5" or "m7");
    local v331 = Pitch.Name((v300 + 7) % 12, v301) .. (v299 and "7alt" or "7");
    local v332 = Key .. (v299 and "m9" or "69");
    local v333 = Meter == 5 and 3 or Meter / 2;
    local v334 = {
        {
            { v330, v333 },
            { v331, Meter - v333 }
        }
    };
    local v335 = { v334[1] };

    if v318 >= 4 then
        table.insert(v335, v334[1]);
    end;

    table.insert(v335, {
        { v332, Meter }
    });
    table.insert(v335, {
        { v332, Meter }
    });
    add("Ending", "Ending", v335, 0);
    u302.TotalBeats = u303;
    u302.EndBeat = u303;
    local v336 = HarmonicTimeline.new(v301);

    for i, v in u302.ChordList do
        local v337 = Chords.Parse(v[1]);
        local v338;

        if u291.ScaleByKind then
            v338 = u291.ScaleByKind[v337.Quality.Kind] or nil;
        else
            v338 = nil;
        end;

        v336:Add(v[1], v[2], v[3], v338, u298[i]);
    end;

    u302.Timeline = v336;
    u302.SecPerBeat = 60 / u291.BPM;
    u302.Tempo = TempoMap.Build(u291.TempoMap, u302.Sections, u291.TempoBase or u291.BPM);

    return u302;
end;

local function newParts(p339, p340) -- Line: 529
    -- upvalues: Chairs (copy)
    local v341 = {};

    for _, v in Chairs.List do
        v341[v.Id] = {
            Chair = v.Id,
            Instrument = p340[v.Id] or v.Default,
            Events = {}
        };
    end;

    return v341;
end;

local function saxSoli(p342, p343, p344, p345, p346) -- Line: 543
    -- upvalues: close4 (copy), u104 (copy)
    for _, v in p344 do
        local v347 = close4(p342.Timeline:At(v.b + 0.01).Chord, v.p, v.d);
        local v348 = {
            v347[1],
            v347[2],
            v347[3],
            v347[4],
            v347[1] - 12,
            v347[2] - 12,
            v347[3] - 12
        };
        local v349 = v;

        for i, v2 in u104 do
            if not (p346 and p346[v2]) then
                local Events = p343[v2].Events;
                local v350 = {
                    acc = v349.acc
                };
                local v351 = {
                    b = v349.b,
                    d = v349.d,
                    p = v348[i],
                    v = (p345 or 1) * v349.v
                };

                if v350 then
                    for i2, v3 in v350 do
                        v351[i2] = v3;
                    end;
                end;

                table.insert(Events, v351);
            end;
        end;
    end;
end;

local function answersInGaps(p352, p353, p354, p355, p356, p357, p358) -- Line: 623
    -- upvalues: brassHit (copy)
    local v359 = {};

    for _, v in p354 do
        if v.b - p355 >= 1.5 then
            table.insert(v359, { p355, v.b });
        end;

        p355 = math.max(p355, v.b + v.d);
    end;

    if p356 - p355 >= 1.5 then
        table.insert(v359, { p355, p356 });
    end;

    for _, v in v359 do
        local v360 = v[2] - v[1];
        local v361 = math.ceil(v[1] * 2 - 0.01) / 2 + 0.5;

        if v360 >= 2.5 then
            brassHit(p352, p353, v361, 0.45, 0.62, 72, p357);
            brassHit(p352, p353, v361 + 1, 1, 0.8, (p358:NextNumber() < 0.5 and 2 or -2) + 72, p357);
        elseif v361 + 0.75 <= v[2] then
            brassHit(p352, p353, v361, 0.75, 0.72, 72, p357);
        end;
    end;
end;

local function pianoSolo(p362, p363, p364, p365, p366) -- Line: 1103
    -- upvalues: writtenSolo (copy), Pitch (copy)
    for _, v in writtenSolo(p362, {
        ImprovCenter = 67,
        Range = { 60, 86 }
    }, p364, p365, p366, 0.3) do
        table.insert(p363.Events, v);
    end;

    local Timeline = p362.Timeline;

    for i = p364, p365 - 1e-6, p362.Meter do
        local Chord = Timeline:At(i + 0.01).Chord;
        local v367 = Pitch.Nearest(Chord.Root, 48);
        local Events = p363.Events;
        local v368 = {
            solo = true
        };
        local v369 = {
            d = 0.9,
            v = 0.45,
            b = i,
            p = v367 + Chord.Quality.Guide[1]
        };
        local v370;

        if v368 then
            v370 = i;

            for i2, v in v368 do
                v369[i2] = v;
            end;
        else
            v370 = i;
        end;

        table.insert(Events, v369);
        local Events2 = p363.Events;
        local v371 = {
            solo = true
        };
        local v372 = {
            d = 0.9,
            v = 0.45,
            b = v370,
            p = v367 + Chord.Quality.Guide[2]
        };

        if v371 then
            for i2, v in v371 do
                v372[i2] = v;
            end;
        end;

        table.insert(Events2, v372);

        if p362.Meter >= 4 then
            local Chord2 = Timeline:At(v370 + 2.51).Chord;
            local v373 = Pitch.Nearest(Chord2.Root, 48);
            local Events3 = p363.Events;
            local v374 = {
                solo = true
            };
            local v375 = {
                d = 0.6,
                v = 0.4,
                b = v370 + 2.5,
                p = v373 + Chord2.Quality.Guide[1]
            };

            if v374 then
                for i2, v in v374 do
                    v375[i2] = v;
                end;
            end;

            table.insert(Events3, v375);
            local Events4 = p363.Events;
            local v376 = {
                solo = true
            };
            local v377 = {
                d = 0.6,
                v = 0.4,
                b = v370 + 2.5,
                p = v373 + Chord2.Quality.Guide[2]
            };

            if v376 then
                for i2, v in v376 do
                    v377[i2] = v;
                end;
            end;

            table.insert(Events4, v377);
        end;
    end;
end;

local function finalise(p378, p379) -- Line: 1159
    -- upvalues: u2 (copy), Instruments (copy)
    local Song = p378.Song;
    local v380;

    if type(Song.Swing) == "number" then
        v380 = Song.Swing;
    elseif Song.Feel == "Shuffle" then
        v380 = 0.6666666666666666;
    elseif u2[Song.Feel] then
        local math_min_ret = math.min(0.67, 0.69 - (Song.BPM - 100) * 0.0011);
        v380 = math.max(0.57, math_min_ret);
    else
        v380 = 0.5;
    end;

    for _, v in p379 do
        local v381 = Instruments.Get(v.Instrument);
        local Events = v.Events;
        local v382 = v;

        for _, v2 in Events do
            if v2.q == nil then
                v2.q = v2.b;

                if v380 ~= 0.5 then
                    local b = v2.b;
                    local v383 = b - math.floor(b) - 0.5;

                    if math.abs(v383) < 1e-6 then
                        b = math.floor(b) + v380;
                    end;

                    local v384 = v2.b + v2.d;
                    local v385 = v384 - math.floor(v384) - 0.5;

                    if math.abs(v385) < 1e-6 then
                        v384 = math.floor(v384) + v380;
                    end;

                    local math_max_ret = math.max(0.08, v384 - b);
                    v2.b = b;
                    v2.d = math_max_ret;
                end;
            end;

            if v2.p then
                v2.p = Instruments.Fit(v381, v2.p);
            end;

            local math_min_ret = math.min(1, v2.v or 0.7);
            v2.v = math.max(0.05, math_min_ret);
        end;

        local u386 = {};

        for i, v2 in Events do
            u386[v2] = i;
        end;

        table.sort(Events, function(p387, p388) -- Line: 1188
            -- upvalues: u386 (copy)
            if math.abs(p387.b - p388.b) > 1e-6 then
                return p387.b < p388.b;
            end;

            local v389 = p387.p or 0;
            local v390 = p388.p or 0;

            if v389 == v390 then
                return u386[p387] < u386[p388];
            end;

            return v390 < v389;
        end);

        if v381.Mono then
            Events = {};

            for _, v2 in Events do
                local v391 = Events[#Events];

                if not v391 or math.abs(v391.b - v2.b) >= 0.0001 then
                    if v391 and v391.b + v391.d > v2.b - 0.02 then
                        v391.d = math.max(0.06, v2.b - v391.b - 0.03);
                    end;

                    table.insert(Events, v2);
                end;
            end;

            v382.Events = Events;
        end;

        for i, v2 in Events do
            v2.i = i;
        end;
    end;
end;

local function hit(p392, p393, p394, p395, p396, p397) -- Line: 47
    local v398 = {
        b = p393,
        d = p394,
        h = p395,
        v = p396
    };

    if p397 then
        for i, v in p397 do
            v398[i] = v;
        end;
    end;

    table.insert(p392, v398);

    return v398;
end;

local function letterMelody(p399, p400, p401, p402, p403, p404, p405, p406, p407) -- Line: 434
    -- upvalues: u40 (copy), u39 (copy), realiseCell (copy)
    local Meter = p399.Meter;
    local v408 = 2 * Meter;
    local v409 = {};
    local _ = p399.Song.Feel;
    local Riff = p399.Song.Character.Riff;
    local string_sub_ret = string.sub(p401, 1, 1);
    local v410 = p404[string_sub_ret] or p404.A;
    local v411 = p405[string_sub_ret] or p405.B;
    local v412;

    if Meter == 3 then
        v412 = u40;
    else
        v412 = u39;
    end;

    local v413;

    if p402 == 12 then
        v413 = {
            v410,
            false,
            v410,
            false,
            v411,
            false
        };
    elseif p402 == 16 then
        v413 = {
            v410,
            false,
            v410,
            false,
            v411,
            v411,
            v410,
            v412
        };
    elseif string_sub_ret == "B" then
        v413 = {
            v411,
            v410,
            v411,
            v412
        };
    else
        v413 = {};

        if Riff > 0.55 then
            v411 = v410;
        end;

        v413[1], v413[2], v413[3], v413[4] = v410, v411, v410, v412;
    end;

    for i, v in v413 do
        if v then
            local v414 = nil;

            if v == v412 and p407 then
                if p406 then
                    v414 = p407;
                end;
            end;

            realiseCell(p400, v, p403 + (i - 1) * v408, string_sub_ret == "B" and i <= 2 and 2 or (i == 2 and v == v410 and 1 or 0), v409, v414);
        end;
    end;

    local v415 = p403 + p402 * Meter;

    for i = #v409, 1, -1 do
        local v416 = v409[i];
        local v417;

        if v416.b >= v415 - 0.05 then
            table.remove(v409, i);
            v417 = i;
        elseif v415 < v416.b + v416.d then
            v416.d = v415 - v416.b - 0.05;
            v417 = i;
        else
            v417 = i;
        end;
    end;

    return v409;
end;

local function percSolo(p418, p419, p420, p421, p422, p423) -- Line: 1123
    -- upvalues: Instruments (copy)
    local Lanes8 = Instruments.Get(p420).Lanes8;

    if not Lanes8 then
        return;
    end;

    for i = p421, p422 - 1e-6, 0.5 do
        local v424 = (i - p421) / (p422 - p421);
        local v425;

        if i % 1 < 0.01 or 0.35 + v424 * 0.4 > p423:NextNumber() then
            local v426 = Lanes8[p423:NextInteger(1, (math.min(#Lanes8, 5)))];
            local Events = p419.Events;
            local v427 = {
                solo = true
            };
            local v428 = {
                d = 0.4,
                b = i,
                h = v426.Hit,
                v = (v426.Vol or 1) * (0.55 + v424 * 0.35)
            };

            if v427 then
                v425 = i;

                for i2, v in v427 do
                    v428[i2] = v;
                end;
            else
                v425 = i;
            end;

            table.insert(Events, v428);
        else
            v425 = i;
        end;
    end;
end;

local function walkingBass(p429, p430, p431, p432, p433, p434, p435) -- Line: 649
    -- upvalues: Pitch (copy), pcsInRange (copy), Chords (copy), scalePcs (copy), nearestDir (copy)
    local Timeline = p429.Timeline;
    local Meter = p429.Meter;
    local u436 = p431.Range[1] + 2;
    local math_min_ret = math.min(p431.Range[2], 55);

    local function rootNear(p437, p438) -- Line: 654
        -- upvalues: Pitch (ref), u436 (copy), math_min_ret (copy)
        local v439 = Pitch.Nearest(p437, p438);

        while v439 < u436 do
            v439 = v439 + 12;
        end;

        while math_min_ret < v439 do
            v439 = v439 - 12;
        end;

        return v439;
    end;

    local v440 = p432;
    local v441 = 38;

    while p432 < p433 - 1e-6 do
        local v442 = Timeline:At(p432 + 0.01);
        local Chord = v442.Chord;
        local v443 = (p432 - v440) % Meter;

        if p435 == "TwoFeel" then
            if math.abs(p432 - v442.StartBeat) < 0.01 and true or v443 < 0.01 then
                v441 = Pitch.Nearest(Chord.Root, v441);

                while v441 < u436 do
                    v441 = v441 + 12;
                end;

                while math_min_ret < v441 do
                    v441 = v441 - 12;
                end;
            else
                v441 = Pitch.Nearest((Chord.Root + 7) % 12, v441);

                while v441 < u436 do
                    v441 = v441 + 12;
                end;

                while math_min_ret < v441 do
                    v441 = v441 - 12;
                end;
            end;

            table.insert(p430.Events, {
                d = 1.8,
                v = 0.8,
                b = p432,
                p = v441
            });
            p432 = p432 + 2;
        elseif p435 == "Tumbao" then
            Timeline:At(p432 + Meter - 0.5);
            local v444 = Pitch.Nearest((Chord.Root + 7) % 12, v441);

            while v444 < u436 do
                v444 = v444 + 12;
            end;

            while math_min_ret < v444 do
                v444 = v444 - 12;
            end;

            table.insert(p430.Events, {
                d = 1.4,
                v = 0.8,
                b = p432 + 1.5,
                p = v444
            });
            local Root = Timeline:At(p432 + Meter + 0.01).Chord.Root;
            v441 = Pitch.Nearest(Root, v444);

            while v441 < u436 do
                v441 = v441 + 12;
            end;

            while math_min_ret < v441 do
                v441 = v441 - 12;
            end;

            local Events = p430.Events;
            local v445 = {
                acc = true
            };
            local v446 = {
                d = 1,
                v = 0.88,
                b = p432 + 3,
                p = v441
            };

            if v445 then
                for i, v in v445 do
                    v446[i] = v;
                end;
            end;

            table.insert(Events, v446);
            p432 = p432 + Meter;
        elseif p435 == "Funk" or p435 == "Fusion" then
            v441 = Pitch.Nearest(Chord.Root, 40);

            while v441 < u436 do
                v441 = v441 + 12;
            end;

            while math_min_ret < v441 do
                v441 = v441 - 12;
            end;

            for _, v in Meter == 5 and { { 0, 0.5, 0, 0.95 }, { 0.75, 0.25, 12, 0.6 }, { 1.5, 0.25, 10, 0.7 }, { 2, 0.5, 7, 0.8 }, { 2.5, 0.25, 10, 0.6 }, { 3, 0.5, 0, 0.9 }, { 3.75, 0.25, 12, 0.65 }, { 4, 0.5, 10, 0.75 } } or (p435 == "Funk" and { { 0, 0.5, 0, 0.95 }, { 0.75, 0.25, 12, 0.6 }, { 1.5, 0.25, 10, 0.7 }, { 2, 0.5, 0, 0.85 }, { 2.75, 0.25, 7, 0.6 }, { 3, 0.25, 12, 0.7 }, { 3.5, 0.5, 10, 0.75 } } or { { 0, 0.75, 0, 0.9 }, { 1, 0.25, 0, 0.55 }, { 1.5, 0.5, 7, 0.7 }, { 2.5, 0.5, 0, 0.8 }, { 3, 0.5, 10, 0.65 }, { 3.5, 0.5, 12, 0.7 } }) do
                local v447 = v441 + v[3];

                if math_min_ret + 5 < v447 then
                    v447 = v447 - 12;
                end;

                table.insert(p430.Events, {
                    b = p432 + v[1],
                    d = v[2],
                    p = v447,
                    v = v[4]
                });
            end;

            p432 = p432 + Meter;
        elseif p435 == "Smooth" then
            v441 = Pitch.Nearest(Chord.Root, v441);

            while v441 < u436 do
                v441 = v441 + 12;
            end;

            while math_min_ret < v441 do
                v441 = v441 - 12;
            end;

            table.insert(p430.Events, {
                d = 1.4,
                v = 0.85,
                b = p432,
                p = v441
            });
            local Events = p430.Events;
            local v448 = Pitch.Nearest((Chord.Root + 7) % 12, v441);

            while v448 < u436 do
                v448 = v448 + 12;
            end;

            while math_min_ret < v448 do
                v448 = v448 - 12;
            end;

            table.insert(Events, {
                d = 0.9,
                v = 0.7,
                b = p432 + 1.5,
                p = v448
            });
            table.insert(p430.Events, {
                d = 1.2,
                v = 0.8,
                b = p432 + 2.5,
                p = v441
            });
            p432 = p432 + Meter;
        else
            local EndBeat = v442.EndBeat;
            local v449 = math.abs(p432 - v442.StartBeat) < 0.01;
            local v450;

            if v449 or v443 < 0.01 then
                v450 = Pitch.Nearest(Chord.Root, v441);

                while v450 < u436 do
                    v450 = v450 + 12;
                end;

                while math_min_ret < v450 do
                    v450 = v450 - 12;
                end;

                if not v449 and p434:NextNumber() < 0.4 then
                    v450 = Pitch.Nearest((Chord.Root + 7) % 12, v441);

                    while v450 < u436 do
                        v450 = v450 + 12;
                    end;

                    while math_min_ret < v450 do
                        v450 = v450 - 12;
                    end;
                end;
            elseif EndBeat - p432 <= 1.01 then
                local Chord2 = Timeline:At(EndBeat + 0.01).Chord;
                local v451 = Pitch.Nearest(Chord2.Root, v441);

                while v451 < u436 do
                    v451 = v451 + 12;
                end;

                while math_min_ret < v451 do
                    v451 = v451 - 12;
                end;

                local v452 = p434:NextNumber();

                if v452 < 0.45 then
                    v450 = v451 - 1;
                elseif v452 < 0.75 then
                    v450 = v451 + 1;
                else
                    v450 = Pitch.Nearest((Chord2.Root + 7) % 12, v451);

                    while v450 < u436 do
                        v450 = v450 + 12;
                    end;

                    while math_min_ret < v450 do
                        v450 = v450 - 12;
                    end;
                end;
            else
                local v453 = pcsInRange(Chords.PitchClasses(Chord), u436, math_min_ret);
                local v454 = pcsInRange(scalePcs(v442), u436, math_min_ret);
                local v455 = v441 > 46 and -1 or (v441 < 34 and 1 or (p434:NextNumber() < 0.5 and 1 or -1));

                if p434:NextNumber() < 0.55 then
                    v454 = v453;
                end;

                v450 = nearestDir(v454, v441, v455);
            end;

            local v456 = p431.Range[1];
            local math_min_ret2 = math.min(p431.Range[2], v450);
            v441 = math.max(v456, math_min_ret2);
            table.insert(p430.Events, {
                d = 0.92,
                b = p432,
                p = v441,
                v = v443 < 0.01 and 0.86 or 0.74
            });

            if p435 == "Shuffle" and p434:NextNumber() < 0.12 then
                table.insert(p430.Events, {
                    d = 0.3,
                    v = 0.45,
                    b = p432 + 0.667,
                    p = v441
                });
            end;

            p432 = p432 + 1;
        end;
    end;
end;

for _, v in u1.DuetFormats do
    u1.DuetFormatById[v.Id] = v;
end;

u1.RoleText = {
    Solo = "Solo",
    Call = "Call",
    Response = "Answer",
    Phrase = "Your phrase",
    Melody = "Melody",
    Comp = "Comp"
};

function u1.FormatFits(p457, p458, p459) -- Line: 1241
    -- upvalues: u1 (copy), Instruments (copy)
    local v460 = u1.DuetFormatById[p457];

    if not v460 then
        return false;
    end;

    if v460.NeedsPitched then
        for _, v in { p458, p459 } do
            local success, result = pcall(Instruments.Get, v);

            if not success or result.Kit then
                return false;
            end;
        end;
    end;

    return true;
end;

local u461 = setmetatable({}, {
    __mode = "k"
});

local function newTurn(p462, p463, p464, p465, p466) -- Line: 1259
    return {
        StartBeat = p462,
        EndBeat = p463,
        Roles = p464,
        Order = p465,
        Pickup = p466 or {}
    };
end;

local function phraseCuts(p467, p468) -- Line: 1265
    local v469 = p468.Section and (p468.Section.FormStart or 1) or 1;
    local Bars = p468.Bars;
    local v470 = {};
    local v471 = {};

    for _, v in p467.Letters do
        local math_max_ret = math.max(0, v.Start - v469);
        local math_min_ret = math.min(Bars, v.Start - v469 + v.Bars);

        if math_max_ret < math_min_ret then
            local v472 = math_min_ret - math_max_ret;

            for i = math_max_ret, math_min_ret - 1, v472 > 8 and (v472 % 8 == 0 and 8 or 4) or v472 do
                local v473;

                if math_min_ret - i >= 2 and not v471[i] then
                    v471[i] = true;
                    table.insert(v470, i);
                    v473 = i;
                else
                    v473 = i;
                end;
            end;
        end;
    end;

    table.sort(v470);

    if v470[1] ~= 0 then
        table.insert(v470, 1, 0);
    end;

    return #v470 < 2 and { 0, (math.max(1, Bars // 2)) } or v470;
end;

function u1.TurnPlan(p474, p475, p476) -- Line: 1297
    -- upvalues: SoloCast (copy), u461 (copy), u1 (copy), phraseCuts (copy), TempoMap (copy)
    local v477 = p474 and p474.Slots and p474.Slots[p475];

    if not v477 or SoloCast.IsSealed(p476) then
        return nil;
    end;

    local table_concat_ret = table.concat({
        p475,
        p476.Chair,
        p476.Partner or "",
        p476.Format or ""
    }, "|");
    local v478 = u461[p474];

    if not v478 then
        v478 = {};
        u461[p474] = v478;
    end;

    if v478[table_concat_ret] then
        return v478[table_concat_ret];
    end;

    local Meter = p474.Meter;
    local u479 = v477.QStart or v477.StartBeat;
    local u480 = v477.QEnd or v477.EndBeat;
    local Chair = p476.Chair;
    local Partner = p476.Partner;
    local u481 = {};

    local function alternate(p482, p483, p484) -- Line: 1318
        -- upvalues: u479 (ref), u480 (ref), u481 (copy)
        local v485 = 0;

        for i = u479, u480 - 1e-6, p482 do
            local v486;

            if v485 % 2 == 0 then
                v486 = p483;
            else
                v486 = p484;
            end;

            local v487 = {
                StartBeat = i,
                EndBeat = math.min(u480, i + p482),
                Roles = {
                    [v486] = "Solo"
                },
                Order = { v486 },
                Pickup = {}
            };
            table.insert(u481, v487);
            v485 = v485 + 1;
            local _ = i;
        end;
    end;

    local v488 = v477.Original ~= nil;
    local v489 = nil;
    local v490;

    if v488 then
        local Original = v477.Original;
        local v491;
        v489, v491 = u1.SoloCast(v477, p476);

        if #Original.Chairs > 1 then
            v490 = Original.Format;
        else
            v490 = not v491 and "Solo" or (not u1.DuetFormatById[p476.Format or ""] and "TradeFours" or p476.Format);
        end;

        local v492 = (v490 == "TradeTwos" and 2 or 4) * Meter;

        for _, v in Original.Turns do
            local v493 = v;
            local v494 = {};
            local v495 = {};
            local v496 = {};

            for _, v2 in v.Chairs do
                local v497 = v489[v2];

                if v497 and not v494[v497] then
                    v494[v497] = "Solo";
                    table.insert(v495, v497);
                    v496[v497] = v2;
                end;
            end;

            if #v495 == 1 and v491 then
                local v498 = v496[v495[1]];

                if v490 == "Together" then
                    table.insert(u481, {
                        StartBeat = v493.StartBeat,
                        EndBeat = v493.EndBeat,
                        Roles = {
                            [Chair] = "Solo",
                            [Partner] = "Solo"
                        },
                        Order = { Chair, Partner },
                        Pickup = {},
                        Src = {
                            [Chair] = v498,
                            [Partner] = v498
                        }
                    });
                else
                    local math_floor_ret = math.floor((v493.StartBeat - u479) / v492 + 1e-6);

                    while u479 + math_floor_ret * v492 < v493.EndBeat - 1e-6 do
                        local math_max_ret = math.max(v493.StartBeat, u479 + math_floor_ret * v492);
                        local math_min_ret = math.min(v493.EndBeat, u479 + (math_floor_ret + 1) * v492);

                        if math_max_ret + 1e-6 < math_min_ret then
                            local v499;

                            if math_floor_ret % 2 == 0 then
                                v499 = Chair;
                            else
                                v499 = Partner;
                            end;

                            table.insert(u481, {
                                StartBeat = math_max_ret,
                                EndBeat = math_min_ret,
                                Roles = {
                                    [v499] = "Solo"
                                },
                                Order = { v499 },
                                Pickup = {},
                                Src = {
                                    [v499] = v498
                                }
                            });
                        end;

                        math_floor_ret = math_floor_ret + 1;
                    end;
                end;
            elseif #v495 > 0 then
                table.insert(u481, {
                    StartBeat = v493.StartBeat,
                    EndBeat = v493.EndBeat,
                    Roles = v494,
                    Order = v495,
                    Pickup = {},
                    Src = v496
                });
            end;
        end;
    elseif v477.Kind == "Trade" then
        alternate(4 * Meter, Chair, Partner or "DRUMS");
        v490 = "Trade";
    elseif Partner then
        v490 = not u1.DuetFormatById[p476.Format or ""] and "TradeFours" or p476.Format;

        if v490 == "Together" then
            table.insert(u481, {
                StartBeat = u479,
                EndBeat = u480,
                Roles = {
                    [Chair] = "Solo",
                    [Partner] = "Solo"
                },
                Order = { Chair, Partner },
                Pickup = {}
            });
        elseif v490 == "CallResponse" then
            local v500;

            if u480 - u479 >= 4 * Meter then
                v500 = 2 * Meter;
            else
                v500 = (u480 - u479) / 2;
            end;

            local math_floor_ret = math.floor((u480 - u479) / (2 * v500) + 1e-6);
            local math_max_ret = math.max(1, math_floor_ret);
            local math_ceil_ret = math.ceil(math_max_ret / 2);

            for i = 0, math_max_ret - 1 do
                local v501;

                if i < math_ceil_ret then
                    v501 = Chair;
                else
                    v501 = Partner;
                end;

                local v502;

                if v501 == Chair then
                    v502 = Partner;
                else
                    v502 = Chair;
                end;

                local v503 = u479 + i * 2 * v500;
                table.insert(u481, {
                    StartBeat = v503,
                    EndBeat = v503 + v500,
                    Roles = {
                        [v501] = "Call"
                    },
                    Order = { v501 },
                    Pickup = {}
                });
                table.insert(u481, {
                    StartBeat = v503 + v500,
                    EndBeat = v503 + 2 * v500,
                    Roles = {
                        [v502] = "Response"
                    },
                    Order = { v502 },
                    Pickup = {}
                });
                local _ = i;
            end;

            u481[#u481].EndBeat = u480;
        elseif v490 == "AltPhrases" then
            local v504 = phraseCuts(p474, v477);

            for i, v in v504 do
                local v505;

                if i % 2 == 1 then
                    v505 = Chair;
                else
                    v505 = Partner;
                end;

                local v506;

                if v504[i + 1] then
                    v506 = u479 + v504[i + 1] * Meter;
                else
                    v506 = u480;
                end;

                table.insert(u481, {
                    StartBeat = u479 + v * Meter,
                    EndBeat = v506,
                    Roles = {
                        [v505] = "Phrase"
                    },
                    Order = { v505 },
                    Pickup = i > 1 and {
                        [v505] = 1
                    } or nil or {}
                });
            end;
        elseif v490 == "MelodyComp" then
            local Bars = v477.Bars;
            local v507 = nil;

            for _, v in phraseCuts(p474, v477) do
                if v > 0 and (v507 == nil or math.abs(v - Bars / 2) <= math.abs(v507 - Bars / 2)) then
                    v507 = v;
                end;
            end;

            local v508 = u479 + (v507 or math.max(1, Bars // 2)) * Meter;
            table.insert(u481, {
                StartBeat = u479,
                EndBeat = v508,
                Roles = {
                    [Chair] = "Melody",
                    [Partner] = "Comp"
                },
                Order = { Chair, Partner },
                Pickup = {}
            });
            table.insert(u481, {
                StartBeat = v508,
                EndBeat = u480,
                Roles = {
                    [Partner] = "Melody",
                    [Chair] = "Comp"
                },
                Order = { Partner, Chair },
                Pickup = {}
            });
        else
            alternate((v490 == "TradeTwos" and 2 or 4) * Meter, Chair, Partner);
        end;
    else
        table.insert(u481, {
            StartBeat = u479,
            EndBeat = u480,
            Roles = {
                [Chair] = "Solo"
            },
            Order = { Chair },
            Pickup = {}
        });
        v490 = "Solo";
    end;

    if v477.QStart and p474.Tempo then
        local Tempo = p474.Tempo;

        for _, v in u481 do
            local StartBeat = v.StartBeat;
            v.StartBeat = TempoMap.ToClock(Tempo, StartBeat);
            v.EndBeat = TempoMap.ToClock(Tempo, v.EndBeat);
            local v509 = v;

            for i, v2 in v.Pickup do
                v509.Pickup[i] = v509.StartBeat - TempoMap.ToClock(Tempo, StartBeat - v2);
            end;
        end;

        u479 = v477.StartBeat;
        u480 = v477.EndBeat;
    end;

    local v510 = {
        Format = v490,
        Slot = p475,
        StartBeat = u479,
        EndBeat = u480,
        Turns = u481,
        Chair = Chair,
        Partner = Partner or (v477.Kind == "Trade" and "DRUMS" or nil),
        Original = v488 or nil,
        Cast = v489
    };
    v478[table_concat_ret] = v510;

    return v510;
end;

function u1.SoloCast(p511, p512) -- Line: 1447
    -- upvalues: SoloCast (copy)
    if p511 then
        p511 = p511.Original;
    end;

    if not p511 or SoloCast.IsSealed(p512) then
        return nil, nil;
    end;

    local v513 = { p512.Chair };

    if p512.Partner and p512.Partner ~= p512.Chair then
        table.insert(v513, p512.Partner);
    end;

    local v514 = {};
    local v515 = {};

    for _, v in v513 do
        if table.find(p511.Chairs, v) then
            v514[v] = v;
            v515[v] = true;
        end;
    end;

    local v516 = nil;

    for _, v in v513 do
        if not v515[v] then
            local v517 = v;

            for _, v2 in p511.Chairs do
                if v514[v2] == nil then
                    v514[v2] = v517;
                    v515[v517] = true;
                    break;
                end;
            end;

            if not v515[v517] then
                v516 = v517;
            end;
        end;
    end;

    return v514, v516;
end;

function u1.UsesOriginal(p518, p519) -- Line: 1484
    -- upvalues: SoloCast (copy)
    if p518 then
        p518 = p518.Original;
    end;

    if not p518 or SoloCast.IsSealed(p519) then
        return false;
    end;

    if p519.Partner and (p519.Format and p519.Format ~= p518.Format) then
        return false;
    end;

    local v520;

    if table.find(p518.Chairs, p519.Chair) == nil then
        v520 = false;
    else
        v520 = p519.Partner == nil and true or table.find(p518.Chairs, p519.Partner) ~= nil;
    end;

    return v520;
end;

function u1.TurnAt(p521, p522) -- Line: 1496
    if not p521 then
        return nil;
    end;

    for i, v in p521.Turns do
        if v.StartBeat - 1e-6 <= p522 and p522 < v.EndBeat - 1e-6 then
            return v, i;
        end;
    end;

    return nil;
end;

function u1.Featured(p523, p524, p525) -- Line: 1511
    -- upvalues: u1 (copy), SoloCast (copy)
    local v526 = u1.SectionAt(p523, p525);
    local v527 = v526 and v526.Slot;

    if v527 then
        if p524 then
            p524 = p524[v526.Slot];
        end;
    else
        p524 = v527;
    end;

    if SoloCast.IsSealed(p524) then
        return nil;
    end;

    local v528 = u1.TurnPlan(p523, v526.Slot, p524);
    local v529 = u1.TurnAt(v528, p525);

    if not v529 then
        return p524.Chair, nil, v528, v526.Slot;
    end;

    for _, v in v529.Order do
        if v529.Roles[v] ~= "Comp" then
            return v, v529, v528, v526.Slot;
        end;
    end;

    return v529.Order[1] or p524.Chair, v529, v528, v526.Slot;
end;

local u530 = {
    Smooth = "EPiano",
    Fusion = "EPiano",
    Funk = "EPiano",
    Shuffle = "Organ"
};

function u1.ResolveVariants(p531) -- Line: 1535
    -- upvalues: u530 (copy)
    local table_clone_ret = table.clone(p531.Variants or {});

    if table_clone_ret.PIANO == nil and u530[p531.Feel] then
        table_clone_ret.PIANO = u530[p531.Feel];
    end;

    return table_clone_ret;
end;

local function writtenMode(p532, p533) -- Line: 1544
    local v534 = p532.Mode or "Written";

    if p533 == p532.Partner then
        v534 = p532.PartnerMode or v534;
    end;

    return v534 ~= "Improv";
end;

local function soloSpan(p535, p536, p537, p538, p539, p540, p541, p542, p543) -- Line: 1553
    -- upvalues: Instruments (copy), Chairs (copy), drumSolo (copy), percSolo (copy), pianoSolo (copy), writtenSolo (copy)
    local v544 = p538.Mode or "Written";

    if p539 == p538.Partner then
        v544 = p538.PartnerMode or v544;
    end;

    if v544 == "Improv" then
        return nil;
    end;

    local v545 = p536[p539];
    local v546 = Instruments.Get(v545.Instrument);
    local Random_new_ret = Random.new(p535.Song.Seed * 31 + p537 * 7 + Chairs.ById[p539].Index + (p543 or 0) * 101);

    if v546.Kit then
        if p539 == "DRUMS" then
            drumSolo(p535, v545, p540, p541, Random_new_ret);
        else
            percSolo(p535, v545, v545.Instrument, p540, p541, Random_new_ret);
        end;
    else
        if p539 ~= "PIANO" then
            local v547 = writtenSolo(p535, v546, p540, p541, Random_new_ret, p542);

            for _, v in v547 do
                table.insert(v545.Events, v);
            end;

            return v547;
        end;

        pianoSolo(p535, v545, p540, p541, Random_new_ret);
    end;

    return nil;
end;

local function echoSpan(p548, p549, p550, p551, p552, p553, p554, p555, p556, p557, p558) -- Line: 1579
    -- upvalues: Instruments (copy), soloSpan (copy), guidePcs (copy), Chords (copy), scalePcs (copy), pcsInRange (copy)
    local v559 = p551.Mode or "Written";

    if p552 == p551.Partner then
        v559 = p551.PartnerMode or v559;
    end;

    if v559 == "Improv" then
        return;
    end;

    local v560 = p549[p552];
    local v561 = Instruments.Get(v560.Instrument);

    if v561.Kit or (p552 == "PIANO" or (not p555 or #p555 == 0)) then
        soloSpan(p548, p549, p550, p551, p552, p553, p554, p557, p558);

        return;
    end;

    local Timeline = p548.Timeline;
    local v562 = v561.ImprovCenter + 5;
    local math_max_ret = math.max(v561.Range[1], v562 - 9);
    local math_min_ret = math.min(v561.Range[2], v562 + 12);
    local p = p555[1].p;

    for i, v in p555 do
        local v563 = p553 + (v.b - p556);

        if p554 - 0.1 <= v563 then
            break;
        end;

        local v564 = Timeline:At(v563 + 0.01);
        local v565;

        if i == #p555 then
            v565 = guidePcs(v564.Chord);
        elseif v563 % 1 < 0.01 then
            v565 = Chords.PitchClasses(v564.Chord);
        else
            v565 = scalePcs(v564);
        end;

        local v566 = pcsInRange(v565, math_max_ret, math_min_ret);
        local math_min_ret2 = math.min(math_min_ret, v562 + (v.p - p));
        local math_max_ret2 = math.max(math_max_ret, math_min_ret2);
        local v567 = v;
        local v568 = (1 / 0);
        local v569 = nil;

        for _, v2 in v566 do
            local v570 = v2 - math_max_ret2;

            if math.abs(v570) < v568 then
                v568 = math.abs(v570);
                v569 = v2;
            end;
        end;

        local Events = v560.Events;
        local math_min_ret3 = math.min(v567.d, p554 - v563 - 0.05);
        local v571 = {
            solo = true,
            acc = v567.acc
        };
        local v572 = {
            b = v563,
            d = math_min_ret3,
            p = v569 or math_max_ret2,
            v = v567.v
        };

        if v571 then
            for i2, v2 in v571 do
                v572[i2] = v2;
            end;
        end;

        table.insert(Events, v572);
    end;
end;

local function melodySpan(p573, p574, p575, p576, p577, p578, p579, p580, p581, p582) -- Line: 1606
    -- upvalues: Instruments (copy), soloSpan (copy)
    local v583 = p576.Mode or "Written";

    if p577 == p576.Partner then
        v583 = p576.PartnerMode or v583;
    end;

    if v583 == "Improv" then
        return;
    end;

    local v584 = p574[p577];
    local v585 = Instruments.Get(v584.Instrument);
    local Meter = p573.Meter;
    local v586 = p581.HeadStart + (p580.FormStart - 1 + (p578 - p580.StartBeat) / Meter) * Meter;
    local v587 = v585.Kit and {} or p581.Copy(v586, v586 + (p579 - p578), p578);

    if #v587 == 0 then
        soloSpan(p573, p574, p575, p576, p577, p578, p579, 0.3, p582);

        return;
    end;

    for _, v in v587 do
        local Events = v584.Events;
        local b = v.b;
        local d = v.d;
        local p = v.p;
        local math_max_ret = math.max(0.62, v.v);
        local v588 = {
            solo = true,
            acc = v.acc
        };
        local v589 = {
            b = b,
            d = d,
            p = p,
            v = math_max_ret
        };

        if v588 then
            for i, v2 in v588 do
                v589[i] = v2;
            end;
        end;

        table.insert(Events, v589);
    end;
end;

local function compSpan(p590, p591, p592, p593, p594, p595, p596, p597) -- Line: 1626
    -- upvalues: Instruments (copy), Chairs (copy), percussion (copy), u2 (copy), walkingBass (copy), freddieGreen (copy), comping (copy), pcsInRange (copy), guidePcs (copy)
    local v598 = p593.Mode or "Written";

    if p594 == p593.Partner then
        v598 = p593.PartnerMode or v598;
    end;

    if v598 == "Improv" then
        return;
    end;

    local Song = p590.Song;
    local v599 = p591[p594];
    local v600 = Instruments.Get(v599.Instrument);
    local Random_new_ret = Random.new(Song.Seed * 17 + p592 * 5 + Chairs.ById[p594].Index + p597 * 131);
    local v601 = #v599.Events;

    if v600.Kit then
        percussion(p590, v599, v599.Instrument, p595, p596, Song.Feel, 0.6);
    elseif v600.Family == "Bass" then
        walkingBass(p590, v599, v600, p595, p596, Random_new_ret, u2[Song.Feel] and "Walk" or (Song.Feel == "Latin" and "Tumbao" or (Song.Feel ~= "Funk" and (Song.Feel ~= "Fusion" and Song.Feel ~= "Smooth") and "TwoFeel" or Song.Feel)));
    elseif v600.Mono then
        local Timeline = p590.Timeline;
        local Meter = p590.Meter;
        local ImprovCenter = v600.ImprovCenter;
        local v602 = Meter == 3 and { { 0, 1.2 }, { 1.5, 0.9 } } or { { 0, 1.2 }, { 1.5, 1.8 } };
        local v603 = ImprovCenter;

        for i = p595, p596 - 1e-6, Meter do
            local v604 = i;

            for _, v in v602 do
                local v605 = v604 + v[1];

                if v605 < p596 - 0.2 then
                    local v606 = (1 / 0);
                    local v607 = nil;

                    for _, v2 in pcsInRange(guidePcs(Timeline:At(v605 + 0.01).Chord), ImprovCenter - 7, ImprovCenter + 7) do
                        local v608 = v2 - v603;

                        if math.abs(v608) < v606 then
                            v606 = math.abs(v608);
                            v607 = v2;
                        end;
                    end;

                    v603 = v607 or v603;
                    local Events = v599.Events;
                    local v609 = {
                        v = 0.55,
                        b = v605,
                        d = math.min(v[2], p596 - v605 - 0.05),
                        p = v603
                    };
                    table.insert(Events, v609);
                end;
            end;
        end;
    elseif v599.Instrument == "JazzGuitar" and u2[Song.Feel] then
        freddieGreen(p590, v599, p595, p596);
    else
        comping(p590, v599, p595, p596, Random_new_ret, Song.Feel, 0.7, 0.55);
    end;

    for i = v601 + 1, #v599.Events do
        v599.Events[i].solo = true;
        v599.Events[i].comp = true;
        local _ = i;
    end;
end;

local function writeSoloists(p610, p611, p612, p613, p614) -- Line: 1671
    -- upvalues: u1 (copy), drumSolo (copy), soloSpan (copy), echoSpan (copy), melodySpan (copy), compSpan (copy)
    local v615 = u1.TurnPlan(p610, p612.Slot, p613);

    if not v615 then
        return;
    end;

    local Seed = p610.Song.Seed;
    local Slot = p612.Slot;
    local Chair = p613.Chair;
    local Format = v615.Format;
    local v616 = nil;
    local v617 = 0;

    for i, v in v615.Turns do
        local v618 = i - 1;
        local v619 = i;
        local v620 = v;

        for _, v2 in v.Order do
            local v621 = v620.Roles[v2];
            local v622 = v620.StartBeat - (v620.Pickup[v2] or 0);
            local EndBeat = v620.EndBeat;

            if Format == "Trade" then
                if v2 == "DRUMS" and (Chair ~= "DRUMS" and p613.Partner ~= "DRUMS") then
                    drumSolo(p610, p611.DRUMS, v622, EndBeat, Random.new(Seed + v618));
                else
                    soloSpan(p610, p611, Slot, p613, v2, v622, EndBeat, 0.4 + v618 * 0.1);
                end;
            elseif Format == "Solo" then
                soloSpan(p610, p611, Slot, p613, v2, v622, EndBeat, 0.25);
            elseif v621 == "Call" then
                v616 = soloSpan(p610, p611, Slot, p613, v2, v622, EndBeat, 0.35 + v618 * 0.04, v619);
                v617 = v620.StartBeat;
            elseif v621 == "Response" then
                echoSpan(p610, p611, Slot, p613, v2, v622, EndBeat, v616, v617, 0.35 + v618 * 0.04, v619);
                v616 = nil;
            elseif v621 == "Melody" then
                melodySpan(p610, p611, Slot, p613, v2, v622, EndBeat, p612, p614, v619);
            elseif v621 == "Comp" then
                compSpan(p610, p611, Slot, p613, v2, v622, EndBeat, v619);
            elseif Format == "AltPhrases" then
                soloSpan(p610, p611, Slot, p613, v2, v622, EndBeat, 0.3 + v618 * 0.06, v619);
            elseif Format == "Together" then
                soloSpan(p610, p611, Slot, p613, v2, v622, EndBeat, 0.3);
            else
                soloSpan(p610, p611, Slot, p613, v2, v622, EndBeat, 0.3 + v618 * 0.08);
            end;
        end;
    end;
end;

local u623 = {
    Organ = true,
    Accordion = true
};

local function keysVariantPass(p624, p625) -- Line: 1719
    -- upvalues: u623 (copy)
    local PIANO = p625.PIANO;

    if not (PIANO and (u623[PIANO.Instrument] or PIANO.Instrument == "EPiano")) then
        return;
    end;

    local Events = PIANO.Events;
    local v626 = #Events;
    local v627 = 2 * p624.Meter;
    local v628 = 1;

    for i = 1, v626 do
        local v629 = Events[i];
        local v630;

        if v628 <= i then
            v628 = i + 1;
            v630 = i;
        else
            v630 = i;
        end;

        while v628 <= v626 and Events[v628].b - v629.b < 0.05 do
            v628 = v628 + 1;
        end;

        if v629.p and not (v629.solo or v629.ci) then
            local v631;

            if v628 <= v626 then
                v631 = Events[v628].b - v629.b;
            else
                v631 = v629.d * 1.5;
            end;

            if u623[PIANO.Instrument] then
                local d = v629.d;
                local math_min_ret = math.min(v631 - 0.06, v627);
                v629.d = math.max(d, math_min_ret);
            else
                local d = v629.d;
                local math_min_ret = math.min(v629.d * 1.3, v631 - 0.04, v627);
                v629.d = math.max(d, math_min_ret);
            end;
        end;
    end;
end;

local u632 = {
    ["Alto Saxophone"] = true,
    ["Tenor Saxophone"] = true,
    ["Baritone Saxophone"] = true
};

local function markExpression(p633, p634) -- Line: 1753
    -- upvalues: u3 (copy), Chairs (copy), Instruments (copy), u632 (copy), u1 (copy), Articulation (copy)
    local Song = p633.Song;
    local Meter = p633.Meter;
    local v635 = u3[Song.Feel] == true;

    for _, v in Chairs.List do
        local v636 = p634[v.Id];
        local v637;

        if v636 then
            v637 = Instruments.Get(v636.Instrument);
        else
            v637 = v636;
        end;

        if v637 and not (v637.Kit or (not v637.Mono or v637.Family == "Bass")) then
            local Random_new_ret = Random.new(Song.Seed * 13 + v.Index * 977 + 5);
            local v638 = u632[v637.Family] == true;
            local v639 = v637.Family == "Trombone";
            local v640 = v639 or v637.Family == "Trumpet";
            local Events = v636.Events;
            local v641 = (-1 / 0);

            for i, v2 in Events do
                if v2.x then
                    v641 = v2.b;
                elseif not v2.ci and (v2.p and (v2.b >= 0 and v2.b - v641 >= 2 * Meter)) then
                    local v642 = Events[i + 1];
                    local v643 = Events[i - 1];

                    if not (v2.leg or v642 and v642.leg) then
                        local v644 = not v642 and (1 / 0) or v642.b - (v2.b + v2.d);
                        local v645 = not v643 and (1 / 0) or v2.b - (v643.b + v643.d);
                        local v646 = u1.SectionAt(p633, v2.b);
                        local v647 = v646 and v646.Kind or "Head";
                        local v648 = nil;
                        local v649 = nil;

                        if v2.d >= 2.5 and (v635 or (v2.solo or v647 == "Ending")) and Random_new_ret:NextNumber() < 0.55 then
                            v649 = 0.3;
                            v648 = "Vibrato";
                        elseif v639 and (v642 and (v642.p and (v644 < 0.15 and (v2.d >= 0.9 and (math.abs(v642.p - v2.p) >= 3 and math.abs(v642.p - v2.p) <= 12))))) and Random_new_ret:NextNumber() < 0.45 then
                            v649 = v642.p - v2.p;
                            v648 = "Gliss";
                        elseif (v640 or v638) and (v2.d >= 0.9 and (v644 >= 0.9 and (v2.acc or (v647 == "Shout" or v647 == "Ending")))) and Random_new_ret:NextNumber() < 0.4 then
                            if v640 and v647 == "Shout" then
                                if Random_new_ret:NextNumber() < 0.4 then
                                    v649 = 4;
                                    v648 = "Doit";
                                else
                                    v649 = -5;
                                    v648 = "Fall";
                                end;
                            else
                                v649 = -5;
                                v648 = "Fall";
                            end;
                        elseif v638 and (v2.d >= 1 and v645 >= 0.75) then
                            if Random_new_ret:NextNumber() < 0.3 then
                                v649 = -1;
                                v648 = "Bend";
                            end;
                        end;

                        if v648 then
                            v2.x = v648;
                            v2.xp = v649;
                            v641 = v2.b;
                        end;
                    end;
                end;
            end;
        end;
    end;

    Articulation.Sections(p634);
end;

local function warpPlan(p650) -- Line: 1815
    -- upvalues: TempoMap (copy), u461 (copy)
    local Tempo = p650.Tempo;

    if not Tempo then
        return;
    end;

    local function c(p651) -- Line: 1820
        -- upvalues: TempoMap (ref), Tempo (copy)
        return TempoMap.ToClock(Tempo, p651);
    end;

    for _, v in p650.Sections do
        local EndBeat = v.EndBeat;
        v.QStart = v.StartBeat;
        v.QEnd = EndBeat;
        local v652 = TempoMap.ToClock(Tempo, v.QStart);
        local v653 = TempoMap.ToClock(Tempo, v.QEnd);
        v.StartBeat = v652;
        v.EndBeat = v653;
    end;

    for _, v in p650.Slots do
        local EndBeat = v.EndBeat;
        v.QStart = v.StartBeat;
        v.QEnd = EndBeat;
        local v654 = TempoMap.ToClock(Tempo, v.QStart);
        local v655 = TempoMap.ToClock(Tempo, v.QEnd);
        v.StartBeat = v654;
        v.EndBeat = v655;
    end;

    for _, v in p650.ChordList do
        local v656 = v[2];
        local v657 = v[3];
        v[2] = TempoMap.ToClock(Tempo, v656);
        v[3] = TempoMap.ToClock(Tempo, v656 + v657) - v[2];
    end;

    local Timeline = p650.Timeline;

    for _, v in Timeline.Segments do
        local v658 = TempoMap.ToClock(Tempo, v.StartBeat);
        local v659 = TempoMap.ToClock(Tempo, v.EndBeat);
        v.StartBeat = v658;
        v.EndBeat = v659;
    end;

    Timeline._maps = {};
    p650.QEndBeat = p650.EndBeat;
    p650.EndBeat = TempoMap.ToClock(Tempo, p650.EndBeat);
    p650.TotalBeats = p650.EndBeat;
    u461[p650] = nil;
end;

local function warpEvents(p660, p661) -- Line: 1847
    -- upvalues: TempoMap (copy)
    local Tempo = p660.Tempo;

    if not Tempo then
        return;
    end;

    for _, v in p661 do
        for _, v2 in v.Events do
            local v662 = TempoMap.ToClock(Tempo, v2.b);
            v2.d = TempoMap.ToClock(Tempo, v2.b + v2.d) - v662;
            v2.b = v662;
        end;
    end;
end;

function u1.Plan(p663, p664) -- Line: 1861
    -- upvalues: script_Parent (copy), planMusical (copy), warpPlan (copy)
    local v665;

    if p663.Source == "Midi" then
        v665 = require(script_Parent.MidiArrangement).Plan(p663, p664);
    else
        v665 = planMusical(p663, p664);
    end;

    warpPlan(v665);

    return v665;
end;

function u1.Build(p666, p667, p668, p669) -- Line: 1867
    -- upvalues: u1 (copy), script_Parent (copy), newParts (copy), finalise (copy), keysVariantPass (copy), markExpression (copy), writeSoloists (copy), writtenMode (copy), hit (copy), warpPlan (copy), warpEvents (copy), planMusical (copy), u38 (copy), Chords (copy), Pitch (copy), letterMelody (copy), Chairs (copy), SoloCast (copy), pads (copy), u106 (copy), u3 (copy), brassHit (copy), brassMelody (copy), saxSoli (copy), answersInGaps (copy), u40 (copy), u39 (copy), realiseCell (copy), u104 (copy), pcsInRange (copy), close4 (copy), u105 (copy), Instruments (copy), walkingBass (copy), comping (copy), drumTime (copy), freddieGreen (copy), percussion (copy)
    if p666.Source == "Midi" then
        local v670 = u1.ResolveVariants(p666);

        for i, v in p668 or {} do
            v670[i] = v;
        end;

        return require(script_Parent.MidiArrangement).Build(p666, p667, v670, p669, {
            newParts = newParts,
            finalise = finalise,
            keysVariantPass = keysVariantPass,
            markExpression = markExpression,
            writeSoloists = writeSoloists,
            writtenMode = writtenMode,
            hit = hit,
            TurnPlan = u1.TurnPlan,
            warpPlan = warpPlan,
            warpEvents = warpEvents
        });
    end;

    local v671 = planMusical(p666, p669);
    local v672 = p667 or {};
    local Random_new_ret = Random.new(p666.Seed);
    local v673 = u1.ResolveVariants(p666);

    if p668 then
        for i, v in p668 do
            v673[i] = v;
        end;
    end;

    local v674 = newParts(v671, v673);
    local Meter = v671.Meter;
    local Feel = p666.Feel;
    local Timeline = v671.Timeline;
    local v675 = u38[Feel] or u38.Swing;

    if Meter == 3 then
        v675 = u38.Waltz;
    elseif Meter == 5 then
        v675 = u38.Five;
    end;

    local v676 = {};
    local v677 = {};

    for _, v in v671.Letters do
        local string_sub_ret = string.sub(v.Letter, 1, 1);

        if not v676[string_sub_ret] then
            v676[string_sub_ret] = v675[Random_new_ret:NextInteger(1, #v675)];
            v677[string_sub_ret] = v675[Random_new_ret:NextInteger(1, #v675)];
        end;
    end;

    if not v677.B then
        v677.B = v675[Random_new_ret:NextInteger(1, #v675)];
    end;

    local v678 = Chords.Parse(Pitch.Name(v671.Tonic, v671.Flats) .. (v671.Minor and "m7" or "6"));
    local v679 = v671.Sections[2];
    local v680 = {
        prev = 67,
        lo = 58,
        hi = 77,
        tl = Timeline,
        rng = Random_new_ret
    };
    local v681 = {};
    local u682 = {};

    for i, v in v671.Letters do
        local v683 = v679.StartBeat + (v.Start - 1) * Meter;
        local v684 = letterMelody(v671, v680, v.Letter, v.Bars, v683, v676, v677, i == #v671.Letters, v678);
        v681[v.Letter] = {
            Start = v683,
            Notes = v684
        };

        for _, v2 in v684 do
            table.insert(u682, v2);
        end;
    end;

    local v685 = {
        prev = 76,
        lo = 68,
        hi = 82,
        tl = Timeline,
        rng = Random_new_ret
    };

    local function melodyCopy(p686, p687, p688) -- Line: 1930
        -- upvalues: u682 (copy)
        local v689 = {};

        for _, v in u682 do
            if v.b >= p686 - 1e-6 and v.b < p687 - 1e-6 then
                table.insert(v689, {
                    b = v.b - p686 + p688,
                    d = v.d,
                    p = v.p,
                    v = v.v,
                    acc = v.acc
                });
            end;
        end;

        return v689;
    end;

    local v690 = {
        Copy = melodyCopy,
        HeadStart = v679.StartBeat
    };
    local GUITAR = v674.GUITAR;
    local Random_new_ret2 = Random.new(p666.Seed * 23 + Chairs.ById.GUITAR.Index);
    local v691;

    if v673.ACCESSORY == nil then
        v691 = Random.new(p666.Seed * 29 + Chairs.ById.ACCESSORY.Index);
    else
        v691 = Random_new_ret;
    end;

    local v692 = {};

    for i, v in v672 do
        if not SoloCast.IsSealed(v) then
            v692[i] = v;
        end;
    end;

    for _, v in v671.Sections do
        local StartBeat = v.StartBeat;
        local EndBeat = v.EndBeat;
        local Kind = v.Kind;
        local v693 = v.Slot and v671.Slots[v.Slot];
        local v694 = v.Slot and v692[v.Slot];
        local u695;

        if v694 then
            u695 = v694.Chair;
        else
            u695 = v694;
        end;

        local u696;

        if v694 then
            u696 = v694.Partner;
        else
            u696 = v694;
        end;

        local v697 = {};

        if u695 then
            v697[u695] = true;
        end;

        if u696 then
            v697[u696] = true;
        end;

        local v698;

        if Kind == "Intro" then
            pads(v671, v674, u106, StartBeat, EndBeat, 58, 0.5, nil, true);

            if u3[Feel] then
                v698 = v;
            else
                brassHit(v671, v674, EndBeat - 1.5, 1.2, 0.85, 74, nil, true);
                v698 = v;
            end;
        elseif Kind == "Head" or Kind == "HeadOut" then
            local FormStart = v.FormStart;
            v698 = v;

            for _, v2 in v671.Letters do
                if FormStart <= v2.Start then
                    local v699 = v681[v2.Letter];
                    local v700 = StartBeat + (v2.Start - FormStart) * Meter;

                    if EndBeat <= v700 then
                        break;
                    end;

                    local v701 = melodyCopy(v699.Start, v699.Start + v2.Bars * Meter, v700);

                    if string.sub(v2.Letter, 1, 1) == "B" then
                        brassMelody(v671, v674, v701, 0.92, false);
                        pads(v671, v674, u106, v700, v700 + v2.Bars * Meter, 60, 0.5, nil, true);
                        pads(v671, v674, { "ALTO_2", "ALTO_3", "TENOR_1", "TENOR_2" }, v700, v700 + v2.Bars * Meter, 66, 0.4);
                    else
                        saxSoli(v671, v674, v701, 1);
                        answersInGaps(v671, v674, v701, v700, v700 + v2.Bars * Meter, nil, Random_new_ret);

                        if u3[Feel] then
                            pads(v671, v674, u106, v700, v700 + v2.Bars * Meter, 58, 0.42, nil, true);
                        end;
                    end;
                end;
            end;

            local ACCESSORY = v674.ACCESSORY;

            if ACCESSORY.Instrument == "Vibraphone" or (ACCESSORY.Instrument == "Flute" or ACCESSORY.Instrument == "Clarinet") then
                for _, v2 in u682 do
                    local v702 = v2.b - v679.StartBeat + StartBeat - (v698.FormStart - 1) * Meter;

                    if StartBeat <= v702 and v702 < EndBeat then
                        table.insert(ACCESSORY.Events, {
                            b = v702,
                            d = v2.d,
                            p = v2.p + 12,
                            v = v2.v * 0.7
                        });
                    end;
                end;
            end;
        elseif Kind == "Shout" then
            local v703 = {};
            local math_floor_ret = math.floor(v.Bars / 2);
            local v704;

            if Meter == 3 then
                v704 = u38.Waltz;
            elseif Meter == 5 then
                v704 = u38.Five;
            else
                v704 = u38.Shout;
            end;

            local v705 = v704[Random_new_ret:NextInteger(1, #v704)];
            local v706 = v704[Random_new_ret:NextInteger(1, #v704)];
            v698 = v;

            for i = 0, math_floor_ret - 1 do
                local v707;

                if i % 4 == 2 then
                    v707 = v706;
                else
                    v707 = v705;
                end;

                if i == math_floor_ret - 1 then
                    if Meter == 3 then
                        v707 = u40;
                    else
                        v707 = u39;
                    end;
                end;

                realiseCell(v685, v707, StartBeat + i * 2 * Meter, 0, v703, nil);
                local _ = i;
            end;

            brassMelody(v671, v674, v703, 1, true);
            local v708 = {};

            for _, v2 in v703 do
                table.insert(v708, {
                    b = v2.b,
                    d = v2.d,
                    p = v2.p - 12,
                    v = v2.v,
                    acc = v2.acc
                });
            end;

            saxSoli(v671, v674, v708, 0.95);

            for _, v2 in v703 do
                if v2.acc and v2.d >= 0.9 then
                    table.insert(v674.DRUMS.Events, {
                        d = 1,
                        h = "Crash",
                        v = 0.7,
                        b = v2.b
                    });
                    table.insert(v674.DRUMS.Events, {
                        d = 0.5,
                        h = "Kick",
                        v = 0.75,
                        b = v2.b
                    });
                    table.insert(v674.DRUMS.Events, {
                        d = 0.4,
                        h = "Snare",
                        v = 0.6,
                        b = v2.b - 0.5
                    });
                end;
            end;
        elseif Kind == "Solo" then
            if v693.Kind == "Solo" then
                local v709 = StartBeat + math.floor(v.Bars / 2) * Meter;
                local v710 = v.Slot % 3;

                if v710 == 1 then
                    pads(v671, v674, u106, StartBeat, v709, 58, 0.32, v697, true);
                elseif v710 == 2 then
                    pads(v671, v674, { "ALTO_LEAD", "ALTO_2", "TENOR_1", "TENOR_2", "BARI_1" }, StartBeat, v709, 67, 0.3, v697);
                else
                    pads(v671, v674, { "ALTO_2", "ALTO_3", "TENOR_1", "TENOR_2", "BARI_2" }, StartBeat, v709, 64, 0.3, v697);
                end;

                pads(v671, v674, u104, v709, EndBeat, 67, 0.36, v697);
                pads(v671, v674, u106, v709, EndBeat, 58, 0.34, v697, true);
                local table_clone_ret = table.clone(v697);
                v698 = v;

                for _, v2 in u106 do
                    table_clone_ret[v2] = true;
                end;

                for i = v709 + Meter, EndBeat - Meter, Meter * 2 do
                    brassHit(v671, v674, i + Meter - 0.5, 0.8, 0.6, 72, table_clone_ret, true);
                    local _ = i;
                end;
            else
                v698 = v;
            end;
        elseif Kind == "Ending" then
            local v711 = StartBeat + (v.Bars - 2) * Meter;
            v698 = v;

            for i = StartBeat, v711 - 1e-6, Meter do
                brassHit(v671, v674, i, 0.45, 0.85, 72);
                brassHit(v671, v674, i + 1.5, 0.9, 0.9, 74);
                local _ = i;
            end;

            local v712 = Timeline:At(v711 + 0.01);
            local v713 = (1 / 0);
            local v714 = nil;

            for _, v2 in pcsInRange(Chords.FourTones(v712.Chord, true), 76, 82) do
                local v715 = v2 - 79;

                if math.abs(v715) < v713 then
                    v713 = math.abs(v715);
                    v714 = v2;
                end;
            end;

            local v716 = close4(v712.Chord, v714 or 79, 4);
            local v717 = Meter + 1;

            for i, v2 in u105 do
                local Events = v674[v2].Events;
                local v718 = {
                    acc = true
                };
                local v719 = {
                    v = 0.95,
                    b = v711,
                    d = v717,
                    p = v716[i]
                };
                local v720, v721;

                if v718 then
                    v720 = i;
                    v721 = v2;

                    for i2, v3 in v718 do
                        v719[i2] = v3;
                    end;
                else
                    v720 = i;
                    v721 = v2;
                end;

                table.insert(Events, v719);
                local Events2 = v674[v721].Events;
                local v722 = {
                    acc = true
                };
                local v723 = {
                    d = 0.4,
                    v = 1,
                    b = v711 + Meter + 2,
                    p = v716[v720]
                };

                if v722 then
                    for i2, v3 in v722 do
                        v723[i2] = v3;
                    end;
                end;

                table.insert(Events2, v723);
            end;

            local v724 = {
                v716[1] - 12,
                v716[2] - 12,
                v716[3] - 12,
                Pitch.Nearest(v712.Chord.Root, 41)
            };

            for i, v2 in u106 do
                local Events = v674[v2].Events;
                local v725 = {
                    acc = true
                };
                local v726 = {
                    v = 0.9,
                    b = v711,
                    d = v717,
                    p = v724[i]
                };
                local v727, v728;

                if v725 then
                    v727 = i;
                    v728 = v2;

                    for i2, v3 in v725 do
                        v726[i2] = v3;
                    end;
                else
                    v727 = i;
                    v728 = v2;
                end;

                table.insert(Events, v726);
                local Events2 = v674[v728].Events;
                local v729 = {
                    acc = true
                };
                local v730 = {
                    d = 0.4,
                    v = 1,
                    b = v711 + Meter + 2,
                    p = v724[v727]
                };

                if v729 then
                    for i2, v3 in v729 do
                        v730[i2] = v3;
                    end;
                end;

                table.insert(Events2, v730);
            end;

            local v731 = {
                v716[1] - 12,
                v716[2] - 12,
                v716[3] - 12,
                v716[4] - 12,
                v716[1] - 24,
                v716[2] - 24,
                Pitch.Nearest(v712.Chord.Root, 40)
            };

            for i, v2 in u104 do
                local Events = v674[v2].Events;
                local v732 = {
                    acc = true
                };
                local v733 = {
                    v = 0.9,
                    b = v711,
                    d = v717,
                    p = v731[i]
                };
                local v734, v735;

                if v732 then
                    v734 = i;
                    v735 = v2;

                    for i2, v3 in v732 do
                        v733[i2] = v3;
                    end;
                else
                    v734 = i;
                    v735 = v2;
                end;

                table.insert(Events, v733);
                local Events2 = v674[v735].Events;
                local v736 = {
                    acc = true
                };
                local v737 = {
                    d = 0.4,
                    v = 1,
                    b = v711 + Meter + 2,
                    p = v731[v734]
                };

                if v736 then
                    for i2, v3 in v736 do
                        v737[i2] = v3;
                    end;
                end;

                table.insert(Events2, v737);
            end;
        else
            v698 = v;
        end;

        if v693 and v694 then
            writeSoloists(v671, v674, v698, v694, v690);
        end;

        local BASS = v674.BASS;
        local v738 = Instruments.Get(BASS.Instrument);
        local PIANO = v674.PIANO;
        local DRUMS = v674.DRUMS;
        local ACCESSORY = v674.ACCESSORY;
        local v739 = Instruments.Get(ACCESSORY.Instrument);
        local v740;

        if v693 then
            v740 = v693.Kind == "Trade";
        else
            v740 = v693;
        end;

        if u695 == "DRUMS" then
            if v693 then
                v693 = v693.Kind == "Solo";
            end;
        else
            v693 = false;
        end;

        local function soloing(p741) -- Line: 2102
            -- upvalues: u695 (copy), u696 (copy)
            return u695 == p741 and true or u696 == p741;
        end;

        if not (u695 == "BASS" or u696 == "BASS" or v693) then
            local v742 = "Walk";
            local v743;

            if Feel == "Latin" then
                v743 = "Tumbao";
            elseif Feel == "Funk" or (Feel == "Fusion" or Feel == "Smooth") then
                v743 = Feel;
            else
                v743 = (Feel == "TwoBeat" or Feel == "Ballad" and Kind ~= "Solo" or (Kind == "Intro" or Meter == 3 and Kind == "Head")) and "TwoFeel" or (Feel == "Shuffle" and "Shuffle" or v742);
            end;

            if v740 then
                for i = StartBeat, EndBeat - 1e-6, 8 * Meter do
                    walkingBass(v671, BASS, v738, i, math.min(EndBeat, i + 4 * Meter), Random_new_ret, v743);
                    local _ = i;
                end;
            else
                walkingBass(v671, BASS, v738, StartBeat, EndBeat, Random_new_ret, v743);
            end;
        end;

        if not (u695 == "PIANO" or u696 == "PIANO" or v693) then
            local v744 = Kind == "Solo" and 0.55 or (Kind == "Shout" and 1 or 0.8);
            local v745 = Kind == "Solo" and 0.5 or 0.6;

            if v740 then
                for i = StartBeat, EndBeat - 1e-6, 8 * Meter do
                    comping(v671, PIANO, i, math.min(EndBeat, i + 4 * Meter), Random_new_ret, Feel, v744, v745);
                    local _ = i;
                end;
            else
                comping(v671, PIANO, StartBeat, EndBeat, Random_new_ret, Feel, v744, v745);
            end;
        end;

        if u695 == "DRUMS" and true or u696 == "DRUMS" or Kind == "Ending" then
            if Kind == "Ending" then
                local v746 = StartBeat + (v698.Bars - 2) * Meter;
                drumTime(v671, DRUMS, DRUMS.Instrument, StartBeat, v746, Random_new_ret, Feel, 0.7, true);
                local Events = DRUMS.Events;
                local v747 = {
                    acc = true
                };
                local v748 = {
                    d = 2,
                    h = "Crash",
                    v = 0.9,
                    b = v746
                };

                if v747 then
                    for i, v2 in v747 do
                        v748[i] = v2;
                    end;
                end;

                table.insert(Events, v748);
                table.insert(DRUMS.Events, {
                    d = 0.5,
                    h = "Kick",
                    v = 0.9,
                    b = v746
                });

                for i = v746 + 0.5, v746 + Meter + 1.5, 0.25 do
                    table.insert(DRUMS.Events, {
                        d = 0.25,
                        h = "SnareGhost",
                        b = i,
                        v = 0.25 + (i - v746) / (Meter + 1.5) * 0.55
                    });
                    local _ = i;
                end;

                local Events2 = DRUMS.Events;
                local v749 = {
                    acc = true
                };
                local v750 = {
                    d = 2,
                    h = "Crash",
                    v = 1,
                    b = v746 + Meter + 2
                };

                if v749 then
                    for i, v2 in v749 do
                        v750[i] = v2;
                    end;
                end;

                table.insert(Events2, v750);
                local Events3 = DRUMS.Events;
                local v751 = {
                    acc = true
                };
                local v752 = {
                    d = 0.5,
                    h = "Kick",
                    v = 1,
                    b = v746 + Meter + 2
                };

                if v751 then
                    for i, v2 in v751 do
                        v752[i] = v2;
                    end;
                end;

                table.insert(Events3, v752);
            end;
        else
            local v753 = ({
                Intro = 0.3,
                Head = 0.45,
                Solo = 0.5,
                Shout = 0.9,
                HeadOut = 0.55
            })[Kind] or 0.5;

            if v740 then
                for i = StartBeat, EndBeat - 1e-6, 8 * Meter do
                    drumTime(v671, DRUMS, DRUMS.Instrument, i, math.min(EndBeat, i + 4 * Meter), Random_new_ret, Feel, 0.6, i == StartBeat);
                    local _ = i;
                end;
            elseif not v693 then
                drumTime(v671, DRUMS, DRUMS.Instrument, StartBeat, EndBeat, Random_new_ret, Feel, v753, Kind ~= "Intro");
            end;
        end;

        if not (u695 == "GUITAR" or u696 == "GUITAR" or v693) then
            if Feel == "Latin" or (Feel == "Funk" or Feel == "Fusion") then
                comping(v671, GUITAR, StartBeat, EndBeat, Random_new_ret2, Feel, 0.6, 0.45);
            else
                freddieGreen(v671, GUITAR, StartBeat, EndBeat);
            end;
        end;

        if not (u695 == "ACCESSORY" or u696 == "ACCESSORY" or v693) then
            local Instrument = ACCESSORY.Instrument;

            if v739.Kit then
                percussion(v671, ACCESSORY, Instrument, StartBeat, EndBeat, Feel, Kind == "Solo" and 0.7 or 0.9);
            elseif (Kind == "Solo" or Kind == "Intro") and Instrument == "Vibraphone" then
                comping(v671, ACCESSORY, StartBeat, EndBeat, v691, Feel, 0.35, 0.4);
            elseif Kind == "Shout" and not v739.Kit then
                for _, v2 in v674.TRUMPET_1.Events do
                    if StartBeat <= v2.b and v2.b < EndBeat then
                        table.insert(ACCESSORY.Events, {
                            b = v2.b,
                            d = v2.d,
                            p = v2.p,
                            v = v2.v * 0.6
                        });
                    end;
                end;
            end;
        end;
    end;

    for i = 1, Meter do
        local Events = v674.DRUMS.Events;
        local v754 = {
            ci = true
        };
        local v755 = {
            d = 0.3,
            h = "Sticks",
            v = 0.75,
            b = -(Meter - i + 1)
        };
        local v756;

        if v754 then
            v756 = i;

            for i2, v in v754 do
                v755[i2] = v;
            end;
        else
            v756 = i;
        end;

        table.insert(Events, v755);
    end;

    finalise(v671, v674);
    keysVariantPass(v671, v674);
    markExpression(v671, v674);
    warpPlan(v671);
    warpEvents(v671, v674);
    v671.Parts = v674;
    v671.Assignments = v672;
    v671.Variants = v673;

    return v671;
end;

function u1.DefaultAssignments(p757, p758) -- Line: 2213
    -- upvalues: u1 (copy), script_Parent (copy)
    local v759 = p758 or u1.Plan(p757);

    if p757.Source == "Midi" then
        return require(script_Parent.MidiArrangement).DefaultAssignments(v759);
    end;

    local Featured = p757.Featured;
    local v760 = 0;
    local v761 = {};

    for _, v in v759.Slots do
        local v762 = v;
        local v763;

        repeat
            v760 = v760 + 1;
            v763 = Featured[(v760 - 1) % #Featured + 1];
        until v762.Kind ~= "Trade" or (v763 ~= "DRUMS" or #Featured * 2 < v760);

        v761[v762.Index] = {
            Mode = "Written",
            Npc = true,
            Chair = v762.Kind == "Trade" and v763 == "DRUMS" and "TENOR_1" or v763
        };
    end;

    return v761;
end;

function u1.BeatToSeconds(p764, p765) -- Line: 2237
    return p765 * p764.SecPerBeat;
end;

function u1.SecondsToBeat(p766, p767) -- Line: 2241
    return p767 / p766.SecPerBeat;
end;

return u1;