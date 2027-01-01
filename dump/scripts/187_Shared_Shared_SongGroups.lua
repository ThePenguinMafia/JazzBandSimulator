-- Decompiled with Potassium's decompiler.

local u1 = {
    BatchDays = 3,
    NewDays = 30
};
local u2 = { {
        Id = "Swing",
        Name = "Swing and Big Band",
        Text = "Swing",
        Feels = { "Swing", "Shuffle", "Bebop", "TwoBeat", "Waltz" }
    }, {
        Id = "Latin",
        Name = "Latin and Bossa",
        Text = "Latin",
        Feels = { "Latin" }
    }, {
        Id = "Funk",
        Name = "Funk, Soul and Fusion",
        Text = "Funk",
        Feels = { "Funk", "Fusion" }
    }, {
        Id = "Slow",
        Name = "Ballads and Smooth Jazz",
        Text = "Ballads",
        Feels = { "Ballad", "Smooth" }
    } };
u1.Styles = u2;
local u3 = {};

for _, v in u2 do
    local v4 = v;

    for _, v2 in v.Feels do
        u3[v2] = v4.Id;
    end;
end;

function u1.StyleOf(p5) -- Line: 44
    -- upvalues: u3 (copy), u2 (copy)
    return u3[p5.Feel] or u2[1].Id;
end;

local u6 = {};

for i, v in {
    a = { 128, 129, 130, 131, 132, 133, 160, 161, 162, 163, 164, 165 },
    c = { 135, 167 },
    e = { 136, 137, 138, 139, 168, 169, 170, 171 },
    i = { 140, 141, 142, 143, 172, 173, 174, 175 },
    n = { 145, 177 },
    o = { 146, 147, 148, 149, 150, 178, 179, 180, 181, 182 },
    u = { 153, 154, 155, 156, 185, 186, 187, 188 }
} do
    local v7 = i;

    for _, v2 in v do
        u6[string.char(195, v2)] = v7;
    end;
end;

function u1.Fold(p8) -- Line: 68
    -- upvalues: u6 (copy)
    local string_gsub_ret = string.gsub(tostring(p8 or ""), "\195[\128-\191]", u6);
    local string_lower_ret = string.lower(string_gsub_ret);
    local string_gsub_ret2 = string.gsub(string_lower_ret, "[\'`]", "");
    local string_gsub_ret3 = string.gsub(string_gsub_ret2, "\226\128[\152\153]", "");
    local string_gsub_ret4 = string.gsub(string_gsub_ret3, "[%p%c%s]+", " ");
    local string_gsub_ret5 = string.gsub(string_gsub_ret4, "^ ", "");

    return string.gsub(string_gsub_ret5, " $", "");
end;

local function dayOf(p9: number, p10: number, p11: number) -- Line: 80
    if p10 <= 2 then
        p9 = p9 - 1;
        p10 = p10 + 12;
    end;

    return p9 * 365 + p9 // 4 - p9 // 100 + p9 // 400 + ((p10 - 3) * 153 + 2) // 5 + p11 - 1 - 719468;
end;

function u1.Added(p12) -- Line: 89
    local v13;

    if type(p12.Rights) == "table" then
        v13 = p12.Rights.ClearedBy;
    else
        v13 = false;
    end;

    if type(v13) ~= "string" then
        return nil;
    end;

    local string_match_ret, v14, v15 = string.match(v13, "(%d%d%d%d)%-(%d%d)%-(%d%d)");

    if not string_match_ret then
        return nil;
    end;

    local v16 = tonumber(string_match_ret);
    local v17 = tonumber(v14);
    local v18 = tonumber(v15);

    if v17 <= 2 then
        v16 = v16 - 1;
        v17 = v17 + 12;
    end;

    return v16 * 365 + v16 // 4 - v16 // 100 + v16 // 400 + ((v17 - 3) * 153 + 2) // 5 + v18 - 1 - 719468;
end;

local function isXmas(p19) -- Line: 101
    return p19.Season == "Xmas";
end;

local function newOnes(p20: table, p21: any) -- Line: 106
    -- upvalues: u1 (copy)
    local v22 = nil;

    for _, v in p20 do
        local v23 = u1.Added(v);

        if v23 and (v22 == nil or v22 < v23) then
            v22 = v23;
        end;
    end;

    local v24 = {};

    if v22 == nil or type(p21) == "number" and p21 // 86400 - v22 > 30 then
        return v24;
    end;

    for _, v in p20 do
        local v25 = u1.Added(v);

        if v25 and v22 - 3 <= v25 then
            v24[v.Id] = true;
        end;
    end;

    return v24;
end;

u1.New = newOnes;

local function sorted(p26: table) -- Line: 129
    -- upvalues: u1 (copy)
    local u27 = {};

    for _, v in p26 do
        u27[v] = u1.Fold(v.Title);
    end;

    table.sort(p26, function(p28, p29) -- Line: 134
        -- upvalues: u27 (copy)
        if u27[p28] == u27[p29] then
            return p28.Id < p29.Id;
        end;

        return u27[p28] < u27[p29];
    end);

    return p26;
