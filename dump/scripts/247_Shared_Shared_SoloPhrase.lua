-- Decompiled with Potassium's decompiler.

local u1 = {
    Together = 0.05,
    Catch = 0.6,
    CatchMax = 0.06,
    Slice = 0.06,
    CrackLen = 0.3,
    WrongLen = 0.25,
    WrongMin = 0.08
};

function u1.At(p2: number, p3: number, p4: number) -- Line: 23
    -- upvalues: u1 (copy)
    local math_max_ret = math.max(0, p4 - p3);

    if math_max_ret <= u1.Together then
        return p2 + math_max_ret;
    end;

    return math.max(p4, p2);
end;

function u1.Times(p5: number, p6: number, p7: table) -- Line: 35
    -- upvalues: u1 (copy)
    local v8 = nil;
    local v9 = nil;
    local v10 = {};

    for i, v in p7 do
        local math_max_ret = math.max(0, v - p6);

        if math_max_ret <= u1.Together then
            v8 = p5 + math_max_ret;
        else
            local math_max_ret2 = math.max(v, p5);

            if v8 and v9 then
                local v11 = v8 + math.min((v - v9) * u1.Catch, u1.CatchMax);
                v8 = math.max(math_max_ret2, v11);
            else
                v8 = math_max_ret2;
            end;
        end;

        v10[i] = v8;
        v9 = v;
    end;

    return v10;
end;

function u1.Wait(p12: number, p13: number, p14: table?) -- Line: 61
    -- upvalues: u1 (copy)
    local v15 = p12;

    for _, v in p14 or {} do
        if type(v) == "table" and (not v.Dead and type(v.T) == "number") then
            local v16 = v.Dur or 0;
            local math_min_ret = math.min(v16, u1.Slice);
            local math_max_ret = math.max(math_min_ret, 0.01);

            if v.T > p12 - 0.005 then
                local math_min_ret2 = math.min(p13, v.T + v16);
                v15 = math.max(v15, math_min_ret2, v.T + math_max_ret);
            elseif p12 < v.T + math_max_ret then
                v15 = math.max(v15, v.T + math_max_ret);
            end;
        end;
    end;

    return v15;
end;

function u1.Sounds(p17: table, p18: number, p19: number, p20: number, p21: boolean?) -- Line: 82
    -- upvalues: u1 (copy)
    local v22 = {};
    local v23 = {};

    for _, v in p17 do
        if not (v.p == nil and v.h == nil or p21 and v.b * p20 - p18 > u1.Together) then
            table.insert(v22, v);
            table.insert(v23, v.b * p20);
        end;
    end;

    local v24 = u1.Times(p19, p18, v23);
    local v25 = {};

    for i, v in v22 do
        local v26 = v23[i];
        local v27 = v24[i];
        local v28 = (v.d or 0) * p20;

        if v26 + 1e-6 < v27 and v26 - p18 > u1.Together then
            local math_min_ret = math.min(v28, u1.CatchMax);
            v28 = math.max(v26 + v28 - v27, math_min_ret);
        end;

        if p21 then
            v28 = math.min(v28, u1.CrackLen);
        end;

        v25[i] = {
            E = v,
            T = v27,
            Dur = v28
        };
    end;

    return v25;
end;

function u1.WrongDur(p29: number, p30: table?) -- Line: 109
    -- upvalues: u1 (copy)
    local WrongLen = u1.WrongLen;

    for _, v in p30 or {} do
        if type(v) == "table" and not (v.Dead or (type(v.T) ~= "number" or v.T <= p29 + 0.001)) then
            local math_max_ret = math.max(u1.WrongMin, v.T - p29);
            WrongLen = math.min(WrongLen, math_max_ret);
        end;
    end;

    return WrongLen;
end;

function u1.Cut(p31: number, p32: number?, p33: number) -- Line: 122
    return p32 and p31 + p32 <= p33 and "keep" or (p33 <= p31 + 0.005 and "cancel" or "end");
end;

return u1;