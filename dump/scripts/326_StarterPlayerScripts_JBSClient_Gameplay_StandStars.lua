-- Decompiled with Potassium's decompiler.

local v1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(236, 232, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(244, 190, 92);
local Color3_fromRGB_ret3 = Color3.fromRGB(16, 11, 50);
local ColorSequence_new_ret = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 14, 74)),
    ColorSequenceKeypoint.new(0.35, Color3.fromRGB(92, 38, 170)),
    ColorSequenceKeypoint.new(0.65, Color3.fromRGB(30, 84, 178)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(22, 14, 74))
});

local function piece(p2, p3, p4, p5, p6, p7) -- Line: 22
    local Part = Instance.new("Part");
    Part.Name = p4;
    Part.Size = p5;
    Part.CFrame = p6;
    Part.Color = p7;
    Part.Material = Enum.Material.Neon;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    local Smooth = Enum.SurfaceType.Smooth;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Smooth;
    Part.Parent = p3;
    table.insert(p2.Extra, Part);

    return Part;
end;

local CFrame_Angles_ret = CFrame.Angles(0, 0, 0.7853981633974483);

local function star(p8, p9, p10, p11, p12) -- Line: 39
    -- upvalues: piece (copy), Color3_fromRGB_ret (copy), CFrame_Angles_ret (copy)
    local v13 = {};

    if p11 >= 0.14 then
        for _, v in { 0, 90 } do
            local v14 = piece(p8, p9, "JBS_Star", Vector3.new(p11 * 2, p11 * 0.24, 0.03), p10 * CFrame.Angles(0, 0, (math.rad(v))), Color3_fromRGB_ret);
            table.insert(v13, v14);
        end;

        local v15 = piece(p8, p9, "JBS_Star", Vector3.new(p11 * 0.62, p11 * 0.62, 0.034), p10 * CFrame_Angles_ret, Color3_fromRGB_ret);
        table.insert(v13, v15);
    else
        local v16 = piece(p8, p9, "JBS_Star", Vector3.new(p11, p11, 0.03), p10 * CFrame_Angles_ret, Color3_fromRGB_ret);
        table.insert(v13, v16);
    end;

    local Stars = p8.Stars;
    local v17 = {
        Parts = v13,
        Speed = p12:NextNumber(1.1, 2.6),
        Phase = p12:NextNumber(0, 6.28)
    };
    table.insert(Stars, v17);
end;

local function faceStars(p18, p19, p20, p21, p22) -- Line: 54
    -- upvalues: star (copy)
    for _, v in p21 do
        star(p18, p19, p19.CFrame * CFrame.new(v[1] * p19.Size.X / 2, v[2] * p19.Size.Y / 2, p20 * (p19.Size.Z / 2 + 0.02)), v[3], p22);
    end;
end;

local u23 = {
    Backrest = { { -0.72, 0.35, 0.15 }, { -0.3, -0.45, 0.07 }, { 0.12, 0.45, 0.08 }, { 0.42, -0.2, 0.2 }, { 0.8, 0.5, 0.07 }, { -0.5, -0.6, 0.06 } },
    Back = { { -0.6, 0.3, 0.15 }, { -0.2, -0.4, 0.07 }, { 0.15, 0.5, 0.08 }, { 0.5, -0.1, 0.2 }, { 0.75, 0.55, 0.07 } },
    Front = { { -0.8, 0.74, 0.17 }, { -0.62, 0.28, 0.07 }, { 0.82, 0.48, 0.2 }, { 0.6, 0.8, 0.08 }, { -0.86, -0.05, 0.08 }, { 0.74, 0.02, 0.07 }, { -0.5, 0.62, 0.06 } },
    Frame = { { -0.82, 0.6, 0.17 }, { 0.8, 0.72, 0.1 }, { 0.84, -0.4, 0.15 }, { -0.78, -0.55, 0.08 } },
    MusicDesk = { { -0.8, 0.5, 0.15 }, { 0.75, 0.6, 0.18 }, { -0.3, 0.75, 0.07 }, { 0.4, -0.4, 0.07 } }
};

local function moon(p24, p25, p26, p27) -- Line: 70
    -- upvalues: piece (copy), Color3_fromRGB_ret2 (copy)
    for i = -7, 7 do
        local math_rad_ret = math.rad(i * 17);
        local v28 = 0.03 + 0.46 * p27 * (1 - (i / 7.2) ^ 2);
        local v29 = p26 * CFrame.new(-math.cos(math_rad_ret) * (p27 - v28 / 2), math.sin(math_rad_ret) * (p27 - v28 / 2), 0) * CFrame.Angles(0, 0, -math_rad_ret);
        piece(p24, p25, "JBS_Moon", Vector3.new(v28, p27 * 0.34, 0.1), v29, Color3_fromRGB_ret2);
        local _ = i;
    end;
end;

