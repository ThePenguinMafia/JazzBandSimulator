-- Decompiled with Potassium's decompiler.

local u1 = {
    Image = "rbxassetid://103172057962602",
    Wide = 7,
    Tall = 2,
    Word = {
        Offset = Vector2.new(1, 0),
        Size = Vector2.new(1022, 292)
    },
    Sparks = {
        Offset = Vector2.new(1, 292),
        Size = Vector2.new(1022, 292)
    },
    Small = {
        Image = "rbxassetid://90046236949204",
        Wide = 8,
        Tall = 3,
        Under = 13,
        Nudge = 0.15,
        Size = Vector2.new(352, 132)
    },
    Letters = 6,
    Full = 6.45,
    Room = 6.225,
    Rise = 0.25,
    Foot = Vector2.new(0.9245, 0.2945),
    Faces = {
        JosefinSans = {
            Cap = 0.74,
            Base = 0.253
        },
        BuilderSans = {
            Cap = 0.56,
            Base = 0.278
        },
        RobotoMono = {
            Cap = 0.547,
            Base = 0.299
        }
    }
};
local u2 = {
    Cap = 0.65,
    Base = 0.265
};

function u1.Face(p3: string?) -- Line: 37
    -- upvalues: u1 (copy), u2 (copy)
    local v4 = type(p3) ~= "string" and "" or (string.match(p3, "([%w_]+)%.json$") or p3);

    return u1.Faces[v4] or u2;
end;

u1.Most = {
    Row = 1.15,
    Inline = 1.15,
    Hero = 1.15,
    Rows = 1,
    Alone = 1.3
};
u1.RowGap = 1.14;
u1.Fill = 0.98;
u1.Least = 7.5;

function u1.Size(p5: string?, p6: number, p7: number?, p8, p9: number, p10: string?) -- Line: 54
    -- upvalues: u1 (copy)
    local math_max_ret = math.max(p9, 0.01);
    local v11 = u1.Face(p5).Cap * p6;
    local v12 = v11 * (u1.Most[p10 or "Inline"] or 1.15);

    if p7 then
        v12 = math.clamp(p7 * u1.Fill / u1.Letters, v11, v12);
    end;

    local v13 = math.max(v12 * math_max_ret, u1.Least) + 0.5;
    local math_floor_ret = math.floor(v13);

    if p8 then
        local v14;

        if p7 then
            v14 = u1.Letters;
        else
            v14 = u1.Full;
        end;

        local v15 = math_max_ret * math.min(p8.X / v14, p8.Y / (1 + 2 * u1.Rise));
        local math_floor_ret2 = math.floor(v15);
        math_floor_ret = math.min(math_floor_ret, math_floor_ret2);
    end;

    if math_floor_ret < math.floor(u1.Least) then
        return nil;
    end;

    return math_floor_ret / math_max_ret;
end;

u1.Tight = 1.5;

function u1.Under(p16: number, p17: number, p18: function) -- Line: 76
    -- upvalues: u1 (copy)
    local v19 = p17 * u1.Room;
    local v20 = p18(p16);
    local v21 = p16 * v19 / math.max(v20, 1);

    if p16 <= v21 then
        return p16;
    end;

    local math_floor_ret = math.floor(p16);
    local v22 = math.ceil(v21) + 2;
    local math_min_ret = math.min(math_floor_ret, v22);
    local v23 = math.floor(v21) - 2;
    local v24 = (1 / 0);

    for i = math_min_ret, math.max(1, v23), -1 do
        local v25 = p18(i) - v19;

        if v25 < 0 then
            v25 = -v25 * u1.Tight;
        end;

        local v26;

        if v25 <= v24 then
            p16 = i;
            v24 = v25;
            v26 = p16;
            local v27 = p16;
            p16 = v26;
            v27 = v26;
        else
            v26 = i;
        end;
    end;

    return p16;
end;

function u1.Drop(p28: string?, p29: number, p30: number, p31: boolean?) -- Line: 95
    -- upvalues: u1 (copy)
    local v32 = u1.Face(p28);

    if p31 then
        return (v32.Base - v32.Cap / 2) * p29;
    end;

    return v32.Base * p29 - p30 / 2;
end;

u1.Every = 1.5;
u1.Flick = 0.32;
u1.FlickBy = 0.3;

function u1.Beat(p33: number) -- Line: 103
    -- upvalues: u1 (copy)
    local v34 = p33 % u1.Every;

    return (p33 < u1.Every or u1.Flick < v34) and 1 or 1 + u1.FlickBy * math.sin(3.141592653589793 * v34 / u1.Flick);
end;

return u1;