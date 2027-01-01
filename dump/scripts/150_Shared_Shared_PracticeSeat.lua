-- Decompiled with Potassium's decompiler.

local u1 = {
    ROOT_ABOVE_SEAT = 1.05,
    STAND_ROOT = 3,
    SIDE = Vector3.new(2.5, 3, 0)
};

function u1.RootUp(p2: number?) -- Line: 24
    -- upvalues: u1 (copy)
    if type(p2) == "number" and p2 > 0 then
        return p2 + u1.ROOT_ABOVE_SEAT;
    end;

    return u1.STAND_ROOT;
end;

function u1.Point(p3, p4: number?) -- Line: 34
    -- upvalues: u1 (copy)
    return p3 * CFrame.new(0, u1.RootUp(p4), 0);
end;

function u1.StandUp(p5) -- Line: 40
    -- upvalues: u1 (copy)
    return p5 * CFrame.new(u1.SIDE);
end;

u1.FLOOR = {
    DRUMS = true,
    PIANO = true
};
u1.STAND_PARTS = { "StandPole", "StandFoot", "StandDesk", "StandLedge", "Sheet" };
u1.CHAIR_MODEL = "PracticeChair";
u1.SPEEDS = {
    Normal = 1,
    Slow = 0.75
};

return u1;