-- Decompiled with Potassium's decompiler.

local Progression = require(script.Parent.Progression);
local u4 = {
    KindText = {
        Outfit = "Outfit",
        Finish = "Instrument finish",
        Stand = "Chair and stand",
        Title = "Name title",
        Personality = "Personality",
        Dance = "Dance"
    },
    ItemsPerCard = 2,

    RankIndex = function(p1) -- Line: 22, Name: rankIndex
        -- upvalues: Progression (copy)
        local v2 = tonumber(p1) or 0;
        local v3 = 1;

        for i, v in Progression.Ranks do
            if v.Min <= v2 then
                v3 = i;
            end;
        end;

        return v3;
    end
};

local function rankMet(p5, p6) -- Line: 33
    -- upvalues: Progression (copy)
    if not p5.Rank then
        return true;
    end;

    for i, v in Progression.Ranks do
        if v.Name == p5.Rank then
            local v7 = tonumber(p6) or 0;
            local v8 = 1;

            for i2, v2 in Progression.Ranks do
                if v2.Min <= v7 then
                    v8 = i2;
                end;
            end;

            return i <= v8;
        end;
    end;

    return false;
end;

function u4.GateMet(p9, p10) -- Line: 46
    -- upvalues: rankMet (copy), Progression (copy)
    local v11 = rankMet(p9, p10.Reputation) and Progression.MasteryGateMet(p9, p10.Mastery);

    return v11;
end;

local function level(p12, p13) -- Line: 50
    -- upvalues: Progression (copy)
    local v14;

    if type(p12) == "table" then
        v14 = p12.Families;
    else
        v14 = false;
    end;

    local v15 = type(v14) == "table" and tonumber(v14[p13]) or 0;

    return Progression.Level(v15);
end;

local function paidLevel(p16, p17) -- Line: 56
    -- upvalues: Progression (copy)
    local v18;

    if type(p16) == "table" then
        v18 = p16.FamilyPaid;
    else
        v18 = false;
    end;

    if type(v18) == "table" then
        local v19 = tonumber(v18[p17]) or 1;

        return math.clamp(v19, 1, Progression.MaxLevel);
    end;

    local v20;

    if type(p16) == "table" then
        v20 = p16.Families;
    else
        v20 = false;
    end;

    local v21 = type(v20) == "table" and tonumber(v20[p17]) or 0;

    return Progression.Level(v21);
end;