function v1.Adorn(p30, p31) -- Line: 81
    -- upvalues: u23 (copy), faceStars (copy), piece (copy), Color3_fromRGB_ret2 (copy), moon (copy)
    if not p30 then
        return;
    end;

    p30.Stars = p30.Stars or {};
    local Random_new_ret = Random.new(77);

    for _, v in p31 do
        local v32 = u23[v.Name];
        local v33;

        if v32 then
            v33 = v;

            for _, v2 in { -1, 1 } do
                faceStars(p30, v33, v2, v32, Random_new_ret);
            end;
        else
            v33 = v;
        end;

        if v33.Name == "BackPost" and (v33:IsA("Part") and v33.Shape == Enum.PartType.Cylinder) then
            local v34 = v33.CFrame * CFrame.new((v33.CFrame.XVector.Y >= 0 and 1 or -1) * (v33.Size.X / 2 + 0.11), 0, 0);
            local v35 = piece(p30, v33, "JBS_Star", Vector3.new(0.15, 0.15, 0.15), CFrame.new(v34.Position) * CFrame.Angles(0.6161012259539983, 0, 0) * CFrame.Angles(0, 0, 0.7853981633974483), Color3_fromRGB_ret2);
            local Stars = p30.Stars;
            local v36 = {
                Speed = 1,
                Least = 0.35,
                Parts = { v35 },
                Phase = Random_new_ret:NextNumber(0, 6.28)
            };
            table.insert(Stars, v36);
        elseif v33.Name == "Desk" then
            local v37 = CFrame.new(v33.Position) * v33.CFrame.Rotation * CFrame.new(-v33.Size.X / 2 + 0.12, 0.62, -v33.Size.Z * 0.1);
            local Vector3_new_ret = Vector3.new(v33.CFrame.ZVector.X, 0, v33.CFrame.ZVector.Z);

            if Vector3_new_ret.Magnitude > 0.1 then
                moon(p30, v33, CFrame.lookAt(v37.Position, v37.Position - Vector3_new_ret) * CFrame.Angles(0, 0, -0.24434609527920614), 0.34);
            end;
        end;
    end;
end;

function v1.Sky(p38, p39, u40) -- Line: 115
    -- upvalues: ColorSequence_new_ret (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy)
    if not p39 then
        return;
    end;

    p39.Sky = p39.Sky or {};

    local function set(p41, p42, p43) -- Line: 120
        -- upvalues: u40 (copy)
        table.insert(u40, { p41, p42, p41[p42] });
        p41[p42] = p43;
    end;

    for _, descendant in p38:GetDescendants() do
        if descendant:IsA("SurfaceGui") and (descendant.Name == "Art" or descendant.Name == "BackArt") then
            table.insert(u40, { descendant, "LightInfluence", descendant.LightInfluence });
            descendant.LightInfluence = 0.15;
            local v44 = descendant;
            local v45 = nil;

            for _, descendant2 in descendant:GetDescendants() do
                if descendant2:IsA("Frame") and descendant2.BackgroundTransparency < 1 then
                    local _, _, v46 = descendant2.BackgroundColor3:ToHSV();
                    local v47 = descendant2:FindFirstChildOfClass("UIGradient");

                    if v47 and v46 < 0.4 then
                        local Color3_new_ret = Color3.new(1, 1, 1);
                        table.insert(u40, { descendant2, "BackgroundColor3", descendant2.BackgroundColor3 });
                        descendant2.BackgroundColor3 = Color3_new_ret;
                        table.insert(u40, { v47, "Color", v47.Color });
                        v47.Color = ColorSequence_new_ret;
                        table.insert(u40, { v47, "Rotation", v47.Rotation });
                        v47.Rotation = 40;
                        local Vector2_zero = Vector2.zero;
                        table.insert(u40, { v47, "Offset", v47.Offset });
                        v47.Offset = Vector2_zero;
                        table.insert(p39.Sky, v47);
                        v45 = v45 or descendant2;
                    elseif v46 < 0.2 then
                        table.insert(u40, { descendant2, "BackgroundColor3", descendant2.BackgroundColor3 });
                        descendant2.BackgroundColor3 = Color3_fromRGB_ret3;
                    end;
                end;
            end;

            if v45 then
                local Random_new_ret = Random.new(v44.Name == "Art" and 11 or 12);
                local v48 = v44.PixelsPerStud / 60;

                for i = 1, 22 do
                    local v49 = i % 6 == 0 and 5 or (i % 3 == 0 and 3 or 2);
                    local Frame = Instance.new("Frame");
                    Frame.Name = "JBS_Star";
                    Frame.BorderSizePixel = 0;
                    local v50;

                    if i % 5 == 0 then
                        v50 = Color3_fromRGB_ret2;
                    else
                        v50 = Color3_fromRGB_ret;
                    end;

                    Frame.BackgroundColor3 = v50;
                    Frame.BackgroundTransparency = v49 == 2 and 0.25 or 0;
                    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
                    local UDim2_fromScale = UDim2.fromScale;
                    local v51 = Random_new_ret:NextNumber(0.06, 0.94);
                    local v52;

                    if v44.Name == "Art" then
                        v52 = Random_new_ret:NextNumber(0.1, 0.7);
                    else
                        v52 = Random_new_ret:NextNumber(0.1, 0.92);
                    end;

                    Frame.Position = UDim2_fromScale(v51, v52);
                    Frame.Size = UDim2.fromOffset(v49 * v48, v49 * v48);
                    Frame.Rotation = 45;
                    Frame.ZIndex = v45.ZIndex;
                    Frame.Parent = v45;
                    table.insert(p39.Extra, Frame);
                    local _ = i;
                end;
            end;
        end;
    end;
end;

return v1;