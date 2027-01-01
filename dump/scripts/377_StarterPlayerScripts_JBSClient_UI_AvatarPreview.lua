-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Chairs = require(Shared.Chairs);
local Progression = require(Shared.Progression);
local DressCut = require(Shared:WaitForChild("DressCut"));
local Gameplay = script.Parent.Parent:WaitForChild("Gameplay");
local Anim = Gameplay:WaitForChild("Anim");
local Rig = require(Anim:WaitForChild("Rig"));
local Dances = require(Anim:WaitForChild("Dances"));
local LookProps = require(Gameplay:WaitForChild("LookProps"));
local StageAnimator = require(Gameplay:WaitForChild("StageAnimator"));
local StandSkins = require(Gameplay:WaitForChild("StandSkins"));
local StandMesh = require(Gameplay:WaitForChild("StandMesh"));
local TitlePlate = require(Gameplay:WaitForChild("TitlePlate"));
local u1 = {};
local CFrame_Angles = CFrame.Angles;
local math_rad = math.rad;
local u2 = { "BaseScript", "Sound", "Tool", "BillboardGui", "SurfaceGui", "ProximityPrompt", "ForceField", "ParticleEmitter", "Beam", "Trail", "Light", "Highlight", "Explosion" };
local Color3_fromRGB_ret = Color3.fromRGB(74, 46, 30);
local Color3_fromRGB_ret2 = Color3.fromRGB(96, 30, 42);
local Color3_fromRGB_ret3 = Color3.fromRGB(58, 38, 26);

local function strip(p3) -- Line: 45
    -- upvalues: u2 (copy)
    for _, descendant in p3:GetDescendants() do
        local v4 = descendant;

        for _, v in u2 do
            if v4:IsA(v) then
                pcall(v4.Destroy, v4);
                break;
            end;
        end;
    end;
end;

local function eul(p5, p6) -- Line: 56
    -- upvalues: CFrame_Angles (copy), math_rad (copy)
    return CFrame_Angles(math_rad(p5[1] * p6), math_rad(p5[2] * p6), (math_rad(p5[3] * p6)));
end;

local function setRot(p7, p8) -- Line: 60
    -- upvalues: Rig (copy)
    if p7 then
        Rig.set(p7, p8);
    end;
end;

local function block(p9, p10, p11, p12, p13, p14) -- Line: 66
    local Part = Instance.new("Part");
    Part.Name = p10;
    Part.Size = p11;
    Part.CFrame = p12;
    Part.Color = p13;
    Part.Material = p14 or Enum.Material.Wood;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    Part.Parent = p9;

    return Part;
end;

local function halfY(p15) -- Line: 85
    local CFrame2 = p15.CFrame;
    local Size = p15.Size;

    return (math.abs(CFrame2.RightVector.Y) * Size.X + math.abs(CFrame2.UpVector.Y) * Size.Y + math.abs(CFrame2.LookVector.Y) * Size.Z) / 2;
end;

local u16 = {
    HatAttachment = true,
    HairAttachment = true,
    FaceFrontAttachment = true,
    FaceCenterAttachment = true
};

local function hatsOf(p17) -- Line: 93
    -- upvalues: u16 (copy)
    local Head = p17:FindFirstChild("Head");
    local v18 = {};

    for _, descendant in p17:GetDescendants() do
        if descendant:IsA("Accessory") then
            local Handle = descendant:FindFirstChild("Handle");

            if Handle and Handle:IsA("BasePart") then
                for _, child in Handle:GetChildren() do
                    if child:IsA("Attachment") and u16[child.Name] then
                        table.insert(v18, Handle);
                        break;
                    end;
                end;
            end;
        elseif Head and (descendant:IsA("WeldConstraint") or descendant:IsA("Weld")) and (descendant.Part0 == Head or descendant.Part1 == Head) then
            local v19;

            if descendant.Part0 == Head then
                v19 = descendant.Part1;
            else
                v19 = descendant.Part0;
            end;

            if v19 and (v19 ~= Head and (v19:IsA("BasePart") and not table.find(v18, v19))) then
                table.insert(v18, v19);
            end;
        end;
    end;

    return v18;
end;

local u20 = {
    Wood = Color3.fromRGB(38, 22, 14),
    Brass = Color3.fromRGB(201, 164, 92),
    Panel = Color3.fromRGB(58, 17, 28),
    Paper = Color3.fromRGB(241, 227, 203)
};

local function standSet(p21, p22, p23, p24) -- Line: 119
    -- upvalues: CFrame_Angles (copy), block (copy), u20 (copy)
    local v25 = CFrame.new(p22, p24, p23) * CFrame_Angles(0, -0.24434609527920614, 0);
    block(p21, "Foot", Vector3.new(2.5, 0.3, 0.7), v25 * CFrame.new(0, 0.15, 0), u20.Wood);
    block(p21, "Frame", Vector3.new(2.84, 2.39, 0.12), v25 * CFrame.new(0, 1.5, 0.08), u20.Brass, Enum.Material.Metal);
    block(p21, "Front", Vector3.new(2.64, 2.19, 0.14), v25 * CFrame.new(0, 1.5, 0), u20.Panel, Enum.Material.SmoothPlastic);
    block(p21, "Desk", Vector3.new(2.9, 0.16, 1), v25 * CFrame.new(0, 2.8, 0.2) * CFrame_Angles(-0.4886921905584123, 0, 0), u20.Wood);

    for _, v in { -1, 1 } do
        block(p21, "Sheet", Vector3.new(1.08, 0.02, 1), v25 * CFrame.new(v * 0.56, 2.92, 0.2) * CFrame_Angles(-0.4886921905584123, 0, 0), u20.Paper, Enum.Material.SmoothPlastic);
    end;

    block(p21, "LampStem", Vector3.new(0.08, 0.9, 0.08), v25 * CFrame.new(0, 3.35, -0.2) * CFrame_Angles(0.20943951023931956, 0, 0), u20.Brass, Enum.Material.Metal);
    block(p21, "Lamp", Vector3.new(0.8, 0.16, 0.3), v25 * CFrame.new(0, 3.8, -0.05), Color3.fromRGB(255, 220, 150), Enum.Material.Neon);
end;

local function chairSet(p26, p27, p28, p29, p30, p31, p32, p33) -- Line: 133
    -- upvalues: block (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), CFrame_Angles (copy)
    block(p26, "Seat", Vector3.new(p30, 0.22, p31), CFrame.new(p27, p28 - 0.11, p29), Color3_fromRGB_ret2, Enum.Material.Fabric);
    local math_max_ret = math.max(0.3, p28 - 0.22 - p33);

    for _, v in { -1, 1 } do
        local v34 = v;

        for _, v2 in { -1, 1 } do
            block(p26, "Leg", Vector3.new(0.16, math_max_ret, 0.16), CFrame.new(p27 + v34 * (p30 / 2 - 0.12), p33 + math_max_ret / 2, p29 + v2 * (p31 / 2 - 0.12)), Color3_fromRGB_ret);
        end;
    end;

    block(p26, "Back", Vector3.new(p30, 2.1, 0.16), CFrame.new(p27, p28 + 1.05, p32 + 0.08) * CFrame_Angles(-0.10471975511965978, 0, 0), Color3_fromRGB_ret);
