-- Decompiled with Potassium's decompiler.

local Config = require(script.Parent.Config);
local TempoMap = require(script.Parent.MusicTheory.TempoMap);
local u1 = {};
local u2 = {};

for i, v in Config.Difficulties do
    u1[v.Id] = i;
end;

local u3 = u1[Config.DefaultDifficulty] or 1;

function u2.DifficultyIndex(p4) -- Line: 18
    -- upvalues: u3 (copy), Config (copy), u1 (copy)
    if typeof(p4) ~= "number" then
        return u1[p4] or (u1[Config.RetiredDifficulties[p4] or ""] or u3);
    end;

    if p4 ~= p4 then
        return u3;
    end;

    local math_floor_ret = math.floor(p4);

    return math.clamp(math_floor_ret, 1, #Config.Difficulties);
end;

function u2.Difficulty(p5) -- Line: 29
    -- upvalues: Config (copy), u2 (copy)
    return Config.Difficulties[u2.DifficultyIndex(p5)];
end;

function u2.DifficultyName(p6) -- Line: 35
    -- upvalues: u2 (copy)
    local v7 = u2.CurrentDifficultyId(p6);

    return not v7 and "" or u2.Difficulty(v7).Name;
end;

function u2.IsDifficulty(p8) -- Line: 41
    -- upvalues: u1 (copy)
    local v9;

    if type(p8) == "string" then
        v9 = u1[p8] ~= nil;
    else
        v9 = false;
    end;

    return v9;
end;

function u2.CurrentDifficultyId(p10) -- Line: 47
    -- upvalues: u1 (copy), Config (copy)
    if type(p10) ~= "string" then
        return nil;
    end;

    if u1[p10] then
        return p10;
    end;

    local v11 = Config.RetiredDifficulties[p10];

    if v11 and u1[v11] then
        return v11;
    end;

    return nil;
end;

local u12 = {};

function u2.Windows(p13) -- Line: 61
    -- upvalues: u2 (copy), u12 (copy), Config (copy)
    local v14 = u2.DifficultyIndex(p13);
    local v15 = u12[v14];

    if v15 then
        return v15;
    end;

    local WindowScale = Config.Difficulties[v14].WindowScale;
    local v16 = {};

    for i, v in Config.Judgements do
        v16[i] = {
            Name = v.Name,
            Window = v.Window / 1000 * WindowScale,
            Weight = v.Weight
        };
    end;

    u12[v14] = v16;

    return v16;
end;

function u2.MaxWindow(p17: table) -- Line: 76
    return p17[#p17].Window;
end;

function u2.Judge(p18: number, p19: table) -- Line: 84
    local math_abs_ret = math.abs(p18);

    for i, v in p19 do
        if math_abs_ret <= v.Window + 1e-9 then
            return i;
        end;
    end;

    return nil;
end;

function u2.Label(p20: number?, p21: number?) -- Line: 96
    -- upvalues: Config (copy)
    if p20 == nil then
        return "Miss";
    end;

    local v22 = Config.Judgements[p20];

    return not v22 and "Miss" or v22.Name;
end;

function u2.Weight(p23: number?) -- Line: 104
    -- upvalues: Config (copy)
    if p23 == nil then
        return Config.MissWeight;
    end;

    local v24 = Config.Judgements[p23];

    if v24 then
        return v24.Weight;
    end;

    return Config.MissWeight;
end;

function u2.HoldCompleted(p25: number, p26: number, p27: number) -- Line: 115
    -- upvalues: Config (copy)
    return p25 + p26 - math.min(Config.Hold.ReleaseGrace, p26) <= p27;
end;

function u2.SustainRatio(p28: number, p29: number, p30: number) -- Line: 121
    return (p29 <= 0 or p30 ~= p30) and 0 or math.clamp((p30 - p28) / p29, 0, 1);
end;

function u2.HoldWeight(p31: number?, p32: number, p33: boolean) -- Line: 131
    -- upvalues: Config (copy), u2 (copy)
    if p31 == nil then
        return 0;
    end;

    local Hold = Config.Hold;
    local v34 = p32 ~= p32 and 0 or math.clamp(p32, 0, 1);
    local v35 = Hold.Head * u2.Weight(p31) + Hold.Sustain * v34;

    return math.clamp(v35 + Hold.Complete * (p33 and 1 or 0), 0, 1);
end;

function u2.Category(p36: number) -- Line: 142
    return p36 == p36 and p36 > 1e-9 and (p36 >= 0.999999999 and 1 or (p36 >= 0.749999999 and 2 or (p36 >= 0.499999999 and 3 or 4))) or 5;
end;

function u2.Accuracy(p37: number, p38: number) -- Line: 156
    return p38 <= 0 and 0 or math.clamp(p37 / p38 * 100, 0, 100);
end;

function u2.Grade(p39: number) -- Line: 163
    -- upvalues: Config (copy)
    for _, v in Config.Grades do
        if v.Min <= p39 then
            return v.Grade;
        end;
    end;

    return "F";
end;

function u2.AverageOffset(p40: number, p41: number) -- Line: 177
    if type(p40) ~= "number" or (type(p41) ~= "number" or (p41 <= 0 or p40 ~= p40)) then
        return nil;
    end;

    local v42 = p40 / p41;
    local v43 = math.abs(v42) * 10 + 0.5;
    local v44 = math.floor(v43) / 10;

    if v42 < 0 and v44 > 0 then
        return -v44;
    end;

    return v44;
end;

function u2.OffsetText(p45: number?) -- Line: 187
    return (type(p45) ~= "number" or p45 ~= p45) and "--" or (math.abs(p45) < 0.05 and "0.0 ms" or string.format("%+.1f ms", p45));
end;

function u2.ByRating(p46, p47) -- Line: 197
    local v48 = p46.Accuracy or 0;
    local v49 = p47.Accuracy or 0;

    if v48 == v49 then
        return (p46.UserId or 0) < (p47.UserId or 0);
    end;

    return v49 < v48;
end;

function u2.MusicalBeat(p50: any, p51: number) -- Line: 215
    -- upvalues: TempoMap (copy)
    return TempoMap.ToMusical(p50.Tempo, p51);
end;

function u2.ClockBeat(p52: any, p53: number) -- Line: 220
    -- upvalues: TempoMap (copy)
    return TempoMap.ToClock(p52.Tempo, p53);
end;

function u2.BeatTime(p54: any, p55: number) -- Line: 225
    -- upvalues: TempoMap (copy)
    return TempoMap.ToClock(p54.Tempo, p55) * p54.SecPerBeat;
end;

function u2.BarAt(p56: any, p57: number) -- Line: 231
    -- upvalues: TempoMap (copy)
    local v58 = TempoMap.ToMusical(p56.Tempo, p57);
    local v59 = p56.Meter or 4;
    local math_floor_ret = math.floor(v58 / v59 + 1e-9);

    return math_floor_ret, math.max(0, v58 - math_floor_ret * v59);
end;

function u2.BarStart(p60: any, p61: number) -- Line: 241
    -- upvalues: u2 (copy), TempoMap (copy)
    local v62 = u2.BarAt(p60, p61);

    return TempoMap.ToClock(p60.Tempo, v62 * (p60.Meter or 4));
end;

function u2.BeatPhase(p63: any, p64: number) -- Line: 247
    -- upvalues: TempoMap (copy)
    local v65 = TempoMap.ToMusical(p63.Tempo, p64);
    local v66 = v65 - math.floor(v65 + 1e-9);

    return math.max(0, v66);
end;

function u2.SecPerBeatAt(p67: any, p68: number) -- Line: 253
    -- upvalues: TempoMap (copy)
    local v69 = TempoMap.RatioAt(p67.Tempo, TempoMap.ToMusical(p67.Tempo, p68));

    return p67.SecPerBeat / v69;
end;

return u2;