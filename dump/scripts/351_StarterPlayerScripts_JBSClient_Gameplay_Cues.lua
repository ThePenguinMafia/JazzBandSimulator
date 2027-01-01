-- Decompiled with Potassium's decompiler.

local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local NearMiss = require(Shared.NearMiss);
local Timing = require(Shared.Timing);
local u1 = {};
u1.__index = u1;
u1.MOST = 8;
u1.CLEAR = 0.32;
u1.APART = 1.1;
u1.NEAR = 0.06;
u1.ALONE = 0.5;
local u2 = { 0.25, 0.3333333333333333, 0.75 };

local function roll(p3, p4) -- Line: 28
    local v5 = math.sin(p3 * 12.9898 + p4 * 78.233) * 43758.5453;

    return v5 - math.floor(v5);
end;

function u1.Seed(p6, p7) -- Line: 34
    local v8 = (tonumber(p7) or 0) % 997;

    for i = 1, #p6 do
        v8 = (v8 * 31 + string.byte(p6, i)) % 9973;
        local _ = i;
    end;

    return v8 + 1;
end;

local function rests(p9, p10, p11) -- Line: 43
    -- upvalues: u1 (copy), Timing (copy), NearMiss (copy)
    local CLEAR = u1.CLEAR;
    local v12 = Timing.MaxWindow(p9.Windows) + NearMiss.REACH + 0.03;
    local math_max_ret = math.max(CLEAR, v12);
    local v13 = nil;
    local v14 = {};

    for _, v in p9.Notes do
        if not p11 or v.T >= p11 - 1e-6 then
            local v15;

            if v13 and v.T - v13 > math_max_ret * 2 then
                local v16 = v13 + math_max_ret;
                local v17 = v.T - math_max_ret;
                v15 = v;

                for _, v2 in p10 or {} do
                    if v16 < v2.EndT + 1 and v2.StartT - 1.6 < v17 then
                        if v16 < v2.StartT - 1.6 then
                            table.insert(v14, { v16, v2.StartT - 1.6 });
                        end;

                        v16 = v2.EndT + 1;
                    end;
                end;

                if v16 <= v17 then
                    table.insert(v14, { v16, v17 });
                end;
            else
                v15 = v;
            end;

            v13 = math.max(v13 or (-1 / 0), v15.T + (v15.Hold or 0));
        end;
    end;

    return v14;
end;

