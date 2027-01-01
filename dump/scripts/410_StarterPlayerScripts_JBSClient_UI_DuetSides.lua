-- Decompiled with Potassium's decompiler.

local u6 = {
    Short = function(p1, p2) -- Line: 15, Name: Short
        local v3 = tostring(p1 or "");

        if #v3 <= p2 then
            return v3;
        end;

        while p2 > 0 do
            local string_byte_ret = string.byte(v3, p2 + 1);

            if string_byte_ret == nil or (string_byte_ret < 128 or string_byte_ret >= 192) then
                break;
            end;

            p2 = p2 - 1;
        end;

        return string.sub(v3, 1, p2);
    end,

    IsDuet = function(p4) -- Line: 32, Name: IsDuet
        local v5;

        if type(p4) == "table" then
            v5 = type(p4.Partner) == "table";
        else
            v5 = false;
        end;

        return v5;
    end
};

function u6.FeaturedText(p7, u8) -- Line: 38
    -- upvalues: u6 (copy)
    if type(p7) ~= "table" then
        return nil;
    end;

    local function who(p9, p10) -- Line: 42
        -- upvalues: u8 (copy), u6 (ref)
        if p9.UserId ~= nil and p9.UserId == u8 then
            return "You";
        end;

        local v11 = tostring(p9.Name or "?");

        if p10 then
            return u6.Short(v11, 16);
        end;

        return v11;
    end;

    if not u6.IsDuet(p7) then
        return "Featured: " .. (p7.UserId ~= nil and p7.UserId == u8 and "You" or tostring(p7.Name or "?"));
    end;

    local v12;

    if p7.UserId == nil or p7.UserId ~= u8 then
        local v13 = tostring(p7.Name or "?");
        v12 = u6.Short(v13, 16);
    else
        v12 = "You";
    end;

    local Partner = p7.Partner;
    local v14;

    if Partner.UserId == nil or Partner.UserId ~= u8 then
        local v15 = tostring(Partner.Name or "?");
        v14 = u6.Short(v15, 16);
    else
        v14 = "You";
    end;

    return "Featured: " .. v12 .. " & " .. v14;
end;

function u6.Targets(p16, p17, p18) -- Line: 57
    -- upvalues: u6 (copy)
    if not u6.IsDuet(p16) then
        return nil;
    end;

    local v19 = {};

    for _, v in { p16, p16.Partner } do
        local Chair = v.Chair;

        if not (type(Chair) ~= "string" or (table.find(v19, Chair) or v.UserId ~= nil and v.UserId == p17) or type(p18) == "table" and p18[Chair] == nil) then
            table.insert(v19, Chair);
        end;
    end;

    if #v19 > 0 then
        return v19;
    end;

    return nil;
end;

function u6.Pick(p20, p21, p22) -- Line: 73
    if type(p20) ~= "table" or #p20 == 0 then
        return nil;
    end;

    if p21 ~= nil and table.find(p20, p21) then
        return p21;
    end;

    if p22 == nil or not table.find(p20, p22) then
        return p20[1];
    end;

    return p22;
end;

function u6.NameOf(p23, p24) -- Line: 85
    if type(p23) ~= "table" or p24 == nil then
        return nil;
    end;

    for _, v in { p23, p23.Partner } do
        if type(v) == "table" and (v.Chair == p24 and (type(v.Name) == "string" and v.Name ~= "")) then
            return v.Name;
        end;
    end;

    return nil;
end;

function u6.SendTarget(p25) -- Line: 99
    if type(p25) ~= "table" then
        return nil;
    end;

    if p25.Duet then
        return p25.Target;
    end;

    if p25.Solo then
        return nil;
    end;

    return p25.Target;
end;

return u6;