end;

local function meshStand(p35) -- Line: 148
    -- upvalues: StandMesh (copy)
    return StandMesh.TemplateOf(p35) ~= nil;
end;

local function tube(p36, p37, p38, p39, p40, p41, p42) -- Line: 153
    -- upvalues: block (copy)
    local Unit = (p39 - p38).Unit;
    local Unit2 = Unit:Cross(math.abs(Unit.Y) > 0.99 and Vector3.new(0, 0, 1) or Vector3.new(0, 1, 0)).Unit;
    local v43 = block(p36, p37, Vector3.new((p39 - p38).Magnitude, p40, p40), CFrame.fromMatrix((p38 + p39) / 2, Unit, Unit2:Cross(Unit), Unit2), p41, p42);
    v43.Shape = Enum.PartType.Cylinder;

    return v43;
end;

local function stageChairSet(p44, p45, p46, p47) -- Line: 164
    -- upvalues: block (copy), Color3_fromRGB_ret2 (copy), tube (copy), Color3_fromRGB_ret (copy), CFrame_Angles (copy)
    local CFrame_new_ret = CFrame.new(p45, p46 - 1.25, p47 - 1.01);
    block(p44, "Seat", Vector3.new(1.7, 0.22, 1.6), CFrame_new_ret * CFrame.new(0, 1.14, 0.25), Color3_fromRGB_ret2, Enum.Material.Fabric);

    for _, v in { -0.72, 0.72 } do
        tube(p44, "FrontLeg", (CFrame_new_ret * CFrame.new(v, 0, -0.42)).Position, (CFrame_new_ret * CFrame.new(v, 1.05, -0.42)).Position, 0.15, Color3_fromRGB_ret, Enum.Material.Wood);
        tube(p44, "BackPost", (CFrame_new_ret * CFrame.new(v, 0, 0.95)).Position, (CFrame_new_ret * CFrame.new(v, 3.55, 1.12)).Position, 0.16, Color3_fromRGB_ret, Enum.Material.Wood);
    end;

    block(p44, "Backrest", Vector3.new(1.62, 0.75, 0.14), CFrame_new_ret * CFrame.new(0, 3, 1.08) * CFrame_Angles(0.10471975511965978, 0, 0), Color3_fromRGB_ret);
end;

local function stageStandSet(p48, p49, p50, p51) -- Line: 177
    -- upvalues: CFrame_Angles (copy), block (copy), u20 (copy), math_rad (copy), tube (copy)
    local v52 = CFrame.new(p49, p51, p50) * CFrame_Angles(0, -0.24434609527920614, 0) * CFrame_Angles(0, 3.141592653589793, 0);
    block(p48, "Foot", Vector3.new(2.5, 0.3, 0.7), v52 * CFrame.new(0, 0.15, -0.05), u20.Wood);
    block(p48, "Frame", Vector3.new(2.84, 2.39, 0.12), v52 * CFrame.new(0, 1.475, -0.08), u20.Brass, Enum.Material.Metal);
    block(p48, "Front", Vector3.new(2.64, 2.19, 0.14), v52 * CFrame.new(0, 1.475, 0.02), u20.Panel, Enum.Material.SmoothPlastic);
    block(p48, "Desk", Vector3.new(2.9, 0.16, 1), v52 * CFrame.new(0, 2.65, -0.4), u20.Wood);

    for i, v in { -0.56, 0.56 } do
        block(p48, "Sheet", Vector3.new(1.08, 1.3, 0.02), v52 * CFrame.new(v, 3.29, -0.49) * CFrame_Angles(0.5235987755982988, 0, 0) * CFrame_Angles(0, math_rad(i == 1 and 3 or -3), 0), u20.Paper, Enum.Material.SmoothPlastic);
    end;

    tube(p48, "LampStem", (v52 * CFrame.new(1.25, 2.73, -0.1)).Position, (v52 * CFrame.new(1.22, 4, -0.42)).Position, 0.08, u20.Brass, Enum.Material.Metal);
    block(p48, "Lamp", Vector3.new(0.8, 0.16, 0.3), v52 * CFrame.new(0.85, 4.05, -0.45), Color3.fromRGB(255, 220, 150), Enum.Material.Neon);
end;

local function seatUnder(p53, p54) -- Line: 193
    local v55 = (1 / 0);
    local v56 = (1 / 0);

    for _, v in { "RightUpperLeg", "LeftUpperLeg", "Right Leg", "Left Leg" } do
        local v57 = p53:FindFirstChild(v);

        if v57 and v57:IsA("BasePart") then
            local CFrame2 = v57.CFrame;
            local Size = v57.Size;
            local v58 = v57.Position.Y - (math.abs(CFrame2.RightVector.Y) * Size.X + math.abs(CFrame2.UpVector.Y) * Size.Y + math.abs(CFrame2.LookVector.Y) * Size.Z) / 2;
            v55 = math.min(v55, v58);
            v56 = math.min(v56, v57.Position.Z);
        end;
    end;

    if v55 == (1 / 0) then
        v55 = p54.Position.Y - p54.Size.Y / 2;
    end;

    local v59 = p54.Position.Z + p54.Size.Z / 2 + 0.15;

    if v56 == (1 / 0) then
        v56 = v59 - 1.4;
    end;

    local math_clamp_ret = math.clamp(v59 - v56 + 0.5, 1.4, 2.6);

    return v55, v59 - math_clamp_ret / 2, math.max(2, p54.Size.X + 0.8), math_clamp_ret, v59;
end;

local function paintStand(p60, p61) -- Line: 214
    -- upvalues: StandSkins (copy)
    if not (p60 and p61) then
        return nil;
    end;

    local v62 = {};

    for _, child in p60:GetChildren() do
        if child:IsA("BasePart") and child.Name ~= "Floor" then
            table.insert(v62, child);
        end;
    end;

    return StandSkins.Paint(v62, p61, true);
end;

function u1.Favourite(p63, p64) -- Line: 229
    -- upvalues: Progression (copy), Chairs (copy)
    local v65 = nil;
    local v66 = 0;

    if p63 then
        p63 = p63.Mastery;
    end;

    for i, v in p63 and p63.Families or {} do
        local v67 = Progression.FamilyChair[i];

        if type(v) == "number" and (v66 < v and (v67 and Chairs.ById[v67])) then
            v65 = v67;
            v66 = v;
        end;
    end;

    local v68 = v65 or "ALTO_LEAD";

    if p64 then
        p64 = p64.Current;
    end;

    local v69 = p64 and p64.Session and p64.Session.Variants;

    return v68, v69 and v69[v68] or Chairs.ById[v68].Default;
end;

function u1.MyCut() -- Line: 250
    -- upvalues: Players (copy), DressCut (copy)
    local LocalPlayer = Players.LocalPlayer;
    local Of = DressCut.Of;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:GetAttribute("JBS_Cut");
    end;

    return Of(LocalPlayer);
end;

