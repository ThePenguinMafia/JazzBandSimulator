-- Decompiled with Potassium's decompiler.

local u1 = {
    SHARE = 0.4,
    MIN_PX = 24,
    MAX_PX = 56,
    SPAN = 0.3,
    KEEP = 12,
    ANY_SIDE = true
};
local u2 = u1.SPAN / (u1.KEEP - 2);
u1.CARD = {
    Fall = "then SWIPE sideways",
    Doit = "then SWIPE sideways",
    Bend = "SWIPE sideways, keep holding",
    Gliss = "SWIPE sideways, keep holding"
};

function u1.Threshold(p3: number?) -- Line: 54
    -- upvalues: u1 (copy)
    local v4 = tonumber(p3);

    if v4 == nil or (v4 ~= v4 or v4 <= 0) then
        return u1.MIN_PX;
    end;

    local math_floor_ret = math.floor(u1.SHARE * v4 + 0.5);

    return math.clamp(math_floor_ret, u1.MIN_PX, u1.MAX_PX);
end;

local function arm(p5: table, p6: number, p7: number, p8: number) -- Line: 63
    p5.N = 0;
    p5.Head = 1;
    p5.Kept = (-1 / 0);
    p5.LX = p6;
    p5.LY = p7;
    p5.LT = p8;
end;

function u1.New(p9: number?, p10: number, p11: number, p12: number) -- Line: 69
    -- upvalues: u1 (copy)
    return {
        N = 0,
        Head = 1,
        Kept = (-1 / 0),
        Need = u1.Threshold(p9),
        Xs = table.create(u1.KEEP, 0),
        Ys = table.create(u1.KEEP, 0),
        Ts = table.create(u1.KEEP, 0),
        LX = p10,
        LY = p11,
        LT = p12
    };
end;

function u1.Feed(p13: table, p14: number, p15: number, p16: number) -- Line: 88
    -- upvalues: u2 (copy), u1 (copy)
    local math_max_ret = math.max(p13.LT, p16 - u2);

    if u2 <= math_max_ret - p13.Kept then
        local Head = p13.Head;
        local Ys = p13.Ys;
        local Ts = p13.Ts;
        local LY = p13.LY;
        p13.Xs[Head] = p13.LX;
        Ys[Head] = LY;
        Ts[Head] = math_max_ret;
        p13.Head = Head % u1.KEEP + 1;
        p13.N = math.min(p13.N + 1, u1.KEEP);
        p13.Kept = math_max_ret;
    end;

    p13.LX = p14;
    p13.LY = p15;
    p13.LT = p16;

    for i = 1, p13.N do
        local v17;

        if p16 - p13.Ts[i] <= u1.SPAN then
            local v18 = p14 - p13.Xs[i];
            local math_abs_ret = math.abs(v18);

            if p13.Need <= math_abs_ret and math.abs(p15 - p13.Ys[i]) <= math_abs_ret then
                p13.N = 0;
                p13.Head = 1;
                p13.Kept = (-1 / 0);
                p13.LX = p14;
                p13.LY = p15;
                p13.LT = p16;
                local v19 = true;

                if v18 < 0 then
                    return v19, -1;
                end;

                return v19, 1;
            end;

            v17 = i;
        else
            v17 = i;
        end;
    end;

    return false, 0;
end;

function u1.Plays(p20: number, p21: number) -- Line: 113
    -- upvalues: u1 (copy)
    return u1.ANY_SIDE or p20 == p21;
end;

function u1.InWindow(p22: table?, p23: number, p24: number, p25: number) -- Line: 120
    local v26;

    if p22 and p22.Flick ~= nil then
        v26 = p22.FlickT;
    else
        v26 = nil;
    end;

    if p22 == nil or type(v26) ~= "number" then
        return false;
    end;

    local v27;

    if v26 - p24 <= p23 then
        v27 = p23 <= p22.T + (p22.Hold or 0) + p25;
    else
        v27 = false;
    end;

    return v27;
end;

function u1.FlickGuard(p28: table, p29: table, p30: number, p31: boolean) -- Line: 134
    local Flick = p29.Flick;
    p28.HitAt[Flick] = p30;

    if not p31 then
        local HitDown = p28.HitDown;
        p28.UpAt[Flick] = nil;
        HitDown[Flick] = true;
    end;

    return Flick;
end;

return u1;