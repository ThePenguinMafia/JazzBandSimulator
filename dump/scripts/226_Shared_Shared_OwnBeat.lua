-- Decompiled with Potassium's decompiler.

local u1 = {
    NEAR = require(script.Parent.Config).Judgements[2].Window / 1000,
    LOSE = 2,
    LEAD = 0.07,
    STALE = 0.02,
    HITCH = 0.3,
    SPAN = 0.25
};

function u1.Place(p2: number, p3: number) -- Line: 30
    -- upvalues: u1 (copy)
    local SPAN = u1.SPAN;
    local v4 = math.abs(p3) * 2;
    local v5 = 1 - p2 / math.max(SPAN, v4);

    return p2 + p3 * math.max(0, v5);
end;

function u1.Shift(p6: number, p7: number) -- Line: 37
    -- upvalues: u1 (copy)
    return p6 < 0 and -u1.NEAR <= p7 and 0 or p6;
end;

function u1.new() -- Line: 43
    return {
        On = true,
        Loose = 0
    };
end;

function u1.Judged(p8: table, p9: boolean) -- Line: 48
    -- upvalues: u1 (copy)
    if p9 then
        p8.On = true;
        p8.Loose = 0;

        return;
    end;

    p8.Loose = p8.Loose + 1;

    if p8.Loose >= u1.LOSE then
        p8.On = false;
    end;
end;

function u1.Due(p10: table, p11: number, p12: number, p13: number?) -- Line: 61
    -- upvalues: u1 (copy)
    local On = p10.On;

    if On then
        if -u1.STALE - math.min(p13 or 0, u1.HITCH) < p11 then
            On = p11 <= math.max(u1.LEAD, p12 * 2.5);
        else
            On = false;
        end;
    end;

    return On;
end;

return u1;