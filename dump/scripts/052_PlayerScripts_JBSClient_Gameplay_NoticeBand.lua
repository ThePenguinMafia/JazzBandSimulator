-- Decompiled with Potassium's decompiler.

local u1 = {
    On = true,
    PANEL = 0.45,
    BAR = 0.65,
    BUTTON = 0.35,
    WORDS = 0.2,
    BAR_PLAY = 0.85,
    BUTTON_PLAY = 0.6,
    OUTLINE = 0.35,
    REST = 0.8,
    KEEP = 300,
    GAP = 4,
    LEAST = 56,
    MOST = 96,
    SHARE = 0.4,
    ROOMY = 120,
    SETTLE = 3,
    KEEPS = {
        PracticeHud = true
    },
    ORDER = { "Warn", "Words", "SoloCard", "Banners", "Coach", "Toasts", "Throw" }
};

function u1.Front(p2) -- Line: 46
    -- upvalues: u1 (copy)
    for _, v in u1.ORDER do
        if p2[v] then
            return v;
        end;
    end;

    return nil;
end;

function u1.Turn(p3, p4) -- Line: 56
    -- upvalues: u1 (copy)
    for _, v in u1.ORDER do
        if v == p4 then
            return true;
        end;

        if p3[v] then
            return false;
        end;
    end;

    return true;
end;

function u1.Pick(p5) -- Line: 69
    local v6 = nil;

    for i, v in p5 do
        local v7;

        if v6 then
            v7 = p5[v6];
        else
            v7 = v6;
        end;

        if not (v7 and (v.Timed ~= true or v7.Timed == true) and (v.Timed == true ~= (v7.Timed == true) or v.Order <= v7.Order)) then
            v6 = i;
        end;
    end;

    return v6;
end;

function u1.Hold(p8, p9, p10, p11, p12) -- Line: 83
    -- upvalues: u1 (copy)
    if p8 == nil or (p8.Key ~= p9 or not u1.On) then
        return {
            Key = p9,
            Top = p10,
            Low = p11,
            At = p12
        };
    end;

    if p12 - p8.At < u1.SETTLE or p8.Top == nil then
        p8.Top = p10;
        p8.Low = p11;
    end;

    return p8;
end;

function u1.Height(p13) -- Line: 96
    local Grow = p13.Grow;

    if p13.Low and p13.GuiH > 1 then
        local math_floor_ret = math.floor(p13.GuiH - 8 - p13.Low - p13.Gap);
        Grow = math.min(Grow, math_floor_ret);
    end;

    local Ref = p13.Ref;
    local math_floor_ret = math.floor(p13.GuiH * p13.Floor);
    local math_min_ret = math.min(Ref, math_floor_ret);

    return math.clamp(Grow, math_min_ret, p13.Grow);
end;

function u1.Place(p14) -- Line: 109
    -- upvalues: u1 (copy)
    if p14.Reverse or (p14.Free == nil or (p14.Free >= u1.ROOMY or p14.H < 200)) then
        return nil;
    end;

    local v15 = p14.Strip + u1.GAP;
    local v16 = p14.Strip + u1.SHARE * (p14.Hit * p14.H - p14.Strip);

    if p14.Pads then
        v16 = math.min(v16, p14.Pads * p14.H - 8);
    end;

    local math_floor_ret = math.floor(v16 - v15);

    if math_floor_ret < u1.LEAST / 2 then
        return nil;
    end;

    local v17 = math.floor(0.32 * p14.H) - 34 - v15;
    local math_clamp_ret = math.clamp(v17, u1.LEAST, u1.MOST);

    return {
        Y = math.floor(v15),
        H = math.min(math_clamp_ret, math_floor_ret),
        Max = math_floor_ret
    };
end;

function u1.Stays(p18) -- Line: 129
    -- upvalues: u1 (copy)
    return u1.On and p18 == true;
end;

function u1.Duck(p19, p20, p21, p22) -- Line: 136
    -- upvalues: u1 (copy)
    local v23 = p20 * p20 * (3 - 2 * p20);

    if not u1.Stays(p19) then
        local v24 = math.max(0, p21 - p22) * v23 + 0.5;

        return math.floor(v24), nil;
    end;

    local v25 = 0;

    if v23 > 0 then
        return v25, v23;
    end;

    return v25, nil;
end;

function u1.Fade(p26, p27) -- Line: 146
    -- upvalues: u1 (copy)
    return p26 + (math.max(p26, u1.REST) - p26) * p27;
end;

function u1.Strip(p28) -- Line: 152
    -- upvalues: u1 (copy)
    return 1 - (1 - u1.PANEL) * (p28 or 0);
end;

function u1.Outline(p29) -- Line: 156
    -- upvalues: u1 (copy)
    return not p29 and 1 or u1.OUTLINE;
end;

function u1.Bar(p30) -- Line: 160
    -- upvalues: u1 (copy)
    if p30 then
        return u1.BAR, u1.BUTTON;
    end;

    return u1.BAR_PLAY, u1.BUTTON_PLAY;
end;

function u1.Window(p31) -- Line: 171
    -- upvalues: u1 (copy)
    return u1.On and (p31.Open and (p31.Playing and p31.Stays)) and (p31.Rest and "Front" or "Shut") or nil;
end;

function u1.Seen(p32, p33, p34) -- Line: 179
    return (p32 or 0) + (not p33 and 0 or math.max(0, p34 - p33));
end;

function u1.Deadline(p35, p36, p37, p38, p39) -- Line: 184
    -- upvalues: u1 (copy)
    if p39 and p38 - p36 < u1.KEEP then
        return p35 + math.max(0, p38 - p37);
    end;

    return p35;
end;

return u1;