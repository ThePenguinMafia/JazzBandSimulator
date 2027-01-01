-- Decompiled with Potassium's decompiler.

local u1 = {
    Chair = {
        MusicDesk = true,
        Music = true,
        Sheet = true
    }
};

function u1.IsChair(p2: string) -- Line: 52
    -- upvalues: u1 (copy)
    return (u1.Chair[p2] == true or string.find(p2, "^Bench") ~= nil) and true or string.find(p2, "^Throne") ~= nil;
end;

u1.Stands = {
    SaxStand = true,
    HornStand = true,
    GuitarStand = true
};
u1.Detail = {
    String = true,
    StringBand = true,
    Fingerboard = true,
    Fretboard = true,
    Inlay = true,
    FHole = true,
    Pickguard = true,
    Pickup = true,
    Strap = true,
    WhiteKeys = true,
    BlackKey = true,
    Reed = true,
    Mouthpiece = true,
    ValveButton = true,
    Pad = true,
    Bumper = true,
    NeckScrew = true,
    NeckScrewKnob = true,
    Stick = true,
    BrushHandle = true,
    BrushWires = true,
    Mallet = true,
    Beater = true,
    Logo = true,
    Bore = true,
    Slot = true,
    BarCord = true
};
u1.Soft = {
    Rubber = true,
    Fabric = true,
    Leather = true
};
u1.TrimNames = {
    Band = true
};
u1.BodyParts = {
    Flute = {
        Crown = true,
        HeadJoint = true,
        Body = true,
        Foot = true
    }
};
u1.SparkFrom = {
    Clarinet = "LowerJoint",
    Flute = "Body"
};

function u1.Role(p3: table) -- Line: 77
    -- upvalues: u1 (copy)
    local Name = p3.Name;

    if p3.Primary or p3.Transparency >= 1 then
        return "skip";
    end;

    if u1.IsChair(Name) or string.find(Name, "^Amp") then
        return "skip";
    end;

    if p3.Group and u1.Stands[p3.Group] then
        return "skip";
    end;

    if p3.FinishAttr then
        return "trim";
    end;

    if u1.Detail[Name] or (u1.Soft[p3.Material] or (string.find(Name, "Head$") or string.find(Name, "Pearl", 1, true))) then
        return "detail";
    end;

    local v4 = p3.Inst and u1.BodyParts[p3.Inst];

    return v4 and v4[Name] and "body" or ((p3.Material == "Metal" or u1.TrimNames[Name]) and "trim" or "body");
end;

function u1.Sets(p5: table, p6: string?, p7: boolean?) -- Line: 107
    -- upvalues: u1 (copy)
    local v8 = {
        Bodied = false,
        Main = {},
        Detail = {},
        Trim = {}
    };

    for i, v in p5 do
        local v9 = u1.Role(v);

        if v9 ~= "skip" then
            local v10 = 0;

            while true do
                if v10 == 0 then
                    v10 = -1;

                    if p6 == "Ghost" then
                        v10 = 1;
                        continue;
                    end;

                    if not p7 and v9 ~= "detail" then
                        table.insert(v8.Main, i);
                        v10 = 2;
                        continue;
                    end;

                    table.insert(v8.Detail, i);
                    v10 = 3;
                    continue;
                elseif v10 == 1 then
                    v10 = -1;
                    table.insert(v8.Main, i);
                    v10 = 2;
                    continue;
                elseif v10 == 2 then
                    v10 = -1;

                    if v9 == "trim" then
                        v8.Trim[i] = true;
                    elseif v9 == "body" then
                        v8.Bodied = true;
                    end;

                    v10 = 3;
                    continue;
                elseif v10 == 3 then
                    v10 = -1;
                    break;
                else
                    break;
                end;
            end;
        end;
    end;

    return v8;
end;

function u1.Rgb(p11: string?) -- Line: 133
    if type(p11) ~= "string" then
        return nil, nil, nil;
    end;

    local string_match_ret = string.match(p11, "^#?(%x%x%x%x%x%x)$");

    if not string_match_ret then
        return nil, nil, nil;
    end;

    local string_sub_ret = string.sub(string_match_ret, 1, 2);
    local v12 = tonumber(string_sub_ret, 16) / 255;
    local string_sub_ret2 = string.sub(string_match_ret, 3, 4);
    local v13 = tonumber(string_sub_ret2, 16) / 255;
    local string_sub_ret3 = string.sub(string_match_ret, 5, 6);

    return v12, v13, tonumber(string_sub_ret3, 16) / 255;
end;

