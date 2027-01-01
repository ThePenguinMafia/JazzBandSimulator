-- Decompiled with Potassium's decompiler.

local u1 = {
    H = 44,
    H_SMALL = 36,
    SLOT_H = 32,
    PROG_H = 7,
    SLOT_Y = 3,
    GAP = 2,
    EDGE = 6,
    PERCENT_X = 12,
    PERCENT_H = 24,
    PERCENT_MIN = 15,
    PERCENT_EM = 5.4,
    PERCENT_GAP = 8
};

function u1.Room(p2, p3) -- Line: 24
    -- upvalues: u1 (copy)
    return p2 - (u1.PERCENT_X + math.ceil(p3 * u1.PERCENT_EM) + u1.PERCENT_GAP) - u1.EDGE;
end;

function u1.Layout(p4) -- Line: 32
    -- upvalues: u1 (copy)
    local math_max_ret = math.max(96, p4.Want or 168);
    local v5 = p4.Need or math.min(math_max_ret, 120);
    local Percent = p4.Percent;
    local v6 = false;

    if p4.W > 1 and u1.Room(p4.W, Percent) < v5 then
        local v7 = Percent;

        while u1.PERCENT_MIN < Percent and u1.Room(p4.W, Percent) < v5 do
            Percent = Percent - 1;
        end;

        if u1.Room(p4.W, Percent) < v5 then
            Percent = v7;
            v6 = true;
        elseif not p4.Once then
            Percent = v7;
        end;
    end;

    local v8;

    if p4.Small then
        v8 = u1.H_SMALL;
    else
        v8 = u1.H;
    end;

    local v9 = p4.Small and 2 or 4;
    local SLOT_Y = u1.SLOT_Y;

    if v6 then
        SLOT_Y = v9 + u1.PERCENT_H + 4;

        if p4.Used then
            v8 = SLOT_Y + u1.SLOT_H + 4 + u1.PROG_H;
        end;
    else
        if p4.Used or p4.Once then
            v8 = math.max(v8, u1.SLOT_Y + u1.SLOT_H + u1.GAP + u1.PROG_H);
        end;

        if p4.Once then
            v9 = math.floor((v8 - u1.PROG_H - u1.PERCENT_H) / 2);
        end;
    end;

    local v10;

    if v6 then
        v10 = p4.W - 2 * u1.EDGE;
    else
        v10 = u1.Room(p4.W, Percent);
    end;

    local v11 = {
        H = v8,
        Wrap = v6
    };
    local math_min_ret = math.min(math_max_ret, v10);
    local math_max_ret2 = math.max(96, math_min_ret);
    v11.SlotW = math.floor(math_max_ret2);
    v11.SlotY = SLOT_Y;
    v11.Percent = Percent;
    v11.PercentY = v9;

    return v11;
end;

return u1;