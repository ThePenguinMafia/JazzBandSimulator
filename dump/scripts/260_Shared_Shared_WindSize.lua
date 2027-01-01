-- Decompiled with Potassium's decompiler.

local u1 = {
    On = true,
    Of = {
        Clarinet = {
            Along = 1.5,
            Across = 1.5,
            StandOut = 1.2,
            Axis = { 0, -0.8, -0.6 },
            Pivot = { 0, 1.502, -0.6227 },
            Rest = { 0, -0.086, -1.8137 }
        },
        Flute = {
            Along = 1.5,
            Across = 1.7,
            Axis = { 0.9841, -0.0984, 0.1476 },
            Pivot = { 0, 1.5555, -0.592 }
        }
    }
};

function u1.Spec(p2) -- Line: 35
    -- upvalues: u1 (copy)
    if u1.On and type(p2) == "string" then
        return u1.Of[p2];
    end;

    return nil;
end;

function u1.Move(p3: table, p4: table, p5: number, p6: number, p7: number) -- Line: 43
    local Axis = p3.Axis;
    local v8 = p5 - p4[1];
    local v9 = p6 - p4[2];
    local v10 = p7 - p4[3];
    local Across = p3.Across;
    local v11 = (v8 * Axis[1] + v9 * Axis[2] + v10 * Axis[3]) * (p3.Along - p3.Across);

    return p4[1] + v8 * Across + Axis[1] * v11, p4[2] + v9 * Across + Axis[2] * v11, p4[3] + v10 * Across + Axis[3] * v11;
end;

function u1.Factor(p12: table, p13: number) -- Line: 52
    return p12.Across + (p12.Along - p12.Across) * math.min(1, p13 * p13);
end;

u1.HOME_NEAR = 1.8;
u1.HOME_FAR = 3;

function u1.StandShift(p14: number, p15: number, p16: number) -- Line: 61
    -- upvalues: u1 (copy)
    local v17 = u1.HOME_FAR < p14;

    if p14 < u1.HOME_NEAR or u1.HOME_FAR + p16 < p14 then
        return 0;
    end;

    if p15 > 0 and not v17 then
        return p15;
    end;

    return (p15 > 0 or not v17) and 0 or -p16;
end;

return u1;