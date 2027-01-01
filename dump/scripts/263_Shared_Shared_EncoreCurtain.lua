-- Decompiled with Potassium's decompiler.

local u1 = {
    In = 0.45,
    Out = 0.45,
    Safety = 8,
    BannerFade = 0.4
};

function u1.Back(p2: number, p3: number?) -- Line: 12
    -- upvalues: u1 (copy)
    local v4 = p2 + u1.Safety;

    if p3 == nil or p2 >= p3 then
        return v4;
    end;

    return math.min(p3, v4);
end;

function u1.Black(p5: number, p6: number?, p7: number?) -- Line: 18
    -- upvalues: u1 (copy)
    if p6 == nil or p5 <= p6 then
        return 0;
    end;

    local math_clamp_ret = math.clamp((p5 - p6) / u1.In, 0, 1);
    local v8 = (p5 - u1.Back(p6, p7)) / u1.Out;

    return math_clamp_ret * (1 - math.clamp(v8, 0, 1));
end;

function u1.Closed(p9: number, p10: number?) -- Line: 28
    -- upvalues: u1 (copy)
    local v11;

    if p10 == nil then
        v11 = false;
    else
        v11 = p10 + u1.In <= p9;
    end;

    return v11;
end;

function u1.Done(p12: number, p13: number, p14: number?) -- Line: 33
    -- upvalues: u1 (copy)
    return u1.Back(p13, p14) + u1.Out <= p12;
end;

function u1.Banner(p15: number, p16: number, p17: number?) -- Line: 38
    -- upvalues: u1 (copy)
    local math_clamp_ret = math.clamp((p15 - p16) / u1.BannerFade, 0, 1);
    local v18 = p17 == nil and 0 or math.clamp((p15 - (p17 - u1.BannerFade)) / u1.BannerFade, 0, 1);

    return math.min(math_clamp_ret, 1 - v18);
end;

function u1.Lines(p19, p20, p21) -- Line: 47
    local v22;

    if type(p19) == "string" then
        v22 = p19 ~= "";
    else
        v22 = false;
    end;

    local v23 = (not v22 and "A" or p19 .. "\'s") .. " " .. (not (v22 and (type(p21) == "string" and p21 ~= "")) and "" or p21 .. " ") .. "Featured Encore is up next!";

    if type(p20) == "string" then
        return v23, p20;
    end;

    return v23, "";
end;

function u1.DuetLines(p24, p25, p26) -- Line: 56
    if type(p24) ~= "string" or p24 == "" then
        p24 = nil;
    end;

    if type(p25) ~= "string" or p25 == "" then
        p25 = nil;
    end;

    local v27;

    if p24 and p25 then
        v27 = p24 .. " & " .. p25 .. "\'s";
    elseif p24 then
        v27 = p24 .. "\'s";
    else
        v27 = not p25 and "A" or p25 .. "\'s";
    end;

    local v28 = v27 .. " Duet is up next!";

    if type(p26) == "string" then
        return v28, p26;
    end;

    return v28, "";
end;

return u1;