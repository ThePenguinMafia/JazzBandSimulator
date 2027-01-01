-- Decompiled with Potassium's decompiler.

local v1 = {};
local SkinThemes = require(script.Parent.Parent:WaitForChild("Core"):WaitForChild("SkinThemes"));

local function piece(p2, p3, p4, p5) -- Line: 14
    local Part = Instance.new("Part");
    Part.Name = "JBS_Neon";
    Part.Size = p4;
    Part.CFrame = p5;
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

local function line(p6, p7, p8) -- Line: 27
    table.insert(p6.Lines, {
        Parts = p7,
        At = p8
    });
end;

local function sign(p9, p10, p11, p12, p13) -- Line: 32
    -- upvalues: SkinThemes (copy), piece (copy)
    local v14 = {};

    for _, v in SkinThemes.Sign(p9.Theme, p12, 0.04) do
        local v15 = piece(p9, p10, v[1], p11 * v[2]);
        table.insert(v14, v15);
    end;

    table.insert(p9.Lines, {
        Parts = v14,
        At = p13
    });
end;

local function tube(p16, p17, p18, p19, p20, p21, p22, p23, p24) -- Line: 41
    -- upvalues: piece (copy)
    local Vector3_new_ret = Vector3.new(p21 - p19, p22 - p20, 0);
    local v25 = { (piece(p16, p17, Vector3.new(Vector3_new_ret.Magnitude + p23, p23, 0.05), p18 * CFrame.new((p19 + p21) / 2, (p20 + p22) / 2, 0) * CFrame.Angles(0, 0, (math.atan2(Vector3_new_ret.Y, Vector3_new_ret.X))))) };
    table.insert(p16.Lines, {
        Parts = v25,
        At = p24
    });
end;

local function face(p26, p27) -- Line: 48
    local v28 = p26.CFrame * CFrame.new(0, 0, p27 * (p26.Size.Z / 2 + 0.015));

    if p27 > 0 then
        return v28 * CFrame.Angles(0, 3.141592653589793, 0);
    end;

    return v28;
end;

