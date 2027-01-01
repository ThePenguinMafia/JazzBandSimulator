-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = { "SurfaceGui", "BillboardGui", "Beam", "ParticleEmitter", "Trail", "Light", "Highlight" };

local function hideOne(u3, u4, p5) -- Line: 12
    -- upvalues: u2 (copy)
    if u3:IsA("BasePart") then
        u3.LocalTransparencyModifier = u4 and 1 or 0;

        return true;
    end;

    if u3:IsA("Decal") then
        if not pcall(function() -- Line: 18
            -- upvalues: u3 (copy), u4 (copy)
            u3.LocalTransparencyModifier = u4 and 1 or 0;
        end) then
            if u4 then
                if p5[u3] == nil then
                    p5[u3] = u3.Transparency;
                end;

                u3.Transparency = 1;
            elseif p5[u3] ~= nil then
                u3.Transparency = p5[u3];
                p5[u3] = nil;
            end;
        end;

        return true;
    end;

    for _, v in u2 do
        if u3:IsA(v) then
            if u4 then
                if p5[u3] == nil then
                    p5[u3] = u3.Enabled;
                end;

                u3.Enabled = false;
            elseif p5[u3] ~= nil then
                u3.Enabled = p5[u3];
                p5[u3] = nil;
            end;

            return true;
        end;
    end;

    return false;
end;

function v1.Set(p6, p7, u8) -- Line: 51
    -- upvalues: hideOne (copy)
    if p6.HideConn then
        p6.HideConn:Disconnect();
        p6.HideConn = nil;
    end;

    p6.Saved = p6.Saved or {};
    p6.Touched = p6.Touched or {};
    local Saved = p6.Saved;
    local Touched = p6.Touched;

    local function one(p9) -- Line: 59
        -- upvalues: hideOne (ref), u8 (copy), Saved (copy), Touched (copy)
        if hideOne(p9, u8, Saved) and u8 then
            Touched[p9] = true;
        end;
    end;

    if hideOne(p7, u8, Saved) and u8 then
        Touched[p7] = true;
    end;

    for _, descendant in p7:GetDescendants() do
        if hideOne(descendant, u8, Saved) and u8 then
            Touched[descendant] = true;
        end;
    end;

    if u8 then
        p6.HideConn = p7.DescendantAdded:Connect(one);

        return;
    end;

    for i in Touched do
        if not i:IsDescendantOf(p7) then
            hideOne(i, false, Saved);
        end;
    end;

    table.clear(Touched);
    table.clear(Saved);
end;

return v1;