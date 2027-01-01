-- Decompiled with Potassium's decompiler.

local DrumAccentsSeed = require(script.Parent.DrumAccentsSeed);
local u1 = {
    KAPPA = 1.5,
    JITTER = 0.7,
    LOW = -5,
    HIGH = 4
};
local u2 = {
    Snare = true,
    TomHigh = true,
    TomMid = true,
    TomFloor = true
};
local u3 = {
    Ride = true,
    RideBell = true,
    HatClosed = true,
    HatOpen = true
};
local u4 = {
    Snare = true,
    Kick = true,
    TomHigh = true,
    TomMid = true,
    TomFloor = true
};

function u1.Random(p5: table) -- Line: 27
    local table_clone_ret = table.clone(p5);
    local u6 = 625;
    local u7 = nil;

    local function word() -- Line: 31
        -- upvalues: u6 (ref), table_clone_ret (copy)
        if u6 > 624 then
            for i = 1, 624 do
                local bit32_band_ret = bit32.band(table_clone_ret[i], 2147483648);
                local bit32_band_ret2 = bit32.band(table_clone_ret[i % 624 + 1], 2147483647);
                local bit32_bor_ret = bit32.bor(bit32_band_ret, bit32_band_ret2);
                local v8 = table_clone_ret[(i + 396) % 624 + 1];
                local bit32_rshift_ret = bit32.rshift(bit32_bor_ret, 1);
                local bit32_bxor_ret = bit32.bxor(v8, bit32_rshift_ret);

                if bit32.band(bit32_bor_ret, 1) == 1 then
                    bit32_bxor_ret = bit32.bxor(bit32_bxor_ret, 2567483615);
                end;

                table_clone_ret[i] = bit32_bxor_ret;
                local _ = i;
            end;

            u6 = 1;
        end;

        local v9 = table_clone_ret[u6];
        u6 = u6 + 1;
        local bit32_rshift_ret = bit32.rshift(v9, 11);
        local bit32_bxor_ret = bit32.bxor(v9, bit32_rshift_ret);
        local bit32_lshift_ret = bit32.lshift(bit32_bxor_ret, 7);
        local bit32_band_ret = bit32.band(bit32_lshift_ret, 2636928640);
        local bit32_bxor_ret2 = bit32.bxor(bit32_bxor_ret, bit32_band_ret);
        local bit32_lshift_ret2 = bit32.lshift(bit32_bxor_ret2, 15);
        local bit32_band_ret2 = bit32.band(bit32_lshift_ret2, 4022730752);
        local bit32_bxor_ret3 = bit32.bxor(bit32_bxor_ret2, bit32_band_ret2);
        local bit32_rshift_ret2 = bit32.rshift(bit32_bxor_ret3, 18);

        return bit32.bxor(bit32_bxor_ret3, bit32_rshift_ret2);
    end;

    local u12 = {
        random = function() -- Line: 51, Name: random
            -- upvalues: word (copy)
            local v10 = word();
            local bit32_rshift_ret = bit32.rshift(v10, 5);
            local v11 = word();
            local bit32_rshift_ret2 = bit32.rshift(v11, 6);

            return (bit32_rshift_ret * 67108864 + bit32_rshift_ret2) / 9007199254740992;
        end
    };

    function u12.gauss(p13: number, p14: number) -- Line: 55
        -- upvalues: u7 (ref), u12 (copy)
        local v15 = u7;
        u7 = nil;

        if v15 == nil then
            local v16 = u12.random() * 6.283185307179586;
            local v17 = 1 - u12.random();
            local v18 = math.log(v17) * -2;
            local math_sqrt_ret = math.sqrt(v18);
            v15 = math.cos(v16) * math_sqrt_ret;
            u7 = math.sin(v16) * math_sqrt_ret;
        end;

        return p13 + v15 * p14;
    end;

    return u12;
end;

function u1.PyMod(p19: number, p20: number) -- Line: 71
    local math_fmod_ret = math.fmod(p19, p20);

    if math_fmod_ret ~= 0 and math_fmod_ret < 0 ~= (p20 < 0) then
        math_fmod_ret = math_fmod_ret + p20;
    end;

    return math_fmod_ret;
