-- Decompiled with Potassium's decompiler.

local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Songs = require(Shared.Songs);
local RecordWall = require(Shared.RecordWall);
local Covers = require(script.Parent.Covers);
local Detail = require(script.Parent.Parent:WaitForChild("Core"):WaitForChild("Detail"));
local u1 = {};
local Color3_fromRGB = Color3.fromRGB;
local Metal = Enum.Material.Metal;
local SmoothPlastic = Enum.Material.SmoothPlastic;
local Color3_fromHex_ret = Color3.fromHex("#C9A45C");
local Color3_fromHex_ret2 = Color3.fromHex("#E6C47E");
local Color3_fromHex_ret3 = Color3.fromHex("#8E7038");

local function guiRange() -- Line: 33
    -- upvalues: Detail (copy)
    return Detail.Lean() and 55 or 70;
end;

local function groovesRange() -- Line: 36
    -- upvalues: Detail (copy)
    return Detail.Lean() and 20 or 35;
end;

local function part(p2, p3, p4, p5, p6, p7) -- Line: 40
    -- upvalues: SmoothPlastic (copy)
    local Part = Instance.new("Part");
    Part.Name = p3;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    Part.Size = p4;
    Part.CFrame = p5;
    Part.Color = p6;
    Part.Material = p7 or SmoothPlastic;
    Part.Parent = p2;

    return Part;
end;

local function surface(p8, p9) -- Line: 58
    -- upvalues: Detail (copy)
    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Face = Enum.NormalId.Front;
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud;
    SurfaceGui.PixelsPerStud = p9;
    SurfaceGui.LightInfluence = 0.15;
    SurfaceGui.Brightness = 1.15;
    SurfaceGui.MaxDistance = Detail.Lean() and 55 or 70;
    SurfaceGui.ClipsDescendants = true;
    SurfaceGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    SurfaceGui.Parent = p8;

    return SurfaceGui;
end;