function u1.new(u70, p71, p72) -- Line: 261
    -- upvalues: Dances (copy), TitlePlate (copy), LookProps (copy), StandSkins (copy), Players (copy), strip (copy), DressCut (copy), u1 (copy), StageAnimator (copy), Rig (copy), StandMesh (copy), seatUnder (copy), stageChairSet (copy), chairSet (copy), block (copy), CFrame_Angles (copy), Color3_fromRGB_ret3 (copy), stageStandSet (copy), standSet (copy), math_rad (copy), hatsOf (copy), RunService (copy)
    local u73 = p72 or {};
    local new = u70.new;
    local _ = u70.Theme;
    local u74 = {
        active = false,
        held = false,
        built = nil,
        frames = 0,
        spec = {},
        pose = Dances.newPose(),
        t0 = os.clock()
    };
    local u75 = new("ViewportFrame", {
        Name = "AvatarPreview",
        BackgroundTransparency = 1,
        LightDirection = Vector3.new(-0.45, -1, 0.6),
        Size = UDim2.fromScale(1, 1),
        Ambient = u73.Ambient or Color3.fromRGB(150, 138, 126),
        LightColor = u73.LightColor or Color3.fromRGB(255, 232, 200),
        ZIndex = u73.Z or 9,
        Parent = p71
    });
    local WorldModel = Instance.new("WorldModel");
    WorldModel.Parent = u75;
    local Camera = Instance.new("Camera");
    Camera.FieldOfView = 30;
    Camera.Parent = u75;
    u75.CurrentCamera = Camera;
    u74.Frame = u75;
    local v76 = 22 + TitlePlate.Row;
    local u77 = new("Frame", {
        Name = "NameTag",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 1),
        Size = UDim2.new(1, -8, 0, v76),
        Position = UDim2.fromScale(0.5, 0.12),
        ZIndex = (u73.Z or 9) + 2,
        Parent = p71
    }, { new("UISizeConstraint", {
            MaxSize = Vector2.new(240, v76)
        }) });
    u74.tagName = u70.text({
        Name = "PlayerName",
        Text = "",
        Font = "BodyBold",
        Size = 18,
        Color = "Text",
        Wrap = false,
        Dim = UDim2.new(1, 0, 0, 22),
        Pos = UDim2.new(0, 0, 1, -22),
        X = Enum.TextXAlignment.Center,
        Parent = u77,
        Z = (u73.Z or 9) + 2
    });
    u74.tagName.TextStrokeTransparency = 0.45;
    u74.tagName.TextStrokeColor3 = Color3.new(0, 0, 0);
    u74.tagTitle = TitlePlate.Build(u77, "", {
        Name = "Title",
        Even = true,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 1, -23),
        ZIndex = (u73.Z or 9) + 2
    });
    u74.tagTall = 22;

    function u74.tagTitle.OnFit() -- Line: 297
        -- upvalues: u74 (copy)
        local tagTitle = u74.tagTitle;
        tagTitle.Frame.Position = UDim2.new(0.5, 0, 1, -23 - tagTitle.Below());
        u74.tagTall = tagTitle.Title == "" and 22 or 23 + tagTitle.Below() + (tagTitle.Drawn or tagTitle.Height) + tagTitle.Above();
    end;

    local function fitTag() -- Line: 302
        -- upvalues: u77 (copy), TitlePlate (ref), u74 (copy)
        local v78 = u77.AbsoluteSize.X / TitlePlate.Chain(u77);

        if v78 > 8 then
            u74.tagTitle.SetMaxWidth(v78);
        end;
    end;

    u77:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitTag);
    local v79 = u77.AbsoluteSize.X / TitlePlate.Chain(u77);

    if v79 > 8 then
        u74.tagTitle.SetMaxWidth(v79);
    end;

    u74.Tag = u77;

    local function clear() -- Line: 312
        -- upvalues: u74 (copy), LookProps (ref), StandSkins (ref)
        local built = u74.built;
        u74.built = nil;

        if built then
            if built.Outfit then
                LookProps.DressPreview(nil, nil, built.Outfit);
            end;

            StandSkins.Unpaint(built.StandPaint);

            if built.Musician then
                pcall(built.Musician.Destroy);
            end;

            if built.Model then
                built.Model:Destroy();
            end;

            if built.Set then
                built.Set:Destroy();
            end;
        end;
    end;

    local function copyOf() -- Line: 333
        -- upvalues: LookProps (ref), Players (ref), strip (ref), WorldModel (copy)
        local v80 = LookProps.PreviewCopy(Players.LocalPlayer);

        if not v80 then
            return nil;
        end;

        strip(v80);
        local v81 = v80:FindFirstChildOfClass("Humanoid");

        if v81 then
            v81.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
            v81.PlatformStand = true;
        end;

        local HumanoidRootPart = v80:FindFirstChild("HumanoidRootPart");

        if not (HumanoidRootPart and HumanoidRootPart:IsA("BasePart")) then
            v80:Destroy();

            return nil;
        end;

        for _, descendant in v80:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.Anchored = descendant == HumanoidRootPart;
                descendant.CanCollide = false;
                descendant.CanQuery = false;
                descendant.CanTouch = false;
            end;
        end;

        v80:PivotTo(CFrame.new());

        for _, descendant in v80:GetDescendants() do
            if descendant:IsA("Motor6D") or descendant:IsA("AnimationConstraint") then
                pcall(function() -- Line: 360
                    -- upvalues: descendant (copy)
                    descendant.Transform = CFrame.identity;
                end);
            end;
        end;

        v80.Parent = WorldModel;

        return {
            Model = v80,
            Root = HumanoidRootPart
        };
    end;

    local function build() -- Line: 369
        -- upvalues: clear (copy), u74 (copy), copyOf (copy), DressCut (ref), u1 (ref), LookProps (ref), StageAnimator (ref), Rig (ref)
        clear();
        local spec = u74.spec;
        local v82 = copyOf();

        if not v82 then
            return false;
        end;

        v82.Mode = spec.Mode or "Seated";
        v82.Cut = DressCut.Of(spec.Cut or u1.MyCut());
        v82.Outfit = LookProps.DressPreview(v82.Model, spec.Outfit, nil, v82.Cut);
        v82.OutfitId = spec.Outfit and spec.Outfit.Id;

        if v82.Mode == "Seated" then
            local success, result = pcall(StageAnimator.NewPreview, v82.Model, spec.Chair, spec.Instrument, {
                Anim = spec.Anim,
                Play = spec.Play,
                Finish = spec.Finish
            });

            if success then
                v82.Musician = result;
            else
                warn("[JBS] avatar preview:", result);
            end;

            v82.FinishId = spec.Finish and spec.Finish.Id;
        else
            v82.Rig = Rig.find(v82.Model);
            local v83 = Rig.leg(v82.Rig, "Right");
            local v84 = Rig.leg(v82.Rig, "Left");
            v82.LegR = v83;
            v82.LegL = v84;
        end;

        u74.built = v82;
        u74.frames = 0;
        u74.t0 = os.clock();

        return true;
    end;

    local function paintSet(p85) -- Line: 399
        -- upvalues: StandSkins (ref), u74 (copy)
        StandSkins.Unpaint(p85.StandPaint);
        p85.StandPaint = nil;
        local Stand = u74.spec.Stand;
        local v86;

        if Stand then
            v86 = Stand.Id;
        else
            v86 = Stand;
        end;

        p85.StandId = v86;

        if p85.Set and Stand then
            local v87 = {};

            for _, child in p85.Set:GetChildren() do
                if child:IsA("BasePart") and child.Name ~= "Floor" then
                    table.insert(v87, child);
                end;
            end;

            p85.StandPaint = StandSkins.Paint(v87, Stand, true);
        end;
    end;

    local function stageSet(p88) -- Line: 417
        -- upvalues: StandSkins (ref), u74 (copy), StandMesh (ref), seatUnder (ref), stageChairSet (ref), chairSet (ref), block (ref), CFrame_Angles (ref), u73 (ref), Color3_fromRGB_ret3 (ref), stageStandSet (ref), standSet (ref), WorldModel (copy), paintSet (copy), u75 (copy), Camera (copy), math_rad (ref)
        if p88.Set then
            StandSkins.Unpaint(p88.StandPaint);
            p88.StandPaint = nil;
            p88.Set:Destroy();
        end;

        local Model = Instance.new("Model");
        Model.Name = "Set";
        local Model2 = p88.Model;
        local v89 = (1 / 0);
        local v90 = (-1 / 0);

        for _, descendant in Model2:GetDescendants() do
            if descendant:IsA("BasePart") and (descendant.Transparency < 1 and descendant ~= p88.Root) then
                local CFrame2 = descendant.CFrame;
                local Size = descendant.Size;
                local v91 = (math.abs(CFrame2.RightVector.Y) * Size.X + math.abs(CFrame2.UpVector.Y) * Size.Y + math.abs(CFrame2.LookVector.Y) * Size.Z) / 2;
                v89 = math.min(v89, descendant.Position.Y - v91);
                v90 = math.max(v90, descendant.Position.Y + v91);
            end;
        end;

        if v89 == (1 / 0) then
            v90 = 2;
            v89 = -3;
        end;

        local v92 = p88.Musician and p88.Musician.Seated();
        local v93 = Model2:FindFirstChild("LowerTorso") or Model2:FindFirstChild("Torso");
        local v94 = StandMesh.TemplateOf(u74.spec.Stand) ~= nil;
        p88.SetMesh = v94;

        if v92 and v93 then
            local v95, v96, v97, v98, v99 = seatUnder(Model2, v93);

            if v94 then
                stageChairSet(Model, v93.Position.X, v95, v99);
            else
                chairSet(Model, v93.Position.X, v95, v96, v97, v98, v99, v89);
            end;
        end;

        block(Model, "Floor", Vector3.new(0.2, 9, 9), CFrame.new(0, v89 - 0.1, 0.4) * CFrame_Angles(0, 0, 1.5707963267948966), u73.Floor or Color3_fromRGB_ret3).Shape = Enum.PartType.Cylinder;

        if v92 then
            v92 = u74.spec.ShowStand == true;
        end;

        if v92 then
            if v94 then
                stageStandSet(Model, -3.1, -1.2, v89);
            else
                standSet(Model, -3.1, -1.2, v89);
            end;
        end;

        p88.ShowStand = u74.spec.ShowStand == true;
        Model.Parent = WorldModel;
        p88.Set = Model;
        paintSet(p88);
        local BoundingBox, v100 = Model2:GetBoundingBox();
        local math_max_ret = math.max(3.5, v90 - v89);
        local v101 = u75.AbsoluteSize.X / math.max(1, u75.AbsoluteSize.Y);
        local math_max_ret2 = math.max(0.4, v101);
        local v102 = math_rad(Camera.FieldOfView / 2);
        local math_tan_ret = math.tan(v102);
        local v103 = math.max(v100.X, v100.Z) * 0.5 + 0.6;
        local v104 = (math.max((math_max_ret * 0.5 + 0.9) / math_tan_ret, (v103 + (v92 and 1.7 or 0)) / (math_tan_ret * math_max_ret2)) + 1.5) * (u74.spec.Zoom or 1);
        local Vector3_new_ret = Vector3.new(BoundingBox.Position.X - (v92 and 1.5 or 0), v89 + math_max_ret * 0.5 + 0.35, BoundingBox.Position.Z);
        Camera.CFrame = CFrame.lookAt(Vector3_new_ret + (Vector3.new(0.42, 0.16, -1)).Unit * v104, Vector3_new_ret);
        p88.Framed = true;
    end;

    local function placeTag(p105) -- Line: 483
        -- upvalues: hatsOf (ref), Camera (copy), math_rad (ref), u75 (copy), TitlePlate (ref), u74 (copy), u77 (copy)
        local Head = p105.Model:FindFirstChild("Head");

        if not (Head and Head:IsA("BasePart")) then
            return;
        end;

        if not p105.Hats then
            p105.Hats = hatsOf(p105.Model);
        end;

        local CFrame2 = Head.CFrame;
        local Size = Head.Size;
        local v106 = Head.Position.Y + (math.abs(CFrame2.RightVector.Y) * Size.X + math.abs(CFrame2.UpVector.Y) * Size.Y + math.abs(CFrame2.LookVector.Y) * Size.Z) / 2;

        for _, v in p105.Hats do
            if v.Parent and v.Transparency < 1 then
                local CFrame3 = v.CFrame;
                local Size2 = v.Size;
                local v107 = v.Position.Y + (math.abs(CFrame3.RightVector.Y) * Size2.X + math.abs(CFrame3.UpVector.Y) * Size2.Y + math.abs(CFrame3.LookVector.Y) * Size2.Z) / 2;
                v106 = math.max(v106, v107);
            end;
        end;

        local v108 = Camera.CFrame:PointToObjectSpace((Vector3.new(Head.Position.X, v106 + 0.5, Head.Position.Z)));

        if v108.Z >= -0.1 then
            return;
        end;

        local v109 = math_rad(Camera.FieldOfView / 2);
        local math_tan_ret = math.tan(v109);
        local v110 = u75.AbsoluteSize.X / math.max(1, u75.AbsoluteSize.Y);
        local math_max_ret = math.max(0.1, v110);
        local v111 = 0.5 + v108.X / -v108.Z / (math_tan_ret * 2 * math_max_ret);
        local v112 = 0.5 - v108.Y / -v108.Z / (math_tan_ret * 2);
        local v113 = u75.AbsoluteSize.Y / TitlePlate.Chain(u75);
        local v114;

        if v113 > 8 then
            local math_max_ret2 = math.max(0.12, (u74.tagTall + 2) / v113);
            v114 = math.min(0.5, math_max_ret2);
        else
            v114 = 0.12;
        end;

        u77.Position = UDim2.fromScale(math.clamp(v111, 0.1, 0.9), (math.clamp(v112, v114, 0.6)));
    end;

    local function danceStep(p115) -- Line: 512
        -- upvalues: u74 (copy), Dances (ref), u70 (copy), CFrame_Angles (ref), math_rad (ref), Rig (ref)
        local Rig2 = p115.Rig;
        local Dance = u74.spec.Dance;

        if not (Rig2 and (Dance and Dances[Dance.Style or ""])) then
            return;
        end;

        local Joints = Rig2.Joints;
        local v116 = (os.clock() - u74.t0) / 0.5172413793103449;
        local v117 = u70.Reduced and u70.Reduced() and 0.5 or 1;
        local pose = u74.pose;
        Dances[Dance.Style](v116, pose, 0.11599999999999999);

        if Rig2.Kind == "R6" then
            local RightShoulder = Joints.RightShoulder;
            local v118 = CFrame_Angles(math_rad((pose.RS[1] + pose.RE[1] / 2) * v117), 0, (math_rad(pose.RS[3] * v117)));

            if RightShoulder then
                Rig.set(RightShoulder, v118);
            end;

            local LeftShoulder = Joints.LeftShoulder;
            local v119 = CFrame_Angles(math_rad((pose.LS[1] + pose.LE[1] / 2) * v117), 0, (math_rad(pose.LS[3] * v117)));

            if LeftShoulder then
                Rig.set(LeftShoulder, v119);
            end;

            local Neck = Joints.Neck;
            local Neck2 = pose.Neck;
            local v120 = CFrame_Angles(math_rad(Neck2[1] * v117), math_rad(Neck2[2] * v117), (math_rad(Neck2[3] * v117)));

            if Neck then
                Rig.set(Neck, v120);
            end;

            return;
        end;

        local Waist = Joints.Waist;
        local Waist2 = pose.Waist;
        local v121 = CFrame_Angles(math_rad(Waist2[1] * v117), math_rad(Waist2[2] * v117), (math_rad(Waist2[3] * v117)));

        if Waist then
            Rig.set(Waist, v121);
        end;

        local Neck = Joints.Neck;
        local Neck2 = pose.Neck;
        local v122 = CFrame_Angles(math_rad(Neck2[1] * v117), math_rad(Neck2[2] * v117), (math_rad(Neck2[3] * v117)));

        if Neck then
            Rig.set(Neck, v122);
        end;

        local RightShoulder = Joints.RightShoulder;
        local RS = pose.RS;
        local v123 = CFrame_Angles(math_rad(RS[1] * v117), math_rad(RS[2] * v117), (math_rad(RS[3] * v117)));

        if RightShoulder then
            Rig.set(RightShoulder, v123);
        end;

        local RightElbow = Joints.RightElbow;
        local RE = pose.RE;
        local v124 = CFrame_Angles(math_rad(RE[1] * v117), math_rad(RE[2] * v117), (math_rad(RE[3] * v117)));

        if RightElbow then
            Rig.set(RightElbow, v124);
        end;

        local LeftShoulder = Joints.LeftShoulder;
        local LS = pose.LS;
        local v125 = CFrame_Angles(math_rad(LS[1] * v117), math_rad(LS[2] * v117), (math_rad(LS[3] * v117)));

        if LeftShoulder then
            Rig.set(LeftShoulder, v125);
        end;

        local LeftElbow = Joints.LeftElbow;
        local LE = pose.LE;
        local v126 = CFrame_Angles(math_rad(LE[1] * v117), math_rad(LE[2] * v117), (math_rad(LE[3] * v117)));

        if LeftElbow then
            Rig.set(LeftElbow, v126);
        end;

        if Joints.Root and (p115.LegR and p115.LegL) then
            local P = pose.P;
            local v127 = CFrame.new(P[1] * v117, P[2] * v117, P[3] * v117) * CFrame_Angles(math_rad(P[4] * v117), math_rad(P[5] * v117), (math_rad(P[6] * v117)));
            local v128 = Rig.toLocal(Joints.Root, v127);
            Rig.setRaw(Joints.Root, v128);
            local v129 = Rig.lowerTorso(p115.LegR, v128);

            for _, v in {
                { p115.LegR, pose.RF },
                { p115.LegL, pose.LF }
            } do
                local v130 = v[1];
                local v131 = v[2];
                local Vector3_new_ret = Vector3.new(v131[1] * v117, v131[2] * v117, v131[3] * v117);
                local v132 = v130.FootRestRot * CFrame_Angles(math_rad(v131[4] * v117), 0, 0);
                local v133 = v130.AnkleRest + Vector3_new_ret;

                if v131[6] == 1 and v131[4] ~= 0 then
                    local v134 = v132 * v130.FootRestRot:Inverse();
                    v133 = v130.ToeRest + Vector3_new_ret + v134:VectorToWorldSpace(v130.AnkleRest - v130.ToeRest);
                end;

                local v135, v136, v137 = Rig.solveLeg(v130, v129, v133, v132);
                Rig.setRaw(v130.Hip, v135);
                Rig.setRaw(v130.Knee, v136);
                Rig.setRaw(v130.Ankle, v137);
            end;
        end;
    end;

    local function step(p138) -- Line: 557
        -- upvalues: u74 (copy), danceStep (copy), stageSet (copy), placeTag (copy)
        local built = u74.built;

        if not (built and built.Model.Parent) then
            return;
        end;

        if built.Musician then
            built.Musician.Step(p138);
        else
            danceStep(built);
        end;

        local v139 = u74;
        v139.frames = v139.frames + 1;

        if not built.Framed and u74.frames >= 4 then
            stageSet(built);
        end;

        if built.Framed then
            placeTag(built);
        end;
    end;

    function u74.Show(p140) -- Line: 578
        -- upvalues: u74 (copy), u70 (copy), TitlePlate (ref), build (copy), DressCut (ref), u1 (ref), LookProps (ref), StandMesh (ref), stageSet (copy), paintSet (copy)
        local v141 = p140 or {};
        local spec = u74.spec;
        u74.spec = v141;
        u74.tagName.Text = (v141.VIP and "★ " or "") .. tostring(v141.Name or "");
        u70.paint(u74.tagName, "TextColor3", v141.VIP and "AccentBright" or "Text");
        local math_max_ret = math.max(TitlePlate.TextSize, u70.MinText or 0);
        u74.tagTitle.SetHeight(math.floor(TitlePlate.Height * math_max_ret / TitlePlate.TextSize + 0.5), math_max_ret);
        u74.tagTitle.SetTitle(v141.Title);
        u74.tagTitle.OnFit();
        local built = u74.built;

        if not u74.active then
            return;
        end;

        if not (built and (built.Model.Parent and ((v141.Mode or "Seated") == built.Mode and (v141.Chair == spec.Chair and (v141.Instrument == spec.Instrument and (built.Mode ~= "Dance" or v141.Dance == spec.Dance)))))) then
            build();

            return;
        end;

        local v142 = DressCut.Of(v141.Cut or u1.MyCut());

        if (v141.Outfit and v141.Outfit.Id) ~= built.OutfitId or v142 ~= built.Cut then
            built.Outfit = LookProps.DressPreview(built.Model, v141.Outfit, built.Outfit, v142);
            built.OutfitId = v141.Outfit and v141.Outfit.Id;
            built.Cut = v142;
            built.Hats = nil;
        end;

        if built.Musician then
            built.Musician.SetAnim(v141.Anim);
            built.Musician.SetPlay(v141.Play ~= false);

            if (v141.Finish and v141.Finish.Id) ~= built.FinishId then
                built.Musician.SetFinish(v141.Finish);
                built.FinishId = v141.Finish and v141.Finish.Id;
            end;
        end;

        if built.Framed then
            if v141.ShowStand == true ~= built.ShowStand or StandMesh.TemplateOf(v141.Stand) ~= nil ~= (built.SetMesh == true) then
                stageSet(built);

                return;
            end;

            if (v141.Stand and v141.Stand.Id) ~= built.StandId then
                paintSet(built);
            end;
        end;
    end;

    function u74.Refresh() -- Line: 622
        -- upvalues: u74 (copy), build (copy)
        if u74.active then
            build();
        end;
    end;

    local function run() -- Line: 629
        -- upvalues: u74 (copy), RunService (ref), step (copy)
        local v143 = u74.active and not u74.held;

        if v143 and not u74.conn then
            u74.conn = RunService.RenderStepped:Connect(function(p144) -- Line: 632
                -- upvalues: step (ref), u74 (ref)
                local success, result = pcall(step, p144);

                if not success then
                    warn("[JBS] avatar preview:", result);

                    if u74.conn then
                        u74.conn:Disconnect();
                        u74.conn = nil;
                    end;
                end;
            end);

            return;
        end;

        if not v143 and u74.conn then
            u74.conn:Disconnect();
            u74.conn = nil;
        end;
    end;

    function u74.SetActive(p145) -- Line: 648
        -- upvalues: u74 (copy), build (copy), run (copy), clear (copy)
        local v146 = p145 == true;

        if v146 == u74.active then
            return;
        end;

        u74.active = v146;

        if v146 and u74.spec.Mode then
            build();
        end;

        run();

        if not v146 then
            clear();
        end;
    end;

    function u74.Hold(p147) -- Line: 665
        -- upvalues: u74 (copy), run (copy)
        u74.held = p147 == true;
        run();
    end;

    function u74.Reframe() -- Line: 673
        -- upvalues: u74 (copy)
        local built = u74.built;

        if built and built.Framed then
            built.Framed = false;
            u74.frames = 0;
        end;
    end;

    u75:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 681
        -- upvalues: u74 (copy), stageSet (copy)
        local built = u74.built;

        if built and built.Framed then
            stageSet(built);
        end;
    end);

    function u74.DevState() -- Line: 689
        -- upvalues: u74 (copy)
        local built = u74.built;
        local v148 = built and built.Musician and built.Musician.Prop();
        local v149 = {
            Active = u74.active,
            Held = u74.held
        };
        local v150;

        if built then
            v150 = built.Mode;
        else
            v150 = built;
        end;

        v149.Mode = v150;
        v149.Model = built ~= nil;
        local v151;

        if built then
            v151 = built.Framed;
        else
            v151 = built;
        end;

        v149.Framed = v151;
        local v152 = built and built.Musician and built.Musician.Seated();
        v149.Seated = v152;

        if v148 then
            v148 = v148.Name;
        end;

        v149.Prop = v148;
        local v153;

        if built then
            v153 = built.OutfitId;
        else
            v153 = built;
        end;

        v149.Outfit = v153;
        local v154;

        if built then
            v154 = built.Cut;
        else
            v154 = built;
        end;

        v149.Cut = v154;
        local v155;

        if built then
            v155 = built.FinishId;
        else
            v155 = built;
        end;

        v149.Finish = v155;
        local v156;

        if built then
            v156 = built.StandId;
        else
            v156 = built;
        end;

        v149.Stand = v156;

        if built then
            built = built.ShowStand;
        end;

        v149.ShowStand = built;
        v149.Tag = { u74.tagName.Text, u74.tagTitle.Title };
        v149.Chair = u74.spec.Chair;
        v149.Instrument = u74.spec.Instrument;
        v149.Dance = u74.spec.Dance and u74.spec.Dance.Id;

        return v149;
    end;

    return u74;
