-- Decompiled with Potassium's decompiler.

local u1 = {
    Enabled = true,
    Caps = {
        FrontLo = -10,
        FrontHi = 120,
        PitchLo = -70,
        PitchHi = 120,
        Roll = 60,
        Twist = 35,
        Blend = 8,
        PressFrom = 60,
        PressTo = 80,
        Press = 3,
        Eps = 0.25,
        Far = 140,
        FarLow = 90,
        HalfLow = 40,
        FarEvery = 8,
        Margin = 0.2,
        Reach = 2,
        SkinScale = { 0.98, 1.02 },
        RigidScale = { 0.6, 1.8 }
    },
    BoneNames = {
        Root = "JBS_SkirtRoot",
        Hip = "JBS_SkirtHip",
        F = "JBS_SkirtF",
        B = "JBS_SkirtB",
        L = "JBS_SkirtL",
        R = "JBS_SkirtR"
    },
    Driven = { "F", "B", "L", "R" },
    ClubLower = { 1.991, 0.401, 1.004 },
    ClubLeg = { 0.993, 1.363, 0.973 },
    Pieces = { "Bodice", "Belt", "DressWaist", "DressSkirt", "SleeveUpper_L", "SleeveUpper_R", "SleeveLower_L", "SleeveLower_R" },
    Required = {
        Bodice = true,
        DressWaist = true,
        DressSkirt = true
    },
    Zones = {
        Bodice = { "Fabric", "Trim" },
        Belt = { "Belt", "Buckle" },
        DressWaist = { "Fabric", "Piping" },
        DressSkirt = { "Fabric", "Hem" },
        SleeveUpper_L = { "Sleeves" },
        SleeveUpper_R = { "Sleeves" },
        SleeveLower_L = { "Sleeves", "Cuffs" },
        SleeveLower_R = { "Sleeves", "Cuffs" }
    },
    Cloth = {
        Bodice = true,
        DressWaist = true,
        DressSkirt = true,
        SleeveUpper_L = true,
        SleeveUpper_R = true,
        SleeveLower_L = true,
        SleeveLower_R = true
    },
    SkirtPieces = { "DressWaist", "DressSkirt" },
    KitZones = {
        DressWaist = { "Main", "Buttons" },
        DressSkirt = { "Main", "Cuff" }
    },
    Keys = { "Fabric", "Sleeves", "Trim", "Belt", "Buckle", "Piping", "Hem", "Cuffs", "Tights", "Shoes" },
    ZoneB = {
        Trim = true,
        Buckle = true,
        Piping = true,
        Hem = true,
        Cuffs = true
    }
};
local u2 = {};

for _, v in u1.Keys do
    u2[v] = true;
end;

