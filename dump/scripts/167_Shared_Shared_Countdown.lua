-- Decompiled with Potassium's decompiler.

local u4 = {
    Shown = function(p1: number) -- Line: 12, Name: Shown
        if p1 ~= p1 then
            return 0;
        end;

        local math_ceil_ret = math.ceil(p1 - 0.0001);

        return math.max(0, math_ceil_ret);
    end,

    ChangeAt = function(p2: number, p3: number) -- Line: 20, Name: ChangeAt
        return p2 - p3;
    end
};

function u4.Wait(p5: number, p6: number) -- Line: 25
    -- upvalues: u4 (copy)
    local v7 = u4.Shown(p5);

    if v7 <= 0 then
        return p6;
    end;

    return math.clamp(p5 - (v7 - 1) + 0.001, 0, p6);
end;

function u4.Ticks(p8: table, p9: number, p10: number, p11: number, p12: number) -- Line: 39
    -- upvalues: u4 (copy)
    local v13 = {};

    for i = p12, 1, -1 do
        local v14 = u4.ChangeAt(p9, i);
        local v15;

        if v14 - p10 <= p11 and p10 - 0.04 <= v14 then
            local v16 = p8[i];

            if v16 == nil then
                table.insert(v13, {
                    Replace = false,
                    N = i,
                    At = v14
                });
                v15 = i;
            elseif p10 < v16 then
                if math.abs(v16 - v14) > 0.02 then
                    table.insert(v13, {
                        Replace = true,
                        N = i,
                        At = v14
                    });
                    v15 = i;
                else
                    v15 = i;
                end;
            elseif v14 - v16 >= 0.75 then
                table.insert(v13, {
                    Replace = false,
                    N = i,
                    At = v14
                });
                v15 = i;
            else
                v15 = i;
            end;
        else
            v15 = i;
        end;
    end;

    return v13;
end;

function u4.Clicks(p17) -- Line: 64
    local v18 = p17 and (tonumber(p17.SecPerBeat) or 0.5) or 0.5;
    local v19 = {};
    local v20 = {};
    local v21;

    if p17 then
        if type(p17.Parts) == "table" then
            v21 = p17.Parts.DRUMS;
        else
            v21 = false;
        end;
    else
        v21 = p17;
    end;

    for _, v in (type(v21) ~= "table" or type(v21.Events) ~= "table") and {} or v21.Events do
        if v.ci and (type(v.b) == "number" and v.b < 0) then
            local math_floor_ret = math.floor(v.b * 1000 + 0.5);

            if not v19[math_floor_ret] then
                v19[math_floor_ret] = true;
                table.insert(v20, v.b * v18);
            end;
        end;
    end;

    if #v20 == 0 then
        for i = p17 and tonumber(p17.Meter) or 4, 1, -1 do
            table.insert(v20, -i * v18);
            local _ = i;
        end;
    end;

    table.sort(v20);

    return v20;
end;

function u4.Count(p22: table, p23: number) -- Line: 90
    if p23 >= 0 then
        return nil;
    end;

    local v24 = 0;

    for i, v in p22 do
        if v > p23 then
            break;
        end;

        v24 = i;
    end;

    return v24;
end;

return u4;