-- Decompiled with Potassium's decompiler.

local u9 = {
    MinSongs = 2,
    MinSongsFor = {
        Community = 4
    },
    Kinds = {
        Favorite = true,
        Bundle = true,
        Community = true
    },
    RobloxPrompt = {
        Favorite = true,
        Community = true
    },
    Order = { "Favorite", "Community", "Bundle" },
    Results = {
        Shown = true,
        Already = true
    },
    CalmPhases = {
        Results = true,
        Idle = true
    },
    ResultsLeft = 2,
    CalmSeconds = 3,
    ResultsCalmSeconds = 1,
    GapSeconds = 10,
    BundleWaitSeconds = 300,
    PromptMaxSeconds = 60,
    OnboardingDone = 5,

    Empty = function() -- Line: 44, Name: Empty
        return {
            Favorite = 0,
            Bundle = 0,
            Community = 0
        };
    end,

    Songs = function(p1) -- Line: 49, Name: Songs
        local v2;

        if type(p1) == "table" then
            v2 = p1.Stats;
        else
            v2 = false;
        end;

        local v3 = type(v2) == "table" and tonumber(v2.Songs) or 0;

        return v3 ~= v3 and 0 or v3;
    end,

    Shown = function(p4, p5) -- Line: 56, Name: Shown
        local v6;

        if type(p4) == "table" then
            v6 = p4.Popups;
        else
            v6 = false;
        end;

        local v7;

        if type(v6) == "table" then
            v7 = v6[p5];
        else
            v7 = false;
        end;

        local v8;

        if v7 == true then
            v8 = true;
        elseif type(v7) == "number" then
            v8 = v7 > 0;
        else
            v8 = false;
        end;

        return v8;
    end
};

function u9.Onboarding(p10) -- Line: 63
    -- upvalues: u9 (copy)
    local v11;

    if type(p10) == "table" then
        v11 = p10.Ftue;
    else
        v11 = false;
    end;

    local v12;

    if type(v11) == "table" then
        v12 = v11.Funnel;
    else
        v12 = false;
    end;

    local v13;

    if type(v12) == "number" and v12 >= 0 then
        v13 = v12 < u9.OnboardingDone;
    else
        v13 = false;
    end;

    return v13;
end;

local function common(p14, p15) -- Line: 69
    -- upvalues: u9 (copy)
    if type(p14) ~= "table" then
        return false, "NoData";
    end;

    if u9.Shown(p14, p15) then
        return false, "Shown";
    end;

    if u9.Songs(p14) < (u9.MinSongsFor[p15] or u9.MinSongs) then
        return false, "Songs";
    end;

    if u9.Onboarding(p14) then
        return false, "Onboarding";
    end;

    return true;
end;

function u9.FavoriteDue(p16) -- Line: 86
    -- upvalues: common (copy)
    return common(p16, "Favorite");
end;

function u9.CommunityDue(p17) -- Line: 91
    -- upvalues: common (copy)
    return common(p17, "Community");
end;

function u9.BundleDue(p18, p19) -- Line: 97
    -- upvalues: common (copy)
    local v20, v21 = common(p18, "Bundle");

    if not v20 then
        return false, v21;
    end;

    if p19 == nil then
        return true;
    end;

    return false, "Refused";
end;

function u9.Mark(p22, p23, p24) -- Line: 109
    -- upvalues: u9 (copy)
    if type(p22) ~= "table" or not u9.Kinds[p23] then
        return false;
    end;

    if type(p22.Popups) ~= "table" then
        p22.Popups = u9.Empty();
    end;

    if u9.Shown(p22, p23) then
        return false;
    end;

    local v25 = tonumber(p24) or 1;
    local Popups = p22.Popups;
    local math_floor_ret = math.floor(v25 ~= v25 and 1 or v25);
    Popups[p23] = math.max(1, math_floor_ret);

    return true;
end;

function u9.Calm(p26, p27) -- Line: 133
    -- upvalues: u9 (copy)
    if type(p27) ~= "table" or not u9.Kinds[p26] then
        return false, "Bad";
    end;

    if p27.Playing then
        return false, "Playing";
    end;

    if p27.Encore or (p27.Phase == "EncoreIntro" or p27.Phase == "EncoreOutro") then
        return false, "Encore";
    end;

    local v28 = tonumber(p27.Windows) or 0;
    local v29;

    if u9.RobloxPrompt[p26] == true and (p27.Phase == "Results" and v28 == 1) then
        v29 = p27.ResultsWindow == true;
    else
        v29 = false;
    end;

    if v28 > 0 and not v29 then
        return false, "Window";
    end;

    if p27.Reveal then
        return false, "Reveal";
    end;

    if p27.Popup then
        return false, "Popup";
    end;

    if p27.Hint and not u9.RobloxPrompt[p26] then
        return false, "Popup";
    end;

    if p27.Card and not u9.RobloxPrompt[p26] then
        return false, "Popup";
    end;

    if p27.Coach and not u9.RobloxPrompt[p26] then
        return false, "Onboarding";
    end;

    if p27.Solo then
        return false, "Solo";
    end;

    if p26 == "Bundle" then
        if p27.InBand then
            return false, "InBand";
        end;

        return true;
    end;

    if not u9.CalmPhases[p27.Phase] then
        return false, "Phase";
    end;

    if p27.Phase == "Results" and (tonumber(p27.Left) or 0) < u9.ResultsLeft then
        return false, "Late";
    end;

    return true;
end;

function u9.SettleSeconds(p30, p31) -- Line: 193
    -- upvalues: u9 (copy)
    if u9.RobloxPrompt[p30] and (type(p31) == "table" and p31.Phase == "Results") then
        return u9.ResultsCalmSeconds;
    end;

    return u9.CalmSeconds;
end;

function u9.Settled(p32, p33, p34, p35) -- Line: 202
    -- upvalues: u9 (copy)
    local v36 = tonumber(p35) or u9.CalmSeconds;

    if type(p32) == "number" and (type(p33) == "number" and p33 - p32 >= v36) then
        return type(p34) ~= "number" and true or p33 - p34 >= u9.GapSeconds;
    end;

    return false;
end;

function u9.Lapsed(p37, p38, p39, p40, p41) -- Line: 213
    -- upvalues: u9 (copy)
    if p37 == "Bundle" then
        return p40 == true and p41 == true and true or (tonumber(p39) or 0) - (tonumber(p38) or 0) > u9.BundleWaitSeconds;
    end;

    return false;
end;

function u9.Next(p42, p43) -- Line: 224
    -- upvalues: u9 (copy)
    local v44 = nil;

    for _, v in u9.Order do
        if p42[v] then
            local v45, v46 = p43(v);

            if v45 then
                return v;
            end;

            v44 = v44 or v46;
        end;
    end;

    return nil, v44;
end;

return u9;