end;

function u1.PyFloorDiv(p21: number, p22: number) -- Line: 78
    local math_fmod_ret = math.fmod(p21, p22);
    local v23 = (p21 - math_fmod_ret) / p22;

    if math_fmod_ret ~= 0 and math_fmod_ret < 0 ~= (p22 < 0) then
        v23 = v23 - 1;
    end;

    local math_floor_ret = math.floor(v23);

    if v23 - math_floor_ret > 0.5 then
        math_floor_ret = math_floor_ret + 1;
    end;

    return math_floor_ret;
end;

function u1.Round2(p24: number) -- Line: 94
    local v25 = p24 * 100;
    local math_floor_ret = math.floor(v25);
    local v26 = v25 - math_floor_ret;

    if v26 > 0.5 or v26 == 0.5 and math_floor_ret % 2 == 1 then
        math_floor_ret = math_floor_ret + 1;
    end;

    return math_floor_ret / 100;
end;

local function near(p27: number, p28: number, p29: number?) -- Line: 105
    return math.abs(p27 - p28) <= (p29 or 0.06);
end;

local function bisectLeft(p30: table, p31: number) -- Line: 110
    local v32 = #p30;
    local v33 = 0;

    while v33 < v32 do
        local math_floor_ret = math.floor((v33 + v32) / 2);

        if p30[math_floor_ret + 1] < p31 then
            v33 = math_floor_ret + 1;
        else
            v32 = math_floor_ret;
        end;
    end;

    return v33;
end;

