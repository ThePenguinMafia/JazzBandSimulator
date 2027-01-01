-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Products = require(Shared.Products);
local Progression = require(Shared.Progression);
local LimitedLooks = require(Shared.LimitedLooks);
local AvatarPreview = require(script.Parent:WaitForChild("AvatarPreview"));
local ShopArt = require(script.Parent:WaitForChild("ShopArt"));
local StandSkins = require(script.Parent.Parent:WaitForChild("Gameplay"):WaitForChild("StandSkins"));
local StandMesh = require(script.Parent.Parent:WaitForChild("Gameplay"):WaitForChild("StandMesh"));
local u1 = {};
local u2 = { {
        Id = "Stardust",
        Name = "Stardust",
        Looks = { "Outfit_Lava", "Finish_Lava", "Stand_BlackGold" }
    }, {
        Id = "Rainbow",
        Name = "Rainbow",
        Looks = { "Outfit_Rainbow", "Finish_Rainbow", "Stand_Rainbow" }
    }, {
        Id = "Lava",
        Name = "Lava",
        Looks = { "Stand_Lava" }
    } };
local u3 = {
    Outfit_Lava = os.time({
        year = 2026,
        month = 12,
        day = 3
    }),
    Finish_Lava = os.time({
        year = 2026,
        month = 12,
        day = 3
    }),
    Stand_BlackGold = os.time({
        year = 2026,
        month = 12,
        day = 3
    })
};

function u1.IsNew(p4) -- Line: 57
    -- upvalues: u3 (copy)
    local v5 = u3[p4];
    local v6;

    if v5 == nil then
        v6 = false;
    else
        v6 = os.time() < v5 + 2592000;
    end;

    return v6;
end;

local u7 = {
    Outfit = "Suit",
    Finish = "Instrument",
    Stand = "Stand/Chair"
};
local Color3_new_ret = Color3.new(1, 1, 1);

