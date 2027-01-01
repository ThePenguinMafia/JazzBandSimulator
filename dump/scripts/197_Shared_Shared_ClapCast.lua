-- Decompiled with Potassium's decompiler.

local u1 = {
    Share = {
        End = 1,
        Perfect = 1,
        Great = 0.8,
        Ok = 0.5
    },
    RoughFront = 2
};

function u1.Count(p2: string, p3: number) -- Line: 13
    -- upvalues: u1 (copy)
    if p2 == "Rough" then
        return math.min(u1.RoughFront, p3);
    end;

    local math_floor_ret = math.floor((u1.Share[p2] or 1) * p3 + 0.5);

    return math.clamp(math_floor_ret, 0, p3);
end;

function u1.Pick(p4: table, p5: string, p6: number?) -- Line: 21
    -- upvalues: u1 (copy)
    local table_clone_ret = table.clone(p4);
    local u7 = p6 or 0;

    local function draw(p8: table) -- Line: 24
        -- upvalues: u7 (copy)
        return math.sin(p8.Seed * 12.9898 + u7 * 78.233) * 43758.5453 % 1;
    end;

    if p5 == "Rough" then
        table.sort(table_clone_ret, function(p9, p10) -- Line: 28
            if p9.Front == p10.Front then
                return p9.Seed < p10.Seed;
            end;

            return p9.Front < p10.Front;
        end);
    else
        table.sort(table_clone_ret, function(p11, p12) -- Line: 32
            -- upvalues: u7 (copy)
            local v13 = math.sin(p11.Seed * 12.9898 + u7 * 78.233) * 43758.5453 % 1;
            local v14 = math.sin(p12.Seed * 12.9898 + u7 * 78.233) * 43758.5453 % 1;

            if v13 == v14 then
                return p11.Seed < p12.Seed;
            end;

            return v13 < v14;
        end);
    end;

    local v15 = {};

    for i = 1, u1.Count(p5, #table_clone_ret) do
        v15[table_clone_ret[i].Key] = true;
        local _ = i;
    end;

    return v15;
end;

return u1;