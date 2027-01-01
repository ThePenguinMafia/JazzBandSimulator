-- Decompiled with Potassium's decompiler.

local u1 = {
    Block = 0.021333333333333333,
    Thr = 0.01,
    Pins = { "Left", "Right", "Center", "BackLeft", "BackRight", "Sub" },
    Id = {
        Semis = 1.5,
        Hear = 0.005
    }
};
local u2 = { "Left", "Right" };

function u1.PinsOf(p3) -- Line: 14
    -- upvalues: u2 (copy), u1 (copy)
    if p3 == "Stereo" then
        return u2;
    end;

    return u1.Pins;
end;

function u1.Quantile(p4, p5) -- Line: 19
    local v6 = #p4;

    if v6 == 0 then
        return nil;
    end;

    local table_clone_ret = table.clone(p4);
    table.sort(table_clone_ret);
    local math_ceil_ret = math.ceil(v6 * p5);

    return table_clone_ret[math.clamp(math_ceil_ret, 1, v6)];
end;

function u1.BlockOf(p7) -- Line: 33
    local v8 = {};

    for _, v in p7 do
        if type(v) == "number" and (v > 0.002 and v < 0.5) then
            table.insert(v8, v);
        end;
    end;

    local v9 = #v8;

    if v9 < 3 then
        return nil, v9;
    end;

    table.sort(v8);
    local v10 = 1;
    local v11 = nil;

    while v10 <= v9 do
        local v12 = {};

        while v10 <= v9 and v8[v10] <= v8[v10] * 1.25 do
            table.insert(v12, v8[v10]);
            v10 = v10 + 1;
        end;

        if #v12 >= math.max(3, v9 * 0.1) then
            v11 = v12[(#v12 + 1) // 2];
            break;
        end;
    end;

    local v13 = v11 or v8[(v9 + 1) // 2];

    for i = 1, 4 do
        local v14 = v13 / i;
        local _ = i;
        local v15 = 0;
        local v16 = 0;

        for _, v in v8 do
            local math_round_ret = math.round(v / v14);

            if math_round_ret >= 1 and math.abs(v / v14 - math_round_ret) <= 0.1 then
                v15 = v15 + 1;
                v16 = v16 + v / math_round_ret;
            end;
        end;

        if v9 * 0.9 <= v15 then
            return v16 / v15, v9;
        end;
    end;

    return v13, v9;
end;

function u1.NewReader(p17, p18) -- Line: 86
    -- upvalues: u1 (copy)
    local v19 = p17 or u1.Block;

    return {
        M = nil,
        Armed = false,
        N = 0,
        Reads = 0,
        Skipped = 0,
        Last = nil,
        Block = v19,
        Shift = (p18 == nil and 1 or p18) * v19
    };
end;

function u1.Feed(p20, p21, p22, p23) -- Line: 100
    -- upvalues: u1 (copy)
    if type(p21) ~= "number" or p21 ~= p21 then
        return nil;
    end;

    local M = p20.M;

    if M ~= nil and p21 <= M then
        return nil;
    end;

    p20.M = p21;
    p20.Reads = p20.Reads + 1;

    if M ~= nil and p21 - M > p20.Block * 1.5 then
        p20.Skipped = p20.Skipped + (math.round((p21 - M) / p20.Block) - 1);
    end;

    if (p22 or 0) >= (p23 or u1.Thr) then
        if p20.Armed and M ~= nil then
            p20.Armed = false;
            local v24 = M - p20.Shift;
            local v25 = p21 - p20.Shift;
            local v26 = {
                Lo = v24,
                Hi = v25,
                Mid = (v24 + v25) / 2,
                Half = (v25 - v24) / 2
            };
            p20.N = p20.N + 1;
            p20.Last = v26;

            return v26;
        end;
    else
        p20.Armed = true;
    end;

    return nil;
end;

function u1.Late(p27, p28) -- Line: 129
    return p27.Mid - p28, p27.Half;
end;

function u1.TpLate(p29, p30, p31, p32, p33) -- Line: 134
    return p29 - p30 - (p31 - p32) / (p33 or 1);
end;

local function gated(p34, p35) -- Line: 143
    if type(p34) ~= "table" then
        error("TrackSense: pass AudioEngine.MixTest.Warm (the engine\'s live WARM table)", 3);
    end;

    local v36;

    if p35 == false then
        v36 = false;
    else
        v36 = not p34.GateCommit;
    end;

    return v36;
end;

function u1.ThawLead(p37, p38) -- Line: 149
    if type(p37) ~= "table" then
        error("TrackSense: pass AudioEngine.MixTest.Warm (the engine\'s live WARM table)", 3);
    end;

    local v39;

    if p38 == false then
        v39 = false;
    else
        v39 = not p37.GateCommit;
    end;

    return not v39 and 0.003 or p37.GateLead + math.clamp(p37.Frame - 0.016666666666666666, 0, 0.03333333333333333);
end;

function u1.DominantHz(p40, p41, p42, p43) -- Line: 159
    local v44 = #p40;

    if v44 < 3 then
        return nil, 0;
    end;

    local v45 = (p41 or 24000) / (v44 - 1);
    local v46 = 0;
    local v47 = nil;

    for i = 2, v44 - 1 do
        local v48 = (i - 1) * v45;
        local v49;

        if (p42 == nil or p42 <= v48) and ((p43 == nil or v48 <= p43) and v46 < p40[i]) then
            v46 = p40[i];
            v47 = i;
            v49 = v47;
            local v50 = v47;
            v47 = v49;
            v50 = v49;
        else
            v49 = i;
        end;
    end;

    if v47 == nil then
        return nil, 0;
    end;

    local v51 = p40[v47 - 1];
    local v52 = p40[v47];
    local v53 = p40[v47 + 1];
    local v54 = v51 - 2 * v52 + v53;
    local v55 = (v54 >= 0 or (v51 > v52 or v53 > v52)) and 0 or math.clamp(0.5 * (v51 - v53) / v54, -0.5, 0.5);

    return (v47 - 1 + v55) * v45, v46;
end;

function u1.Semis(p56, p57) -- Line: 183
    return math.log(p56 / p57) * 12 / 0.6931471805599453;
end;

return u1;