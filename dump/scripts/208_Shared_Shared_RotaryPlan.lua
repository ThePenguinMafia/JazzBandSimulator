-- Decompiled with Potassium's decompiler.

local u1 = {
    Horn = {
        Slow = 0.8,
        Fast = 6.67,
        Up = 0.45,
        Down = 0.75
    },
    Drum = {
        Slow = 0.67,
        Fast = 5.67,
        Up = 1.7,
        Down = 1.4
    },
    Songs = {
        OyeComoVa = { { -8, false }, { 26, true }, { 32, false }, { 64, true }, { 80, false }, { 112, true }, { 120, false }, { 149.5, true }, { 168, false }, { 186, true }, { 224, false }, { 256, true } }
    }
};

function u1.Fast(p2: string?, p3: number) -- Line: 34
    -- upvalues: u1 (copy)
    local v4 = false;
    local v5;

    if p2 then
        v5 = u1.Songs[p2];
    else
        v5 = nil;
    end;

    for _, v in v5 or {} do
        if p3 < v[1] then
            break;
        end;

        v4 = v[2];
    end;

    return v4;
end;

function u1.Glide(p6: any, p7: number, p8: boolean, p9: number) -- Line: 46
    local v10;

    if p8 then
        v10 = p6.Fast;
    else
        v10 = p6.Slow;
    end;

    local v11;

    if p7 < v10 then
        v11 = p6.Up;
    else
        v11 = p6.Down;
    end;

    local v12 = -math.max(0, p9) / v11;

    return v10 + (p7 - v10) * math.exp(v12);
end;

return u1;