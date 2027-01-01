-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local Instruments = require(script_Parent.Instruments);
local Timing = require(script_Parent.Timing);
local Arranger = require(script_Parent.Arranger);
local Chords = require(script_Parent.MusicTheory.Chords);
local Pitch = require(script_Parent.MusicTheory.Pitch);
local TempoMap = require(script_Parent.MusicTheory.TempoMap);
local SoloCast = require(script_Parent.SoloCast);
local u1 = {
    FLICK_EARLY = 0.3,
    FLICK_LATE = 0.1,
    REJOIN_GRACE = 2,
    IMPROV_LEAD_IN = 1.4
};
local u2 = { {
        Id = "Fine",
        MinGap = 0.11,
        Pair = true,
        Ghost = 0.5,
        RunMax = 7,
        RunMaxSec = 0.26,
        Rolls = true,
        HoldMin = 1
    }, {
        Id = "Rhythm",
        MinGap = 0.15,
        Repeat = 0.3,
        Pair = true,
        RunQ = 0.34,
        RunSec = 0.2,
        RunCell = 2,
        Ghost = 0.6,
        RunMax = 3,
        RunMaxSec = 0.3,
        Rolls = true,
        HoldMin = 1.25
    }, {
        Id = "Beat",
        MinGap = 0.24,
        SwingGap = 0.25,
        Repeat = 0.6,
        Pair = true,
        RunQ = 0.34,
        RunSec = 0.2,
        RunCell = 2,
        Ghost = 0.6,
        RunMax = 2,
        RunMaxSec = 0.3,
        Rolls = true,
        HoldMin = 1.25
    }, {
        Id = "Phrase",
        MinGap = 0.45,
        CellSec = 0.75,
        Repeat = 1.2,
        Pair = true,
        RunQ = 0.5,
        RunSec = 0.3,
        RunCell = 2,
        Ghost = 0.6,
        Rolls = true,
        HoldMin = 1.5
    } };
local u3 = { { 3, 4, 2 }, { 3, 4, 1 }, { 2, 1, 4 }, { 2, 1, 3 } };
local u4 = {
    Cap = 5,
    Borrow = 2,
    Soft = 0.75,
    Rows = { {
            Lanes = 2,
            Most = 3,
            Sec = 0.2
        }, {
            Lanes = 2,
            Most = 6,
            Sec = 0.4
        }, {
            Lanes = 3,
            Most = 3,
            Sec = 0.5
        } },
    Hand = {
        Most = 12,
        Sec = 0.3
    },
    One = {
        Share = 0.16,
        Room = 0.16
    },
    Chord = {
        Share = 0.18,
        Room = 0.2,
        Room3 = 0.3
    },
    Piano = {
        Share = 0.2,
        Room = 0.14,
        Room3 = 0.3
    },
    Kit = {
        Share = 0.2,
        Room = 0.14
    },
    Perc = {
        Share = 0.16,
        Room = 0.14
    }
};
local u5 = {
    {
        Id = "Beginner",
        Merges = 4,
        Rolls = true,
        Phrase = true,
        Slur = true,
        MaxLanes = 1,
        HoldMin = 1.5,
        Expr = 0,
        ExprGap = 0,
        AnyLaneCap = true,
        Pulse = { {
                Gap = 0.25,
                Rest = 1.25
            }, {
                Gap = 0.45,
                Near = 0.75,
                Rest = 2.5
            } }
    },
    {
        Id = "Easy",
        Merges = 3,
        Rolls = true,
        Phrase = true,
        Slur = true,
        MaxLanes = 1,
        HoldMin = 1.25,
        Expr = 0.15,
        ExprGap = 12,
        AnyLaneCap = true,
        Pulse = { {
                Gap = 0.25,
                Rest = 1.25
            } }
    },
    {
        Id = "Hard",
        Merges = 2,
        Below = 3,
        Rolls = true,
        Phrase = true,
        Slur = true,
        MaxLanes = 2,
        Chords = 0.3,
        HoldMin = 1.25,
        Expr = 0.45,
        ExprGap = 6,
        AnyLaneCap = true,
        Passes = {
            u2[1],
            {
                Id = "RhythmHard",
                MinGap = 0.13,
                Repeat = 0.26,
                Pair = true,
                RunQ = 0.3,
                RunSec = 0.2,
                RunCell = 1.5,
                Ghost = 0.6,
                RunMax = 4,
                RunMaxSec = 0.3,
                Rolls = true,
                HoldMin = 1.25
            }
        },
        Play = {
            Rate = 6,
            Jack = 0.2,
            Room = 0.2
        },
        Sync = {
            Run = 0.2,
            Both = 1
        }
    },
    {
        Id = "Virtuoso",
        Merges = 0,
        MaxLanes = 2,
        Chords = 0.75,
        AccChords = true,
        HoldMin = 0.9,
        Expr = 1,
        ExprGap = 2.5,
        Split = 0.05,
        Gap = 0.07,
        TrillGap = 0.085,
        Play = {
            Rate = 7,
            Jack = 0.15,
            Room = 0.15,
            Gap = 0.085
        },
        Sync = {
            Run = 0.2,
            Both = 1
        }
    },
    {
        Id = "Legend",
        Merges = 0,
        MaxLanes = 3,
        Chords = 1,
        Double = 0.42,
        HoldMin = 0.9,
        Expr = 1,
        ExprGap = 2.5,
        Split = 0.05,
        Gap = 0.07,
        TrillGap = 0.085,
        Play = {
            Rate = 9,
            Jack = 0.125,
            Room = 0.14,
            Room3 = 0.5
        },
        Sync = {
            Run = 0.2,
            Off = 2,
            Both = 1
        },
        More = u4
    }
};
local u6 = {
    Fall = 0.7,
    Doit = 0.7,
    Gliss = 0.8,
    Bend = 0.35,
    Vibrato = 0.35
};
local u7 = {
    Fall = -1,
    Bend = -1,
    Doit = 1
};
u1.Rules = u5;
u1.Merges = u2;

function u1.SimpleRhythm(p8: number, p9: number?) -- Line: 261
    local v10 = p8 % 1;

    if v10 < 0.06 or v10 > 0.94 then
        return true;
    end;

    if v10 < 0.44 or v10 > 0.7266666666666666 then
        return false;
    end;

    local v11;

    if p9 == nil then
        v11 = false;
    else
        local v12 = p9 - (math.floor(p8) + 1);
        v11 = math.abs(v12) < 0.06;
    end;

    return v11;
end;

local u13 = {
    Kick = 1,
    HatPedal = 1,
    Snare = 2,
    SnareGhost = 2,
    CrossStick = 2,
    BrushTap = 2,
    HatClosed = 3,
    HatOpen = 3,
    TomHigh = 3,
    TomMid = 3,
    Ride = 4,
    RideBell = 4,
    Crash = 4,
    BrushSweep = 4,
    TomFloor = 4
};
u1.DrumLanes = u13;
local u14 = {
    Crash = 5,
    Snare = 4,
    Kick = 4,
    TomHigh = 3,
    TomMid = 3,
    TomFloor = 3,
    Ride = 2.5,
    RideBell = 2.5,
    CrossStick = 2.5,
    HatOpen = 2,
    HatClosed = 1.5,
    BrushTap = 2,
    BrushSweep = 1.5,
    HatPedal = 1,
    SnareGhost = 0.8
};

local function reflect(p15) -- Line: 290
    while p15 > 4 or p15 < 1 do
        if p15 > 4 then
            p15 = 8 - p15;
        else
            p15 = 2 - p15;
        end;
    end;

    return p15;
end;

local function moments(p16) -- Line: 303
    local v17 = nil;
    local v18 = {};

    for _, v in p16 do
        if not (v.ci or v.bg) then
            if v17 and math.abs(v.b - v17.b) < 0.001 then
                table.insert(v17.ev, v);
            else
                v17 = {
                    b = v.b,
                    q = v.q or v.b,
                    ev = { v }
                };
                table.insert(v18, v17);
            end;
        end;
    end;

    for _, v in v18 do
        local b = v.b;
        local v19 = v;
        local v20 = 0;
        local v21 = 0;
        local v22 = false;
        local v23 = false;

        for _, v2 in v.ev do
            v20 = math.max(v20, v2.v or 0.7);
            v21 = math.max(v21, v2.d or 0);
            v22 = v22 or v2.acc == true;
            v23 = v23 or v2.solo == true;
            b = math.max(b, v2.b + (v2.d or 0));
        end;

        v19.v = v20;
        v19.d = v21;
        v19.acc = v22;
        v19.solo = v23;
        v19.endB = b;
    end;

    return v18;
end;

local function findRolls(p24) -- Line: 335
    local v25 = 1;
    local v26 = {};
    local v27 = {};

    while v25 <= #p24 do
        local v28 = p24[v25];
        local v29;

        if #v28.ev == 1 then
            v29 = not v28.silent and v28.ev[1].h;
        else
            v29 = false;
        end;

        local v30;

        if v29 then
            v30 = v25;

            while v25 + 1 <= #p24 and (#p24[v25 + 1].ev == 1 and (p24[v25 + 1].ev[1].h == v29 and (p24[v25 + 1].b - p24[v25].b <= 0.26 and (not p24[v25 + 1].silent and p24[v25 + 1].own == v28.own)))) do
                v25 = v25 + 1;
            end;
        else
            v30 = v25;
        end;

        if v25 - v30 + 1 >= 6 then
            table.insert(v26, {
                From = v30,
                To = v25
            });

            for i = v30, v25 do
                v27[i] = #v26;
                local _ = i;
            end;

            v25 = v25 + 1;
        else
            v25 = v30 + 1;
        end;
    end;

    return v27, v26;
end;

local function writtenFor(p31, p32, p33) -- Line: 381
    if p33.Kind == "Trade" and (p32 == "DRUMS" and (p31.Chair ~= "DRUMS" and p31.Partner ~= "DRUMS")) then
        return true;
    end;

    local v34 = p31.Mode or "Written";

    if p32 == p31.Partner then
        v34 = p31.PartnerMode or v34;
    end;

    return v34 ~= "Improv";
end;

function u1.ImprovLeadIns(p35, p36) -- Line: 396
    -- upvalues: u1 (copy)
    local SecPerBeat = p35.SecPerBeat;
    local v37 = u1.IMPROV_LEAD_IN / (p35.ChartSpb or SecPerBeat);
    local v38 = {};

    for _, v in u1.ImprovWindows(p35, p36) do
        local v39 = v;

        for _, v2 in { v.SlotStart, v.StartBeat } do
            table.insert(v38, {
                StartBeat = v2 - v37,
                EndBeat = v2,
                StartT = (v2 - v37) * SecPerBeat,
                EndT = v2 * SecPerBeat,
                Slot = v39.Slot
            });
        end;
    end;

    table.sort(v38, function(p40, p41) -- Line: 405
        return p40.StartBeat < p41.StartBeat;
    end);

    return v38;
end;