function u4.Diff(p22, p23, p24) -- Line: 64
    -- upvalues: Progression (copy), u4 (copy), rankMet (copy)
    local v25 = {};

    if type(p22) ~= "table" or type(p23) ~= "table" then
        return v25;
    end;

    local v26 = type(p22.Owned) == "table" and (p22.Owned or {}) or {};
    local v27 = {};
    local v28 = {};

    for _, v in Progression.Cosmetics do
        if (v.Rank or v.Mastery) and not (not u4.KindText[v.Kind] or (Progression.RetiredKinds[v.Kind] or (v26[v.Id] == true or v.Pass and (p24 == nil or p24(v.Pass) ~= true))) or (u4.GateMet(v, p22) or not u4.GateMet(v, p23))) then
            local v29;

            if rankMet(v, p22.Reputation) then
                v29 = v27;
            else
                v29 = v28;
            end;

            table.insert(v29, v);
        end;
    end;

    local v30 = tonumber(p22.Reputation) or 0;
    local v31 = 1;

    for i, v in Progression.Ranks do
        if v.Min <= v30 then
            v31 = i;
        end;
    end;

    local v32 = tonumber(p23.Reputation) or 0;
    local v33 = 1;

    for i, v in Progression.Ranks do
        if v.Min <= v32 then
            v33 = i;
        end;
    end;

    if v31 < v33 then
        table.insert(v25, {
            Kind = "Rank",
            Name = Progression.Ranks[v33].Name,
            Items = v28
        });
    end;

    local v34 = {};
    local v35 = {};
    local v36, v37 = Progression.TopFamily(p23.Mastery);

    if not table.find(Progression.FamilyOrder, v37) then
        v37 = Progression.FamilyOrder[1];
    end;

    for _, v in Progression.FamilyOrder do
        local Mastery = p22.Mastery;
        local v38;

        if type(Mastery) == "table" then
            v38 = Mastery.FamilyPaid;
        else
            v38 = false;
        end;

        local v39;

        if type(v38) == "table" then
            local v40 = tonumber(v38[v]) or 1;
            v39 = math.clamp(v40, 1, Progression.MaxLevel);
        else
            local v41;

            if type(Mastery) == "table" then
                v41 = Mastery.Families;
            else
                v41 = false;
            end;

            local v42 = type(v41) == "table" and (tonumber(v41[v]) or 0) or 0;
            v39 = Progression.Level(v42);
        end;

        local Mastery2 = p23.Mastery;
        local v43;

        if type(Mastery2) == "table" then
            v43 = Mastery2.FamilyPaid;
        else
            v43 = false;
        end;

        local v44;

        if type(v43) == "table" then
            local v45 = tonumber(v43[v]) or 1;
            v44 = math.clamp(v45, 1, Progression.MaxLevel);
        else
            local v46;

            if type(Mastery2) == "table" then
                v46 = Mastery2.Families;
            else
                v46 = false;
            end;

            local v47 = type(v46) == "table" and (tonumber(v46[v]) or 0) or 0;
            v44 = Progression.Level(v47);
        end;

        local v48, v49;

        if v39 < v44 then
            v48 = {
                Kind = "Mastery",
                Milestone = false,
                Family = v,
                Level = v44,
                From = v39,
                Cash = Progression.LevelUpCash(v39, v44),
                Items = {}
            };
            v49 = v;

            for _, v2 in Progression.MasteryMilestones do
                if v39 < v2 and v2 <= v44 then
                    v48.Milestone = true;
                end;
            end;
        else
            v49 = v;
            v48 = nil;
        end;

        if #v27 > 0 and v49 == v37 then
            if not v48 then
                v48 = {
                    Kind = "Mastery",
                    Cash = 0,
                    Milestone = false,
                    Family = v49,
                    Level = v36
                };
                local Mastery3 = p22.Mastery;
                local v50;

                if type(Mastery3) == "table" then
                    v50 = Mastery3.Families;
                else
                    v50 = false;
                end;

                local v51 = type(v50) == "table" and (tonumber(v50[v49]) or 0) or 0;
                v48.From = Progression.Level(v51);
                v48.Items = {};
            end;

            v48.Items = v27;
            v48.Milestone = true;
        end;

        if v48 then
            local v52;

            if v48.Milestone then
                v52 = v34;
            else
                v52 = v35;
            end;

            table.insert(v52, v48);
        end;
    end;

    table.move(v34, 1, #v34, #v25 + 1, v25);
    table.move(v35, 1, #v35, #v25 + 1, v25);

    return v25;
end;

function u4.Cards(p53: any, p54: number?) -- Line: 118
    -- upvalues: u4 (copy)
    local v55 = {};

    for _, v in p53.Items or {} do
        local v56 = v;
        local v57 = nil;

        for _, v2 in v55 do
            local v58 = #v2.Items < (p54 or u4.ItemsPerCard);
            local v59 = v2;

            for _, v3 in v2.Items do
                if v3.Kind == v56.Kind or (v3.Kind == "Dance" or v56.Kind == "Dance") then
                    v58 = false;
                end;
            end;

            if v58 then
                v57 = v59;
                break;
            end;
        end;

        if v57 then
            table.insert(v57.Items, v56);
        else
            table.insert(v55, {
                Cash = 0,
                Event = p53,
                Items = { v56 }
            });
        end;
    end;

    if #v55 == 0 then
        table.insert(v55, {
            Cash = 0,
            Event = p53,
            Items = {}
        });
    end;

    v55[1].Cash = tonumber(p53.Cash) or 0;

    return v55;
end;

function u4.Title(p60) -- Line: 148
    if p60.Kind == "Rank" then
        return "RANK UP", p60.Name;
    end;

    return string.format(p60.Milestone and "MASTERY %d" or "LEVEL %d", p60.Level), p60.Family;
end;

return u4;