function u1.Start(p10, p11) -- Line: 72
    -- upvalues: RecordWall (copy), Color3_fromRGB (copy), Color3_fromHex_ret (copy), SmoothPlastic (copy), Metal (copy), Color3_fromHex_ret3 (copy), Detail (copy), Covers (copy), Color3_fromHex_ret2 (copy), Songs (copy), u1 (copy)
    local Kit = p10.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local u12 = {
        root = nil,
        walls = {},
        frames = {}
    };

    local function line(p13, p14, p15, p16, p17, p18) -- Line: 79
        -- upvalues: new (copy)
        return new("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            TextWrapped = false,
            ZIndex = 3,
            Position = UDim2.fromScale(0.04, p17),
            Size = UDim2.fromScale(0.92, p18),
            Text = p14,
            FontFace = p15,
            TextColor3 = p16,
            TextXAlignment = Enum.TextXAlignment.Center,
            Parent = p13
        });
    end;

    local function buildFrame(p19, u20, p21) -- Line: 88
        -- upvalues: RecordWall (ref), Color3_fromRGB (ref), Color3_fromHex_ret (ref), SmoothPlastic (ref), Metal (ref), Color3_fromHex_ret3 (ref), Detail (ref), new (copy), Covers (ref), Color3_fromHex_ret2 (ref), line (copy), Theme (copy)
        local Model = Instance.new("Model");
        Model.Name = "Record_" .. p19.Id;
        Model:SetAttribute("SongId", p19.Id);
        local v22 = p21 / 6;
        local v23 = p21 * RecordWall.Aspect;

        local function at(p24, p25, p26) -- Line: 94
            -- upvalues: u20 (copy)
            return u20 * CFrame.new(-p24, p25, -p26);
        end;

        local v27 = math.max(v22, 0.6) * 0.2;
        local v28 = p19.Art or {};
        local v29 = v28[1] or Color3_fromRGB(24, 34, 64);
        local v30 = v28[2] or Color3_fromHex_ret;
        local Vector3_new_ret = Vector3.new(v23 - v27, p21 - v27, 0.1);
        local v31 = u20 * CFrame.new(-0, 0, -0.06);
        local v32 = v29:Lerp(Color3_fromRGB(16, 14, 15), 0.78);
        local Fabric = Enum.Material.Fabric;
        local Part = Instance.new("Part");
        Part.Name = "Field";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Enum.SurfaceType.Smooth;
        Part.Size = Vector3_new_ret;
        Part.CFrame = v31;
        Part.Color = v32;
        Part.Material = Fabric or SmoothPlastic;
        Part.Parent = Model;

        for _, v in { -1, 1 } do
            local Vector3_new_ret2 = Vector3.new(v23, v27, 0.34);
            local v33 = u20 * CFrame.new(-0, v * (p21 - v27) / 2, -0.17);
            local Part2 = Instance.new("Part");
            Part2.Name = "FrameBar";
            Part2.Anchored = true;
            Part2.CanCollide = false;
            Part2.CanQuery = false;
            Part2.CanTouch = false;
            Part2.CastShadow = false;
            Part2.TopSurface = Enum.SurfaceType.Smooth;
            Part2.BottomSurface = Enum.SurfaceType.Smooth;
            Part2.Size = Vector3_new_ret2;
            Part2.CFrame = v33;
            Part2.Color = Color3_fromHex_ret;
            Part2.Material = Metal or SmoothPlastic;
            Part2.Parent = Model;
        end;

        for _, v in { -1, 1 } do
            local Vector3_new_ret2 = Vector3.new(v27, p21 - v27 * 2, 0.34);
            local v34 = u20 * CFrame.new(-(v * (v23 - v27) / 2), 0, -0.17);
            local Part2 = Instance.new("Part");
            Part2.Name = "FrameBar";
            Part2.Anchored = true;
            Part2.CanCollide = false;
            Part2.CanQuery = false;
            Part2.CanTouch = false;
            Part2.CastShadow = false;
            Part2.TopSurface = Enum.SurfaceType.Smooth;
            Part2.BottomSurface = Enum.SurfaceType.Smooth;
            Part2.Size = Vector3_new_ret2;
            Part2.CFrame = v34;
            Part2.Color = Color3_fromHex_ret;
            Part2.Material = Metal or SmoothPlastic;
            Part2.Parent = Model;
        end;

        local v35 = v27 * 0.24;
        local Vector3_new_ret2 = Vector3.new(v23 - v27 * 3, v35, 0.13);
        local v36 = u20 * CFrame.new(-0, p21 / 2 - v27 * 1.7, -0.09);
        local Part2 = Instance.new("Part");
        Part2.Name = "FrameLine";
        Part2.Anchored = true;
        Part2.CanCollide = false;
        Part2.CanQuery = false;
        Part2.CanTouch = false;
        Part2.CastShadow = false;
        Part2.TopSurface = Enum.SurfaceType.Smooth;
        Part2.BottomSurface = Enum.SurfaceType.Smooth;
        Part2.Size = Vector3_new_ret2;
        Part2.CFrame = v36;
        Part2.Color = Color3_fromHex_ret3;
        Part2.Material = Metal or SmoothPlastic;
        Part2.Parent = Model;

        if 0.14 * v22 > v35 + 0.046 then
            local Vector3_new_ret3 = Vector3.new(v23 - v27 * 3, v35, 0.13);
            local v37 = u20 * CFrame.new(-0, -p21 / 2 + v27 + 0.07 * v22, -0.09);
            local Part3 = Instance.new("Part");
            Part3.Name = "FrameLine";
            Part3.Anchored = true;
            Part3.CanCollide = false;
            Part3.CanQuery = false;
            Part3.CanTouch = false;
            Part3.CastShadow = false;
            Part3.TopSurface = Enum.SurfaceType.Smooth;
            Part3.BottomSurface = Enum.SurfaceType.Smooth;
            Part3.Size = Vector3_new_ret3;
            Part3.CFrame = v37;
            Part3.Color = Color3_fromHex_ret3;
            Part3.Material = Metal or SmoothPlastic;
            Part3.Parent = Model;
        end;

        local CFrame_Angles_ret = CFrame.Angles(0, 1.5707963267948966, 0);
        local u38 = 0.78 * v22;

        local function disc(p39, p40, p41, p42, p43, p44, p45) -- Line: 119
            -- upvalues: Model (copy), u38 (copy), u20 (copy), CFrame_Angles_ret (copy), SmoothPlastic (ref)
            local Vector3_new_ret3 = Vector3.new(p40, p41, p41);
            local v46 = u20 * CFrame.new(-p42, u38, -p43) * CFrame_Angles_ret;
            local Part3 = Instance.new("Part");
            Part3.Name = p39;
            Part3.Anchored = true;
            Part3.CanCollide = false;
            Part3.CanQuery = false;
            Part3.CanTouch = false;
            Part3.CastShadow = false;
            Part3.TopSurface = Enum.SurfaceType.Smooth;
            Part3.BottomSurface = Enum.SurfaceType.Smooth;
            Part3.Size = Vector3_new_ret3;
            Part3.CFrame = v46;
            Part3.Color = p44;
            Part3.Material = p45 or SmoothPlastic;
            Part3.Parent = Model;
            Part3.Shape = Enum.PartType.Cylinder;

            return Part3;
        end;

        local v47 = 0.78 * v22;
        local v48 = Color3_fromRGB(34, 33, 37);
        local v49 = Color3_fromRGB(74, 72, 78);
        local v50 = 2.76 * v22;
        local Vector3_new_ret3 = Vector3.new(0.06, v50, v50);
        local v51 = u20 * CFrame.new(-v47, u38, -0.15) * CFrame_Angles_ret;
        local Part3 = Instance.new("Part");
        Part3.Name = "Vinyl";
        Part3.Anchored = true;
        Part3.CanCollide = false;
        Part3.CanQuery = false;
        Part3.CanTouch = false;
        Part3.CastShadow = false;
        Part3.TopSurface = Enum.SurfaceType.Smooth;
        Part3.BottomSurface = Enum.SurfaceType.Smooth;
        Part3.Size = Vector3_new_ret3;
        Part3.CFrame = v51;
        Part3.Color = v48;
        Part3.Material = SmoothPlastic or SmoothPlastic;
        Part3.Parent = Model;
        Part3.Shape = Enum.PartType.Cylinder;
        Part3.Reflectance = 0.06;

        if v22 > 0.6 then
            local SurfaceGui = Instance.new("SurfaceGui");
            SurfaceGui.Face = Enum.NormalId.Front;
            SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud;
            SurfaceGui.PixelsPerStud = 48;
            SurfaceGui.LightInfluence = 0.15;
            SurfaceGui.Brightness = 1.15;
            SurfaceGui.MaxDistance = Detail.Lean() and 55 or 70;
            SurfaceGui.ClipsDescendants = true;
            SurfaceGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
            SurfaceGui.Parent = Part3;
            SurfaceGui.Name = "Grooves";
            SurfaceGui.Face = Enum.NormalId.Right;
            SurfaceGui.LightInfluence = 1;
            SurfaceGui.Brightness = 1;
            SurfaceGui.MaxDistance = Detail.Lean() and 20 or 35;

            for _, v in { 2.44, 2.1, 1.76, 1.44 } do
                new("Frame", {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromScale(v / 2.76, v / 2.76),
                    Parent = SurfaceGui
                }, { new("UICorner", {
                        CornerRadius = UDim.new(0.5, 0)
                    }), new("UIStroke", {
                        Color = v49,
                        Thickness = math.max(1, 0.03 * v22 * 48)
                    }) });
            end;
        end;

        local v52 = 1.16 * v22;
        local Vector3_new_ret4 = Vector3.new(0.06, v52, v52);
        local v53 = u20 * CFrame.new(-v47, u38, -0.176) * CFrame_Angles_ret;
        local Part4 = Instance.new("Part");
        Part4.Name = "Label";
        Part4.Anchored = true;
        Part4.CanCollide = false;
        Part4.CanQuery = false;
        Part4.CanTouch = false;
        Part4.CastShadow = false;
        Part4.TopSurface = Enum.SurfaceType.Smooth;
        Part4.BottomSurface = Enum.SurfaceType.Smooth;
        Part4.Size = Vector3_new_ret4;
        Part4.CFrame = v53;
        Part4.Color = v30;
        Part4.Material = SmoothPlastic or SmoothPlastic;
        Part4.Parent = Model;
        Part4.Shape = Enum.PartType.Cylinder;
        local v54 = 0.8 * v22;
        local v55 = v30:Lerp(Color3_fromRGB(20, 14, 12), 0.35);
        local Vector3_new_ret5 = Vector3.new(0.06, v54, v54);
        local v56 = u20 * CFrame.new(-v47, u38, -0.199) * CFrame_Angles_ret;
        local Part5 = Instance.new("Part");
        Part5.Name = "LabelInk";
        Part5.Anchored = true;
        Part5.CanCollide = false;
        Part5.CanQuery = false;
        Part5.CanTouch = false;
        Part5.CastShadow = false;
        Part5.TopSurface = Enum.SurfaceType.Smooth;
        Part5.BottomSurface = Enum.SurfaceType.Smooth;
        Part5.Size = Vector3_new_ret5;
        Part5.CFrame = v56;
        Part5.Color = v55;
        Part5.Material = SmoothPlastic or SmoothPlastic;
        Part5.Parent = Model;
        Part5.Shape = Enum.PartType.Cylinder;
        local Vector3_new_ret6 = Vector3.new(3.06 * v22, 3.06 * v22, 0.12);
        local v57 = u20 * CFrame.new(-(-0.52 * v22), u38, -0.305);
        local Part6 = Instance.new("Part");
        Part6.Name = "Sleeve";
        Part6.Anchored = true;
        Part6.CanCollide = false;
        Part6.CanQuery = false;
        Part6.CanTouch = false;
        Part6.CastShadow = false;
        Part6.TopSurface = Enum.SurfaceType.Smooth;
        Part6.BottomSurface = Enum.SurfaceType.Smooth;
        Part6.Size = Vector3_new_ret6;
        Part6.CFrame = v57;
        Part6.Color = v29;
        Part6.Material = SmoothPlastic or SmoothPlastic;
        Part6.Parent = Model;
        local SurfaceGui = Instance.new("SurfaceGui");
        SurfaceGui.Face = Enum.NormalId.Front;
        SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud;
        SurfaceGui.PixelsPerStud = 72 / v22;
        SurfaceGui.LightInfluence = 0.15;
        SurfaceGui.Brightness = 1.15;
        SurfaceGui.MaxDistance = Detail.Lean() and 55 or 70;
        SurfaceGui.ClipsDescendants = true;
        SurfaceGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
        SurfaceGui.Parent = Part6;
        Covers.Draw(SurfaceGui, p19, {
            Z = 1,
            Monogram = true,
            NoFrame = true,
            Radius = UDim.new(0, 2)
        });
        local v58 = v23 - v27 * 2 - 0.34 * v22;
        local v59 = 1.5 * v22;
        local v60 = -p21 / 2 + v27 + 0.2 * v22 + v59 / 2;
        local math_max_ret = math.max(0.12 * v22, 0.046);
        local Vector3_new_ret7 = Vector3.new(v58 + math_max_ret, v59 + math_max_ret, 0.1);
        local v61 = u20 * CFrame.new(-0, v60, -0.16);
        local Part7 = Instance.new("Part");
        Part7.Name = "PlaqueEdge";
        Part7.Anchored = true;
        Part7.CanCollide = false;
        Part7.CanQuery = false;
        Part7.CanTouch = false;
        Part7.CastShadow = false;
        Part7.TopSurface = Enum.SurfaceType.Smooth;
        Part7.BottomSurface = Enum.SurfaceType.Smooth;
        Part7.Size = Vector3_new_ret7;
        Part7.CFrame = v61;
        Part7.Color = Color3_fromHex_ret3;
        Part7.Material = Metal or SmoothPlastic;
        Part7.Parent = Model;
        local Vector3_new_ret8 = Vector3.new(v58, v59, 0.1);
        local v62 = u20 * CFrame.new(-0, v60, -0.22);
        local Part8 = Instance.new("Part");
        Part8.Name = "Plaque";
        Part8.Anchored = true;
        Part8.CanCollide = false;
        Part8.CanQuery = false;
        Part8.CanTouch = false;
        Part8.CastShadow = false;
        Part8.TopSurface = Enum.SurfaceType.Smooth;
        Part8.BottomSurface = Enum.SurfaceType.Smooth;
        Part8.Size = Vector3_new_ret8;
        Part8.CFrame = v62;
        Part8.Color = Color3_fromHex_ret;
        Part8.Material = SmoothPlastic or SmoothPlastic;
        Part8.Parent = Model;
        local SurfaceGui2 = Instance.new("SurfaceGui");
        SurfaceGui2.Face = Enum.NormalId.Front;
        SurfaceGui2.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud;
        SurfaceGui2.PixelsPerStud = 100 / v22;
        SurfaceGui2.LightInfluence = 0.15;
        SurfaceGui2.Brightness = 1.15;
        SurfaceGui2.MaxDistance = Detail.Lean() and 55 or 70;
        SurfaceGui2.ClipsDescendants = true;
        SurfaceGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
        SurfaceGui2.Parent = Part8;
        local v63 = new("Frame", {
            BorderSizePixel = 0,
            ZIndex = 1,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.new(1, 1, 1),
            Parent = SurfaceGui2
        }, { new("UIGradient", {
                Rotation = 90,
                Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3_fromHex_ret2), ColorSequenceKeypoint.new(0.45, Color3_fromHex_ret), ColorSequenceKeypoint.new(1, Color3_fromRGB(168, 130, 66)) })
            }) });
        local v64 = Color3_fromRGB(36, 20, 12);
        line(v63, p19.Title, Theme.Font.Display, v64, 0.08, 0.4);
        line(v63, string.format("%s · %d BPM", p19.Genre, p19.BPM), Theme.Font.BodyBold, Color3_fromRGB(74, 46, 24), 0.5, 0.2);
        local math_floor_ret = math.floor(p19.Difficulty or 3);
        local math_clamp_ret = math.clamp(math_floor_ret, 1, 5);
        line(v63, "Difficulty  " .. string.rep("★", math_clamp_ret) .. string.rep("☆", 5 - math_clamp_ret), Theme.Font.BodyBold, Color3_fromRGB(106, 20, 34), 0.73, 0.2);

        if v22 > 0.7 then
            local Vector3_new_ret9 = Vector3.new(1.7 * v22, 0.13, 0.26);
            local v65 = u20 * CFrame.new(-0, p21 / 2 + 0.03, -0.5);
            local Part9 = Instance.new("Part");
            Part9.Name = "LampHood";
            Part9.Anchored = true;
            Part9.CanCollide = false;
            Part9.CanQuery = false;
            Part9.CanTouch = false;
            Part9.CastShadow = false;
            Part9.TopSurface = Enum.SurfaceType.Smooth;
            Part9.BottomSurface = Enum.SurfaceType.Smooth;
            Part9.Size = Vector3_new_ret9;
            Part9.CFrame = v65;
            Part9.Color = Color3_fromHex_ret;
            Part9.Material = Metal or SmoothPlastic;
            Part9.Parent = Model;
            local v66 = u20 * CFrame.new(-0, p21 / 2 + 0.03, -0.28);
            local Part10 = Instance.new("Part");
            Part10.Name = "LampArm";
            Part10.Anchored = true;
            Part10.CanCollide = false;
            Part10.CanQuery = false;
            Part10.CanTouch = false;
            Part10.CastShadow = false;
            Part10.TopSurface = Enum.SurfaceType.Smooth;
            Part10.BottomSurface = Enum.SurfaceType.Smooth;
            Part10.Size = Vector3.new(0.1, 0.08, 0.3);
            Part10.CFrame = v66;
            Part10.Color = Color3_fromHex_ret3;
            Part10.Material = Metal or SmoothPlastic;
            Part10.Parent = Model;
            local Vector3_new_ret10 = Vector3.new(1.5 * v22, 0.05, 0.14);
            local v67 = u20 * CFrame.new(-0, p21 / 2 - 0.05, -0.5);
            local v68 = Color3_fromRGB(204, 170, 126);
            local Neon = Enum.Material.Neon;
            local Part11 = Instance.new("Part");
            Part11.Name = "LampGlow";
            Part11.Anchored = true;
            Part11.CanCollide = false;
            Part11.CanQuery = false;
            Part11.CanTouch = false;
            Part11.CastShadow = false;
            Part11.TopSurface = Enum.SurfaceType.Smooth;
            Part11.BottomSurface = Enum.SurfaceType.Smooth;
            Part11.Size = Vector3_new_ret10;
            Part11.CFrame = v67;
            Part11.Color = v68;
            Part11.Material = Neon or SmoothPlastic;
            Part11.Parent = Model;
        end;

        local ProximityPrompt = Instance.new("ProximityPrompt");
        ProximityPrompt.Name = "MuseumPrompt";
        ProximityPrompt.ObjectText = p19.Title;
        ProximityPrompt.ActionText = "View Record";
        ProximityPrompt.MaxActivationDistance = 8;
        ProximityPrompt.RequiresLineOfSight = false;
        ProximityPrompt.KeyboardKeyCode = Enum.KeyCode.E;
        ProximityPrompt.GamepadKeyCode = Enum.KeyCode.ButtonX;
        ProximityPrompt.Exclusivity = Enum.ProximityPromptExclusivity.OnePerButton;
        ProximityPrompt:SetAttribute("SongId", p19.Id);
        ProximityPrompt.Parent = Part8;

        return Model;
    end;

    local function setShown(p69, p70) -- Line: 188
        for _, descendant in p69:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.LocalTransparencyModifier = p70 and 0 or 1;
            elseif descendant:IsA("SurfaceGui") or descendant:IsA("Light") then
                descendant.Enabled = p70;
            end;
        end;
    end;

    local function rebuild() -- Line: 198
        -- upvalues: u12 (copy), Songs (ref), RecordWall (ref), buildFrame (copy), setShown (copy)
        if u12.root then
            u12.root:Destroy();
            u12.root = nil;
        end;

        u12.frames = {};
        local v71 = {};

        for i, v in u12.walls do
            if i.Parent then
                table.insert(v71, {
                    Part = i,
                    Order = v
                });
            end;
        end;

        if #v71 == 0 then
            return;
        end;

        table.sort(v71, function(p72, p73) -- Line: 213
            return p72.Order < p73.Order;
        end);
        local v74 = {};
        local v75 = (1 / 0);

        for i, v in v71 do
            v74[i] = v.Part.Size.X - 0.1;
            v75 = math.min(v75, v.Part.Size.Y);
        end;

        local v76 = Songs.PublicList();
        local v77 = RecordWall.Layout(#v76, v74, v75);
        local Model = Instance.new("Model");
        Model.Name = "JBS_HallOfRecords";

        for i, v in v76 do
            local v78 = v77.Cells[i];

            if v78 then
                local v79 = v71[v78.Wall].Part.CFrame * CFrame.new(-v78.X, v78.Y, 0);
                local success, result = pcall(buildFrame, v, v79, v77.Height);

                if success then
                    result.Parent = Model;
                    table.insert(u12.frames, result);
                else
                    warn("[JBS UI] hall of records " .. tostring(v.Id) .. ": " .. tostring(result));
                end;
            end;
        end;

        Model.Parent = workspace;
        u12.root = Model;
        u12.plan = v77;
        local v80 = v71[1].Part:FindFirstAncestor("Museum");

        if v80 then
            local GoldRecords = v80:FindFirstChild("GoldRecords");

            if GoldRecords then
                setShown(GoldRecords, v77.Walls < 2);
            end;

            local BrowsePlaque = v80:FindFirstChild("BrowsePlaque");

            if BrowsePlaque then
                BrowsePlaque = BrowsePlaque:FindFirstChild("MuseumPrompt");
            end;

            if BrowsePlaque then
                BrowsePlaque.Enabled = #u12.frames == 0;
            end;
        end;
    end;

    local u81 = false;

    local function queue() -- Line: 257
        -- upvalues: u81 (ref), rebuild (copy)
        if u81 then
            return;
        end;

        u81 = true;
        task.delay(0.3, function() -- Line: 262
            -- upvalues: u81 (ref), rebuild (ref)
            u81 = false;
            local success, result = pcall(rebuild);

            if not success then
                warn("[JBS UI] hall of records: " .. tostring(result));
            end;
        end);
    end;

    local function attach(u82) -- Line: 271
        -- upvalues: u12 (copy), u81 (ref), rebuild (copy)
        local v83 = u82:IsA("BasePart") and u82:GetAttribute("RecordWall");

        if type(v83) == "number" and u12.walls[u82] == nil then
            u12.walls[u82] = v83;
            u82.Destroying:Connect(function() -- Line: 275
                -- upvalues: u12 (ref), u82 (copy), u81 (ref), rebuild (ref)
                u12.walls[u82] = nil;

                if u81 then
                    return;
                end;

                u81 = true;
                task.delay(0.3, function() -- Line: 262
                    -- upvalues: u81 (ref), rebuild (ref)
                    u81 = false;
                    local success, result = pcall(rebuild);

                    if not success then
                        warn("[JBS UI] hall of records: " .. tostring(result));
                    end;
                end);
            end);

            if u81 then
                return;
            end;

            u81 = true;
            task.delay(0.3, function() -- Line: 262
                -- upvalues: u81 (ref), rebuild (ref)
                u81 = false;
                local success, result = pcall(rebuild);

                if not success then
                    warn("[JBS UI] hall of records: " .. tostring(result));
                end;
            end);
        end;
    end;

    local function watch(p84) -- Line: 282
        -- upvalues: attach (copy)
        for _, descendant in p84:GetDescendants() do
            attach(descendant);
        end;

        p84.DescendantAdded:Connect(function(u85) -- Line: 286
            -- upvalues: attach (ref)
            task.defer(function() -- Line: 287
                -- upvalues: u85 (copy), attach (ref)
                if u85.Parent then
                    attach(u85);
                end;
            end);
        end);
    end;

    task.spawn(function() -- Line: 294
        -- upvalues: watch (copy)
        local JazzClub = workspace:WaitForChild("JazzClub", 60);

        if JazzClub then
            JazzClub = JazzClub:WaitForChild("Lobby", 60);
        end;

        if not JazzClub then
            return;
        end;

        local Museum = JazzClub:FindFirstChild("Museum");

        if Museum then
            watch(Museum);
        end;

        JazzClub.ChildAdded:Connect(function(p86) -- Line: 304
            -- upvalues: watch (ref)
            if p86.Name == "Museum" then
                watch(p86);
            end;
        end);
    end);
    u1.Rebuild = rebuild;
    Detail.Changed:Connect(function() -- Line: 314
        -- upvalues: u12 (copy), Detail (ref)
        if not u12.root then
            return;
        end;

        for _, descendant in u12.root:GetDescendants() do
            if descendant:IsA("SurfaceGui") then
                local v87;

                if descendant.Name == "Grooves" then
                    v87 = Detail.Lean() and 20 or 35;
                else
                    v87 = Detail.Lean() and 55 or 70;
                end;

                descendant.MaxDistance = v87;
            end;
        end;
    end);

    function u1.DevState() -- Line: 325
        -- upvalues: u12 (copy), Songs (ref)
        local v88 = {
            Frames = #u12.frames,
            Pool = #Songs.PublicList()
        };
        v88.Plan = u12.plan and { u12.plan.Walls, u12.plan.Rows, u12.plan.Height };

        return v88;
    end;
end;

return u1;