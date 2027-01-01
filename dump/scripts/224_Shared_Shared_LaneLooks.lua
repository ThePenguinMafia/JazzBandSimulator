-- Decompiled with Potassium's decompiler.

local UITheme = require(script.Parent.UITheme);
local Progression = require(script.Parent.Progression);
local u1 = {
    LANES = 4,
    Kind = "Lane",
    Default = "Lane_Classic",
    Styles = { "Original", "Arrows", "Pill", "Circle" }
};

function u1.StyleOf(p2) -- Line: 32
    -- upvalues: u1 (copy)
    if type(p2) == "string" and table.find(u1.Styles, p2) then
        return p2;
    end;

    return u1.Styles[1];
end;

function u1.StyleOptions() -- Line: 37
    -- upvalues: u1 (copy)
    local v3 = {};

    for _, v in u1.Styles do
        table.insert(v3, {
            Id = v,
            Text = v
        });
    end;

    return v3;
end;

u1.STRIP = 0.93;
u1.CYCLE = 9;
u1.SWEEP = 2.6;

local function hexes(p4) -- Line: 49
    -- upvalues: u1 (copy)
    if type(p4) ~= "table" or #p4 < u1.LANES then
        return nil;
    end;

    local v5 = {};

    for i = 1, u1.LANES do
        local success, result = pcall(Color3.fromHex, p4[i]);

        if not success then
            return nil;
        end;

        v5[i] = result;
        local _ = i;
    end;

    return v5;
end;

local Color3_new_ret = Color3.new(1, 1, 1);

function u1.Item(p6) -- Line: 67
    -- upvalues: Progression (copy), u1 (copy)
    local v7;

    if type(p6) == "string" then
        v7 = Progression.CosmeticById[p6];
    else
        v7 = false;
    end;

    if v7 and (v7.Kind == u1.Kind and p6 ~= u1.Default) then
        return v7;
    end;

    return nil;
end;

local u8 = {};

function u1.Skin(p9) -- Line: 75
    -- upvalues: u1 (copy), u8 (copy), hexes (copy)
    local v10 = u1.Item(p9);

    if not v10 then
        return nil;
    end;

    local v11 = u8[p9];

    if v11 then
        return v11;
    end;

    local v12 = hexes(v10.Colors);

    if not v12 then
        return nil;
    end;

    local v13;

    if v10.Trim then
        v13 = Color3.fromHex(v10.Trim);
    else
        v13 = v12[1];
    end;

    local v14 = {};
    local v15 = {};

    for i = 1, u1.LANES do
        local v16 = v10.Lines and v10.Lines[i];
        local v17;

        if v16 then
            v17 = Color3.fromHex(v16);
        else
            v17 = false;
        end;

        v14[i] = v17;
        local v18;

        if type(v10.Strip) == "table" then
            v18 = v10.Strip[i];
        else
            v18 = v10.Strip or u1.STRIP;
        end;

        v15[i] = v18;
        local _ = i;
    end;

    local v19 = {
        Id = p9,
        Lanes = v12,
        Notes = hexes(v10.Notes) or v12,
        Lines = v14
    };
    local v20;

    if v10.Accent then
        v20 = Color3.fromHex(v10.Accent);
    else
        v20 = nil;
    end;

    v19.Accent = v20;
    v19.Trim = v13;

    if v10.Hit then
        v13 = Color3.fromHex(v10.Hit);
    end;

    v19.Hit = v13;
    v19.Strip = v15;
    v19.Effect = v10.Effect;
    u8[p9] = v19;

    return v19;
end;

function u1.Colors(p21: any, p22: string?) -- Line: 105
    -- upvalues: u1 (copy), UITheme (copy)
    local v23 = u1.Skin(p21);

    if v23 then
        return table.clone(v23.Lanes);
    end;

    return UITheme.LaneColors(p22, u1.LANES);
end;

function u1.RainbowAt(p24: number, p25: number) -- Line: 111
    -- upvalues: u1 (copy)
    return Color3.fromHSV(((p24 - 1) / u1.LANES + p25 / u1.CYCLE) % 1, 0.62, 1);
end;

function u1.ShineAt(p26: number, p27: number) -- Line: 116
    -- upvalues: u1 (copy)
    local v28 = 1 - math.abs(p27 % u1.SWEEP / u1.SWEEP * 2.4 - p26 / u1.LANES) / 0.3;

    return math.clamp(v28, 0, 1);
end;

function u1.Move(p29: any, p30: number, p31: table) -- Line: 123
    -- upvalues: u1 (copy), Color3_new_ret (copy)
    if p29.Effect == "Rainbow" then
        for i = 1, u1.LANES do
            p31[i] = u1.RainbowAt(i, p30);
            local _ = i;
        end;

        return true;
    end;

    if p29.Effect ~= "Shine" then
        return false;
    end;

    for i = 1, u1.LANES do
        p31[i] = p29.Lanes[i]:Lerp(Color3_new_ret, 0.75 * u1.ShineAt(i, p30));
        local _ = i;
    end;

    return true;
end;

return u1;