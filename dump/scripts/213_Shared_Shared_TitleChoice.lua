-- Decompiled with Potassium's decompiler.

local Progression = require(script.Parent.Progression);
local TitleStyles = require(script.Parent.TitleStyles);
local u1 = {
    Enabled = true,
    Default = "Auto",
    GlobalId = TitleStyles.GlobalAny.Id,
    EARLY = 20
};

function u1.Of(p2) -- Line: 29
    -- upvalues: u1 (copy)
    if p2 == "Own" or p2 == "Global" then
        return p2;
    end;

    return u1.Default;
end;

function u1.Held(p3) -- Line: 34
    -- upvalues: TitleStyles (copy)
    if type(p3) == "number" then
        return TitleStyles.Global[p3];
    end;

    return nil;
end;

function u1.After(p4, p5, p6) -- Line: 40
    -- upvalues: u1 (copy)
    if p6 == u1.GlobalId then
        return "Global";
    end;

    if u1.Held(p5) then
        return "Own";
    end;

    local v7 = u1.Of(p4);

    if v7 == "Global" then
        return u1.Default;
    end;

    return v7;
end;

function u1.TakenOff(u8, p9) -- Line: 54
    -- upvalues: u1 (copy)
    if p9 ~= "Title" or u1.Of(u8.TitlePick) ~= "Own" then
        return function() -- Line: 56
        end;
    end;

    u8.TitlePick = u1.Default;

    return function() -- Line: 59
        -- upvalues: u8 (copy), u1 (ref)
        if u8.TitlePick == u1.Default then
            u8.TitlePick = "Own";
        end;
    end;
end;

function u1.Shown(p10: any, p11: boolean, p12: any, p13: any) -- Line: 68
    -- upvalues: TitleStyles (copy), Progression (copy), u1 (copy)
    local v14 = "";
    local v15 = p10 == nil and true or p10 == "";

    if p11 then
        p11 = p10 == TitleStyles.Owner.Id;
    end;

    if p11 then
        v14 = TitleStyles.Owner.Name;
        v15 = true;
    elseif not v15 and type(p10) == "string" then
        local v16 = Progression.CosmeticById[p10];

        if v16 and v16.Kind == "Title" then
            v14 = v16.Name;
            v15 = true;
        end;
    end;

    local v17 = u1.Held(p12);

    if not v17 then
        return v14;
    end;

    local v18;

    if u1.Enabled then
        v18 = u1.Of(p13);
    else
        v18 = u1.Default;
    end;

    if v18 == "Own" and v15 then
        return v14;
    end;

    if v18 == "Global" or not p11 then
        return v17.Name;
    end;

    return v14;
end;

function u1.WornId(p19) -- Line: 93
    -- upvalues: TitleStyles (copy), u1 (copy)
    if type(p19) ~= "string" or p19 == "" then
        return nil;
    end;

    for i, v in TitleStyles.Global do
        if v.Name == p19 then
            if i <= 3 then
                return v.Id;
            end;

            return u1.GlobalId;
        end;
    end;

    local v20 = TitleStyles.ByName[p19];

    if v20 then
        return v20.Id;
    end;

    return nil;
end;

return u1;