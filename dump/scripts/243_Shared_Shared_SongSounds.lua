-- Decompiled with Potassium's decompiler.

local u1 = {
    Window = 16,
    Rhythm = {
        DRUMS = true,
        BASS = true
    }
};
local u2 = { "Drums", "LatinPerc" };

function u1.Order(p3: any, u4: number, p5: any, p6: any) -- Line: 21
    -- upvalues: u2 (copy), u1 (copy)
    local v7 = {};
    local v8 = {};
    local u9 = {};
    local v10 = {};
    local v11 = {};

    for _, v in u2 do
        local v12 = p5.Instruments[v];

        for i, v2 in v12 and (v12.Hits or {}) or {} do
            v7[i] = v2.File or v12.File;

            if type(v2.GS2) == "table" then
                v8[i] = v2.GS2.File or v12.File;
            end;
        end;
    end;

    local v13 = u4 + 2 * u1.Window;
    local table_clone_ret = table.clone(p3.Parts);

    for i, v in p3.Backing or {} do
        table_clone_ret[i] = table_clone_ret[i] or v;
    end;

    for i, v in table_clone_ret do
        local v14 = p6.Get(v.Instrument);

        if v14 then
            v14 = p5.Instruments[v14.Sample];
        end;

        local v15 = i;
        local v16 = {};

        for _, v2 in v.Events do
            if v2.b >= u4 then
                local v17 = nil;

                if v2.p and (v14 and v14.Slots) then
                    v17 = v16[v2.p];

                    if not v17 then
                        v17 = p5.PickSlot(v14, v2.p).File or v14.File;
                        v16[v2.p] = v17;
                    end;
                elseif v2.h then
                    v17 = v7[v2.h];
                end;

                local v18;

                if v2.h then
                    v18 = v8[v2.h];
                else
                    v18 = nil;
                end;

                if v18 and v17 then
                    v11[v17] = true;
                    v17 = nil;
                end;

                local v19 = v2;

                for i2 = 1, 2 do
                    local v20;

                    if i2 == 1 then
                        v20 = v17;
                    else
                        v20 = v18;
                    end;

                    local v21;

                    if v20 then
                        local v22 = u9[v20];

                        if not v22 then
                            v22 = {
                                Count = 0,
                                Rhythm = false,
                                First = v19.b
                            };
                            u9[v20] = v22;
                        end;

                        v22.First = math.min(v22.First, v19.b);
                        v22.Count = v22.Count + (v19.b < v13 and 1 or 0);
                        v22.Rhythm = v22.Rhythm or u1.Rhythm[v15] == true;
                        v21 = i2;
                    else
                        v21 = i2;
                    end;
                end;
            end;
        end;

        for _, v2 in v14 and (v14.Slots or {}) or {} do
            v10[v2.File or v14.File] = true;
        end;
    end;

    local v23 = {};

    for i in u9 do
        table.insert(v23, i);
    end;

    local function step(p24: string) -- Line: 92
        -- upvalues: u9 (copy), u4 (copy), u1 (ref)
        local v25 = math.max(0, u9[p24].First - u4) / u1.Window;

        return math.floor(v25);
    end;

    table.sort(v23, function(p26, p27) -- Line: 95
        -- upvalues: u9 (copy), u4 (copy), u1 (ref)
        local v28 = u9[p26];
        local v29 = u9[p27];
        local v30 = math.max(0, u9[p26].First - u4) / u1.Window;
        local math_floor_ret = math.floor(v30);
        local v31 = math.max(0, u9[p27].First - u4) / u1.Window;
        local math_floor_ret2 = math.floor(v31);

        if math_floor_ret ~= math_floor_ret2 then
            return math_floor_ret < math_floor_ret2;
        end;

        if v28.Rhythm ~= v29.Rhythm then
            return v28.Rhythm;
        end;

        if v28.Count == v29.Count then
            return p26 < p27;
        end;

        return v28.Count > v29.Count;
    end);
    local v32 = {};

    for i in v11 do
        if not u9[i] then
            table.insert(v32, i);
        end;
    end;

    table.sort(v32);
    table.move(v32, 1, #v32, #v23 + 1, v23);
    local v33 = {};

    for i in v10 do
        if not (u9[i] or v11[i]) then
            table.insert(v33, i);
        end;
    end;

    table.sort(v33);
    table.move(v33, 1, #v33, #v23 + 1, v23);

    return v23;
end;

function u1.Songs(p34, p35, p36) -- Line: 128
    if type(p34) == "table" and type(p34.SongId) == "string" then
        return { p34.SongId };
    end;

    if type(p36) == "table" and type(p36.SongId) == "string" then
        return { p36.SongId };
    end;

    if type(p35) ~= "table" or type(p35.Options) ~= "table" then
        return {};
    end;

    local v37 = p35.Winner and p35.Options[p35.Winner];

    if type(v37) == "table" and type(v37.SongId) == "string" then
        return { v37.SongId };
    end;

    local v38 = {};

    for i, v in p35.Options do
        local v39 = {
            Id = v.SongId,
            Votes = tonumber(v.Votes) or 0,
            I = i
        };
        table.insert(v38, v39);
    end;

    table.sort(v38, function(p40, p41) -- Line: 146
        if p40.Votes == p41.Votes then
            return p40.I < p41.I;
        end;

        return p40.Votes > p41.Votes;
    end);
    local v42 = {};

    for _, v in v38 do
        if type(v.Id) == "string" then
            table.insert(v42, v.Id);
        end;
    end;

    return v42;
end;

function u1.Merge(p43: table) -- Line: 159
    local v44 = {};
    local v45 = {};

    for _, v in p43 do
        for _, v2 in v do
            if not v44[v2] then
                v44[v2] = true;
                table.insert(v45, v2);
            end;
        end;
    end;

    return v45;
end;

return u1;