local u3 = {
    Sleeve = "Sleeves",
    Cuff = "Cuffs",
    HemBand = "Hem",
    Pants = "Tights",
    Shoe = "Shoes"
};
u1.Palette = {
    Outfit_Charcoal = {
        Fabric = "#232326",
        Sleeves = "#232326",
        Trim = "#3A3A3E",
        Belt = "#111113",
        Buckle = "#C8CCD2",
        Piping = "#F1E3CB",
        Hem = "#F7F3EA",
        Cuffs = "#F7F3EA",
        Tights = "#232326",
        Shoes = "#151517"
    },
    Outfit_Cream = {
        Fabric = "#F1E3CB",
        Sleeves = "#F1E3CB",
        Trim = "#171719",
        Belt = "#171719",
        Buckle = "#C9A45C",
        Piping = "#A3202E",
        Hem = "#171719",
        Cuffs = "#F7F3EA",
        Tights = "#171719",
        Shoes = "#151517"
    },
    Outfit_Burgundy = {
        Fabric = "#581C2B",
        Sleeves = "#581C2B",
        Trim = "#171719",
        Belt = "#171719",
        Buckle = "#C9A45C",
        Piping = "#C9A45C",
        Hem = "#F1E3CB",
        Cuffs = "#F1E3CB",
        Tights = "#171719",
        Shoes = "#151517"
    },
    Outfit_Emerald = {
        Fabric = "#24463D",
        Sleeves = "#24463D",
        Trim = "#F1E3CB",
        Belt = "#171719",
        Buckle = "#C9A45C",
        Piping = "#C9A45C",
        Hem = "#F1E3CB",
        Cuffs = "#F1E3CB",
        Tights = "#171719",
        Shoes = "#151517"
    },
    Outfit_Walnut = {
        Fabric = "#38251D",
        Sleeves = "#F1E3CB",
        Trim = "#F1E3CB",
        Belt = "#2A1C16",
        Buckle = "#F2B66D",
        Piping = "#F2B66D",
        Hem = "#F1E3CB",
        Cuffs = "#38251D",
        Tights = "#2A1C16",
        Shoes = "#4A2E1E"
    },
    Outfit_SkyBlue = {
        Fabric = "#5FA8DC",
        Sleeves = "#5FA8DC",
        Trim = "#3B7CB0",
        Belt = "#16324A",
        Buckle = "#E8EDF2",
        Piping = "#FFFFFF",
        Hem = "#F7F3EA",
        Cuffs = "#F7F3EA",
        Tights = "#171719",
        Shoes = "#151517",
        Variant = "Stripes"
    },
    Outfit_Rainbow = {
        Fabric = "#D8577A",
        Sleeves = "#D8577A",
        Trim = "#111113",
        Belt = "#111113",
        Buckle = "#F7F3EA",
        Piping = "#F7F3EA",
        Hem = "#F7F3EA",
        Cuffs = "#F7F3EA",
        Tights = "#171719",
        Shoes = "#151517"
    },
    Outfit_Lava = {
        Fabric = "#2C1C80",
        Sleeves = "#2C1C80",
        Trim = "#0E0A2E",
        Belt = "#0E0A2E",
        Buckle = "#F4BE5C",
        Piping = "#F4BE5C",
        Hem = "#E4DEFF",
        Cuffs = "#E4DEFF",
        Tights = "#2C1C80",
        Shoes = "#0E0A2A",
        Variant = "Stardust"
    },
    Outfit_Diamond = {
        Fabric = "#1C5FCC",
        Sleeves = "#1C5FCC",
        Trim = "#C9DDFF",
        Belt = "#0E2F78",
        Buckle = "#BCD4FF",
        Piping = "#BCD4FF",
        Hem = "#EAF6FF",
        Cuffs = "#EAF6FF",
        Tights = "#1C5FCC",
        Shoes = "#0E2F78",
        Variant = "Neon"
    }
};
u1.Glow = {
    Strength = 1.5,
    Low = 0.4,
    High = 1,
    Phases = 7,
    Speed = 1.3
};
u1.LineAt = {
    Bodice = 0.1,
    Belt = 0.25,
    SleeveUpper_L = 0.3,
    SleeveUpper_R = 0.3,
    DressWaist = 0.4,
    SleeveLower_L = 0.5,
    SleeveLower_R = 0.5,
    DressSkirt = 0.6
};

local function hexOr(p4: any, p5: string) -- Line: 114
    if type(p4) == "string" and string.match(p4, "^#%x%x%x%x%x%x$") then
        return p4;
    end;

    return p5;
end;

function u1.Key(p6) -- Line: 122
    -- upvalues: u3 (copy), u2 (copy)
    if type(p6) ~= "string" then
        return nil;
    end;

    local v7 = u3[p6] or p6;

    if u2[v7] then
        return v7;
    end;

    return nil;
end;

function u1.ZoneOf(p8: string, p9: any, p10: any) -- Line: 131
    -- upvalues: u1 (copy)
    local v11 = u1.Zones[p8];
    local v12 = u1.Key(p9) or (v11 and (v11[1] or "Fabric") or "Fabric");
    local v13 = u1.Key(p10);

    if v13 then
        v11 = v13;
    elseif v11 then
        v11 = v11[2];
    end;

    return v12, v11;
end;

function u1.Derive(p14) -- Line: 139
    local v15 = (type(p14) ~= "table" or type(p14.Colors) ~= "table") and {} or p14.Colors;
    local v16 = v15[1];
    local v17 = (type(v16) ~= "string" or not string.match(v16, "^#%x%x%x%x%x%x$")) and "#232326" or v16;
    local v18 = v15[2];
    local v19 = (type(v18) ~= "string" or not string.match(v18, "^#%x%x%x%x%x%x$")) and "#F1E3CB" or v18;

    return {
        Belt = "#171719",
        Buckle = "#C9A45C",
        Shoes = "#151517",
        Fabric = v17,
        Sleeves = v17,
        Trim = v19,
        Piping = v19,
        Hem = v19,
        Cuffs = v19,
        Tights = v17
    };
end;

function u1.Variant(p20) -- Line: 146
    -- upvalues: u1 (copy)
    if type(p20) ~= "table" then
        return nil;
    end;

    local v21 = u1.Palette[p20.Id];

    if v21 then
        return v21.Variant;
    end;

    if p20.Effect == "Stardust" or p20.Effect == "Neon" then
        return p20.Effect;
    end;

    return p20.Stripes and "Stripes" or nil;
