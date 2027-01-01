-- Decompiled with Potassium's decompiler.

local u2 = {
    Order = { "Seat", "Chair", "Loading" },
    Kinds = {
        Seat = true,
        Chair = true,
        Loading = true
    },
    VotePhases = {
        Idle = true,
        Voting = true
    },
    KnowSeconds = 10,
    CapSeconds = 45,
    GapSeconds = 1,
    BusyCards = 1,
    MaxWaitSeconds = 6,
    MinCardSeconds = 2,

    new = function(p1) -- Line: 31, Name: new
        return {
            Mode = "Wait",
            HoldSince = nil,
            Held = false,
            Why = nil,
            EndedAt = nil,
            LastAt = nil,
            Born = tonumber(p1) or 0
        };
    end
};

local function set(p3, p4, p5) -- Line: 35
    p3.Mode = p4;

    if p4 == "Wait" or p4 == "Hold" then
        p3.EndedAt = nil;

        return p4;
    end;

    p3.EndedAt = p3.EndedAt or p5;

    return p4;
end;

local function finish(p6, p7, p8) -- Line: 45
    p6.Why = p7;
    p6.Mode = "Done";
    p6.EndedAt = p6.EndedAt or p8;

    return "Done";
end;

function u2.Step(p9, p10, p11) -- Line: 52
    -- upvalues: u2 (copy)
    local v12 = tonumber(p11) or 0;

    if p9.Mode == "Done" then
        return "Done";
    end;

    local v13 = type(p10) ~= "table" and {} or p10;

    if not v13.Known then
        if v12 - p9.Born < u2.KnowSeconds then
            p9.Mode = "Wait";
            p9.EndedAt = nil;

            return "Wait";
        end;

        p9.Why = "NoState";
        p9.Mode = "Done";
        p9.EndedAt = p9.EndedAt or v12;

        return "Done";
    end;

    if not u2.VotePhases[v13.Phase] then
        if not p9.Held then
            p9.Mode = "Free";
            p9.EndedAt = p9.EndedAt or v12;

            return "Free";
        end;

        p9.Why = "VoteOver";
        p9.Mode = "Done";
        p9.EndedAt = p9.EndedAt or v12;

        return "Done";
    end;

    if v13.Voted then
        p9.Why = "Voted";
        p9.Mode = "Done";
        p9.EndedAt = p9.EndedAt or v12;

        return "Done";
    end;

    p9.HoldSince = p9.HoldSince or v12;
    p9.Held = true;

    if v12 - p9.HoldSince < u2.CapSeconds then
        p9.Mode = "Hold";
        p9.EndedAt = nil;

        return "Hold";
    end;

    p9.Why = "Cap";
    p9.Mode = "Done";
    p9.EndedAt = p9.EndedAt or v12;

    return "Done";
end;

function u2.Holding(p14) -- Line: 82
    local v15;

    if type(p14) == "table" then
        v15 = p14.Mode == "Wait" and true or p14.Mode == "Hold";
    else
        v15 = false;
    end;

    return v15;
end;

function u2.CanRelease(p16, p17, p18) -- Line: 90
    -- upvalues: u2 (copy)
    if type(p16) ~= "table" or u2.Holding(p16) then
        return false;
    end;

    if not p16.Held then
        return true;
    end;

    local v19 = tonumber(p17) or 0;

    if v19 == v19 and v19 >= u2.GapSeconds then
        return (tonumber(p18) or 0) <= u2.BusyCards and true or u2.MaxWaitSeconds <= v19;
    end;

    return false;
end;

function u2.Next(p20) -- Line: 105
    -- upvalues: u2 (copy)
    if type(p20) ~= "table" then
        return nil;
    end;

    for _, v in u2.Order do
        if p20[v] ~= nil then
            return v;
        end;
    end;

    return nil;
end;

function u2.Pick(p21, p22, p23, p24) -- Line: 119
    -- upvalues: u2 (copy)
    if type(p21) ~= "table" or u2.Holding(p21) then
        return nil;
    end;

    local v25 = u2.Next(p22);

    if not v25 then
        return nil;
    end;

    local v26 = tonumber(p23) or 0;
    local v27 = tonumber(p21.LastAt) or (-1 / 0);
    local v28 = tonumber(p21.EndedAt) or v26;
    local math_max_ret = math.max(v27, v28);

    if u2.CanRelease(p21, v26 - math_max_ret, p24) then
        return v25;
    end;

    return nil;
end;

function u2.Shown(p29, p30) -- Line: 133
    p29.LastAt = tonumber(p30) or 0;
end;

function u2.InBand(p31) -- Line: 138
    return (p31 == "Active" or p31 == "Returning") and true or p31 == "Queued";
end;

function u2.Keep(p32, p33) -- Line: 145
    -- upvalues: u2 (copy)
    local v34 = type(p33) ~= "table" and {} or p33;

    if p32 == "Seat" or p32 == "Chair" then
        return v34.InBand == true;
    end;

    if p32 ~= "Loading" then
        return false;
    end;

    local v35 = tonumber(v34.Left) or 0;
    local v36;

    if v34.Loading == true and v35 == v35 then
        v36 = u2.MinCardSeconds <= v35;
    else
        v36 = false;
    end;

    return v36;
end;

function u2.SeatText(p37, p38, p39, p40, p41) -- Line: 159
    local v42;

    if p40 then
        v42 = "Get ready to join in.";
    elseif p38 == "Voting" then
        v42 = p39 and "You play the next song." or "Vote for the next song.";
    elseif p38 == "Idle" then
        v42 = p41 and "You play the next song." or "Vote for the next song.";
    elseif p38 == "Reveal" or p38 == "Prepare" then
        v42 = "The song is about to start.";
    else
        if p41 and p38 == "Performing" then
            return nil;
        end;

        v42 = "You play the next song.";
    end;

    return string.format("You\'re on %s! %s", (type(p37) ~= "string" or p37 == "") and "stage" or p37, v42);
end;

return u2;