-- Decompiled with Potassium's decompiler.

local SampleBanks = require(script.Parent.SampleBanks);
local Instruments = require(script.Parent.Instruments);
local u1 = {
    LEAD = 0.36,
    LATE = 0.14,
    RELEASE = 0.07,
    PAD = 0.02,
    REUSE = 0.03,
    FRAME = 0.034,
    RING = 2,
    HANDOVER = 0.1,
    CHOKE = {
        HatClosed = "HatOpen",
        HatPedal = "HatOpen"
    },
    FALLBACK = {
        EPiano = "Piano",
        Organ = "Piano",
        Accordion = "Piano"
    }
};

local function tail() -- Line: 35
    -- upvalues: u1 (copy)
    return u1.RELEASE + u1.PAD + u1.LATE + u1.REUSE + u1.FRAME;
end;

local function most(p2: table) -- Line: 40
    local v3 = {};

    for _, v in p2 do
        table.insert(v3, { v[1], 1 });
        table.insert(v3, { v[2], -1 });
    end;

    table.sort(v3, function(p4, p5) -- Line: 46
        if p4[1] == p5[1] then
            return p4[2] < p5[2];
        end;

        return p4[1] < p5[1];
    end);
    local v6 = 0;
    local v7 = 0;

    for _, v in v3 do
        v6 = v6 + v[2];

        if v7 < v6 then
            v7 = v6;
        end;
    end;

    return v7;
end;

function u1.PerFile(p8: table, p9: number, p10: any, p11: boolean?, p12: number?) -- Line: 66
    -- upvalues: u1 (copy), SampleBanks (copy), most (copy)
    local v13 = {};
    local v14 = {};
    local v15 = nil;
    local v16 = u1.RELEASE + u1.PAD + u1.LATE + u1.REUSE + u1.FRAME;

    if type(p12) ~= "number" or p12 <= 0 then
        p12 = u1.LEAD;
    end;

    local v17;

    if p10 then
        v17 = p10.Slots;
    else
        v17 = p10;
    end;

    local v18;

    if p10 then
        v18 = p10.Hits;
    else
        v18 = p10;
    end;

    for _, v in p8 do
        local v19 = (v.b or 0) * p9;
        local math_max_ret = math.max(0, (v.d or 0) * p9);
        local v20 = nil;
        local v21 = nil;

        if v.p and (v17 and #v17 > 0) then
            local v22, v23 = SampleBanks.PickSlot(p10, v.p);
            v20 = v22.File or p10.File;
            local v24;

            if v22.LoopStart and v22.LoopEnd then
                v24 = math_max_ret + u1.RELEASE;
            else
                v24 = math.min(v22.Length / v23, math_max_ret + u1.RELEASE);
            end;

            v21 = { v19 - p12, v19 + v24 + v16 - u1.RELEASE };

            if p11 and (v15 and v15[2] > v19 + v16) then
                v15[2] = v19 + v16;
                v15 = v21;
            else
                v15 = v21;
            end;
        elseif v.h and (v18 and v18[v.h]) then
            local v25 = v18[v.h];
            v20 = v25.File or p10.File;
            v21 = { v19 - p12, v19 + v25.Length + v16 - u1.RELEASE };
            local v26 = u1.CHOKE[v.h];
            local v27;

            if v26 and v14[v26] then
                v27 = v;

                for _, v2 in v14[v26] do
                    v2[2] = math.min(v2[2], v19 + v16);
                end;

                v14[v26] = nil;
            else
                v27 = v;
            end;

            local v28 = v14[v27.h];

            if not v28 then
                v28 = {};
                v14[v27.h] = v28;
            end;

            table.insert(v28, v21);

            while #v28 > u1.RING do
                local table_remove_ret = table.remove(v28, 1);
                table_remove_ret[2] = math.min(table_remove_ret[2], v19 + u1.HANDOVER + v16);
            end;
        end;

        if v20 and v21 then
            local v29 = v13[v20];

            if not v29 then
                v29 = {};
                v13[v20] = v29;
            end;

            table.insert(v29, v21);
        end;
    end;

    local v30 = {};

    for i, v in v13 do
        v30[i] = most(v);
    end;

    return v30;
end;

function u1.ForPart(p31: any, p32: number, p33: number?) -- Line: 129
    -- upvalues: Instruments (copy), u1 (copy), SampleBanks (copy)
    local v34 = {};

    if type(p31) ~= "table" or (type(p31.Events) ~= "table" or (type(p32) ~= "number" or p32 <= 0)) then
        return v34;
    end;

    local success, result = pcall(Instruments.Get, p31.Instrument);

    if not (success and result) then
        return v34;
    end;

    for _, v in { result.Sample, u1.FALLBACK[result.Sample] } do
        local v35 = SampleBanks.Instruments[v];

        if v35 then
            for i, v2 in u1.PerFile(p31.Events, p32, v35, result.Mono, p33) do
                v34[i] = math.max(v34[i] or 0, v2);
            end;
        end;
    end;

    return v34;
end;

function u1.Wants(p36: table, p37: table, p38: table, p39: table, p40: number?) -- Line: 153
    local v41 = {};
    local v42 = 0;
    local v43 = 0;

    for i, v in p37 do
        local v44 = (p36[i] or 0) + 1;
        local math_max_ret = math.max(3, p39[v] or 3);
        local math_clamp_ret = math.clamp(v44, 3, math_max_ret);
        v41[i] = math_clamp_ret;
        v42 = v42 + math_clamp_ret;
        v43 = v43 + math.min(math_clamp_ret, p38[v] or math_clamp_ret);
    end;

    while math.max(p40 or (1 / 0), v43) < v42 do
        local v45 = 3;
        local v46 = nil;

        for i, v in v41 do
            if v45 < v or v == v45 and (v46 ~= nil and i < v46) then
                v46 = i;
                v45 = v;
            end;
        end;

        if not v46 then
            break;
        end;

        v41[v46] = v41[v46] - 1;
        v42 = v42 - 1;
    end;

    return v41;
end;

return u1;