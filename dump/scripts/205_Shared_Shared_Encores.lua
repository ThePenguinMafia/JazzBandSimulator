-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local Songs = require(script_Parent.Songs);
local Chairs = require(script_Parent.Chairs);
local Instruments = require(script_Parent.Instruments);
local Progression = require(script_Parent.Progression);
local Arranger = require(script_Parent.Arranger);
local u13 = {
    From = function(p1: table) -- Line: 30, Name: From
        -- upvalues: Chairs (copy), Arranger (copy), Instruments (copy), Progression (copy)
        local u2 = {};
        local v3 = {};

        for i, v in p1 do
            local v4;

            if v.Status == "Encore" then
                v4 = v.EncoreFor;
            else
                v4 = false;
            end;

            local v5;

            if v4 then
                v5 = Chairs.ById[v4.Chair];
            else
                v5 = v4;
            end;

            if v4 and (v5 and u2[v.Id] == nil) then
                local v6 = Arranger.ResolveVariants(v)[v5.Id] or v5.Default;
                u2[v.Id] = i;
                local v7 = {
                    Instrument = v6,
                    Name = Instruments.Get(v6).Name,
                    Chair = v5.Id,
                    SongId = v.Id,
                    Title = v.Title,
                    Band = v4.Band
                };
                table.insert(v3, v7);
            end;
        end;

        local function family(p8: table) -- Line: 45
            -- upvalues: Progression (ref)
            return table.find(Progression.FamilyOrder, Progression.FamilyOf(p8.Instrument)) or (1 / 0);
        end;

        table.sort(v3, function(p9, p10) -- Line: 48
            -- upvalues: Progression (ref), u2 (copy)
            local v11 = table.find(Progression.FamilyOrder, Progression.FamilyOf(p9.Instrument)) or (1 / 0);
            local v12 = table.find(Progression.FamilyOrder, Progression.FamilyOf(p10.Instrument)) or (1 / 0);

            if v11 == v12 then
                return u2[p9.SongId] < u2[p10.SongId];
            end;

            return v11 < v12;
        end);

        return v3;
    end
};
local u14 = u13.From(Songs.All);
local u15 = {};
local u16 = {};

for _, v in u14 do
    u15[v.Instrument] = u15[v.Instrument] or {};
    table.insert(u15[v.Instrument], v);
    u16[v.SongId] = v;
end;

function u13.List() -- Line: 68
    -- upvalues: u14 (copy)
    return table.clone(u14);
end;

function u13.Playable(p17) -- Line: 73
    -- upvalues: u15 (copy), Songs (copy)
    local v18 = {};
    local v19;

    if type(p17) == "string" then
        v19 = u15[p17];
    else
        v19 = nil;
    end;

    for _, v in v19 or {} do
        if Songs.EncorePublic(v.SongId) then
            table.insert(v18, v);
        end;
    end;

    return v18;
end;

function u13.Offer() -- Line: 85
    -- upvalues: u14 (copy), Songs (copy)
    local v20 = {};

    for _, v in u14 do
        if Songs.EncorePublic(v.SongId) then
            table.insert(v20, v);
        end;
    end;

    return v20;
end;

function u13.Find(p21, p22) -- Line: 97
    -- upvalues: u13 (copy)
    for _, v in u13.Playable(p21) do
        if v.SongId == p22 then
            return v;
        end;
    end;

    return nil;
end;

function u13.Pick(p23: any, p24: userdata?, p25: string?) -- Line: 108
    -- upvalues: u13 (copy)
    local v26 = u13.Playable(p23);

    if #v26 > 1 and p25 ~= nil then
        for i, v in v26 do
            if v.SongId == p25 then
                table.remove(v26, i);
                break;
            end;
        end;
    end;

    if #v26 == 0 then
        return nil;
    end;

    return v26[(p24 or Random.new()):NextInteger(1, #v26)];
end;

function u13.Get(p27) -- Line: 125
    -- upvalues: u15 (copy)
    local v28;

    if type(p27) == "string" then
        v28 = u15[p27];
    else
        v28 = nil;
    end;

    return v28 and v28[1] or nil;
end;

function u13.BySong(p29) -- Line: 130
    -- upvalues: u16 (copy)
    if type(p29) == "string" then
        return u16[p29];
    end;

    return nil;
end;

function u13.DuetOffer() -- Line: 135
    -- upvalues: script_Parent (copy)
    return require(script_Parent.Duets).Offer();
end;

return u13;