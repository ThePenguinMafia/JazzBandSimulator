-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local Songs = require(script_Parent.Songs);
local Chairs = require(script_Parent.Chairs);
local Instruments = require(script_Parent.Instruments);
local Arranger = require(script_Parent.Arranger);
local v1 = {};

local function nameOf(p2: string) -- Line: 24
    -- upvalues: Instruments (copy)
    local success, result = pcall(Instruments.Get, p2);

    if success and (type(result) == "table" and type(result.Name) == "string") then
        return result.Name;
    end;

    return p2;
end;

function v1.From(p3: table) -- Line: 30
    -- upvalues: Chairs (copy), Arranger (copy), Instruments (copy)
    local v4 = {};
    local v5 = {};

    for _, v in p3 do
        local v6;

        if v.Status == "Duet" then
            v6 = v.EncoreFor;
        else
            v6 = false;
        end;

        local v7;

        if v6 then
            v7 = Chairs.ById[v6.Chair];
        else
            v7 = v6;
        end;

        local v8;

        if v6 then
            v8 = Chairs.ById[v6.Partner];
        else
            v8 = v6;
        end;

        if v6 and (v7 and (v8 and (v7.Id ~= v8.Id and not v4[v.Id]))) then
            v4[v.Id] = true;
            local v9 = Arranger.ResolveVariants(v);
            local v10 = v9[v7.Id] or v7.Default;
            local v11 = v9[v8.Id] or v8.Default;
            local success, result = pcall(Instruments.Get, v10);
            local v12;

            if success and (type(result) == "table" and type(result.Name) == "string") then
                v12 = result.Name;
            else
                v12 = v10;
            end;

            local success2, result2 = pcall(Instruments.Get, v11);
            local v13;

            if success2 and (type(result2) == "table" and type(result2.Name) == "string") then
                v13 = result2.Name;
            else
                v13 = v11;
            end;

            if v12 == v13 then
                v12 = v12 .. " 1";
                v13 = v13 .. " 2";
            end;

            table.insert(v5, {
                SongId = v.Id,
                Title = v.Title,
                Chairs = { v7.Id, v8.Id },
                Instruments = {
                    [v7.Id] = v10,
                    [v8.Id] = v11
                },
                Names = {
                    [v7.Id] = v12,
                    [v8.Id] = v13
                },
                Band = v6.Band
            });
        end;
    end;

    return v5;
end;

local u14 = v1.From(Songs.All);
local u15 = {};

for _, v in u14 do
    u15[v.SongId] = v;
end;

function v1.List() -- Line: 64
    -- upvalues: u14 (copy)
    return table.clone(u14);
end;

function v1.Offer() -- Line: 69
    -- upvalues: u14 (copy), Songs (copy)
    local v16 = {};

    for _, v in u14 do
        if Songs.DuetPublic(v.SongId) then
            table.insert(v16, v);
        end;
    end;

    return v16;
end;

function v1.Find(p17) -- Line: 81
    -- upvalues: u15 (copy), Songs (copy)
    local v18;

    if type(p17) == "string" then
        v18 = u15[p17];
    else
        v18 = nil;
    end;

    if v18 and Songs.DuetPublic(v18.SongId) then
        return v18;
    end;

    return nil;
end;

function v1.BySong(p19) -- Line: 90
    -- upvalues: u15 (copy)
    if type(p19) == "string" then
        return u15[p19];
    end;

    return nil;
end;

function v1.Parts(p20, p21) -- Line: 96
    if type(p20) ~= "table" or (type(p20.Chairs) ~= "table" or type(p21) ~= "string") then
        return nil, nil;
    end;

    local v22 = p20.Chairs[1];
    local v23 = p20.Chairs[2];

    if p21 == v22 then
        return v22, v23;
    end;

    if p21 == v23 then
        return v23, v22;
    end;

    return nil, nil;
end;

function v1.SideOf(p24, p25) -- Line: 110
    if type(p24) == "table" and type(p24.Chairs) == "table" then
        return p25 == p24.Chairs[1] and 1 or (p25 == p24.Chairs[2] and 2 or nil);
    end;

    return nil;
end;

return v1;