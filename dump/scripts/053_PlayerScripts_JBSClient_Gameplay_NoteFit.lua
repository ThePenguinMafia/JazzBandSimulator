-- Decompiled with Potassium's decompiler.

local u1 = {
    LEAST = 3,
    LANE_GAP = 4,
    HIT_MIN = 0.6,
    SPREAD = 108
};

function u1.Size(p2, p3, p4) -- Line: 19
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor(p2 * p3 + 0.5);

    if p4 > 1 then
        local v5 = math.floor(p4) - u1.LANE_GAP;
        local math_max_ret = math.max(p2, v5);
        math_floor_ret = math.min(math_floor_ret, math_max_ret);
    end;

    return math.max(u1.LEAST, math_floor_ret);
end;

function u1.Slot(p6, p7, p8) -- Line: 29
    return (p8 - p6 - p7) % p8 + 1;
end;

function u1.Under(p9, p10) -- Line: 34
    return p9 / 2 + 4 + p10 + 6;
end;

function u1.HitY(p11, p12, p13, p14) -- Line: 39
    -- upvalues: u1 (copy)
    local v15 = 1 - u1.Under(p12, p13) / p11;

    return math.clamp(v15, u1.HIT_MIN, p14);
end;

u1.ROW_LEAST = 200;
u1.ROW_GAP = 4;

function u1.RowLanes(p16, p17, p18, p19) -- Line: 52
    -- upvalues: u1 (copy)
    local v20 = p16 * 0.25;
    local v21 = p16 * 0.75;

    if p18 and p19 then
        v20 = math.max(v20, p18 + u1.ROW_GAP - p17);
        v21 = math.min(v21, p19 - p17);
    end;

    local math_ceil_ret = math.ceil(v20);
    local math_floor_ret = math.floor(v21);

    if math_floor_ret - math_ceil_ret < u1.ROW_LEAST then
        return math.floor(p16 * 0.5), 0, true;
    end;

    return math_floor_ret - math_ceil_ret, math.floor((math_ceil_ret + math_floor_ret - p16) / 2 + 0.5), false;
end;

return u1;