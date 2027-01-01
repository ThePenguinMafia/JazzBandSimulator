-- Decompiled with Potassium's decompiler.

local u15 = {
    clamp01 = function(p1: number) -- Line: 10, Name: clamp01
        return p1 < 0 and 0 or (p1 > 1 and 1 or p1);
    end,

    linear = function(p2: number) -- Line: 15, Name: linear
        return p2;
    end,

    inCubic = function(p3: number) -- Line: 19, Name: inCubic
        return p3 * p3 * p3;
    end,

    outCubic = function(p4: number) -- Line: 23, Name: outCubic
        local v5 = 1 - p4;

        return 1 - v5 * v5 * v5;
    end,

    inOutCubic = function(p6: number) -- Line: 28, Name: inOutCubic
        if p6 < 0.5 then
            return p6 * 4 * p6 * p6;
        end;

        local v7 = p6 * -2 + 2;

        return 1 - v7 * v7 * v7 / 2;
    end,

    outQuad = function(p8: number) -- Line: 36, Name: outQuad
        return 1 - (1 - p8) * (1 - p8);
    end,

    outBack = function(p9: number) -- Line: 42, Name: outBack
        local v10 = p9 - 1;

        return v10 * 2.25 * v10 * v10 + 1 + v10 * 1.25 * v10;
    end,

    seg = function(p11: number, p12: number, p13: number) -- Line: 50, Name: seg
        local v14 = (p11 - p12) / (p13 - p12);

        return v14 < 0 and 0 or (v14 > 1 and 1 or v14);
    end
};

function u15.curve(p16: table, p17: number) -- Line: 57
    -- upvalues: u15 (copy)
    local v18 = p16[1];

    if p17 <= v18[1] then
        return v18[2];
    end;

    local v19 = #p16;

    for i = 2, v19 do
        local v20 = p16[i];

        if p17 < v20[1] then
            local v21 = p16[i - 1];

            return v21[2] + (v20[2] - v21[2]) * (v20[3] or u15.inOutCubic)((p17 - v21[1]) / (v20[1] - v21[1]));
        end;

        local _ = i;
    end;

    return p16[v19][2];
end;

function u15.length(p22: table) -- Line: 76
    return p22[#p22][1];
end;

function u15.toward(p23: table, p24: number, p25: number, p26: number) -- Line: 82
    -- upvalues: u15 (copy)
    return p25 + (p26 - p25) * u15.curve(p23, p24);
end;

function u15.pulse(p27: number) -- Line: 89
    -- upvalues: u15 (copy)
    local v28 = p27 % 1;

    if v28 < 0.5 then
        return 1 - u15.inOutCubic(v28 * 2);
    end;

    return u15.inCubic((v28 - 0.5) * 2);
end;

local u29 = {
    [3] = { 1.15, 0.8, 0.85 },
    [4] = { 0.95, 1.2, 0.75, 1.1 },
    [5] = { 1.15, 0.8, 0.85, 1.05, 0.8 }
};

function u15.beatAccent(p30: number, p31: number?) -- Line: 106
    -- upvalues: u29 (copy)
    local v32 = u29[p31 or 4] or u29[4];

    return v32[math.floor(p30 + 0.5) % #v32 + 1];
end;

function u15.shift(p33: number, p34: number, p35: number) -- Line: 114
    -- upvalues: u15 (copy)
    local math_floor_ret = math.floor(p33 / p34);
    local v36 = math_floor_ret % 2 == 0 and -1 or 1;
    local v37 = (p33 / p34 - math_floor_ret - (1 - p35)) / p35;
    local v38 = u15.inOutCubic(v37 < 0 and 0 or (v37 > 1 and 1 or v37));

    return v36 + (-v36 - v36) * v38;
end;

function u15.spring(p39: number, p40: number, p41: number, p42: number, p43: number) -- Line: 124
    local v44 = p39 - p41;
    local v45 = p40 + v44 * p42;
    local math_exp_ret = math.exp(-p42 * p43);

    return p41 + (v44 + v45 * p43) * math_exp_ret, (p40 - v45 * (p42 * p43)) * math_exp_ret;
end;

function u15.fade(p46: number, p47: number, p48: number, p49: number) -- Line: 132
    return p47 + (p46 - p47) * math.exp(-p48 * p49);
end;

local inOutCubic = u15.inOutCubic;
local outBack = u15.outBack;
local outCubic = u15.outCubic;
u15.Curves = {
    Raise = {
        { 0, 0 },
        { 0.14, -0.12, inOutCubic },
        { 0.55, 1, outBack }
    },
    Lower = {
        { 0, 0 },
        { 0.15, -0.06, outCubic },
        { 0.75, 1, inOutCubic },
        { 0.85, 1.035, outCubic },
        { 0.95, 1, inOutCubic }
    },
    Bow = {
        { 0, 0 },
        { 0.25, 5, inOutCubic },
        { 0.85, -30, inOutCubic },
        { 1.15, -30 },
        { 1.65, 0, outBack }
    },
    BowNeck = {
        { 0, 0 },
        { 0.25, 4, inOutCubic },
        { 0.85, -10, inOutCubic },
        { 1.15, -13, outCubic },
        { 1.65, 0, outBack }
    },
    OvationIn = {
        { 0, 0 },
        { 0.2, 4, inOutCubic },
        { 0.7, -20, inOutCubic }
    },
    CheerIn = {
        { 0, 0 },
        { 0.18, -0.15, inOutCubic },
        { 0.5, 1, outBack }
    },
    Release = {
        { 0, 0 },
        { 0.12, -0.04, outCubic },
        { 0.6, 1, inOutCubic },
        { 0.75, 1.03, outCubic },
        { 0.9, 1, inOutCubic }
    },
    SoloUp = {
        { 0, 0 },
        { 0.3, -0.08, inOutCubic },
        { 0.95, 1, outBack }
    },
    SoloDown = {
        { 0, 0 },
        { 0.18, -0.05, outCubic },
        { 0.95, 1, inOutCubic },
        { 1.08, 1.03, outCubic },
        { 1.22, 1, inOutCubic }
    },
    StandLean = {
        { 0, 0 },
        { 0.3, -12, inOutCubic },
        { 0.62, -17, inOutCubic },
        { 0.98, 2, outCubic },
        { 1.15, 0, inOutCubic }
    },
    Stroke = {
        { 0, 0 },
        { 0.06, 0 },
        { 0.55, 1, outCubic },
        { 0.72, 1 },
        { 1, 0, u15.inCubic }
    },
    Oops = {
        { 0, 0 },
        { 0.07, 1, outCubic },
        { 0.22, 0.85, inOutCubic },
        { 0.7, 0, inOutCubic }
    },
    Entrance = {
        { 0, 0 },
        { 0.18, -0.12, inOutCubic },
        { 0.55, 1, outBack },
        { 1.45, 1 },
        { 1.95, -0.04, inOutCubic },
        { 2.15, 0, outCubic }
    },
    Twist = {
        { 0, 0 },
        { 0.2, -6, inOutCubic },
        { 0.6, 28, outBack },
        { 1.1, -18, inOutCubic },
        { 1.55, 6, inOutCubic },
        { 1.9, 0, outCubic }
    }
};

return u15;