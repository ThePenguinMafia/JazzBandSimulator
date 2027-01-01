-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function u1.new(p2: table) -- Line: 25
    -- upvalues: u1 (copy)
    local v3 = setmetatable({}, u1);
    v3.O = p2;
    v3.Slots = p2.Slots or 6;
    v3.First = p2.First or 18;
    v3.Retry = p2.Retry or 12;
    v3.Stuck = p2.Stuck or 8;
    v3.Wanted = {};
    v3.State = {};
    v3.OpenAt = {};
    v3.RetryAt = {};
    v3.Known = {};

    for _, v in { p2.Base, p2.Later } do
        for _, v2 in v do
            v3.Known[v2] = true;
        end;
    end;

    return v3;
end;

function u1.Want(p4: any, p5: table) -- Line: 46
    local v6 = {};

    for _, v in p5 do
        if p4.Known[v] then
            table.insert(v6, v);
        end;
    end;

    p4.Wanted = v6;
end;

function u1.Bump(p7: any, p8: string) -- Line: 57
    if p7.Known[p8] and p7.State[p8] == nil then
        local table_find_ret = table.find(p7.Wanted, p8);

        if table_find_ret then
            table.remove(p7.Wanted, table_find_ret);
        end;

        table.insert(p7.Wanted, 1, p8);
    end;
end;

local function settled(p9: string?) -- Line: 67
    return p9 == "Ready" and true or p9 == "GaveUp";
end;

function u1.AllSettled(p10: any, p11: table) -- Line: 71
    for _, v in p11 do
        if p10.Known[v] then
            local v12 = p10.State[v];

            if v12 ~= "Ready" and v12 ~= "GaveUp" then
                return false;
            end;
        end;
    end;

    return true;
end;

function u1.WantDone(p13) -- Line: 80
    return p13:AllSettled(p13.Wanted);
end;

function u1.BaseDone(p14) -- Line: 84
    return p14:AllSettled(p14.O.Base);
end;

function u1.Missing(p15: any, p16: table) -- Line: 89
    local v17 = {};

    for _, v in p16 do
        if p15.State[v] ~= "Ready" then
            table.insert(v17, v);
        end;
    end;

    return v17;
end;

local function firstClosed(p18: any, p19: table) -- Line: 99
    for _, v in p19 do
        if p18.State[v] == nil then
            return v;
        end;
    end;

    return nil;
end;

function u1.Next(p20: any, p21: number) -- Line: 109
    local v22 = nil;

    for _, v in p20.Wanted do
        if p20.State[v] == nil then
            v22 = v;
            break;
        end;
    end;

    if v22 then
        return v22;
    end;

    for _, v in p20.Wanted do
        if p20.State[v] == "Open" and p21 - p20.OpenAt[v] < p20.Stuck then
            return nil;
        end;
    end;

    local v23 = nil;

    for _, v in p20.O.Base do
        if p20.State[v] == nil then
            v23 = v;
            break;
        end;
    end;

    if v23 then
        return v23;
    end;

    if not p20:BaseDone() then
        return nil;
    end;

    for _, v in p20.O.Later do
        if p20.State[v] == nil then
            return v;
        end;
    end;

    return nil;
end;

function u1.Step(p24: any, p25: number) -- Line: 127
    local O = p24.O;
    local v26 = 0;

    for i, v in p24.State do
        if v == "Ready" or not O.Ready(i) then
            if v == "Open" then
                v26 = v26 + 1;
                local v27 = p24.RetryAt[i];

                if v27 or p25 - p24.OpenAt[i] < p24.First and not O.Failed(i) then
                    if v27 and p25 - v27 >= p24.Retry then
                        p24.State[i] = "GaveUp";
                        v26 = v26 - 1;
                    end;
                else
                    p24.RetryAt[i] = p25;
                    O.Reload(i);
                end;
            end;
        else
            p24.State[i] = "Ready";

            if O.OnReady then
                O.OnReady(i);
            end;
        end;
    end;

    while true do
        local v28 = v26 < p24.Slots and p24:Next(p25);

        if not v28 then
            break;
        end;

        p24.State[v28] = "Open";
        p24.OpenAt[v28] = p25;
        v26 = v26 + 1;
        O.Open(v28);
    end;

    local v29;

    if v26 == 0 then
        v29 = p24:BaseDone() and p24:AllSettled(O.Later);
    else
        v29 = false;
    end;

    return v29;
end;

return u1;