local function standView(p8, p9, p10, p11) -- Line: 74
    -- upvalues: StandMesh (copy), StandSkins (copy)
    local ViewportFrame = p8.new("ViewportFrame", {
        Name = "Live",
        BackgroundTransparency = 1,
        LightDirection = Vector3.new(-0.45, -1, 0.6),
        Size = UDim2.fromScale(1, 1),
        ZIndex = p11,
        Ambient = Color3.fromRGB(150, 138, 126),
        LightColor = Color3.fromRGB(255, 232, 200),
        Parent = p9
    });
    local Model = Instance.new("Model");
    Model.Name = "StandAndChair";
    local u12 = {};
    local Enum_Material = Enum.Material;

    local function part(p13, p14, p15, p16, p17, p18) -- Line: 83
        -- upvalues: Model (copy), u12 (copy)
        local Part = Instance.new("Part");
        Part.Name = p13;
        Part.Size = p14;
        Part.CFrame = p15;
        Part.Color = p16;
        Part.Material = p17;

        if p18 then
            Part.Shape = Enum.PartType.Cylinder;
        end;

        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        local Smooth = Enum.SurfaceType.Smooth;
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Smooth;
        Part.Parent = Model;
        table.insert(u12, Part);

        return Part;
    end;

    local math_rad = math.rad;
    local Color3_fromRGB_ret = Color3.fromRGB(26, 20, 18);
    local Color3_fromRGB_ret2 = Color3.fromRGB(38, 22, 14);
    local Color3_fromRGB_ret3 = Color3.fromRGB(201, 164, 92);
    local v19 = StandMesh.TemplateOf(p10) ~= nil;
    local v20 = CFrame.new(-1.75, 0, 0.3) * CFrame.Angles(0, 0.2792526803190927, 0);
    local v21 = v19 and 1.25 or 1.75;
    local v22 = v20 * CFrame.new(0, v21 - 0.11, 0.25);
    local Color3_fromRGB_ret4 = Color3.fromRGB(88, 28, 43);
    local Fabric = Enum_Material.Fabric;
    local Part = Instance.new("Part");
    Part.Name = "Seat";
    Part.Size = Vector3.new(1.7, 0.22, 1.6);
    Part.CFrame = v22;
    Part.Color = Color3_fromRGB_ret4;
    Part.Material = Fabric;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    local Smooth = Enum.SurfaceType.Smooth;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Smooth;
    Part.Parent = Model;
    table.insert(u12, Part);

    local function tube(p23, p24, p25, p26, p27, p28) -- Line: 99
        -- upvalues: part (copy)
        local Unit = (p25 - p24).Unit;
        local Unit2 = Unit:Cross(math.abs(Unit.Y) > 0.99 and Vector3.new(0, 0, 1) or Vector3.new(0, 1, 0)).Unit;

        return part(p23, Vector3.new((p25 - p24).Magnitude, p26, p26), CFrame.fromMatrix((p24 + p25) / 2, Unit, Unit2:Cross(Unit), Unit2), p27, p28, true);
    end;

    for _, v in { -0.72, 0.72 } do
        tube("FrontLeg", (v20 * CFrame.new(v, 0, -0.42)).Position, (v20 * CFrame.new(v, v21 - 0.2, -0.42)).Position, 0.15, Color3_fromRGB_ret, Enum_Material.Wood);
        tube("BackPost", (v20 * CFrame.new(v, 0, 0.95)).Position, (v20 * CFrame.new(v, v21 + 2.3, 1.12)).Position, 0.16, Color3_fromRGB_ret, Enum_Material.Wood);
    end;

    local v29 = v20 * CFrame.new(0, v21 + 1.75, 1.08) * CFrame.Angles(0.10471975511965978, 0, 0);
    local Wood = Enum_Material.Wood;
    local Part2 = Instance.new("Part");
    Part2.Name = "Backrest";
    Part2.Size = Vector3.new(1.62, 0.75, 0.14);
    Part2.CFrame = v29;
    Part2.Color = Color3_fromRGB_ret;
    Part2.Material = Wood;
    Part2.Anchored = true;
    Part2.CanCollide = false;
    Part2.CanQuery = false;
    Part2.CanTouch = false;
    Part2.CastShadow = false;
    local Smooth2 = Enum.SurfaceType.Smooth;
    Part2.TopSurface = Enum.SurfaceType.Smooth;
    Part2.BottomSurface = Smooth2;
    Part2.Parent = Model;
    table.insert(u12, Part2);
    local v30 = CFrame.new(1.6, 0, -0.1) * CFrame.Angles(0, -0.20943951023931956, 0);

    if v19 then
        local v31 = v30 * CFrame.Angles(0, 3.141592653589793, 0);
        local v32 = v31 * CFrame.new(0, 0.15, -0.05);
        local Wood2 = Enum_Material.Wood;
        local Part3 = Instance.new("Part");
        Part3.Name = "Foot";
        Part3.Size = Vector3.new(2.5, 0.3, 0.7);
        Part3.CFrame = v32;
        Part3.Color = Color3_fromRGB_ret2;
        Part3.Material = Wood2;
        Part3.Anchored = true;
        Part3.CanCollide = false;
        Part3.CanQuery = false;
        Part3.CanTouch = false;
        Part3.CastShadow = false;
        local Smooth3 = Enum.SurfaceType.Smooth;
        Part3.TopSurface = Enum.SurfaceType.Smooth;
        Part3.BottomSurface = Smooth3;
        Part3.Parent = Model;
        table.insert(u12, Part3);
        local v33 = v31 * CFrame.new(0, 1.475, -0.08);
        local Metal = Enum_Material.Metal;
        local Part4 = Instance.new("Part");
        Part4.Name = "Frame";
        Part4.Size = Vector3.new(2.84, 2.39, 0.12);
        Part4.CFrame = v33;
        Part4.Color = Color3_fromRGB_ret3;
        Part4.Material = Metal;
        Part4.Anchored = true;
        Part4.CanCollide = false;
        Part4.CanQuery = false;
        Part4.CanTouch = false;
        Part4.CastShadow = false;
        local Smooth4 = Enum.SurfaceType.Smooth;
        Part4.TopSurface = Enum.SurfaceType.Smooth;
        Part4.BottomSurface = Smooth4;
        Part4.Parent = Model;
        table.insert(u12, Part4);
        local v34 = v31 * CFrame.new(0, 1.475, 0.02);
        local Color3_fromRGB_ret5 = Color3.fromRGB(58, 17, 28);
        local SmoothPlastic = Enum_Material.SmoothPlastic;
        local Part5 = Instance.new("Part");
        Part5.Name = "Front";
        Part5.Size = Vector3.new(2.64, 2.19, 0.14);
        Part5.CFrame = v34;
        Part5.Color = Color3_fromRGB_ret5;
        Part5.Material = SmoothPlastic;
        Part5.Anchored = true;
        Part5.CanCollide = false;
        Part5.CanQuery = false;
        Part5.CanTouch = false;
        Part5.CastShadow = false;
        local Smooth5 = Enum.SurfaceType.Smooth;
        Part5.TopSurface = Enum.SurfaceType.Smooth;
        Part5.BottomSurface = Smooth5;
        Part5.Parent = Model;
        table.insert(u12, Part5);
        local v35 = v31 * CFrame.new(0, 2.65, -0.4);
        local Wood3 = Enum_Material.Wood;
        local Part6 = Instance.new("Part");
        Part6.Name = "Desk";
        Part6.Size = Vector3.new(2.9, 0.16, 1);
        Part6.CFrame = v35;
        Part6.Color = Color3_fromRGB_ret2;
        Part6.Material = Wood3;
        Part6.Anchored = true;
        Part6.CanCollide = false;
        Part6.CanQuery = false;
        Part6.CanTouch = false;
        Part6.CastShadow = false;
        local Smooth6 = Enum.SurfaceType.Smooth;
        Part6.TopSurface = Enum.SurfaceType.Smooth;
        Part6.BottomSurface = Smooth6;
        Part6.Parent = Model;
        table.insert(u12, Part6);

        for i, v in { -0.56, 0.56 } do
            local v36 = v31 * CFrame.new(v, 3.29, -0.49) * CFrame.Angles(0.5235987755982988, 0, 0) * CFrame.Angles(0, math_rad(i == 1 and 3 or -3), 0);
            local Color3_fromRGB_ret6 = Color3.fromRGB(241, 227, 203);
            local SmoothPlastic2 = Enum_Material.SmoothPlastic;
            local Part7 = Instance.new("Part");
            Part7.Name = "Sheet";
            Part7.Size = Vector3.new(1.08, 1.3, 0.02);
            Part7.CFrame = v36;
            Part7.Color = Color3_fromRGB_ret6;
            Part7.Material = SmoothPlastic2;
            Part7.Anchored = true;
            Part7.CanCollide = false;
            Part7.CanQuery = false;
            Part7.CanTouch = false;
            Part7.CastShadow = false;
            local Smooth7 = Enum.SurfaceType.Smooth;
            Part7.TopSurface = Enum.SurfaceType.Smooth;
            Part7.BottomSurface = Smooth7;
            Part7.Parent = Model;
            table.insert(u12, Part7);
        end;

        tube("LampStem", (v31 * CFrame.new(1.25, 2.73, -0.1)).Position, (v31 * CFrame.new(1.22, 4, -0.42)).Position, 0.08, Color3_fromRGB_ret3, Enum_Material.Metal);
        local v37 = v31 * CFrame.new(0.85, 4.05, -0.45);
        local Color3_fromRGB_ret6 = Color3.fromRGB(255, 220, 150);
        local Neon = Enum_Material.Neon;
        local Part7 = Instance.new("Part");
        Part7.Name = "Lamp";
        Part7.Size = Vector3.new(0.8, 0.16, 0.3);
        Part7.CFrame = v37;
        Part7.Color = Color3_fromRGB_ret6;
        Part7.Material = Neon;
        Part7.Anchored = true;
        Part7.CanCollide = false;
        Part7.CanQuery = false;
        Part7.CanTouch = false;
        Part7.CastShadow = false;
        local Smooth7 = Enum.SurfaceType.Smooth;
        Part7.TopSurface = Enum.SurfaceType.Smooth;
        Part7.BottomSurface = Smooth7;
        Part7.Parent = Model;
        table.insert(u12, Part7);
    else
        local v38 = v30 * CFrame.new(0, 0.15, 0.05);
        local Wood2 = Enum_Material.Wood;
        local Part3 = Instance.new("Part");
        Part3.Name = "Foot";
        Part3.Size = Vector3.new(2.5, 0.3, 0.7);
        Part3.CFrame = v38;
        Part3.Color = Color3_fromRGB_ret2;
        Part3.Material = Wood2;
        Part3.Anchored = true;
        Part3.CanCollide = false;
        Part3.CanQuery = false;
        Part3.CanTouch = false;
        Part3.CastShadow = false;
        local Smooth3 = Enum.SurfaceType.Smooth;
        Part3.TopSurface = Enum.SurfaceType.Smooth;
        Part3.BottomSurface = Smooth3;
        Part3.Parent = Model;
        table.insert(u12, Part3);
        local v39 = v30 * CFrame.new(0, 1.5, 0.08);
        local Metal = Enum_Material.Metal;
        local Part4 = Instance.new("Part");
        Part4.Name = "Frame";
        Part4.Size = Vector3.new(2.84, 2.39, 0.12);
        Part4.CFrame = v39;
        Part4.Color = Color3_fromRGB_ret3;
        Part4.Material = Metal;
        Part4.Anchored = true;
        Part4.CanCollide = false;
        Part4.CanQuery = false;
        Part4.CanTouch = false;
        Part4.CastShadow = false;
        local Smooth4 = Enum.SurfaceType.Smooth;
        Part4.TopSurface = Enum.SurfaceType.Smooth;
        Part4.BottomSurface = Smooth4;
        Part4.Parent = Model;
        table.insert(u12, Part4);
        local v40 = v30 * CFrame.new(0, 1.5, -0.02);
        local Color3_fromRGB_ret5 = Color3.fromRGB(58, 17, 28);
        local SmoothPlastic = Enum_Material.SmoothPlastic;
        local Part5 = Instance.new("Part");
        Part5.Name = "Front";
        Part5.Size = Vector3.new(2.64, 2.19, 0.14);
        Part5.CFrame = v40;
        Part5.Color = Color3_fromRGB_ret5;
        Part5.Material = SmoothPlastic;
        Part5.Anchored = true;
        Part5.CanCollide = false;
        Part5.CanQuery = false;
        Part5.CanTouch = false;
        Part5.CastShadow = false;
        local Smooth5 = Enum.SurfaceType.Smooth;
        Part5.TopSurface = Enum.SurfaceType.Smooth;
        Part5.BottomSurface = Smooth5;
        Part5.Parent = Model;
        table.insert(u12, Part5);
        local v41 = v30 * CFrame.new(0, 2.7, 0.35);
        local Wood3 = Enum_Material.Wood;
        local Part6 = Instance.new("Part");
        Part6.Name = "Desk";
        Part6.Size = Vector3.new(2.9, 0.16, 1);
        Part6.CFrame = v41;
        Part6.Color = Color3_fromRGB_ret2;
        Part6.Material = Wood3;
        Part6.Anchored = true;
        Part6.CanCollide = false;
        Part6.CanQuery = false;
        Part6.CanTouch = false;
        Part6.CastShadow = false;
        local Smooth6 = Enum.SurfaceType.Smooth;
        Part6.TopSurface = Enum.SurfaceType.Smooth;
        Part6.BottomSurface = Smooth6;
        Part6.Parent = Model;
        table.insert(u12, Part6);

        for _, v in { -0.56, 0.56 } do
            local v42 = v30 * CFrame.new(v, 3.3, 0.42) * CFrame.Angles(-0.5235987755982988, 0, 0);
            local Color3_fromRGB_ret6 = Color3.fromRGB(241, 227, 203);
            local SmoothPlastic2 = Enum_Material.SmoothPlastic;
            local Part7 = Instance.new("Part");
            Part7.Name = "Sheet";
            Part7.Size = Vector3.new(1.08, 1.3, 0.02);
            Part7.CFrame = v42;
            Part7.Color = Color3_fromRGB_ret6;
            Part7.Material = SmoothPlastic2;
            Part7.Anchored = true;
            Part7.CanCollide = false;
            Part7.CanQuery = false;
            Part7.CanTouch = false;
            Part7.CastShadow = false;
            local Smooth7 = Enum.SurfaceType.Smooth;
            Part7.TopSurface = Enum.SurfaceType.Smooth;
            Part7.BottomSurface = Smooth7;
            Part7.Parent = Model;
            table.insert(u12, Part7);
        end;

        tube("LampStem", (v30 * CFrame.new(-1.25, 2.75, 0.1)).Position, (v30 * CFrame.new(-1.22, 4, 0.4)).Position, 0.08, Color3_fromRGB_ret3, Enum_Material.Metal);
        local v43 = v30 * CFrame.new(-0.85, 4.05, 0.42);
        local Color3_fromRGB_ret6 = Color3.fromRGB(255, 220, 150);
        local Neon = Enum_Material.Neon;
        local Part7 = Instance.new("Part");
        Part7.Name = "Lamp";
        Part7.Size = Vector3.new(0.8, 0.16, 0.3);
        Part7.CFrame = v43;
        Part7.Color = Color3_fromRGB_ret6;
        Part7.Material = Neon;
        Part7.Anchored = true;
        Part7.CanCollide = false;
        Part7.CanQuery = false;
        Part7.CanTouch = false;
        Part7.CastShadow = false;
        local Smooth7 = Enum.SurfaceType.Smooth;
        Part7.TopSurface = Enum.SurfaceType.Smooth;
        Part7.BottomSurface = Smooth7;
        Part7.Parent = Model;
        table.insert(u12, Part7);
    end;

    Model.Parent = ViewportFrame;
    local u44 = StandSkins.Paint(u12, p10, true);
    local Camera = Instance.new("Camera");
    Camera.FieldOfView = 30;
    Camera.Parent = ViewportFrame;
    ViewportFrame.CurrentCamera = Camera;
    local u45 = nil;

    local function aim(p46) -- Line: 152
        -- upvalues: u45 (ref), ViewportFrame (copy), Camera (copy), math_rad (copy)
        u45 = p46;
        local v47 = ViewportFrame.AbsoluteSize.Y <= 1 and 1 or ViewportFrame.AbsoluteSize.X / ViewportFrame.AbsoluteSize.Y;
        local v48 = math_rad(Camera.FieldOfView / 2);
        local math_tan_ret = math.tan(v48);
        local v49 = 3.15 / (math_tan_ret * math.max(v47, 0.1));
        local v50 = math.max(2.35 / math_tan_ret, v49) + 1.7325000000000002;
        local Unit = (CFrame.Angles(0, (p46 or 0) + 0.20943951023931956, 0) * Vector3.new(0, 0.2, -1)).Unit;
        Camera.CFrame = CFrame.lookAt(Vector3.new(0, 2.05, 0) + Unit * v50, Vector3.new(0, 2.05, 0));
        ViewportFrame.LightDirection = Camera.CFrame:VectorToWorldSpace(Vector3.new(-0.45, -0.9, -1.2));
    end;

    aim(nil);
    ViewportFrame:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 162
        -- upvalues: aim (copy), u45 (ref)
        aim(u45);
    end);

    return {
        Frame = ViewportFrame,
        Aim = aim,

        Destroy = function() -- Line: 168, Name: Destroy
            -- upvalues: StandSkins (ref), u44 (copy), ViewportFrame (copy)
            StandSkins.Unpaint(u44);
            ViewportFrame:Destroy();
        end
    };