function u1.Lay(p18, u19, p20, u21, p22) -- Line: 71
    -- upvalues: rests (copy), u2 (copy), u1 (copy)
    local v23 = {};

    for _, v in rests(p18, p20, p22) do
        local v24 = v;

        for i = math.floor(v[1] / u19), math.floor(v[2] / u19) do
            local v25 = i;

            for _, v2 in u2 do
                local v26 = (v25 + v2) * u19;

                if v24[1] <= v26 and v26 <= v24[2] then
                    table.insert(v23, v26);
                end;
            end;
        end;

        if #v23 == #v23 then
            table.insert(v23, (v24[1] + v24[2]) / 2);
        end;
    end;

    local u27 = {};

    local function take(p28) -- Line: 88
        -- upvalues: u27 (copy), u1 (ref), u19 (copy), u21 (copy)
        for _, v in u27 do
            if math.abs(v.T - p28) < u1.APART then
                return;
            end;
        end;

        local v29 = {
            T = p28,
            B = p28 / u19
        };
        local v30 = math.sin(u21 * 12.9898 + p28 * 7.7 * 78.233) * 43758.5453;
        local v31 = (v30 - math.floor(v30)) * 4;
        v29.Lane = math.floor(v31) % 4 + 1;
        table.insert(u27, v29);
    end;

    local math_max_ret = math.max(1, (p18.EndT or 0) / u1.MOST);
    local v32 = {};

    for _, v in v23 do
        local math_floor_ret = math.floor(v / math_max_ret);
        v32[math_floor_ret] = v32[math_floor_ret] or {};
        table.insert(v32[math_floor_ret], v);
    end;

    for i = -1, u1.MOST do
        local v33 = v32[i];
        local v34;

        if v33 and #u27 < u1.MOST then
            local v35 = math.sin(u21 * 12.9898 + (i + 0.5) * 78.233) * 43758.5453;
            local v36 = (v35 - math.floor(v35)) * #v33;
            take(v33[math.floor(v36) % #v33 + 1]);
            v34 = i;
        else
            v34 = i;
        end;
    end;

    local v37 = {};

    for _, v in v23 do
        local v38 = {
            T = v
        };
        local v39 = math.sin(u21 * 12.9898 + v * 78.233) * 43758.5453;
        v38.R = v39 - math.floor(v39);
        table.insert(v37, v38);
    end;

    table.sort(v37, function(p40, p41) -- Line: 115
        if p40.R == p41.R then
            return p40.T < p41.T;
        end;

        return p40.R < p41.R;
    end);

    for _, v in v37 do
        if #u27 >= u1.MOST then
            break;
        end;

        take(v.T);
    end;

    table.sort(u27, function(p42, p43) -- Line: 127
        return p42.T < p43.T;
    end);

    return u27;
end;

local function written(p44, p45) -- Line: 135
    local v46 = 1;
    local v47 = {};

    for i, v in p44.Notes do
        local v48 = v;

        while p45[v46] and p45[v46].T < v48.T do
            local v49 = p45[v46];
            local table_clone_ret = table.clone(v48);
            local B = v49.B;
            local Lane = v49.Lane;
            table_clone_ret.T = v49.T;
            table_clone_ret.B = B;
            table_clone_ret.Lane = Lane;
            table_clone_ret.Hold = 0;
            table_clone_ret.Chord = nil;
            table_clone_ret.Expr = nil;
            table_clone_ret.ExprEv = nil;
            table_clone_ret.ExprSemis = nil;
            table_clone_ret.Flick = nil;
            table_clone_ret.FlickT = nil;
            table_clone_ret.Ev = table.clone(v48.Ev or {});
            table.insert(v47, table_clone_ret);
            v46 = v46 + 1;
        end;

        table.insert(v47, p44.Notes[i]);
    end;

    local table_clone_ret = table.clone(p44);
    table_clone_ret.Notes = v47;

    return table_clone_ret;
end;

function u1.new(p50, p51, p52, p53, p54) -- Line: 155
    -- upvalues: u1 (copy), written (copy)
    local v55 = {
        Loose = (-1 / 0),
        Spb = p51,
        Seed = p53,
        From = p54,
        Marks = u1.Lay(p50, p51, p52, p53, p54),
        Waiting = {},
        Ready = {}
    };
    local v56 = setmetatable(v55, u1);
    v56.Chart = written(p50, v56.Marks);

    return v56;
end;

function u1.Relay(p57, p58, p59, p60) -- Line: 165
    -- upvalues: u1 (copy), written (copy)
    local v61 = {};

    for _, v in p57.Marks do
        if v.T <= p60 + 0.3 then
            table.insert(v61, v);
        end;
    end;

    local v62 = v61[#v61];

    for _, v in u1.Lay(p58, p57.Spb, p59, p57.Seed, p57.From) do
        if v.T > p60 + 0.3 and (#v61 < u1.MOST and (not v62 or v.T - v62.T >= u1.APART)) then
            table.insert(v61, v);
        end;
    end;

    p57.Marks = v61;
    p57.Chart = written(p58, v61);
end;

local function settle(p63, p64) -- Line: 182
    -- upvalues: u1 (copy)
    for i = #p63.Waiting, 1, -1 do
        local v65;

        if p64 - p63.Waiting[i] > u1.ALONE then
            table.insert(p63.Ready, 1, table.remove(p63.Waiting, i));
            v65 = i;
        else
            v65 = i;
        end;
    end;
end;

function u1.Press(p66, p67, p68) -- Line: 191
    -- upvalues: settle (copy), u1 (copy)
    settle(p66, p68);

    for _, v in p66.Marks do
        if v.T - p68 > u1.NEAR then
            break;
        end;

        if not (v.Done or (v.Lane ~= p67 or math.abs(p68 - v.T) > u1.NEAR)) then
            v.Done = true;

            if p68 - p66.Loose > u1.ALONE then
                table.insert(p66.Waiting, p68);
            end;

            return true;
        end;
    end;

    p66.Loose = p68;
    table.clear(p66.Waiting);

    return false;
end;

function u1.Take(p69, p70, p71) -- Line: 210
    -- upvalues: settle (copy)
    settle(p69, p71 and (1 / 0) or p70);

    if #p69.Ready == 0 then
        return p69.Ready;
    end;

    local Ready = p69.Ready;
    p69.Ready = {};

    return Ready;
end;

return u1;