end;

function u1.Colors(p22: any, p23: any, p24: boolean?) -- Line: 163
    -- upvalues: u1 (copy)
    local v25 = u1.Palette[p22] or u1.Derive(p23);
    local v26 = {};

    for _, v in u1.Keys do
        local v27;

        if p24 and u1.ZoneB[v] then
            v27 = "#FFFFFF";
        else
            local v28 = v25[v];
            v27 = (type(v28) ~= "string" or not string.match(v28, "^#%x%x%x%x%x%x$")) and "#808080" or v28;
        end;

        v26[v] = v27;
    end;

    return v26;
end;

local function range(p29) -- Line: 173
    if type(p29) == "number" then
        return p29, p29;
    end;

    if type(p29) == "table" and (type(p29[1]) == "number" and type(p29[2]) == "number") then
        return p29[1], p29[2];
    end;

    return nil, nil;
end;

function u1.ScaleOk(p30: any, p31: boolean?) -- Line: 183
    -- upvalues: u1 (copy)
    local v32;

    if type(p30) == "number" then
        v32 = p30;
    elseif type(p30) == "table" and (type(p30[1]) == "number" and type(p30[2]) == "number") then
        v32 = p30[1];
        p30 = p30[2];
    else
        v32 = nil;
        p30 = nil;
    end;

    if v32 == nil or p30 == nil then
        return false;
    end;

    local v33;

    if p31 then
        v33 = u1.Caps.SkinScale;
    else
        v33 = u1.Caps.RigidScale;
    end;

    local v34;

    if v33[1] <= v32 then
        v34 = p30 <= v33[2];
    else
        v34 = false;
    end;

    return v34;
end;

function u1.Plan(p35) -- Line: 202
    -- upvalues: u1 (copy)
    if type(p35) ~= "table" or (p35.lite or p35.cut ~= "Dress") then
        return "Suit";
    end;

    if p35.r6 then
        return "PartSkirt";
    end;

    if p35.kRigid ~= nil and not u1.ScaleOk(p35.kRigid, false) then
        return "PartSkirt";
    end;

    local v36;

    if u1.Enabled == true then
        v36 = u1.ScaleOk(p35.kSkirt, true);
    else
        v36 = false;
    end;

    return p35.kitMesh and (p35.kitDress and (not p35.kitSkinned or v36) and "KitDress" or (p35.generic and v36 and "KitJacketGenericSkirt" or "PartSkirt")) or (p35.generic and v36 and "Generic" or "PartSkirt");
end;

function u1.Far(p37: number, p38: boolean?) -- Line: 225
    -- upvalues: u1 (copy)
    local Caps = u1.Caps;
    local v39;

    if p38 then
        v39 = Caps.FarLow;
    else
        v39 = Caps.Far;
    end;

    return v39 < p37;
end;

function u1.Every(p40: number, p41: boolean, p42: boolean?, p43: boolean?) -- Line: 236
    -- upvalues: u1 (copy)
    if p43 then
        return 1;
    end;

    local Caps = u1.Caps;

    return not u1.Far(p40, p42) and (p41 and (p42 and Caps.HalfLow < p40 and 2 or 1) or 0) or Caps.FarEvery;
end;

function u1.OnScreen(p44: number, p45: number, p46: number, p47: number, p48: number, p49: number) -- Line: 261
    -- upvalues: u1 (copy)
    local Caps = u1.Caps;

    if p46 <= -Caps.Reach then
        return false;
    end;

    if p46 < Caps.Reach or (p47 <= 0 or p48 <= 0) then
        return true;
    end;

    local math_max_ret = math.max(p49, 0.001);
    local v50 = p48 / 2 / (p46 * math_max_ret);
    local v51 = math_max_ret * p47 / p48;
    local v52 = p47 * Caps.Margin;
    local v53 = Caps.Reach * math.sqrt(v51 * v51 + 1) * v50;
    local math_max_ret2 = math.max(v52, v53);
    local v54 = p48 * Caps.Margin;
    local v55 = Caps.Reach * math.sqrt(math_max_ret * math_max_ret + 1) * v50;
    local math_max_ret3 = math.max(v54, v55);
    local v56;

    if -math_max_ret2 <= p44 and (p44 <= p47 + math_max_ret2 and -math_max_ret3 <= p45) then
        v56 = p45 <= p48 + math_max_ret3;
    else
        v56 = false;
    end;

    return v56;
