-- Decompiled with Potassium's decompiler.

local u2 = {
    Attribute = function(p1: string) -- Line: 11, Name: Attribute
        return "JBS_Left_" .. p1;
    end
};

local function commas(p3: number) -- Line: 16
    local string_reverse = string.reverse;
    local string_gsub = string.gsub;
    local string_reverse2 = string.reverse;
    local math_floor_ret = math.floor(p3);
    local v4 = string_reverse((string_gsub(string_reverse2((tostring(math_floor_ret))), "(%d%d%d)", "%1,")));

    return string.gsub(v4, "^,", "");
end;

function u2.Limited(p5) -- Line: 22
    local v6;

    if type(p5) == "table" then
        v6 = type(p5.Supply) == "number";
    else
        v6 = false;
    end;

    return v6;
end;

function u2.State(p7, p8) -- Line: 27
    -- upvalues: u2 (copy)
    return u2.Limited(p7) and (type(p8) == "number" and (p8 == p8 and (p8 >= 0 and p7.Supply >= p8))) and (p8 == 0 and "Out" or "Open") or "Unknown";
end;

function u2.Edition(p9) -- Line: 35
    -- upvalues: commas (copy)
    return "1 of " .. commas(p9.Supply);
end;

function u2.Words(p10: any, p11: any, p12: boolean?) -- Line: 40
    -- upvalues: u2 (copy), commas (copy)
    local v13 = u2.State(p10, p11);

    if v13 == "Unknown" then
        return p12 and "Checking..." or "Checking how many are left...";
    end;

    if v13 == "Out" then
        return "Sold out";
    end;

    if p12 then
        return commas(p11) .. " left";
    end;

    return commas(p11) .. " of " .. commas(p10.Supply) .. " left";
end;

function u2.Read(p14) -- Line: 51
    -- upvalues: u2 (copy)
    if not u2.Limited(p14) then
        return "Unknown", nil;
    end;

    local Attribute = game:GetService("ReplicatedStorage").JBS:GetAttribute(u2.Attribute(p14.Key));
    local v15 = u2.State(p14, Attribute);

    if v15 == "Unknown" then
        return v15, nil;
    end;

    return v15, Attribute;
end;

return u2;