end;

function u1.new(u51, u52, p53, u54) -- Line: 176
    -- upvalues: RunService (copy), UserInputService (copy), LimitedLooks (copy), u2 (copy), Progression (copy), Color3_new_ret (copy), ShopArt (copy), Products (copy), u7 (copy), u1 (copy), AvatarPreview (copy), standView (copy), Players (copy)
    local Kit = u51.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local State = u52.State;
    local u55 = RunService:IsStudio();
    local TouchEnabled = UserInputService.TouchEnabled;
    local u56 = {
        Open = false,
        Near = false,
        Live = false,
        Index = 1,
        Angle = 0,
        Run = 0,
        ClockRun = 0,
        TagRoom = 0,
        TagSets = 0,
        Buttons = {},
        Tiles = {},
        SetButtons = {},
        SetCloth = {},
        Sale = LimitedLooks.Running(LimitedLooks.Now())
    };
    local u57 = {};

    for _, v in u2 do
        local v58 = v;
        local v59 = {};

        for _, v2 in v.Looks do
            local v60 = Progression.CosmeticById[v2];

            if v60 then
                table.insert(v59, v60);
            end;
        end;

        if #v59 > 0 then
            table.insert(u57, {
                Id = v58.Id,
                Name = v58.Name,
                Looks = v59
            });
        end;
    end;

    local u61 = new("Frame", {
        Name = "Featured",
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        ZIndex = 7,
        Size = UDim2.new(1, 0, 0, 260),
        Parent = p53
    });
    u56.Frame = u61;
    local u62 = new("Frame", {
        Name = "Face",
        BorderSizePixel = 0,
        ZIndex = 8,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(14, 9, 30),
        Parent = u61
    }, { Kit.corner(Theme.Radius.Large), new("UIScale", {
            Name = "Lift",
            Scale = 1
        }) });
    local v63 = Kit.stroke("AccentBright", 2.5, 0);
    v63.Parent = u62;
    new("UIGradient", {
        Rotation = 35,
        Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(150, 120, 80)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)) }),
        Parent = v63
    });
    local u64 = new("CanvasGroup", {
        Name = "Sky",
        BorderSizePixel = 0,
        ZIndex = 8,
        Position = UDim2.fromOffset(4, 4),
        Size = UDim2.new(1, -8, 1, -8),
        Parent = u62
    });
    u64:SetAttribute("ClipIntended", true);
    new("Frame", {
        Name = "Hairline",
        BackgroundTransparency = 1,
        ZIndex = 9,
        Position = UDim2.fromOffset(9, 9),
        Size = UDim2.new(1, -18, 1, -18),
        Parent = u62
    }, { Kit.corner(Theme.Radius.Medium), Kit.stroke("AccentBright", 1, 0.55) });
    local u65 = new("Frame", {
        Name = "Stage",
        BackgroundTransparency = 1,
        ZIndex = 10,
        Parent = u62
    });
    local u66 = new("Frame", {
        Name = "Emblem",
        BackgroundTransparency = 1,
        ZIndex = 10,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.7, 0.7),
        Parent = u65
    }, { new("UIAspectRatioConstraint", {
            AspectRatio = 1
        }) });
    local u69 = Kit.button({
        Name = "TryOn",
        Text = "Try it on",
        Style = "Ghost",
        TextSize = 16,
        Z = 12,
        Size = UDim2.fromOffset(150, 44),
        Parent = u62,

        OnClick = function() -- Line: 223, Name: OnClick
            -- upvalues: u57 (copy), u56 (copy), u51 (copy)
            local v67 = u57[u56.Index];
            local Open = u51.Open;
            local v68 = {};

            if v67 then
                v67 = v67.Looks[1].Id;
            end;

            v68.Item = v67;
            Open("Wardrobe", v68);
        end
    });
    local u70 = new("Frame", {
        Name = "Head",
        BackgroundTransparency = 1,
        ZIndex = 11,
        Parent = u62
    }, { Kit.list(Enum.FillDirection.Horizontal, 12, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center) });
    local u71 = Kit.text({
        Name = "SetName",
        Text = "",
        Font = "Display",
        Size = 44,
        Order = 1,
        Z = 11,
        Wrap = false,
        Dim = UDim2.new(0, 0, 1, 0),
        Auto = Enum.AutomaticSize.X,
        Color = Color3_new_ret,
        Parent = u70
    });
    u71.TextStrokeColor3 = Color3.fromRGB(20, 8, 40);
    u71.TextStrokeTransparency = 0.55;
    local u72 = new("UIGradient", {
        Rotation = 20,
        Parent = u71
    });
    local u73 = ShopArt.ribbon(u70, "New", 12);
    u73.Name = "NewFlag";
    u73.LayoutOrder = 2;
    local u74 = new("Frame", {
        Name = "Sets",
        BackgroundTransparency = 1,
        ZIndex = 11,
        Parent = u62
    }, { Kit.list(Enum.FillDirection.Horizontal, 8) });

    for i, v in u57 do
        u56.SetButtons[i] = Kit.button({
            Style = "Ghost",
            TextSize = 16,
            Z = 12,
            Name = "Set_" .. v.Id,
            Text = v.Name,
            Size = UDim2.new(1 / #u57, -math.ceil((#u57 - 1) * 8 / #u57), 1, 0),
            Order = i,
            Parent = u74,

            OnClick = function() -- Line: 243, Name: OnClick
                -- upvalues: u56 (copy), i (copy)
                u56.Show(i);
            end
        });
        u56.SetCloth[i] = ShopArt.setButton(u56.SetButtons[i], v.Id);
    end;

    local function lookState(p75, p76) -- Line: 251
        -- upvalues: u54 (copy), State (copy), LimitedLooks (ref), Products (ref), u55 (copy), Kit (copy)
        local v77 = u54.profile();
        local v78;

        if (v77.Owned or {})[p75.Id] == true then
            v78 = true;
        elseif p75.OldPass == nil then
            v78 = false;
        else
            v78 = State.HasPass(p75.OldPass);
        end;

        if (v77.Equipped or {})[p75.Kind] == p75.Id then
            return {
                Text = "✓ Equipped",
                Style = "Owned",
                Act = "Wardrobe",
                Owned = true,
                On = true
            };
        end;

        if v78 then
            return {
                Text = "✓ Owned",
                Style = "Owned",
                Act = "Wardrobe",
                Owned = true,
                On = true
            };
        end;

        if not LimitedLooks.OnSale(p75.Id, p76 or LimitedLooks.Now()) then
            return {
                Text = "No longer sold",
                Style = "Ghost",
                Act = "None",
                On = false,
                Gone = true
            };
        end;

        if not p75.Product then
            return {
                Style = "Gold",
                Act = "Cash",
                On = true,
                Text = "Buy · ♪ " .. Kit.Format.Number(p75.Price),
                Short = "♪ " .. Kit.Format.Number(p75.Price)
            };
        end;

        local v79 = Products.ByKey[p75.Product];

        return v79 and (not v79.Retired and v79.Id ~= 0) and {
            Style = "Gold",
            Act = "Buy",
            On = true,
            Text = "Buy · " .. u54.price(v79),
            Short = u54.price(v79)
        } or (v79 and (not v79.Retired and u55) and {
            Text = "Test grant (Studio only)",
            Short = "Test grant",
            Style = "Ghost",
            Act = "Test",
            On = true
        } or {
            Text = "Coming soon",
            Style = "Ghost",
            Act = "None",
            On = false
        });
    end;

    local function tagSets(p80) -- Line: 276
        -- upvalues: LimitedLooks (ref), u57 (copy), lookState (copy)
        local v81 = 0;

        if not LimitedLooks.Running(p80) then
            return v81;
        end;

        for i, v in u57 do
            local v82 = i;

            for _, v2 in v.Looks do
                if LimitedLooks.IsLimited(v2.Id) then
                    local v83 = lookState(v2, p80);

                    if not (v83.Owned or v83.Gone) then
                        local bit32_lshift_ret = bit32.lshift(1, v82 - 1);
                        v81 = bit32.bor(v81, bit32_lshift_ret);
                        break;
                    end;
                end;
            end;
        end;

        return v81;
    end;

    local function setHasTag(p84) -- Line: 295
        -- upvalues: u56 (copy)
        return bit32.extract(u56.TagSets, p84 - 1) == 1;
    end;

    local function press(p85) -- Line: 298
        -- upvalues: Kit (copy), lookState (copy), u51 (copy), u54 (copy), u52 (copy)
        local Item = p85.Item;
        local Buy = p85.Buy;

        if not Item or (Buy:GetAttribute("Disabled") or Buy:GetAttribute("Pending")) then
            return;
        end;

        Kit.sound("Click");
        local Act = lookState(Item).Act;

        if Act == "Wardrobe" then
            u51.Open("Wardrobe", {
                Item = Item.Id
            });

            return;
        end;

        if Act == "Buy" then
            u54.pending(Buy, function() -- Line: 308
                -- upvalues: u52 (ref), Item (copy)
                return u52.Actions.Call("Buy", {
                    key = Item.Product
                });
            end);

            return;
        end;

        if Act == "Test" then
            u54.pending(Buy, function() -- Line: 312
                -- upvalues: u52 (ref), Item (copy)
                return u52.Actions.Call("TestGrant", {
                    key = Item.Product
                });
            end);

            return;
        end;

        if Act == "Cash" then
            local v86 = Item.Price - (u54.profile().JazzCash or 0);

            if v86 > 0 then
                u54.needCash(v86);

                return;
            end;

            local u87 = Item.Name .. (Item.Kind == "Stand" and " Stand and Chair" or "");
            u51.Confirm({
                Ok = "Buy",
                Title = "Buy " .. u87 .. "?",
                Text = string.format("This costs ♪ %s Jazz Cash.", Kit.Format.Number(Item.Price))
            }, function(p88) -- Line: 322
                -- upvalues: u54 (ref), Buy (copy), u52 (ref), Item (copy), Kit (ref), u51 (ref), u87 (copy)
                if p88 then
                    local v89 = u54.pending(Buy, function() -- Line: 324
                        -- upvalues: u52 (ref), Item (ref)
                        return u52.Actions.Call("BuyCosmetic", {
                            id = Item.Id
                        });
                    end);

                    if v89 and v89.ok then
                        Kit.sound("Purchase");
                        u51.Toast("You bought " .. u87 .. "!", "Reward");
                    end;
                end;
            end);
        end;
    end;

    for i = 1, 3 do
        local v90 = new("Frame", {
            BorderSizePixel = 0,
            BackgroundTransparency = 0.3,
            ZIndex = 11,
            Visible = false,
            Name = "Look" .. i,
            BackgroundColor3 = Color3.fromRGB(8, 6, 18),
            Parent = u62
        }, { Kit.corner(Theme.Radius.Medium) });
        local u91 = Kit.stroke("AccentBright", 1.5, 0.5);
        u91.Parent = v90;
        local v92 = new("Frame", {
            Name = "View",
            BackgroundTransparency = 1,
            ZIndex = 11,
            Position = UDim2.fromOffset(6, 4),
            Size = UDim2.new(1, -12, 0, 90),
            Parent = v90
        });
        local v93 = new("Frame", {
            Name = "Drawn",
            BackgroundTransparency = 1,
            ZIndex = 11,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.92, 0.92),
            Parent = v92
        }, { new("UIAspectRatioConstraint", {
                AspectRatio = 1
            }) });
        local v94 = Kit.text({
            Name = "LookName",
            Text = "",
            Font = "BodyBold",
            Size = 16,
            Z = 12,
            Wrap = false,
            Dim = UDim2.new(1, -16, 0, 20),
            Anchor = Vector2.new(0, 1),
            Pos = UDim2.new(0, 8, 1, -66),
            X = Enum.TextXAlignment.Center,
            Parent = v90
        });
        Kit.scaleDown(v94, 12);
        local v95 = Kit.button({
            Name = "Buy",
            Text = "",
            Style = "Gold",
            TextSize = 18,
            Z = 12,
            Sound = false,
            Anchor = Vector2.new(0, 1),
            Pos = UDim2.new(0, 8, 1, -8),
            Size = UDim2.new(1, -16, 0, 52),
            Parent = v90
        });
        local v96 = ShopArt.ribbon(v90, "New", 14);
        v96.Position = UDim2.fromOffset(6, 6);
        v96.Visible = false;
        local u97 = {
            Frame = v90,
            Art = v92,
            Pic = v93,
            Name = v94,
            Buy = v95,
            Flag = v96,
            Edge = u91,
            Tag = ShopArt.limitedTag(v90, 13)
        };
        u56.Tiles[i] = u97;
        table.insert(u56.Buttons, v95);
        v95.Activated:Connect(function() -- Line: 357
            -- upvalues: press (copy), u97 (copy)
            press(u97);
        end);

        local function lit(p98) -- Line: 360
            -- upvalues: Kit (copy), u91 (copy), Theme (copy)
            Kit.tween(u91, Theme.Motion.Quick, {
                Transparency = p98 and 0 or 0.5
            });
        end;

        v90.MouseEnter:Connect(function() -- Line: 363
            -- upvalues: Kit (copy), u91 (copy), Theme (copy)
            Kit.tween(u91, Theme.Motion.Quick, {
                Transparency = 0
            });
        end);
        v90.MouseLeave:Connect(function() -- Line: 366
            -- upvalues: Kit (copy), u91 (copy), Theme (copy)
            Kit.tween(u91, Theme.Motion.Quick, {
                Transparency = 0.5
            });
        end);
        v95.SelectionGained:Connect(function() -- Line: 369
            -- upvalues: Kit (copy), u91 (copy), Theme (copy)
            Kit.tween(u91, Theme.Motion.Quick, {
                Transparency = 0
            });
        end);
        v95.SelectionLost:Connect(function() -- Line: 372
            -- upvalues: Kit (copy), u91 (copy), Theme (copy)
            Kit.tween(u91, Theme.Motion.Quick, {
                Transparency = 0.5
            });
        end);
        local _ = i;
    end;

    u56.RowTag = ShopArt.limitedTag(u62, 13);

    function u56.Refresh() -- Line: 380
        -- upvalues: LimitedLooks (ref), u56 (copy), tagSets (copy), Kit (copy), lookState (copy), u7 (ref), u1 (ref), u73 (copy)
        local v99 = LimitedLooks.Now();
        local v100 = LimitedLooks.Running(v99);
        local v101 = v100 ~= u56.Sale and true or tagSets(v99) ~= u56.TagSets;
        u56.Sale = v100;

        if v101 and u56.W then
            task.defer(u56.Relayout);
        end;

        local v102 = not v100 and "" or LimitedLooks.Clock(v99);
        local v103 = u56.Open and u56.Near and not Kit.Reduced();
        local v104 = false;

        for _, v in u56.Tiles do
            local Item = v.Item;

            if Item then
                if not v.Buy:GetAttribute("Pending") then
                    local v105 = lookState(Item, v99);
                    local Text = v105.Text;

                    if v105.Gone and (v.Thin and not v.Small) then
                        Text = "No longer\nsold";
                    elseif v.Small then
                        Text = (u7[Item.Kind] or Item.Name) .. "\n" .. (v105.Short or Text);
                    elseif v.Thin and v105.Short then
                        Text = "Buy\n" .. v105.Short;
                    end;

                    Kit.setButtonText(v.Buy, Text);
                    Kit.setStyle(v.Buy, v105.Style);
                    Kit.setEnabled(v.Buy, v105.On);
                    v.Edge.Thickness = v105.Owned and 2.5 or 1.5;
                    local v106 = v100 and not (v105.Owned or v105.Gone) and LimitedLooks.IsLimited(Item.Id);
                    v.Limited = v106;
                    local v107 = v.Limited and v.TagFits == true;
                    v.Tag.Frame.Visible = v107;

                    if v107 then
                        v.Tag.Clock.Text = v102;
                    end;

                    v.Tag.Set(v107 and v103);
                    local Flag = v.Flag;
                    local v108 = not (v105.Owned or v105.Gone);

                    if v108 then
                        if v.HasArt == true then
                            v108 = u1.IsNew(Item.Id) and not u73.Visible;

                            if v108 then
                                if v107 then
                                    v107 = v.TagMode == "Beside";
                                end;

                                v108 = not v107;
                            end;
                        else
                            v108 = false;
                        end;
                    end;

                    Flag.Visible = v108;
                end;
            else
                v.Limited = false;
                v.Tag.Frame.Visible = false;
                v.Tag.Set(false);
            end;

            if not v104 then
                if v.Item == nil then
                    v104 = false;
                else
                    v104 = v.Limited == true;
                end;
            end;
        end;

        local RowTag = u56.RowTag;

        if v100 then
            if u56.RowMode ~= true then
                v104 = false;
            end;
        else
            v104 = v100;
        end;

        RowTag.Frame.Visible = v104;

        if v104 then
            RowTag.Clock.Text = v102;
        end;

        RowTag.Set(v104 and v103);
    end;

    local function equipped(p109) -- Line: 444
        -- upvalues: u54 (copy), Progression (ref)
        local v110 = (u54.profile().Equipped or {})[p109];

        if v110 then
            v110 = Progression.CosmeticById[v110];
        end;

        if v110 and v110.Kind == p109 then
            return v110;
        end;

        return nil;
    end;

    local function inSet(p111) -- Line: 449
        -- upvalues: u57 (copy), u56 (copy)
        for _, v in u57[u56.Index].Looks do
            if v.Kind == p111 then
                return v;
            end;
        end;

        return nil;
    end;

    local function avatarSpec() -- Line: 457
        -- upvalues: AvatarPreview (ref), u54 (copy), State (copy), Kit (copy), u57 (copy), u56 (copy), Progression (ref)
        local v112, v113 = AvatarPreview.Favourite(u54.profile(), State);
        local v114 = {
            Mode = "Seated",
            Name = "",
            Title = "",
            VIP = false,
            Play = not Kit.Reduced(),
            Chair = v112,
            Instrument = v113
        };
        local v115 = nil;

        for _, v in u57[u56.Index].Looks do
            if v.Kind == "Outfit" then
                v115 = v;
                break;
            end;
        end;

        if not v115 then
            v115 = (u54.profile().Equipped or {}).Outfit;

            if v115 then
                v115 = Progression.CosmeticById[v115];
            end;

            if not v115 or v115.Kind ~= "Outfit" then
                v115 = nil;
            end;
        end;

        v114.Outfit = v115;
        local v116 = nil;

        for _, v in u57[u56.Index].Looks do
            if v.Kind == "Finish" then
                v116 = v;
                break;
            end;
        end;

        if not v116 then
            v116 = (u54.profile().Equipped or {}).Finish;

            if v116 then
                v116 = Progression.CosmeticById[v116];
            end;

            if not v116 or v116.Kind ~= "Finish" then
                v116 = nil;
            end;
        end;

        v114.Finish = v116;
        local v117 = nil;

        for _, v in u57[u56.Index].Looks do
            if v.Kind == "Stand" then
                v117 = v;
                break;
            end;
        end;

        if not v117 then
            v117 = (u54.profile().Equipped or {}).Stand;

            if v117 then
                v117 = Progression.CosmeticById[v117];
            end;

            if not v117 or v117.Kind ~= "Stand" then
                v117 = nil;
            end;
        end;

        v114.Stand = v117;
        local v118 = nil;

        for _, v in u57[u56.Index].Looks do
            if v.Kind == "Stand" then
                v118 = v;
                break;
            end;
        end;

        v114.ShowStand = v118 ~= nil;

        return v114;
    end;

    local function dropTile(p119) -- Line: 464
        local View = p119.View;
        p119.View = nil;
        p119.Pic.Visible = true;

        if View then
            View.Destroy();
        end;
    end;

    local function liveTile(p120) -- Line: 472
        -- upvalues: standView (ref), Kit (copy), AvatarPreview (ref), u54 (copy), State (copy), TouchEnabled (copy), Progression (ref)
        local Item = p120.Item;

        if p120.View or not (Item and (p120.Frame.Visible and p120.CanLive)) then
            return;
        end;

        if Item.Kind == "Stand" then
            local success, result = pcall(standView, Kit, p120.Art, Item, 11);
            local v121;

            if success then
                v121 = result;
            else
                v121 = nil;
            end;

            p120.View = v121;

            if not success then
                warn("[JBS UI] shop stand view: " .. tostring(result));
                local Live = p120.Art:FindFirstChild("Live");

                if Live then
                    Live:Destroy();
                end;
            end;
        elseif Item.Kind == "Finish" then
            local _, v122 = AvatarPreview.Favourite(u54.profile(), State);
            local u123 = Kit.instrumentPreview(v122, p120.Art, 11);

            if u123.Model == nil then
                u123:SetInstrument("AltoSax");
            end;

            u123:SetFinish(Item);
            u123:SetLive(true, false);

            if u123.Live then
                if not TouchEnabled then
                    u123:SetSpin(true);
                end;

                p120.View = {
                    Destroy = function() -- Line: 499, Name: Destroy
                        -- upvalues: u123 (copy)
                        u123:Destroy();
                    end
                };
            else
                u123:Destroy();
            end;
        elseif Item.Kind == "Outfit" and not TouchEnabled then
            local Dance = (u54.profile().Equipped or {}).Dance;

            if Dance then
                Dance = Progression.CosmeticById[Dance];
            end;

            if not Dance or Dance.Kind ~= "Dance" then
                Dance = nil;
            end;

            local v124 = Dance or Progression.CosmeticById.Dance_Sway;
            local u125 = AvatarPreview.new(Kit, p120.Art, {
                Z = 11
            });
            u125.Tag.Visible = false;
            u125.SetActive(true);
            local Show = u125.Show;
            local v126 = {
                Mode = "Dance",
                Name = "",
                Title = ""
            };

            if Kit.Reduced() then
                v124 = nil;
            end;

            v126.Dance = v124;
            v126.Outfit = Item;
            Show(v126);

            if u125.DevState().Model then
                p120.View = {
                    Destroy = function() -- Line: 512, Name: Destroy
                        -- upvalues: u125 (copy)
                        u125.SetActive(false);
                        u125.Frame:Destroy();
                        u125.Tag:Destroy();
                    end
                };
            else
                u125.SetActive(false);
                u125.Frame:Destroy();
                u125.Tag:Destroy();
            end;
        end;

        p120.Pic.Visible = p120.View == nil;
    end;

    local function goLive() -- Line: 525
        -- upvalues: u56 (copy), AvatarPreview (ref), Kit (copy), u65 (copy), avatarSpec (copy), liveTile (copy)
        if not u56.Preview then
            u56.Preview = AvatarPreview.new(Kit, u65, {
                Z = 11
            });
            u56.Preview.Tag.Visible = false;
        end;

        u56.Preview.SetActive(true);
        u56.Preview.Show((avatarSpec()));

        for _, v in u56.Tiles do
            liveTile(v);
        end;
    end;

    local function goStill() -- Line: 536
        -- upvalues: u56 (copy), u66 (copy)
        u56.Live = false;

        if u56.Preview then
            u56.Preview.SetActive(false);
        end;

        for _, v in u56.Tiles do
            local View = v.View;
            v.View = nil;
            v.Pic.Visible = true;

            if View then
                View.Destroy();
            end;
        end;

        u66.Visible = true;

        if u56.Spin then
            u56.Spin:Disconnect();
            u56.Spin = nil;
        end;
    end;

    local function spin() -- Line: 551
        -- upvalues: u56 (copy), TouchEnabled (copy), Kit (copy), RunService (ref)
        if u56.Spin or (TouchEnabled or Kit.Reduced()) then
            return;
        end;

        u56.Spin = RunService.RenderStepped:Connect(function(p127) -- Line: 555
            -- upvalues: u56 (ref)
            u56.Angle = (u56.Angle + p127 * 0.3490658503988659) % 6.283185307179586;

            for _, v in u56.Tiles do
                if v.View and v.View.Aim then
                    v.View.Aim(u56.Angle);
                end;
            end;
        end);
    end;

    local function update() -- Line: 565
        -- upvalues: u56 (copy), Kit (copy), Theme (copy), goLive (copy), TouchEnabled (copy), RunService (ref), u66 (copy), Players (ref), goStill (copy)
        local v128 = u56;
        v128.Run = v128.Run + 1;
        local Run = u56.Run;

        if u56.Open and (u56.Near and not Kit.LowGraphics()) then
            if u56.Live then
                return;
            end;

            task.delay(Theme.Motion.Open * 0.8, function() -- Line: 573
                -- upvalues: u56 (ref), Run (copy), goLive (ref), TouchEnabled (ref), Kit (ref), RunService (ref), u66 (ref), Players (ref)
                if u56.Run ~= Run or not u56.Open then
                    return;
                end;

                u56.Live = true;
                u56.LiveRun = (u56.LiveRun or 0) + 1;
                local LiveRun = u56.LiveRun;
                local success, result = pcall(goLive);

                if not success then
                    warn("[JBS UI] shop stage: " .. tostring(result));
                end;

                if not (u56.Spin or (TouchEnabled or Kit.Reduced())) then
                    u56.Spin = RunService.RenderStepped:Connect(function(p129) -- Line: 555
                        -- upvalues: u56 (ref)
                        u56.Angle = (u56.Angle + p129 * 0.3490658503988659) % 6.283185307179586;

                        for _, v in u56.Tiles do
                            if v.View and v.View.Aim then
                                v.View.Aim(u56.Angle);
                            end;
                        end;
                    end);
                end;

                while u56.Live and u56.LiveRun == LiveRun do
                    local v130;

                    if u56.Preview == nil then
                        v130 = false;
                    else
                        v130 = u56.Preview.DevState().Model;
                    end;

                    u66.Visible = not v130;

                    if not v130 and (u56.Preview and (Players.LocalPlayer and Players.LocalPlayer.Character)) then
                        u56.Preview.Refresh();
                        u66.Visible = not u56.Preview.DevState().Model;
                    end;

                    task.wait(1);
                end;
            end);

            return;
        end;

        if u56.Open and u56.Live then
            task.delay(4, function() -- Line: 599
                -- upvalues: u56 (ref), Run (copy), goStill (ref)
                if u56.Run == Run then
                    goStill();
                end;
            end);

            return;
        end;

        goStill();
    end;

    local function tick() -- Line: 611
        -- upvalues: LimitedLooks (ref), u56 (copy), Kit (copy)
        local v131 = LimitedLooks.Now();

        if LimitedLooks.Running(v131) ~= u56.Sale then
            u56.Refresh();

            return;
        end;

        local v132 = LimitedLooks.Clock(v131);
        local v133 = u56.Open and u56.Near and not Kit.Reduced();

        for _, v in u56.Tiles do
            local Tag = v.Tag;

            if Tag.Frame.Visible then
                Tag.Clock.Text = v132;
            end;

            Tag.Set(v133 and Tag.Frame.Visible and v.Frame.Visible);
        end;

        local RowTag = u56.RowTag;

        if RowTag.Frame.Visible then
            RowTag.Clock.Text = v132;
        end;

        if v133 then
            v133 = RowTag.Frame.Visible;
        end;

        RowTag.Set(v133);
    end;

    local function clocks() -- Line: 632
        -- upvalues: u56 (copy), tick (copy), u61 (copy), LimitedLooks (ref)
        local v134 = u56;
        v134.ClockRun = v134.ClockRun + 1;
        local ClockRun = u56.ClockRun;
        tick();

        if not (u56.Open and (u56.Near and u56.Sale)) then
            return;
        end;

        task.spawn(function() -- Line: 639
            -- upvalues: u56 (ref), ClockRun (copy), u61 (ref), LimitedLooks (ref), tick (ref)
            while u56.ClockRun == ClockRun and (u56.Open and (u56.Near and (u56.Sale and u61.Parent ~= nil))) do
                task.wait(LimitedLooks.Wait(LimitedLooks.Now(), 1));

                if u56.ClockRun ~= ClockRun or u61.Parent == nil then
                    return;
                end;

                tick();
            end;
        end);
    end;

    function u56.SetOpen(p135) -- Line: 649
        -- upvalues: u56 (copy), update (copy), clocks (copy)
        if u56.Open ~= p135 then
            u56.Open = p135;

            for _, v in u56.SetCloth do
                v.Spin(p135);
            end;

            update();

            if p135 then
                u56.Shimmer();
            end;

            clocks();
        end;
    end;

    function u56.SetNear(p136) -- Line: 662
        -- upvalues: u56 (copy), update (copy), clocks (copy)
        if u56.Near ~= p136 then
            u56.Near = p136;
            update();
            clocks();
        end;
    end;

    local u137 = nil;

    local function placeSky() -- Line: 672
        -- upvalues: u56 (copy)
        local Sky = u56.Sky;

        if Sky and u56.StageX then
            Sky.Rays.Position = UDim2.fromScale(u56.StageX, u56.StageY);
            Sky.Lamp.Position = UDim2.fromScale(u56.StageX, u56.StageY);

            if Sky.Moon then
                Sky.Moon.Visible = u56.MoonX ~= nil;

                if u56.MoonX then
                    Sky.Moon.Position = UDim2.fromScale(u56.MoonX, 0.22);
                end;
            end;
        end;
    end;

    local function setNewFlag() -- Line: 688
        -- upvalues: LimitedLooks (ref), u57 (copy), u56 (copy), u1 (ref), u73 (copy)
        local v138 = LimitedLooks.Now();
        local v139 = true;

        for _, v in u57[u56.Index].Looks do
            v139 = v139 and u1.IsNew(v.Id) and LimitedLooks.OnSale(v.Id, v138);
        end;

        if v139 then
            v139 = u56.FlagFits == true;
        end;

        u73.Visible = v139;
    end;

    function u56.Show(p140) -- Line: 696
        -- upvalues: u57 (copy), u56 (copy), u137 (ref), ShopArt (ref), u64 (copy), u72 (copy), Color3_new_ret (ref), u66 (copy), new (copy), u71 (copy), u7 (ref), setNewFlag (copy), goLive (copy)
        local v141 = u57[p140];

        if not v141 then
            return;
        end;

        u56.Index = p140;

        for i, v in u56.SetCloth do
            v.Lit(i == p140);
        end;

        if u137 ~= v141.Id then
            u137 = v141.Id;

            if u56.RayTurn then
                u56.RayTurn:Cancel();
                u56.RayTurn = nil;
            end;

            u56.Sky = ShopArt.sky(u64, u137);
            local v142 = ShopArt.Palette[u137] or ShopArt.Palette.Passes;
            u72.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 240, 196)),
                ColorSequenceKeypoint.new(0.45, v142.Edge:Lerp(Color3_new_ret, 0.25)),
                ColorSequenceKeypoint.new(0.6, Color3_new_ret),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(240, 200, 120))
            });
            u66:ClearAllChildren();
            new("UIAspectRatioConstraint", {
                AspectRatio = 1,
                Parent = u66
            });
            ShopArt.lookIcon(v141.Looks[1].Kind, u137, u66);
            u56.Shimmer();
        end;

        u71.Text = string.upper(v141.Name);

        for i, v in u56.Tiles do
            local v143 = v141.Looks[i];

            if v.Item ~= v143 then
                local View = v.View;
                v.View = nil;
                v.Pic.Visible = true;

                if View then
                    View.Destroy();
                end;

                v.Item = v143;
                v.Pic:ClearAllChildren();
                new("UIAspectRatioConstraint", {
                    AspectRatio = 1,
                    Parent = v.Pic
                });

                if v143 then
                    ShopArt.lookIcon(v143.Kind, v141.Id, v.Pic);
                    v.Name.Text = u7[v143.Kind] or v143.Name;
                end;
            end;

            v.Frame.Visible = v143 ~= nil;
        end;

        setNewFlag();
        u56.Refresh();
        u56.Relayout();

        if u56.Live then
            local success, result = pcall(goLive);

            if not success then
                warn("[JBS UI] shop stage: " .. tostring(result));
            end;
        end;
    end;

    function u56.Shimmer() -- Line: 750
        -- upvalues: u56 (copy), TouchEnabled (copy), Kit (copy), Theme (copy)
        u56.ShimmerRun = (u56.ShimmerRun or 0) + 1;
        local ShimmerRun = u56.ShimmerRun;

        if TouchEnabled or (Kit.Reduced() or not (u56.Open and u56.Sky)) then
            return;
        end;

        local Sky = u56.Sky;

        if not u56.RayTurn then
            u56.RayTurn = game:GetService("TweenService"):Create(Sky.Rays, TweenInfo.new(90, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {
                Rotation = 360
            });
        end;

        u56.RayTurn:Play();
        task.spawn(function() -- Line: 761
            -- upvalues: u56 (ref), ShimmerRun (copy), Sky (copy), Kit (ref), Theme (ref)
            local Random_new_ret = Random.new();

            while u56.Open and (u56.ShimmerRun == ShimmerRun and (u56.Sky == Sky and not Kit.Reduced())) do
                if u56.Near and #Sky.Stars > 0 then
                    local v144 = Sky.Stars[Random_new_ret:NextInteger(1, #Sky.Stars)];
                    Kit.tween(v144, Theme.Motion.Slow, {
                        BackgroundTransparency = Random_new_ret:NextNumber(0, 0.75)
                    }, Theme.Motion.EaseSoft);
                end;

                task.wait(0.3);
            end;

            if (u56.ShimmerRun == ShimmerRun or not u56.Open) and u56.RayTurn then
                u56.RayTurn:Pause();
            end;
        end);
    end;

    local function tileWidth(p145, p146, p147) -- Line: 780
        return math.floor((p145 - (p147 - 1) * p146) / p147);
    end;

    local function tagPlan(p148, p149) -- Line: 789
        -- upvalues: u56 (copy), ShopArt (ref), Kit (copy)
        if not u56.Sale then
            return nil, 0, 0, 0;
        end;

        local math_min_ret = math.min(ShopArt.LimitedWidth, p148 - 8);
        local v150 = u56.Tiles[1].Tag.Fit(math_min_ret);
        local v151 = p149 - math.max(52, Kit.MinTouch) - 11 - 20 - 6;

        if math.max(40, v150 + 2) <= v151 and p148 - 12 - math_min_ret - 6 >= math.floor(v151 * 0.92) then
            return "Beside", math_min_ret, v150, 0;
        end;

        return "Strip", math_min_ret, v150, math.max(0, v150 + 8 + (v151 >= 80 and 80 or (v151 >= 40 and 40 or 0)) - v151);
    end;

    local function tagGrow(p152, p153, p154) -- Line: 804
        -- upvalues: u57 (copy), u56 (copy), tagPlan (copy)
        local v155 = 0;

        for i, v in u57 do
            if bit32.extract(u56.TagSets, i - 1) == 1 then
                local math_max_ret = math.max(1, #v.Looks);
                local _, _, _, v156 = tagPlan(math.floor((p152 - (math_max_ret - 1) * p153) / math_max_ret), p154);
                v155 = math.max(v155, v156);
            end;
        end;

        return v155;
    end;

    local function tiles(p157, p158, p159, p160, p161, p162) -- Line: 815
        -- upvalues: u57 (copy), u56 (copy), Kit (copy), tagPlan (copy), liveTile (copy)
        local math_max_ret = math.max(1, #u57[u56.Index].Looks);
        local math_floor_ret = math.floor((p159 - (math_max_ret - 1) * p161) / math_max_ret);
        local math_max_ret2 = math.max(52, Kit.MinTouch);
        local v163, v164, v165;

        if p162 or bit32.extract(u56.TagSets, u56.Index - 1) ~= 1 then
            v163 = nil;
            v164 = 0;
            v165 = 0;
        else
            v163, v164, v165 = tagPlan(math_floor_ret, p160);
        end;

        local v166 = v163 ~= "Strip" and 0 or v165 + 8;
        u56.TagMode = v163;

        for i, v in u56.Tiles do
            v.Frame.Position = UDim2.fromOffset(p157 + (i - 1) * (math_floor_ret + p161), p158);
            v.Frame.Size = UDim2.fromOffset(math_floor_ret, p160);
            v.Buy.Size = UDim2.new(1, -12, 0, math_max_ret2);
            v.Buy.Position = UDim2.new(0, 6, 1, -6);
            Kit.minText(v.Buy.Label, math_floor_ret < 150 and 15 or 18);
            v.Name.Size = UDim2.new(1, -12, 0, 20);
            v.Name.Position = UDim2.new(0, 6, 1, -(math_max_ret2 + 11));
            local v167 = p160 - math_max_ret2 - 11 - 20 - 6 - v166;
            v.Small = v167 < -8;
            v.Thin = math_floor_ret < 130;
            v.Name.Visible = not v.Small;
            local CanLive = v.CanLive;
            v.HasArt = v167 >= 40;
            v.CanLive = v167 >= 80;
            v.Art.Visible = v.HasArt;
            v.Art.Position = UDim2.fromOffset(6, v166 + 4);
            v.Art.Size = UDim2.new(1, v163 ~= "Beside" and -12 or -(v164 + 12 + 6), 0, (math.max(v167, 1)));
            v.Flag.Position = UDim2.fromOffset(6, v166 + 6);
            v.TagFits = v163 ~= nil;
            v.TagMode = v163;

            if v163 then
                v.Tag.Fit(v164);
                local Frame = v.Tag.Frame;
                local v168;

                if v163 == "Beside" then
                    v168 = UDim2.fromOffset(math_floor_ret - 6 - v164 / 2, v165 / 2 + 5);
                else
                    v168 = UDim2.fromOffset(math_floor_ret / 2, v166 / 2 + 4);
                end;

                Frame.Position = v168;
            else
                v.Tag.Frame.Visible = false;
                v.Tag.Set(false);
            end;

            if v.CanLive then
                if not CanLive and u56.Live then
                    local success, result = pcall(liveTile, v);

                    if not success then
                        warn("[JBS UI] shop tile view: " .. tostring(result));
                    end;
                end;
            else
                local View = v.View;
                v.View = nil;
                v.Pic.Visible = true;

                if View then
                    View.Destroy();
                end;
            end;
        end;
    end;

    function u56.Relayout() -- Line: 866
        -- upvalues: u56 (copy)
        if u56.W then
            u56.Layout(u56.W, u56.ViewH);
        end;
    end;

    function u56.Layout(p169, p170) -- Line: 871
        -- upvalues: u56 (copy), LimitedLooks (ref), tagSets (copy), Kit (copy), tagGrow (copy), u70 (copy), u69 (copy), u74 (copy), u65 (copy), tiles (copy), u71 (copy), u61 (copy), setNewFlag (copy), placeSky (copy)
        u56.W = p169;
        u56.ViewH = p170;
        local v171 = LimitedLooks.Now();
        u56.Sale = LimitedLooks.Running(v171);
        u56.TagSets = tagSets(v171);
        u56.RowMode = false;
        local math_max_ret = math.max(44, Kit.MinTouch);
        local v172, v173;

        if p169 < 560 then
            local math_clamp_ret = math.clamp(p170 * 0.34, 140, 220);
            local math_floor_ret = math.floor(math_clamp_ret);
            local v174 = math.max(52, Kit.MinTouch) + 11 + 20 + 8;
            v172 = tagGrow(p169 - 28, 6, v174);
            local v175 = v174 + v172;
            v173 = math_max_ret + 12 + 12 + math_max_ret + 4 + math_floor_ret + 4 + v175 + 14;
            local UDim2_fromOffset_ret = UDim2.fromOffset(18, 12);
            local UDim2_new_ret = UDim2.new(1, -160, 0, math_max_ret);
            u70.Position = UDim2_fromOffset_ret;
            u70.Size = UDim2_new_ret;
            local UDim2_new_ret2 = UDim2.new(1, -132, 0, 14);
            local UDim2_fromOffset_ret2 = UDim2.fromOffset(116, math_max_ret);
            u69.Position = UDim2_new_ret2;
            u69.Size = UDim2_fromOffset_ret2;
            local UDim2_fromOffset_ret3 = UDim2.fromOffset(16, math_max_ret + 12 + 12);
            local UDim2_new_ret3 = UDim2.new(1, -32, 0, math_max_ret);
            u74.Position = UDim2_fromOffset_ret3;
            u74.Size = UDim2_new_ret3;
            local UDim2_fromOffset_ret4 = UDim2.fromOffset(16, math_max_ret + 12 + 12 + math_max_ret + 4);
            local UDim2_new_ret4 = UDim2.new(1, -32, 0, math_floor_ret);
            u65.Position = UDim2_fromOffset_ret4;
            u65.Size = UDim2_new_ret4;
            tiles(14, v173 - 14 - v175, p169 - 28, v175, 6);
            Kit.minText(u71, 26);
            u56.FlagFits = p169 - 160 >= 208;
            u69.Visible = true;
            u56.StageX = 0.5;
            u56.StageY = (math_max_ret + 12 + 12 + math_max_ret + 4 + math_floor_ret / 2) / v173;
            u56.MoonX = nil;
        elseif p170 < 300 then
            local v176;

            if p170 < 190 then
                v176 = math_max_ret + 11 + 6 + math.max(52, Kit.MinTouch) + 12 + 11;
            else
                local math_clamp_ret = math.clamp(p170 - 6, 168, 224);
                v176 = math.floor(math_clamp_ret);
            end;

            local math_clamp_ret = math.clamp(p169 * 0.24, 130, 230);
            local math_floor_ret = math.floor(math_clamp_ret);
            local v177 = math_floor_ret + 18;
            local v178 = p169 - v177 - 14;
            local math_min_ret = math.min(v178 * 0.64, 370);
            local math_floor_ret2 = math.floor(math_min_ret);
            local v179 = math_max_ret + 11 + 6;
            local v180 = v176 - (math_max_ret + 11 + 6) - 11;
            v172 = tagGrow(v178, 8, v180);

            if v172 > 0 and u56.Sale then
                local v181 = u56.RowTag.Fit(v178, true);

                if v181 + 6 < v172 then
                    v172 = v181 + 6;
                    u56.RowMode = true;
                    u56.RowTag.Frame.Position = UDim2.fromOffset(v177 + v178 / 2, v179 - 1 + v181 / 2);
                end;
            end;

            v173 = v176 + v172;
            local v182 = u56.RowMode and bit32.extract(u56.TagSets, u56.Index - 1) == 1;
            u56.RowMode = v182;
            local UDim2_fromOffset_ret = UDim2.fromOffset(10, 8);
            local UDim2_fromOffset_ret2 = UDim2.fromOffset(math_floor_ret, v173 - 16);
            u65.Position = UDim2_fromOffset_ret;
            u65.Size = UDim2_fromOffset_ret2;
            local UDim2_fromOffset_ret3 = UDim2.fromOffset(v177, 11);
            local UDim2_fromOffset_ret4 = UDim2.fromOffset(v178 - math_floor_ret2 - 8, math_max_ret);
            u70.Position = UDim2_fromOffset_ret3;
            u70.Size = UDim2_fromOffset_ret4;
            local UDim2_fromOffset_ret5 = UDim2.fromOffset(v177 + v178 - math_floor_ret2, 11);
            local UDim2_fromOffset_ret6 = UDim2.fromOffset(math_floor_ret2, math_max_ret);
            u74.Position = UDim2_fromOffset_ret5;
            u74.Size = UDim2_fromOffset_ret6;

            if u56.RowMode then
                tiles(v177, v179 + v172, v178, v180, 8, true);
            else
                tiles(v177, v179, v178, v180 + v172, 8);
            end;

            Kit.minText(u71, v178 - math_floor_ret2 - 8 < 150 and 19 or 26);
            u56.FlagFits = v178 - math_floor_ret2 - 8 > 260;
            u69.Visible = false;
            u56.StageX = (math_floor_ret / 2 + 10) / p169;
            u56.StageY = 0.5;
            u56.MoonX = nil;
        else
            local math_clamp_ret = math.clamp(p170 * 0.66, 256, 350);
            local math_floor_ret = math.floor(math_clamp_ret);
            local math_clamp_ret2 = math.clamp(p169 * 0.33, 210, 400);
            local math_floor_ret2 = math.floor(math_clamp_ret2);
            local v183 = math_floor_ret2 + 30;
            local v184 = p169 - v183 - 18;
            local math_min_ret = math.min(v184 * 0.48, 364);
            local math_floor_ret3 = math.floor(math_min_ret);
            local v185 = math.max(48, math_max_ret) + 16 + 12;
            v172 = tagGrow(v184, 12, math_floor_ret - v185 - 18);
            v173 = math_floor_ret + v172;
            local UDim2_fromOffset_ret = UDim2.fromOffset(16, 10);
            local UDim2_fromOffset_ret2 = UDim2.fromOffset(math_floor_ret2, v173 - 20 - math_max_ret);
            u65.Position = UDim2_fromOffset_ret;
            u65.Size = UDim2_fromOffset_ret2;
            local UDim2_fromOffset_ret3 = UDim2.fromOffset(math.floor((math_floor_ret2 - 150) / 2) + 16, v173 - 16 - math_max_ret);
            local UDim2_fromOffset_ret4 = UDim2.fromOffset(150, math_max_ret);
            u69.Position = UDim2_fromOffset_ret3;
            u69.Size = UDim2_fromOffset_ret4;
            local UDim2_fromOffset_ret5 = UDim2.fromOffset(v183, 16);
            local UDim2_fromOffset_ret6 = UDim2.fromOffset(v184 - math_floor_ret3 - 8, 48);
            u70.Position = UDim2_fromOffset_ret5;
            u70.Size = UDim2_fromOffset_ret6;
            local UDim2_fromOffset_ret7 = UDim2.fromOffset(v183 + v184 - math_floor_ret3, 18);
            local UDim2_fromOffset_ret8 = UDim2.fromOffset(math_floor_ret3, math_max_ret);
            u74.Position = UDim2_fromOffset_ret7;
            u74.Size = UDim2_fromOffset_ret8;
            tiles(v183, v185, v184, v173 - v185 - 18, 12);
            Kit.minText(u71, v184 - math_floor_ret3 - 8 < 300 and 30 or 44);
            u56.FlagFits = v184 - math_floor_ret3 - 8 > 250;
            u69.Visible = true;
            u56.StageX = (math_floor_ret2 / 2 + 16) / p169;
            u56.StageY = 0.46;
            u56.MoonX = (math_floor_ret2 * 0.9 + 16) / p169;
        end;

        u61.Size = UDim2.new(1, 0, 0, v173);
        u56.TagRoom = v172;
        setNewFlag();
        placeSky();
        u56.Refresh();

        return v173;
    end;

    function u56.Enter() -- Line: 960
        -- upvalues: Kit (copy), u62 (copy), Theme (copy)
        if Kit.Reduced() then
            return;
        end;

        u62.Lift.Scale = 0.96;
        Kit.tween(u62.Lift, Theme.Motion.Long, {
            Scale = 1
        }, Theme.Motion.EaseBack);
    end;

    function u56.DevState() -- Line: 968
        -- upvalues: u56 (copy), u57 (copy), LimitedLooks (ref)
        local v186 = {};
        local v187 = {};

        for i, v in u56.Tiles do
            v186[i] = v.View ~= nil;
            local Frame = v.Tag.Frame;
            local v188 = {};
            v188.Shown = Frame.Visible and v.Frame.Visible;
            v188.Moving = v.Tag.On;
            v188.Clock = v.Tag.Clock.Text;
            v188.Buy = v.Buy.Label.Text;
            v188.W = Frame.Size.X.Offset;
            v188.H = Frame.Size.Y.Offset;
            v188.X = Frame.Position.X.Offset;
            v188.Y = Frame.Position.Y.Offset;
            v187[i] = v188;
        end;

        local Frame = u56.RowTag.Frame;
        local v189 = {
            Set = u57[u56.Index].Id,
            Open = u56.Open,
            Near = u56.Near,
            Live = u56.Live
        };
        local v190 = u56.Preview and u56.Preview.DevState();
        v189.Avatar = v190;
        v189.Tiles = v186;
        v189.Limited = {
            Sale = u56.Sale,
            Ends = LimitedLooks.Ends,
            Mode = u56.RowMode and "Row" or u56.TagMode,
            Room = u56.TagRoom,
            Tags = v187,
            TagSets = u56.TagSets,
            Row = {
                Shown = Frame.Visible,
                Moving = u56.RowTag.On,
                Clock = u56.RowTag.Clock.Text,
                W = Frame.Size.X.Offset,
                H = Frame.Size.Y.Offset
            }
        };

        return v189;
    end;

    u56.Show(1);

    return u56;
end;

function u1.Products() -- Line: 988
    -- upvalues: u2 (copy), Progression (copy), Products (copy)
    local v191 = {};

    for _, v in u2 do
        for _, v2 in v.Looks do
            local v192 = Progression.CosmeticById[v2];
            local v193 = v192 and v192.Product and Products.ByKey[v192.Product];

            if v193 and not v193.Retired then
                table.insert(v191, v193);
            end;
        end;
    end;

    return v191;
end;

return u1;