end;

function u1.Still(p157, p158, p159) -- Line: 728
    -- upvalues: LookProps (copy), StandSkins (copy), CFrame_Angles (copy), block (copy), Color3_fromRGB_ret3 (copy), Players (copy), strip (copy), math_rad (copy), u1 (copy), RunService (copy), StageAnimator (copy), Chairs (copy), seatUnder (copy), StandMesh (copy), stageChairSet (copy), stageStandSet (copy), chairSet (copy), standSet (copy), paintStand (copy)
    local u160 = p159 or {};
    local u161 = {
        Angle = 0,
        Built = false,
        Busy = false,
        Kind = nil
    };
    local ViewportFrame = p157.new("ViewportFrame", {
        Name = "StillPreview",
        BackgroundTransparency = 1,
        LightDirection = Vector3.new(-0.45, -1, 0.6),
        Size = UDim2.fromScale(1, 1),
        Ambient = u160.Ambient or Color3.fromRGB(150, 138, 126),
        LightColor = u160.LightColor or Color3.fromRGB(255, 232, 200),
        ZIndex = u160.Z or 9,
        Parent = p158
    });
    local WorldModel = Instance.new("WorldModel");
    WorldModel.Parent = ViewportFrame;
    local Camera = Instance.new("Camera");
    Camera.FieldOfView = u160.Bust and 24 or 30;
    Camera.Parent = ViewportFrame;
    ViewportFrame.CurrentCamera = Camera;
    u161.Frame = ViewportFrame;
    local u162 = nil;
    local u163 = 0;

    function u161.Clear() -- Line: 746
        -- upvalues: u163 (ref), u162 (ref), u161 (copy), ViewportFrame (copy), LookProps (ref), StandSkins (ref)
        u163 = u163 + 1;
        local v164 = u162;
        u162 = nil;
        u161.Built = false;
        u161.Busy = false;
        u161.Kind = nil;
        u161.Seat = nil;
        u161.Cut = nil;
        ViewportFrame.Visible = true;

        if v164 then
            if v164.Settle then
                v164.Settle:Disconnect();
                v164.Settle = nil;
            end;

            if v164.Outfit then
                LookProps.DressPreview(nil, nil, v164.Outfit);
            end;

            StandSkins.Unpaint(v164.Paint);

            if v164.Musician then
                pcall(v164.Musician.Destroy);
            end;

            if v164.Model then
                v164.Model:Destroy();
            end;

            if v164.Set then
                v164.Set:Destroy();
            end;

            if v164.Floor then
                v164.Floor:Destroy();
            end;
        end;
    end;

    local function measure(p165) -- Line: 778
        local v166 = (1 / 0);
        local v167 = (-1 / 0);
        local v168 = (1 / 0);
        local v169 = (-1 / 0);
        local v170 = (1 / 0);
        local v171 = (-1 / 0);
        local v172 = {};
        local v173 = {};

        if p165.Model then
            table.insert(v173, p165.Model);
        end;

        if p165.Set then
            table.insert(v173, p165.Set);
        end;

        for _, v in v173 do
            for _, descendant in v:GetDescendants() do
                if descendant:IsA("BasePart") and (descendant.Transparency < 1 and descendant ~= p165.Root) then
                    table.insert(v172, descendant);
                    local CFrame2 = descendant.CFrame;
                    local Size = descendant.Size;
                    local v174 = (math.abs(CFrame2.RightVector.Y) * Size.X + math.abs(CFrame2.UpVector.Y) * Size.Y + math.abs(CFrame2.LookVector.Y) * Size.Z) / 2;
                    v166 = math.min(v166, descendant.Position.Y - v174);
                    v167 = math.max(v167, descendant.Position.Y + v174);
                    v168 = math.min(v168, descendant.Position.X);
                    v169 = math.max(v169, descendant.Position.X);
                    v170 = math.min(v170, descendant.Position.Z);
                    v171 = math.max(v171, descendant.Position.Z);
                end;
            end;
        end;

        if v166 == (1 / 0) then
            v167 = 2.5;
            v166 = -3;
        end;

        local v175 = p165.Kind == "Standing";
        local v176 = 0;
        local v177 = 0;

        if v175 and p165.Root then
            v176 = p165.Root.Position.X;
            v177 = p165.Root.Position.Z;
        elseif v168 < (1 / 0) then
            v176 = (v168 + v169) / 2;
            v177 = (v170 + v171) / 2;
        end;

        local v178 = 2;

        for _, v in v172 do
            local v179 = (Vector3.new(v.Position.X - v176, 0, v.Position.Z - v177).Magnitude + math.max(v.Size.X, v.Size.Z) / 2) * 2;
            local math_min_ret = math.min(v179, v175 and 7 or 12);
            v178 = math.max(v178, math_min_ret);
        end;

        local math_max_ret = math.max(v175 and 3.5 or 2.5, v167 - v166);
        p165.FloorY = v166;
        p165.Height = math_max_ret;
        p165.Wide = v178;
        p165.Centre = Vector3.new(v176, v166 + p165.Height / 2, v177);
    end;

    local function floorDisc(p180) -- Line: 820
        -- upvalues: u160 (ref), CFrame_Angles (ref), block (ref), WorldModel (copy), Color3_fromRGB_ret3 (ref)
        if u160.Floor == false then
            return;
        end;

        local v181 = p180.Kind == "Standing" and 6.5 or math.max(6.5, p180.Wide + 1.5);

        if p180.Floor then
            p180.Floor.Size = Vector3.new(0.2, v181, v181);
            p180.Floor.CFrame = CFrame.new(p180.Centre.X, p180.FloorY - 0.1, p180.Centre.Z) * CFrame_Angles(0, 0, 1.5707963267948966);

            return;
        end;

        local v182 = block(WorldModel, "Floor", Vector3.new(0.2, v181, v181), CFrame.new(p180.Centre.X, p180.FloorY - 0.1, p180.Centre.Z) * CFrame_Angles(0, 0, 1.5707963267948966), u160.Floor or Color3_fromRGB_ret3);
        v182.Shape = Enum.PartType.Cylinder;
        p180.Floor = v182;
    end;

    local function u185() -- Line: 835
        -- upvalues: LookProps (ref), Players (ref), strip (ref), WorldModel (copy)
        local v183 = LookProps.PreviewCopy(Players.LocalPlayer);

        if not v183 then
            return nil;
        end;

        strip(v183);
        local v184 = v183:FindFirstChildOfClass("Humanoid");

        if v184 then
            v184.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
            v184.PlatformStand = true;
        end;

        local HumanoidRootPart = v183:FindFirstChild("HumanoidRootPart");

        if not (HumanoidRootPart and HumanoidRootPart:IsA("BasePart")) then
            v183:Destroy();

            return nil;
        end;

        for _, descendant in v183:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.Anchored = descendant == HumanoidRootPart;
                descendant.CanCollide = false;
                descendant.CanQuery = false;
                descendant.CanTouch = false;
            end;
        end;

        v183:PivotTo(CFrame.new());

        for _, descendant in v183:GetDescendants() do
            if descendant:IsA("Motor6D") or descendant:IsA("AnimationConstraint") then
                pcall(function() -- Line: 862
                    -- upvalues: descendant (copy)
                    descendant.Transform = CFrame.identity;
                end);
            end;
        end;

        v183.Parent = WorldModel;

        return v183, HumanoidRootPart;
    end;

    local function ready() -- Line: 870
        -- upvalues: u161 (copy), ViewportFrame (copy)
        u161.Busy = false;
        u161.Built = true;
        ViewportFrame.Visible = true;
        u161.Turn(u161.Angle);

        if u161.OnReady then
            local success, result = pcall(u161.OnReady);

            if not success then
                warn("[JBS] avatar still:", result);
            end;
        end;
    end;

    function u161.Turn(p186) -- Line: 883
        -- upvalues: u161 (copy), u162 (ref), ViewportFrame (copy), Camera (copy), math_rad (ref), u160 (ref)
        u161.Angle = p186;
        local v187 = u162;

        if not (v187 and v187.Centre) then
            return;
        end;

        local v188 = ViewportFrame.AbsoluteSize.X / math.max(1, ViewportFrame.AbsoluteSize.Y);
        local math_max_ret = math.max(0.3, v188);
        local v189 = math_rad(Camera.FieldOfView / 2);
        local math_tan_ret = math.tan(v189);
        local v190;

        if u160.Bust and v187.Model then
            v190 = v187.Model:FindFirstChild("Head");
        else
            v190 = nil;
        end;

        if v190 then
            local v191 = v190.Position - Vector3.new(0, 1.53, 0);
            local math_max_ret2 = math.max(12.2, 2.3 / (math_tan_ret * math_max_ret));
            local CFrame_lookAt = CFrame.lookAt;
            local math_sin_ret = math.sin(p186);
            local v192 = -math.cos(p186);
            Camera.CFrame = CFrame_lookAt(v191 + Vector3.new(math_sin_ret, 0.04, v192).Unit * math_max_ret2, v191);

            return;
        end;

        local math_clamp_ret = math.clamp(u160.Top or 0.12, 0, 0.4);
        local v193 = math.max((v187.Height * 0.5 + 0.25) / (math_tan_ret * (1 - math_clamp_ret)), (v187.Wide * 0.5 + 0.2) / (math_tan_ret * math_max_ret)) + v187.Wide * 0.5;
        local v194 = v187.Centre + Vector3.new(0, math_clamp_ret * v193 * math_tan_ret, 0);
        local math_sin_ret = math.sin(p186);
        local v195 = -math.cos(p186);
        local Unit = Vector3.new(math_sin_ret, 0.1, v195).Unit;
        Camera.CFrame = CFrame.lookAt(v194 + Unit * v193, v194);
    end;

    function u161.Show(p196, u197, p198) -- Line: 908
        -- upvalues: u161 (copy), u185 (copy), u1 (ref), LookProps (ref), u162 (ref), u163 (ref), measure (copy), floorDisc (copy), ViewportFrame (copy), RunService (ref), StageAnimator (ref), Chairs (ref), seatUnder (ref), StandMesh (ref), stageChairSet (ref), stageStandSet (ref), chairSet (ref), standSet (ref), WorldModel (copy), paintStand (ref)
        u161.Clear();
        local u199, v200 = u185();

        if not u199 then
            return false;
        end;

        local u201 = {
            Model = u199,
            Root = v200,
            Kind = u197 and "Seated" or "Standing"
        };
        u161.Cut = p198 or u1.MyCut();
        u201.Outfit = LookProps.DressPreview(u199, p196, nil, u161.Cut);
        u162 = u201;
        u161.Kind = u201.Kind;
        local u202 = u163;

        if not u197 then
            measure(u201);
            floorDisc(u201);
            u161.Busy = false;
            u161.Built = true;
            ViewportFrame.Visible = true;
            u161.Turn(u161.Angle);

            if u161.OnReady then
                local success, result = pcall(u161.OnReady);

                if not success then
                    warn("[JBS] avatar still:", result);
                end;
            end;

            RunService.Heartbeat:Once(function() -- Line: 925
                -- upvalues: u202 (copy), u163 (ref), u161 (ref)
                if u202 == u163 then
                    u161.Reframe();
                end;
            end);

            return true;
        end;

        local Chair = u197.Chair;
        local Instrument = u197.Instrument;
        local success, result = pcall(StageAnimator.NewPreview, u199, Chair, Instrument, {
            Play = true,
            Finish = u197.Finish
        });

        if success and (result and (result.Prop() == nil and (Chair ~= "ALTO_LEAD" and Chairs.ById.ALTO_LEAD))) then
            pcall(result.Destroy);
            Chair = "ALTO_LEAD";
            Instrument = Chairs.ById.ALTO_LEAD.Default;
            success, result = pcall(StageAnimator.NewPreview, u199, Chair, Instrument, {
                Play = true,
                Finish = u197.Finish
            });
        end;

        if not (success and result) then
            warn("[JBS] avatar still:", result);
            u161.Clear();

            return false;
        end;

        u201.Musician = result;
        u161.Seat = {
            Chair = Chair,
            Instrument = Instrument
        };

        if type(result.Musician) == "table" then
            result.Musician.Force = {
                up = true,
                sound = false
            };
        end;

        ViewportFrame.Visible = false;
        u161.Busy = true;
        local os_clock_ret = os.clock();
        local u203 = 0;
        u201.Settle = RunService.Heartbeat:Connect(function(p204) -- Line: 954
            -- upvalues: u202 (copy), u163 (ref), os_clock_ret (ref), result (ref), u203 (ref), u201 (copy), measure (ref), u199 (copy), seatUnder (ref), u197 (copy), StandMesh (ref), stageChairSet (ref), stageStandSet (ref), chairSet (ref), standSet (ref), WorldModel (ref), paintStand (ref), floorDisc (ref), u161 (ref), ViewportFrame (ref)
            if u202 ~= u163 then
                return;
            end;

            if os.clock() - os_clock_ret < 1.2 then
                local success2, result2 = pcall(result.Step, p204);

                if not success2 then
                    warn("[JBS] avatar still:", result2);
                    os_clock_ret = (-1 / 0);
                end;

                return;
            end;

            u203 = u203 + 1;

            if u203 < 2 then
                return;
            end;

            if u201.Settle then
                u201.Settle:Disconnect();
                u201.Settle = nil;
            end;

            local success2, result2 = pcall(function() -- Line: 975
                -- upvalues: measure (ref), u201 (ref), u199 (ref), result (ref), seatUnder (ref), u197 (ref), StandMesh (ref), stageChairSet (ref), stageStandSet (ref), chairSet (ref), standSet (ref), WorldModel (ref), paintStand (ref), floorDisc (ref)
                measure(u201);
                local Model = Instance.new("Model");
                Model.Name = "Set";
                local v205 = u199:FindFirstChild("LowerTorso") or u199:FindFirstChild("Torso");

                if result.Seated() and v205 then
                    local v206, v207, v208, v209, v210 = seatUnder(u199, v205);

                    if StandMesh.TemplateOf(u197.Stand) ~= nil then
                        stageChairSet(Model, v205.Position.X, v206, v210);
                        stageStandSet(Model, -3.1, -1.2, u201.FloorY);
                    else
                        chairSet(Model, v205.Position.X, v206, v207, v208, v209, v210, u201.FloorY);
                        standSet(Model, -3.1, -1.2, u201.FloorY);
                    end;
                end;

                Model.Parent = WorldModel;
                u201.Set = Model;
                u201.Paint = paintStand(Model, u197.Stand);
                measure(u201);
                floorDisc(u201);
            end);

            if not success2 then
                warn("[JBS] avatar still:", result2);
            end;

            u161.Busy = false;
            u161.Built = true;
            ViewportFrame.Visible = true;
            u161.Turn(u161.Angle);

            if u161.OnReady then
                local success3, result3 = pcall(u161.OnReady);

                if not success3 then
                    warn("[JBS] avatar still:", result3);
                end;
            end;
        end);

        return true;
    end;

    function u161.ShowSet(p211) -- Line: 1006
        -- upvalues: u161 (copy), StandMesh (ref), stageChairSet (ref), stageStandSet (ref), chairSet (ref), standSet (ref), WorldModel (copy), paintStand (ref), u162 (ref), measure (copy), floorDisc (copy), ViewportFrame (copy)
        u161.Clear();
        local v212 = {
            Kind = "Set"
        };
        local Model = Instance.new("Model");
        Model.Name = "Set";

        if StandMesh.TemplateOf(p211) ~= nil then
            stageChairSet(Model, 0, 1.25, 0.65);
            stageStandSet(Model, -3.1, -1.2, 0);
        else
            chairSet(Model, 0, 1.7, -0.35, 2.6, 2, 0.65, 0);
            standSet(Model, -3.1, -1.2, 0);
        end;

        Model.Parent = WorldModel;
        v212.Set = Model;
        v212.Paint = paintStand(Model, p211);
        u162 = v212;
        u161.Kind = v212.Kind;
        measure(v212);
        floorDisc(v212);
        u161.Busy = false;
        u161.Built = true;
        ViewportFrame.Visible = true;
        u161.Turn(u161.Angle);

        if u161.OnReady then
            local success, result = pcall(u161.OnReady);

            if not success then
                warn("[JBS] avatar still:", result);
            end;
        end;

        return true;
    end;

    function u161.Reframe() -- Line: 1033
        -- upvalues: u162 (ref), u161 (copy), measure (copy), floorDisc (copy)
        local v213 = u162;

        if v213 and u161.Built and (v213.Model and v213.Model.Parent or v213.Set and v213.Set.Parent) then
            measure(v213);
            floorDisc(v213);
            u161.Turn(u161.Angle);
        end;
    end;

    function u161.DevState() -- Line: 1043
        -- upvalues: u162 (ref), u161 (copy), ViewportFrame (copy)
        local v214 = u162;
        local v215 = v214 and v214.Musician and v214.Musician.Prop();
        local v216 = {
            Kind = u161.Kind,
            Built = u161.Built,
            Busy = u161.Busy,
            Shown = ViewportFrame.Visible
        };
        local v217 = math.deg(u161.Angle) + 0.5;
        v216.Angle = math.floor(v217);

        if v215 then
            v215 = v215.Name;
        end;

        v216.Prop = v215;
        v216.Cut = u161.Cut;
        v216.Chair = u161.Seat and u161.Seat.Chair;
        v216.Instrument = u161.Seat and u161.Seat.Instrument;
        local v218;

        if v214 == nil or v214.Musician == nil then
            v218 = false;
        else
            v218 = v214.Musician.Seated();
        end;

        v216.Seated = v218;
        local v219;

        if v214 == nil then
            v219 = false;
        else
            v219 = v214.Set ~= nil;
        end;

        v216.Set = v219;
        local v220;

        if v214 == nil then
            v220 = false;
        else
            v220 = v214.Paint ~= nil;
        end;

        v216.Painted = v220;

        return v216;
    end;

    ViewportFrame:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 1051
        -- upvalues: u161 (copy)
        u161.Turn(u161.Angle);
    end);

    return u161;
end;

return u1;