function v1.Adorn(p29, p30) -- Line: 54
    -- upvalues: tube (copy), sign (copy), piece (copy)
    if not p29 then
        return;
    end;

    p29.Lines = p29.Lines or {};

    for _, v in p30 do
        local v31 = v.Size.X / 2;
        local v32 = v.Size.Y / 2;

        if v.Name == "Backrest" or v.Name == "Back" then
            local v33 = v;

            for _, v2 in { -1, 1 } do
                local v34 = v33.CFrame * CFrame.new(0, 0, v2 * (v33.Size.Z / 2 + 0.015));

                if v2 > 0 then
                    v34 = v34 * CFrame.Angles(0, 3.141592653589793, 0);
                end;

                local v35 = v31 - 0.06;
                local v36 = v32 - 0.06;
                tube(p29, v33, v34, -v35, v36, v35, v36, 0.07, 0);
                tube(p29, v33, v34, -v35, -v36, v35, -v36, 0.07, 0.5);
                tube(p29, v33, v34, -v35, -v36, -v35, v36, 0.07, 0.25);
                tube(p29, v33, v34, v35, -v36, v35, v36, 0.07, 0.75);
                sign(p29, v33, v34 * CFrame.new(0.02, -0.02, 0), math.min(v31, v32) * 0.58, 0.35);
            end;

            if p29.Theme.Shards then
                for i, v2 in { { -0.8, 0.5, 20 }, { -0.42, 0.75, 8 }, { 0, 1, 0 }, { 0.42, 0.75, -8 }, { 0.8, 0.5, -20 } } do
                    local v37 = { (piece(p29, v33, Vector3.new(0.17, v2[2] * 0.85, 0.17), v33.CFrame * CFrame.new(v2[1] * v31, v32 + v2[2] * 0.3, 0) * CFrame.Angles(0, 0, (math.rad(v2[3]))) * CFrame.Angles(0, 0.7853981633974483, 0))) };
                    table.insert(p29.Lines, {
                        Parts = v37,
                        At = i * 0.2
                    });
                end;
            end;
        elseif v.Name == "Front" or v.Name == "MusicDesk" then
            local v38 = v;

            for _, v2 in { -1, 1 } do
                local v39 = v38.CFrame * CFrame.new(0, 0, v2 * (v38.Size.Z / 2 + 0.015));

                if v2 > 0 then
                    v39 = v39 * CFrame.Angles(0, 3.141592653589793, 0);
                end;

                local v40 = v31 - 0.12;
                local v41 = v32 - 0.12;
                local v42 = v31 * 0.36;
                local v43 = v32 * 0.36;

                for _, v3 in { { -1, 1, 0 }, { 1, 1, 0.25 }, { 1, -1, 0.5 }, { -1, -1, 0.75 } } do
                    local v44 = v3[1] * v40;
                    local v45 = v3[2] * v41;
                    tube(p29, v38, v39, v44, v45, v44 - v3[1] * v42, v45, 0.07, v3[3]);
                    tube(p29, v38, v39, v44, v45, v44, v45 - v3[2] * v43, 0.07, v3[3]);
                end;

                if p29.Preview and v38.Name == "Front" then
                    sign(p29, v38, v39, math.min(v31, v32) * 0.55, 0.35);
                end;
            end;
        elseif v.Name == "Desk" then
            local v46 = v;

            for _, v2 in { -1, 1 } do
                local v47 = { (piece(p29, v46, Vector3.new(v46.Size.X, 0.07, 0.05), v46.CFrame * CFrame.new(0, 0, v2 * (v46.Size.Z / 2 + 0.02)))) };
                table.insert(p29.Lines, {
                    Parts = v47,
                    At = 0.5 + v2 * 0.25
                });
            end;

            local Vector3_new_ret = Vector3.new(v46.CFrame.ZVector.X, 0, v46.CFrame.ZVector.Z);

            if Vector3_new_ret.Magnitude > 0.1 then
                local Position = (CFrame.new(v46.Position) * v46.CFrame.Rotation * CFrame.new(-v46.Size.X / 2 + 0.2, 0.62, -v46.Size.Z * 0.1)).Position;
                sign(p29, v46, CFrame.lookAt(Position, Position - Vector3_new_ret), 0.36, 0.1);
            end;
        end;
    end;
end;

function v1.Panels(p48, p49, u50) -- Line: 110
    if not p49 then
        return;
    end;

    p49.Sky = p49.Sky or {};

    local function set(p51, p52, p53) -- Line: 115
        -- upvalues: u50 (copy)
        table.insert(u50, { p51, p52, p51[p52] });
        p51[p52] = p53;
    end;

    for _, descendant in p48:GetDescendants() do
        if descendant:IsA("SurfaceGui") and (descendant.Name == "Art" or descendant.Name == "BackArt") then
            table.insert(u50, { descendant, "LightInfluence", descendant.LightInfluence });
            descendant.LightInfluence = 0.1;

            for _, descendant2 in descendant:GetDescendants() do
                if descendant2:IsA("Frame") and descendant2.BackgroundTransparency < 1 then
                    local _, _, v54 = descendant2.BackgroundColor3:ToHSV();
                    local v55 = descendant2:FindFirstChildOfClass("UIGradient");

                    if v55 and v54 < 0.4 then
                        local Color3_new_ret = Color3.new(1, 1, 1);
                        table.insert(u50, { descendant2, "BackgroundColor3", descendant2.BackgroundColor3 });
                        descendant2.BackgroundColor3 = Color3_new_ret;
                        local Panel = p49.Theme.Panel;
                        table.insert(u50, { v55, "Color", v55.Color });
                        v55.Color = Panel;
                        table.insert(u50, { v55, "Rotation", v55.Rotation });
                        v55.Rotation = 40;
                        local Vector2_zero = Vector2.zero;
                        table.insert(u50, { v55, "Offset", v55.Offset });
                        v55.Offset = Vector2_zero;
                        table.insert(p49.Sky, v55);
                    elseif v54 < 0.2 then
                        local Night = p49.Theme.Night;
                        table.insert(u50, { descendant2, "BackgroundColor3", descendant2.BackgroundColor3 });
                        descendant2.BackgroundColor3 = Night;
                    end;
                end;
            end;
        end;
    end;
end;

return v1;