end;

function u1.Changed(p57: table?, p58: table, p59: number?) -- Line: 279
    -- upvalues: u1 (copy)
    if type(p57) ~= "table" then
        return true;
    end;

    local v60 = p59 or u1.Caps.Eps;

    for i, v in p58 do
        local v61 = p57[i];

        if v61 == nil or v60 < math.abs(v - v61) then
            return true;
        end;
    end;

    return false;
end;

local math_rad = math.rad;
local math_deg = math.deg;
local math_sin = math.sin;
local math_cos = math.cos;
local math_sqrt = math.sqrt;
local math_atan2 = math.atan2;

local function clamp(p62: number, p63: number, p64: number) -- Line: 297
    if p62 < p63 then
        return p63;
    end;

    if p64 < p62 then
        return p64;
    end;

    return p62;
end;

local function asin(p65: number) -- Line: 301
    -- upvalues: math_sqrt (copy), math_atan2 (copy)
    local v66 = p65 < -1 and -1 or (p65 > 1 and 1 or p65);

    return math_atan2(v66, (math_sqrt(1 - v66 * v66)));
end;

function u1.Smooth(p67: number, p68: number, p69: number) -- Line: 306
    local v70 = (p69 - p67) / (p68 - p67);
    local v71 = v70 < 0 and 0 or (v70 > 1 and 1 or v70);

    return v71 * v71 * (3 - v71 * 2);
end;

function u1.Pitch(p72: number, p73: number) -- Line: 312
    -- upvalues: math_atan2 (copy), math_deg (copy)
    return math_deg((math_atan2(p73, p72)));
end;

function u1.Roll(p74: number, p75: number) -- Line: 317
    -- upvalues: math_sqrt (copy), math_atan2 (copy), math_deg (copy)
    local v76 = -p74;
    local v77 = v76 < -1 and -1 or (v76 > 1 and 1 or v76);

    return p75 * math_deg((math_atan2(v77, (math_sqrt(1 - v77 * v77)))));
end;

function u1.FrontWeight(p78: number, p79: number) -- Line: 322
    -- upvalues: u1 (copy)
    local Blend = u1.Caps.Blend;

    return u1.Smooth(-Blend, Blend, p78 - p79);
end;

local function qmul(p80: number, p81: number, p82: number, p83: number, p84: number, p85: number, p86: number, p87: number) -- Line: 327
    return p80 * p84 - p81 * p85 - p82 * p86 - p83 * p87, p80 * p85 + p81 * p84 + p82 * p87 - p83 * p86, p80 * p86 - p81 * p87 + p82 * p84 + p83 * p85, p80 * p87 + p81 * p86 - p82 * p85 + p83 * p84;
end;

local function quat(p88: number, p89: number, p90: number) -- Line: 332
    -- upvalues: math_rad (copy), math_cos (copy), math_sin (copy), qmul (copy)
    local v91 = math_rad(p88) / 2;
    local v92 = math_rad(p89) / 2;
    local v93 = math_rad(p90) / 2;
    local v94 = math_cos(v91);
    local v95 = math_sin(v91);
    local v96 = math_cos(v92);
    local v97 = math_sin(v92);

    return qmul(v94 * v96 - v95 * 0 - 0 - v97 * 0, v94 * 0 + v95 * v96 + v97 * 0 - 0, v94 * 0 - v95 * v97 + v96 * 0 + 0, v94 * v97 + v95 * 0 - 0 + v96 * 0, math_cos(v93), 0, math_sin(v93), 0);
end;

local function fromMatrix(p98: number, p99: number, p100: number, p101: number, p102: number, p103: number, p104: number) -- Line: 340
    -- upvalues: math_sqrt (copy), math_atan2 (copy), math_deg (copy)
    local v105 = -p99;
    local v106 = v105 < -1 and -1 or (v105 > 1 and 1 or v105);
    local v107 = math_sqrt(1 - v106 * v106);

    if v107 < 1e-6 then
        return math_deg((math_atan2(p103 * v106, p101 * v106))), math_deg((math_atan2(v106, 0))), 0;
    end;

    return math_deg((math_atan2(p104, p102))), math_deg((math_atan2(v106, v107))), math_deg((math_atan2(p100, p98)));
end;

