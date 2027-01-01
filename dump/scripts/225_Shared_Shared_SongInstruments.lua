-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local Songs = require(script_Parent.Songs);
local Chairs = require(script_Parent.Chairs);
local Instruments = require(script_Parent.Instruments);
local Arranger = require(script_Parent.Arranger);
local u1 = {};
local u2 = {};
local u3 = { "AltoSax", "TenorSax", "BariSax", "Clarinet", "Flute", "Trumpet", "Trombone", "BassTrombone", "Piano", "EPiano", "Organ", "Accordion", "Vibraphone", "JazzGuitar", "UprightBass", "ElectricBass", "Drums", "Brushes", "Congas", "Bongos", "Claves", "Cowbell", "Maracas", "Cabasa", "Triangle", "Woodblock" };

for _, v in Chairs.List do
    u1[v.Default] = true;

    for _, v2 in v.Variants or {} do
        u1[v2] = true;
    end;
end;

local function plays(p4: any, p5: string) -- Line: 39
    local EncoreFor = p4.EncoreFor;

    if EncoreFor and (EncoreFor.Band and (p5 ~= EncoreFor.Chair and (p5 ~= EncoreFor.Partner and not table.find(EncoreFor.Band, p5)))) then
        return false;
    end;

    if p4.Source ~= "Midi" then
        return true;
    end;

    local v6 = p4.Data and p4.Data.Parts and p4.Data.Parts[p5];

    if type(v6) == "table" then
        for _, v in v6 do
            if v ~= "" then
                return true;
            end;
        end;
    end;

    return false;
end;

function u2.Of(p7) -- Line: 59
    -- upvalues: Arranger (copy), Chairs (copy), plays (copy)
    local v8 = Arranger.ResolveVariants(p7);
    local v9 = {};

    for _, v in Chairs.List do
        if plays(p7, v.Id) then
            v9[v.Id] = v8[v.Id] or v.Default;
        end;
    end;

    return v9;
end;

function u2.From(p10: table) -- Line: 71
    -- upvalues: u3 (copy), u2 (copy), Chairs (copy), Instruments (copy), u1 (copy)
    local u11 = {};

    for i, v in u3 do
        u11[v] = i;
    end;

    local v12 = {};
    local v13 = {};

    for _, v in p10 do
        local v14 = u2.Of(v);

        for _, v2 in Chairs.List do
            local v15 = v14[v2.Id];

            if v15 and (not v12[v15] and (Instruments.All[v15] and u1[v15])) then
                v12[v15] = true;
                table.insert(v13, v15);
                u11[v15] = u11[v15] or #u3 + v2.Index * 100 + (table.find(v2.Variants or {}, v15) or 0);
            end;
        end;
    end;

    table.sort(v13, function(p16, p17) -- Line: 89
        -- upvalues: u11 (copy)
        if u11[p16] == u11[p17] then
            return p16 < p17;
        end;

        return u11[p16] < u11[p17];
    end);

    return v13;
end;

function u2.Book(p18: boolean?) -- Line: 99
    -- upvalues: Songs (copy)
    local v19 = Songs.PublicList(p18);

    for _, v in Songs.All do
        if Songs.EncorePublic(v.Id, p18) or Songs.DuetPublic(v.Id, p18) then
            table.insert(v19, v);
        end;
    end;

    return v19;
end;

local u20 = nil;

function u2.List() -- Line: 112
    -- upvalues: u20 (ref), u2 (copy)
    local v21 = u20 or u2.From(u2.Book());
    u20 = v21;

    return table.clone(v21);
end;

return u2;