function u1.Of(p34: table, p35: number, p36: any) -- Line: 127
    -- upvalues: u1 (copy), bisectLeft (copy), u3 (copy), u2 (copy), DrumAccentsSeed (copy), u4 (copy)
    local v37 = {};

    for _, v in p34 do
        if type(v) == "table" and (type(v.h) == "string" and type(v.b) == "number") then
            table.insert(v37, v);
        end;
    end;

    local v38 = #v37;
    local v39 = {};

    if v38 == 0 or (type(p35) ~= "number" or p35 <= 0) then
        return v39, v37;
    end;

    local v40 = type(p36) ~= "number" and 4 or p36;
    local u41 = {};
    local v42 = {};
    local v43 = {};
    local v44 = 0;
    local v45 = {};

    for i, v in v37 do
        local h = v.h;
        u41[i] = v.b;
        v42[i] = h;
        local v46 = type(v.v) ~= "number" and 0.7 or v.v;
        local math_max_ret = math.max(v46, 0.05);
        v43[i] = math.log10(math_max_ret) * 28;
        local math_fmod_ret = math.fmod(v.b, 1);

        if math_fmod_ret ~= 0 and math_fmod_ret < 0 ~= false then
            math_fmod_ret = math_fmod_ret + 1;
        end;

        v45[i] = math_fmod_ret;

        if v45[i] > 0.55 and v45[i] < 0.72 then
            v44 = v44 + 1;
        end;
    end;

    local v47 = v44 / v38 > 0.05;
    local v48 = {};

    for i = 1, v38 do
        local v49 = v48[v42[i]];

        if not v49 then
            v49 = {};
            v48[v42[i]] = v49;
        end;

        table.insert(v49, i);
        local _ = i;
    end;

    local v50 = {};

    for i, v in v48 do
        local v51 = {};

        for i2, v2 in v do
            v51[i2] = v43[v2];
        end;

        table.sort(v51);
        local math_floor_ret = math.floor(#v51 / 2);
        local v52;

        if #v51 % 2 == 1 then
            v52 = v51[math_floor_ret + 1];
        else
            v52 = (v51[math_floor_ret] + v51[math_floor_ret + 1]) / 2;
        end;

        v50[i] = v52;
    end;

    for i = 1, v38 do
        v39[i] = (u1.KAPPA - 1) * (v43[i] - v50[v42[i]]);
        local _ = i;
    end;

    local u53 = {};

    for i = 1, v38 do
        local v54;

        if v42[i] == "HatPedal" then
            table.insert(u53, u41[i]);
            v54 = i;
        else
            v54 = i;
        end;
    end;

    local function withPedal(p55: number) -- Line: 180
        -- upvalues: bisectLeft (ref), u53 (copy)
        local v56 = bisectLeft(u53, p55 - 0.03);
        local v57;

        if v56 < #u53 then
            v57 = u53[v56 + 1] <= p55 + 0.03;
        else
            v57 = false;
        end;

        return v57;
    end;

    local v58 = {};

    for i = 1, v38 do
        local v59 = u41[i];
        local math_fmod_ret = math.fmod(v59, v40);
        local v60 = (v59 - math_fmod_ret) / v40;

        if math_fmod_ret ~= 0 and math_fmod_ret < 0 ~= (v40 < 0) then
            v60 = v60 - 1;
        end;

        local math_floor_ret = math.floor(v60);

        if v60 - math_floor_ret > 0.5 then
            math_floor_ret = math_floor_ret + 1;
        end;

        local v61 = tostring(math_floor_ret) .. "|" .. (u3[v42[i]] and "time" or v42[i]);
        local v62 = v58[v61];

        if not v62 then
            v62 = {};
            v58[v61] = v62;
        end;

        table.insert(v62, i);
        local _ = i;
    end;

    local v63 = {};
    local v64 = {};

    for _, v in v58 do
        local v65, v66;

        if #v > 1 then
            v65 = v;
            local v67 = (1 / 0);
            local v68 = (-1 / 0);

            for _, v2 in v do
                v67 = math.min(v67, v43[v2]);
                v68 = math.max(v68, v43[v2]);
            end;

            v66 = v68 - v67;
        else
            v65 = v;
            v66 = 0;
        end;

        for _, v2 in v65 do
            v63[v2] = math.max(0, 1 - v66 / 2.5);
            v64[v2] = #v65;
        end;
    end;

    local u69 = {};
    local math_min_ret = math.min(0.8, 0.3 / p35);
    local v70 = {};

    local function close(p71: table) -- Line: 213
        -- upvalues: u41 (copy), u69 (copy)
        local v72 = {};
        local v73 = {};

        for _, v in p71 do
            local v74 = u41[v] * 100;
            local math_floor_ret = math.floor(v74);
            local v75 = v74 - math_floor_ret;

            if v75 > 0.5 or v75 == 0.5 and math_floor_ret % 2 == 1 then
                math_floor_ret = math_floor_ret + 1;
            end;

            local v76 = math_floor_ret / 100;

            if not v72[v76] then
                v72[v76] = true;
                table.insert(v73, v76);
            end;
        end;

        table.sort(v73);

        if #v73 >= 4 then
            for _, v in p71 do
                local table_find = table.find;
                local v77 = u41[v] * 100;
                local math_floor_ret = math.floor(v77);
                local v78 = v77 - math_floor_ret;

                if v78 > 0.5 or v78 == 0.5 and math_floor_ret % 2 == 1 then
                    math_floor_ret = math_floor_ret + 1;
                end;

                u69[v] = (table_find(v73, math_floor_ret / 100) - 1) / (#v73 - 1);
            end;
        end;
    end;

    for i = 1, v38 do
        local v79;

        if u2[v42[i]] then
            if #v70 > 0 and math_min_ret < u41[i] - u41[v70[#v70]] then
                close(v70);
                v70 = {};
            end;

            table.insert(v70, i);
            v79 = i;
        else
            v79 = i;
        end;
    end;

    close(v70);
    local v80 = {};

    for i = 1, v38 do
        local v81 = u41[i] * 100;
        local math_floor_ret = math.floor(v81);
        local v82 = v81 - math_floor_ret;

        if v82 > 0.5 or v82 == 0.5 and math_floor_ret % 2 == 1 then
            math_floor_ret = math_floor_ret + 1;
        end;

        local v83 = math_floor_ret / 100;
        local v84 = v80[v83];

        if not v84 then
            v84 = {};
            v80[v83] = v84;
        end;

        v84[v42[i]] = true;
        local _ = i;
    end;

    local v85 = u1.Random(DrumAccentsSeed.State);

    for i = 1, v38 do
        local v86 = 0;
        local v87 = v42[i];
        local v88 = v45[i];
        local v89 = math.abs(v88 - 0) <= 0.06 or math.abs(v88 - 1) <= 0.06;
        local v90 = u41[i] * 100;
        local math_floor_ret = math.floor(v90);
        local v91 = v90 - math_floor_ret;

        if v91 > 0.5 or v91 == 0.5 and math_floor_ret % 2 == 1 then
            math_floor_ret = math_floor_ret + 1;
        end;

        local v92 = v80[math_floor_ret / 100];
        local v93;

        if u4[v87] and (v92.Crash or not v89 and (v92.Snare and v92.Kick)) then
            v93 = 1;
        elseif u69[i] == nil then
            if u3[v87] and v64[i] >= 3 then
                if v47 then
                    if v89 then
                        local v94 = u41[i];
                        local v95 = bisectLeft(u53, v94 - 0.03);
                        local v96;

                        if v95 < #u53 then
                            v96 = u53[v95 + 1] <= v94 + 0.03;
                        else
                            v96 = false;
                        end;

                        if v96 then
                            v93 = 1.2;
                        else
                            v93 = v89 and 0 or -3;
                        end;
                    else
                        v93 = v89 and 0 or -3;
                    end;
                else
                    v93 = v89 and 1 or (math.abs(v88 - 0.5) <= 0.06 and -2.2 or -3.5);
                end;
            elseif v87 == "HatPedal" then
                v93 = v89 and 0 or -2;
            elseif v87 == "Kick" then
                local math_fmod_ret = math.fmod(u41[i], v40);

                if math_fmod_ret ~= 0 and math_fmod_ret < 0 ~= (v40 < 0) then
                    math_fmod_ret = math_fmod_ret + v40;
                end;

                if math.abs(math_fmod_ret - 0) <= 0.06 then
                    v93 = 0.8;
                elseif v89 then
                    local math_fmod_ret2 = math.fmod(u41[i], 2);

                    if math_fmod_ret2 ~= 0 and math_fmod_ret2 < 0 ~= false then
                        math_fmod_ret2 = math_fmod_ret2 + 2;
                    end;

                    if math.abs(math_fmod_ret2 - 0) <= 0.06 then
                        v93 = 0;
                    else
                        v93 = v89 and -1.8 or -0.8;
                    end;
                else
                    v93 = v89 and -1.8 or -0.8;
                end;
            elseif v87 == "Snare" then
                local math_fmod_ret = math.fmod(u41[i], 2);

                if math_fmod_ret ~= 0 and math_fmod_ret < 0 ~= false then
                    math_fmod_ret = math_fmod_ret + 2;
                end;

                local v97 = math.abs(math_fmod_ret - 1) <= 0.06;

                if v47 then
                    v93 = v89 and 0.5 or 0;
                else
                    v93 = v97 and 1.5 or (v89 and -0.5 or -2);
                end;
            else
                v93 = v87 == "Crash" and 0.5 or v86;
            end;
        else
            v93 = u69[i] * 3.5 + -2.5 + (v89 and 0.6 or -0.6);
        end;

        local v98 = v39[i];
        local v99 = v63[i] * v93;
        local math_min_ret2 = math.min(1.6, v85.gauss(0, u1.JITTER));
        v39[i] = v98 + (v99 + math.max(-1.6, math_min_ret2));
        local _ = i;
    end;

    for _, v in v48 do
        local v100 = 0;
        local v101 = 0;

        for _, v2 in v do
            v100 = v100 + 10 ^ (v43[v2] / 10);
            v101 = v101 + 10 ^ ((v43[v2] + v39[v2]) / 10);
        end;

        local v102 = math.log10(v101 / v100) * 10;

        for _, v2 in v do
            v39[v2] = v39[v2] - v102;
        end;
    end;

    for i = 1, v38 do
        v39[i] = math.clamp(v39[i], u1.LOW, u1.HIGH);
        local _ = i;
    end;

    return v39, v37;
end;

function u1.Factor(p103: number) -- Line: 301
    return 10 ^ (p103 / 28);
end;

return u1;