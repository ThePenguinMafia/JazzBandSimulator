-- Decompiled with Potassium's decompiler.

local u1 = {
    LEAD = 0.05,
    MISSES = 2,
    GRACE = 0.12,
    WAIT_MIN = 0.3,
    WAIT_MAX = 0.9,
    LAG_START = 0.25,
    LAG_SMOOTH = 0.2,
    SOON = 0.02
};

function u1.new(p2: table) -- Line: 41
    -- upvalues: u1 (copy)
    return {
        Next = 1,
        On = true,
        Miss = 0,
        Notes = p2,
        Open = {},
        Done = {},
        Lag = u1.LAG_START
    };
end;

function u1.Due(p3: table, p4: number, p5: number, p6: function) -- Line: 48
    -- upvalues: u1 (copy)
    local v7 = {};

    while p3.Next <= #p3.Notes do
        local Next = p3.Next;
        local v8 = p3.Notes[Next];
        local v9;

        if p3.On then
            v9 = p5;
        else
            v9 = u1.SOON;
        end;

        if p4 + v9 < v8.T then
            break;
        end;

        p3.Next = p3.Next + 1;

        if p3.On and (v8.T >= p4 + u1.SOON and p6(Next, v8)) then
            p3.From = p3.From or v8.T;
            p3.Open[Next] = v8.T;
            table.insert(v7, Next);
        end;
    end;

    return v7;
end;

function u1.Heard(p10: table, p11: number, p12: number) -- Line: 70
    -- upvalues: u1 (copy)
    local v13 = p10.Notes[p11];

    if v13 then
        local math_clamp_ret = math.clamp(p12 - v13.T, 0, 1);
        p10.Lag = p10.Lag + (math_clamp_ret - p10.Lag) * u1.LAG_SMOOTH;
    end;

    p10.On = true;
    p10.Miss = 0;

    if p10.Open[p11] == nil then
        local v14;

        if p10.Done[p11] == true then
            v14 = true;
        elseif p10.From == nil or v13 == nil then
            v14 = false;
        else
            v14 = v13.T < p10.From;
        end;

        return v14;
    end;

    p10.Open[p11] = nil;
    p10.Done[p11] = true;

    return true;
end;

function u1.Wait(p15: table, p16: number) -- Line: 86
    -- upvalues: u1 (copy)
    return math.clamp(p16 + p15.Lag + u1.GRACE, u1.WAIT_MIN, u1.WAIT_MAX);
end;

function u1.Overdue(p17: table, p18: number, p19: number) -- Line: 91
    -- upvalues: u1 (copy)
    local v20 = u1.Wait(p17, p19);
    local v21 = {};

    for i, v in p17.Open do
        if v + v20 < p18 then
            table.insert(v21, i);
        end;
    end;

    if #v21 > 0 then
        table.sort(v21);

        for _, v in v21 do
            p17.Open[v] = nil;
            p17.Done[v] = true;
            p17.Miss = p17.Miss + 1;
        end;

        if p17.Miss >= u1.MISSES then
            p17.On = false;
            p17.From = nil;
        end;
    end;

    return v21;
end;

function u1.Together(p22: any, p23: any, p24: string, p25: string, p26: number, p27: number) -- Line: 115
    if p24 == p25 then
        return false;
    end;

    for i, v in type(p23) ~= "table" and {} or p23 do
        local v28;

        if type(p22) == "table" then
            v28 = p22[i];
        else
            v28 = false;
        end;

        if v28 and type(v) == "table" and (v.Chair == p24 and v.Partner == p25 or v.Chair == p25 and v.Partner == p24) and (v28.StartBeat - p27 <= p26 and p26 < v28.EndBeat) then
            return true;
        end;
    end;

    return false;
end;

return u1;