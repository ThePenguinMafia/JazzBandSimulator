-- Decompiled with Potassium's decompiler.

local Progression = require(script.Parent.Progression);
local v1 = {};

local function key(p2: any, p3: number) -- Line: 14
    if p2 == p3 or p2 == p3 + 1 then
        return p2;
    end;

    return p3;
end;

function v1.Of(p4: any, p5: any, p6: number) -- Line: 18
    -- upvalues: Progression (copy)
    local v7 = type(p4) == "table" and p4 and p4 or {};
    local v8 = type(p5) == "table" and p5 and p5 or {};
    local v9 = type(v7.Challenges) == "table" and (v7.Challenges or {}) or {};
    local v10 = type(v7.Weekly) == "table" and (v7.Weekly or {}) or {};
    local Day = v9.Day;
    local v11 = Progression.DayKey(p6);

    if Day ~= v11 and Day ~= v11 + 1 then
        Day = v11;
    end;

    local Week = v10.Week;
    local v12 = Progression.WeekKey(p6);

    if Week ~= v12 and Week ~= v12 + 1 then
        Week = v12;
    end;

    local v13 = 0;

    if v10.Week == Week then
        local v14 = type(v10.Claimed) == "table" and (v10.Claimed or {}) or {};
        local v15 = type(v10.Progress) == "table" and (v10.Progress or {}) or {};

        for _, v in Progression.WeeklyChallenges(Week) do
            if v14[v.Id] ~= true and (tonumber(v15[v.Stat]) or 0) >= v.Goal then
                v13 = v13 + 1;
            end;
        end;
    end;

    local v16 = (tonumber(v8.ChallengeDay) or 0) < Day;
    local v17 = (tonumber(v8.ChallengeWeek) or 0) < Week;

    return {
        Claim = v13,
        NewDaily = v16,
        NewWeekly = v17,
        Any = v13 > 0 and true or (v16 or v17),
        Day = Day,
        Week = Week
    };
end;

return v1;