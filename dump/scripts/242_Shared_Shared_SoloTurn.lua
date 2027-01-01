-- Decompiled with Potassium's decompiler.

local Arranger = require(script.Parent.Arranger);
local Config = require(script.Parent.Config);
local SoloCast = require(script.Parent.SoloCast);
local Timing = require(script.Parent.Timing);
local u1 = {};

local function find(p2, p3, p4, u5, p6) -- Line: 29
    -- upvalues: Arranger (copy), SoloCast (copy)
    if type(p2) ~= "table" or (type(p2.Sections) ~= "table" or (type(p3) ~= "table" or (type(p4) ~= "number" or p4 ~= p4))) then
        return nil;
    end;

    local v7 = Arranger.SectionAt(p2, p4);
    local v8;

    if v7 then
        v8 = v7.Slot;
    else
        v8 = v7;
    end;

    local u9;

    if v8 then
        u9 = p3[v8];
    else
        u9 = v8;
    end;

    if SoloCast.IsSealed(u9) or (type(u9.Chair) ~= "string" or not (p6 or (u9.UserId or u9.PartnerUserId))) then
        return nil;
    end;

    local v10, v11, v12 = pcall(Arranger.Featured, p2, p3, p4);

    if not v10 then
        v11 = nil;
        v12 = nil;
    end;

    local v13 = v11 or u9.Chair;
    local v14 = nil;

    if type(v12) == "table" and (type(v12.Order) == "table" and #v12.Order == 2) then
        local v15 = v12.Order[1];
        local v16 = v12.Order[2];
        v14 = v12.Roles[v15] == "Solo" and v12.Roles[v16] == "Solo" and { v15, v16 } or v14;
    end;

    local function here(p17, p18) -- Line: 52
        -- upvalues: u9 (copy), u5 (copy)
        return (u9.StandIn == true or u5 == nil) and true or u5(p17, p18) == true;
    end;

    local v19 = {};

    if u9.UserId and (u9.StandIn == true or u5 == nil or u5(u9.Chair, u9.UserId) == true) then
        v19[u9.Chair] = u9.UserId;
    end;

    if u9.Partner and u9.PartnerUserId and (u9.StandIn == true or u5 == nil or u5(u9.Partner, u9.PartnerUserId) == true) then
        v19[u9.Partner] = u9.PartnerUserId;
    end;

    if next(v19) == nil and not p6 then
        return nil;
    end;

    local v20 = p2.Slots and p2.Slots[v8];
    local v21 = { u9.Chair };

    if type(u9.Partner) == "string" then
        table.insert(v21, u9.Partner);
    elseif v20 and (v20.Kind == "Trade" and u9.Chair ~= "DRUMS") then
        table.insert(v21, "DRUMS");
    end;

    local v22 = {
        Slot = v8,
        Chair = v13,
        Pair = v14,
        Players = v19,
        Assignment = u9,
        Sides = v21
    };
    local v23;

    if v20 then
        v23 = v20.StartBeat;
    else
        v23 = v7.StartBeat;
    end;

    v22.StartBeat = v23;
    local v24;

    if v20 then
        v24 = v20.EndBeat;
    else
        v24 = v7.EndBeat;
    end;

    v22.EndBeat = v24;

    return v22;
end;

function u1.At(p25, p26, p27, p28) -- Line: 79
    -- upvalues: find (copy)
    return find(p25, p26, p27, p28, false);
end;

function u1.Any(p29, p30, p31, p32) -- Line: 88
    -- upvalues: find (copy)
    return find(p29, p30, p31, p32, true);
end;

function u1.Target(p33) -- Line: 94
    if type(p33) ~= "table" or type(p33.Players) ~= "table" then
        return nil;
    end;

    if p33.Players[p33.Chair] then
        return p33.Chair;
    end;

    local Assignment = p33.Assignment;

    if type(Assignment) == "table" then
        if Assignment.Chair and p33.Players[Assignment.Chair] then
            return Assignment.Chair;
        end;

        if Assignment.Partner and p33.Players[Assignment.Partner] then
            return Assignment.Partner;
        end;
    end;

    return p33.Chair;
end;

function u1.ReportsOpenUntil(p34, p35, p36, p37, p38, p39) -- Line: 119
    -- upvalues: SoloCast (copy)
    if SoloCast.IsSealed(p34) or type(p37) ~= "function" then
        return nil;
    end;

    local v40 = nil;

    for _, v in {
        { p34.Chair, p34.UserId, p34.Mode },
        { p34.Partner, p34.PartnerUserId, p34.PartnerMode or p34.Mode }
    } do
        local v41 = v[1];
        local v42 = v[2];
        local v43 = v[3];

        if v41 then
            if v42 then
                if v43 == "Improv" then
                    v42 = false;
                else
                    v42 = p37(v41, v42);
                end;
            end;
        else
            v42 = v41;
        end;

        local v44;

        if type(v42) == "table" and type(v42.Chart) == "table" then
            v44 = v42.Chart.Notes;
        else
            v44 = false;
        end;

        if type(v44) == "table" and type(v42.Marks) == "table" then
            local v45 = tonumber(v42.StartTime) or (tonumber(p39) or 0);

            for i, v2 in v44 do
                local v46 = v45 + (tonumber(v2.T) or 0);

                if p35 <= v46 and (v46 < p36 and v42.Marks[i] == nil) then
                    local v47 = v46 + (tonumber(v2.Hold) or 0) + (tonumber(p38) or 0);

                    if not v40 or v40 < v47 then
                        v40 = v47;
                    end;
                end;
            end;
        end;
    end;

    return v40;
end;

local u48 = { 0, 0.05, 0.1, 0.2 };
u1.TimingCost = u48;
u1.WrongCost = 0.5;

function u1.Points(p49) -- Line: 152
    -- upvalues: u48 (copy)
    if type(p49) ~= "table" then
        return 0;
    end;

    local v50 = tonumber(p49.Hit) or 0;

    for i, v in type(p49.By) ~= "table" and {} or p49.By do
        v50 = v50 - (u48[i] or 0) * (tonumber(v) or 0);
    end;

    local v51 = v50 - 0.5 * (tonumber(p49.Wrong) or 0);

    return math.max(0, v51);
end;

local u52 = { {
        Min = 100,
        Word = "Flawless"
    }, {
        Min = 97,
        Word = "Superb"
    }, {
        Min = 80,
        Word = "Great"
    }, {
        Min = 60,
        Word = "Good"
    }, {
        Min = 30,
        Word = "Okay"
    }, {
        Min = (-1 / 0),
        Word = "Keep practicing"
    } };
u1.Ratings = u52;

function u1.Rating(p53) -- Line: 175
    -- upvalues: u52 (copy)
    local v54 = tonumber(p53) or 0;
    local v55 = v54 ~= v54 and 0 or v54;

    for _, v in u52 do
        if v.Min <= v55 then
            return v.Word;
        end;
    end;

    return u52[#u52].Word;
end;

local u56 = { {
        Min = 97,
        Word = "Perfect"
    }, {
        Min = 80,
        Word = "Great"
    }, {
        Min = 60,
        Word = "Ok"
    }, {
        Min = (-1 / 0),
        Word = "Rough"
    } };
u1.Words = u56;

function u1.Word(p57) -- Line: 198
    -- upvalues: u56 (copy)
    local v58 = tonumber(p57) or 0;
    local v59 = v58 ~= v58 and 0 or v58;

    for _, v in u56 do
        if v.Min <= v59 then
            return v.Word;
        end;
    end;

    return u56[#u56].Word;
end;

function u1.ShownPercent(p60) -- Line: 214
    -- upvalues: u1 (copy)
    local v61 = tonumber(p60) or 0;
    local v62 = v61 ~= v61 and 0 or v61;

    if u1.Word(v62) == "Perfect" then
        return 100;
    end;

    local math_floor_ret = math.floor(v62);

    return math.clamp(math_floor_ret, 0, 100);
end;

local u63 = {
    Perfect = "Perfect!",
    Great = "Great!",
    Ok = "Ok.",
    Rough = "Rough..."
};

function u1.WordText(p64) -- Line: 228
    -- upvalues: u63 (copy)
    return u63[p64] or tostring(p64 or "");
end;

local u65 = {
    TradeFours = true,
    TradeTwos = true,
    Battle = true
};

function u1.Form(p66) -- Line: 235
    -- upvalues: u65 (copy), Arranger (copy)
    if type(p66) ~= "table" or type(p66.Partner) ~= "string" then
        return "Solo";
    end;

    local Format = p66.Format;

    return (Format == nil or (u65[Format] or not Arranger.DuetFormatById[Format])) and "Trade" or "Duet";
end;

function u1.DifficultyId(p67) -- Line: 248
    -- upvalues: Config (copy), Timing (copy)
    if type(p67) ~= "number" then
        return Timing.CurrentDifficultyId(p67);
    end;

    local v68;

    if p67 == math.floor(p67) then
        v68 = Config.Difficulties[p67];
    else
        v68 = nil;
    end;

    if v68 then
        return v68.Id;
    end;

    return nil;
end;

u1.Improvised = {
    Id = "Improvised",
    Name = "Improvised",
    Color = Color3.fromRGB(46, 204, 128)
};

function u1.DifficultyOf(p69) -- Line: 264
    -- upvalues: u1 (copy), Timing (copy)
    if type(p69) ~= "table" or p69.Npc then
        return nil;
    end;

    if p69.Mode == "Improv" then
        return u1.Improvised.Name;
    end;

    local v70 = u1.DifficultyId(p69.Difficulty);
    local v71 = not v70 and "" or Timing.DifficultyName(v70);

    if v71 == "" then
        return nil;
    end;

    return v71;
end;

function u1.DifficultyIdOf(p72) -- Line: 277
    -- upvalues: u1 (copy)
    if u1.DifficultyOf(p72) == nil then
        return nil;
    end;

    if p72.Mode == "Improv" then
        return u1.Improvised.Id;
    end;

    return u1.DifficultyId(p72.Difficulty);
end;

function u1.Title(p73, p74, p75) -- Line: 289
    -- upvalues: u1 (copy)
    local v76;

    if type(p73) == "table" then
        v76 = p73.Name;
    else
        v76 = false;
    end;

    if type(v76) ~= "string" or v76 == "" then
        return p74 == "Encore" and "Featured Encore" or "Solo";
    end;

    local v77;

    if p75 then
        v77 = nil;
    else
        v77 = u1.DifficultyOf(p73);
    end;

    local v78 = not v77 and "" or v77 .. " ";

    if p74 == "Encore" then
        return v76 .. "\'s " .. v78 .. "Featured Encore";
    end;

    return v76 .. (p73.Npc and " Solo" or "\'s " .. v78 .. "Solo");
end;

function u1.WordLines(p79) -- Line: 307
    -- upvalues: u1 (copy)
    local v80;

    if type(p79) == "table" then
        v80 = p79.Results;
    else
        v80 = false;
    end;

    if type(v80) ~= "table" then
        return nil;
    end;

    local v81 = 0;
    local v82 = 0;
    local v83 = 0;
    local v84 = nil;

    for _, v in v80 do
        if type(v) == "table" then
            local v85 = tonumber(v.Total) or 0;
            local math_max_ret = math.max(0, v85);
            v81 = v81 + math_max_ret;
            local v86;

            if v.Mode == "Improv" then
                v86 = math_max_ret;
            else
                local v87 = tonumber(v.Hit) or 0;
                v86 = math.clamp(v87, 0, math_max_ret);
            end;

            if v.Mode ~= "Improv" then
                local v88 = tonumber(v.Points) or v86;
                math_max_ret = math.clamp(v88, 0, v86);
            end;

            v82 = v82 + math_max_ret;
            v83 = v83 + 1;
            v84 = v;
        end;
    end;

    if v83 == 0 or v81 <= 0 then
        return nil;
    end;

    local v89 = u1.Percent(v82, v81);
    local v90;

    if v83 < 2 and type(v84.Name) == "string" then
        v90 = v84.Name ~= "";
    else
        v90 = false;
    end;

    local v91;

    if v90 then
        v91 = u1.DifficultyOf(v84);
    else
        v91 = nil;
    end;

    local v92 = {};
    local v93;

    if v83 < 2 then
        v93 = u1.Title(v84, p79.Form);
    else
        v93 = p79.Form == "Trade" and "Trade" or "Duet";
    end;

    v92[1], v92[2], v92[3] = v93, string.format("%d%%", u1.ShownPercent(v89)), u1.Word(v89);
    v92.Pct = v89;
    v92.Encore = p79.Form == "Encore" and true or nil;
    local v94;

    if v91 then
        v94 = v84.Name;
    else
        v94 = nil;
    end;

    v92.Name = v94;
    v92.Difficulty = v91;
    local v95;

    if v91 then
        v95 = u1.DifficultyIdOf(v84);
    else
        v95 = nil;
    end;

    v92.DifficultyId = v95;

    return v92;
end;

function u1.ProvisionalWord(p96, p97) -- Line: 345
    -- upvalues: u1 (copy)
    local v98 = 0;

    for _, v in type(p96) ~= "table" and {} or p96 do
        if type(v) == "table" and (v.Mode ~= "Improv" and (not v.Npc and (tonumber(v.Total) or 0) > 0)) then
            v98 = v98 + 1;
        end;
    end;

    if (tonumber(p97) or 0) > 0 and v98 == 0 then
        return "Great";
    end;

    local v99 = u1.WordLines({
        Results = p96
    });

    return not v99 and "Perfect" or v99[3];
end;

function u1.Percent(p100, p101) -- Line: 360
    local v102 = tonumber(p100) or 0;
    local v103 = tonumber(p101) or 0;

    if v103 <= 0 or (v102 ~= v102 or v103 ~= v103) then
        return 0;
    end;

    local math_floor_ret = math.floor(100 * v102 / v103 + 0.5);

    return math.clamp(math_floor_ret, 0, v102 < v103 - 1e-6 and 99 or 100);
end;

function u1.HouseRow(p104, p105, p106, p107) -- Line: 371
    -- upvalues: u1 (copy)
    local v108 = {};
    local v109 = 0;

    for _, v in p104.Events do
        if v.solo and (v.b >= p107.StartBeat - 0.001 and v.b < p107.EndBeat - 0.001) then
            local math_floor_ret = math.floor(v.b * 64 + 0.5);

            if not v108[math_floor_ret] then
                v108[math_floor_ret] = true;
                v109 = v109 + 1;
            end;
        end;
    end;

    return v109 ~= 0 and {
        Mode = "Written",
        Npc = true,
        Miss = 0,
        Pct = 100,
        Name = p105,
        Chair = p106,
        Hit = v109,
        Total = v109,
        Perfect = v109,
        Rating = u1.Rating(100)
    } or nil;
end;

function u1.CardText(p110, p111) -- Line: 391
    -- upvalues: u1 (copy)
    if type(p110) ~= "table" then
        return "";
    end;

    local v112 = tostring(p110.Name or "?");

    if p110.Mode == "Improv" then
        return string.format("%s · Perfect solo!", v112);
    end;

    local v113 = tonumber(p110.Pct) or 0;
    local v114 = u1.ShownPercent(v113);

    if p111 == "Encore" then
        return string.format("%d%% · %s", v114, u1.WordText(u1.Word(v113)));
    end;

    return string.format("%s · %d%% · %s", v112, v114, u1.WordText(u1.Word(v113)));
end;

return u1;