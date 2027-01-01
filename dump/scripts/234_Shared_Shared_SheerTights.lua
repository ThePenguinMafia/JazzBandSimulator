-- Decompiled with Potassium's decompiler.

local u1 = {
    Enabled = true,
    AssetId = "rbxassetid://105329075658937",
    DevAttribute = "JBS_DevTights",
    DevPath = "rbxasset://textures/jbs_dev/Dress_Tights_sheer.png",
    LowDetail = true,
    Name = "JBS_Tights",
    ShoeName = "JBS_Shoe",
    ShoeGrow = { 0.03, 0.02, 0.03 }
};

function u1.Template(p2: any, p3: boolean?, p4: any) -- Line: 51
    -- upvalues: u1 (copy)
    if type(p2) == "number" and (p2 > 0 and p2 == math.floor(p2)) then
        return "rbxassetid://" .. string.format("%d", p2);
    end;

    if type(p2) == "string" then
        local v5 = string.match(p2, "^%s*(.-)%s*$") or "";

        if string.match(v5, "^%d+$") then
            return "rbxassetid://" .. v5;
        end;

        if string.match(v5, "^rbxassetid://%d+$") then
            return v5;
        end;
    end;

    return (p3 ~= true or p4 ~= true) and "" or u1.DevPath;
end;

function u1.Plan(p6) -- Line: 78
    -- upvalues: u1 (copy)
    if u1.Enabled ~= true or type(p6) ~= "table" then
        return false;
    end;

    if p6.cut ~= "Dress" or (p6.lite or (p6.r6 or (p6.clubBody ~= true or (p6.ownPants or p6.mesh ~= true)))) then
        return false;
    end;

    if p6.low and not (p6.preview or u1.LowDetail) then
        return false;
    end;

    local v7;

    if type(p6.template) == "string" then
        v7 = p6.template ~= "";
    else
        v7 = false;
    end;

    return v7;
end;

u1.SkinParts = { "LeftUpperLeg", "LeftLowerLeg", "RightUpperLeg", "RightLowerLeg" };
u1.Feet = { "LeftFoot", "RightFoot" };

return u1;