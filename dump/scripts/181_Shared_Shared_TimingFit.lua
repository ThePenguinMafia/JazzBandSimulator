-- Decompiled with Potassium's decompiler.

local u1 = {
    Beat = 0.75,
    Early = 0.225,
    CountIn = 4,
    Least = 16,
    Most = 32,
    Sure = 0.01,
    Uneven = 0.06,
    Drift = 0.06,
    OffBeat = 0.35,
    Twice = 0.45,
    JudgeMin = -50,
    JudgeMax = 300,
    VisualMin = -300,
    VisualMax = 150,
    Again = 0.025,
    SongLeast = 40,
    SongUneven = 0.05
};

local function median(p2: table) -- Line: 49
    local table_clone_ret = table.clone(p2);
    table.sort(table_clone_ret);
    local v3 = #table_clone_ret;

    if v3 == 0 then
        return 0;
    end;

    if v3 % 2 == 1 then
        return table_clone_ret[(v3 + 1) // 2];
    end;

    return (table_clone_ret[v3 // 2] + table_clone_ret[v3 // 2 + 1]) / 2;
end;

u1.Median = median;

local function scatterOf(p4: table, p5: number) -- Line: 64
    -- upvalues: median (copy)
    local table_create_ret = table.create(#p4);

    for i, v in p4 do
        table_create_ret[i] = math.abs(v - p5);
    end;

    return median(table_create_ret) * 1.4826;
end;

local function trimmed(p6: table) -- Line: 73
    -- upvalues: median (copy)
    local v7 = median(p6);
    local table_create_ret = table.create(#p6);

    for i, v in p6 do
        table_create_ret[i] = math.abs(v - v7);
    end;

    local v8 = median(table_create_ret) * 1.4826;
    local v9 = math.max(v8, 0.012) * 2.5;
    local v10 = 0;
    local v11 = 0;

    for _, v in p6 do
        if math.abs(v - v7) <= v9 then
            v10 = v10 + v;
            v11 = v11 + 1;
        end;
    end;

    if v11 > 0 then
        v7 = v10 / v11;
    end;

    return v7, v8, v11;
end;

function u1.Place(p12: number, p13: number) -- Line: 89
    -- upvalues: u1 (copy)
    local v14 = math.floor((p12 - p13 + u1.Early) / u1.Beat) + 1;

    return v14, p12 - (p13 + (v14 - 1) * u1.Beat);
end;

function u1.Closed(p15: number, p16: number) -- Line: 95
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor((p15 - p16 + u1.Early) / u1.Beat);

    return math.max(0, math_floor_ret);
end;

function u1.Fit(p17: table) -- Line: 99
    -- upvalues: median (copy), trimmed (copy)
    local v18 = {
        N = 0,
        Kept = 0,
        Center = 0,
        Scatter = 0,
        Error = (1 / 0),
        Drift = 0,
        Gap = (1 / 0)
    };

    if #p17 == 0 then
        return v18;
    end;

    local table_create_ret = table.create(#p17);
    local table_create_ret2 = table.create(#p17);

    for i, v in p17 do
        table_create_ret[i] = v.D;
        table_create_ret2[i] = v.T;
    end;

    table.sort(table_create_ret2);

    if #table_create_ret2 > 1 then
        local table_create_ret3 = table.create(#table_create_ret2 - 1);

        for i = 2, #table_create_ret2 do
            table_create_ret3[i - 1] = table_create_ret2[i] - table_create_ret2[i - 1];
            local _ = i;
        end;

        v18.Gap = median(table_create_ret3);
    end;

    local v19 = median(table_create_ret);
    local v20 = {};
    local v21 = {};

    for _, v in p17 do
        local v22 = v20[v.K];

        if v22 == nil then
            table.insert(v21, v.K);
        end;

        if v22 == nil or math.abs(v.D - v19) < math.abs(v22 - v19) then
            v20[v.K] = v.D;
        end;
    end;

    table.sort(v21);
    local table_create_ret3 = table.create(#v21);

    for i, v in v21 do
        table_create_ret3[i] = v20[v];
    end;

    v18.N = #table_create_ret3;
    local v23, v24, v25 = trimmed(table_create_ret3);
    v18.Center = v23;
    v18.Scatter = v24;
    v18.Kept = v25;
    local v26 = math.max(v18.Scatter, 0.008) * 1.25;
    local math_max_ret = math.max(1, v18.Kept);
    v18.Error = v26 / math.sqrt(math_max_ret);

    if #table_create_ret3 >= 8 then
        local v27 = #table_create_ret3 // 2;
        local table_create_ret4 = table.create(v27);
        local table_create_ret5 = table.create(#table_create_ret3 - v27);

        for i, v in table_create_ret3 do
            local v28;

            if i <= v27 then
                v28 = table_create_ret4;
            else
                v28 = table_create_ret5;
            end;

            table.insert(v28, v);
        end;

        v18.Drift = median(table_create_ret5) - median(table_create_ret4);
    end;

    return v18;
end;

function u1.Next(p29: table, p30: number) -- Line: 153
    -- upvalues: u1 (copy)
    if p30 >= 8 then
        if p29.N == 0 then
            return "Few";
        end;

        if p29.N >= 6 and p29.Gap < u1.Twice then
            return "Twice";
        end;

        if p29.N >= 6 and (p29.Scatter <= u1.Uneven and p29.Center > u1.OffBeat) then
            return "OffBeat";
        end;
    end;

    if p30 < u1.Least then
        return "Go";
    end;

    local v31;

    if p29.Scatter <= u1.Uneven then
        v31 = math.abs(p29.Drift) <= u1.Drift;
    else
        v31 = false;
    end;

    return v31 and (p29.N >= 0.7 * u1.Least and p29.Error <= u1.Sure) and "Done" or (p30 < u1.Most and "Go" or (p29.N < 0.5 * u1.Most and "Few" or (v31 and "Done" or "Uneven")));
end;

function u1.Progress(p32: table, p33: number) -- Line: 182
    -- upvalues: u1 (copy)
    local Least = u1.Least;

    if p32.Kept >= 6 then
        local v34 = (math.max(p32.Scatter, 0.008) * 1.25 / u1.Sure) ^ 2;
        Least = math.clamp(v34, u1.Least, u1.Most);
    end;

    return math.clamp(p33 / Least, 0, 1);
end;

local function ms(p35: number) -- Line: 190
    return math.floor(p35 * 1000 + 0.5);
end;

function u1.Values(p36: number?, p37: number) -- Line: 196
    -- upvalues: u1 (copy)
    if p36 == nil then
        local math_floor_ret = math.floor(p37 * 1000 + 0.5);

        return math.clamp(math_floor_ret, u1.JudgeMin, u1.JudgeMax), 0;
    end;

    local math_floor_ret = math.floor(p36 * 1000 + 0.5);
    local math_clamp_ret = math.clamp(math_floor_ret, u1.JudgeMin, u1.JudgeMax);
    local math_floor_ret2 = math.floor((p37 - p36) * 1000 + 0.5);

    return math_clamp_ret, math.clamp(math_floor_ret2, u1.VisualMin, u1.VisualMax);
end;

function u1.Refine(p38: number, p39: number) -- Line: 207
    -- upvalues: u1 (copy)
    local v40 = math.abs(p39) <= u1.Again and 0.6666666666666666 or 1;
    local v41 = p38 + math.floor(p39 * v40 * 1000 + 0.5);

    return math.clamp(v41, u1.JudgeMin, u1.JudgeMax);
end;

function u1.Play(p42: table, p43: number) -- Line: 220
    -- upvalues: u1 (copy)
    local Judge = p42.Judge;
    local Visual = p42.Visual;

    if math.abs(p43) <= u1.Again then
        p42.Judge = u1.Refine(Judge, p43);

        return "Done";
    end;

    local FirstOff = p42.FirstOff;
    local FirstJudge = p42.FirstJudge;
    local FirstVisual = p42.FirstVisual;

    if FirstOff ~= nil and (FirstJudge ~= nil and FirstVisual ~= nil) then
        if not p42.Heard or p43 > 0 ~= (FirstOff > 0) then
            return "Unsure";
        end;

        p42.Judge = FirstJudge;
        local v44 = FirstVisual + math.floor((FirstOff + p43) / 2 * 1000 + 0.5);
        p42.Visual = math.clamp(v44, u1.VisualMin, u1.VisualMax);

        return "Done";
    end;

    p42.FirstOff = p43;
    p42.FirstJudge = Judge;
    p42.FirstVisual = Visual;
    p42.Judge = u1.Refine(Judge, p43);

    if p42.Heard then
        p42.Visual = math.clamp(Visual - (p42.Judge - Judge), u1.VisualMin, u1.VisualMax);
    end;

    return p42.Judge == Judge + math.floor(p43 * 1000 + 0.5) and "Again" or "Done";
end;

function u1.Song(p45: table) -- Line: 246
    -- upvalues: u1 (copy), trimmed (copy)
    if #p45 < u1.SongLeast then
        return nil;
    end;

    local v46, v47, v48 = trimmed(p45);

    if u1.SongUneven < v47 or v48 < u1.SongLeast * 0.8 then
        return nil;
    end;

    local v49 = {};
    local math_floor_ret = math.floor(v46 * 1000 + 0.5);
    v49.Judge = math.clamp(math_floor_ret, -300, 300);
    v49.N = #p45;
    v49.Scatter = v47;

    return v49;
end;

return u1;