local function toHSV(p14: number, p15: number, p16: number) -- Line: 144
    local math_max_ret = math.max(p14, p15, p16);
    local v17 = math_max_ret - math.min(p14, p15, p16);
    local v18;

    if v17 > 0 then
        local v19;

        if math_max_ret == p14 then
            v19 = (p15 - p16) / v17 % 6;
        elseif math_max_ret == p15 then
            v19 = (p16 - p14) / v17 + 2;
        else
            v19 = (p14 - p15) / v17 + 4;
        end;

        v18 = v19 / 6;
    else
        v18 = 0;
    end;

    return v18, math_max_ret <= 0 and 0 or v17 / math_max_ret, math_max_ret;
end;

local function fromHSV(p20: number, p21: number, p22: number) -- Line: 161
    local v23 = p20 % 1 * 6;
    local math_floor_ret = math.floor(v23);
    local v24 = v23 - math_floor_ret;
    local v25 = p22 * (1 - p21);
    local v26 = p22 * (1 - v24 * p21);
    local v27 = p22 * (1 - (1 - v24) * p21);

    if math_floor_ret == 0 then
        return p22, v27, v25;
    end;

    if math_floor_ret == 1 then
        return v26, p22, v25;
    end;

    if math_floor_ret == 2 then
        return v25, p22, v27;
    end;

    if math_floor_ret == 3 then
        return v25, v26, p22;
    end;

    if math_floor_ret == 4 then
        return v27, v25, p22;
    end;

    return p22, v25, v26;
end;

u1.LightAbove = 0.45;
u1.LightShade = {
    Sat = 0.45,
    ToWhite = 0.6
};
u1.DarkShade = {
    Value = 0.4
};
u1.RainbowBases = { "#C8C8D0", "#3A3A44" };

function u1.Luminance(p28: number, p29: number, p30: number) -- Line: 187
    return p28 * 0.2126 + p29 * 0.7152 + p30 * 0.0722;
end;

function u1.Lighter(p31: number, p32: number, p33: number) -- Line: 191
    -- upvalues: fromHSV (copy), u1 (copy)
    local math_max_ret = math.max(p31, p32, p33);
    local v34 = math_max_ret - math.min(p31, p32, p33);
    local v35;

    if v34 > 0 then
        local v36;

        if math_max_ret == p31 then
            v36 = (p32 - p33) / v34 % 6;
        elseif math_max_ret == p32 then
            v36 = (p33 - p31) / v34 + 2;
        else
            v36 = (p31 - p32) / v34 + 4;
        end;

        v35 = v36 / 6;
    else
        v35 = 0;
    end;

    return fromHSV(v35, (math_max_ret <= 0 and 0 or v34 / math_max_ret) * u1.LightShade.Sat, math_max_ret + (1 - math_max_ret) * u1.LightShade.ToWhite);
end;

function u1.Darker(p37: number, p38: number, p39: number) -- Line: 196
    -- upvalues: fromHSV (copy), u1 (copy)
    local math_max_ret = math.max(p37, p38, p39);
    local v40 = math_max_ret - math.min(p37, p38, p39);
    local v41;

    if v40 > 0 then
        local v42;

        if math_max_ret == p37 then
            v42 = (p38 - p39) / v40 % 6;
        elseif math_max_ret == p38 then
            v42 = (p39 - p37) / v40 + 2;
        else
            v42 = (p37 - p38) / v40 + 4;
        end;

        v41 = v42 / 6;
    else
        v41 = 0;
    end;

    return fromHSV(v41, math_max_ret <= 0 and 0 or v40 / math_max_ret, math_max_ret * u1.DarkShade.Value);
end;

function u1.Bases(p43) -- Line: 203
    -- upvalues: u1 (copy)
    if type(p43) == "table" and p43.Effect == "Rainbow" then
        return u1.RainbowBases[1], u1.RainbowBases[2];
    end;

    local v44 = type(p43) == "table" and (type(p43.Colors) == "table" and p43.Colors) or {};
    local v45 = type(v44[1]) ~= "string" and "#FFFFFF" or v44[1];
    local v46;

    if type(v44[2]) == "string" then
        v46 = v44[2];
    else
        v46 = v45;
    end;

    return v46, v45;
end;

function u1.DetailColor(p47: any, p48: number, p49: number, p50: number) -- Line: 214
    -- upvalues: u1 (copy)
    local v51, v52 = u1.Bases(p47);

    if u1.Luminance(p48, p49, p50) >= u1.LightAbove then
        local v53, v54, v55 = u1.Rgb(v51);

        return u1.Lighter(v53 or 1, v54 or 1, v55 or 1);
    end;

    local v56, v57, v58 = u1.Rgb(v52);

    return u1.Darker(v56 or 0, v57 or 0, v58 or 0);
end;

return u1;