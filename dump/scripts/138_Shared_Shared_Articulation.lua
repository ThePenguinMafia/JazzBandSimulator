-- Decompiled with Potassium's decompiler.

local u1 = {
    Block = 0.021333333333333333,
    Step = 0.35,
    Pre = 0.09
};
local u2 = {
    Trumpet = "Trumpet",
    Trombone = "Trombone",
    ["Alto Saxophone"] = "Sax",
    ["Tenor Saxophone"] = "Sax",
    ["Baritone Saxophone"] = "Sax",
    Piano = "Keys"
};

function u1.Family(p3) -- Line: 36
    -- upvalues: u2 (copy)
    return p3 and not p3.Kit and ((p3.Id == "Clarinet" or p3.Id == "Flute") and "Reed" or (p3.Id == "Vibraphone" and "Vibes" or (u2[p3.Family] or "String"))) or nil;
end;

local u4 = {
    ALTO_LEAD = { "Sax", 0 },
    ALTO_2 = { "Sax", 1 },
    TENOR_1 = { "Sax", 1 },
    ALTO_3 = { "Sax", 2 },
    TENOR_2 = { "Sax", 2 },
    BARI_1 = { "Sax", 3 },
    BARI_2 = { "Sax", 4 },
    TRUMPET_1 = { "Trumpet", 0 },
    TRUMPET_2 = { "Trumpet", 1 },
    TRUMPET_3 = { "Trumpet", 2 },
    TRUMPET_4 = { "Trumpet", 3 },
    TROMBONE_1 = { "Trombone", 0 },
    TROMBONE_2 = { "Trombone", 1 },
    TROMBONE_3 = { "Trombone", 2 },
    TROMBONE_4 = { "Trombone", 3 }
};

local function rand(p5, p6) -- Line: 57
    local v7 = math.sin(p5 * 12.9898 + p6 * 78.233) * 43758.5453;

    return v7 - math.floor(v7);
end;

function u1.Kind(p8) -- Line: 65
    local xa = p8.xa;

    if xa == "None" then
        return nil, nil;
    end;

    if xa then
        if xa == "Doit" then
            return xa, 4;
        end;

        return xa, -5;
    end;

    if p8.x then
        return p8.x, p8.xp;
    end;

    if p8.gl then
        return "Gliss", p8.gl;
    end;

    return nil, nil;
end;

