-- Decompiled with Potassium's decompiler.

local u1 = {
    Version = 2,
    HintPrefix = "Ftue2_",
    Hints = { "JoinBand", "Vote", "Weekly", "Cheer", "Dance" },
    Coach = { "PickChair", "Vote", "Lanes", "HudReveal" },
    ExprPrefix = "Expr_",
    Expr = { "Fall", "Doit", "Bend", "Gliss" },
    ExprSwipe = "Swipe",
    Retired = { "Jukebox", "Practice", "Quiz", "Leave", "Expr_Vibrato" },
    Events = { "WelcomeShown", "SkipX", "ChosePlayNow", "ChoseJoin", "ChoseWatch", "ChoseExplore", "ChairFallback", "WarmupStart", "WarmupFailed", "WarmupAgain", "DidJoin", "DidLanes", "Demo", "PickChair", "Vote", "Lanes", "HudReveal", "FirstNotes", "NextGoalShown" },
    Renamed = {
        Reactions = "Cheer"
    }
};

function u1.CoachId(p2: string) -- Line: 58
    -- upvalues: u1 (copy)
    return u1.HintPrefix .. p2;
end;

local v3 = {};

local function setOf(...) -- Line: 48
    local v4 = {};

    for _, v in { ... } do
        for _, v2 in v do
            v4[v2] = true;
        end;
    end;

    return v4;
end;

for _, v in u1.Coach do
    table.insert(v3, u1.CoachId(v));
end;

u1.CoachIds = v3;

function u1.ExprTipId(p5: string) -- Line: 68
    -- upvalues: u1 (copy)
    return u1.ExprPrefix .. p5;
end;

local v6 = {};

for _, v in u1.Expr do
    table.insert(v6, u1.ExprTipId(v));
end;

u1.ExprTipIds = v6;
u1.HintIds = setOf(u1.Hints, v3, v6, { u1.ExprTipId(u1.ExprSwipe) }, u1.Retired);
u1.EventIds = setOf(u1.Events);

function u1.MapSaved(p7: string) -- Line: 82
    -- upvalues: u1 (copy)
    for i = 1, 8 do
        if u1.HintIds[p7] then
            return p7;
        end;

        p7 = u1.Renamed[p7];

        if not p7 then
            return nil;
        end;

        local _ = i;
    end;

    return nil;
end;

return u1;