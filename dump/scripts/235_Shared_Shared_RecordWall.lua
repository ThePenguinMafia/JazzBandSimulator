-- Decompiled with Potassium's decompiler.

local u1 = {
    Aspect = 0.78,
    MaxHeight = 6.1,
    GoodHeight = 4.6
};

local function share(p2: number, p3: table, p4: number, p5: table?) -- Line: 21
    local v6 = 0;

    for i = 1, p4 do
        v6 = v6 + p3[i];
        local _ = i;
    end;

    local v7 = {};
    local v8 = 0;
    local v9 = {};

    for i = 1, p4 do
        local v10 = p2 * p3[i] / v6;
        local math_floor_ret = math.floor(v10 + 1e-9);

        if p5 then
            math_floor_ret = math.min(math_floor_ret, p5[i]);
        end;

        v7[i] = math_floor_ret;
        v8 = v8 + math_floor_ret;
        v9[i] = { v10 - math_floor_ret, i };
        local _ = i;
    end;

    table.sort(v9, function(p11, p12) -- Line: 38
        if p11[1] == p12[1] then
            return p11[2] < p12[2];
        end;

        return p11[1] > p12[1];
    end);

    while v8 < p2 do
        local v13 = false;

        for _, v in v9 do
            local v14 = v[2];

            if v8 < p2 and (not p5 or v7[v14] < p5[v14]) then
                v7[v14] = v7[v14] + 1;
                v8 = v8 + 1;
                v13 = true;
            end;
        end;

        if not v13 then
            break;
        end;
    end;

    return v7;
end;

local function heightFor(p15: number, p16: table, p17: number, p18: number, p19: number) -- Line: 62
    -- upvalues: share (copy), u1 (copy)
    local v20 = share(math.ceil(p15 / p19), p16, p18);
    local v21 = (1 / 0);

    for i = 1, p18 do
        local v22;

        if v20[i] > 0 then
            v21 = math.min(v21, p16[i] / v20[i]);
            v22 = i;
        else
            v22 = i;
        end;
    end;

    return math.min(u1.MaxHeight, (p17 - (p19 - 1) * 0.35) / p19, (v21 - 0.5) / u1.Aspect), v20;
end;

function u1.Layout(p23: number, p24: table, p25: number) -- Line: 75
    -- upvalues: heightFor (copy), u1 (copy), share (copy)
    local v26 = {
        Rows = 1,
        Walls = 1,
        Width = 0,
        Height = 0,
        Cells = {}
    };

    if p23 < 1 or #p24 < 1 then
        return v26;
    end;

    local v27 = false;
    local v28 = 0;
    local v29 = 1;
    local v30 = 1;
    local v31 = {};

    for i = 1, #p24 do
        local v32, v33 = heightFor(p23, p24, p25, i, 1);
        local v34;

        if v27 or math.min(u1.GoodHeight, p25) > v32 then
            v34 = i;
        else
            v31 = v33;
            v30 = i;
            v28 = v32;
            v34 = v30;
            local v35 = v30;
            v30 = v34;
            v35 = v34;
            v27 = true;
            v29 = 1;
        end;
    end;

    if not v27 then
        for i = 1, 6 do
            local v36, v37 = heightFor(p23, p24, p25, #p24, i);
            local v38;

            if v28 + 1e-6 < v36 then
                v30 = #p24;
                v31 = v37;
                v29 = i;
                v28 = v36;
                v38 = v29;
                local v39 = v29;
                v29 = v38;
                v39 = v38;
            else
                v38 = i;
            end;
        end;
    end;

    local math_max_ret = math.max(v28, 0.5);
    local v40 = math_max_ret * u1.Aspect;
    v26.Rows = v29;
    v26.Walls = v30;
    v26.Height = math_max_ret;
    v26.Width = v40;
    local v41 = 0;

    for i = 1, v30 do
        v41 = v41 + v31[i];
        local _ = i;
    end;

    for i = 1, v29 do
        local math_min_ret = math.min(p23, v41);
        p23 = p23 - math_min_ret;
        local v42;

        if math_min_ret == v41 then
            v42 = v31;
        else
            v42 = share(math_min_ret, p24, v30, v31);
        end;

        local v43 = ((v29 + 1) / 2 - i) * (math_max_ret + 0.35);
        local _ = i;

        for i2 = 1, v30 do
            local v44 = v31[i2] <= 0 and 0 or p24[i2] / v31[i2];
            local v45 = i2;

            for i3 = 1, v42[i2] do
                table.insert(v26.Cells, {
                    Wall = v45,
                    X = (i3 - (v42[v45] + 1) / 2) * v44,
                    Y = v43
                });
                local _ = i3;
            end;
        end;
    end;

    return v26;
end;

return u1;