local function anglesOf(p108: number, p109: number, p110: number, p111: number) -- Line: 349
    -- upvalues: fromMatrix (copy)
    return fromMatrix(1 - (p110 * p110 + p111 * p111) * 2, (p109 * p110 - p108 * p111) * 2, (p109 * p111 + p108 * p110) * 2, (p109 * p110 + p108 * p111) * 2, 1 - (p109 * p109 + p111 * p111) * 2, (p109 * p111 - p108 * p110) * 2, (p110 * p111 + p108 * p109) * 2);
end;

local function slerp(p112: number, p113: number, p114: number, p115: number, p116: number, p117: number, p118: number, p119: number, p120: number) -- Line: 353
    -- upvalues: math_sqrt (copy), math_atan2 (copy), math_sin (copy)
    local v121 = p112 * p116 + p113 * p117 + p114 * p118 + p115 * p119;

    if v121 < 0 then
        p116 = -p116;
        p117 = -p117;
        p118 = -p118;
        p119 = -p119;
        v121 = -v121;
    end;

    local v122 = 1 - p120;

    if v121 < 0.9995 then
        local v123 = math_atan2(math_sqrt(1 - v121 * v121), v121);
        local v124 = math_sin(v123);
        v122 = math_sin((1 - p120) * v123) / v124;
        p120 = math_sin(p120 * v123) / v124;
    end;

    local v125 = v122 * p112 + p120 * p116;
    local v126 = v122 * p113 + p120 * p117;
    local v127 = v122 * p114 + p120 * p118;
    local v128 = v122 * p115 + p120 * p119;
    local v129 = math_sqrt(v125 * v125 + v126 * v126 + v127 * v127 + v128 * v128);

    return v125 / v129, v126 / v129, v127 / v129, v128 / v129;
end;

u1.Quat = quat;
u1.AnglesOf = anglesOf;
u1.Slerp = slerp;

function u1.QuatOf(p130: number, p131: number, p132: number, p133: number, p134: number, p135: number, p136: number, p137: number, p138: number) -- Line: 375
    -- upvalues: math_sqrt (copy)
    local v139 = p130 + p134 + p138;
    local v140, v141, v142, v143;

    if v139 > 0 then
        local v144 = math_sqrt(v139 + 1) * 2;
        v140 = v144 / 4;
        v141 = (p137 - p135) / v144;
        v142 = (p132 - p136) / v144;
        v143 = (p133 - p131) / v144;
    elseif p134 < p130 and p138 < p130 then
        local v145 = math_sqrt(p130 + 1 - p134 - p138) * 2;
        v140 = (p137 - p135) / v145;
        v141 = v145 / 4;
        v142 = (p131 + p133) / v145;
        v143 = (p132 + p136) / v145;
    elseif p138 < p134 then
        local v146 = math_sqrt(p134 + 1 - p130 - p138) * 2;
        v140 = (p132 - p136) / v146;
        v141 = (p131 + p133) / v146;
        v142 = v146 / 4;
        v143 = (p135 + p137) / v146;
    else
        local v147 = math_sqrt(p138 + 1 - p130 - p134) * 2;
        v140 = (p133 - p131) / v147;
        v141 = (p132 + p136) / v147;
        v142 = (p135 + p137) / v147;
        v143 = v147 / 4;
    end;

    local v148 = math_sqrt(v140 * v140 + v141 * v141 + v142 * v142 + v143 * v143);

    return v140 / v148, v141 / v148, v142 / v148, v143 / v148;
end;

function u1.Conjugate(p149: number, p150: number, p151: number, p152: number, p153: number, p154: number, p155: number, p156: number) -- Line: 402
    -- upvalues: qmul (copy)
    local v157, v158, v159, v160 = qmul(p149, -p150, -p151, -p152, p153, p154, p155, p156);

    return qmul(v157, v158, v159, v160, p149, p150, p151, p152);
end;

local function frameOf(p161: number, p162: number, p163: number) -- Line: 408
    return p163 * p161, -p163 * p162;
end;

function u1.Angles(p164: number, p165: number, p166: number, p167: number, p168: number, p169: number, p170: number, p171: number, p172: number, p173: number) -- Line: 414
    -- upvalues: fromMatrix (copy)
    local v174, v175, v176 = fromMatrix(p165, p166, p167, p168, p169, p171, p172);

    return v174, p164 * v175, -p164 * v176;
end;

