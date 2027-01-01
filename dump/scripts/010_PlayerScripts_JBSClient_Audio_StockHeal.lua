-- Decompiled with Potassium's decompiler.

local u1 = {
    Budget = 2200,
    Fresh = 3,
    Window = 60,
    After = 3,
    Rest = 20,
    ShedAt = (-1 / 0),
    Rank = { "GS2_JazzGuitar_p", "GS3_new_p", "GS3_new_f", "GS2_Trumpet_f_2", "ACC_LatinPerc_p", "GS2_AltoSax_f_2", "ACC_Vibraphone_p", "GS2_Trumpet_f", "GS2_Trombone_f", "GS2_AltoSax_f", "GS2_Trombone_f_2", "GS2_Trumpet_p", "GS2_TenorSax_f", "GS2_AltoSax_p", "GS2_BariSax_p", "GS2_Trombone_p", "GS2_BariSax_f", "GS2_TenorSax_p", "GS2_AltoSax_p_2", "GS2_Piano_f", "ACC_Vibraphone_p_2", "GS2_Trumpet_p_2", "GS3_new_f_3", "GS2_Piano_f_2", "GS2_TenorSax_f_2", "GS2_Piano_p", "GS2_Trombone_p_2", "GS2_TenorSax_p_2", "GS3_new_p_2", "GS2_Piano_p_2", "GS2_BassTrombone_p", "GS2_UprightBass_f", "GS2_UprightBass_p", "GS3_new_f_2", "GS2_BariSax_f_2", "GS2_BassTrombone_f", "GS2_BariSax_p_2", "GS2_JazzGuitar_f", "GS3_new_p_3", "GS2_Drums_p", "ACC_Flute_p_2", "GS2_BassTrombone_p_2", "ACC_Clarinet_p_2", "ACC_Flute_p", "GS2_BassTrombone_f_2", "ACC_Vibraphone_f", "ACC_Clarinet_p", "ACC_Clarinet_f_2", "ACC_LatinPerc_f", "ACC_Clarinet_f", "ACC_Flute_f_2", "ACC_Flute_f", "GS2_Drums_f" },
    Kept = {},
    Shed = {},
    Times = {}
};

local function secondsOf(p2) -- Line: 46
    return (type(p2) ~= "table" or type(p2.Seconds) ~= "number") and 60 or p2.Seconds;
end;

function u1.Fit(p3, p4, p5, p6) -- Line: 53
    -- upvalues: u1 (copy)
    local v7 = p6 or u1.Budget;

    for _, v in p4 do
        v7 = v7 - ((type(v) ~= "table" or type(v.Seconds) ~= "number") and 60 or v.Seconds);
    end;

    local u8 = {};

    for i, v in u1.Rank do
        u8[v] = i;
    end;

    local table_clone_ret = table.clone(p3);
    table.sort(table_clone_ret, function(p9, p10) -- Line: 63
        -- upvalues: u8 (copy)
        local v11 = u8[p9] or (1 / 0);
        local v12 = u8[p10] or (1 / 0);

        if v11 == v12 then
            return p9 < p10;
        end;

        return v11 < v12;
    end);
    local v13 = {};

    for _, v in table_clone_ret do
        local v14 = p5[v];
        local v15 = (type(v14) ~= "table" or type(v14.Seconds) ~= "number") and 60 or v14.Seconds;

        if v15 <= v7 then
            v7 = v7 - v15;
            table.insert(v13, v);
        end;
    end;

    u1.Kept = table.clone(v13);

    return v13;
end;

function u1.Lost(p16, p17) -- Line: 87
    -- upvalues: u1 (copy)
    local Times = u1.Times;
    table.insert(Times, p16);

    while Times[1] and p16 - Times[1] > u1.Window do
        table.remove(Times, 1);
    end;

    if #Times < u1.After or p16 - u1.ShedAt < u1.Rest then
        return nil;
    end;

    local Queue = p17.Loading.Queue;

    for i = #u1.Kept, 1, -1 do
        local v18 = u1.Kept[i];
        local v19;

        if Queue then
            v19 = Queue.State[v18];
        else
            v19 = Queue;
        end;

        if v19 == nil or (v19 == "Ready" or v19 == "GaveUp") then
            table.remove(u1.Kept, i);
            table.insert(u1.Shed, v18);
            u1.ShedAt = p16;
            table.clear(Times);

            if Queue and v19 == nil then
                for _, v in { Queue.O.Later, Queue.Wanted } do
                    local table_find_ret = table.find(v, v18);

                    if table_find_ret then
                        table.remove(v, table_find_ret);
                    end;
                end;

                Queue.Known[v18] = nil;
            end;

            for _, v in { p17.Spares[v18] or {}, p17.Used[v18] or {} } do
                for _, v2 in v do
                    v2:Destroy();
                end;
            end;

            if p17.Loaders[v18] then
                p17.Loaders[v18]:Destroy();
            end;

            local Used = p17.Used;
            local Loaders = p17.Loaders;
            local ReadyAt = p17.Loading.ReadyAt;
            local Open = p17.Loading.Open;
            p17.Spares[v18] = nil;
            Used[v18] = nil;
            Loaders[v18] = nil;
            ReadyAt[v18] = nil;
            Open[v18] = nil;

            return v18;
        end;

        local _ = i;
    end;

    return nil;
end;

function u1.Reset() -- Line: 130
    -- upvalues: u1 (copy)
    u1.Kept = {};
    u1.Shed = {};
    u1.Times = {};
    u1.ShedAt = (-1 / 0);
end;

return u1;