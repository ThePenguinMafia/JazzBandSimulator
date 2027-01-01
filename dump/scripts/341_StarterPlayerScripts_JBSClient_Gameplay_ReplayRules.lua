-- Decompiled with Potassium's decompiler.

local u1 = {
    PLAYING = "You are playing in the band. Listen to your replay after the song.",
    ENCORE = "Your Featured Encore is on. Listen to your replay after it.",
    PRACTICE = "Finish practicing first.",
    TIMING = "Finish the timing test first."
};

function u1.Refusal(p2: table) -- Line: 35
    -- upvalues: u1 (copy)
    if p2.Playing == true then
        return u1.PLAYING;
    end;

    if p2.MyEncore == true then
        return u1.ENCORE;
    end;

    if p2.Practicing == true then
        return u1.PRACTICE;
    end;

    if p2.TimingTest == true then
        return u1.TIMING;
    end;

    return nil;
end;

function u1.KeepShowSilent(p3: boolean?, p4: boolean?, p5: boolean?) -- Line: 50
    return (p3 == true or p4 == true) and true or p5 == true;
end;

function u1.MayStopAll(p6: boolean?, p7: boolean?) -- Line: 56
    local v8;

    if p6 == true then
        v8 = false;
    else
        v8 = p7 ~= true;
    end;

    return v8;
end;

return u1;