function u1.NewOut() -- Line: 420
    local function bone() -- Line: 421
        return {
            W = 1,
            X = 0,
            Y = 0,
            Z = 0,
            Pitch = 0,
            Roll = 0,
            Twist = 0
        };
    end;

    return {
        Press = 0,
        W = 0.5,
        F = {
            W = 1,
            X = 0,
            Y = 0,
            Z = 0,
            Pitch = 0,
            Roll = 0,
            Twist = 0
        },
        B = {
            W = 1,
            X = 0,
            Y = 0,
            Z = 0,
            Pitch = 0,
            Roll = 0,
            Twist = 0
        },
        L = {
            W = 1,
            X = 0,
            Y = 0,
            Z = 0,
            Pitch = 0,
            Roll = 0,
            Twist = 0
        },
        R = {
            W = 1,
            X = 0,
            Y = 0,
            Z = 0,
            Pitch = 0,
            Roll = 0,
            Twist = 0
        }
    };
end;

local function put(p177: any, p178: number, p179: number, p180: number, p181: number, p182: number, p183: number, p184: number) -- Line: 427
    p177.W = p178;
    p177.X = p179;
    p177.Y = p180;
    p177.Z = p181;
    p177.Pitch = p182;
    p177.Roll = p183;
    p177.Twist = p184;
end;

local function capped(p185: any, p186: number, p187: number, p188: number, p189: number, p190: number, p191: number, p192: number, p193: number, p194: number) -- Line: 432
    -- upvalues: u1 (copy), quat (copy)
    local Caps = u1.Caps;

    if p190 < p193 then
        p194 = p193;
    elseif p194 >= p190 then
        p194 = p190;
    end;

    local v195 = -Caps.Roll;
    local Roll = Caps.Roll;

    if p191 < v195 then
        Roll = v195;
    elseif Roll >= p191 then
        Roll = p191;
    end;

    local v196 = -Caps.Twist;
    local Twist = Caps.Twist;

    if p192 < v196 then
        Twist = v196;
    elseif Twist >= p192 then
        Twist = p192;
    end;

    if p194 ~= p190 or (Roll ~= p191 or Twist ~= p192) then
        p186, p187, p188, p189 = quat(p194, Roll, Twist);
    end;

    p185.W = p186;
    p185.X = p187;
    p185.Y = p188;
    p185.Z = p189;
    p185.Pitch = p194;
    p185.Roll = Roll;
    p185.Twist = Twist;
end;

function u1.Bones(p197: number, p198: number, p199: number, p200: number, p201: number, p202: number, p203: any) -- Line: 444
    -- upvalues: u1 (copy), quat (copy), slerp (copy), anglesOf (copy), capped (copy), math_rad (copy), qmul (copy), math_cos (copy), math_sin (copy)
    local v204 = p203 or u1.NewOut();
    local Caps = u1.Caps;
    local v205 = p198 * -1;
    local v206 = p199 * 1;
    local v207 = p201 * 1;
    local v208 = p202 * -1;
    local v209, v210, v211, v212 = quat(p197, v205, v206);
    local v213, v214, v215, v216 = quat(p200, v207, v208);
    local v217 = u1.FrontWeight(p197, p200);
    v204.W = v217;
    local v218, v219, v220, v221 = slerp(v213, v214, v215, v216, v209, v210, v211, v212, v217);
    local v222, v223, v224 = anglesOf(v218, v219, v220, v221);
    capped(v204.F, v218, v219, v220, v221, v222, v223, v224, Caps.FrontLo, Caps.FrontHi);
    local v225 = Caps.Press * u1.Smooth(Caps.PressFrom, Caps.PressTo, (math.min(p197, p200)));
    v204.Press = v225;

    if v225 > 0 then
        local v226 = math_rad(-v225) / 2;
        local F = v204.F;
        local v227, v228, v229, v230 = qmul(math_cos(v226), math_sin(v226), 0, 0, F.W, F.X, F.Y, F.Z);
        local v231, v232, v233 = anglesOf(v227, v228, v229, v230);
        F.W = v227;
        F.X = v228;
        F.Y = v229;
        F.Z = v230;
        F.Pitch = v231;
        F.Roll = v232;
        F.Twist = v233;
    end;

    local v234, v235, v236, v237 = slerp(v209, v210, v211, v212, v213, v214, v215, v216, v217);
    local v238, v239, v240 = anglesOf(v234, v235, v236, v237);
    capped(v204.B, v234, v235, v236, v237, v238, v239, v240, Caps.PitchLo, Caps.PitchHi);
    capped(v204.L, v209, v210, v211, v212, p197, v205, v206, Caps.PitchLo, Caps.PitchHi);
    capped(v204.R, v213, v214, v215, v216, p200, v207, v208, Caps.PitchLo, Caps.PitchHi);

    return v204;
end;

return u1;