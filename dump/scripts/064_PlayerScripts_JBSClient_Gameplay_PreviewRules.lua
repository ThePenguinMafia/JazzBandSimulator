-- Decompiled with Potassium's decompiler.

local u1 = {
    UNKNOWN = "That song can\'t be previewed.",
    PLAYING = "Previews wait until your song is over.",
    MOMENT = "Previews wait until your stage moment is over.",
    PRACTICE = "Finish practicing first.",
    TIMING = "Finish the timing test first.",
    LOADING = "That song is still loading.",
    CODE = {
        Unknown = "Unknown",
        Refused = "Refused",
        Loading = "Loading"
    }
};

function u1.Refusal(p2: table) -- Line: 35
    -- upvalues: u1 (copy)
    if p2.Known ~= true then
        return u1.UNKNOWN, u1.CODE.Unknown;
    end;

    if p2.Playing == true then
        return u1.PLAYING, u1.CODE.Refused;
    end;

    if p2.MyMoment == true then
        return u1.MOMENT, u1.CODE.Refused;
    end;

    if p2.Practicing == true then
        return u1.PRACTICE, u1.CODE.Refused;
    end;

    if p2.TimingTest == true then
        return u1.TIMING, u1.CODE.Refused;
    end;

    if p2.Loaded == true then
        return nil, nil;
    end;

    return u1.LOADING, u1.CODE.Loading;
end;

function u1.HushUntil(p3: number, p4: number, p5: number?) -- Line: 54
    return math.min(p4 + 1, p3 + (p5 or 20));
end;

function u1.StopKind(p6: number, p7: number?) -- Line: 61
    return type(p7) == "number" and p7 <= p6 and "Halt" or "Stop";
end;

function u1.Stale(p8: number?, p9: boolean?) -- Line: 71
    local v10;

    if p8 == nil then
        v10 = false;
    else
        v10 = p9 ~= true;
    end;

    return v10;
end;

return u1;