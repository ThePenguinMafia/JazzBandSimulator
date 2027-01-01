-- Decompiled with Potassium's decompiler.

local u6 = {
    Default = "Suit",
    List = { "Suit", "Dress" },
    Names = {
        Waist = "DressWaist",
        Panel = "SkirtPanel",
        Trim = "HemTrim"
    },

    Valid = function(p1) -- Line: 32, Name: Valid
        return p1 == "Suit" and true or p1 == "Dress";
    end,

    Of = function(p2) -- Line: 36, Name: Of
        return p2 == "Dress" and "Dress" or "Suit";
    end,

    Replaced = function(p3) -- Line: 41, Name: Replaced
        local v4 = type(p3) ~= "string" and "Jacket,Skirt" or p3;
        local v5 = {};

        for i in string.gmatch(v4, "[^,%s]+") do
            v5[i] = true;
        end;

        return v5;
    end
};

function u6.MeshPlan(p7: table, p8: boolean, p9: any, p10: any, p11: boolean?) -- Line: 55
    -- upvalues: u6 (copy)
    local v12 = u6.Of(p10) == "Dress";
    local v13 = not v12 and {} or (not p8 and {
        Skirt = true
    } or u6.Replaced(p9));
    local v14 = {};

    for _, v in p7 do
        if not v13[v] then
            v14[v] = true;
        end;
    end;

    local v15 = p11 == true;
    local v16 = {
        Keep = v14,
        Dress = v12 and p8
    };
    local v17;

    if v12 then
        v17 = not p8 and v15;
    else
        v17 = v12;
    end;

    v16.GenericSkirt = v17;
    v16.PartSkirt = v12 and not p8 and not v15;

    return v16;
end;

local function box(p18: number, p19: number, p20: number, p21: number, p22: number, p23: number) -- Line: 71
    return {
        Size = { p19 - p18, p21 - p20, p23 - p22 },
        At = { (p18 + p19) / 2, (p20 + p21) / 2, (p22 + p23) / 2 }
    };
end;

function u6.Waist(p24: table, p25: number, p26: number) -- Line: 82
    -- upvalues: box (copy)
    local v27 = p24[1] / 2 + p26;

    return box(-v27, v27, -(p24[2] / 2 + p25 * 0.16), p24[2] / 2 + p25 * 0.03, -(p24[3] / 2 + p26 + p25 * 0.065), p24[3] / 2 + p26 + p25 * 0.015);
end;

function u6.Panel(p28: table, p29: string, p30: number, p31: number, p32: boolean?) -- Line: 95
    -- upvalues: box (copy)
    local v33 = p28[1] / 2;
    local v34 = p28[3] / 2;
    local v35 = p29 == "Right" and -1 or 1;
    local v36 = p29 ~= "Right" and 0 or p30 * 0.012;
    local v37 = v33 + p30 * 0.015;
    local v38 = v33 + p30 * 0.05;
    local v39;

    if v35 > 0 then
        v39 = -v37;
    else
        v39 = -v38;
    end;

    if v35 > 0 then
        v37 = v38;
    end;

    local v40;

    if p32 then
        v40 = p28[2] / 2 + p31;
    else
        v40 = p28[2] / 2 - p30 * 0.02;
    end;

    local v41;

    if p32 then
        v41 = p28[2] / 2 - p28[2] * 0.58;
    else
        v41 = -p28[2] / 2 + p30 * 0.06;
    end;

    local v42 = -(v34 + p30 * 0.08) - v36;
    local v43 = v34 + p30 * 0.03 + v36;
    local v44 = p30 * 0.015;

    return box(v39, v37, v41, v40, v42, v43), box(v39 - v44, v37 + v44, v41 - p30 * 0.005, v41 + p30 * 0.1, v42 - v44, v43 + v44);
end;

return u6;