function u1.SoloLayout(p42, p43) -- Line: 411
    -- upvalues: u1 (copy), SoloCast (copy), Arranger (copy)
    local SecPerBeat = p42.SecPerBeat;
    local math_ceil_ret = math.ceil(u1.REJOIN_GRACE / (p42.ChartSpb or SecPerBeat) - 1e-6);
    local math_max_ret = math.max(1, math_ceil_ret);
    local v44 = {};
    local u45 = {};
    local u46 = {};

    for i, v in p42.Assignments or {} do
        local v47 = p42.Slots and p42.Slots[i];

        if v47 and (type(v) == "table" and SoloCast.IsSealed(v)) then
            local StartBeat = v47.StartBeat;
            local EndBeat = v47.EndBeat;
            table.insert(u45, {
                StartBeat = StartBeat,
                EndBeat = EndBeat,
                StartT = StartBeat * SecPerBeat,
                EndT = EndBeat * SecPerBeat,
                Slot = i,
                Featured = {}
            });
        else
            local v48;

            if v47 then
                if type(v) == "table" then
                    v48 = v.Chair and Arranger.TurnPlan(p42, i, v);
                else
                    v48 = false;
                end;
            else
                v48 = v47;
            end;

            if v48 then
                local v49 = v;
                local u50 = i;
                local v51 = {};
                local v52 = {};
                local u53 = {};

                for _, v2 in v48.Turns do
                    local v54 = v2.Roles[p43];

                    if v54 then
                        table.insert(v51, {
                            StartBeat = v2.StartBeat - (v2.Pickup[p43] or 0),
                            EndBeat = v2.EndBeat,
                            Slot = u50,
                            Role = v54
                        });
                    end;

                    for i2, v3 in v2.Roles do
                        if v3 ~= "Comp" and not v52[i2] then
                            v52[i2] = true;
                            table.insert(u53, i2);
                        end;
                    end;
                end;

                table.sort(u53);
                table.sort(v51, function(p55, p56) -- Line: 441
                    return p55.StartBeat < p56.StartBeat;
                end);
                local v57;

                if v47.Kind == "Trade" and (p43 == "DRUMS" and (v49.Chair ~= "DRUMS" and v49.Partner ~= "DRUMS")) then
                    v57 = true;
                else
                    local v58 = v49.Mode or "Written";

                    if p43 == v49.Partner then
                        v58 = v49.PartnerMode or v58;
                    end;

                    v57 = v58 ~= "Improv";
                end;

                local StartBeat = v47.StartBeat;

                local function gap(p59, p60) -- Line: 446
                    -- upvalues: u45 (copy), SecPerBeat (copy), u50 (copy), u53 (copy)
                    if p59 + 1e-6 < p60 then
                        table.insert(u45, {
                            StartBeat = p59,
                            EndBeat = p60,
                            StartT = p59 * SecPerBeat,
                            EndT = p60 * SecPerBeat,
                            Slot = u50,
                            Featured = u53
                        });
                    end;
                end;

                local function grace(p61) -- Line: 451
                    -- upvalues: u46 (copy), math_max_ret (copy), SecPerBeat (copy), u50 (copy)
                    table.insert(u46, {
                        StartBeat = p61,
                        EndBeat = p61 + math_max_ret,
                        StartT = p61 * SecPerBeat,
                        EndT = (p61 + math_max_ret) * SecPerBeat,
                        Slot = u50
                    });
                end;

                local v62 = false;

                for _, v2 in v51 do
                    local math_min_ret = math.min(v2.StartBeat, v47.EndBeat);

                    if StartBeat + 1e-6 < math_min_ret then
                        table.insert(u45, {
                            StartBeat = StartBeat,
                            EndBeat = math_min_ret,
                            StartT = StartBeat * SecPerBeat,
                            EndT = math_min_ret * SecPerBeat,
                            Slot = u50,
                            Featured = u53
                        });
                    end;

                    StartBeat = math.max(StartBeat, v2.EndBeat);

                    if v57 and v2.Role ~= "Comp" then
                        table.insert(v44, v2);
                    end;

                    if not v57 or v2.Role ~= "Comp" then
                        local EndBeat = v2.EndBeat;
                        table.insert(u46, {
                            StartBeat = EndBeat,
                            EndBeat = EndBeat + math_max_ret,
                            StartT = EndBeat * SecPerBeat,
                            EndT = (EndBeat + math_max_ret) * SecPerBeat,
                            Slot = u50
                        });
                        v62 = true;
                    end;
                end;

                local EndBeat = v47.EndBeat;

                if StartBeat + 1e-6 < EndBeat then
                    table.insert(u45, {
                        StartBeat = StartBeat,
                        EndBeat = EndBeat,
                        StartT = StartBeat * SecPerBeat,
                        EndT = EndBeat * SecPerBeat,
                        Slot = u50,
                        Featured = u53
                    });
                end;

                if v62 and v47.EndBeat > (v51[#v51] and v51[#v51].EndBeat or (-1 / 0)) + 0.001 then
                    local EndBeat2 = v47.EndBeat;
                    table.insert(u46, {
                        StartBeat = EndBeat2,
                        EndBeat = EndBeat2 + math_max_ret,
                        StartT = EndBeat2 * SecPerBeat,
                        EndT = (EndBeat2 + math_max_ret) * SecPerBeat,
                        Slot = u50
                    });
                end;
            end;
        end;
    end;

    local function byStart(p63, p64) -- Line: 473
        return p63.StartBeat < p64.StartBeat;
    end;

    table.sort(v44, byStart);
    table.sort(u45, byStart);
    table.sort(u46, byStart);

    return v44, u45, u46;
end;

local function windowAt(p65, p66) -- Line: 482
    for _, v in p65 do
        if v.StartBeat - 0.001 <= p66 and p66 < v.EndBeat - 0.001 then
            return v;
        end;
    end;

    return nil;
end;

local function assignFlicks(u67) -- Line: 494
    -- upvalues: u1 (copy)
    for i, v in u67 do
        if v.Expr and v.Expr ~= "Vibrato" then
            local u68 = v.FlickT - u1.FLICK_EARLY - 0.1;
            local u69 = v.T + v.Hold + u1.FLICK_LATE + 0.1;

            local function free(p70) -- Line: 499
                -- upvalues: v (copy), u67 (copy), i (copy), u69 (copy), u68 (copy)
                if p70 < 1 or (p70 > 4 or p70 == v.Lane) then
                    return false;
                end;

                for i2, v2 in u67 do
                    if i2 ~= i and (v2.Lane == p70 and (v2.T <= u69 and u68 <= v2.T + v2.Hold)) then
                        return false;
                    end;
                end;

                return true;
            end;

            local v71 = v.FlickDir or 1;
            local v72;

            if free(v.Lane + v71) then
                v72 = v.Lane + v71;
            elseif free(v.Lane - v71) then
                v72 = v.Lane - v71;
            else
                v72 = nil;
            end;

            if v72 then
                v.Flick = v72;
            else
                v.Expr = nil;
                v.ExprEv = nil;
                v.ExprSemis = nil;
                v.FlickT = nil;
            end;
        end;

        v.FlickDir = nil;
    end;
end;

local function moreLanes(p73) -- Line: 529
    -- upvalues: u4 (copy), u1 (copy), u3 (copy)
    local Notes = p73.Notes;
    local Units = p73.Units;
    local Ms = p73.Ms;
    local Spb = p73.Spb;
    local v74 = u4[p73.Kind];
    local v75 = p73.Kind == "Kit" and true or p73.Kind == "Perc";
    local u76 = { {}, {}, {}, {} };
    local u77 = {};
    local u78 = {};
    local u79 = { 1, 1, 1, 1 };

    for _, v in Notes do
        table.insert(u76[v.Lane], v);

        if v.Flick then
            table.insert(u77, {
                Lane = v.Flick,
                From = v.FlickT - u1.FLICK_EARLY - 0.1,
                To = v.T + v.Hold + u1.FLICK_LATE + 0.1
            });
        end;
    end;

    local v80 = {};

    for _, v in Units do
        table.insert(v80, Ms[v.First].v);
    end;

    table.sort(v80);
    local v81 = #v80 <= 0 and 0.7 or v80[math.floor((#v80 + 1) / 2)];
    local u82 = { 0, 0 };
    local u83 = { (-1 / 0), (-1 / 0) };

    local function handRow(p84, p85, p86) -- Line: 555
        -- upvalues: u83 (copy), u4 (ref), u82 (copy), Notes (copy)
        local v87;

        if p85 - u83[p84] < u4.Hand.Sec - 1e-6 then
            v87 = u82[p84] + 1;
        else
            v87 = 1;
        end;

        while v87 <= u4.Hand.Most and (Notes[p86] and Notes[p86].T - p85 < u4.Hand.Sec - 1e-6) do
            if Notes[p86].T > p85 + 1e-6 and Notes[p86].Lane <= 2 == (p84 == 1) then
                v87 = v87 + 1;
                p85 = Notes[p86].T;
            end;

            p86 = p86 + 1;
        end;

        return v87;
    end;

    local v88 = {};
    local v89 = 0.5;
    local v90 = 0;
    local v91 = {};
    local v92 = {};

    for i, v in Units do
        local v93 = p73.FirstOf[i];
        local v94 = (p73.FirstOf[i + 1] or #Notes + 1) - 1;
        local v95 = Notes[v93];
        local v96 = v94 - v93 + 1;
        local v97 = Ms[v.First];
        local T = v95.T;
        local Hold = v95.Hold;
        local v98 = v;
        local v99 = i;
        local u100 = {};

        for i2 = v93, v94 do
            u100[Notes[i2].Lane] = true;
            local _ = i2;
        end;

        for i2, v2 in u76 do
            local v101 = v2;
            local v102 = i2;

            while v101[u79[v102]] and v101[u79[v102]].T <= T + 1e-6 do
                u79[v102] = u79[v102] + 1;
            end;
        end;

        v89 = math.min(u4.Cap, v89 + v96 * v74.Share);
        local v103 = Units[v99 - 1];
        local v104 = Units[v99 + 1];
        local v105 = not v103 and (1 / 0) or T - Ms[v103.First].b * Spb;
        local v106 = not v104 and (1 / 0) or Ms[v104.First].b * Spb - T;
        local v107 = v98.Want or {};
        local v108 = v98.Tones or 1;
        local v109;

        if v95.Expr == nil and v98.Trill == nil then
            v109 = v97.acc or v97.v >= u4.Soft * v81 - 1e-6;
        else
            v109 = false;
        end;

        local v110;

        if v96 == 1 then
            if v109 then
                v109 = math.min(v105, v106) >= v74.Room - 1e-6;
            end;

            if v75 then
                v110 = #v107 >= 2;
            else
                v110 = v108 >= 2;
            end;
        else
            if v109 then
                if v96 == 2 and (v74.Room3 ~= nil and v108 >= 2) then
                    v109 = math.min(v105, v106) >= v74.Room3 - 1e-6;
                else
                    v109 = false;
                end;
            end;

            v110 = v108 >= 3;
            local v111;

            if p73.Sync then
                v111 = p73.Sync.Off;
            else
                v111 = nil;
            end;

            if v111 and v111 <= v96 then
                local v112;

                if v104 then
                    v112 = Ms[v104.First].b;
                else
                    v112 = nil;
                end;

                if not u1.SimpleRhythm(v97.b, v112) then
                    v109 = false;
                end;
            end;
        end;

        for i2, v2 in u4.Rows do
            if v91[i2] == nil or v2.Sec - 1e-6 <= v105 then
                v91[i2] = 0;
            end;

            if v109 and v96 == v2.Lanes - 1 then
                local v113 = v91[i2] + 1;
                local v114 = v94 + 1;
                local v115 = v2.Lanes - 1;
                local v116 = v2;

                while v113 <= v116.Most and (Notes[v114] and (Notes[v114 + v115] and (Notes[v114 + v115].T <= Notes[v114].T + 1e-6 and Notes[v114].T - Notes[v114 - 1].T < v116.Sec - 1e-6))) do
                    v113 = v113 + 1;

                    while Notes[v114] and Notes[v114].T <= Notes[v114].T + 1e-6 do
                        v114 = v114 + 1;
                    end;
                end;

                if v113 <= v116.Most then
                    v109 = true;
                else
                    v109 = false;
                end;
            end;
        end;

        local v117 = nil;

        if v109 then
            local v118 = v94;
            local v119 = 0;

            while Notes[v94] and (v94 == v118 or Notes[v94].T < T + Hold - 1e-6) do
                local T2 = Notes[v94].T;

                while Notes[v94 + 1] and Notes[v94 + 1].T <= T2 + 1e-6 do
                    v94 = v94 + 1;
                end;

                local v120 = v96;

                for i2 = 1, 4 do
                    local v121 = u78[i2];
                    local v122;

                    if v121 and (not u100[i2] and v121.T + v121.Hold > T2 + 1e-6) then
                        v96 = v96 + 1;
                        v122 = i2;
                    else
                        v122 = i2;
                    end;
                end;

                for i2 = v118 + 1, v94 do
                    local v123;

                    if Notes[i2].T >= T2 - 1e-6 or Notes[i2].T + Notes[i2].Hold > T2 + 1e-6 then
                        v96 = v96 + 1;
                        v123 = i2;
                    else
                        v123 = i2;
                    end;
                end;

                v119 = math.max(v119, v96);
                v94 = v94 + 1;
                v96 = v120;
            end;

            local v124 = v97.acc and 2 or 0;
            local v125 = v97.q - math.floor(v97.q + 1e-6);

            if v125 < 0.05 or v125 > 0.95 then
                v124 = v124 + (math.floor(v97.q + 0.5) % p73.Meter == 0 and 1.5 or 1);
            elseif math.abs(v125 - 0.5) < 0.05 then
                v124 = v124 + 0.5;
            end;

            if v110 then
                v124 = v124 + 1.5;
            end;

            if v97.v >= v81 - 1e-6 then
                v124 = v124 + 0.5;
            end;

            if not v75 and v97.d >= 0.999999 then
                v124 = v124 + 0.5;
            end;

            if not v75 and (v103 and (v104 and (v98.Top > v103.Top and v98.Top >= v104.Top))) then
                v124 = v124 + 0.5;
            end;

            if v105 >= 0.6 or v106 >= 0.6 then
                v124 = v124 + 0.5;
            end;

            if v119 < 3 and math.max(2.5 - v124, 1 - u4.Borrow) <= v89 then
                local function v129(p126) -- Line: 666
                    -- upvalues: u78 (copy), u76 (copy), u79 (copy), u100 (copy), T (copy), Hold (copy), u77 (copy)
                    local v127 = u78[p126];
                    local v128 = u76[p126][u79[p126]];

                    if u100[p126] or v127 and (v127.Hold > 0 and v127.T + v127.Hold > T - 0.12 + 1e-6) or v128 and (Hold > 0 and v128.T < T + Hold + 0.12 - 1e-6) then
                        return false;
                    end;

                    for _, v2 in u77 do
                        if v2.Lane == p126 and (T <= v2.To and T + Hold >= v2.From) then
                            return false;
                        end;
                    end;

                    return true;
                end;

                local v130 = {};

                if v96 == 1 then
                    for _, v2 in v107 do
                        table.insert(v130, v2[1]);
                    end;

                    local v131;

                    if v95.Lane >= 3 then
                        v131 = v95.Lane - 2;
                    else
                        v131 = v95.Lane + 2;
                    end;

                    table.insert(v130, v131);

                    for _, v2 in u3[v95.Lane] do
                        table.insert(v130, v2);
                    end;
                else
                    local v132;

                    if v95.Lane == 1 or v95.Lane == 3 then
                        v132 = v95.Lane + 1;
                    else
                        v132 = v95.Lane - 1;
                    end;

                    table.insert(v130, v132);
                    table.insert(v130, 1);
                    table.insert(v130, 2);
                    table.insert(v130, 3);
                    table.insert(v130, 4);
                end;

                v94 = v118;

                for _, v2 in v130 do
                    if v129(v2) and (not v75 or v2 <= 2 ~= (v95.Lane <= 2)) then
                        local v133 = v2 <= 2 and 1 or 2;

                        if u100[v133 * 2 - 1] or u100[v133 * 2] or handRow(v133, T, v94 + 1) <= u4.Hand.Most then
                            v117 = v2;
                        else
                            v117 = nil;
                        end;

                        break;
                    end;

                    v118 = v94;
                    v94 = v118;
                end;
            else
                v94 = v118;
            end;
        end;

        v88[v99] = #v92 + 1;

        for i2, v2 in v91 do
            v91[i2] = v96 + (v117 and 1 or 0) < u4.Rows[i2].Lanes and 0 or v2 + 1;
        end;

        for i2 = 1, 2 do
            local v134 = i2 * 2 - 1;
            local v135 = i2 * 2;
            local v136;

            if u100[v134] or (u100[v135] or (v117 == v134 or v117 == v135)) then
                u82[i2] = T - u83[i2] >= u4.Hand.Sec - 1e-6 and 1 or u82[i2] + 1;
                u83[i2] = T;
                v136 = i2;
            else
                v136 = i2;
            end;
        end;

        if v96 > 1 or v117 then
            v90 = v90 + 1;
        end;

        for i2 = v93, v94 do
            local v137;

            if v96 > 1 or v117 then
                v137 = v90;
            else
                v137 = nil;
            end;

            Notes[i2].Chord = v137;
            u78[Notes[i2].Lane] = Notes[i2];
            table.insert(v92, Notes[i2]);
            local _ = i2;
        end;

        if v117 then
            v89 = v89 - 1;
            u78[v117] = {
                T = v95.T,
                B = v95.B,
                Lane = v117,
                Hold = Hold,
                Acc = v95.Acc,
                Chord = v90,
                Solo = v95.Solo,
                Ev = {}
            };
            table.insert(v92, u78[v117]);
        end;
    end;

    return v92, v88;
end;

local function pulsePass(u138, p139, p140, u141, p142, u143, u144) -- Line: 749
    local u145 = {};

    for _, v in u138 do
        u145[math.floor(v.q * 24 + 0.5)] = true;
    end;

    local function isStruck(p146) -- Line: 754
        -- upvalues: u145 (copy)
        local math_floor_ret = math.floor(p146 * 24 + 0.5);

        return (u145[math_floor_ret] or (u145[math_floor_ret - 1] or u145[math_floor_ret + 1])) == true;
    end;

    local v147 = (-1 / 0);
    local v148 = {};

    for i, v in u138 do
        local v149;

        if i == 1 then
            v149 = 0;
        elseif u141 then
            v149 = v.b - u138[i - 1].b - 0.5;
        else
            v149 = v.b - v147;
        end;

        v148[i] = (v148[i - 1] or 0) + (v149 > 1.9 and 6 or (v149 > 0.7 and 1 or 0));
        v147 = math.max(v147, v.endB);
    end;

    local function lowest(p150) -- Line: 766
        local v151 = (1 / 0);

        for _, v in p150.ev do
            v151 = math.min(v151, v.p or (1 / 0));
        end;

        return v151;
    end;

    local function newBass(p152) -- Line: 773
        -- upvalues: u141 (copy), u138 (copy)
        if u141 then
            for _, v in u138[p152].ev do
                if v.h == "Kick" or v.h == "Crash" then
                    return true;
                end;
            end;

            return false;
        end;

        local v153 = (1 / 0);

        for _, v in u138[p152].ev do
            v153 = math.min(v153, v.p or (1 / 0));
        end;

        local v154 = (1 / 0);

        for _, v in u138[p152 - 1].ev do
            v154 = math.min(v154, v.p or (1 / 0));
        end;

        return v153 <= v154 - 12;
    end;

    local v155 = 1;

    local function weight(p156) -- Line: 784
        -- upvalues: u138 (copy), u143 (copy), u145 (copy), u141 (copy), newBass (copy), u144 (copy)
        local v157 = u138[p156];
        local math_floor_ret = math.floor(v157.q + 0.5);
        local v158 = -0.5;

        if p156 > 1 and v157.q - u138[p156 - 1].q < 0.05 then
            v158 = -0.5;
        elseif math.abs(v157.q - math_floor_ret) < 0.05 then
            local v159 = math_floor_ret % u143;
            v158 = v159 == 0 and 5 or (v159 * 2 == u143 and 3.5 or 3);
        else
            local math_floor_ret2 = math.floor(v157.q);
            local v160 = v157.q - math_floor_ret2;

            if math.abs(v160 - 0.75) < 0.05 then
                local math_floor_ret3 = math.floor((math_floor_ret2 + 1) * 24 + 0.5);
                v158 = (u145[math_floor_ret3] or (u145[math_floor_ret3 - 1] or u145[math_floor_ret3 + 1])) ~= true and (p156 == 1 or (v157.q - u138[p156 - 1].q > 0.3 or not u141 and v157.d >= 0.4) or newBass(p156)) and 2 or v158;
            else
                local math_floor_ret3 = math.floor(math_floor_ret2 * 24 + 0.5);

                if (u145[math_floor_ret3] or (u145[math_floor_ret3 - 1] or u145[math_floor_ret3 + 1])) ~= true then
                    local math_floor_ret4 = math.floor((math_floor_ret2 - 0.25) * 24 + 0.5);

                    if (u145[math_floor_ret4] or (u145[math_floor_ret4 - 1] or u145[math_floor_ret4 + 1])) ~= true then
                        v158 = math.abs(v160 - 0.5) < 0.05 and 1.5 or (math.abs(v160 - 0.25) < 0.05 and 1 or v158);
                    end;
                end;
            end;
        end;

        if v157.acc then
            v158 = v158 + 1.5;
        end;

        if not u141 and v157.d >= 0.999999 then
            v158 = v158 + 0.75;
        end;

        if u141 and (not v157.acc and v157.v < 0.6 * u144) then
            v158 = v158 - 1;
        end;

        return v158;
    end;

    local v161 = {};

    while true do
        if v155 > #p139 then
            return v161;
        end;

        local v162 = v155;

        while v155 < #p139 and p139[v155 + 1].Seg == p139[v162].Seg do
            v155 = v155 + 1;
        end;

        local v163 = {
            [v162] = weight(p139[v162].First)
        };
        local v164 = {};

        for i = v162 + 1, v155 do
            local v165 = p139[i];
            local v166 = u138[v165.First];
            local v167 = i;
            local v168 = false;

            for i2 in v165.Rolls do
                v168 = v168 or p139[v167 - 1].Rolls[i2] == true;
            end;

            if not v168 then
                local v169 = weight(v165.First);

                for i2 = v167 - 1, v162, -1 do
                    local v170 = u138[p139[i2].First];
                    local v171 = (v166.b - v170.b) * p142;
                    local v172;

                    if v163[i2] and p140.Gap - 1e-6 <= v171 then
                        local v173 = v163[i2] + v169 - (v148[v165.First - 1] - v148[p139[i2].First]) * p140.Rest - (p140.Near and v171 < p140.Near - 1e-6 and 4 or 0);

                        if v163[v167] == nil or v163[v167] < v173 then
                            v163[v167] = v173;
                            v164[v167] = i2;
                        end;

                        if v166.b - v170.b > 16 then
                            break;
                        end;

                        v172 = i2;
                    else
                        v172 = i2;
                    end;
                end;
            end;
        end;

        local v174 = (-1 / 0);

        for i = v162, v155 do
            local v175;

            if v163[i] then
                local v176 = v163[i] - (v148[p139[v155].Last] - v148[p139[i].First]) * p140.Rest;

                if v174 < v176 then
                    v162 = i;
                    v175 = v162;
                    v174 = v176;
                    local v177 = v162;
                    v162 = v175;
                    v177 = v175;
                    v175 = v162;
                else
                    v175 = i;
                end;
            else
                v175 = i;
            end;
        end;

        local v178 = {};

        while v162 do
            table.insert(v178, 1, v162);
            v162 = v164[v162];
        end;

        for i, v in v178 do
            local v179;

            if v178[i + 1] then
                v179 = v178[i + 1] - 1;
            else
                v179 = v155;
            end;

            local v180 = {
                N = 0,
                First = p139[v].First,
                Last = p139[v179].Last,
                Seg = p139[v].Seg,
                Rolls = {}
            };

            for i2 = v, v179 do
                v180.N = v180.N + p139[i2].N;
                local _ = i2;

                for i3 in p139[i2].Rolls do
                    v180.Rolls[i3] = true;
                end;
            end;

            table.insert(v161, v180);
        end;

        v155 = v155 + 1;
    end;
end;

function u1.AtTempo(p181, p182) -- Line: 890
    if type(p182) ~= "number" or p182 == 1 then
        return p181;
    end;

    local table_clone_ret = table.clone(p181.Song);
    table_clone_ret.BPM = math.floor(table_clone_ret.BPM * p182 + 0.5);
    local table_clone_ret2 = table.clone(p181);
    local BPM = table_clone_ret.BPM;
    table_clone_ret2.Song = table_clone_ret;
    table_clone_ret2.BPM = BPM;
    table_clone_ret2.ChartSpb = p181.ChartSpb or p181.SecPerBeat;
    table_clone_ret2.SecPerBeat = 60 / table_clone_ret.BPM;

    return table_clone_ret2;
end;

local function stretched(p183, p184, p185) -- Line: 905
    -- upvalues: u1 (copy), u6 (copy)
    local table_clone_ret = table.clone(p183);
    table_clone_ret.SecPerBeat = p183.ChartSpb;
    table_clone_ret.ChartSpb = nil;
    local v186 = u1.Build(table_clone_ret, p184, p185);
    local SecPerBeat = p183.SecPerBeat;
    local v187 = SecPerBeat / p183.ChartSpb;

    for _, v in v186.Notes do
        v.T = v.B * SecPerBeat;
        v.Hold = v.Hold * v187;

        if v.FlickT then
            v.FlickT = v.T + v.Hold * (u6[v.Expr] or 0.7);
        end;
    end;

    v186.EndT = p183.EndBeat * SecPerBeat;
    local v188, v189, v190 = u1.SoloLayout(p183, p184);
    v186.SoloTurns = v188;
    v186.Silent = v189;
    v186.Rejoin = v190;
    v186.Improv = u1.ImprovWindows(p183, p184);

    return v186;
end;

function u1.Build(u191, p192, p193) -- Line: 926
    -- upvalues: stretched (copy), Timing (copy), u5 (copy), Instruments (copy), moments (copy), u1 (copy), u14 (copy), findRolls (copy), TempoMap (copy), pulsePass (copy), u2 (copy), u3 (copy), u13 (copy), u7 (copy), u6 (copy), assignFlicks (copy), moreLanes (copy)
    if u191.ChartSpb and u191.ChartSpb ~= u191.SecPerBeat then
        return stretched(u191, p192, p193);
    end;

    local v194 = Timing.DifficultyIndex(p193);
    local v195 = u5[v194];
    local v196 = u191.Parts[p192];
    local v197 = Instruments.Get(v196.Instrument);
    local u198 = v197.Kit == true;
    local SecPerBeat = u191.SecPerBeat;
    local u199 = moments(v196.Events);
    local v200, u201, v202 = u1.SoloLayout(u191, p192);
    local u203 = u1.ImprovLeadIns(u191, p192);

    for _, v in u199 do
        local b = v.b;
        local v204 = v;
        local v205 = nil;

        for _, v2 in v200 do
            if v2.StartBeat - 0.001 <= b and b < v2.EndBeat - 0.001 then
                v205 = v2;
                break;
            end;
        end;

        v204.own = v205;
        local v206;

        if v204.own == nil then
            local b2 = v204.b;
            v206 = true;
            local v207 = nil;

            for _, v2 in u201 do
                if v2.StartBeat - 0.001 <= b2 and b2 < v2.EndBeat - 0.001 then
                    v207 = v2;
                    break;
                end;
            end;

            if v207 == nil then
                local b3 = v204.b;
                v206 = true;
                local v208 = nil;

                for _, v2 in v202 do
                    if v2.StartBeat - 0.001 <= b3 and b3 < v2.EndBeat - 0.001 then
                        v208 = v2;
                        break;
                    end;
                end;

                if v208 == nil then
                    local b4 = v204.b;
                    local v209 = nil;

                    for _, v2 in u203 do
                        if v2.StartBeat - 0.001 <= b4 and b4 < v2.EndBeat - 0.001 then
                            v209 = v2;
                            break;
                        end;
                    end;

                    if v209 == nil then
                        v206 = false;
                    else
                        v206 = true;
                    end;
                end;
            end;
        else
            v206 = false;
        end;

        v204.silent = v206;
    end;

    local v210 = {};

    for _, v in u199 do
        if u198 then
            local v211 = v;
            local v212 = -1;
            local v213 = nil;

            for _, v2 in v.ev do
                local v214 = (u14[v2.h] or 1) * (0.4 + (v2.v or 0.7));

                if v2.h and v212 < v214 then
                    v213 = v2.h;
                    v212 = v214;
                end;
            end;

            v211.sig = v213 or "?";

            if not v211.silent then
                table.insert(v210, v211.v);
            end;
        else
            local v215 = {};

            for _, v2 in v.ev do
                if v2.p and not table.find(v215, v2.p) then
                    table.insert(v215, v2.p);
                end;
            end;

            table.sort(v215);
            v.sig = table.concat(v215, ",");
        end;
    end;

    table.sort(v210);
    local u216 = #v210 <= 0 and 0.7 or v210[math.floor((#v210 + 1) / 2)];
    local u217, v218;

    if u198 then
        u217, v218 = findRolls(u199);
    else
        v218 = {};
        u217 = {};
    end;

    local u219 = u198 or v197.Family == "Piano";
    local u220;

    if u219 then
        u220 = v195.Play;
    else
        u220 = nil;
    end;

    local v221;

    if u219 or v197.Mono then
        v221 = nil;
    else
        v221 = v195.Sync;
    end;

    local function baseUnits(p222) -- Line: 989
        -- upvalues: u199 (copy), u198 (copy), SecPerBeat (copy), u217 (ref)
        local v223 = nil;
        local v224 = 0;
        local v225 = {};

        for i, v in u199 do
            if v.silent then
                v223 = nil;
            else
                local v223, v224;
                local v226 = 0;

                while true do
                    if v226 == 0 then
                        v226 = -1;

                        if v223 == nil and true or u199[v223].own ~= v.own then
                            v226 = 1;
                            continue;
                        end;

                        if not p222.Slur or (u198 or (not v.ev[1].leg or (v.b - u199[v223].b) * SecPerBeat >= 0.13)) then
                            v226 = 2;
                            continue;
                        end;

                        local v227 = v225[#v225];
                        local v228 = v227.N + 1;
                        v227.Last = i;
                        v227.N = v228;
                        v223 = i;
                        v226 = 3;
                        continue;
                    elseif v226 == 1 then
                        v226 = -1;
                        v224 = v224 + 1;
                        v226 = 2;
                        continue;
                    elseif v226 == 2 then
                        v226 = -1;
                        table.insert(v225, {
                            N = 1,
                            First = i,
                            Last = i,
                            Seg = v224,
                            Rolls = u217[i] and {
                                [u217[i]] = true
                            } or {}
                        });
                        v223 = i;
                        v226 = 3;
                        continue;
                    elseif v226 == 3 then
                        v226 = -1;
                        break;
                    else
                        break;
                    end;
                end;
            end;
        end;

        return v225;
    end;

    local Tempo = u191.Tempo;

    local function tooClose(p229, p230, p231) -- Line: 1016
        -- upvalues: SecPerBeat (copy), TempoMap (ref), Tempo (copy)
        local v232 = (p229.b - p230.b) * SecPerBeat;

        if p231 - 1e-6 <= v232 then
            return false;
        end;

        return v232 < p231 * 0.75 and true or (p229.q - p230.q) * SecPerBeat / TempoMap.RatioAt(Tempo, p230.q) < p231 - 1e-6;
    end;

    local function frac(p233) -- Line: 1023
        return p233 - math.floor(p233 + 1e-6);
    end;

    local function onBeat(p234) -- Line: 1026
        local v235 = p234 - math.floor(p234 + 1e-6);

        return v235 < 0.05 and true or v235 > 0.95;
    end;

    local function isPair(p236, p237, p238) -- Line: 1032
        -- upvalues: u199 (copy), SecPerBeat (copy)
        if p236.N ~= 1 or p237.N ~= 1 then
            return false;
        end;

        local v239 = u199[p236.First];
        local v240 = u199[p237.First];
        local q = v239.q;

        if q - math.floor(q + 1e-6) <= 0.05 then
            local q2 = v240.q;
            local v241 = q2 - math.floor(q2 + 1e-6) - 0.5;

            if math.abs(v241) <= 0.1 and (not v240.acc and v240.d <= 0.6) then
                if math.floor(v239.q + 1e-6) == math.floor(v240.q + 1e-6) and (v240.b - v239.b) * SecPerBeat <= 0.3 then
                    return not (p238 and (p238.Seg == p237.Seg and (u199[p238.First].b - v240.b) * SecPerBeat < 0.26));
                end;

                return false;
            end;
        end;

        return false;
    end;

    local function merge(p242, u243, p244) -- Line: 1051
        -- upvalues: SecPerBeat (copy), u199 (copy), TempoMap (ref), Tempo (copy), u198 (copy), isPair (copy), u216 (copy)
        local v245 = u243.CellSec and (u243.CellSec / SecPerBeat > 1.500000001 and 2 or 1) or 0;

        local function quickStart(p246, p247) -- Line: 1058
            -- upvalues: u243 (copy), SecPerBeat (ref)
            local v248;

            if u243.RunMax == nil or p247.q - p246.q > 0.501 then
                v248 = false;
            else
                v248 = (p247.b - p246.b) * SecPerBeat < u243.RunMaxSec;
            end;

            return v248;
        end;

        local v249 = {};
        local v250 = nil;

        for i, v in p242 do
            local v251 = false;
            local v252;

            if p244 and p244[v.First] then
                local v253 = v249[#v249 - 1];

                if v250 and (v250.Seg == v.Seg and not (p244[v250.First] or (not v253 or v253.Seg ~= v250.Seg))) then
                    local v254 = u199[v.First];
                    local v255 = u199[v250.First];
                    local MinGap = u243.MinGap;
                    local v256 = (v254.b - v255.b) * SecPerBeat;
                    local v257;

                    if MinGap - 1e-6 <= v256 then
                        v257 = false;
                    else
                        v257 = v256 < MinGap * 0.75 and true or (v254.q - v255.q) * SecPerBeat / TempoMap.RatioAt(Tempo, v255.q) < MinGap - 1e-6;
                    end;

                    if v257 then
                        v253.Last = v250.Last;
                        v253.N = v253.N + v250.N;
                        v252 = v;

                        for i2 in v250.Rolls do
                            v253.Rolls[i2] = true;
                        end;

                        table.remove(v249);
                        v250 = v253;
                    else
                        v252 = v;
                    end;
                else
                    v252 = v;
                end;
            elseif v250 and v250.Seg == v.Seg then
                local v258 = u199[v.First];
                local v259 = u199[v250.First];
                local v260 = u199[v250.Last];
                local v261 = i;
                v252 = v;
                local v262 = false;

                for i2 in v.Rolls do
                    if v250.Rolls[i2] then
                        v262 = true;
                    end;
                end;

                local v263 = v258.acc or not u198 and v258.d >= u243.HoldMin - 1e-6;
                local v264, v265, v266, v267, v268;

                if u243.MinGap > 0 then
                    local MinGap = u243.MinGap;
                    local v269 = (v258.b - v259.b) * SecPerBeat;
                    local v270;

                    if MinGap - 1e-6 <= v269 then
                        v270 = false;
                    else
                        v270 = v269 < MinGap * 0.75 and true or (v258.q - v259.q) * SecPerBeat / TempoMap.RatioAt(Tempo, v259.q) < MinGap - 1e-6;
                    end;

                    if v270 then
                        v251 = true;
                    elseif u243.SwingGap then
                        v264 = v258.q;
                        v265 = v264 - math.floor(v264 + 1e-6);

                        if v265 < 0.05 and true or v265 > 0.95 then
                            v266 = v259.q;
                            v267 = v266 - math.floor(v266 + 1e-6);

                            if v267 < 0.05 and true or v267 > 0.95 or (v258.b - v259.b) * SecPerBeat >= u243.SwingGap - 1e-6 then
                                if u243.Rolls and v262 then
                                    v251 = true;
                                elseif v263 then
                                    v251 = false;
                                elseif v245 > 0 and math.floor(v258.q / v245 + 1e-6) == math.floor(v259.q / v245 + 1e-6) or (u243.Repeat and (v258.sig == v260.sig and (v258.b - v259.b) * SecPerBeat < u243.Repeat - 1e-6) or (u243.Pair and isPair(v250, v252, p242[v261 + 1]) or (u243.RunQ and (v258.q - v260.q <= u243.RunQ + 0.001 and ((v258.b - v260.b) * SecPerBeat <= u243.RunSec + 1e-6 and v258.q - v259.q < u243.RunCell - 0.001)) or u243.Ghost and (u198 and (v252.N == 1 and not (v258.acc or (v258.v >= u243.Ghost * u216 or v258.b - v260.b > 1.000001))))))) then
                                    v251 = true;
                                else
                                    if u243.RunMax == nil or v258.q - v259.q > 0.501 then
                                        v268 = false;
                                    else
                                        v268 = (v258.b - v259.b) * SecPerBeat < u243.RunMaxSec;
                                    end;

                                    if v268 and v250.Run + 1 > u243.RunMax then
                                        v251 = true;
                                    end;
                                end;
                            else
                                v251 = true;
                            end;
                        elseif u243.Rolls and v262 then
                            v251 = true;
                        elseif v263 then
                            v251 = false;
                        elseif v245 > 0 and math.floor(v258.q / v245 + 1e-6) == math.floor(v259.q / v245 + 1e-6) or (u243.Repeat and (v258.sig == v260.sig and (v258.b - v259.b) * SecPerBeat < u243.Repeat - 1e-6) or (u243.Pair and isPair(v250, v252, p242[v261 + 1]) or (u243.RunQ and (v258.q - v260.q <= u243.RunQ + 0.001 and ((v258.b - v260.b) * SecPerBeat <= u243.RunSec + 1e-6 and v258.q - v259.q < u243.RunCell - 0.001)) or u243.Ghost and (u198 and (v252.N == 1 and not (v258.acc or (v258.v >= u243.Ghost * u216 or v258.b - v260.b > 1.000001))))))) then
                            v251 = true;
                        else
                            if u243.RunMax == nil or v258.q - v259.q > 0.501 then
                                v268 = false;
                            else
                                v268 = (v258.b - v259.b) * SecPerBeat < u243.RunMaxSec;
                            end;

                            if v268 and v250.Run + 1 > u243.RunMax then
                                v251 = true;
                            end;
                        end;
                    elseif u243.Rolls and v262 then
                        v251 = true;
                    elseif v263 then
                        v251 = false;
                    elseif v245 > 0 and math.floor(v258.q / v245 + 1e-6) == math.floor(v259.q / v245 + 1e-6) or (u243.Repeat and (v258.sig == v260.sig and (v258.b - v259.b) * SecPerBeat < u243.Repeat - 1e-6) or (u243.Pair and isPair(v250, v252, p242[v261 + 1]) or (u243.RunQ and (v258.q - v260.q <= u243.RunQ + 0.001 and ((v258.b - v260.b) * SecPerBeat <= u243.RunSec + 1e-6 and v258.q - v259.q < u243.RunCell - 0.001)) or u243.Ghost and (u198 and (v252.N == 1 and not (v258.acc or (v258.v >= u243.Ghost * u216 or v258.b - v260.b > 1.000001))))))) then
                        v251 = true;
                    else
                        if u243.RunMax == nil or v258.q - v259.q > 0.501 then
                            v268 = false;
                        else
                            v268 = (v258.b - v259.b) * SecPerBeat < u243.RunMaxSec;
                        end;

                        if v268 and v250.Run + 1 > u243.RunMax then
                            v251 = true;
                        end;
                    end;
                elseif u243.SwingGap then
                    v264 = v258.q;
                    v265 = v264 - math.floor(v264 + 1e-6);

                    if v265 < 0.05 and true or v265 > 0.95 then
                        v266 = v259.q;
                        v267 = v266 - math.floor(v266 + 1e-6);

                        if v267 < 0.05 and true or v267 > 0.95 or (v258.b - v259.b) * SecPerBeat >= u243.SwingGap - 1e-6 then
                            if u243.Rolls and v262 then
                                v251 = true;
                            elseif v263 then
                                v251 = false;
                            elseif v245 > 0 and math.floor(v258.q / v245 + 1e-6) == math.floor(v259.q / v245 + 1e-6) or (u243.Repeat and (v258.sig == v260.sig and (v258.b - v259.b) * SecPerBeat < u243.Repeat - 1e-6) or (u243.Pair and isPair(v250, v252, p242[v261 + 1]) or (u243.RunQ and (v258.q - v260.q <= u243.RunQ + 0.001 and ((v258.b - v260.b) * SecPerBeat <= u243.RunSec + 1e-6 and v258.q - v259.q < u243.RunCell - 0.001)) or u243.Ghost and (u198 and (v252.N == 1 and not (v258.acc or (v258.v >= u243.Ghost * u216 or v258.b - v260.b > 1.000001))))))) then
                                v251 = true;
                            else
                                if u243.RunMax == nil or v258.q - v259.q > 0.501 then
                                    v268 = false;
                                else
                                    v268 = (v258.b - v259.b) * SecPerBeat < u243.RunMaxSec;
                                end;

                                if v268 and v250.Run + 1 > u243.RunMax then
                                    v251 = true;
                                end;
                            end;
                        else
                            v251 = true;
                        end;
                    elseif u243.Rolls and v262 then
                        v251 = true;
                    elseif v263 then
                        v251 = false;
                    elseif v245 > 0 and math.floor(v258.q / v245 + 1e-6) == math.floor(v259.q / v245 + 1e-6) or (u243.Repeat and (v258.sig == v260.sig and (v258.b - v259.b) * SecPerBeat < u243.Repeat - 1e-6) or (u243.Pair and isPair(v250, v252, p242[v261 + 1]) or (u243.RunQ and (v258.q - v260.q <= u243.RunQ + 0.001 and ((v258.b - v260.b) * SecPerBeat <= u243.RunSec + 1e-6 and v258.q - v259.q < u243.RunCell - 0.001)) or u243.Ghost and (u198 and (v252.N == 1 and not (v258.acc or (v258.v >= u243.Ghost * u216 or v258.b - v260.b > 1.000001))))))) then
                        v251 = true;
                    else
                        if u243.RunMax == nil or v258.q - v259.q > 0.501 then
                            v268 = false;
                        else
                            v268 = (v258.b - v259.b) * SecPerBeat < u243.RunMaxSec;
                        end;

                        if v268 and v250.Run + 1 > u243.RunMax then
                            v251 = true;
                        end;
                    end;
                elseif u243.Rolls and v262 then
                    v251 = true;
                elseif v263 then
                    v251 = false;
                elseif v245 > 0 and math.floor(v258.q / v245 + 1e-6) == math.floor(v259.q / v245 + 1e-6) or (u243.Repeat and (v258.sig == v260.sig and (v258.b - v259.b) * SecPerBeat < u243.Repeat - 1e-6) or (u243.Pair and isPair(v250, v252, p242[v261 + 1]) or (u243.RunQ and (v258.q - v260.q <= u243.RunQ + 0.001 and ((v258.b - v260.b) * SecPerBeat <= u243.RunSec + 1e-6 and v258.q - v259.q < u243.RunCell - 0.001)) or u243.Ghost and (u198 and (v252.N == 1 and not (v258.acc or (v258.v >= u243.Ghost * u216 or v258.b - v260.b > 1.000001))))))) then
                    v251 = true;
                else
                    if u243.RunMax == nil or v258.q - v259.q > 0.501 then
                        v268 = false;
                    else
                        v268 = (v258.b - v259.b) * SecPerBeat < u243.RunMaxSec;
                    end;

                    if v268 and v250.Run + 1 > u243.RunMax then
                        v251 = true;
                    end;
                end;
            else
                v252 = v;
            end;

            if v251 then
                v250.Last = v252.Last;
                v250.N = v250.N + v252.N;

                for i2 in v252.Rolls do
                    v250.Rolls[i2] = true;
                end;
            else
                local v271 = 1;

                if v250 and v250.Seg == v252.Seg then
                    local v272 = u199[v250.First];
                    local v273 = u199[v252.First];
                    local v274;

                    if u243.RunMax == nil or v273.q - v272.q > 0.501 then
                        v274 = false;
                    else
                        v274 = (v273.b - v272.b) * SecPerBeat < u243.RunMaxSec;
                    end;

                    if v274 then
                        v271 = v250.Run + 1;
                    end;
                end;

                local v275 = {};

                for i2 in v252.Rolls do
                    v275[i2] = true;
                end;

                v250 = {
                    First = v252.First,
                    Last = v252.Last,
                    N = v252.N,
                    Seg = v252.Seg,
                    Rolls = v275,
                    Run = v271
                };
                table.insert(v249, v250);
            end;
        end;

        return v249;
    end;

    local function thin(p276, p277, p278, p279) -- Line: 1133
        -- upvalues: u199 (copy), SecPerBeat (copy), u198 (copy), u14 (ref)
        local v280 = #p276;

        if v280 <= p277 then
            return p276;
        end;

        local table_create_ret = table.create(v280);
        local table_create_ret2 = table.create(v280);
        local table_create_ret3 = table.create(v280, true);

        for i, v in p276 do
            local v281 = u199[v.First];
            table_create_ret[i] = v281.b * SecPerBeat;
            local v282;

            if p278[v.First] or p279 and next(v.Rolls) ~= nil or (i <= 1 or p276[i - 1].Seg ~= v.Seg) then
                v282 = (1 / 0);
            else
                local q = v281.q;
                local v283 = q - math.floor(q + 1e-6);
                local v284 = v281.q * 4;
                local v285 = v284 - math.floor(v284 + 1e-6);
                local v286 = (v283 < 0.05 or v283 > 0.95) and 3 or (math.abs(v283 - 0.5) < 0.05 and 2 or ((v285 < 0.1 or (v285 > 0.9 or (math.abs(v283 - 0.3333333333333333) < 0.03 or math.abs(v283 - 0.6666666666666666) < 0.03))) and 1 or 0));

                if v281.acc then
                    v286 = v286 + 4;
                end;

                if u198 then
                    v282 = v286 + ((u14[v281.sig] or 1) * 0.4 + v281.v);
                else
                    v282 = v286 + (v281.v + (v281.d >= 1 and 1 or 0) + (#v281.ev > 1 and 0.5 or 0));
                end;

                if v.N >= 3 then
                    v282 = v282 + 1;
                end;
            end;

            table_create_ret2[i] = v282;
        end;

        local v287 = 0;
        local v288 = 1;
        local v289 = 0;

        for i = 1, v280 do
            v287 = v287 + 1;
            local v290 = i;

            while table_create_ret[v288] <= table_create_ret[v290] - 1 + 1e-6 do
                if table_create_ret3[v288] then
                    v287 = v287 - 1;
                end;

                v288 = v288 + 1;
            end;

            while p277 < v287 do
                local v291 = nil;
                local v292 = (1 / 0);
                local v293 = (1 / 0);
                local v294 = nil;

                for i2 = v288 - 1, 1, -1 do
                    if table_create_ret3[i2] then
                        v291 = i2;
                        break;
                    end;

                    local _ = i2;
                end;

                for i2 = v288, v290 do
                    local v295;

                    if table_create_ret3[i2] then
                        local v296 = table_create_ret2[i2];

                        if v296 < (1 / 0) then
                            local v297 = not v291 and (1 / 0) or table_create_ret[i2] - table_create_ret[v291];

                            if v296 < v293 - 1e-9 or math.abs(v296 - v293) <= 1e-9 and v297 <= v292 + 1e-9 then
                                v294 = i2;
                                v293 = v296;
                                v292 = v297;
                            end;
                        end;

                        v291 = i2;
                        v295 = v291;
                        local v298 = v291;
                        v291 = v295;
                        v298 = v295;
                    else
                        v295 = i2;
                    end;
                end;

                if not v294 then
                    break;
                end;

                table_create_ret3[v294] = false;
                v287 = v287 - 1;
                v289 = v289 + 1;
            end;
        end;

        if v289 == 0 then
            return p276;
        end;

        local v299 = {};
        local v300 = nil;

        for i, v in p276 do
            if table_create_ret3[i] then
                v300 = table.clone(v);
                v300.Rolls = table.clone(v.Rolls);
                table.insert(v299, v300);
            else
                v300.Last = v.Last;
                v300.N = v300.N + v.N;
            end;
        end;

        return v299;
    end;

    local u301 = {};

    local function unitsFor(p302) -- Line: 1216
        -- upvalues: u301 (copy), u5 (ref), baseUnits (copy), u219 (copy), unitsFor (copy), u191 (copy), pulsePass (ref), u199 (copy), u198 (copy), SecPerBeat (copy), u216 (copy), u2 (ref), merge (copy), thin (copy)
        if u301[p302] then
            return u301[p302];
        end;

        local v303 = u5[p302];
        local v304 = baseUnits(v303);
        local v305 = nil;
        local v306;

        if u219 and (v303.Play and p302 > 1) then
            v306 = {};

            for i = 1, p302 - 1 do
                local _ = i;

                for _, v in unitsFor(i) do
                    v306[v.First] = true;
                end;
            end;

            if u5[p302 - 1].Gap then
                v305 = {};

                for _, v in unitsFor(p302 - 1) do
                    v305[v.First] = true;
                end;
            end;
        else
            v306 = nil;
        end;

        if v303.Pulse and (u191.Song and u191.Song.ChartPulse) then
            for _, v in v303.Pulse do
                v304 = pulsePass(u199, v304, v, u198, SecPerBeat, u191.Meter or 4, u216);
            end;
        else
            for i = 1, v303.Merges do
                local v307 = v303.Passes and v303.Passes[i] or u2[i];
                local v308, v309, v310;

                if v307 == u2[i] or (not v303.Below or u191.Song and u191.Song.ChartPulse) then
                    v308 = i;
                    v309 = v304;
                    v310 = nil;
                else
                    v308 = i;
                    v309 = v304;

                    for i2 = i, v303.Below do
                        v304 = merge(v304, u2[i2]);
                        local _ = i2;
                    end;

                    v310 = {};

                    for _, v in v304 do
                        v310[v.First] = true;
                    end;
                end;

                v304 = merge(v309, v307, v310);
            end;
        end;

        if v303.Gap then
            local v311 = 1;
            local v312 = 0;
            local v313 = {};

            while v311 <= #v304 do
                local sig = u199[v304[v311].First].sig;
                local v314 = v311;
                local v315 = nil;

                while v311 < #v304 do
                    local v316 = v304[v311];
                    local v317 = v304[v311 + 1];
                    local sig2 = u199[v317.First].sig;

                    if v317.Seg ~= v316.Seg or (u199[v317.First].b - u199[v316.First].b) * SecPerBeat >= 0.1 then
                        break;
                    end;

                    if sig2 == sig or sig2 == v315 then
                        sig2 = v315;
                    elseif v315 ~= nil then
                        break;
                    end;

                    v311 = v311 + 1;
                    v315 = sig2;
                end;

                if v311 - v314 + 1 >= 5 then
                    v312 = v312 + 1;

                    for i = v314, v311 do
                        v313[i] = v312;
                        local _ = i;
                    end;

                    v311 = v311 + 1;
                else
                    v311 = v314 + 1;
                end;
            end;

            local v318;

            if u219 and (v303.Play and v303.Play.Gap) then
                v318 = math.max(v303.Play.Gap, v303.Gap);
            else
                v318 = v303.Gap;
            end;

            v304 = {};
            local v319 = nil;

            for i, v in v304 do
                local v320 = false;

                if v305 and v305[v.First] then
                    local v321 = v304[#v304 - 1];

                    if v319 and (v319.Seg == v.Seg and (not v305[v319.First] and (v321 and (v321.Seg == v319.Seg and (u199[v.First].b - u199[v319.First].b) * SecPerBeat < v318 - 1e-6)))) then
                        v321.Last = v319.Last;
                        v321.N = v321.N + v319.N;
                        table.remove(v304);
                    end;
                elseif v319 and v319.Seg == v.Seg then
                    local v322;

                    if v313[i] == nil or v313[i] ~= v319.Trill then
                        v322 = v318;
                    else
                        v322 = math.max(v303.TrillGap or v303.Gap, v318);
                    end;

                    v320 = (u199[v.First].b - u199[v319.First].b) * SecPerBeat < v322 - 1e-6;
                end;

                if v320 then
                    v319.Last = v.Last;
                    v319.N = v319.N + v.N;
                else
                    v319 = {
                        First = v.First,
                        Last = v.Last,
                        N = v.N,
                        Seg = v.Seg,
                        Rolls = v.Rolls,
                        Trill = v313[i]
                    };
                    table.insert(v304, v319);
                end;
            end;
        end;

        if v306 and v303.Play.Rate then
            local v323 = {};

            for _, v in v304 do
                local v324 = v;

                for i = v.First, v.Last do
                    if v306[i] then
                        v323[v324.First] = true;
                        break;
                    end;

                    local _ = i;
                end;
            end;

            v304 = thin(v304, v303.Play.Rate, v323, v303.Rolls == true);
        end;

        u301[p302] = v304;

        return v304;
    end;

    local v325 = unitsFor(v194);
    local v326 = {};
    local v327 = 0;
    local v328 = nil;
    local v329 = 2;
    local v330 = v197.Range[1];
    local v331 = v197.Range[2];
    local v332 = (-1 / 0);
    local v333 = nil;
    local v334 = nil;
    local v335 = {};

    local function holdRoom(p336) -- Line: 1357
        -- upvalues: u201 (copy), u203 (copy), SecPerBeat (copy)
        local v337 = (1 / 0);

        for _, v in { u201, u203 } do
            for _, v2 in v do
                if v2.StartBeat > p336 + 0.001 then
                    v337 = math.min(v337, v2.StartBeat);
                    break;
                end;
            end;
        end;

        return v337 >= (1 / 0) and (1 / 0) or (v337 - p336) * SecPerBeat - 0.12;
    end;

    local u338 = { (-1 / 0), (-1 / 0), (-1 / 0), (-1 / 0) };

    local function fresh(p339, p340) -- Line: 1372
        -- upvalues: u338 (ref), u220 (copy)
        return p340 - u338[p339] >= u220.Jack - 1e-6;
    end;

    local function freeLane(p341, p342) -- Line: 1375
        -- upvalues: u338 (ref), u220 (copy), u3 (ref)
        if p342 - u338[p341] >= u220.Jack - 1e-6 then
            return p341;
        end;

        for _, v in u3[p341] do
            if p342 - u338[v] >= u220.Jack - 1e-6 then
                return v;
            end;
        end;

        return p341;
    end;

    for i, v in v325 do
        local v343 = u199[v.First];
        local v344 = holdRoom(v343.b);

        if v343.own ~= v333 then
            v333 = v343.own;
            v328 = nil;
            v329 = 2;
            u338 = { (-1 / 0), (-1 / 0), (-1 / 0), (-1 / 0) };
        end;

        local endB = v343.endB;
        local d = v343.d;
        local endB2 = v343.endB;
        local v345 = i;
        local v346 = v;
        local v347 = 0;

        for i2 = v.First + 1, v.Last do
            local v348 = u199[i2];
            v347 = math.max(v347, v348.b - endB2);
            endB2 = math.max(endB2, v348.endB);
            endB = math.max(endB, v348.endB);
            d = math.max(d, v348.d);
            local _ = i2;
        end;

        local v349 = {};
        local v350 = 0;
        local v351 = nil;
        local ev = v343.ev;

        if v195.Gap then
            for i2 = v346.First + 1, v346.Last do
                if (u199[i2].b - v343.b) * SecPerBeat >= 0.03 then
                    break;
                end;

                if ev == v343.ev then
                    ev = table.clone(v343.ev);
                end;

                local _ = i2;

                for _, v2 in u199[i2].ev do
                    table.insert(ev, v2);
                end;
            end;
        end;

        local v352 = (v195.Chords ~= nil and (v195.Chords < 1 and (not v195.AccChords or v343.acc ~= true)) and v343.ev[1].i * 0.7548776662 % 1 >= v195.Chords and true or false) and 1 or v195.MaxLanes;
        local v353 = v343.b * SecPerBeat;

        if u220 then
            local v354 = v325[v345 - 1];
            local v355 = v325[v345 + 1];
            local math_min_ret = math.min(not v354 and (1 / 0) or v353 - u199[v354.First].b * SecPerBeat, not v355 and (1 / 0) or u199[v355.First].b * SecPerBeat - v353);
            v352 = math_min_ret < u220.Room - 1e-6 and 1 or (v352 >= 3 and math_min_ret < (u220.Room3 or 0) - 1e-6 and 2 or v352);
        elseif v221 and v352 > 1 then
            local v356 = v325[v345 - 1];
            local v357 = v325[v345 + 1];
            local v358 = math.min(not v356 and (1 / 0) or v353 - u199[v356.First].b * SecPerBeat, not v357 and (1 / 0) or u199[v357.First].b * SecPerBeat - v353) < v221.Run - 1e-6;
            local v359;

            if v357 then
                v359 = u199[v357.First].b;
            else
                v359 = nil;
            end;

            local v360 = not u1.SimpleRhythm(v343.b, v359);

            if v358 and v360 then
                v352 = math.min(v352, v221.Both);
            elseif v358 or v360 then
                v352 = math.min(v352, v221.Off or v352);
            end;
        end;

        if u198 then
            local h = v343.ev[1].h;
            local v361 = {};
            local v362 = {};
            local v363 = true;

            for _, v2 in ev do
                if v2.h ~= h then
                    v363 = false;
                end;
            end;

            if v197.Lanes8 and (v343.own == nil or v197.Family ~= "Drums") then
                for _, v2 in ev do
                    local v364 = v2;
                    local v365 = 1;

                    for i2, v3 in v197.Lanes8 do
                        if v3.Hit == v364.h then
                            v365 = (i2 - 1) % 4 + 1;
                            break;
                        end;
                    end;

                    if not v361[v365] then
                        v361[v365] = true;
                        table.insert(v362, { v365, u14[v364.h] or 1 });
                    end;
                end;

                if v363 and #v197.Lanes8 > 0 then
                    local v366 = math.floor(v343.q + 0.001) % 4 + 1;

                    if v343.q - math.floor(v343.q + 0.001) > 0.2 then
                        v366 = v366 + 2;

                        while v366 > 4 or v366 < 1 do
                            if v366 > 4 then
                                v366 = 8 - v366;
                            else
                                v366 = 2 - v366;
                            end;
                        end;
                    end;

                    v362 = {
                        { v366, 1 }
                    };
                end;
            else
                for _, v2 in ev do
                    if (v2.v or 0.7) >= v343.v * 0.55 or v2.acc then
                        local v367 = u13[v2.h];
                        local v368 = v2.h == "Ride" and v343.q - math.floor(v343.q + 0.001) > 0.2 and 3 or v367;

                        if v368 and not v361[v368] then
                            v361[v368] = true;
                            table.insert(v362, { v368, (u14[v2.h] or 1) * (0.4 + (v2.v or 0.7)) });
                        end;
                    end;
                end;

                if #v362 == 0 then
                    v362 = { { 2, 1 } };
                end;
            end;

            table.sort(v362, function(p369, p370) -- Line: 1509
                if p369[2] == p370[2] then
                    return p369[1] < p370[1];
                end;

                return p369[2] > p370[2];
            end);
            v346.Want = v362;

            if u220 then
                local v371 = freeLane(v362[1][1], v353);
                table.insert(v349, v371);

                if v352 >= 2 then
                    for i2 = 1, #v362 do
                        local v372 = v362[i2][1];

                        if v372 ~= v371 and (v372 <= 2 ~= (v371 <= 2) and v353 - u338[v372] >= u220.Jack - 1e-6) then
                            table.insert(v349, v372);
                            break;
                        end;

                        local _ = i2;
                    end;

                    if v352 >= 3 and #v349 == 2 then
                        for i2 = 1, #v362 do
                            local v373 = v362[i2][1];

                            if not table.find(v349, v373) and v353 - u338[v373] >= u220.Jack - 1e-6 then
                                table.insert(v349, v373);
                                break;
                            end;

                            local _ = i2;
                        end;
                    end;
                end;
            elseif v195.CrossHand and (v352 == 2 and #v362 >= 2) then
                local v374 = v362[1][1];
                table.insert(v349, v374);

                for i2 = 2, #v362 do
                    local v375 = v362[i2][1];

                    if v375 <= 2 ~= (v374 <= 2) then
                        table.insert(v349, v375);
                        break;
                    end;

                    local _ = i2;
                end;
            else
                for i2 = 1, math.min(v352, #v362) do
                    table.insert(v349, v362[i2][1]);
                    local _ = i2;
                end;
            end;

            local v376 = nil;

            for i2 in v346.Rolls do
                local v377 = v218[i2];

                if v377 and (v377.From >= v346.First and v377.From <= v346.Last) then
                    v376 = math.max(v376 or (-1 / 0), u199[v377.To].b + 0.25);
                end;
            end;

            if v376 and v195.Rolls then
                v350 = (v376 - v343.b) * SecPerBeat;
            end;
        else
            local v378 = (-1 / 0);
            local v379 = {};

            for _, v2 in ev do
                if v2.p then
                    v378 = math.max(v378, v2.p);

                    if not table.find(v379, v2.p) then
                        table.insert(v379, v2.p);
                    end;
                end;
            end;

            table.sort(v379, function(p380, p381) -- Line: 1578
                return p381 < p380;
            end);

            if v346.Trill ~= nil and (v346.Trill == v334 and (v346.Last > v346.First and (v328 ~= nil and v378 == v328))) then
                for i2 = v346.First + 1, v346.Last do
                    local _ = i2;
                    local v382 = (-1 / 0);

                    for _, v2 in u199[i2].ev do
                        if v2.p then
                            v382 = math.max(v382, v2.p);
                        end;
                    end;

                    if v382 ~= (-1 / 0) and v382 ~= v378 then
                        v378 = v382;
                        break;
                    end;
                end;
            end;

            v334 = v346.Trill;
            local v383;

            if v378 == (-1 / 0) then
                v383 = v329;
            elseif v328 == nil then
                local v384 = (v378 - v330) / math.max(1, v331 - v330 + 1) * 4;
                local v385 = math.floor(v384) + 1;
                v383 = math.clamp(v385, 1, 4);
            else
                local v386 = v378 - v328;

                if v386 == 0 then
                    v383 = v329;
                elseif math.abs(v386) <= 4 then
                    v383 = v329 + (v386 > 0 and 1 or -1);

                    while v383 > 4 or v383 < 1 do
                        if v383 > 4 then
                            v383 = 8 - v383;
                        else
                            v383 = 2 - v383;
                        end;
                    end;
                else
                    v383 = v329 + (v386 > 0 and 2 or -2);

                    while v383 > 4 or v383 < 1 do
                        if v383 > 4 then
                            v383 = 8 - v383;
                        else
                            v383 = 2 - v383;
                        end;
                    end;
                end;
            end;

            if v378 ~= (-1 / 0) then
                v328 = v378;
            end;

            v346.Top = v378;
            v346.Tones = #v379;

            if u220 then
                v383 = freeLane(v383, v353);
            end;

            v349 = { v383 };

            if #v379 >= 2 and v352 >= 2 then
                local v387;

                if v383 >= 3 then
                    v387 = v383 - 2;
                else
                    v387 = v383 + 2;
                end;

                if not u220 or v353 - u338[v387] >= u220.Jack - 1e-6 then
                    table.insert(v349, v387);

                    if #v379 >= 3 and v352 >= 3 then
                        local v388;

                        if v383 == 1 or v383 == 3 then
                            v388 = v383 + 1;
                        else
                            v388 = v383 - 1;
                        end;

                        if not (table.find(v349, v388) or u220 and v353 - u338[v388] < u220.Jack - 1e-6) then
                            table.insert(v349, v388);
                        end;
                    end;
                end;
            end;

            local v389 = (endB - v343.b) * SecPerBeat;
            local v390;

            if v195.HoldMin - 1e-6 <= d then
                if v346.N == 1 then
                    d = v343.d;
                end;

                v390 = d * SecPerBeat >= 0.4;
            else
                v390 = false;
            end;

            local Phrase = v195.Phrase;

            if Phrase then
                if v346.N >= 3 then
                    Phrase = v389 >= 0.6;
                else
                    Phrase = false;
                end;
            end;

            if v347 <= 0.750001 and (v390 or Phrase) then
                v350 = v389 - math.min(0.12, v389 * 0.25);
            end;

            local v391;

            if v195.Expr > 0 and (#v349 == 1 and v346.N == 1) then
                v329 = v383;
                v391 = nil;

                for _, v2 in v343.ev do
                    if v2.x then
                        v391 = v2;
                        break;
                    end;
                end;

                local v392 = v343.d * SecPerBeat;
                local v393 = v392 - math.min(0.12, v392 * 0.25);

                if v391 and (v391.i * 0.6180339887 % 1 < v195.Expr and (v392 >= 0.45 and (v393 <= v344 and (v344 >= 0.4 and v343.b * SecPerBeat - v332 >= v195.ExprGap)))) then
                    v350 = math.max(v350, v393);
                    v332 = v343.b * SecPerBeat;
                else
                    v391 = v351;
                end;
            else
                v329 = v383;
                v391 = v351;
            end;

            if v195.Double and (v197.Mono and (#v349 == 1 and (v391 == nil and v346.Trill == nil))) then
                local v394 = v325[v345 - 1];
                local v395 = v325[v345 + 1];
                local v396;

                if v394 == nil or (v343.b - u199[v394.First].b) * SecPerBeat >= 0.159999 then
                    v396 = v395 == nil and true or (u199[v395.First].b - v343.b) * SecPerBeat >= 0.159999;
                else
                    v396 = false;
                end;

                if v396 and v343.ev[1].i * 0.7548776662 % 1 < v195.Double * (v343.acc and 2 or 0.75) then
                    local v397;

                    if v383 >= 3 then
                        v397 = v383 - 2;
                    else
                        v397 = v383 + 2;
                    end;

                    table.insert(v349, v397);
                    v351 = v391;
                else
                    v351 = v391;
                end;
            else
                v351 = v391;
            end;
        end;

        if v195.Split then
            local v398 = v343.b * SecPerBeat;
            local v399 = {};

            for i2 = #v326, 1, -1 do
                if v326[i2].T <= v398 - v195.Split then
                    break;
                end;

                v399[v326[i2].Lane] = true;
                local _ = i2;
            end;

            if next(v399) ~= nil then
                local v400 = {};

                for _, v2 in v349 do
                    v400[v2] = true;
                end;

                for i2, v2 in v349 do
                    if v399[v2] then
                        local v401 = i2;
                        local v402 = v2;

                        for _, v3 in { 1, -1, 2, -2, 3, -3 } do
                            local v403 = v402 + v3;

                            if v403 >= 1 and (v403 <= 4 and not (v399[v403] or v400[v403])) then
                                v400[v402] = nil;
                                v400[v403] = true;
                                v349[v401] = v403;
                                break;
                            end;
                        end;
                    end;
                end;

                if not u198 then
                    v329 = v349[1];
                end;
            end;
        end;

        if u220 then
            for _, v2 in v349 do
                u338[v2] = v353;
            end;
        end;

        if v344 < v350 then
            v350 = v344 < 0.4 and 0 or v344;
        end;

        local v404;

        if #v349 > 1 then
            v404 = v327 + 1;
            v327 = v404;
        else
            v404 = nil;
        end;

        local v405 = nil;

        for i2, v2 in v349 do
            local v406 = {
                T = v343.b * SecPerBeat,
                B = v343.b,
                Lane = v2,
                Hold = v350,
                Acc = v343.acc,
                Chord = v404,
                Solo = v343.solo or v343.own ~= nil,
                Ev = {}
            };

            if v351 then
                local i3 = v351.i;
                local xp = v351.xp;
                v406.Expr = v351.x;
                v406.ExprEv = i3;
                v406.ExprSemis = xp;
                v406.FlickDir = u7[v351.x] or ((v351.xp or 0) >= 0 and 1 or -1);
            end;

            table.insert(v326, v406);

            if i2 == 1 then
                v405 = #v326;
            end;
        end;

        v335[v345] = v405;
    end;

    for i, v in v326 do
        local v407;

        if v.Hold > 0 then
            v407 = v;
            local v408 = (1 / 0);

            for i2 = i + 1, #v326 do
                local v409 = v326[i2];

                if v409.T > v407.T + 1e-6 and (v195.AnyLaneCap or v409.Lane == v407.Lane) then
                    v408 = v409.T - v407.T - 0.12;
                    break;
                end;

                local _ = i2;
            end;

            if v408 < v407.Hold then
                v407.Hold = v408;
            end;

            if v407.Hold < 0.3 then
                v407.Hold = 0;
            end;

            if v407.ExprEv then
                local v410 = v196.Events[v407.ExprEv];

                if v407.Hold < math.max(0.4, (not v410 or v410.i ~= v407.ExprEv) and 0.4 or v410.d * SecPerBeat * 0.6) then
                    v407.Expr = nil;
                    v407.ExprEv = nil;
                    v407.ExprSemis = nil;
                    v407.FlickDir = nil;
                end;
            end;
        else
            v407 = v;
        end;

        if v407.ExprEv and v407.Hold <= 0 then
            v407.Expr = nil;
            v407.ExprEv = nil;
            v407.ExprSemis = nil;
            v407.FlickDir = nil;
        end;

        if v407.ExprEv then
            v407.FlickT = v407.T + v407.Hold * (u6[v407.Expr] or 0.7);
        end;
    end;

    for i, v in v326 do
        if v.Chord and (i > 1 and v326[i - 1].Chord == v.Chord) then
            local math_min_ret = math.min(v.Hold, v326[i - 1].Hold);
            v.Hold = math_min_ret;
            local v411 = i - 1;

            while v411 >= 1 and v326[v411].Chord == v.Chord do
                v326[v411].Hold = math_min_ret;
                v411 = v411 - 1;
            end;
        end;
    end;

    assignFlicks(v326);

    if v195.More then
        local v412;

        if u198 then
            v412 = v197.Family == "Drums" and "Kit" or "Perc";
        else
            v412 = u219 and "Piano" or (v197.Mono and "One" or "Chord");
        end;

        v326, v335 = moreLanes({
            Notes = v326,
            FirstOf = v335,
            Units = v325,
            Ms = u199,
            Kind = v412,
            Sync = v221,
            Spb = SecPerBeat,
            Meter = u191.Meter or 4
        });
    end;

    local v413 = {};

    for _, v in u199 do
        if v.silent then
            for _, v2 in v.ev do
                v413[v2.i] = 0;
            end;
        end;
    end;

    for i, v in v325 do
        local v414 = v335[i];

        for i2 = v.First, v.Last do
            local _ = i2;

            for _, v2 in u199[i2].ev do
                v413[v2.i] = v414;
                table.insert(v326[v414].Ev, v2.i);
            end;
        end;
    end;

    local v415 = u1.ImprovWindows(u191, p192);

    return {
        Chair = p192,
        Instrument = v196.Instrument,
        Difficulty = v194,
        Notes = v326,
        Group = v413,
        Judged = #v326,
        Windows = Timing.Windows(v194),
        Improv = v415,
        EndT = u191.EndBeat * SecPerBeat,
        Silent = u201,
        Rejoin = v202,
        SoloTurns = v200
    };
end;

function u1.Tally(p416, p417, p418, p419) -- Line: 1834
    -- upvalues: Timing (copy)
    local v420 = {
        Hit = 0,
        Total = 0,
        Perfect = 0,
        Good = 0,
        Miss = 0,
        Accuracy = 0,
        By = { 0, 0, 0, 0 }
    };

    if type(p416) ~= "table" or (type(p416.Notes) ~= "table" or (type(p418) ~= "number" or type(p419) ~= "number")) then
        return v420;
    end;

    local v421 = type(p417) ~= "table" and {} or p417;
    local v422 = 0;

    for i, v in p416.Notes do
        if v.T >= p418 - 1e-6 and v.T < p419 - 1e-6 then
            v420.Total = v420.Total + 1;
            local v423 = v421[i];

            if type(v423) == "number" and v423 >= 1 then
                v420.Hit = v420.Hit + 1;
                v420.By[v423] = (v420.By[v423] or 0) + 1;

                if v423 == 1 then
                    v420.Perfect = v420.Perfect + 1;
                else
                    v420.Good = v420.Good + 1;
                end;

                v422 = v422 + Timing.Weight(v423);
            else
                v420.Miss = v420.Miss + 1;
            end;
        end;
    end;

    if v420.Total > 0 then
        local v424 = Timing.Accuracy(v422, v420.Total) * 10 + 0.5;
        v420.Accuracy = math.floor(v424) / 10;
    end;

    return v420;
end;

function u1.ImprovWindows(p425, p426) -- Line: 1869
    -- upvalues: SoloCast (copy), Arranger (copy)
    local SecPerBeat = p425.SecPerBeat;
    local v427 = {};

    for i, v in p425.Assignments or {} do
        local v428 = p425.Slots[i];

        if v428 and not SoloCast.IsSealed(v) then
            local v429;

            if v.Chair == p426 then
                v429 = v.Mode == "Improv";
            else
                v429 = false;
            end;

            local v430;

            if v.Partner == p426 then
                v430 = (v.PartnerMode or v.Mode) == "Improv";
            else
                v430 = false;
            end;

            if v429 or v430 then
                local v431 = Arranger.TurnPlan(p425, i, v);

                if v431 then
                    local v432;

                    if v.Chair == p426 then
                        v432 = v431.Partner;
                    else
                        v432 = v.Chair;
                    end;

                    local v433 = i;

                    for i2, v2 in v431.Turns do
                        local v434 = v2.Roles[p426];

                        if v434 then
                            local v435 = v2.Pickup[p426] or 0;
                            local v436 = v2.StartBeat - v435;
                            local EndBeat = v2.EndBeat;
                            table.insert(v427, {
                                Slot = v433,
                                StartBeat = v436,
                                EndBeat = EndBeat,
                                StartT = v436 * SecPerBeat,
                                EndT = EndBeat * SecPerBeat,
                                SlotStart = v428.StartBeat,
                                SlotEnd = v428.EndBeat,
                                Role = v434,
                                Pickup = v435,
                                Turn = i2,
                                Format = v431.Format,
                                PartnerChair = v432,
                                TurnPlan = v431
                            });
                        end;
                    end;
                end;
            end;
        end;
    end;

    table.sort(v427, function(p437, p438) -- Line: 1900
        return p437.StartBeat < p438.StartBeat;
    end);

    return v427;
end;

function u1.WindowAt(p439, p440, p441, p442) -- Line: 1908
    for _, v in p439 do
        if v.StartBeat <= p440 and p440 < v.EndBeat then
            return v;
        end;
    end;

    for _, v in p439 do
        if v.StartBeat - (p441 or 0) <= p440 and p440 <= v.EndBeat + (p442 or 0) then
            return v;
        end;
    end;

    return nil;
end;

local u443 = { "R", "b9", "9", "b3", "3", "4", "b5", "5", "#5", "6", "b7", "7" };

function u1.CompMap(p444, p445, p446, p447, p448) -- Line: 1926
    -- upvalues: Chords (copy), Pitch (copy), u443 (copy)
    local Timeline = p444.Timeline;
    local v449 = Timeline:LaneMaps(p445, p446, p447)[Timeline:IndexAt(p448)];

    if not v449 then
        return nil;
    end;

    local Segment = v449.Segment;
    local v450 = v449.Root or v449.Pitches[1];
    local v451 = {};
    local v452 = {};
    local v453 = {};
    local v454 = {};

    for i, v in Chords.FourTones(Segment.Chord) do
        local v455 = v450 + (v - v450) % 12;
        local v456 = v;
        local v457 = i;

        for i2 = 0, 1 do
            local v458 = v457 + i2 * 4;
            v453[v458] = v455 + i2 * 12;
            v454[v458] = Pitch.Name(v456, Timeline.Flats);
            v451[v458] = u443[(v456 - Segment.Chord.Root) % 12] or "?";
            v452[v458] = true;
            local _ = i2;
        end;
    end;

    return {
        Segment = Segment,
        Pitches = v453,
        Names = v454,
        Degrees = v451,
        ChordTone = v452
    };
end;

function u1.ImprovPitch(p459, p460, p461, p462, p463, p464) -- Line: 1955
    -- upvalues: u1 (copy), Instruments (copy)
    if not (p459 and (p460 and (not p460.Kit and (p461 and (type(p463) == "number" and (p463 >= 1 and p463 <= 8)))))) then
        return nil;
    end;

    local math_max_ret = math.max(p462, p461.StartBeat);
    local v465;

    if p461.Role == "Comp" then
        v465 = u1.CompMap(p459, p460, p461.SlotStart, p461.SlotEnd, math_max_ret);

        if v465 then
            v465 = v465.Pitches[p463];
        end;
    else
        v465 = p459.Timeline:LanePitch(p460, p461.SlotStart, p461.SlotEnd, math_max_ret, p463);
    end;

    if v465 then
        return Instruments.OctaveFit(p460, Instruments.Fit(p460, v465), p464 or 0);
    end;

    return nil;
end;

function u1.Stats(p466) -- Line: 1974
    local v467 = #p466.Notes;
    local math_max_ret = math.max(1, p466.EndT);
    local v468 = 0;
    local v469 = 0;

    for _, v in p466.Notes do
        if v.Hold > 0 then
            v468 = v468 + 1;
        end;

        if v.Chord then
            v469 = v469 + 1;
        end;
    end;

    return {
        Notes = v467,
        PerSecond = v467 / math_max_ret,
        Holds = v468,
        ChordNotes = v469
    };
end;

return u1;