function u1.Sections(p9) -- Line: 84
    -- upvalues: u4 (copy)
    local v10 = (-1 / 0);
    local v11 = {};
    local v12 = {};

    for i, v in p9 do
        local v13 = i;

        for _, v2 in v.Events do
            if u4[v13] and (v2.p and not v2.ci) then
                v10 = math.max(v10, v2.b + v2.d);
            end;
        end;
    end;

    for i, v in u4 do
        local v14 = p9[i];
        local v15 = v14 and v14.Events or {};
        local v16 = v[1];
        v11[v16] = v11[v16] or {};
        v12[v16] = v12[v16] or {};
        local v17 = v;
        local v18 = i;

        for i2, v2 in v15 do
            if v2.p and (not v2.ci and v2.b >= 0) then
                table.insert(v12[v16], {
                    From = v2.b,
                    To = v2.b + v2.d,
                    Chair = v18
                });
                local v19 = v15[i2 + 1];
                local v20 = not v19 and (1 / 0) or v19.b - (v2.b + v2.d);
                local v21 = v2.x == "Fall" and true or v2.x == "Doit";

                if v2.b + v2.d >= v10 - 1 then
                    if v21 then
                        v2.xa = "None";
                    end;
                elseif not v2.solo and (v21 or v2.x ~= "Gliss" and (v2.d >= 0.75 and (v20 >= 0.75 and not v2.leg))) then
                    table.insert(v11[v16], {
                        E = v2,
                        Chair = v18,
                        Rank = v17[2],
                        End = v2.b + v2.d,
                        Fall = v21
                    });
                end;
            end;
        end;
    end;

    for i, v in v11 do
        table.sort(v, function(p22, p23) -- Line: 119
            if p22.E.b == p23.E.b then
                return p22.Chair < p23.Chair;
            end;

            return p22.E.b < p23.E.b;
        end);
        local v24 = i;
        local v25 = v;
        local v26 = 1;

        while v26 <= #v25 do
            local v27 = v25[v26];
            local v28 = {};
            local v29 = {};

            while v26 <= #v25 and v25[v26].E.b - v27.E.b <= 0.1 do
                if math.abs(v25[v26].End - v27.End) <= 0.35 then
                    table.insert(v28, v25[v26]);
                else
                    table.insert(v29, v25[v26]);
                end;

                v26 = v26 + 1;
            end;

            local v30 = 0;
            local v31 = false;
            local v32 = nil;

            for _, v2 in v28 do
                if v2.Fall then
                    v30 = v30 + 1;
                    v31 = v31 or v2.Rank == 0;

                    if v32 == nil or v2.Rank == 0 then
                        v32 = v2.E.x;
                    end;
                end;
            end;

            if #v28 > 1 then
                local v33;

                if v30 > 0 then
                    v33 = v31 or v30 * 2 >= #v28;
                else
                    v33 = false;
                end;

                for _, v2 in v28 do
                    if v33 and v2.E.x ~= v32 then
                        v2.E.xa = v32;
                    elseif not v33 and v2.Fall then
                        v2.E.xa = "None";
                    end;
                end;
            elseif v30 == 1 then
                for _, v2 in v12[v24] do
                    if v2.Chair ~= v27.Chair and (v2.From < v27.End - 0.1 and v2.To > v27.E.b + 0.1) then
                        v27.E.xa = "None";
                        break;
                    end;
                end;
            end;

            for i2, v2 in v29 do
                v25[v26 - #v29 + i2 - 1] = v2;
            end;

            v26 = v26 - #v29;
        end;

        v11[v24] = v25;
    end;
end;

function u1.Of(p34, p35, p36, p37, p38, p39, p40) -- Line: 180
    -- upvalues: u1 (copy), u4 (copy)
    local v41 = p34[p35];

    if not (v41 and (v41.p and (p38 and not p38.Kit))) then
        return nil;
    end;

    local v42, v43 = u1.Kind(v41);
    local v44 = p38.Mono == true;

    if not v44 and v42 ~= "Gliss" then
        return nil;
    end;

    local v45 = p34[p35 + 1];
    local v46 = p34[p35 - 1];
    local v47 = p35 + 1;

    while v45 and (v45.b - v41.b < 0.02 or not v45.p) do
        v47 = v47 + 1;
        v45 = p34[v47];
    end;

    local v48 = not v45 and (1 / 0) or (v45.b - (v41.b + v41.d)) * p36;
    local v49 = not v46 and (1 / 0) or (v41.b - (v46.b + v46.d)) * p36;
    local v50;

    if v45 == nil then
        v50 = false;
    else
        v50 = v48 < 0.12;
    end;

    local v51 = false;
    local v52;

    if v44 then
        if v46 and (v46.p and v49 < 0.12) then
            v51 = v41.leg == true and true or u1.Kind(v46) == "Gliss";
        end;

        if v50 then
            v52 = v45.leg == true and true or v42 == "Gliss";
        else
            v52 = v50;
        end;
    else
        v52 = false;
    end;

    if p40 then
        v51 = false;
    end;

    if not (v42 or (v51 or v52)) then
        return nil;
    end;

    if v42 == "Gliss" and v50 then
        v43 = v45.p - v41.p;

        if v43 == 0 then
            v42 = nil;
        end;
    end;

    local v53 = u4[p37];

    return {
        Kind = v42,
        Semis = v43,
        Dur = v41.d * p36,
        Gap = v48,
        Early = math.max(0, v49),
        Spb = p36,
        Pitch = v41.p,
        Rank = not v53 and 0 or v53[2],
        Seed = (v41.i or p35) + (not v53 and 5 or v53[2] * 37 + string.byte(v53[1], 1)),
        LegIn = v51 or nil,
        LegOut = v52 or nil,
        Own = p39 or nil
    };
end;

local function curve(p54, p55) -- Line: 230
    local v56 = #p54;

    if p55 <= p54[1][1] then
        return p54[1][2];
    end;

    if p54[v56][1] <= p55 then
        return p54[v56][2];
    end;

    for i = v56 - 1, 1, -1 do
        local v57 = p54[i];

        if v57[1] <= p55 then
            local v58 = p54[i + 1];
            local v59 = v57[3];

            if v59 == "hold" or v58[1] <= v57[1] then
                return v57[2];
            end;

            local v60 = (p55 - v57[1]) / (v58[1] - v57[1]);

            if v59 == "trap" then
                if v60 < 0.2 then
                    v60 = v60 * v60 / 0.32000000000000006;
                elseif v60 > 0.8 then
                    v60 = 1 - (1 - v60) * (1 - v60) / 0.32000000000000006;
                else
                    v60 = (v60 - 0.1) / 0.8;
                end;
            elseif v59 == "fall" then
                v60 = 0.25 * v60 + 0.75 * v60 ^ (v57[4] or 2);
            end;

            return v57[2] + (v58[2] - v57[2]) * v60;
        end;

        local _ = i;
    end;

    return p54[1][2];
end;

u1.Curve = curve;

local function steps(p61, p62, p63, p64, p65, p66, p67, p68) -- Line: 268
    local v69 = p65 - p64;
    local v70 = math.abs(v69) + 0.5;
    local math_floor_ret = math.floor(v70);
    local math_max_ret = math.max(1, math_floor_ret);
    local math_floor_ret2 = math.floor((p63 - p62) / p66 + 1e-6);
    local math_min_ret = math.min(math_max_ret, math_floor_ret2 + (p68 and 1 or 0));
    local math_max_ret2 = math.max(1, math_min_ret);

    if p68 and math_max_ret2 == 1 then
        return;
    end;

    local v71;

    if p68 then
        v71 = math_max_ret2 - 1;
    else
        v71 = math_max_ret2;
    end;

    local v72 = 0;

    for i = 1, v71 do
        v72 = v72 + (1 + p67 * (1 - (i - 1) / math.max(1, v71 - 1) - 0.5));
        local _ = i;
    end;

    local v73 = p62;

    for i = 1, v71 do
        local v74 = v69 * i / math_max_ret2;
        local v75;

        if v74 >= 0 then
            v75 = math.floor(v74 + 0.5);
        else
            v75 = math.ceil(v74 - 0.5);
        end;

        table.insert(p61, { p62, p64 + v75, "hold" });
        p62 = p62 + (p63 - v73) * (1 + p67 * (1 - (i - 1) / math.max(1, v71 - 1) - 0.5)) / v72;
        local _ = i;
    end;
end;

local function reach(p76, p77, p78, p79) -- Line: 290
    -- upvalues: curve (copy)
    while p78 < p79 do
        local v80 = curve(p76, p78);

        if math.abs(v80) >= math.abs(p77) then
            return p78;
        end;

        p78 = p78 + 0.004;
    end;

    return p79;
end;

local function anchors(p81, p82, p83) -- Line: 302
    -- upvalues: reach (copy)
    local Reach = p81.Reach;
    local v84 = math.abs(Reach) / p83;
    local math_floor_ret = math.floor(v84);
    local math_min_ret = math.min(p82, math_floor_ret);

    if math_min_ret < 1 then
        return;
    end;

    local From = p81.From;
    local v85 = {};

    for i = 1, math_min_ret do
        local v86 = reach(p81.Pitch, Reach * i / (math_min_ret + 1), p81.From, p81.To);
        local math_min_ret2 = math.min(0.09, (p81.To - p81.From) / (math_min_ret + 1));
        local v87 = Reach * (i + 0.5) / (math_min_ret + 1);
        local math_max_ret = math.max(From, v86 - math_min_ret2 / 2);
        local v88 = {};
        local v89;

        if v87 >= 0 then
            v89 = math.floor(v87 + 0.5);
        else
            v89 = math.ceil(v87 - 0.5);
        end;

        v88.S = v89;
        v88.From = math_max_ret;
        v88.To = math_max_ret + math_min_ret2;
        table.insert(v85, v88);
        From = math_max_ret + math_min_ret2;
        local _ = i;
    end;

    p81.X = v85;
end;

local function fall(p90, p91, p92) -- Line: 322
    -- upvalues: steps (copy), anchors (copy)
    local Family = p91.Family;
    local v93 = p91.Seed or 1;
    local v94 = math.sin(v93 * 12.9898 + 78.233) * 43758.5453;
    local v95 = v94 - math.floor(v94);
    local v96 = math.sin(v93 * 12.9898 + 156.466) * 43758.5453;
    local v97 = v96 - math.floor(v96);
    local v98 = math.sin(v93 * 12.9898 + 234.699) * 43758.5453;
    local v99 = v98 - math.floor(v98);
    local v100 = math.sin(v93 * 12.9898 + 312.932) * 43758.5453;
    local v101 = v100 - math.floor(v100);

    if p91.Own then
        v99 = 0.5;
        v97 = 0.5;
        v101 = 0.5;
        v95 = 0.5;
    end;

    local v102 = p91.Spb or 0.4;
    local v103 = v102 <= (p91.Gap or 0);
    local v104 = p91.Dwell or 0.043;
    local math_min_ret = math.min(0.5 * (p91.Gap or 0), 0.25);
    p90.Tail = math.max(0, math_min_ret);
    local v105 = p90.Dur + p90.Tail;
    local v106, v107;

    if Family == "Sax" then
        v106 = 7;
        v107 = 0.329;
    elseif Family == "Trombone" then
        v107 = math.clamp(0.6 * v102, 0.28, 0.5);
        v106 = 6;
    elseif Family == "Reed" then
        v107 = math.clamp(0.5 * v102, 0.2, 0.35);
        v106 = 3.5;
    elseif Family == "Trumpet" then
        v107 = math.clamp(0.55 * v102, 0.22, 0.42);

        if v103 then
            v107 = math.clamp(1.4 * v102, 0.5, 0.75);
            v106 = 8;
        else
            v106 = 5;
        end;
    else
        v107 = math.clamp(0.4 * v102, 0.1, 0.22);
        v106 = 3.5;
    end;

    if p92 then
        v107 = math.clamp(0.55 * v102, 0.3, 0.45);
        v106 = 5.5;
    end;

    local math_abs_ret = math.abs(p91.Semis or 5);
    local v108 = (v106 + (v95 - 0.5) * 3 * ((Family == "Reed" or Family == "String") and 0.5 or 1)) * math.clamp(math_abs_ret / (p92 and 4 or 5), 0.6, 1.6);
    local math_max_ret = math.max(v105 - v107 * (0.85 + 0.3 * v97) * (1 - 0.04 * (p91.Rank or 0)), 0.35 * p90.Dur, 0.06);

    if not p91.Own then
        math_max_ret = math.max(0.05, math_max_ret + (v99 - 0.5) * 0.05 + 0.004 * (p91.Rank or 0));
    end;

    local math_min_ret2 = math.min(math_max_ret, v105 - 0.12);
    local v109 = v105 - math_min_ret2;
    p90.From = math_min_ret2;
    p90.To = v105;
    local v110 = p92 and 1 or -1;

    if Family ~= "Sax" and Family ~= "String" or p92 then
        local math_min_ret3 = math.min(v108, (p92 and 0.78 or 0.8) * 16.40625 * v109);
        local math_max_ret2 = math.max(2, math_min_ret3);
        p90.Pitch = {
            {
                math_min_ret2,
                0,
                p92 and "trap" or "fall",
                1.6 + 0.8 * v101
            },
            { v105, v110 * math_max_ret2, "hold" }
        };
        p90.Reach = v110 * math_max_ret2;
        local v111;

        if p92 then
            v111 = {
                { math_min_ret2, 1, "line" },
                { math_min_ret2 + v109 * 0.5, 0.55, "line" },
                { v105, 0, "hold" }
            };
        else
            v111 = {
                { math_min_ret2, 1, "line" },
                { math_min_ret2 + v109 * 0.15, 1, "line" },
                { math_min_ret2 + v109 * 0.4, 0.6, "line" },
                { math_min_ret2 + v109 * 0.6, 0.32, "line" },
                { math_min_ret2 + v109 * 0.8, 0.11, "line" },
                { v105, 0, "hold" }
            };
        end;

        p90.Gain = v111;
    else
        local math_floor_ret = math.floor(v108 + 0.5);
        local math_max_ret2 = math.max(3, math_floor_ret);
        p90.Pitch = { { 0, 0, "hold" } };
        local math_min_ret3 = math.min(0.06, v109 * 0.25);
        steps(p90.Pitch, math_min_ret2, v105 - math_min_ret3, 0, -math_max_ret2, v104, 0.32, false);
        local v112 = p90.Pitch[#p90.Pitch][2];
        table.insert(p90.Pitch, { v105 - math_min_ret3, v112, "line" });
        table.insert(p90.Pitch, { v105, v112 - 1, "hold" });
        p90.Reach = v112;

        if Family == "String" then
            p90.Gain = {
                { math_min_ret2, 1, "line" },
                { v105 - v109 * 0.3, 0.7, "line" },
                { v105, 0, "hold" }
            };
        else
            p90.Gain = {
                { math_min_ret2, 1, "line" },
                { math_min_ret2 + v109 * 0.2, 0.85, "line" },
                { v105 - v109 * 0.25, 0.32, "line" },
                { v105, 0, "hold" }
            };
        end;
    end;

    anchors(p90, p91.Voices or 0, Family == "Sax" and 3.4 or 5);
end;

local function gliss(u113, u114) -- Line: 392
    -- upvalues: steps (copy), anchors (copy)
    local Family = u114.Family;
    local u115 = u114.Semis or 2;
    local math_abs_ret = math.abs(u115);
    local v116 = u115 >= 0 and 1 or -1;
    local u117 = u114.Dwell or 0.043;
    local v118 = u114.Spb or 0.4;
    local u119 = u113.Dur + (not u114.LegOut and 0 or math.max(0, u114.Gap or 0));
    local u120 = u119 * 0.8;

    if u113.Dur < 0.35 then
        if not u114.Own then
            u113.Lead = math.clamp((u114.Early or 0) - 0.02, 0, 0.12);
        end;

        u120 = u119 + (u113.Lead or 0);
    end;

    u113.Reach = u115;
    u113.Pitch = { { -1, 0, "hold" } };

    local function glide(p121, p122, p123) -- Line: 411
        -- upvalues: u113 (copy), u119 (copy)
        table.insert(u113.Pitch, { u119 - p121, p122, "trap" });
        table.insert(u113.Pitch, { u119, p123, "hold" });
    end;

    local function run(p124) -- Line: 415
        -- upvalues: u120 (ref), u113 (copy), u119 (copy), steps (ref), u115 (copy), u117 (copy), u114 (copy)
        local math_min_ret = math.min(p124, u120);
        u113.From = u119 - math_min_ret;
        steps(u113.Pitch, u119 - math_min_ret, u119, 0, u115, u117, 0.2, u114.LegOut == true);
    end;

    local v125 = math_abs_ret * 1.25 / 16.40625;

    if Family == "Trombone" then
        if math_abs_ret <= 6 and v125 <= u120 * 1.15 then
            local math_clamp_ret = math.clamp(math_abs_ret * 0.06, 0.2, 0.5);
            local math_max_ret = math.max(v125, math_clamp_ret);
            local math_min_ret = math.min(u120, math_max_ret);
            u113.From = u119 - math_min_ret;
            glide(math_min_ret, 0, u115);
        else
            local math_floor_ret = math.floor(u120 * 0.6 * 16.40625 / 1.25);
            local math_max_ret = math.max(1, math_floor_ret);
            local math_min_ret = math.min(5, math_max_ret, math_abs_ret);
            local math_max_ret2 = math.max(0.12, math_min_ret * 1.25 / 16.40625);
            local math_min_ret2 = math.min(math_max_ret2, u120 * 0.8);
            u113.From = math.max(u119 - u120, u119 - math_min_ret2 - 0.1);
            table.insert(u113.Pitch, { u113.From, u115 - v116 * math_min_ret, "hold" });
            glide(math_min_ret2, u115 - v116 * math_min_ret, u115);
            local v126 = {
                S = u115,
                From = u113.From
            };
            local v127 = u113.From + 0.045;
            local math_min_ret3 = math.min(u113.From + 0.09, u119 - math_min_ret2);
            v126.To = math.max(v127, math_min_ret3);
            u113.Jump = v126;
        end;

        u113.Gain = {
            { u113.From, 1, "line" },
            { (u113.From + u119) / 2, 0.8, "line" },
            { u119, 1, "hold" }
        };
    elseif Family == "Trumpet" then
        if math_abs_ret <= 5 and v125 <= u120 then
            local math_clamp_ret = math.clamp(0.35 * v118, math_abs_ret * 0.045 + 0.06, 0.45);
            local math_max_ret = math.max(v125, math_clamp_ret);
            local math_min_ret = math.min(u120, math_max_ret);
            u113.From = u119 - math_min_ret;
            glide(math_min_ret, 0, u115);
            u113.Gain = {
                { u113.From, 1, "line" },
                { (u113.From + u119) / 2, 0.71, "line" },
                { u119, 1, "hold" }
            };
        else
            local math_min_ret = math.min(5, math_abs_ret - 1);
            local v128 = math_min_ret * 1.25 / 16.40625;
            local v129 = (math_abs_ret - math_min_ret) * math.max(0.045, u117);

            if v128 + v129 <= u120 then
                u113.From = u119 - v128 - v129;
                steps(u113.Pitch, u113.From, u119 - v128, 0, u115 - v116 * math_min_ret, u117, 0, false);
                glide(v128, u115 - v116 * math_min_ret, u115);
            else
                local v130 = math_abs_ret * math.max(0.05, u117);
                local math_min_ret2 = math.min(u120, v130);
                local math_min_ret3 = math.min(math_min_ret2, u120);
                u113.From = u119 - math_min_ret3;
                steps(u113.Pitch, u119 - math_min_ret3, u119, 0, u115, u117, 0.2, u114.LegOut == true);
            end;

            u113.Gain = {
                { u113.From - 0.03, 1, "line" },
                { u113.From, 0.6, "line" },
                { u119, 0.9, "hold" }
            };
        end;
    elseif Family == "Reed" then
        local math_clamp_ret = math.clamp(math_abs_ret / 9, 0.2, 0.8);
        local math_max_ret = math.max(math_clamp_ret, v125);

        if math_max_ret <= u120 or v125 <= u120 then
            local math_min_ret = math.min(math_max_ret, u120);
            u113.From = u119 - math_min_ret;
            glide(math_min_ret, 0, u115);
        else
            local math_min_ret = math.min(u120, u120);
            u113.From = u119 - math_min_ret;
            steps(u113.Pitch, u119 - math_min_ret, u119, 0, u115, u117, 0.2, u114.LegOut == true);
        end;

        u113.Gain = {
            { u113.From, 1, "line" },
            { (u113.From + u119) / 2, 0.85, "line" },
            { u119, 1, "hold" }
        };
    elseif Family == "Sax" then
        local v131 = math_abs_ret * math.max(0.045, u117);
        local math_min_ret = math.min(v131, u120);
        u113.From = u119 - math_min_ret;
        steps(u113.Pitch, u119 - math_min_ret, u119, 0, u115, u117, 0.2, u114.LegOut == true);
        u113.Gain = {
            { u113.From, 1, "line" },
            { u113.From + (u119 - u113.From) * 0.3, 0.8, "line" },
            { u119, 1, "hold" }
        };
    else
        local v132 = math_abs_ret * math.max(0.04, u117);
        local math_min_ret = math.min(v132, 0.4);
        local math_min_ret2 = math.min(math_min_ret, u120);
        u113.From = u119 - math_min_ret2;
        steps(u113.Pitch, u119 - math_min_ret2, u119, 0, u115, u117, 0.2, u114.LegOut == true);
        u113.Gain = {
            { u113.From, 1, "line" },
            { u113.From + 0.04, 0.75, "line" },
            { u119, 0.75, "hold" }
        };
    end;

    u113.To = u119;

    if u113.Jump then
        if (u114.Voices or 0) >= 1 then
            u113.X = { u113.Jump };
        else
            u113.Jump = nil;
        end;
    else
        anchors(u113, u114.Voices or 0, Family == "Reed" and 4 or 3.4);
    end;

    if not (u114.LegOut or u114.Full) then
        u113.Out = {
            Dur = 0.07,
            From = u119
        };
        local Tail = u113.Tail;
        local math_max_ret = math.max(0, u114.Gap or 0);
        local math_min_ret = math.min(0.09, math_max_ret);
        u113.Tail = math.max(Tail, math_min_ret);
    end;
end;

local u133 = {
    [0] = true,
    [2] = true,
    [4] = true,
    [5] = true,
    [7] = true,
    [9] = true,
    [11] = true
};

local function naturals(p134, p135) -- Line: 494
    -- upvalues: u133 (copy)
    local v136 = p134 < p135 and 1 or -1;
    local v137 = p134 + v136;
    local v138 = {};

    while v137 ~= p135 do
        if u133[v137 % 12] then
            table.insert(v138, v137);
        end;

        v137 = v137 + v136;
    end;

    return v138;
end;

local function keyRun(p139, p140) -- Line: 508
    -- upvalues: naturals (copy)
    local v141 = p140.Pitch or 60;
    local v142 = naturals(v141, v141 + (p140.Semis or 0));
    local v143 = p140.Family == "Vibes" and 0.045 or 0.028;
    local v144;

    if p140.Sparse then
        v143 = v143 * 2;
        v144 = {};

        for i = 1, #v142, 2 do
            table.insert(v144, v142[i]);
            local _ = i;
        end;
    else
        v144 = v142;
    end;

    local v145 = p139.Dur + math.clamp(p140.Gap or 0, 0, 0.12);
    local v146 = math.max(0, v145 * 0.85) / v143;

    while math.floor(v146) < #v144 do
        table.remove(v144, 1);
    end;

    if #v144 == 0 then
        return;
    end;

    p139.From = v145 - #v144 * v143;
    p139.To = v145;
    p139.Run = {};

    for i, v in v144 do
        table.insert(p139.Run, {
            At = p139.From + (i - 1) * v143,
            Pitch = v,
            Dur = p140.Family == "Vibes" and 0.35 or 0.12,
            Vel = 0.35 + 0.45 * i / #v144
        });
    end;

    p139.Out = {
        Dur = 0.05,
        From = p139.From
    };
end;

function u1.Plan(p147) -- Line: 541
    -- upvalues: fall (copy), keyRun (copy), gliss (copy)
    local v148 = {
        Tail = 0,
        Pre = 0,
        From = (1 / 0),
        To = (1 / 0),
        Kind = p147.Kind or "Plain",
        Dur = math.max(0.04, p147.Dur or 0.6)
    };
    local Kind = p147.Kind;

    if Kind == "Vibrato" then
        local v149 = v148.Dur * 0.35;
        v148.Depth = p147.Semis or 0.3;
        v148.From = v149;
    elseif Kind == "Bend" then
        local v150 = p147.Semis or -1;
        local v151 = v148.Dur * 0.3;
        local math_clamp_ret = math.clamp(v148.Dur * 0.4, 0.15, 0.4);
        v148.Depth = v150;
        v148.From = v151;
        v148.Len = math_clamp_ret;
    elseif Kind == "Fall" then
        fall(v148, p147, false);
    elseif Kind == "Doit" then
        fall(v148, p147, true);
    elseif Kind == "Gliss" then
        if p147.Family == "Keys" or p147.Family == "Vibes" then
            if (p147.Voices or 0) > 0 then
                keyRun(v148, p147);
            end;
        else
            gliss(v148, p147);
        end;
    end;

    if p147.LegIn then
        v148.Pre = 0.06;
        v148.In = {
            From = -0.0225,
            Dur = 0.045
        };
    elseif v148.Lead and v148.Lead > 0 then
        v148.Pre = v148.Lead;
    end;

    if p147.LegOut then
        local v152 = v148.Dur + math.max(0, p147.Gap or 0);
        v148.Out = {
            Dur = 0.045,
            From = v152 - 0.0225
        };
        v148.Tail = math.max(v148.Tail, v152 - v148.Dur + 0.0225);
    end;

    return v148;
end;

function u1.Perform(p153) -- Line: 577
    -- upvalues: fall (copy), gliss (copy)
    local math_max_ret = math.max(0, p153.Remain or 0.4);
    local v154 = p153.Spb or 0.65;
    local Kind = p153.Kind;
    local v155 = {
        Tail = 0,
        Pre = 0,
        From = 0,
        To = 0,
        Own = true,
        Kind = Kind,
        Dur = math_max_ret
    };

    if Kind == "Vibrato" then
        v155.Depth = p153.Semis or 0.3;
        v155.From = 0;

        return v155;
    end;

    if Kind == "Bend" then
        local v156 = p153.Semis or -1;
        local math_clamp_ret = math.clamp(math_max_ret * 0.6, 0.15, 0.35);
        v155.Depth = v156;
        v155.Len = math_clamp_ret;

        return v155;
    end;

    if Kind ~= "Fall" and Kind ~= "Doit" then
        if Kind == "Gliss" then
            local math_clamp_ret = math.clamp(math_max_ret, 0.1, 0.5);
            v155.Dur = math.max(0.36, math_clamp_ret);
            gliss(v155, {
                Gap = 0,
                Own = true,
                Full = true,
                Family = p153.Family,
                Semis = p153.Semis or 2,
                Spb = v154,
                Dwell = p153.Dwell
            });
            local From = v155.From;
            local v157 = math_clamp_ret >= v155.To - v155.From and 1 or math_clamp_ret / (v155.To - v155.From);

            for _, v in { v155.Pitch, v155.Gain } do
                for _, v2 in v do
                    v2[1] = (v2[1] - From) * v157;
                end;
            end;

            local v158 = (v155.To - From) * v157;
            v155.From = 0;
            v155.To = v158;
            v155.Dur = math_max_ret;
            v155.X = nil;
            v155.Jump = nil;
        end;

        return v155;
    end;

    local math_clamp_ret = math.clamp(math_max_ret, 0.3, 0.42);
    v155.Dur = 1;
    fall(v155, {
        Gap = 0,
        Seed = 1,
        Own = true,
        Family = p153.Family,
        Semis = p153.Semis,
        Spb = v154,
        Dwell = p153.Dwell
    }, Kind == "Doit");
    local From = v155.From;
    local v159 = math_clamp_ret / math.max(0.05, v155.To - v155.From);

    for _, v in { v155.Pitch, v155.Gain } do
        for _, v2 in v do
            v2[1] = math.max(0, (v2[1] - From) * v159);
        end;
    end;

    v155.From = 0;
    v155.To = math_clamp_ret;
    v155.Dur = math_clamp_ret;
    v155.Tail = 0;
    v155.X = nil;

    return v155;
end;

function u1.RunNote(p160) -- Line: 618
    return {
        Kind = "Plain",
        Tail = 0.03,
        Pre = 0,
        From = (1 / 0),
        To = (1 / 0),
        Dur = p160,
        Out = {
            Dur = 0.03,
            From = p160
        }
    };
end;

function u1.At(p161, p162, p163) -- Line: 624
    -- upvalues: curve (copy)
    local v164 = p163 or 1;
    local v165 = 0;
    local v166 = nil;
    local Kind = p161.Kind;

    if Kind == "Vibrato" then
        local v167 = p162 - p161.From;

        if v167 > 0 then
            v165 = p161.Depth * math.min(1, v167 / 0.3) * math.sin(v167 * 2 * 3.141592653589793 * 5.5);
        end;
    elseif Kind == "Bend" then
        local v168 = (p162 - p161.From) / p161.Len;

        if v168 > 0 and v168 < 1 then
            v165 = p161.Depth * math.sin(v168 * 3.141592653589793);
        end;
    elseif p161.Pitch and (not p161.Jump or v164 ~= 1) then
        v165 = curve(p161.Pitch, p162);
    end;

    if p161.Gain then
        v166 = curve(p161.Gain, p162);
    end;

    if p161.In or p161.Out then
        v166 = v166 or 1;

        if p161.In then
            local v169 = 1.5707963267948966 * math.clamp((p162 - p161.In.From) / p161.In.Dur, 0, 1);
            v166 = v166 * math.sin(v169);
        end;

        if p161.Out then
            local v170 = 1.5707963267948966 * math.clamp((p162 - p161.Out.From) / p161.Out.Dur, 0, 1);
            v166 = v166 * math.cos(v170);
        end;
    end;

    local X = p161.X;

    if X then
        v166 = v166 or 1;
        local v171 = X[v164 - 1];

        if v171 then
            v165 = v165 - v171.S;
            local v172 = 1.5707963267948966 * math.clamp((p162 - v171.From) / (v171.To - v171.From), 0, 1);
            v166 = v166 * math.sin(v172);
        end;

        local v173 = X[v164];

        if v173 then
            local v174 = 1.5707963267948966 * math.clamp((p162 - v173.From) / (v173.To - v173.From), 0, 1);
            v166 = v166 * math.cos(v174);
        end;
    end;

    return v165, v166;
end;

function u1.Top(p175) -- Line: 670
    return (not p175.Reach or p175.Reach <= 0) and 0 or p175.Reach;
end;

return u1;