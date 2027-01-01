-- Decompiled with Potassium's decompiler.

local Timing = require(script.Parent.Timing);
local u1 = {
    TARGET = 12,
    MIN = 10,
    MAX = 15
};

local function meterOf(p2) -- Line: 23
    return p2.Meter or 4;
end;

local function secondsBetween(p3, p4, p5) -- Line: 27
    -- upvalues: Timing (copy)
    return Timing.BeatTime(p3, p5) - Timing.BeatTime(p3, p4);
end;

function u1.BarBeat(p6, p7) -- Line: 33
    local v8 = tonumber(p7);

    if not (v8 and (v8 >= 1 and v8 % 1 == 0)) then
        return nil;
    end;

    local v9 = (v8 - 1) * (p6.Meter or 4);
    local Segments = p6.Segments;

    if type(Segments) ~= "table" then
        return v9;
    end;

    for _, v in Segments do
        if v.From - 1e-6 <= v9 and v9 < v.To - 1e-6 then
            return v9 + v.Offset;
        end;
    end;

    return nil;
end;

function u1.FirstFeatured(p10, p11) -- Line: 53
    if p10 then
        p10 = p10.EncoreFor;
    end;

    if type(p10) ~= "table" or type(p11.Parts) ~= "table" then
        return nil;
    end;

    local v12 = nil;

    for _, v in { p10.Chair, p10.Partner } do
        local v13;

        if type(v) == "string" then
            v13 = p11.Parts[v] or nil;
        else
            v13 = nil;
        end;

        for _, v2 in v13 and v13.Events or {} do
            if type(v2.b) == "number" and (v2.b >= -1e-6 and not (v2.ci or v12 ~= nil and v2.b >= v12)) then
                v12 = v2.b;
            end;
        end;
    end;

    return v12;
end;

local function songEndQ(p14) -- Line: 71
    -- upvalues: Timing (copy)
    return p14.QEndBeat or Timing.MusicalBeat(p14, p14.EndBeat or (p14.TotalBeats or 0));
end;

function u1.BarsFrom(p15, p16) -- Line: 77
    -- upvalues: Timing (copy), u1 (copy)
    local v17 = p15.Meter or 4;
    local v18 = 1;
    local v19 = nil;
    local v20 = nil;

    for i = 1, 64 do
        local v21 = Timing.BeatTime(p15, p16 + i * v17) - Timing.BeatTime(p15, p16);
        local v22;

        if v21 < u1.MIN then
            v22 = u1.MIN - v21;
        else
            v22 = u1.MAX >= v21 and 0 or v21 - u1.MAX;
        end;

        local v23 = v22 * 1000 + math.abs(v21 - u1.TARGET);

        if v20 == nil or v23 < v20 - 1e-9 then
            v19 = v21;
            v18 = i;
        else
            v23 = v20;
        end;

        if u1.MAX + 30 < v21 then
            break;
        end;

        v20 = v23;
        local _ = i;
    end;

    return v18, v19;
end;

function u1.For(p24, p25) -- Line: 96
    -- upvalues: Timing (copy), u1 (copy)
    if type(p25) ~= "table" or (type(p25.SecPerBeat) ~= "number" or p25.SecPerBeat <= 0) then
        return nil, "no plan";
    end;

    local v26 = p25.Meter or 4;
    local v27 = p25.QEndBeat or Timing.MusicalBeat(p25, p25.EndBeat or (p25.TotalBeats or 0));

    if v27 <= 0 then
        return nil, "an empty song";
    end;

    local v28;

    if p24 then
        v28 = p24.Data;
    else
        v28 = p24;
    end;

    local v29 = p24 and p24.Preview;

    if not v29 then
        if type(v28) == "table" then
            v29 = v28.Preview or nil;
        else
            v29 = nil;
        end;
    end;

    local v30 = nil;
    local v31 = nil;
    local v32, v33;

    if type(v29) == "table" then
        v32 = u1.BarBeat(p25, v29.Bar);

        if v32 and v32 < v27 - 1e-6 then
            v31 = "Preview";
            v33 = tonumber(v29.Bars);

            if v33 and (v33 >= 1 and v33 % 1 == 0) then
                local v34 = Timing.BeatTime(p25, v32 + v33 * v26) - Timing.BeatTime(p25, v32);

                if u1.MIN - 1e-6 <= v34 then
                    if v34 > u1.MAX + 1e-6 then
                        v33 = v30;
                    end;
                else
                    v33 = v30;
                end;
            else
                v33 = v30;
            end;
        else
            v33 = v30;
            v32 = nil;
        end;
    else
        v33 = v30;
        v32 = nil;
    end;

    if not v32 then
        local v35 = u1.FirstFeatured(p24, p25);

        if v35 then
            local v36 = Timing.MusicalBeat(p25, v35) / v26 + 1e-9;
            v32 = math.floor(v36) * v26;
            v31 = "Featured";
        end;
    end;

    if not v32 then
        local v37 = p25.Sections and (p25.Sections[2] or p25.Sections[1]);
        local v38 = not v37 and 0 or Timing.MusicalBeat(p25, v37.StartBeat);
        v32 = math.floor(v38 / v26 + 1e-9) * v26;
        v31 = "Head";
    end;

    local math_max_ret = math.max(0, v32);
    local v39 = v33 or u1.BarsFrom(p25, math_max_ret);
    local v40 = math_max_ret + v39 * v26;

    if v27 + 1e-6 < v40 then
        local v41 = math_max_ret - math.ceil((v40 - v27) / v26 - 1e-9) * v26;
        math_max_ret = math.max(0, v41);
        v40 = math.min(math_max_ret + v39 * v26, v27);
    end;

    return {
        FromBeat = Timing.ClockBeat(p25, math_max_ret),
        ToBeat = Timing.ClockBeat(p25, v40),
        FromQ = math_max_ret,
        ToQ = v40,
        Seconds = Timing.BeatTime(p25, v40) - Timing.BeatTime(p25, math_max_ret),
        Bars = (v40 - math_max_ret) / v26,
        Source = v31
    };
end;

return u1;