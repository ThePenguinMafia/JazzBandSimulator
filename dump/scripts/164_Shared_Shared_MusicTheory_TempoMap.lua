-- Decompiled with Potassium's decompiler.

local v3 = {
    Validate = function(p1: any, p2: number) -- Line: 32, Name: Validate
        if p1 == nil then
            return nil;
        end;

        if type(p1) ~= "table" then
            return "TempoMap must be a list";
        end;

        for i, v in p1 do
            if type(i) ~= "number" or type(v) ~= "table" then
                return "TempoMap must be a list of changes";
            end;

            if type(v.At) ~= "string" then
                return "change " .. i .. ": At must name a section";
            end;

            if type(v.BPM) ~= "number" or (v.BPM / p2 < 0.4 or v.BPM / p2 > 2.5) then
                return "change " .. i .. ": BPM out of range";
            end;

            if v.Beat ~= nil and (type(v.Beat) ~= "number" or (v.Beat < 0 or v.Beat >= (1 / 0))) then
                return "change " .. i .. ": Beat must be 0 or more";
            end;

            if v.Ramp ~= nil and (type(v.Ramp) ~= "number" or (v.Ramp <= 0 or v.Ramp >= (1 / 0))) then
                return "change " .. i .. ": Ramp must be more than 0 beats";
            end;
        end;

        return nil;
    end
};

local function clockIn(p4: table, p5: number) -- Line: 61
    local v6 = p5 - p4.Q;

    if p4.R1 == p4.R0 or v6 <= 0 then
        return v6 / p4.R0;
    end;

    local v7 = p4.Q1 - p4.Q;
    local v8 = (p4.R1 - p4.R0) / v7;

    if v6 <= v7 then
        return math.log((p4.R0 + v8 * v6) / p4.R0) / v8;
    end;

    return math.log(p4.R1 / p4.R0) / v8 + (v6 - v7) / p4.R1;
end;

local function musicalIn(p9: table, p10: number) -- Line: 75
    if p9.R1 == p9.R0 or p10 <= 0 then
        return p10 * p9.R0;
    end;

    local v11 = p9.Q1 - p9.Q;
    local v12 = (p9.R1 - p9.R0) / v11;
    local v13 = math.log(p9.R1 / p9.R0) / v12;

    if p10 <= v13 then
        return p9.R0 * (math.exp(v12 * p10) - 1) / v12;
    end;

    return v11 + (p10 - v13) * p9.R1;
end;

function v3.Build(p14: table?, p15: table, p16: number) -- Line: 90
    -- upvalues: clockIn (copy)
    if not p14 or #p14 == 0 then
        return nil;
    end;

    local v17 = {};

    for i, v in p14 do
        local v18 = i;
        local v19 = v;

        for _, v2 in p15 do
            if v2.Kind == v19.At or v2.Name == v19.At then
                table.insert(v17, {
                    Q = v2.StartBeat + (v19.Beat or 0),
                    R = v19.BPM / p16,
                    Ramp = v19.Ramp,
                    I = v18
                });
                break;
            end;
        end;
    end;

    if #v17 == 0 then
        return nil;
    end;

    table.sort(v17, function(p20, p21) -- Line: 109
        if p20.Q == p21.Q then
            return p20.I < p21.I;
        end;

        return p20.Q < p21.Q;
    end);
    local u22 = {};

    local function add(p23: number, p24: number, p25: number, p26: number) -- Line: 116
        -- upvalues: u22 (copy), clockIn (ref)
        local v27 = u22[#u22];

        if v27 and p23 <= v27.Q + 1e-9 then
            table.remove(u22);
            v27 = u22[#u22];
        end;

        local v28;

        if v27 then
            v28 = v27.C + clockIn(v27, p23);
        else
            v28 = p23;
        end;

        table.insert(u22, {
            Q = p23,
            C = v28,
            R0 = p24,
            R1 = p25,
            Q1 = p26
        });
    end;

    add(0, 1, 1, 0);
    local v29 = 1;

    for i, v in v17 do
        local v30 = not v17[i + 1] and (1 / 0) or v17[i + 1].Q;

        if v.Ramp then
            local math_min_ret = math.min(v.Q + v.Ramp, v30);
            local v31 = v29 + (v.R - v29) * (math_min_ret - v.Q) / v.Ramp;
            add(v.Q, v29, v31, math_min_ret);
            v29 = v31;
        else
            v29 = v.R;
            add(v.Q, v29, v29, v.Q);
        end;
    end;

    return {
        Segs = u22
    };
end;

local function segAtQ(p32: table, p33: number) -- Line: 142
    local Segs = p32.Segs;
    local v34 = Segs[1];

    for i = 2, #Segs do
        if Segs[i].Q > p33 then
            break;
        end;

        v34 = Segs[i];
        local _ = i;
    end;

    return v34;
end;

local function segAtC(p35: table, p36: number) -- Line: 155
    local Segs = p35.Segs;
    local v37 = Segs[1];

    for i = 2, #Segs do
        if Segs[i].C > p36 then
            break;
        end;

        v37 = Segs[i];
        local _ = i;
    end;

    return v37;
end;

function v3.ToClock(p38: table?, p39: number) -- Line: 169
    -- upvalues: clockIn (copy)
    if not p38 then
        return p39;
    end;

    local Segs = p38.Segs;
    local v40 = Segs[1];

    for i = 2, #Segs do
        if Segs[i].Q > p39 then
            break;
        end;

        v40 = Segs[i];
        local _ = i;
    end;

    return v40.C + clockIn(v40, p39);
end;

function v3.ToMusical(p41: table?, p42: number) -- Line: 178
    -- upvalues: musicalIn (copy)
    if not p41 then
        return p42;
    end;

    local Segs = p41.Segs;
    local v43 = Segs[1];

    for i = 2, #Segs do
        if Segs[i].C > p42 then
            break;
        end;

        v43 = Segs[i];
        local _ = i;
    end;

    return v43.Q + musicalIn(v43, p42 - v43.C);
end;

function v3.RatioAt(p44: table?, p45: number) -- Line: 187
    if not p44 then
        return 1;
    end;

    local Segs = p44.Segs;
    local v46 = Segs[1];

    for i = 2, #Segs do
        if Segs[i].Q > p45 then
            break;
        end;

        v46 = Segs[i];
        local _ = i;
    end;

    if v46.R1 == v46.R0 or v46.Q1 <= p45 then
        return v46.R1;
    end;

    return v46.R0 + (v46.R1 - v46.R0) * math.max(0, p45 - v46.Q) / (v46.Q1 - v46.Q);
end;

return v3;