end;

function u1.ByTitle(p30: table) -- Line: 146
    -- upvalues: sorted (copy)
    return sorted(table.clone(p30));
end;

local function pick(p31: table, p32: function) -- Line: 150
    -- upvalues: sorted (copy)
    local v33 = {};

    for _, v in p31 do
        if p32(v) then
            table.insert(v33, v);
        end;
    end;

    return sorted(v33);
end;

local function add(p34: table, p35: string, p36: string, p37: string, p38: table) -- Line: 160
    if #p38 > 0 then
        table.insert(p34, {
            Id = p35,
            Name = p36,
            Tone = p37,
            Songs = p38
        });
    end;
end;

local function finder(p39: string) -- Line: 167
    -- upvalues: u1 (copy)
    local string_split_ret = string.split(u1.Fold(p39), " ");

    return string_split_ret[1] ~= "" and function(p40) -- Line: 172
        -- upvalues: u1 (ref), string_split_ret (copy)
        local v41 = u1.Fold(p40.Title) .. " | " .. u1.Fold(p40.Genre) .. (p40.Season == "Xmas" and " | christmas xmas" or "");

        for _, v in string_split_ret do
            if not string.find(v41, v, 1, true) then
                return false;
            end;
        end;

        return true;
    end or nil;
end;

function u1.Groups(p42: table, p43: any) -- Line: 183
    -- upvalues: u1 (copy), pick (copy), newOnes (copy), isXmas (copy), u2 (copy)
    local v44 = {};
    local v45;

    if type(p43.Query) == "string" then
        local string_split_ret = string.split(u1.Fold(p43.Query), " ");
        v45 = string_split_ret[1] ~= "" and function(p46) -- Line: 172
            -- upvalues: u1 (ref), string_split_ret (copy)
            local v47 = u1.Fold(p46.Title) .. " | " .. u1.Fold(p46.Genre) .. (p46.Season == "Xmas" and " | christmas xmas" or "");

            for _, v in string_split_ret do
                if not string.find(v47, v, 1, true) then
                    return false;
                end;
            end;

            return true;
        end or nil;
    else
        v45 = nil;
    end;

    if v45 then
        local v48 = pick(p42, v45);

        if #v48 > 0 then
            table.insert(v44, {
                Id = "Found",
                Name = "Results",
                Tone = "Requests",
                Songs = v48
            });
        end;

        return v44;
    end;

    local u49 = newOnes(p42, p43.Now);
    local Filter = p43.Filter;

    if Filter == "Xmas" then
        local v50 = pick(p42, isXmas);

        if #v50 > 0 then
            table.insert(v44, {
                Id = "Xmas",
                Name = "Christmas",
                Tone = "Santa",
                Songs = v50
            });
        end;

        return v44;
    end;

    if Filter == "New" then
        local v52 = pick(p42, function(p51) -- Line: 196
            -- upvalues: u49 (copy)
            return u49[p51.Id] == true;
        end);

        if #v52 > 0 then
            table.insert(v44, {
                Id = "New",
                Name = "New Songs",
                Tone = "Moments",
                Songs = v52
            });
        end;

        return v44;
    end;

    for _, v in u2 do
        if Filter == v.Id then
            local Id = v.Id;
            local Name = v.Name;
            local v54 = pick(p42, function(p53) -- Line: 203
                -- upvalues: u1 (ref), v (copy)
                return u1.StyleOf(p53) == v.Id;
            end);

            if #v54 > 0 then
                table.insert(v44, {
                    Tone = "Requests",
                    Id = Id,
                    Name = Name,
                    Songs = v54
                });
            end;

            return v44;
        end;
    end;

    local v55 = u1.ByTitle(p42);

    if #v55 > 0 then
        table.insert(v44, {
            Id = "All",
            Name = "All Songs",
            Tone = "Requests",
            Songs = v55
        });
    end;

    return v44;
end;

function u1.Shows(p56: table, p57: string) -- Line: 217
    for _, v in p56 do
        for _, v2 in v.Songs do
            if v2.Id == p57 then
                return true;
            end;
        end;
    end;

    return false;
end;

function u1.Chips(p58: table, p59: any) -- Line: 229
    -- upvalues: u2 (copy), u1 (copy)
    local v60 = {
        {
            Id = "All",
            Text = "All",
            Count = #p58
        }
    };
    local v61 = { { "New", "New" } };

    if p59.Xmas == true then
        table.insert(v61, 1, { "Xmas", "Christmas" });
    end;

    for _, v in u2 do
        table.insert(v61, { v.Id, v.Text });
    end;

    for _, v in v61 do
        local v62 = u1.Groups(p58, {
            Xmas = p59.Xmas,
            Now = p59.Now,
            Filter = v[1]
        })[1];

        if v62 then
            table.insert(v60, {
                Id = v[1],
                Text = v[2],
                Count = #v62.Songs
            });
        end;
    end;

    return v60;
end;

return u1;