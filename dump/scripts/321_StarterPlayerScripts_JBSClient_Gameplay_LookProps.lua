-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local Progression = require(Shared.Progression);
local DressCut = require(Shared:WaitForChild("DressCut"));
local DressMesh = require(Shared:WaitForChild("DressMesh"));
local SheerTights = require(Shared:WaitForChild("SheerTights"));
local Core = script.Parent.Parent.Core;
local State = require(Core.State);
local Skins = require(Core.Skins);
local Detail = require(Core:WaitForChild("Detail"));
local FoodProps = require(script.Parent.FoodProps);
local SkirtDriver = require(script.Parent:WaitForChild("SkirtDriver"));
local SkinThemes = require(Core:WaitForChild("SkinThemes"));
local u1 = {};
local CFrame_Angles = CFrame.Angles;
local math_rad = math.rad;
local u2 = CFrame_Angles(0, 0, 1.5707963267948966);
local u3 = {};

local function hex(p4, p5) -- Line: 49
    local success, result = pcall(Color3.fromHex, p4 or "");

    return success and result and result or (p5 or Color3.new(0.2, 0.2, 0.2));
end;

local function finish(p6, p7, p8, p9, p10, p11) -- Line: 54
    p6.Name = p7;
    p6.Size = p8;
    p6.Color = p9;
    p6.Material = p10 or Enum.Material.SmoothPlastic;
    p6.Anchored = false;
    p6.CanCollide = false;
    p6.CanQuery = false;
    p6.CanTouch = false;
    p6.Massless = true;
    p6.CastShadow = false;
    p6.TopSurface = Enum.SurfaceType.Smooth;
    p6.BottomSurface = Enum.SurfaceType.Smooth;
    p6.Transparency = p11 or 0;

    return p6;
end;

local function part(p12, p13, p14, p15, p16, p17, p18) -- Line: 71
    local Part = Instance.new("Part");
    Part.Name = p13;
    Part.Size = p14;
    Part.Color = p15;
    Part.Material = p16 or Enum.Material.SmoothPlastic;
    Part.Anchored = false;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Massless = true;
    Part.CastShadow = false;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    Part.Transparency = p18 or 0;

    if p17 then
        Part.Shape = p17;
    end;

    Part.Parent = p12;

    return Part;
end;

local function wedge(p19, p20, p21, p22, p23) -- Line: 80
    local WedgePart = Instance.new("WedgePart");
    WedgePart.Name = p20;
    WedgePart.Size = p21;
    WedgePart.Color = p22;
    WedgePart.Material = p23 or Enum.Material.SmoothPlastic;
    WedgePart.Anchored = false;
    WedgePart.CanCollide = false;
    WedgePart.CanQuery = false;
    WedgePart.CanTouch = false;
    WedgePart.Massless = true;
    WedgePart.CastShadow = false;
    WedgePart.TopSurface = Enum.SurfaceType.Smooth;
    WedgePart.BottomSurface = Enum.SurfaceType.Smooth;
    WedgePart.Transparency = 0;
    WedgePart.Parent = p19;

    return WedgePart;
end;

local function hideHandle(p24, u25) -- Line: 88
    u25.LocalTransparencyModifier = 1;
    local v26 = { u25, (u25:GetPropertyChangedSignal("LocalTransparencyModifier"):Connect(function() -- Line: 90
            -- upvalues: u25 (copy)
            if u25.LocalTransparencyModifier < 1 then
                u25.LocalTransparencyModifier = 1;
            end;
        end)) };
    table.insert(p24, v26);
end;

local function showHandles(p27) -- Line: 98
    for _, v in p27 or {} do
        v[2]:Disconnect();

        if v[1].Parent then
            v[1].LocalTransparencyModifier = 0;
        end;
    end;
end;

local function cyl(p28, p29, p30, p31, p32, p33, p34) -- Line: 107
    local Vector3_new_ret = Vector3.new(p30, p31, p31);
    local Cylinder = Enum.PartType.Cylinder;
    local Part = Instance.new("Part");
    Part.Name = p29;
    Part.Size = Vector3_new_ret;
    Part.Color = p32;
    Part.Material = p33 or Enum.Material.SmoothPlastic;
    Part.Anchored = false;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Massless = true;
    Part.CastShadow = false;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    Part.Transparency = p34 or 0;

    if Cylinder then
        Part.Shape = Cylinder;
    end;

    Part.Parent = p28;

    return Part;
end;

local function mount(p35, p36, p37, p38, p39) -- Line: 112
    for _, v in p38 do
        v[1].CFrame = p37 * v[2];

        if p39 then
            v[1].Anchored = true;
        else
            local WeldConstraint = Instance.new("WeldConstraint");
            WeldConstraint.Part0 = p36;
            WeldConstraint.Part1 = v[1];
            WeldConstraint.Parent = v[1];
        end;
    end;

    local v40;

    if p39 then
        v40 = workspace;
    else
        v40 = p36.Parent;
    end;

    p35.Parent = v40;
end;

local function newModel(p41) -- Line: 127
    local Model = Instance.new("Model");
    Model.Name = p41;

    return Model;
end;

local function buildHat(p42, p43) -- Line: 134
    -- upvalues: CFrame_Angles (copy), u2 (copy), mount (copy)
    local Head = p42:FindFirstChild("Head");

    if not (Head and p43.Shape) then
        return nil;
    end;

    local math_clamp_ret = math.clamp(Head.Size.X / 1.2, 0.6, 1.6);
    local v44 = Head.Size.Y / 2;
    local success, result = pcall(Color3.fromHex, p43.Colors and p43.Colors[1] or "");
    local v45 = success and result and result or Color3.new(0.2, 0.2, 0.2);
    local success2, result2 = pcall(Color3.fromHex, p43.Colors and p43.Colors[2] or "");
    local v46 = success2 and result2 and result2 or Color3.new(0.2, 0.2, 0.2);
    local v47;

    if p43.Shape == "Boater" then
        v47 = Enum.Material.Fabric;
    elseif p43.Shape == "FlatCap" then
        v47 = Enum.Material.Fabric;
    else
        v47 = Enum.Material.SmoothPlastic;
    end;

    local Model = Instance.new("Model");
    Model.Name = "JBS_Hat";
    local v48 = {};

    if p43.Shape == "FlatCap" then
        local v49 = {};
        local v50 = math_clamp_ret * 1.3;
        local Vector3_new_ret = Vector3.new(math_clamp_ret * 0.32, v50, v50);
        local Cylinder = Enum.PartType.Cylinder;
        local Part = Instance.new("Part");
        Part.Name = "Crown";
        Part.Size = Vector3_new_ret;
        Part.Color = v45;
        Part.Material = v47 or Enum.Material.SmoothPlastic;
        Part.Anchored = false;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Massless = true;
        Part.CastShadow = false;
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Enum.SurfaceType.Smooth;
        Part.Transparency = 0;

        if Cylinder then
            Part.Shape = Cylinder;
        end;

        Part.Parent = Model;
        v49[1], v49[2] = Part, CFrame.new(0, v44 - math_clamp_ret * 0.02, math_clamp_ret * 0.05) * CFrame_Angles(-0.10471975511965978, 0, 0) * u2;
        table.insert(v48, v49);
        local v51 = {};
        local Vector3_new_ret2 = Vector3.new(math_clamp_ret * 0.95, math_clamp_ret * 0.07, math_clamp_ret * 0.5);
        local Part2 = Instance.new("Part");
        Part2.Name = "Bill";
        Part2.Size = Vector3_new_ret2;
        Part2.Color = v46;
        Part2.Material = v47 or Enum.Material.SmoothPlastic;
        Part2.Anchored = false;
        Part2.CanCollide = false;
        Part2.CanQuery = false;
        Part2.CanTouch = false;
        Part2.Massless = true;
        Part2.CastShadow = false;
        Part2.TopSurface = Enum.SurfaceType.Smooth;
        Part2.BottomSurface = Enum.SurfaceType.Smooth;
        Part2.Transparency = 0;
        Part2.Parent = Model;
        v51[1], v51[2] = Part2, CFrame.new(0, v44 - math_clamp_ret * 0.12, math_clamp_ret * -0.72) * CFrame_Angles(-0.17453292519943295, 0, 0);
        table.insert(v48, v51);
    else
        local v52 = p43.Shape == "Fedora" and 0.58 or (p43.Shape == "Boater" and 0.38 or 0.42);
        local v53 = {};
        local v54 = (p43.Shape == "PorkPie" and 1.55 or (p43.Shape == "Boater" and 1.85 or 1.9)) * math_clamp_ret;
        local Vector3_new_ret = Vector3.new(math_clamp_ret * 0.08, v54, v54);
        local Cylinder = Enum.PartType.Cylinder;
        local Part = Instance.new("Part");
        Part.Name = "Brim";
        Part.Size = Vector3_new_ret;
        Part.Color = v45;
        Part.Material = v47 or Enum.Material.SmoothPlastic;
        Part.Anchored = false;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Massless = true;
        Part.CastShadow = false;
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Enum.SurfaceType.Smooth;
        Part.Transparency = 0;

        if Cylinder then
            Part.Shape = Cylinder;
        end;

        Part.Parent = Model;
        v53[1], v53[2] = Part, CFrame.new(0, v44 - math_clamp_ret * 0.06, 0) * u2;
        table.insert(v48, v53);
        local v55 = {};
        local v56 = math_clamp_ret * 1.12;
        local Vector3_new_ret2 = Vector3.new(v52 * math_clamp_ret, v56, v56);
        local Cylinder2 = Enum.PartType.Cylinder;
        local Part2 = Instance.new("Part");
        Part2.Name = "Crown";
        Part2.Size = Vector3_new_ret2;
        Part2.Color = v45;
        Part2.Material = v47 or Enum.Material.SmoothPlastic;
        Part2.Anchored = false;
        Part2.CanCollide = false;
        Part2.CanQuery = false;
        Part2.CanTouch = false;
        Part2.Massless = true;
        Part2.CastShadow = false;
        Part2.TopSurface = Enum.SurfaceType.Smooth;
        Part2.BottomSurface = Enum.SurfaceType.Smooth;
        Part2.Transparency = 0;

        if Cylinder2 then
            Part2.Shape = Cylinder2;
        end;

        Part2.Parent = Model;
        v55[1], v55[2] = Part2, CFrame.new(0, v44 - math_clamp_ret * 0.04 + v52 * math_clamp_ret / 2, 0) * u2;
        table.insert(v48, v55);
        local v57 = {};
        local v58 = math_clamp_ret * 1.15;
        local Fabric = Enum.Material.Fabric;
        local Vector3_new_ret3 = Vector3.new(math_clamp_ret * 0.13, v58, v58);
        local Cylinder3 = Enum.PartType.Cylinder;
        local Part3 = Instance.new("Part");
        Part3.Name = "Band";
        Part3.Size = Vector3_new_ret3;
        Part3.Color = v46;
        Part3.Material = Fabric or Enum.Material.SmoothPlastic;
        Part3.Anchored = false;
        Part3.CanCollide = false;
        Part3.CanQuery = false;
        Part3.CanTouch = false;
        Part3.Massless = true;
        Part3.CastShadow = false;
        Part3.TopSurface = Enum.SurfaceType.Smooth;
        Part3.BottomSurface = Enum.SurfaceType.Smooth;
        Part3.Transparency = 0;

        if Cylinder3 then
            Part3.Shape = Cylinder3;
        end;

        Part3.Parent = Model;
        v57[1], v57[2] = Part3, CFrame.new(0, v44 + math_clamp_ret * 0.05, 0) * u2;
        table.insert(v48, v57);

        if p43.Shape == "Fedora" then
            local v59 = {};
            local Vector3_new_ret4 = Vector3.new(math_clamp_ret * 0.5, math_clamp_ret * 0.06, math_clamp_ret * 0.7);
            local v60 = v45:Lerp(Color3.new(0, 0, 0), 0.25);
            local Part4 = Instance.new("Part");
            Part4.Name = "Pinch";
            Part4.Size = Vector3_new_ret4;
            Part4.Color = v60;
            Part4.Material = v47 or Enum.Material.SmoothPlastic;
            Part4.Anchored = false;
            Part4.CanCollide = false;
            Part4.CanQuery = false;
            Part4.CanTouch = false;
            Part4.Massless = true;
            Part4.CastShadow = false;
            Part4.TopSurface = Enum.SurfaceType.Smooth;
            Part4.BottomSurface = Enum.SurfaceType.Smooth;
            Part4.Transparency = 0;
            Part4.Parent = Model;
            v59[1], v59[2] = Part4, CFrame.new(0, v44 - math_clamp_ret * 0.04 + v52 * math_clamp_ret, 0);
            table.insert(v48, v59);
        end;
    end;

    mount(Model, Head, Head.CFrame, v48, false);

    return Model;
end;

local function hideAvatarHats(p61, p62, p63) -- Line: 164
    -- upvalues: showHandles (copy), hideHandle (copy)
    showHandles(p61.Hidden);
    p61.Hidden = {};

    if not p63 then
        return;
    end;

    for _, child in p62:GetChildren() do
        if child:IsA("Accessory") then
            local success, result = pcall(function() -- Line: 172
                -- upvalues: child (copy)
                return child.AccessoryType;
            end);
            local Handle = child:FindFirstChild("Handle");

            if success and (result == Enum.AccessoryType.Hat and (Handle and Handle:IsA("BasePart"))) then
                hideHandle(p61.Hidden, Handle);
            end;
        end;
    end;
end;

local function casePieces(p64, p65) -- Line: 184
    -- upvalues: CFrame_Angles (copy), math_rad (copy)
    local success, result = pcall(Color3.fromHex, p65.Colors and p65.Colors[1] or "");
    local v66 = success and result and result or Color3.new(0.2, 0.2, 0.2);
    local success2, result2 = pcall(Color3.fromHex, p65.Colors and p65.Colors[2] or "");
    local v67 = success2 and result2 and result2 or Color3.new(0.2, 0.2, 0.2);
    local v68;

    if p65.Shape == "Soft" then
        v68 = Enum.Material.Fabric;
    elseif p65.Material == "Foil" then
        v68 = Enum.Material.Foil;
    else
        v68 = Enum.Material.Leather;
    end;

    local v69 = {};
    local Part = Instance.new("Part");
    Part.Name = "Body";
    Part.Size = Vector3.new(1.25, 2.3, 0.42);
    Part.Color = v66;
    Part.Material = v68 or Enum.Material.SmoothPlastic;
    Part.Anchored = false;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Massless = true;
    Part.CastShadow = false;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    Part.Transparency = 0;
    Part.Parent = p64;
    table.insert(v69, { Part, CFrame.identity });
    local v70 = {};
    local Metal = Enum.Material.Metal;
    local Part2 = Instance.new("Part");
    Part2.Name = "TrimTop";
    Part2.Size = Vector3.new(1.29, 0.08, 0.46);
    Part2.Color = v67;
    Part2.Material = Metal or Enum.Material.SmoothPlastic;
    Part2.Anchored = false;
    Part2.CanCollide = false;
    Part2.CanQuery = false;
    Part2.CanTouch = false;
    Part2.Massless = true;
    Part2.CastShadow = false;
    Part2.TopSurface = Enum.SurfaceType.Smooth;
    Part2.BottomSurface = Enum.SurfaceType.Smooth;
    Part2.Transparency = 0;
    Part2.Parent = p64;
    v70[1], v70[2] = Part2, CFrame.new(0, 1.12, 0);
    table.insert(v69, v70);
    local v71 = {};
    local Metal2 = Enum.Material.Metal;
    local Part3 = Instance.new("Part");
    Part3.Name = "TrimBottom";
    Part3.Size = Vector3.new(1.29, 0.08, 0.46);
    Part3.Color = v67;
    Part3.Material = Metal2 or Enum.Material.SmoothPlastic;
    Part3.Anchored = false;
    Part3.CanCollide = false;
    Part3.CanQuery = false;
    Part3.CanTouch = false;
    Part3.Massless = true;
    Part3.CastShadow = false;
    Part3.TopSurface = Enum.SurfaceType.Smooth;
    Part3.BottomSurface = Enum.SurfaceType.Smooth;
    Part3.Transparency = 0;
    Part3.Parent = p64;
    v71[1], v71[2] = Part3, CFrame.new(0, -1.12, 0);
    table.insert(v69, v71);
    local v72 = {};
    local Leather = Enum.Material.Leather;
    local Part4 = Instance.new("Part");
    Part4.Name = "Handle";
    Part4.Size = Vector3.new(0.5, 0.1, 0.12);
    Part4.Color = v67;
    Part4.Material = Leather or Enum.Material.SmoothPlastic;
    Part4.Anchored = false;
    Part4.CanCollide = false;
    Part4.CanQuery = false;
    Part4.CanTouch = false;
    Part4.Massless = true;
    Part4.CastShadow = false;
    Part4.TopSurface = Enum.SurfaceType.Smooth;
    Part4.BottomSurface = Enum.SurfaceType.Smooth;
    Part4.Transparency = 0;
    Part4.Parent = p64;
    v72[1], v72[2] = Part4, CFrame.new(0, 0.2, 0.26);
    table.insert(v69, v72);

    if p65.Shape == "Hard" or p65.Shape == "Tour" then
        for _, v in { -0.4, 0.4 } do
            local v73 = {};
            local Metal3 = Enum.Material.Metal;
            local Part5 = Instance.new("Part");
            Part5.Name = "Latch";
            Part5.Size = Vector3.new(0.14, 0.1, 0.06);
            Part5.Color = v67;
            Part5.Material = Metal3 or Enum.Material.SmoothPlastic;
            Part5.Anchored = false;
            Part5.CanCollide = false;
            Part5.CanQuery = false;
            Part5.CanTouch = false;
            Part5.Massless = true;
            Part5.CastShadow = false;
            Part5.TopSurface = Enum.SurfaceType.Smooth;
            Part5.BottomSurface = Enum.SurfaceType.Smooth;
            Part5.Transparency = 0;
            Part5.Parent = p64;
            v73[1], v73[2] = Part5, CFrame.new(v, 0.62, 0.23);
            table.insert(v69, v73);
        end;
    elseif p65.Shape == "Soft" then
        local v74 = {};
        local Fabric = Enum.Material.Fabric;
        local Part5 = Instance.new("Part");
        Part5.Name = "Zip";
        Part5.Size = Vector3.new(0.04, 2.1, 0.44);
        Part5.Color = v67;
        Part5.Material = Fabric or Enum.Material.SmoothPlastic;
        Part5.Anchored = false;
        Part5.CanCollide = false;
        Part5.CanQuery = false;
        Part5.CanTouch = false;
        Part5.Massless = true;
        Part5.CastShadow = false;
        Part5.TopSurface = Enum.SurfaceType.Smooth;
        Part5.BottomSurface = Enum.SurfaceType.Smooth;
        Part5.Transparency = 0;
        Part5.Parent = p64;
        v74[1], v74[2] = Part5, CFrame.new(0.6, 0, 0);
        table.insert(v69, v74);
    end;

    if p65.Shape == "Tour" then
        local v75 = { "#E8C25A", "#A3202E", "#F1E3CB", "#2F7A5A" };

        for i, v in { 0.7, -0.1, -0.7, 0.25 } do
            local v76 = {};
            local success3, result3 = pcall(Color3.fromHex, v75[i] or "");
            local v77 = success3 and result3 and result3 or Color3.new(0.2, 0.2, 0.2);
            local SmoothPlastic = Enum.Material.SmoothPlastic;
            local Part5 = Instance.new("Part");
            Part5.Name = "Sticker";
            Part5.Size = Vector3.new(0.32, 0.26, 0.02);
            Part5.Color = v77;
            Part5.Material = SmoothPlastic or Enum.Material.SmoothPlastic;
            Part5.Anchored = false;
            Part5.CanCollide = false;
            Part5.CanQuery = false;
            Part5.CanTouch = false;
            Part5.Massless = true;
            Part5.CastShadow = false;
            Part5.TopSurface = Enum.SurfaceType.Smooth;
            Part5.BottomSurface = Enum.SurfaceType.Smooth;
            Part5.Transparency = 0;
            Part5.Parent = p64;
            v76[1], v76[2] = Part5, CFrame.new(i % 2 == 0 and 0.3 or -0.3, v, 0.215) * CFrame_Angles(0, 0, (math_rad(i * 9 - 20)));
            table.insert(v69, v76);
        end;
    end;

    return v69;
end;

local function inBandChair(p78) -- Line: 209
    -- upvalues: State (copy)
    local Current = State.Current;

    if Current and Current.Band then
        for i, v in Current.Band.Roster do
            if v.UserId == p78.UserId then
                return i;
            end;
        end;
    end;

    return nil;
end;

local function buildCase(p79, p80, p81) -- Line: 221
    -- upvalues: casePieces (copy), CFrame_Angles (copy), mount (copy)
    local Model = Instance.new("Model");
    Model.Name = "JBS_Case";
    local v82 = casePieces(Model, p80);

    if not p81 then
        local v83 = p79:FindFirstChild("UpperTorso") or p79:FindFirstChild("Torso");

        if v83 then
            mount(Model, v83, v83.CFrame * CFrame.new(0, -0.15, v83.Size.Z / 2 + 0.28) * CFrame_Angles(0, 0, 0.24434609527920614), v82, false);

            return Model;
        end;

        Model:Destroy();

        return nil;
    end;

    local HumanoidRootPart = p79:FindFirstChild("HumanoidRootPart");

    if not HumanoidRootPart then
        Model:Destroy();

        return nil;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { p79 };
    local Position = (HumanoidRootPart.CFrame * CFrame.new(2.1, 0, 0.6)).Position;
    local v84 = workspace:Raycast(Position, Vector3.new(0, -8, 0), RaycastParams_new_ret);

    if not v84 then
        Model:Destroy();

        return nil;
    end;

    local LookVector = HumanoidRootPart.CFrame.LookVector;
    local v85 = CFrame.lookAt(v84.Position, v84.Position + Vector3.new(LookVector.X, 0, LookVector.Z)) * CFrame.new(0, 0.23, 0) * CFrame_Angles(-1.5707963267948966, 0, 0);

    for _, v in v82 do
        v[1].CFrame = v85 * v[2];
        v[1].Anchored = true;
    end;

    Model.Parent = workspace;

    return Model;
end;

local function buildFood(p86, p87) -- Line: 257
    -- upvalues: FoodProps (copy)
    local RightHand = p86:FindFirstChild("RightHand");

    if not RightHand then
        return nil;
    end;

    local v88 = FoodProps.Hold(RightHand, p87);
    v88.Parent = p86;

    return v88;
end;

local u89 = {
    Outfit_Charcoal = {
        Cut = "Tux",
        Fabric = true,
        Shirt = "#F7F3EA",
        Neck = "Bow",
        NeckColor = "#111113",
        Lapel = "#111113",
        Satin = true,
        Pocket = "#F1E3CB"
    },
    Outfit_Burgundy = {
        Cut = "Suit",
        Fabric = true,
        Shirt = "#F1E3CB",
        Pants = "#171719",
        Neck = "Bow",
        NeckColor = "#171719",
        Lapel = "#171719",
        Satin = true,
        Pocket = "accent",
        Buttons = "accent"
    },
    Outfit_Emerald = {
        Cut = "Suit",
        Shirt = "#F1E3CB",
        Pants = "#171719",
        Neck = "Bow",
        NeckColor = "#171719",
        Pocket = "#F1E3CB",
        Buttons = "#C9A45C"
    },
    Outfit_Cream = {
        Cut = "Dinner",
        Shirt = "#F7F3EA",
        Pants = "accent",
        Neck = "Bow",
        NeckColor = "accent",
        Satin = true,
        Pocket = "#A3202E",
        Buttons = "accent"
    },
    Outfit_Walnut = {
        Cut = "Vest",
        Fabric = true,
        Shirt = "#F1E3CB",
        Pants = "#2A1C16",
        Shoes = "#4A2E1E",
        Neck = "Tie",
        NeckColor = "accent",
        Buttons = "accent"
    },
    Outfit_SkyBlue = {
        Cut = "Tux",
        Shirt = "#F7F3EA",
        Neck = "Bow",
        NeckColor = "#16324A",
        Lapel = "#3B7CB0",
        Satin = true,
        Pocket = "#FFFFFF",
        Buttons = "#FFFFFF"
    },
    Outfit_Rainbow = {
        Cut = "Tux",
        Shirt = "#F7F3EA",
        Neck = "Bow",
        NeckColor = "#111113",
        Lapel = "#111113",
        Satin = true,
        Pocket = "#F7F3EA",
        Buttons = "#111113"
    },
    Outfit_Diamond = {
        Cut = "Tux",
        Shirt = "#EAF6FF",
        Shoes = "#0E2F78",
        Neck = "Bow",
        NeckColor = "#4FB8FF",
        Lapel = "#C9DDFF",
        Satin = true,
        Buttons = "#4FB8FF"
    },
    Outfit_Lava = {
        Cut = "Tux",
        Shirt = "#E4DEFF",
        Shoes = "#0E0A2A",
        Neck = "Bow",
        NeckColor = "#F4BE5C",
        Lapel = "#0E0A2E",
        Satin = true,
        Buttons = "#F4BE5C"
    },
    Outfit_Santa = {
        Mesh = true,
        Cut = "Tux",
        Fabric = true,
        Shirt = "#F6F0E2",
        Pants = "#161616",
        Shoes = "#101010",
        Neck = "Bow",
        NeckColor = "#8E1626",
        Lapel = "#F1E6CF",
        Buttons = "#D9B24C",
        Cuff = "#F1E6CF",
        Vest = "#18181A",
        Shoulder = {
            Color = "#F1E6CF",
            Side = 0
        },
        Belt = {
            Color = "#141414",
            Buckle = "#D9B24C"
        }
    },
    Outfit_Elf = {
        Mesh = true,
        Cut = "Tux",
        Fabric = true,
        Shirt = "#F6F0E2",
        Pants = "#1B1B1B",
        Shoes = "#101010",
        Neck = "Bow",
        NeckColor = "#A51E2A",
        Lapel = "#D9B24C",
        Satin = true,
        Buttons = "#D9B24C",
        Cuff = "#8C1C24",
        Vest = "#8C1C24",
        WrapOn = "Vest"
    },
    Outfit_Grinch = {
        Mesh = true,
        Cut = "Tux",
        Fabric = true,
        Shirt = "#F2EEDC",
        Shoes = "#141014",
        Neck = "Bow",
        NeckColor = "#5A1E58",
        Lapel = "#9BD52A",
        Satin = true,
        Buttons = "#D9B24C",
        Cuff = "#B3202E",
        Vest = "#7FB82A"
    },
    Outfit_Ice = {
        Mesh = true,
        Cut = "Tux",
        Shirt = "#F4F8FF",
        Shoes = "#0C1430",
        Neck = "Bow",
        NeckColor = "#C9D6EA",
        Lapel = "#A9C8EE",
        Satin = true,
        Buttons = "#D5DEEA",
        Cuff = "#A9C8EE",
        Vest = "#B9CCE8"
    },
    Outfit_Snow = {
        Mesh = true,
        Cut = "Tux",
        Fabric = true,
        Shirt = "#F4F6F2",
        Shoes = "#16201E",
        Neck = "Bow",
        NeckColor = "#0B3A36",
        Lapel = "#F4F6F2",
        Buttons = "#C9D2D0",
        Cuff = "#F4F6F2",
        Vest = "#0B3A36"
    },
    Outfit_Rudolph = {
        Mesh = true,
        Cut = "Tux",
        Fabric = true,
        Shirt = "#F3E7CC",
        Pants = "#1E3A2A",
        Shoes = "#4A2A1A",
        Neck = "Bow",
        NeckColor = "#8A1E2A",
        Lapel = "#EEDEB8",
        Buttons = "#C9CDD2",
        Cuff = "#EEDEB8",
        Vest = "#1E482C"
    },
    Outfit_Fleur = {
        Mesh = true,
        Cut = "Tux",
        Fabric = true,
        Shirt = "#F3E8D4",
        Pants = "#661A44",
        Shoes = "#2E0E20",
        Neck = "Bow",
        NeckColor = "#7E0F48",
        Lapel = "#E2B54A",
        Satin = true,
        Buttons = "#E2B54A",
        Cuff = "#E2B54A",
        Vest = "#EDB13F"
    },
    Outfit_Sombre = {
        Mesh = true,
        Cut = "Tux",
        Fabric = true,
        Shirt = "#2A2D42",
        Pants = "#23273A",
        Shoes = "#1B1E2C",
        Neck = "Bow",
        NeckColor = "#6C2EAA",
        Lapel = "#D2D7E0",
        Satin = true,
        Buttons = "#D2D7E0",
        Cuff = "#6C2EAA",
        Vest = "#2A2E46"
    },
    Outfit_Shattered = {
        Mesh = true,
        Cut = "Tux",
        Fabric = true,
        Shirt = "#EFE6EE",
        Pants = "#17121D",
        Shoes = "#120E17",
        Neck = "Bow",
        NeckColor = "#17121D",
        Lapel = "#17121D",
        Satin = true,
        Buttons = "#C9CBD6",
        Cuff = "#EFE6EE",
        Vest = "#A0081E",
        BareHands = true
    },
    Outfit_CandyCane = {
        Mesh = true,
        Cut = "Tux",
        Fabric = true,
        Shirt = "#F6F0E2",
        Pants = "#241C1A",
        Shoes = "#151211",
        Neck = "Bow",
        NeckColor = "#1E6B3A",
        Lapel = "#F4F1EA",
        Buttons = "#F4F1EA",
        Cuff = "#F4F1EA",
        Vest = "#1E6B3A"
    },
    Outfit_Festive = {
        Mesh = true,
        Cut = "Tux",
        Fabric = true,
        Shirt = "#F4F0E4",
        Pants = "#1B2457",
        Shoes = "#16171C",
        Neck = "Bow",
        NeckColor = "#D9B24C",
        Lapel = "#2A3F90",
        Satin = true,
        Buttons = "#D9B24C",
        Cuff = "#F1E6CF",
        Vest = "#2B44A6"
    }
};
local u90 = {
    Cut = "Suit",
    Shirt = "#F1E3CB",
    Neck = "Tie",
    NeckColor = "accent"
};
local u91 = {
    Shirt = true,
    TShirt = true,
    Jacket = true,
    Sweater = true,
    Pants = true,
    Shorts = true,
    DressSkirt = true
};
local u92 = {
    Shirt = "ShirtTemplate",
    Pants = "PantsTemplate"
};
local Color3_new_ret = Color3.new(0, 0, 0);
local Color3_new_ret2 = Color3.new(1, 1, 1);
local u93 = {
    Suit = true,
    Tux = true,
    Dinner = true,
    Vest = true
};

local function lookOf(u94) -- Line: 333
    -- upvalues: u89 (copy), u90 (copy), u93 (copy), Color3_new_ret2 (copy), Color3_new_ret (copy)
    local u95 = u89[u94.Of or u94.Id] or u90;

    if not u93[u94.Cut or (u95.Cut or "Suit")] then
        return nil;
    end;

    local v96 = u94.Colors and u94.Colors[1];
    local Color3_fromHex_ret = Color3.fromHex("#232326");
    local success, result = pcall(Color3.fromHex, v96 or "");
    local u97 = success and result and result or (Color3_fromHex_ret or Color3.new(0.2, 0.2, 0.2));
    local v98 = u94.Colors and u94.Colors[2];
    local Color3_fromHex_ret2 = Color3.fromHex("#F1E3CB");
    local success2, result2 = pcall(Color3.fromHex, v98 or "");
    local u99 = success2 and result2 and result2 or (Color3_fromHex_ret2 or Color3.new(0.2, 0.2, 0.2));

    local function field(p100) -- Line: 340
        -- upvalues: u94 (copy), u95 (copy)
        local v101 = u94[p100];

        if v101 == nil then
            v101 = u95[p100];
        end;

        return v101;
    end;

    local function color(p102, p103) -- Line: 347
        -- upvalues: u94 (copy), u95 (copy), u99 (copy), u97 (copy)
        local v104 = u94[p102];

        if v104 == nil then
            v104 = u95[p102];
        end;

        if v104 == "accent" then
            return u99;
        end;

        if v104 == "main" then
            return u97;
        end;

        if type(v104) ~= "string" then
            return p103;
        end;

        local success3, result3 = pcall(Color3.fromHex, v104 or "");

        return success3 and result3 and result3 or (p103 or Color3.new(0.2, 0.2, 0.2));
    end;

    local v105;

    if 0.299 * u97.R + 0.587 * u97.G + 0.114 * u97.B < 0.25 then
        v105 = u97:Lerp(Color3_new_ret2, 0.1);
    else
        v105 = u97:Lerp(Color3_new_ret, 0.2);
    end;

    local Neck = u94.Neck;

    if Neck == nil then
        Neck = u95.Neck;
    end;

    local v106 = {};
    local Cut = u94.Cut;

    if Cut == nil then
        Cut = u95.Cut;
    end;

    v106.Cut = Cut or "Suit";
    v106.Effect = u94.Effect;
    v106.Item = u94;
    local v107;

    if u94.Stripes then
        local success3, result3 = pcall(Color3.fromHex, u94.Stripes or "");
        v107 = success3 and result3 and result3 or Color3.new(0.2, 0.2, 0.2);
    else
        v107 = nil;
    end;

    v106.Stripes = v107;
    v106.Main = u97;
    local Color3_fromHex_ret3 = Color3.fromHex("#F1E3CB");
    local Shirt = u94.Shirt;

    if Shirt == nil then
        Shirt = u95.Shirt;
    end;

    if Shirt == "accent" then
        Color3_fromHex_ret3 = u99;
    elseif Shirt == "main" then
        Color3_fromHex_ret3 = u97;
    elseif type(Shirt) == "string" then
        local success3, result3 = pcall(Color3.fromHex, Shirt or "");
        Color3_fromHex_ret3 = success3 and result3 and result3 or (Color3_fromHex_ret3 or Color3.new(0.2, 0.2, 0.2));
    end;

    v106.Shirt = Color3_fromHex_ret3;
    local Pants = u94.Pants;

    if Pants == nil then
        Pants = u95.Pants;
    end;

    local v108;

    if Pants == "accent" then
        v108 = u99;
    elseif Pants == "main" or type(Pants) ~= "string" then
        v108 = u97;
    else
        local success3, result3 = pcall(Color3.fromHex, Pants or "");
        v108 = success3 and result3 and result3 or (u97 or Color3.new(0.2, 0.2, 0.2));
    end;

    v106.Pants = v108;
    local Color3_fromHex_ret4 = Color3.fromHex("#151517");
    local Shoes = u94.Shoes;

    if Shoes == nil then
        Shoes = u95.Shoes;
    end;

    if Shoes == "accent" then
        Color3_fromHex_ret4 = u99;
    elseif Shoes == "main" then
        Color3_fromHex_ret4 = u97;
    elseif type(Shoes) == "string" then
        local success3, result3 = pcall(Color3.fromHex, Shoes or "");
        Color3_fromHex_ret4 = success3 and result3 and result3 or (Color3_fromHex_ret4 or Color3.new(0.2, 0.2, 0.2));
    end;

    v106.Shoes = Color3_fromHex_ret4;

    if Neck ~= "Tie" and Neck ~= "Bow" then
        Neck = nil;
    end;

    v106.Neck = Neck;
    local NeckColor = u94.NeckColor;

    if NeckColor == nil then
        NeckColor = u95.NeckColor;
    end;

    local v109;

    if NeckColor == "accent" then
        v109 = u99;
    elseif NeckColor == "main" then
        v109 = u97;
    elseif type(NeckColor) == "string" then
        local success3, result3 = pcall(Color3.fromHex, NeckColor or "");
        v109 = success3 and result3 and result3 or (u99 or Color3.new(0.2, 0.2, 0.2));
    else
        v109 = u99;
    end;

    v106.NeckColor = v109;
    local Lapel = u94.Lapel;

    if Lapel == nil then
        Lapel = u95.Lapel;
    end;

    if Lapel == "accent" then
        v105 = u99;
    elseif Lapel == "main" then
        v105 = u97;
    elseif type(Lapel) == "string" then
        local success3, result3 = pcall(Color3.fromHex, Lapel or "");
        v105 = success3 and result3 and result3 or (v105 or Color3.new(0.2, 0.2, 0.2));
    end;

    v106.Lapel = v105;
    local Pocket = u94.Pocket;

    if Pocket == nil then
        Pocket = u95.Pocket;
    end;

    local v110;

    if Pocket == "accent" then
        v110 = u99;
    elseif Pocket == "main" then
        v110 = u97;
    elseif type(Pocket) == "string" then
        local success3, result3 = pcall(Color3.fromHex, Pocket or "");
        v110 = success3 and result3 and result3 or Color3.new(0.2, 0.2, 0.2);
    else
        v110 = nil;
    end;

    v106.Pocket = v110;
    local v111 = u97:Lerp(Color3_new_ret, 0.5);
    local Buttons = u94.Buttons;

    if Buttons == nil then
        Buttons = u95.Buttons;
    end;

    if Buttons == "accent" then
        v111 = u99;
    elseif Buttons == "main" then
        v111 = u97;
    elseif type(Buttons) == "string" then
        local success3, result3 = pcall(Color3.fromHex, Buttons or "");
        v111 = success3 and result3 and result3 or (v111 or Color3.new(0.2, 0.2, 0.2));
    end;

    v106.Buttons = v111;
    local Color3_fromHex_ret5 = Color3.fromHex("#F1E3CB");
    local Shirt2 = u94.Shirt;

    if Shirt2 == nil then
        Shirt2 = u95.Shirt;
    end;

    if Shirt2 == "accent" then
        Color3_fromHex_ret5 = u99;
    elseif Shirt2 == "main" then
        Color3_fromHex_ret5 = u97;
    elseif type(Shirt2) == "string" then
        local success3, result3 = pcall(Color3.fromHex, Shirt2 or "");
        Color3_fromHex_ret5 = success3 and result3 and result3 or (Color3_fromHex_ret5 or Color3.new(0.2, 0.2, 0.2));
    end;

    local Cuff = u94.Cuff;

    if Cuff == nil then
        Cuff = u95.Cuff;
    end;

    if Cuff == "accent" then
        Color3_fromHex_ret5 = u99;
    elseif Cuff == "main" then
        Color3_fromHex_ret5 = u97;
    elseif type(Cuff) == "string" then
        local success3, result3 = pcall(Color3.fromHex, Cuff or "");
        Color3_fromHex_ret5 = success3 and result3 and result3 or (Color3_fromHex_ret5 or Color3.new(0.2, 0.2, 0.2));
    end;

    v106.Cuff = Color3_fromHex_ret5;
    local Vest = u94.Vest;

    if Vest == nil then
        Vest = u95.Vest;
    end;

    if Vest == "accent" then
        u97 = u99;
    elseif Vest ~= "main" then
        if type(Vest) == "string" then
            local success3, result3 = pcall(Color3.fromHex, Vest or "");
            u97 = success3 and result3 and result3 or Color3.new(0.2, 0.2, 0.2);
        else
            u97 = nil;
        end;
    end;

    v106.Vest = u97;
    local WrapOn = u94.WrapOn;

    if WrapOn == nil then
        WrapOn = u95.WrapOn;
    end;

    v106.WrapOn = WrapOn;
    local Shoulder = u94.Shoulder;

    if Shoulder == nil then
        Shoulder = u95.Shoulder;
    end;

    v106.Shoulder = Shoulder;
    local Belt = u94.Belt;

    if Belt == nil then
        Belt = u95.Belt;
    end;

    v106.Belt = Belt;
    local BareHands = u94.BareHands;

    if BareHands == nil then
        BareHands = u95.BareHands;
    end;

    v106.BareHands = BareHands == true;
    local Mesh = u94.Mesh;

    if Mesh == nil then
        Mesh = u95.Mesh;
    end;

    v106.Mesh = Mesh == true;
    local Fabric = u94.Fabric;

    if Fabric == nil then
        Fabric = u95.Fabric;
    end;

    local v112;

    if Fabric then
        v112 = Enum.Material.Fabric;
    else
        v112 = Enum.Material.SmoothPlastic;
    end;

    v106.Mat = v112;
    local Satin = u94.Satin;

    if Satin == nil then
        Satin = u95.Satin;
    end;

    local v113;

    if Satin then
        v113 = Enum.Material.SmoothPlastic;
    else
        local Fabric2 = u94.Fabric;

        if Fabric2 == nil then
            Fabric2 = u95.Fabric;
        end;

        if Fabric2 then
            v113 = Enum.Material.Fabric;
        else
            v113 = Enum.Material.SmoothPlastic;
        end;
    end;

    v106.LapelMat = v113;

    return v106;
end;

u1.LookOf = lookOf;

local function triCF(p114, p115, p116, p117, p118) -- Line: 392
    local v119 = p114 + Vector3.new(p115 * p117 / 2, p116 * p118 / 2, 0);

    return CFrame.fromMatrix(v119, Vector3.new(0, 0, p115 * p116), Vector3.new(0, p116, 0), (Vector3.new(-p115, 0, 0)));
end;

local function tint(p120, p121, p122) -- Line: 397
    if p121 and p121:IsA("BasePart") then
        if p120.Tint[p121] == nil then
            p120.Tint[p121] = p121.Color;
        end;

        p121.Color = p122;
    end;
end;

local function hideClothing(p123, p124) -- Line: 407
    -- upvalues: u92 (copy), SheerTights (copy), u91 (copy), hideHandle (copy)
    for _, child in p124:GetChildren() do
        local v125 = u92[child.ClassName];

        if not v125 or child.Name ~= SheerTights.Name then
            if v125 and p123.Clothes[child] == nil then
                p123.Clothes[child] = child[v125];
                child[v125] = "";
            elseif child:IsA("Accessory") then
                local success, result = pcall(function() -- Line: 416
                    -- upvalues: child (copy)
                    return child.AccessoryType;
                end);
                local Handle = child:FindFirstChild("Handle");

                if success and (result and (u91[result.Name] and (Handle and (Handle:IsA("BasePart") and Handle.LocalTransparencyModifier < 1)))) then
                    hideHandle(p123.Layers, Handle);
                end;
            end;
        end;
    end;
end;

local function clearOutfit(p126) -- Line: 427
    -- upvalues: SkirtDriver (copy), Skins (copy), u92 (copy), showHandles (copy)
    SkirtDriver.Remove(p126);

    if p126.Tights then
        p126.Tights:Destroy();
        p126.Tights = nil;
    end;

    if p126.Skin then
        Skins.Clear(p126.Skin);
        p126.Skin = nil;
    end;

    if p126.Outfit then
        p126.Outfit:Destroy();
        p126.Outfit = nil;
    end;

    for i, v in p126.Tint or {} do
        if i.Parent then
            i.Color = v;
        end;
    end;

    for i, v in p126.Clothes or {} do
        if i.Parent then
            i[u92[i.ClassName]] = v;
        end;
    end;

    showHandles(p126.Layers);
    p126.Tint = {};
    p126.Clothes = {};
    p126.Layers = {};
end;

local function bodySig(p127) -- Line: 455
    local v128 = p127:FindFirstChild("UpperTorso") or p127:FindFirstChild("Torso");

    return not (v128 and v128:IsA("BasePart")) and "" or string.format("%s%.2f,%.2f,%.2f", v128.Name, v128.Size.X, v128.Size.Y, v128.Size.Z);
end;

local function torsoPieces(p129, p130, p131, p132, p133) -- Line: 464
    -- upvalues: triCF (copy), CFrame_Angles (copy)
    local Size = p130.Size;
    local X = Size.X;
    local Y = Size.Y;
    local Z = Size.Z;
    local math_clamp_ret = math.clamp(X / 2, 0.5, 1.6);
    local v134 = math_clamp_ret * 0.035;
    local v135 = p131.Cut == "Vest";
    local v136 = {};
    local v137 = Y / 2 + v134;
    local v138;

    if p132 and v135 then
        v138 = math.min(Y + v134, math_clamp_ret * 1.45);
    else
        v138 = Y + v134;
    end;

    local v139 = v137 - v138;
    local v140 = {};
    local Vector3_new_ret = Vector3.new(X + v134 * 2, v138, Z + v134 * 2);
    local Main = p131.Main;
    local Mat = p131.Mat;
    local Part = Instance.new("Part");
    Part.Name = v135 and "Waistcoat" or "Jacket";
    Part.Size = Vector3_new_ret;
    Part.Color = Main;
    Part.Material = Mat or Enum.Material.SmoothPlastic;
    Part.Anchored = false;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Massless = true;
    Part.CastShadow = false;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    Part.Transparency = 0;
    Part.Parent = p129;
    v140[1], v140[2] = Part, CFrame.new(0, v137 - v138 / 2, 0);
    table.insert(v136, v140);
    local math_min_ret = math.min(Y, math_clamp_ret * 1.6);
    local v141 = (v135 and 0.15 or 0.17) * X;
    local v142 = (v135 and 0.7 or 0.6) * math_min_ret;
    local v143 = -(Z / 2 + v134);
    local v144 = math_clamp_ret * 0.02;

    for _, v in { -1, 1 } do
        local v145 = {};
        local Vector3_new_ret2 = Vector3.new(v144, v142, v141);
        local Shirt = p131.Shirt;
        local SmoothPlastic = Enum.Material.SmoothPlastic;
        local WedgePart = Instance.new("WedgePart");
        WedgePart.Name = "ShirtFront";
        WedgePart.Size = Vector3_new_ret2;
        WedgePart.Color = Shirt;
        WedgePart.Material = SmoothPlastic or Enum.Material.SmoothPlastic;
        WedgePart.Anchored = false;
        WedgePart.CanCollide = false;
        WedgePart.CanQuery = false;
        WedgePart.CanTouch = false;
        WedgePart.Massless = true;
        WedgePart.CastShadow = false;
        WedgePart.TopSurface = Enum.SurfaceType.Smooth;
        WedgePart.BottomSurface = Enum.SurfaceType.Smooth;
        WedgePart.Transparency = 0;
        WedgePart.Parent = p129;
        v145[1], v145[2] = WedgePart, triCF(Vector3.new(0, v137, v143 - v144 / 2), v, -1, v141, v142);
        table.insert(v136, v145);
    end;

    if p131.Vest and not v135 then
        for _, v in { -1, 1 } do
            local v146 = {};
            local Vector3_new_ret2 = Vector3.new(v144, v142 * 0.58, 0.58 * v141);
            local Vest = p131.Vest;
            local Mat2 = p131.Mat;
            local WedgePart = Instance.new("WedgePart");
            WedgePart.Name = "VestFront";
            WedgePart.Size = Vector3_new_ret2;
            WedgePart.Color = Vest;
            WedgePart.Material = Mat2 or Enum.Material.SmoothPlastic;
            WedgePart.Anchored = false;
            WedgePart.CanCollide = false;
            WedgePart.CanQuery = false;
            WedgePart.CanTouch = false;
            WedgePart.Massless = true;
            WedgePart.CastShadow = false;
            WedgePart.TopSurface = Enum.SurfaceType.Smooth;
            WedgePart.BottomSurface = Enum.SurfaceType.Smooth;
            WedgePart.Transparency = 0;
            WedgePart.Parent = p129;
            v146[1], v146[2] = WedgePart, triCF(Vector3.new(0, v137 - v142 * 0.42000000000000004, v143 - v144 * 1.5), v, -1, 0.58 * v141, v142 * 0.58);
            table.insert(v136, v146);
        end;
    end;

    if not v135 then
        local math_sqrt_ret = math.sqrt(v141 * v141 + v142 * v142);
        local v147 = math_clamp_ret * 0.15;
        local v148 = math_clamp_ret * 0.026;

        for _, v in { -1, 1 } do
            local v149 = Vector3.new(-v * v141, -v142, 0) / math_sqrt_ret;
            local v150 = Vector3.new(v * v142, -v141, 0) / math_sqrt_ret;
            local Vector3_new_ret2 = Vector3.new(v * v141 / 2, v137 - v142 / 2, v143 - v148 / 2);
            local v151 = {};
            local Vector3_new_ret3 = Vector3.new(v147, math_sqrt_ret, v148);
            local Lapel = p131.Lapel;
            local LapelMat = p131.LapelMat;
            local Part2 = Instance.new("Part");
            Part2.Name = "Lapel";
            Part2.Size = Vector3_new_ret3;
            Part2.Color = Lapel;
            Part2.Material = LapelMat or Enum.Material.SmoothPlastic;
            Part2.Anchored = false;
            Part2.CanCollide = false;
            Part2.CanQuery = false;
            Part2.CanTouch = false;
            Part2.Massless = true;
            Part2.CastShadow = false;
            Part2.TopSurface = Enum.SurfaceType.Smooth;
            Part2.BottomSurface = Enum.SurfaceType.Smooth;
            Part2.Transparency = 0;
            Part2.Parent = p129;
            v151[1], v151[2] = Part2, CFrame.fromMatrix(Vector3_new_ret2 + v150 * (v147 / 2), v150, v149);
            table.insert(v136, v151);
        end;
    end;

    local v152 = v143 - v144;

    if p131.Neck == "Tie" then
        local v153 = v142 * 0.74 - math_clamp_ret * 0.15;
        local v154 = {};
        local Vector3_new_ret2 = Vector3.new(math_clamp_ret * 0.15, math_clamp_ret * 0.12, math_clamp_ret * 0.045);
        local NeckColor = p131.NeckColor;
        local Fabric = Enum.Material.Fabric;
        local Part2 = Instance.new("Part");
        Part2.Name = "TieKnot";
        Part2.Size = Vector3_new_ret2;
        Part2.Color = NeckColor;
        Part2.Material = Fabric or Enum.Material.SmoothPlastic;
        Part2.Anchored = false;
        Part2.CanCollide = false;
        Part2.CanQuery = false;
        Part2.CanTouch = false;
        Part2.Massless = true;
        Part2.CastShadow = false;
        Part2.TopSurface = Enum.SurfaceType.Smooth;
        Part2.BottomSurface = Enum.SurfaceType.Smooth;
        Part2.Transparency = 0;
        Part2.Parent = p129;
        v154[1], v154[2] = Part2, CFrame.new(0, v137 - math_clamp_ret * 0.09, v152 - math_clamp_ret * 0.0225);
        table.insert(v136, v154);
        local v155 = {};
        local Vector3_new_ret3 = Vector3.new(math_clamp_ret * 0.15, v153, math_clamp_ret * 0.03);
        local NeckColor2 = p131.NeckColor;
        local Fabric2 = Enum.Material.Fabric;
        local Part3 = Instance.new("Part");
        Part3.Name = "Tie";
        Part3.Size = Vector3_new_ret3;
        Part3.Color = NeckColor2;
        Part3.Material = Fabric2 or Enum.Material.SmoothPlastic;
        Part3.Anchored = false;
        Part3.CanCollide = false;
        Part3.CanQuery = false;
        Part3.CanTouch = false;
        Part3.Massless = true;
        Part3.CastShadow = false;
        Part3.TopSurface = Enum.SurfaceType.Smooth;
        Part3.BottomSurface = Enum.SurfaceType.Smooth;
        Part3.Transparency = 0;
        Part3.Parent = p129;
        v155[1], v155[2] = Part3, CFrame.new(0, v137 - math_clamp_ret * 0.15 - v153 / 2, v152 - math_clamp_ret * 0.015);
        table.insert(v136, v155);
    elseif p131.Neck == "Bow" then
        for _, v in { -1, 1 } do
            local v156 = {};
            local Vector3_new_ret2 = Vector3.new(math_clamp_ret * 0.17, math_clamp_ret * 0.12, math_clamp_ret * 0.04);
            local NeckColor = p131.NeckColor;
            local SmoothPlastic = Enum.Material.SmoothPlastic;
            local Part2 = Instance.new("Part");
            Part2.Name = "BowWing";
            Part2.Size = Vector3_new_ret2;
            Part2.Color = NeckColor;
            Part2.Material = SmoothPlastic or Enum.Material.SmoothPlastic;
            Part2.Anchored = false;
            Part2.CanCollide = false;
            Part2.CanQuery = false;
            Part2.CanTouch = false;
            Part2.Massless = true;
            Part2.CastShadow = false;
            Part2.TopSurface = Enum.SurfaceType.Smooth;
            Part2.BottomSurface = Enum.SurfaceType.Smooth;
            Part2.Transparency = 0;
            Part2.Parent = p129;
            v156[1], v156[2] = Part2, CFrame.new(v * 0.095 * math_clamp_ret, v137 - math_clamp_ret * 0.09, v152 - math_clamp_ret * 0.02) * CFrame_Angles(0, 0, -v * 0.18);
            table.insert(v136, v156);
        end;

        local v157 = {};
        local Vector3_new_ret2 = Vector3.new(math_clamp_ret * 0.06, math_clamp_ret * 0.075, math_clamp_ret * 0.05);
        local NeckColor = p131.NeckColor;
        local SmoothPlastic = Enum.Material.SmoothPlastic;
        local Part2 = Instance.new("Part");
        Part2.Name = "BowKnot";
        Part2.Size = Vector3_new_ret2;
        Part2.Color = NeckColor;
        Part2.Material = SmoothPlastic or Enum.Material.SmoothPlastic;
        Part2.Anchored = false;
        Part2.CanCollide = false;
        Part2.CanQuery = false;
        Part2.CanTouch = false;
        Part2.Massless = true;
        Part2.CastShadow = false;
        Part2.TopSurface = Enum.SurfaceType.Smooth;
        Part2.BottomSurface = Enum.SurfaceType.Smooth;
        Part2.Transparency = 0;
        Part2.Parent = p129;
        v157[1], v157[2] = Part2, CFrame.new(0, v137 - math_clamp_ret * 0.09, v152 - math_clamp_ret * 0.025);
        table.insert(v136, v157);
    end;

    if p131.Pocket and not v135 then
        local v158 = {};
        local Vector3_new_ret2 = Vector3.new(math_clamp_ret * 0.2, math_clamp_ret * 0.08, math_clamp_ret * 0.02);
        local Pocket = p131.Pocket;
        local Fabric = Enum.Material.Fabric;
        local Part2 = Instance.new("Part");
        Part2.Name = "PocketSquare";
        Part2.Size = Vector3_new_ret2;
        Part2.Color = Pocket;
        Part2.Material = Fabric or Enum.Material.SmoothPlastic;
        Part2.Anchored = false;
        Part2.CanCollide = false;
        Part2.CanQuery = false;
        Part2.CanTouch = false;
        Part2.Massless = true;
        Part2.CastShadow = false;
        Part2.TopSurface = Enum.SurfaceType.Smooth;
        Part2.BottomSurface = Enum.SurfaceType.Smooth;
        Part2.Transparency = 0;
        Part2.Parent = p129;
        v158[1], v158[2] = Part2, CFrame.new(-0.3 * X, v137 - math_min_ret * 0.37, v143 - math_clamp_ret * 0.01) * CFrame_Angles(0, 0, -0.1);
        table.insert(v136, v158);
    end;

    for i, v in v135 and { 0.07, 0.24, 0.41 } or (p131.Cut == "Suit" and { 0.08, 0.34 } or { 0.08 }) do
        local v159 = v137 - v142 - v * math_clamp_ret;

        if (not p133 or i == 1) and v139 + math_clamp_ret * 0.06 < v159 then
            local v160 = {};
            local v161 = math_clamp_ret * 0.09;
            local Buttons = p131.Buttons;
            local SmoothPlastic = Enum.Material.SmoothPlastic;
            local Vector3_new_ret2 = Vector3.new(math_clamp_ret * 0.03, v161, v161);
            local Cylinder = Enum.PartType.Cylinder;
            local Part2 = Instance.new("Part");
            Part2.Name = "Button";
            Part2.Size = Vector3_new_ret2;
            Part2.Color = Buttons;
            Part2.Material = SmoothPlastic or Enum.Material.SmoothPlastic;
            Part2.Anchored = false;
            Part2.CanCollide = false;
            Part2.CanQuery = false;
            Part2.CanTouch = false;
            Part2.Massless = true;
            Part2.CastShadow = false;
            Part2.TopSurface = Enum.SurfaceType.Smooth;
            Part2.BottomSurface = Enum.SurfaceType.Smooth;
            Part2.Transparency = 0;

            if Cylinder then
                Part2.Shape = Cylinder;
            end;

            Part2.Parent = p129;
            v160[1], v160[2] = Part2, CFrame.new(0, v159, v143 - math_clamp_ret * 0.015) * CFrame_Angles(0, 1.5707963267948966, 0);
            table.insert(v136, v160);
        end;
    end;

    if v135 then
        for _, v in { -1, 1 } do
            local v162 = {};
            local Vector3_new_ret2 = Vector3.new(v144, math_clamp_ret * 0.16, math_clamp_ret * 0.3);
            local Main2 = p131.Main;
            local Mat2 = p131.Mat;
            local WedgePart = Instance.new("WedgePart");
            WedgePart.Name = "VestPoint";
            WedgePart.Size = Vector3_new_ret2;
            WedgePart.Color = Main2;
            WedgePart.Material = Mat2 or Enum.Material.SmoothPlastic;
            WedgePart.Anchored = false;
            WedgePart.CanCollide = false;
            WedgePart.CanQuery = false;
            WedgePart.CanTouch = false;
            WedgePart.Massless = true;
            WedgePart.CastShadow = false;
            WedgePart.TopSurface = Enum.SurfaceType.Smooth;
            WedgePart.BottomSurface = Enum.SurfaceType.Smooth;
            WedgePart.Transparency = 0;
            WedgePart.Parent = p129;
            v162[1], v162[2] = WedgePart, triCF(Vector3.new(0, v139, v143 - v144 / 2), v, -1, math_clamp_ret * 0.3, math_clamp_ret * 0.16);
            table.insert(v136, v162);
        end;
    end;

    return v136, math_clamp_ret, v134;
end;

local function pinstripes(u163, p164, u165, p166, u167, p168, p169, p170, p171) -- Line: 537
    -- upvalues: mount (copy)
    local v172 = 0.028 * p168;
    local v173 = 0.026 * p168;
    local u174 = {};
    local v175 = p166.Y / 2;

    local function add(p176, p177, p178, p179, p180, p181) -- Line: 540
        -- upvalues: u174 (copy), u163 (copy), u167 (copy), u165 (copy)
        local v182 = {};
        local Vector3_new_ret = Vector3.new(p178, p181, p179);
        local Stripes = u167.Stripes;
        local Mat = u167.Mat;
        local Part = Instance.new("Part");
        Part.Name = "Stripe";
        Part.Size = Vector3_new_ret;
        Part.Color = Stripes;
        Part.Material = Mat or Enum.Material.SmoothPlastic;
        Part.Anchored = false;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Massless = true;
        Part.CastShadow = false;
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Enum.SurfaceType.Smooth;
        Part.Transparency = 0;
        Part.Parent = u163;
        v182[1], v182[2] = Part, u165 * CFrame.new(p176, p180 - p181 / 2, p177);
        table.insert(u174, v182);
    end;

    for _, v in p169 do
        local v183 = v175 - (v[2] or 0);
        add(v[1] * p166.X, -p166.Z / 2 - v173 / 2 + 0.004, v172, v173, v183, v175 + v183);
    end;

    for _, v in p170 do
        add(v * p166.X, p166.Z / 2 + v173 / 2 - 0.004, v172, v173, v175, p166.Y);
    end;

    for _, v in p171 do
        local v184 = v;

        for _, v2 in { -1, 1 } do
            add(v2 * (p166.X / 2 + v173 / 2 - 0.004), v184 * p166.Z, v173, v172, v175, p166.Y);
        end;
    end;

    mount(u163, p164, p164.CFrame, u174, false);
end;

local Color3_fromRGB_ret = Color3.fromRGB(236, 232, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(244, 190, 92);
local u185 = {
    F = { 0, -1 },
    B = { 180, -1 },
    L = { 90, 0 },
    R = { -90, 0 }
};

local function faceCF(p186, p187, p188, p189, p190, p191) -- Line: 564
    -- upvalues: CFrame_Angles (copy), u185 (copy), math_rad (copy)
    local v192;

    if p188 == "L" or p188 == "R" then
        v192 = p187.X;
    else
        v192 = p187.Z;
    end;

    local v193;

    if p188 == "L" or p188 == "R" then
        v193 = p187.Z;
    else
        v193 = p187.X;
    end;

    return p186 * CFrame_Angles(0, math_rad(u185[p188][1]), 0) * CFrame.new(p189 * v193, p190 * p187.Y, -(v192 / 2 + p191));
end;

local function stars(u194, p195, p196, p197, p198, p199, p200, p201) -- Line: 569
    -- upvalues: faceCF (copy), Color3_fromRGB_ret (copy), CFrame_Angles (copy), math_rad (copy), mount (copy)
    local u202 = {};

    for _, v in p199 do
        local u203 = faceCF(p196, p197, v[1], v[2], v[3], 0.006);
        local v204 = v[4] * p198;
        local u205 = {};

        local function v210(p206, p207, p208) -- Line: 575
            -- upvalues: u194 (copy), Color3_fromRGB_ret (ref), u205 (copy), u202 (copy), u203 (copy), CFrame_Angles (ref), math_rad (ref)
            local Vector3_new_ret = Vector3.new(p206, p207, 0.02);
            local Neon = Enum.Material.Neon;
            local Part = Instance.new("Part");
            Part.Name = "Star";
            Part.Size = Vector3_new_ret;
            Part.Color = Color3_fromRGB_ret;
            Part.Material = Neon or Enum.Material.SmoothPlastic;
            Part.Anchored = false;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.Massless = true;
            Part.CastShadow = false;
            Part.TopSurface = Enum.SurfaceType.Smooth;
            Part.BottomSurface = Enum.SurfaceType.Smooth;
            Part.Transparency = 0;
            Part.Parent = u194;
            table.insert(u205, Part);
            local v209 = { Part, u203 * CFrame_Angles(0, 0, (math_rad(p208))) };
            table.insert(u202, v209);
        end;

        if v[4] >= 0.1 then
            v210(v204 * 2, v204 * 0.26, 0);
            v210(v204 * 2, v204 * 0.26, 90);
            v210(v204 * 0.66, v204 * 0.66, 45);
        else
            v210(v204, v204, 45);
        end;

        local v211 = {
            Parts = u205,
            Speed = p201:NextNumber(1.1, 2.6),
            Phase = p201:NextNumber(0, 6.28)
        };
        table.insert(p200, v211);
    end;

    mount(u194, p195, p195.CFrame, u202, false);
end;

local function crescent(p212, p213, p214, p215, p216, p217) -- Line: 592
    -- upvalues: math_rad (copy), Color3_fromRGB_ret2 (copy), CFrame_Angles (copy), mount (copy)
    local v218 = {};

    for i = -p216, p216 do
        local v219 = math_rad(i * 119 / p216);
        local v220 = 0.06 * p215 + 0.46 * p215 * (1 - (i / (p216 + 0.2)) ^ 2);
        local Vector3_new_ret = Vector3.new(v220, p215 * 2.4 / p216, 0.03);
        local Neon = Enum.Material.Neon;
        local Part = Instance.new("Part");
        Part.Name = "Moon";
        Part.Size = Vector3_new_ret;
        Part.Color = Color3_fromRGB_ret2;
        Part.Material = Neon or Enum.Material.SmoothPlastic;
        Part.Anchored = false;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Massless = true;
        Part.CastShadow = false;
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Enum.SurfaceType.Smooth;
        Part.Transparency = 0;
        Part.Parent = p212;
        local v221 = { Part, p214 * CFrame_Angles(0, 0, (math_rad(p217))) * CFrame.new(-math.cos(v219) * (p215 - v220 / 2), math.sin(v219) * (p215 - v220 / 2), 0) * CFrame_Angles(0, 0, -v219) };
        table.insert(v218, v221);
        local _ = i;
    end;

    mount(p212, p213, p213.CFrame, v218, false);
end;

local u222 = {
    Jacket = { { "F", 0.36, 0.2, 0.1 }, { "F", 0.3, -0.16, 0.045 }, { "F", -0.38, -0.2, 0.1 }, { "F", -0.22, -0.4, 0.045 }, { "F", 0.42, -0.38, 0.05 }, { "F", 0.42, 0.42, 0.045 }, { "B", -0.33, 0.32, 0.13 }, { "B", 0.34, 0.36, 0.06 }, { "B", 0.36, -0.06, 0.1 }, { "B", -0.37, -0.12, 0.05 }, { "B", 0.16, -0.4, 0.06 }, { "B", -0.2, -0.38, 0.1 }, { "B", 0.08, 0.43, 0.045 } },
    Hem = { { "F", -0.34, 0.05, 0.05 }, { "F", 0.3, -0.1, 0.045 }, { "B", -0.3, 0, 0.045 }, { "B", 0.28, 0.1, 0.06 } },
    Even = { { "F", -0.18, 0.22, 0.06 }, { "F", 0.22, -0.24, 0.04 }, { "B", 0.16, 0.1, 0.06 }, { "L", 0.1, -0.12, 0.06 }, { "R", -0.14, 0.18, 0.06 } },
    Odd = { { "F", 0.16, 0.1, 0.1 }, { "B", -0.18, -0.16, 0.05 }, { "L", -0.1, 0.2, 0.05 }, { "R", 0.1, -0.2, 0.05 } }
};

local function neon(u223, p224, u225, u226, u227) -- Line: 613
    -- upvalues: mount (copy), faceCF (copy), CFrame_Angles (copy), Color3_new_ret2 (copy), SkinThemes (copy)
    local Neon = Enum.Material.Neon;
    local u228 = 0.05 * u225;

    local function tubes(p229, p230, p231) -- Line: 616
        -- upvalues: u226 (copy), mount (ref), u223 (copy)
        local v232 = {};

        for _, v in p230 do
            table.insert(v232, v[1]);
        end;

        table.insert(u226, {
            Parts = v232,
            At = p231
        });
        mount(u223, p229, p229.CFrame, p230, false);
    end;

    local function tube(p233, p234, p235, p236, p237, p238, p239) -- Line: 625
        -- upvalues: faceCF (ref), CFrame_Angles (ref), tubes (copy), u223 (copy), u228 (copy), Color3_new_ret2 (ref), Neon (copy)
        local v240;

        if p234 == "L" or p234 == "R" then
            v240 = p233[3].Z;
        else
            v240 = p233[3].X;
        end;

        local Vector3_new_ret = Vector3.new((p237 - p235) * v240, (p238 - p236) * p233[3].Y, 0);
        local v241 = faceCF(p233[2], p233[3], p234, (p235 + p237) / 2, (p236 + p238) / 2, 0.008) * CFrame_Angles(0, 0, (math.atan2(Vector3_new_ret.Y, Vector3_new_ret.X)));
        local v242 = p233[1];
        local v243 = {};
        local v244 = {};
        local Vector3_new_ret2 = Vector3.new(Vector3_new_ret.Magnitude + u228 * 0.6, u228, 0.03);
        local Part = Instance.new("Part");
        Part.Name = "Neon";
        Part.Size = Vector3_new_ret2;
        Part.Color = Color3_new_ret2;
        Part.Material = Neon or Enum.Material.SmoothPlastic;
        Part.Anchored = false;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Massless = true;
        Part.CastShadow = false;
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Enum.SurfaceType.Smooth;
        Part.Transparency = 0;
        Part.Parent = u223;
        v244[1], v244[2] = Part, v241;
        v243[1] = v244;
        tubes(v242, v243, p239);
    end;

    local function band(p245, p246, p247) -- Line: 632
        -- upvalues: u223 (copy), u225 (copy), u228 (copy), Color3_new_ret2 (ref), Neon (copy), tubes (copy)
        local v248 = p245[3];
        local v249 = {};

        for _, v in { -1, 1 } do
            local v250 = {};
            local Vector3_new_ret = Vector3.new(v248.X + 0.05 * u225, u228, 0.03);
            local Part = Instance.new("Part");
            Part.Name = "Neon";
            Part.Size = Vector3_new_ret;
            Part.Color = Color3_new_ret2;
            Part.Material = Neon or Enum.Material.SmoothPlastic;
            Part.Anchored = false;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.Massless = true;
            Part.CastShadow = false;
            Part.TopSurface = Enum.SurfaceType.Smooth;
            Part.BottomSurface = Enum.SurfaceType.Smooth;
            Part.Transparency = 0;
            Part.Parent = u223;
            v250[1], v250[2] = Part, p245[2] * CFrame.new(0, p246 * v248.Y, v * (v248.Z / 2 + 0.008));
            table.insert(v249, v250);
            local v251 = {};
            local Vector3_new_ret2 = Vector3.new(0.03, u228, v248.Z + 0.05 * u225);
            local Part2 = Instance.new("Part");
            Part2.Name = "Neon";
            Part2.Size = Vector3_new_ret2;
            Part2.Color = Color3_new_ret2;
            Part2.Material = Neon or Enum.Material.SmoothPlastic;
            Part2.Anchored = false;
            Part2.CanCollide = false;
            Part2.CanQuery = false;
            Part2.CanTouch = false;
            Part2.Massless = true;
            Part2.CastShadow = false;
            Part2.TopSurface = Enum.SurfaceType.Smooth;
            Part2.BottomSurface = Enum.SurfaceType.Smooth;
            Part2.Transparency = 0;
            Part2.Parent = u223;
            v251[1], v251[2] = Part2, p245[2] * CFrame.new(v * (v248.X / 2 + 0.008), p246 * v248.Y, 0);
            table.insert(v249, v251);
        end;

        tubes(p245[1], v249, p247);
    end;

    local function emblem(p252, p253, p254, p255, p256, p257) -- Line: 640
        -- upvalues: faceCF (ref), SkinThemes (ref), u227 (copy), u223 (copy), Color3_new_ret2 (ref), Neon (copy), tubes (copy)
        local v258 = faceCF(p252[2], p252[3], p253, p254, p255, 0.016);
        local v259 = {};

        for _, v in SkinThemes.Sign(u227, p256, 0.04) do
            local v260 = {};
            local v261 = v[1];
            local Part = Instance.new("Part");
            Part.Name = "Neon";
            Part.Size = v261;
            Part.Color = Color3_new_ret2;
            Part.Material = Neon or Enum.Material.SmoothPlastic;
            Part.Anchored = false;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.Massless = true;
            Part.CastShadow = false;
            Part.TopSurface = Enum.SurfaceType.Smooth;
            Part.BottomSurface = Enum.SurfaceType.Smooth;
            Part.Transparency = 0;
            Part.Parent = u223;
            v260[1], v260[2] = Part, v258 * v[2];
            table.insert(v259, v260);
        end;

        tubes(p252[1], v259, p257);
    end;

    for i, v in p224 do
        local Name = v[1].Name;

        if i == 1 then
            local v262 = math.min(v[3].Y, 1.6 * u225) * 0.6 / v[3].Y;
            local v263 = v;

            for _, v2 in { -1, 1 } do
                tube(v263, "F", v2 * 0.31, 0.47, v2 * 0.06, 0.5 - v262 - 0.02, 0.1);
                tube(v263, "F", v2 * 0.44, 0.46, v2 * 0.44, -0.46, 0.4);
            end;

            tube(v263, "F", 0, 0.5 - v262 - 0.04, 0, -0.47, 0.3);

            for _, v2 in { "L", "R" } do
                tube(v263, v2, 0, 0.1, 0, -0.46, 0.55);
            end;

            for _, v2 in { -1, 1 } do
                tube(v263, "B", v2 * 0.42, 0.42, v2 * 0.42, -0.46, 0.4);
            end;

            tube(v263, "B", -0.42, 0.42, 0.42, 0.42, 0.15);
            emblem(v263, "B", 0, -0.02, 0.46 * u225, 0.7);
            emblem(v263, "F", -0.3, 0.12, 0.13 * u225, 0.7);
        elseif v[3].X > 1.3 * u225 then
            band(v, -0.4, 0.6);
        elseif string.find(Name, "Leg") then
            tube(v, string.find(Name, "Left") and "L" or "R", 0, 0.5, 0, -0.5, 0.75);

            if not string.find(Name, "Upper") then
                band(v, -0.34, 0.95);
            end;
        else
            band(v, string.find(Name, "Upper") and 0 or 0.12, string.find(Name, "Upper") and 0.3 or 0.5);

            if string.find(Name, "Lower") then
                band(v, -0.24, 0.6);
            else
                emblem(v, string.find(Name, "Left") and "L" or "R", 0, 0.27, 0.13 * u225, 0.7);
            end;
        end;
    end;

    local v264 = {};

    for _, child in u223:GetChildren() do
        if child.Name == "BowWing" or (child.Name == "BowKnot" or child.Name == "Button") then
            child.Material = Neon;
            table.insert(v264, child);
        end;
    end;

    table.insert(u226, {
        At = 0,
        Parts = v264
    });
end;

local function templateOf(p265) -- Line: 707
    -- upvalues: ReplicatedStorage (copy)
    local JBSAssets = ReplicatedStorage:FindFirstChild("JBSAssets");

    if JBSAssets then
        JBSAssets = JBSAssets:FindFirstChild("Looks");
    end;

    if JBSAssets then
        JBSAssets = JBSAssets:FindFirstChild(p265);
    end;

    if JBSAssets and JBSAssets:FindFirstChildWhichIsA("MeshPart") then
        return JBSAssets;
    end;

    return nil;
end;

local function meshKitOf(p266) -- Line: 716
    -- upvalues: ReplicatedStorage (copy)
    if not p266.Mesh then
        return nil;
    end;

    local Id = p266.Item.Id;
    local JBSAssets = ReplicatedStorage:FindFirstChild("JBSAssets");

    if JBSAssets then
        JBSAssets = JBSAssets:FindFirstChild("Looks");
    end;

    if JBSAssets then
        JBSAssets = JBSAssets:FindFirstChild(Id);
    end;

    if JBSAssets and JBSAssets:FindFirstChildWhichIsA("MeshPart") then
        return JBSAssets;
    end;

    return nil;
end;

local Color3_new_ret3 = Color3.new(1, 1, 1);

function u1.DressNames(p267) -- Line: 737
    local v268;

    if type(p267) == "table" then
        v268 = p267.Id;
    else
        v268 = false;
    end;

    if type(v268) ~= "string" or v268 == "" then
        return { "Dress_Generic" };
    end;

    local string_gsub_ret = string.gsub(v268, "^Outfit_", "");
    local v269 = { "Dress_" .. string_gsub_ret };

    if string_gsub_ret ~= v268 then
        table.insert(v269, "Dress_" .. v268);
    end;

    table.insert(v269, "Dress_Generic");

    return v269;
end;

local function genericDressOf(p270) -- Line: 751
    -- upvalues: DressMesh (copy), ReplicatedStorage (copy), u1 (copy)
    if not DressMesh.Enabled then
        return nil;
    end;

    local JBSAssets = ReplicatedStorage:FindFirstChild("JBSAssets");

    if JBSAssets then
        JBSAssets = JBSAssets:FindFirstChild("Looks");
    end;

    for _, v in not JBSAssets and {} or u1.DressNames(p270) do
        local v271 = JBSAssets:FindFirstChild(v);

        if v271 and v271:FindFirstChildWhichIsA("MeshPart") then
            return v271;
        end;
    end;

    return nil;
end;

local function isSkinned(p272) -- Line: 766
    return p272:GetAttribute("Skinned") == true and true or p272:FindFirstChildWhichIsA("Bone", true) ~= nil;
end;

local u273 = {
    { "LowerTorso", DressMesh.ClubLower },
    { "LeftUpperLeg", DressMesh.ClubLeg },
    { "RightUpperLeg", DressMesh.ClubLeg }
};

local function skinScale(p274) -- Line: 773
    -- upvalues: u273 (copy)
    local v275 = (1 / 0);
    local v276 = (-1 / 0);

    for _, v in u273 do
        local v277 = p274:FindFirstChild(v[1]);

        if not (v277 and v277:IsA("BasePart")) then
            return { 0, 0 };
        end;

        local Size = v277.Size;
        local v278 = v[2];
        v275 = math.min(v275, Size.X / v278[1], Size.Y / v278[2], Size.Z / v278[3]);
        v276 = math.max(v276, Size.X / v278[1], Size.Y / v278[2], Size.Z / v278[3]);
    end;

    return { v275, v276 };
end;

local function planPieces(p279, p280, p281) -- Line: 792
    -- upvalues: DressMesh (copy), skinScale (copy)
    local v282 = {};

    for _, v in p280 do
        if not p281 or v:GetAttribute("Lite") ~= false then
            local v283 = p279:FindFirstChild(v:GetAttribute("Host") or "");
            local Attribute = v:GetAttribute("RefSize");
            local Attribute2 = v:GetAttribute("Offset");

            if not (v283 and (v283:IsA("BasePart") and (typeof(Attribute) == "Vector3" and (typeof(Attribute2) == "Vector3" and (Attribute.X > 0 and (Attribute.Y > 0 and Attribute.Z > 0)))))) then
                return nil;
            end;

            local v284 = v283.Size / Attribute;
            local v285 = v:GetAttribute("Skinned") == true and true or v:FindFirstChildWhichIsA("Bone", true) ~= nil;

            if not (v285 and (v.Name == "Skirt" and not (DressMesh.Enabled and DressMesh.ScaleOk(skinScale(p279), true)))) then
                if not DressMesh.ScaleOk({ math.min(v284.X, v284.Y, v284.Z), (math.max(v284.X, v284.Y, v284.Z)) }, v285) then
                    return nil;
                end;

                if v285 and not (DressMesh.Enabled and DressMesh.ScaleOk(skinScale(p279), true)) then
                    return nil;
                end;

                local Attribute3 = v:GetAttribute("Turn");
                local v286 = {
                    v,
                    v283,
                    v284,
                    Attribute2,
                    type(Attribute3) ~= "number" and 0 or math.rad(Attribute3)
                };
                table.insert(v282, v286);
            end;
        end;
    end;

    if #v282 > 0 then
        return v282;
    end;

    return nil;
end;

local function plant(p287, p288) -- Line: 821
    -- upvalues: mount (copy), CFrame_Angles (copy)
    for _, v in p288 do
        local v289 = v[1]:Clone();
        v289.Size = v[1].Size * v[3];
        v289.Anchored = false;
        v289.CanCollide = false;
        v289.CanQuery = false;
        v289.CanTouch = false;
        v289.Massless = true;
        v289.CastShadow = false;
        v289.Parent = p287;
        mount(p287, v[2], v[2].CFrame, {
            { v289, CFrame.new(v[4] * v[3]) * CFrame_Angles(0, v[5], 0) }
        }, false);
        v[6] = v289;
    end;
end;

local function tintSA(p290, p291) -- Line: 833
    p290.Color = p291;
end;

local function sheerPicture() -- Line: 849
    -- upvalues: SheerTights (copy), RunService (copy)
    return SheerTights.Template(SheerTights.AssetId, RunService:IsStudio(), workspace:GetAttribute(SheerTights.DevAttribute));
end;

local u292 = {};
local u293 = nil;

local function sheerReady(u294) -- Line: 863
    -- upvalues: u292 (copy), u293 (ref), SheerTights (copy), Detail (copy)
    if u292[u294] == nil then
        u292[u294] = "Loading";
        task.spawn(function() -- Line: 866
            -- upvalues: u294 (copy), u292 (ref), u293 (ref), SheerTights (ref), Detail (ref)
            local u295 = false;
            local u296 = false;
            local Pants = Instance.new("Pants");
            Pants.PantsTemplate = u294;
            pcall(function() -- Line: 870
                -- upvalues: Pants (copy), u295 (ref), u296 (ref)
                local v297 = { Pants };
                game:GetService("ContentProvider"):PreloadAsync(v297, function(p298, p299) -- Line: 871
                    -- upvalues: u295 (ref), u296 (ref)
                    if p299 == Enum.AssetFetchStatus.Success then
                        u295 = true;

                        return;
                    end;

                    if p299 == Enum.AssetFetchStatus.Failure or p299 == Enum.AssetFetchStatus.TimedOut then
                        u296 = true;
                    end;
                end);
            end);
            Pants:Destroy();
            local v300 = u295 and not u296 and "Ready" or "Failed";
            u292[u294] = v300;

            if v300 == "Ready" then
                if u293 and (SheerTights.LowDetail or not Detail.Low()) then
                    u293();
                end;
            else
                warn("[JBS] sheer tights: the picture did not load (" .. u294 .. "), the dresses keep solid tights");
            end;
        end);
    end;

    return u292[u294] == "Ready";
end;

local function ownPants(p301) -- Line: 896
    -- upvalues: SheerTights (copy)
    for _, child in p301:GetChildren() do
        if child:IsA("Pants") and child.Name ~= SheerTights.Name then
            return true;
        end;
    end;

    return false;
end;

local function sheerFor(p302, p303, p304, p305, p306) -- Line: 906
    -- upvalues: SheerTights (copy), RunService (copy), u292 (copy), u293 (ref), Detail (copy), ownPants (copy)
    local UpperTorso = p303:FindFirstChild("UpperTorso");
    local u307 = SheerTights.Template(SheerTights.AssetId, RunService:IsStudio(), workspace:GetAttribute(SheerTights.DevAttribute));

    if u307 ~= "" then
        if u292[u307] == nil then
            u292[u307] = "Loading";
            task.spawn(function() -- Line: 866
                -- upvalues: u307 (copy), u292 (ref), u293 (ref), SheerTights (ref), Detail (ref)
                local u308 = false;
                local u309 = false;
                local Pants = Instance.new("Pants");
                Pants.PantsTemplate = u307;
                pcall(function() -- Line: 870
                    -- upvalues: Pants (copy), u308 (ref), u309 (ref)
                    local v310 = { Pants };
                    game:GetService("ContentProvider"):PreloadAsync(v310, function(p311, p312) -- Line: 871
                        -- upvalues: u308 (ref), u309 (ref)
                        if p312 == Enum.AssetFetchStatus.Success then
                            u308 = true;

                            return;
                        end;

                        if p312 == Enum.AssetFetchStatus.Failure or p312 == Enum.AssetFetchStatus.TimedOut then
                            u309 = true;
                        end;
                    end);
                end);
                Pants:Destroy();
                local v313 = u308 and not u309 and "Ready" or "Failed";
                u292[u307] = v313;

                if v313 == "Ready" then
                    if u293 and (SheerTights.LowDetail or not Detail.Low()) then
                        u293();
                    end;
                else
                    warn("[JBS] sheer tights: the picture did not load (" .. u307 .. "), the dresses keep solid tights");
                end;
            end);
        end;

        u307 = u292[u307] ~= "Ready" and "" or u307;
    end;

    local Plan = SheerTights.Plan;
    local v314 = {
        cut = p305 and "Dress" or "Suit",
        lite = p304
    };

    if UpperTorso then
        UpperTorso = UpperTorso:IsA("BasePart");
    end;

    v314.r6 = not UpperTorso;
    v314.clubBody = p303:GetAttribute("JBS_ClubBody") == "ok";
    v314.ownPants = ownPants(p303);
    v314.mesh = p306;
    v314.low = Detail.Low();
    v314.preview = p302.Preview == true;
    v314.template = u307;

    if Plan(v314) then
        return u307;
    end;

    return nil;
end;

local function sheerTights(p315, p316, p317, p318, p319, p320) -- Line: 923
    -- upvalues: SheerTights (copy), mount (copy)
    local Head = p316:FindFirstChild("Head");

    if not (Head and Head:IsA("BasePart")) then
        return false;
    end;

    local v321 = {};

    for _, v in SheerTights.Feet do
        local v322 = p316:FindFirstChild(v);

        if not (v322 and v322:IsA("BasePart")) then
            return false;
        end;

        table.insert(v321, v322);
    end;

    local v323 = {};

    for _, v in v321 do
        local Archivable = v.Archivable;
        v.Archivable = true;
        local success, result = pcall(v.Clone, v);
        v.Archivable = Archivable;

        if not (success and result) then
            for _, v2 in v323 do
                v2:Destroy();
            end;

            return false;
        end;

        result:ClearAllChildren();
        local ShoeGrow = SheerTights.ShoeGrow;
        local ShoeName = SheerTights.ShoeName;
        local v324 = v.Size + Vector3.new(ShoeGrow[1], ShoeGrow[2], ShoeGrow[3]);
        local Material = v.Material;
        result.Name = ShoeName;
        result.Size = v324;
        result.Color = p320;
        result.Material = Material or Enum.Material.SmoothPlastic;
        result.Anchored = false;
        result.CanCollide = false;
        result.CanQuery = false;
        result.CanTouch = false;
        result.Massless = true;
        result.CastShadow = false;
        result.TopSurface = Enum.SurfaceType.Smooth;
        result.BottomSurface = Enum.SurfaceType.Smooth;
        result.Transparency = 0;
        result.Parent = p317;
        mount(p317, v, v.CFrame, {
            { result, CFrame.identity }
        }, false);
        table.insert(v323, result);
    end;

    local Color = Head.Color;

    for _, v in SheerTights.SkinParts do
        local v325 = p316:FindFirstChild(v);

        if v325 and v325:IsA("BasePart") then
            if p315.Tint[v325] == nil then
                p315.Tint[v325] = v325.Color;
            end;

            v325.Color = Color;
        end;
    end;

    if p315.Tights then
        p315.Tights:Destroy();
    end;

    local Pants = Instance.new("Pants");
    Pants.Name = SheerTights.Name;
    Pants.Color3 = p319;
    Pants.PantsTemplate = p318;
    Pants.Parent = p316;
    p315.Tights = Pants;

    return true;
end;

local function glows(u326) -- Line: 972
    if u326:GetAttribute("Emissive") == true then
        return true;
    end;

    local success, result = pcall(function() -- Line: 976
        -- upvalues: u326 (copy)
        return u326.EmissiveMaskContent.Uri;
    end);

    if success then
        if type(result) == "string" then
            success = result ~= "";
        else
            success = false;
        end;
    end;

    return success;
end;

local function genericDress(p327, p328, u329, p330, p331, p332, p333) -- Line: 990
    -- upvalues: DressMesh (copy), planPieces (copy), plant (copy), tintSA (copy), Color3_new_ret3 (copy), sheerTights (copy)
    local v334 = {};

    for _, v in DressMesh.Pieces do
        local v335 = p330:FindFirstChild(v);

        if v335 and v335:IsA("MeshPart") then
            table.insert(v334, v335);
        elseif DressMesh.Required[v] then
            return nil;
        end;
    end;

    local v336 = planPieces(p328, v334, p331);

    if not v336 then
        return nil;
    end;

    local Item = u329.Item;
    local v337 = DressMesh.Variant(Item);
    local v338;

    if v337 then
        v338 = p330:FindFirstChild("Variants");
    else
        v338 = v337;
    end;

    if v338 then
        v338 = v338:FindFirstChild(v337);
    end;

    local u339 = DressMesh.Colors(Item.Id, Item, false);
    local u340 = DressMesh.Palette[Item.Id] ~= nil;

    local function zc(p341) -- Line: 1010
        -- upvalues: u340 (copy), u329 (copy), u339 (copy)
        if not u340 and p341 == "Tights" then
            return u329.Pants;
        end;

        if not u340 and p341 == "Shoes" then
            return u329.Shoes;
        end;

        local Main = u329.Main;
        local success, result = pcall(Color3.fromHex, u339[p341] or "");

        return success and result and result or (Main or Color3.new(0.2, 0.2, 0.2));
    end;

    plant(p332, v336);
    local v342 = {};
    local v343 = {};

    for _, v in v336 do
        local v344 = v[6];
        local Name = v[1].Name;
        local v345, v346 = DressMesh.ZoneOf(Name, v344:GetAttribute("ZoneA"), v344:GetAttribute("ZoneB"));
        local v347;

        if u340 or v345 ~= "Tights" then
            if u340 or v345 ~= "Shoes" then
                local Main = u329.Main;
                local success, result = pcall(Color3.fromHex, u339[v345] or "");
                v347 = success and result and result or (Main or Color3.new(0.2, 0.2, 0.2));
            else
                v347 = u329.Shoes;
            end;
        else
            v347 = u329.Pants;
        end;

        v344.Color = v347;
        local v348;

        if v338 then
            v348 = v338:FindFirstChild(Name);
        else
            v348 = v338;
        end;

        if v348 and v348:IsA("SurfaceAppearance") then
            for _, child in v344:GetChildren() do
                if child:IsA("SurfaceAppearance") then
                    child:Destroy();
                end;
            end;

            v348:Clone().Parent = v344;
        else
            v348 = nil;
        end;

        local u349 = v344:FindFirstChildOfClass("SurfaceAppearance");

        if u349 and v346 then
            local v350;

            if v348 then
                v350 = Color3_new_ret3;
            elseif u340 or v346 ~= "Tights" then
                if u340 or v346 ~= "Shoes" then
                    local Main = u329.Main;
                    local success, result = pcall(Color3.fromHex, u339[v346] or "");
                    v350 = success and result and result or (Main or Color3.new(0.2, 0.2, 0.2));
                else
                    v350 = u329.Shoes;
                end;
            else
                v350 = u329.Pants;
            end;

            pcall(tintSA, u349, v350);
        end;

        local Attribute = v344:GetAttribute("Cloth");

        if Attribute == true or Attribute == nil and DressMesh.Cloth[Name] then
            table.insert(v342, v344);
        end;

        if v348 and u349 then
            local v351;

            if u349:GetAttribute("Emissive") == true then
                v351 = true;
            else
                local v352;
                v351, v352 = pcall(function() -- Line: 976
                    -- upvalues: u349 (copy)
                    return u349.EmissiveMaskContent.Uri;
                end);

                if v351 then
                    if type(v352) == "string" then
                        v351 = v352 ~= "";
                    else
                        v351 = false;
                    end;
                end;
            end;

            if v351 then
                table.insert(v343, {
                    SA = u349,
                    Piece = Name
                });
            end;
        end;
    end;

    local LowerTorso = p328:FindFirstChild("LowerTorso");
    local v353;

    if u340 then
        local Main = u329.Main;
        local success, result = pcall(Color3.fromHex, u339.Tights or "");
        v353 = success and result and result or (Main or Color3.new(0.2, 0.2, 0.2));
    else
        v353 = u329.Pants;
    end;

    if LowerTorso and LowerTorso:IsA("BasePart") then
        if p327.Tint[LowerTorso] == nil then
            p327.Tint[LowerTorso] = LowerTorso.Color;
        end;

        LowerTorso.Color = v353;
    end;

    local v354 = {};

    for _, v in { "Left", "Right" } do
        local v355 = p328:FindFirstChild(v .. "UpperArm");
        local Main = u329.Main;
        local success, result = pcall(Color3.fromHex, u339.Sleeves or "");
        local v356 = success and result and result or (Main or Color3.new(0.2, 0.2, 0.2));

        if v355 and v355:IsA("BasePart") then
            if p327.Tint[v355] == nil then
                p327.Tint[v355] = v355.Color;
            end;

            v355.Color = v356;
        end;

        local v357 = p328:FindFirstChild(v .. "LowerArm");
        local Main2 = u329.Main;
        local success2, result2 = pcall(Color3.fromHex, u339.Sleeves or "");
        local v358 = success2 and result2 and result2 or (Main2 or Color3.new(0.2, 0.2, 0.2));

        if v357 and v357:IsA("BasePart") then
            if p327.Tint[v357] == nil then
                p327.Tint[v357] = v357.Color;
            end;

            v357.Color = v358;
        end;

        local v359 = v;

        for _, v2 in { "UpperLeg", "LowerLeg" } do
            local v360 = p328:FindFirstChild(v359 .. v2);
            local v361;

            if u340 then
                local Main3 = u329.Main;
                local success3, result3 = pcall(Color3.fromHex, u339.Tights or "");
                v361 = success3 and result3 and result3 or (Main3 or Color3.new(0.2, 0.2, 0.2));
            else
                v361 = u329.Pants;
            end;

            if v360 and v360:IsA("BasePart") then
                if p327.Tint[v360] == nil then
                    p327.Tint[v360] = v360.Color;
                end;

                v360.Color = v361;
            end;

            if u329.Pants == u329.Main and (v360 and v360:IsA("BasePart")) then
                table.insert(v354, v360);
            end;
        end;

        local v362 = p328:FindFirstChild(v359 .. "Foot");
        local v363;

        if u340 then
            local Main3 = u329.Main;
            local success3, result3 = pcall(Color3.fromHex, u339.Shoes or "");
            v363 = success3 and result3 and result3 or (Main3 or Color3.new(0.2, 0.2, 0.2));
        else
            v363 = u329.Shoes;
        end;

        if v362 and v362:IsA("BasePart") then
            if p327.Tint[v362] == nil then
                p327.Tint[v362] = v362.Color;
            end;

            v362.Color = v363;
        end;
    end;

    if p333 then
        local v364;

        if u340 then
            local Main = u329.Main;
            local success, result = pcall(Color3.fromHex, u339.Tights or "");
            v364 = success and result and result or (Main or Color3.new(0.2, 0.2, 0.2));
        else
            v364 = u329.Pants;
        end;

        local v365;

        if u340 then
            local Main = u329.Main;
            local success, result = pcall(Color3.fromHex, u339.Shoes or "");
            v365 = success and result and result or (Main or Color3.new(0.2, 0.2, 0.2));
        else
            v365 = u329.Shoes;
        end;

        if not sheerTights(p327, p328, p332, p333, v364, v365) then
            for i, v in v354 do
                table.insert(v342, v);
            end;
        end;
    else
        for i, v in v354 do
            table.insert(v342, v);
        end;
    end;

    return v342, v343;
end;

local function genericEffects(p366, p367, p368, p369, p370) -- Line: 1074
    -- upvalues: Skins (copy), DressMesh (copy)
    if not p368.Effect or #p369 == 0 then
        return;
    end;

    local v371 = p367:FindFirstChild("Bodice") or p369[1];
    local Paint = Skins.Paint;
    local Item = p368.Item;
    local v372 = {
        Keep = true,
        Span = 0.22,
        Lamp = false,
        Preview = p366.Preview == true,
        Host = v371
    };
    local v373;

    if p368.Effect == "Rainbow" then
        v373 = false;
    else
        v373 = nil;
    end;

    v372.Light = v373;
    p366.Skin = Paint(p369, Item, v372);

    if not p366.Skin or #p370 <= 0 then
        return;
    end;

    if p368.Effect == "Stardust" then
        local Glow = DressMesh.Glow;
        local v374 = {};

        for i, v in p370 do
            local u375 = 0;
            pcall(function() -- Line: 1088
                -- upvalues: u375 (ref), v (copy)
                u375 = v.SA.EmissiveStrength;
            end);
            table.insert(v374, {
                SA = v.SA,
                Strength = u375,
                Base = Glow.Strength,
                Low = Glow.Low,
                High = Glow.High,
                Speed = Glow.Speed,
                Phase = (i - 1) % Glow.Phases * 2 * 3.141592653589793 / Glow.Phases
            });
        end;

        p366.Skin.Glow = v374;
    elseif p368.Effect == "Neon" then
        local v376 = p366.Skin.Lines or {};

        for _, v in p370 do
            table.insert(v376, {
                SAs = { v.SA },
                At = DressMesh.LineAt[v.Piece] or 0.5
            });
        end;

        p366.Skin.Lines = v376;
    end;

    Skins.Refresh(p366.Skin);
end;

local function skirtBox(p377, p378, p379, p380, p381, p382) -- Line: 1105
    -- upvalues: u1 (copy)
    local Vector3_new_ret = Vector3.new(p380.Size[1], p380.Size[2], p380.Size[3]);
    local Part = Instance.new("Part");
    Part.Name = p379;
    Part.Size = Vector3_new_ret;
    Part.Color = p381;
    Part.Material = p382 or Enum.Material.SmoothPlastic;
    Part.Anchored = false;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Massless = true;
    Part.CastShadow = false;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    Part.Transparency = 0;
    Part.Parent = p377;
    local CFrame_new_ret = CFrame.new(p380.At[1], p380.At[2], p380.At[3]);
    u1.Steps.mount(p377, p378, p378.CFrame, {
        { Part, CFrame_new_ret }
    }, false);

    return Part, CFrame_new_ret;
end;

u1.Steps = {
    plan = planPieces,
    plant = plant,
    mount = mount
};

function u1.BellyTint(p383, p384) -- Line: 1131
    if type(p383) ~= "table" or (type(p384) ~= "table" or (p384.skirt or p384.r6)) then
        return nil;
    end;

    if p384.mesh then
        if p384.covered then
            return p383.Pants;
        end;

        return nil;
    end;

    if p383.Cut == "Vest" then
        return p383.Pants;
    end;

    return nil;
end;

function u1.BareArms(p385, p386) -- Line: 1143
    local v387;

    if p385 == true then
        v387 = p386 == true;
    else
        v387 = false;
    end;

    return v387;
end;

local function meshSuit(p388, p389, p390, p391, p392, p393, p394) -- Line: 1156
    -- upvalues: genericDressOf (copy), DressMesh (copy), skinScale (copy), DressCut (copy), u1 (copy), Skins (copy), tintSA (copy), skirtBox (copy), sheerTights (copy)
    local v395;

    if p393 then
        v395 = p391:FindFirstChild("Dress");
    else
        v395 = p393;
    end;

    local v396 = {};
    local v397 = false;

    if v395 then
        for _, child in v395:GetChildren() do
            if child:IsA("MeshPart") then
                table.insert(v396, child);
                v397 = v397 or (child:GetAttribute("Skinned") == true and true or child:FindFirstChildWhichIsA("Bone", true) ~= nil);
            end;
        end;
    end;

    local v398 = p393 and genericDressOf() or nil;
    local Plan = DressMesh.Plan;
    local v399 = {
        kitMesh = true,
        cut = p393 and "Dress" or "Suit",
        lite = p392,
        kitDress = #v396 > 0,
        kitSkinned = v397,
        generic = v398 ~= nil
    };
    local v400;

    if p393 then
        v400 = skinScale(p389);
    else
        v400 = nil;
    end;

    v399.kSkirt = v400;
    local v401 = Plan(v399);
    local v402 = {};
    local v403 = {};

    for _, child in p391:GetChildren() do
        if child:IsA("MeshPart") then
            table.insert(v402, child.Name);
        end;
    end;

    local MeshPlan = DressCut.MeshPlan;
    local v404;

    if v395 then
        v404 = v395:GetAttribute("Replaces");
    else
        v404 = v395;
    end;

    local v405 = MeshPlan(v402, v401 == "KitDress", v404, p393 and "Dress" or "Suit", v401 == "KitJacketGenericSkirt");

    for _, child in p391:GetChildren() do
        if child:IsA("MeshPart") and v405.Keep[child.Name] then
            table.insert(v403, child);
        end;
    end;

    if v405.Dress then
        for _, v in v396 do
            table.insert(v403, v);
        end;
    end;

    if v405.GenericSkirt and v398 then
        for _, v in DressMesh.SkirtPieces do
            local v406 = v398:FindFirstChild(v);

            if not (v406 and v406:IsA("MeshPart")) then
                return nil;
            end;

            table.insert(v403, v406);
        end;
    end;

    local v407 = u1.Steps.plan(p389, v403, p392);

    if not v407 then
        return nil;
    end;

    local Model = Instance.new("Model");
    Model.Name = "JBS_Outfit";
    u1.Steps.plant(Model, v407);

    if type(p390.Item) == "table" and (p390.Item.Aura and not (p392 or p388.Preview)) then
        for _, v in v407 do
            if v[2].Name == "UpperTorso" and v[6] then
                Skins.Aura(v[6], "Outfit", {
                    Color = p390.Item.Color
                });
                break;
            end;
        end;
    end;

    if v405.GenericSkirt and v398 then
        for _, v in v407 do
            local v408;

            if v[1].Parent == v398 then
                v408 = DressMesh.KitZones[v[1].Name];
            else
                v408 = false;
            end;

            if v408 then
                v[6].Color = p390[v408[1]];
                local v409 = v[6]:FindFirstChildOfClass("SurfaceAppearance");

                if v409 and v408[2] then
                    pcall(tintSA, v409, p390[v408[2]]);
                end;
            end;
        end;
    end;

    local LowerTorso = p389:FindFirstChild("LowerTorso");

    if v405.PartSkirt then
        local UpperTorso = p389:FindFirstChild("UpperTorso");
        local v410 = not (UpperTorso and UpperTorso:IsA("BasePart")) and 2 or UpperTorso.Size.X;
        local math_clamp_ret = math.clamp(v410 / 2, 0.5, 1.6);
        local v411 = math_clamp_ret * 0.035;

        if LowerTorso and LowerTorso:IsA("BasePart") then
            local Size = LowerTorso.Size;
            skirtBox(Model, LowerTorso, DressCut.Names.Waist, DressCut.Waist({ Size.X, Size.Y, Size.Z }, math_clamp_ret, v411), p390.Main, p390.Mat);
        end;

        for _, v in { "Left", "Right" } do
            local v412 = p389:FindFirstChild(v .. "UpperLeg");

            if v412 and v412:IsA("BasePart") then
                local Size = v412.Size;
                local v413, v414 = DressCut.Panel({ Size.X, Size.Y, Size.Z }, v, math_clamp_ret, v411, false);
                skirtBox(Model, v412, DressCut.Names.Panel, v413, p390.Main, p390.Mat);

                if not p392 then
                    skirtBox(Model, v412, DressCut.Names.Trim, v414, p390.Cuff, Enum.Material.SmoothPlastic);
                end;
            end;
        end;
    end;

    local Pants = p390.Pants;

    if LowerTorso and LowerTorso:IsA("BasePart") then
        if p388.Tint[LowerTorso] == nil then
            p388.Tint[LowerTorso] = LowerTorso.Color;
        end;

        LowerTorso.Color = Pants;
    end;

    local UpperTorso = p389:FindFirstChild("UpperTorso");
    local v415 = false;

    for _, v in v407 do
        v415 = v415 or v[2] == UpperTorso;
    end;

    local BellyTint = u1.BellyTint;
    local v416 = {
        mesh = true,
        skirt = p393
    };
    local v417;

    if UpperTorso then
        v417 = UpperTorso:IsA("BasePart");
    else
        v417 = UpperTorso;
    end;

    v416.r6 = not v417;
    v416.covered = v415;
    local v418 = BellyTint(p390, v416);

    if v418 and (UpperTorso and UpperTorso:IsA("BasePart")) then
        if p388.Tint[UpperTorso] == nil then
            p388.Tint[UpperTorso] = UpperTorso.Color;
        end;

        UpperTorso.Color = v418;
    end;

    local BareArms = u1.BareArms;
    local v419 = v405.Dress == true;

    if v395 then
        v395 = v395:GetAttribute("BareArms");
    end;

    local v420 = BareArms(v419, v395) or p390.BareHands == true;

    for _, v in { "Left", "Right" } do
        if not v420 then
            local v421 = p389:FindFirstChild(v .. "UpperArm");
            local Main = p390.Main;

            if v421 and v421:IsA("BasePart") then
                if p388.Tint[v421] == nil then
                    p388.Tint[v421] = v421.Color;
                end;

                v421.Color = Main;
            end;

            local v422 = p389:FindFirstChild(v .. "LowerArm");
            local Main2 = p390.Main;

            if v422 and v422:IsA("BasePart") then
                if p388.Tint[v422] == nil then
                    p388.Tint[v422] = v422.Color;
                end;

                v422.Color = Main2;
            end;
        end;

        local v423 = p389:FindFirstChild(v .. "UpperLeg");
        local Pants2 = p390.Pants;

        if v423 and v423:IsA("BasePart") then
            if p388.Tint[v423] == nil then
                p388.Tint[v423] = v423.Color;
            end;

            v423.Color = Pants2;
        end;

        local v424 = p389:FindFirstChild(v .. "LowerLeg");
        local Pants3 = p390.Pants;

        if v424 and v424:IsA("BasePart") then
            if p388.Tint[v424] == nil then
                p388.Tint[v424] = v424.Color;
            end;

            v424.Color = Pants3;
        end;

        local v425 = p389:FindFirstChild(v .. "Foot");
        local Shoes = p390.Shoes;

        if v425 and v425:IsA("BasePart") then
            if p388.Tint[v425] == nil then
                p388.Tint[v425] = v425.Color;
            end;

            v425.Color = Shoes;
        end;
    end;

    if p394 and (p393 and not v405.PartSkirt) then
        sheerTights(p388, p389, Model, p394, p390.Pants, p390.Shoes);
    end;

    return Model;
end;

local function dress(p426, p427, p428, p429, p430) -- Line: 1280
    -- upvalues: ReplicatedStorage (copy), Progression (copy), lookOf (copy), DressCut (copy), sheerFor (copy), meshSuit (copy), clearOutfit (copy), genericDressOf (copy), DressMesh (copy), skinScale (copy), genericDress (copy), genericEffects (copy), torsoPieces (copy), u1 (copy), skirtBox (copy), Color3_new_ret2 (copy), CFrame_Angles (copy), Color3_new_ret (copy), pinstripes (copy), neon (copy), SkinThemes (copy), u222 (copy), stars (copy), crescent (copy), u185 (copy), math_rad (copy), Skins (copy)
    if p428.Of then
        local Id = p428.Id;
        local JBSAssets = ReplicatedStorage:FindFirstChild("JBSAssets");

        if JBSAssets then
            JBSAssets = JBSAssets:FindFirstChild("Looks");
        end;

        if JBSAssets then
            JBSAssets = JBSAssets:FindFirstChild(Id);
        end;

        if not (JBSAssets and JBSAssets:FindFirstChildWhichIsA("MeshPart")) then
            JBSAssets = nil;
        end;

        if not JBSAssets then
            local Of = p428.Of;
            local JBSAssets2 = ReplicatedStorage:FindFirstChild("JBSAssets");

            if JBSAssets2 then
                JBSAssets2 = JBSAssets2:FindFirstChild("Looks");
            end;

            if JBSAssets2 then
                JBSAssets2 = JBSAssets2:FindFirstChild(Of);
            end;

            if not (JBSAssets2 and JBSAssets2:FindFirstChildWhichIsA("MeshPart")) then
                JBSAssets2 = nil;
            end;

            if JBSAssets2 then
                p428 = Progression.CosmeticById[p428.Of] or p428;
            end;
        end;
    end;

    local v431 = lookOf(p428);

    if not v431 then
        return nil;
    end;

    local v432 = v431.Cut == "Vest";
    local v433 = not p429 and DressCut.Of(p430) == "Dress";
    local UpperTorso = p427:FindFirstChild("UpperTorso");
    local v434;

    if UpperTorso then
        v434 = UpperTorso:IsA("BasePart");
    else
        v434 = UpperTorso;
    end;

    local v435 = not v434;

    if v435 then
        UpperTorso = p427:FindFirstChild("Torso");
    end;

    if not (UpperTorso and UpperTorso:IsA("BasePart")) then
        return nil;
    end;

    local v436 = not v435;

    if v436 then
        if v431.Mesh then
            local Id = v431.Item.Id;
            v436 = ReplicatedStorage:FindFirstChild("JBSAssets");

            if v436 then
                v436 = v436:FindFirstChild("Looks");
            end;

            if v436 then
                v436 = v436:FindFirstChild(Id);
            end;

            if not (v436 and v436:FindFirstChildWhichIsA("MeshPart")) then
                v436 = nil;
            end;
        else
            v436 = nil;
        end;
    end;

    local v437;

    if v433 and not v435 then
        v437 = sheerFor(p426, p427, p429, v433, true);
    else
        v437 = nil;
    end;

    if v436 then
        local success, result = pcall(meshSuit, p426, p427, v431, v436, p429, v433, v437);

        if success and result then
            return result;
        end;

        clearOutfit(p426);
    end;

    if v433 and not (v435 or v436) then
        local v438 = genericDressOf(v431.Item);

        if v438 and DressMesh.Plan({
            cut = "Dress",
            generic = true,
            kSkirt = skinScale(p427)
        }) == "Generic" then
            local Model = Instance.new("Model");
            Model.Name = "JBS_Outfit";
            local v439, v440, v441 = pcall(genericDress, p426, p427, v431, v438, p429, Model, v437);

            if v439 and v440 then
                local success, result = pcall(genericEffects, p426, Model, v431, v440, v441);

                if not success then
                    warn("[JBS] dress effect:", result);
                end;

                return Model;
            end;

            if not v439 then
                warn("[JBS] generic dress:", v440);
            end;

            Model:Destroy();
            clearOutfit(p426);
        end;
    end;

    local Model = Instance.new("Model");
    Model.Name = "JBS_Outfit";
    local v442, v443, v444 = torsoPieces(Model, UpperTorso, v431, v435, p429);
    u1.Steps.mount(Model, UpperTorso, UpperTorso.CFrame, v442, false);
    local u445 = {};
    local u446 = {};

    local function take(p447, p448, p449, p450) -- Line: 1334
        -- upvalues: u445 (copy), u446 (copy)
        table.insert(u445, p450 or p447);
        table.insert(u446, { p447, p448, p449 });
    end;

    local v451 = v442[1][1];
    local v452 = v442[1][2];
    local Size = v451.Size;
    table.insert(u445, v451 or UpperTorso);
    table.insert(u446, { UpperTorso, v452, Size });
    local v453;

    if v432 then
        v453 = v431.Shirt;
    else
        v453 = v431.Main;
    end;

    if v435 then
        if v432 then
            local Pants = v431.Pants;

            if UpperTorso and UpperTorso:IsA("BasePart") then
                if p426.Tint[UpperTorso] == nil then
                    p426.Tint[UpperTorso] = UpperTorso.Color;
                end;

                UpperTorso.Color = Pants;
            end;
        end;

        for _, v in { "Left", "Right" } do
            local v454 = p427:FindFirstChild(v .. " Arm");

            if v454 and v454:IsA("BasePart") then
                local Size2 = v454.Size;
                local v455 = 0.75 * Size2.Y;
                local v456 = {};
                local v457 = {};
                local Vector3_new_ret = Vector3.new(Size2.X + 2 * v444, v455, Size2.Z + 2 * v444);
                local v458;

                if v432 then
                    v458 = Enum.Material.SmoothPlastic;
                else
                    v458 = v431.Mat;
                end;

                local Part = Instance.new("Part");
                Part.Name = "Sleeve";
                Part.Size = Vector3_new_ret;
                Part.Color = v453;
                Part.Material = v458 or Enum.Material.SmoothPlastic;
                Part.Anchored = false;
                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.Massless = true;
                Part.CastShadow = false;
                Part.TopSurface = Enum.SurfaceType.Smooth;
                Part.BottomSurface = Enum.SurfaceType.Smooth;
                Part.Transparency = 0;
                Part.Parent = Model;
                v457[1], v457[2] = Part, CFrame.new(0, Size2.Y / 2 + v444 - v455 / 2, 0);
                v456[1] = v457;

                if not v432 then
                    local v459 = v456[1][2];
                    local Size3 = v456[1][1].Size;
                    table.insert(u445, v456[1][1] or v454);
                    table.insert(u446, { v454, v459, Size3 });
                end;

                if not p429 then
                    local v460;

                    if v432 then
                        v460 = v431.Main;
                    else
                        v460 = v431.Cuff;
                    end;

                    local v461;

                    if v432 then
                        v461 = Size2.Y / 2 - 0.45 * Size2.Y;
                    else
                        v461 = Size2.Y / 2 + v444 - v455;
                    end;

                    local v462 = {};
                    local Vector3_new_ret2 = Vector3.new(Size2.X + 2 * v444 + 0.03 * v443, 0.09 * v443, Size2.Z + 2 * v444 + 0.03 * v443);
                    local SmoothPlastic = Enum.Material.SmoothPlastic;
                    local Part2 = Instance.new("Part");
                    Part2.Name = v432 and "ArmGarter" or "Cuff";
                    Part2.Size = Vector3_new_ret2;
                    Part2.Color = v460;
                    Part2.Material = SmoothPlastic or Enum.Material.SmoothPlastic;
                    Part2.Anchored = false;
                    Part2.CanCollide = false;
                    Part2.CanQuery = false;
                    Part2.CanTouch = false;
                    Part2.Massless = true;
                    Part2.CastShadow = false;
                    Part2.TopSurface = Enum.SurfaceType.Smooth;
                    Part2.BottomSurface = Enum.SurfaceType.Smooth;
                    Part2.Transparency = 0;
                    Part2.Parent = Model;
                    v462[1], v462[2] = Part2, CFrame.new(0, v461, 0);
                    table.insert(v456, v462);
                end;

                u1.Steps.mount(Model, v454, v454.CFrame, v456, false);
            end;

            local v463 = p427:FindFirstChild(v .. " Leg");

            if v463 and v463:IsA("BasePart") then
                local Pants = v431.Pants;

                if v463 and v463:IsA("BasePart") then
                    if p426.Tint[v463] == nil then
                        p426.Tint[v463] = v463.Color;
                    end;

                    v463.Color = Pants;
                end;

                if v431.Pants == v431.Main and v433 then
                    table.insert(u445, v463);
                elseif v431.Pants == v431.Main then
                    local CFrame_identity = CFrame.identity;
                    local Size2 = v463.Size;
                    table.insert(u445, v463);
                    table.insert(u446, { v463, CFrame_identity, Size2 });
                end;

                local Size2 = v463.Size;
                local mount2 = u1.Steps.mount;
                local CFrame2 = v463.CFrame;
                local v464 = {};
                local v465 = {};
                local Vector3_new_ret = Vector3.new(Size2.X + 0.04 * v443, 0.3 * v443, Size2.Z + 0.12 * v443);
                local Shoes = v431.Shoes;
                local SmoothPlastic = Enum.Material.SmoothPlastic;
                local Part = Instance.new("Part");
                Part.Name = "Shoe";
                Part.Size = Vector3_new_ret;
                Part.Color = Shoes;
                Part.Material = SmoothPlastic or Enum.Material.SmoothPlastic;
                Part.Anchored = false;
                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.Massless = true;
                Part.CastShadow = false;
                Part.TopSurface = Enum.SurfaceType.Smooth;
                Part.BottomSurface = Enum.SurfaceType.Smooth;
                Part.Transparency = 0;
                Part.Parent = Model;
                v465[1], v465[2] = Part, CFrame.new(0, -Size2.Y / 2 + 0.14 * v443, -0.05 * v443);
                v464[1] = v465;
                mount2(Model, v463, CFrame2, v464, false);

                if v433 then
                    local v466, v467 = DressCut.Panel({ Size2.X, Size2.Y, Size2.Z }, v, v443, v444, true);
                    local v468, v469 = skirtBox(Model, v463, DressCut.Names.Panel, v466, v431.Main, v431.Mat);
                    local Size3 = v468.Size;
                    table.insert(u445, v468 or v463);
                    table.insert(u446, { v463, v469, Size3 });
                    skirtBox(Model, v463, DressCut.Names.Trim, v467, v431.Cuff, Enum.Material.SmoothPlastic);
                end;
            end;
        end;
    else
        local LowerTorso = p427:FindFirstChild("LowerTorso");

        if LowerTorso and (LowerTorso:IsA("BasePart") and v433) then
            local Size2 = LowerTorso.Size;
            local v470, v471 = skirtBox(Model, LowerTorso, DressCut.Names.Waist, DressCut.Waist({ Size2.X, Size2.Y, Size2.Z }, v443, v444), v431.Main, v431.Mat);
            local Size3 = v470.Size;
            table.insert(u445, v470 or LowerTorso);
            table.insert(u446, { LowerTorso, v471, Size3 });
        elseif LowerTorso and (LowerTorso:IsA("BasePart") and not v432) then
            local Size2 = LowerTorso.Size;
            local Vector3_new_ret = Vector3.new(Size2.X + 2 * v444, Size2.Y + 0.06 * v443, Size2.Z + 2 * v444);
            local Main = v431.Main;
            local Mat = v431.Mat;
            local Part = Instance.new("Part");
            Part.Name = "JacketHem";
            Part.Size = Vector3_new_ret;
            Part.Color = Main;
            Part.Material = Mat or Enum.Material.SmoothPlastic;
            Part.Anchored = false;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.Massless = true;
            Part.CastShadow = false;
            Part.TopSurface = Enum.SurfaceType.Smooth;
            Part.BottomSurface = Enum.SurfaceType.Smooth;
            Part.Transparency = 0;
            Part.Parent = Model;
            u1.Steps.mount(Model, LowerTorso, LowerTorso.CFrame, {
                { Part, CFrame.new(0, -0.03 * v443, 0) }
            }, false);
            local CFrame_new_ret = CFrame.new(0, -0.03 * v443, 0);
            local Size3 = Part.Size;
            table.insert(u445, Part or LowerTorso);
            table.insert(u446, { LowerTorso, CFrame_new_ret, Size3 });
        end;

        for _, v in { "Left", "Right" } do
            local v472 = p427:FindFirstChild(v .. "UpperArm");
            local v473 = p427:FindFirstChild(v .. "LowerArm");

            if v472 and v472:IsA("BasePart") then
                if p426.Tint[v472] == nil then
                    p426.Tint[v472] = v472.Color;
                end;

                v472.Color = v453;
            end;

            if v473 and v473:IsA("BasePart") then
                if p426.Tint[v473] == nil then
                    p426.Tint[v473] = v473.Color;
                end;

                v473.Color = v453;
            end;

            local v474 = v;

            for _, v2 in { "UpperArm", "LowerArm", "UpperLeg", "LowerLeg" } do
                local v475 = p427:FindFirstChild(v474 .. v2);

                if v475 and v475:IsA("BasePart") and (string.find(v2, "Arm") and not v432 or string.find(v2, "Leg") and v431.Pants == v431.Main) then
                    if v433 and v2 == "UpperLeg" then
                        table.insert(u445, v475);
                    else
                        local CFrame_identity = CFrame.identity;
                        local Size2 = v475.Size;
                        table.insert(u445, v475);
                        table.insert(u446, { v475, CFrame_identity, Size2 });
                    end;
                end;
            end;

            local v476 = p427:FindFirstChild(v474 .. "UpperLeg");

            if v433 and (v476 and v476:IsA("BasePart")) then
                local Size2 = v476.Size;
                local v477, v478 = DressCut.Panel({ Size2.X, Size2.Y, Size2.Z }, v474, v443, v444, false);
                local v479, v480 = skirtBox(Model, v476, DressCut.Names.Panel, v477, v431.Main, v431.Mat);
                local Size3 = v479.Size;
                table.insert(u445, v479 or v476);
                table.insert(u446, { v476, v480, Size3 });
                skirtBox(Model, v476, DressCut.Names.Trim, v478, v431.Cuff, Enum.Material.SmoothPlastic);
            end;

            if p429 or (v432 or not (v473 and v473:IsA("BasePart"))) then
                if not p429 and (v432 and (v472 and v472:IsA("BasePart"))) then
                    local Size2 = v472.Size;
                    local mount2 = u1.Steps.mount;
                    local CFrame2 = v472.CFrame;
                    local v481 = {};
                    local v482 = {};
                    local Vector3_new_ret = Vector3.new(Size2.X + 0.05 * v443, 0.07 * v443, Size2.Z + 0.05 * v443);
                    local Main = v431.Main;
                    local Mat = v431.Mat;
                    local Part = Instance.new("Part");
                    Part.Name = "ArmGarter";
                    Part.Size = Vector3_new_ret;
                    Part.Color = Main;
                    Part.Material = Mat or Enum.Material.SmoothPlastic;
                    Part.Anchored = false;
                    Part.CanCollide = false;
                    Part.CanQuery = false;
                    Part.CanTouch = false;
                    Part.Massless = true;
                    Part.CastShadow = false;
                    Part.TopSurface = Enum.SurfaceType.Smooth;
                    Part.BottomSurface = Enum.SurfaceType.Smooth;
                    Part.Transparency = 0;
                    Part.Parent = Model;
                    v482[1], v482[2] = Part, CFrame.new(0, -0.1 * Size2.Y, 0);
                    v481[1] = v482;
                    mount2(Model, v472, CFrame2, v481, false);
                end;
            else
                local Size2 = v473.Size;
                local mount2 = u1.Steps.mount;
                local CFrame2 = v473.CFrame;
                local v483 = {};
                local v484 = {};
                local Vector3_new_ret = Vector3.new(Size2.X + 0.05 * v443, 0.09 * v443, Size2.Z + 0.05 * v443);
                local Cuff = v431.Cuff;
                local SmoothPlastic = Enum.Material.SmoothPlastic;
                local Part = Instance.new("Part");
                Part.Name = "Cuff";
                Part.Size = Vector3_new_ret;
                Part.Color = Cuff;
                Part.Material = SmoothPlastic or Enum.Material.SmoothPlastic;
                Part.Anchored = false;
                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.Massless = true;
                Part.CastShadow = false;
                Part.TopSurface = Enum.SurfaceType.Smooth;
                Part.BottomSurface = Enum.SurfaceType.Smooth;
                Part.Transparency = 0;
                Part.Parent = Model;
                v484[1], v484[2] = Part, CFrame.new(0, -Size2.Y / 2 + 0.045 * v443, 0);
                v483[1] = v484;
                mount2(Model, v473, CFrame2, v483, false);
            end;

            local v485 = p427:FindFirstChild(v474 .. "UpperLeg");
            local Pants = v431.Pants;

            if v485 and v485:IsA("BasePart") then
                if p426.Tint[v485] == nil then
                    p426.Tint[v485] = v485.Color;
                end;

                v485.Color = Pants;
            end;

            local v486 = p427:FindFirstChild(v474 .. "LowerLeg");
            local Pants2 = v431.Pants;

            if v486 and v486:IsA("BasePart") then
                if p426.Tint[v486] == nil then
                    p426.Tint[v486] = v486.Color;
                end;

                v486.Color = Pants2;
            end;

            local v487 = p427:FindFirstChild(v474 .. "Foot");
            local Shoes = v431.Shoes;

            if v487 and v487:IsA("BasePart") then
                if p426.Tint[v487] == nil then
                    p426.Tint[v487] = v487.Color;
                end;

                v487.Color = Shoes;
            end;
        end;

        local Pants = v431.Pants;

        if LowerTorso and LowerTorso:IsA("BasePart") then
            if p426.Tint[LowerTorso] == nil then
                p426.Tint[LowerTorso] = LowerTorso.Color;
            end;

            LowerTorso.Color = Pants;
        end;

        local v488 = u1.BellyTint(v431, {
            r6 = false,
            mesh = false,
            covered = true,
            skirt = v433
        });

        if v488 and (UpperTorso and UpperTorso:IsA("BasePart")) then
            if p426.Tint[UpperTorso] == nil then
                p426.Tint[UpperTorso] = UpperTorso.Color;
            end;

            UpperTorso.Color = v488;
        end;
    end;

    if not p429 and (v431.Shoulder or v431.Belt) then
        local Size2 = UpperTorso.Size;
        local v489 = {};
        local Shoulder = v431.Shoulder;

        if type(Shoulder) == "table" then
            local success, result = pcall(Color3.fromHex, Shoulder.Color or "");
            local v490 = success and result and result or (Color3_new_ret2 or Color3.new(0.2, 0.2, 0.2));
            local v491;

            if Shoulder.Material == "Glass" then
                v491 = Enum.Material.Glass;
            else
                v491 = Enum.Material.Fabric;
            end;

            local v492 = Shoulder.Big and 1.5 or 1;
            local v493 = Size2.Y / 2 + v444;

            for _, v in { -1, 1 } do
                if Shoulder.Side == 0 or Shoulder.Side == v then
                    local Vector3_new_ret = Vector3.new(0.42 * Size2.X, 0.17 * v443 * v492, Size2.Z + 2 * v444 + 0.1 * v443);
                    local Part = Instance.new("Part");
                    Part.Name = "ShoulderPiece";
                    Part.Size = Vector3_new_ret;
                    Part.Color = v490;
                    Part.Material = v491 or Enum.Material.SmoothPlastic;
                    Part.Anchored = false;
                    Part.CanCollide = false;
                    Part.CanQuery = false;
                    Part.CanTouch = false;
                    Part.Massless = true;
                    Part.CastShadow = false;
                    Part.TopSurface = Enum.SurfaceType.Smooth;
                    Part.BottomSurface = Enum.SurfaceType.Smooth;
                    Part.Transparency = 0;
                    Part.Parent = Model;

                    if Shoulder.Material == "Glass" then
                        Part.Transparency = 0.15;
                        Part.Reflectance = 0.2;
                    end;

                    local v494 = { Part, CFrame.new(v * 0.31 * Size2.X, v493 + 0.03 * v443 * v492, 0) * CFrame_Angles(0, 0, -v * 0.16) };
                    table.insert(v489, v494);

                    if Shoulder.Big then
                        local v495 = {};
                        local Vector3_new_ret2 = Vector3.new(0.34 * Size2.X, 0.34 * v443, Size2.Z + 2 * v444 + 0.14 * v443);
                        local Part2 = Instance.new("Part");
                        Part2.Name = "ShoulderDrape";
                        Part2.Size = Vector3_new_ret2;
                        Part2.Color = v490;
                        Part2.Material = v491 or Enum.Material.SmoothPlastic;
                        Part2.Anchored = false;
                        Part2.CanCollide = false;
                        Part2.CanQuery = false;
                        Part2.CanTouch = false;
                        Part2.Massless = true;
                        Part2.CastShadow = false;
                        Part2.TopSurface = Enum.SurfaceType.Smooth;
                        Part2.BottomSurface = Enum.SurfaceType.Smooth;
                        Part2.Transparency = 0;
                        Part2.Parent = Model;
                        v495[1], v495[2] = Part2, CFrame.new(v * 0.33 * Size2.X, v493 - 0.17 * v443, 0);
                        table.insert(v489, v495);
                    end;
                end;
            end;

            if Shoulder.Side == 0 then
                local v496 = {};
                local Vector3_new_ret = Vector3.new(0.5 * Size2.X, 0.2 * v443, 0.14 * v443);
                local Part = Instance.new("Part");
                Part.Name = "CollarBack";
                Part.Size = Vector3_new_ret;
                Part.Color = v490;
                Part.Material = v491 or Enum.Material.SmoothPlastic;
                Part.Anchored = false;
                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.Massless = true;
                Part.CastShadow = false;
                Part.TopSurface = Enum.SurfaceType.Smooth;
                Part.BottomSurface = Enum.SurfaceType.Smooth;
                Part.Transparency = 0;
                Part.Parent = Model;
                v496[1], v496[2] = Part, CFrame.new(0, v493 + 0.02 * v443, Size2.Z / 2 + v444);
                table.insert(v489, v496);
            end;
        end;

        local Belt = v431.Belt;

        if type(Belt) == "table" and not v435 then
            local v497 = -Size2.Y / 2 + 0.1 * v443;
            local v498 = {};
            local Vector3_new_ret = Vector3.new(Size2.X + 2 * v444 + 0.05 * v443, 0.17 * v443, Size2.Z + 2 * v444 + 0.05 * v443);
            local success, result = pcall(Color3.fromHex, Belt.Color or "");
            local v499 = success and result and result or (Color3_new_ret or Color3.new(0.2, 0.2, 0.2));
            local SmoothPlastic = Enum.Material.SmoothPlastic;
            local Part = Instance.new("Part");
            Part.Name = "Belt";
            Part.Size = Vector3_new_ret;
            Part.Color = v499;
            Part.Material = SmoothPlastic or Enum.Material.SmoothPlastic;
            Part.Anchored = false;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.Massless = true;
            Part.CastShadow = false;
            Part.TopSurface = Enum.SurfaceType.Smooth;
            Part.BottomSurface = Enum.SurfaceType.Smooth;
            Part.Transparency = 0;
            Part.Parent = Model;
            v498[1], v498[2] = Part, CFrame.new(0, v497, 0);
            table.insert(v489, v498);
            local v500 = {};
            local Vector3_new_ret2 = Vector3.new(0.3 * v443, 0.24 * v443, 0.05 * v443);
            local success2, result2 = pcall(Color3.fromHex, Belt.Buckle or "");
            local v501 = success2 and result2 and result2 or (Color3_new_ret2 or Color3.new(0.2, 0.2, 0.2));
            local Metal = Enum.Material.Metal;
            local Part2 = Instance.new("Part");
            Part2.Name = "Buckle";
            Part2.Size = Vector3_new_ret2;
            Part2.Color = v501;
            Part2.Material = Metal or Enum.Material.SmoothPlastic;
            Part2.Anchored = false;
            Part2.CanCollide = false;
            Part2.CanQuery = false;
            Part2.CanTouch = false;
            Part2.Massless = true;
            Part2.CastShadow = false;
            Part2.TopSurface = Enum.SurfaceType.Smooth;
            Part2.BottomSurface = Enum.SurfaceType.Smooth;
            Part2.Transparency = 0;
            Part2.Parent = Model;
            v500[1], v500[2] = Part2, CFrame.new(0, v497, -(Size2.Z / 2 + v444 + 0.04 * v443));
            table.insert(v489, v500);
        end;

        u1.Steps.mount(Model, UpperTorso, UpperTorso.CFrame, v489, false);
    end;

    if v431.Stripes and not p429 then
        local v502 = math.min(UpperTorso.Size.Y, 1.6 * v443) * 0.6 + 0.12 * v443;

        for i, v in u446 do
            if i == 1 then
                pinstripes(Model, v[1], v[2], v[3], v431, v443, {
                    { -0.36 },
                    { -0.2, v502 },
                    { 0.2, v502 },
                    { 0.36 }
                }, { -0.36, -0.18, 0, 0.18, 0.36 }, { -0.2, 0.2 });
            elseif v[3].X > 1.3 * v443 then
                pinstripes(Model, v[1], v[2], v[3], v431, v443, { { -0.36 }, { -0.2 }, { 0.2 }, { 0.36 } }, { -0.36, -0.18, 0, 0.18, 0.36 }, { -0.2, 0.2 });
            else
                pinstripes(Model, v[1], v[2], v[3], v431, v443, { { -0.22 }, { 0.22 } }, { -0.22, 0.22 }, { 0 });
            end;
        end;
    end;

    if v431.Effect and not p429 then
        local v503 = nil;
        local v504 = nil;

        if v431.Effect == "Neon" then
            v504 = {};
            neon(Model, u446, v443, v504, SkinThemes.Of(v431.Item));
        elseif v431.Effect == "Stardust" then
            local Random_new_ret = Random.new(77);
            v503 = {};

            for i, v in u446 do
                local v505;

                if i == 1 then
                    v505 = u222.Jacket;
                elseif v[3].X > 1.3 * v443 then
                    v505 = u222.Hem;
                elseif i % 2 == 0 then
                    v505 = u222.Even;
                else
                    v505 = u222.Odd;
                end;

                stars(Model, v[1], v[2], v[3], v443, v505, v503, Random_new_ret);
            end;

            local v506 = u446[1];
            local v507 = v506[3];
            local Z = v507.Z;
            local X = v507.X;
            crescent(Model, v506[1], v506[2] * CFrame_Angles(0, math_rad(u185.B[1]), 0) * CFrame.new(0 * X, 0.06 * v507.Y, -(Z / 2 + 0.012)), 0.36 * v443, 11, -18);
            local v508 = v506[3];
            local Z2 = v508.Z;
            local X2 = v508.X;
            crescent(Model, v506[1], v506[2] * CFrame_Angles(0, math_rad(u185.F[1]), 0) * CFrame.new(-0.31 * X2, 0.14 * v508.Y, -(Z2 / 2 + 0.012)), 0.1 * v443, 5, -18);

            for _, child in Model:GetChildren() do
                if child.Name == "BowWing" or (child.Name == "BowKnot" or child.Name == "Button") then
                    child.Material = Enum.Material.Foil;
                end;
            end;
        end;

        local Paint = Skins.Paint;
        local Item = v431.Item;
        local v509 = {
            Keep = true,
            Span = 0.22,
            Lamp = false,
            Preview = p426.Preview == true,
            Host = v451
        };
        local v510;

        if v431.Effect == "Rainbow" then
            v510 = false;
        else
            v510 = nil;
        end;

        v509.Light = v510;
        p426.Skin = Paint(u445, Item, v509);

        if v503 and p426.Skin then
            p426.Skin.Stars = v503;
            Skins.Refresh(p426.Skin);

            return Model;
        end;

        if v504 and p426.Skin then
            p426.Skin.Lines = v504;
            Skins.Refresh(p426.Skin);

            return Model;
        end;
    elseif v431.Item.Wrap and not p429 then
        local v511 = {};

        if v431.WrapOn == "Vest" then
            for _, child in Model:GetChildren() do
                if child.Name == "VestFront" then
                    table.insert(v511, child);
                end;
            end;
        else
            for _, v in u445 do
                if v.Parent == Model then
                    table.insert(v511, v);
                end;
            end;
        end;

        local Wrap = v431.Item.Wrap;
        local v512;

        if v431.WrapOn == "Vest" and v431.Vest then
            v512 = "#" .. v431.Vest:ToHex();
        else
            v512 = "#" .. v431.Main:ToHex();
        end;

        p426.Skin = Skins.Paint(v511, {
            Colors = { v512 },
            Wrap = {
                Image = Wrap.Image,
                Tile = (Wrap.Tile or 1.5) * v443
            }
        }, {
            Keep = true,
            Preview = p426.Preview == true
        });
    end;

    return Model;
end;

u1.TestHooks = {
    MeshSuit = meshSuit,
    Dress = dress
};
local u523 = {
    Want = function(p513, p514, p515, p516, p517, p518) -- Line: 1560, Name: Want
        if p513 then
            if p516 then
                if p518 then
                    p513.Since = p514;
                end;

                local math_max_ret = math.max(p513.Due, p514 + p515);
                p513.Due = math.min(math_max_ret, p513.Since + 2.5);
            end;
        else
            p513 = {
                Due = p514 + p515,
                Since = p514
            };
        end;

        if p517 then
            for i in p517 do
                p513[i] = true;
            end;
        end;

        return p513;
    end,

    Ready = function(p519, p520, p521) -- Line: 1579, Name: Ready
        local v522;

        if p519.Due <= p520 then
            v522 = not p521 or p519.Since + 2.5 <= p520;
        else
            v522 = false;
        end;

        return v522;
    end
};

function u523.Pick(p524, p525, p526, p527, p528) -- Line: 1585
    -- upvalues: u523 (copy)
    local v529 = nil;
    local v530 = (1 / 0);

    for i, v in p524 do
        if v.Due <= p525 and u523.Ready(v, p525, p527(i)) then
            if i == p526 then
                return i;
            end;

            local v531 = p528(i) or (1 / 0);

            if v529 == nil or v531 < v530 then
                v530 = v531;
                v529 = i;
            end;
        end;
    end;

    return v529;
end;

function u523.Waits(p532, p533, p534) -- Line: 1607
    local v535;

    if p532 == nil and p533 < 2.5 then
        v535 = not p534;
    else
        v535 = false;
    end;

    return v535;
end;

local u536 = {
    Join = { 0, false },
    Spawned = { 0.5, true },
    Appearance = { 0.4, true, {
            Force = true,
            Hats = true
        } },
    ClubBody = { 0.2, true, {
            Club = true
        }, true },
    BodyApplied = { 0.2, true },
    New = { 0.5, false },
    Changed = { 0, false },
    Resized = { 0.4, false },
    Redress = { 0, false, {
            Force = true
        } },
    Npc = { 1, false, {
            Npc = true
        } }
};
u523.Reasons = u536;
u523.MaxWait = 2.5;
u1.Queue = u523;

function u523.StaleReason(p537, p538, p539) -- Line: 1630
    -- upvalues: u536 (copy)
    if p537.OutfitId == nil then
        return u536.New;
    end;

    if p537.OutfitId == p538 and p537.CutId == p539 then
        return u536.Resized;
    end;

    return u536.Changed;
end;

function u523.Mark(p540, p541) -- Line: 1641
    if p541.Force or p541.Club and p540.CutId == "Dress" then
        p540.OutfitSig = nil;
    end;

    if p541.Hats then
        p540.HatId = nil;
    end;
end;

function u523.new(u542) -- Line: 1655
    -- upvalues: u523 (copy)
    local u543 = {
        Working = false,
        Jobs = {}
    };
    local Jobs = u543.Jobs;

    local function pending(p544) -- Line: 1660
        -- upvalues: u542 (copy)
        local success, result = pcall(u542.Pending, p544);

        if success then
            success = result == true;
        end;

        return success;
    end;

    local function dist(p545) -- Line: 1664
        -- upvalues: u542 (copy)
        local success, result = pcall(u542.Dist, p545);

        if success then
            return result;
        end;

        return nil;
    end;

    function u543.Frame() -- Line: 1672
        -- upvalues: u542 (copy), u523 (ref), Jobs (copy), pending (copy), dist (copy)
        local v546 = u542.Clock();

        while true do
            local v547 = u542.Clock();
            local v548 = u523.Pick(Jobs, v547, u542.Own(), pending, dist);

            if v548 == nil then
                break;
            end;

            local v549 = Jobs[v548];
            Jobs[v548] = nil;
            pcall(u542.Draw, v548, v549);
            local v550 = u542.Clock();

            if u542.Lean() or v550 - v546 + (v550 - v547) > u542.Budget then
                return;
            end;
        end;
    end;

    function u543.Work() -- Line: 1692
        -- upvalues: Jobs (copy), u542 (copy), u543 (copy)
        while next(Jobs) ~= nil do
            u542.Wait();
            local success, result = pcall(u543.Frame);

            if not success then
                u542.Warn("[JBS] outfit queue:", result);
                table.clear(Jobs);
            end;
        end;

        u543.Working = false;
    end;

    function u543.Want(p551, p552) -- Line: 1708
        -- upvalues: u523 (ref), Jobs (copy), u542 (copy), u543 (copy)
        local v553 = u523.Want(Jobs[p551], u542.Clock(), p552[1], p552[2], p552[3], p552[4]);
        Jobs[p551] = v553;

        if not u543.Working then
            u543.Working = true;
            u542.Spawn(u543.Work);
        end;

        return v553;
    end;

    function u543.Drop(p554) -- Line: 1719
        -- upvalues: Jobs (copy)
        Jobs[p554] = nil;
    end;

    return u543;
end;

local u555 = {};
local u556 = nil;
local u557 = nil;
local u566 = u523.new({
    Budget = 0.004,
    Clock = os.clock,

    Own = function() -- Line: 1760, Name: Own
        -- upvalues: Players (copy)
        return Players.LocalPlayer;
    end,

    Pending = function(p558) -- Line: 1732, Name: clubPending
        -- upvalues: u3 (copy), u523 (copy), u555 (copy), Players (copy)
        if typeof(p558) ~= "Instance" or not p558:IsA("Player") then
            return false;
        end;

        local Character = p558.Character;

        if Character == nil then
            return false;
        end;

        local v559 = u3[p558];
        local v560;

        if v559 == nil or v559.Character ~= Character then
            v560 = false;
        else
            v560 = v559.OutfitId ~= nil;
        end;

        local Waits = u523.Waits;
        local Attribute = Character:GetAttribute("JBS_ClubBody");
        local v561 = os.clock() - (u555[p558] or (-1 / 0));
        local v562;

        if p558 == Players.LocalPlayer then
            v562 = not v560;
        else
            v562 = false;
        end;

        return Waits(Attribute, v561, v562);
    end,

    Dist = function(p563) -- Line: 1746, Name: jobDist
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if p563:IsA("Player") then
            p563 = p563.Character;
        end;

        if p563 then
            p563 = p563:FindFirstChild("HumanoidRootPart") or (p563:FindFirstChild("UpperTorso") or p563:FindFirstChild("Torso"));
        end;

        if workspace_CurrentCamera and (p563 and p563:IsA("BasePart")) then
            return (p563.Position - workspace_CurrentCamera.CFrame.Position).Magnitude;
        end;

        return nil;
    end,

    Draw = function(p564, p565) -- Line: 1765, Name: Draw
        -- upvalues: u557 (ref), u556 (ref)
        if p565.Npc then
            u557(p564);

            return;
        end;

        u556(p564, p565);
    end,

    Lean = function() -- Line: 1772, Name: Lean
        -- upvalues: Detail (copy)
        return Detail.Lean();
    end,

    Spawn = task.spawn,
    Wait = task.wait,
    Warn = warn
});
local Want = u566.Want;

local function clear(p567, p568) -- Line: 1784
    if p567[p568] then
        p567[p568]:Destroy();
        p567[p568] = nil;
    end;
end;

local function sync(u569, p570) -- Line: 1793
    -- upvalues: u3 (copy), showHandles (copy), clearOutfit (copy), Progression (copy), bodySig (copy), DressCut (copy), Want (copy), u523 (copy), dress (copy), hideClothing (copy), SkirtDriver (copy), u1 (copy), buildHat (copy), hideAvatarHats (copy), State (copy), buildCase (copy), casePieces (copy), CFrame_Angles (copy), mount (copy), FoodProps (copy)
    local Character = u569.Character;
    local u571 = u3[u569];

    if not u571 or u571.Character ~= Character then
        if u571 then
            local v572 = u571;

            if v572.Hat then
                v572.Hat:Destroy();
                v572.Hat = nil;
            end;

            local v573 = u571;

            if v573.Case then
                v573.Case:Destroy();
                v573.Case = nil;
            end;

            local v574 = u571;

            if v574.Food then
                v574.Food:Destroy();
                v574.Food = nil;
            end;

            showHandles(u571.Hidden);
            clearOutfit(u571);
        end;

        u571 = {
            Character = Character,
            Hidden = {},
            Tint = {},
            Clothes = {},
            Layers = {}
        };
        u3[u569] = u571;
    end;

    if not (Character and (Character.Parent and Character:FindFirstChild("HumanoidRootPart"))) then
        return;
    end;

    local v575 = u569:GetAttribute("JBS_Outfit") or "";
    local v576 = Progression.CosmeticById[v575];
    local v577 = bodySig(Character);
    local v578 = DressCut.Of(u569:GetAttribute("JBS_Cut"));
    local v579;

    if u571.OutfitId == v575 and (u571.CutId == v578 and u571.OutfitSig == v577) then
        v579 = u571.Outfit and not u571.Outfit.Parent;
    else
        v579 = true;
    end;

    if v579 and not p570 then
        Want(u569, u523.StaleReason(u571, v575, v578));
    elseif v579 then
        clearOutfit(u571);
        u571.OutfitId = v575;
        u571.OutfitSig = v577;
        u571.CutId = v578;

        if v576 and v576.Kind == "Outfit" then
            u571.Outfit = dress(u571, Character, v576, false, v578);

            if u571.Outfit then
                hideClothing(u571, Character);
                SkirtDriver.Add(u571, Character, false);
            end;
        end;
    end;

    local v580 = u569:GetAttribute("JBS_Hat") or "";
    local v581 = Progression.CosmeticById[v580];

    if u571.HatId ~= v580 or u571.Hat and not u571.Hat.Parent then
        if u571.Hat then
            u571.Hat:Destroy();
            u571.Hat = nil;
        end;

        u571.HatId = v580;

        if v581 and (v581.Kind == "Hat" and (v581.Shape and not u1.HatsRetired)) then
            u571.Hat = buildHat(Character, v581);
        end;

        hideAvatarHats(u571, Character, u571.Hat ~= nil);
    end;

    local v582 = u569:GetAttribute("JBS_Case") or "";
    local u583 = Progression.CosmeticById[v582];
    local Current = State.Current;
    local u584;

    if Current and Current.Band then
        u584 = nil;

        for i, v in Current.Band.Roster do
            if v.UserId == u569.UserId then
                u584 = i;
                break;
            end;
        end;
    end;

    local u585 = not u584 and "Back" or "Chair:" .. u584;

    if u571.CaseId ~= v582 or (u571.CaseMode ~= u585 or u571.Case and not u571.Case.Parent) then
        local v586 = u571;

        if v586.Case then
            v586.Case:Destroy();
            v586.Case = nil;
        end;

        u571.CaseId = v582;
        u571.CaseMode = u585;

        if u583 and (u583.Kind == "Case" and (u583.Shape and not u1.CasesRetired)) then
            if u584 then
                task.delay(1.5, function() -- Line: 1855
                    -- upvalues: u3 (ref), u569 (copy), u571 (ref), u585 (copy), State (ref), u584 (copy), buildCase (ref), Character (copy), u583 (copy)
                    if u3[u569] == u571 and (u571.CaseMode == u585 and not u571.Case) then
                        local v587 = u569;
                        local Current2 = State.Current;
                        local v588;

                        if Current2 and Current2.Band then
                            v588 = nil;

                            for i, v in Current2.Band.Roster do
                                if v.UserId == v587.UserId then
                                    v588 = i;
                                    break;
                                end;
                            end;
                        else
                            v588 = nil;
                        end;

                        if v588 == u584 then
                            u571.Case = buildCase(Character, u583, u584);
                        end;
                    end;
                end);
            else
                local Model = Instance.new("Model");
                Model.Name = "JBS_Case";
                local v589 = casePieces(Model, u583);
                local v590 = Character:FindFirstChild("UpperTorso") or Character:FindFirstChild("Torso");

                if v590 then
                    mount(Model, v590, v590.CFrame * CFrame.new(0, -0.15, v590.Size.Z / 2 + 0.28) * CFrame_Angles(0, 0, 0.24434609527920614), v589, false);
                else
                    Model:Destroy();
                    Model = nil;
                end;

                u571.Case = Model;
            end;
        end;
    end;

    local v591 = u569:GetAttribute("JBS_Food") or "";
    local v592 = Progression.DinerById[v591];

    if u571.FoodId ~= v591 or u571.Food and not u571.Food.Parent then
        local v593 = u571;

        if v593.Food then
            v593.Food:Destroy();
            v593.Food = nil;
        end;

        u571.FoodId = v591;

        if v592 and not u584 then
            local RightHand = Character:FindFirstChild("RightHand");
            local v594;

            if RightHand then
                v594 = FoodProps.Hold(RightHand, v592);
                v594.Parent = Character;
            else
                v594 = nil;
            end;

            u571.Food = v594;
        end;
    end;
end;

u556 = function(p595, p596) -- Line: 1880
    -- upvalues: u3 (copy), u523 (copy), sync (copy)
    if not p595.Parent then
        return;
    end;

    local v597 = u3[p595];

    if v597 and v597.Character == p595.Character then
        u523.Mark(v597, p596);
    end;

    sync(p595, true);
end;

u293 = function() -- Line: 1895
    -- upvalues: u3 (copy), Want (copy), u536 (copy)
    for i, v in u3 do
        if v.CutId == "Dress" then
            Want(i, u536.Redress);
        end;
    end;
end;

local u598 = { "Accessory", "Clothing", "BodyColors", "BasePart" };
local u599 = {
    [SheerTights.Name] = true,
    JBS_Held = true
};

function u523.Appearance(p600) -- Line: 1910
    -- upvalues: u599 (copy), u598 (copy)
    if u599[p600.Name] then
        return false;
    end;

    for _, v in u598 do
        if p600:IsA(v) then
            return true;
        end;
    end;

    return false;
end;

local function watchAppearance(u601, u602) -- Line: 1921
    -- upvalues: u523 (copy), Want (copy), u536 (copy)
    u602.ChildAdded:Connect(function(p603) -- Line: 1922
        -- upvalues: u601 (copy), u602 (copy), u523 (ref), Want (ref), u536 (ref)
        if u601.Character == u602 and u523.Appearance(p603) then
            Want(u601, u536.Appearance);
        end;
    end);
    u602:GetAttributeChangedSignal("JBS_ClubBody"):Connect(function() -- Line: 1932
        -- upvalues: u601 (copy), u602 (copy), Want (ref), u536 (ref)
        if u601.Character == u602 then
            Want(u601, u536.ClubBody);
        end;
    end);
end;

local function hookPlayer(u604) -- Line: 1939
    -- upvalues: sync (copy), u3 (copy), Want (copy), u536 (copy), u566 (copy), u555 (copy), watchAppearance (copy)
    for _, v in { "JBS_Outfit", "JBS_Cut", "JBS_Hat", "JBS_Case", "JBS_Food" } do
        u604:GetAttributeChangedSignal(v):Connect(function() -- Line: 1942
            -- upvalues: sync (ref), u604 (copy)
            pcall(sync, u604);
        end);
    end;

    u604:GetAttributeChangedSignal("JBS_BodyApplied"):Connect(function() -- Line: 1949
        -- upvalues: u3 (ref), u604 (copy), Want (ref), u536 (ref)
        if u3[u604] then
            Want(u604, u536.BodyApplied);
        end;
    end);
    u604.CharacterAdded:Connect(function(p605) -- Line: 1954
        -- upvalues: u566 (ref), u604 (copy), u555 (ref), watchAppearance (ref), Want (ref), u536 (ref)
        u566.Drop(u604);
        u555[u604] = os.clock();
        watchAppearance(u604, p605);
        p605:WaitForChild("HumanoidRootPart", 10);
        p605:WaitForChild("Head", 5);

        if u604.Character == p605 then
            Want(u604, u536.Spawned);
        end;
    end);

    if u604.Character then
        u555[u604] = os.clock();
        watchAppearance(u604, u604.Character);
        Want(u604, u536.Join);
    end;

    task.spawn(function() -- Line: 1969
        -- upvalues: sync (ref), u604 (copy)
        pcall(sync, u604);
    end);
end;

local u606 = {};

local function npcOutfit(p607) -- Line: 1977
    -- upvalues: Progression (copy)
    local v608 = p607:FindFirstChild("UpperTorso") or p607:FindFirstChild("Torso");

    if v608 and v608:IsA("BasePart") then
        return Progression.CosmeticById.Outfit_Charcoal;
    end;

    return nil;
end;

u557 = function(u609) -- Line: 1987
    -- upvalues: u606 (copy), Progression (copy), dress (copy)
    if u606[u609] or (not u609.Parent or u609:FindFirstChild("JBS_Outfit")) then
        return;
    end;

    local v610 = u609:FindFirstChild("UpperTorso") or u609:FindFirstChild("Torso");
    local v611;

    if v610 and v610:IsA("BasePart") then
        v611 = Progression.CosmeticById.Outfit_Charcoal;
    else
        v611 = nil;
    end;

    if not v611 then
        u609:SetAttribute("JBS_OutfitDrawn", "no torso");

        return;
    end;

    local v612 = {
        Tint = {},
        Clothes = {},
        Layers = {}
    };
    local success, result = pcall(dress, v612, u609, v611, true);

    if success and result then
        u606[u609] = v612;
        u609.Destroying:Once(function() -- Line: 1997
            -- upvalues: u606 (ref), u609 (copy)
            u606[u609] = nil;
        end);
    end;

    local v613;

    if success and result then
        v613 = v611.Id;
    else
        v613 = "failed: " .. tostring(result);
    end;

    u609:SetAttribute("JBS_OutfitDrawn", v613);
end;

local function dressNpc(p614) -- Line: 2010
    -- upvalues: u606 (copy), Want (copy), u536 (copy)
    if not p614:IsA("Model") or u606[p614] then
        return;
    end;

    Want(p614, u536.Npc);
end;

function u1.Start() -- Line: 2017
    -- upvalues: Players (copy), hookPlayer (copy), u3 (copy), showHandles (copy), clearOutfit (copy), u566 (copy), u555 (copy), dressNpc (copy), u606 (copy), Want (copy), u536 (copy), State (copy), sync (copy), SheerTights (copy), RunService (copy), u292 (copy), u293 (ref), Detail (copy)
    Players.PlayerAdded:Connect(hookPlayer);

    for _, v in Players:GetPlayers() do
        hookPlayer(v);
    end;

    Players.PlayerRemoving:Connect(function(p615) -- Line: 2022
        -- upvalues: u3 (ref), showHandles (ref), clearOutfit (ref), u566 (ref), u555 (ref)
        local v616 = u3[p615];

        if v616 then
            if v616.Hat then
                v616.Hat:Destroy();
                v616.Hat = nil;
            end;

            if v616.Case then
                v616.Case:Destroy();
                v616.Case = nil;
            end;

            if v616.Food then
                v616.Food:Destroy();
                v616.Food = nil;
            end;

            showHandles(v616.Hidden);
            clearOutfit(v616);
        end;

        u3[p615] = nil;
        u566.Drop(p615);
        u555[p615] = nil;
    end);
    task.spawn(function() -- Line: 2035
        -- upvalues: dressNpc (ref), u606 (ref), Want (ref), u536 (ref)
        local JazzClub = workspace:WaitForChild("JazzClub", 30);

        if JazzClub then
            JazzClub = JazzClub:WaitForChild("Stage", 10);
        end;

        if JazzClub then
            JazzClub = JazzClub:WaitForChild("BandNpcs", 30);
        end;

        if JazzClub then
            JazzClub:SetAttribute("JBS_OutfitHook", true);
            JazzClub.ChildAdded:Connect(dressNpc);

            for _, child in JazzClub:GetChildren() do
                if child:IsA("Model") then
                    if not u606[child] then
                        Want(child, u536.Npc);
                    end;
                end;
            end;
        end;
    end);
    State.Changed:Connect(function() -- Line: 2049
        -- upvalues: Players (ref), sync (ref)
        for _, v in Players:GetPlayers() do
            pcall(sync, v);
        end;
    end);

    local function loadSheer() -- Line: 2056
        -- upvalues: SheerTights (ref), RunService (ref), u292 (ref), u293 (ref), Detail (ref)
        local u617 = SheerTights.Template(SheerTights.AssetId, RunService:IsStudio(), workspace:GetAttribute(SheerTights.DevAttribute));

        if SheerTights.Enabled and u617 ~= "" then
            if u292[u617] == nil then
                u292[u617] = "Loading";
                task.spawn(function() -- Line: 866
                    -- upvalues: u617 (copy), u292 (ref), u293 (ref), SheerTights (ref), Detail (ref)
                    local u618 = false;
                    local u619 = false;
                    local Pants = Instance.new("Pants");
                    Pants.PantsTemplate = u617;
                    pcall(function() -- Line: 870
                        -- upvalues: Pants (copy), u618 (ref), u619 (ref)
                        local v620 = { Pants };
                        game:GetService("ContentProvider"):PreloadAsync(v620, function(p621, p622) -- Line: 871
                            -- upvalues: u618 (ref), u619 (ref)
                            if p622 == Enum.AssetFetchStatus.Success then
                                u618 = true;

                                return;
                            end;

                            if p622 == Enum.AssetFetchStatus.Failure or p622 == Enum.AssetFetchStatus.TimedOut then
                                u619 = true;
                            end;
                        end);
                    end);
                    Pants:Destroy();
                    local v623 = u618 and not u619 and "Ready" or "Failed";
                    u292[u617] = v623;

                    if v623 == "Ready" then
                        if u293 and (SheerTights.LowDetail or not Detail.Low()) then
                            u293();
                        end;
                    else
                        warn("[JBS] sheer tights: the picture did not load (" .. u617 .. "), the dresses keep solid tights");
                    end;
                end);
            end;

            local _ = u292[u617] == "Ready";
        end;
    end;

    local u624 = SheerTights.Template(SheerTights.AssetId, RunService:IsStudio(), workspace:GetAttribute(SheerTights.DevAttribute));

    if SheerTights.Enabled and u624 ~= "" then
        if u292[u624] == nil then
            u292[u624] = "Loading";
            task.spawn(function() -- Line: 866
                -- upvalues: u624 (copy), u292 (ref), u293 (ref), SheerTights (ref), Detail (ref)
                local u625 = false;
                local u626 = false;
                local Pants = Instance.new("Pants");
                Pants.PantsTemplate = u624;
                pcall(function() -- Line: 870
                    -- upvalues: Pants (copy), u625 (ref), u626 (ref)
                    local v627 = { Pants };
                    game:GetService("ContentProvider"):PreloadAsync(v627, function(p628, p629) -- Line: 871
                        -- upvalues: u625 (ref), u626 (ref)
                        if p629 == Enum.AssetFetchStatus.Success then
                            u625 = true;

                            return;
                        end;

                        if p629 == Enum.AssetFetchStatus.Failure or p629 == Enum.AssetFetchStatus.TimedOut then
                            u626 = true;
                        end;
                    end);
                end);
                Pants:Destroy();
                local v630 = u625 and not u626 and "Ready" or "Failed";
                u292[u624] = v630;

                if v630 == "Ready" then
                    if u293 and (SheerTights.LowDetail or not Detail.Low()) then
                        u293();
                    end;
                else
                    warn("[JBS] sheer tights: the picture did not load (" .. u624 .. "), the dresses keep solid tights");
                end;
            end);
        end;

        local _ = u292[u624] == "Ready";
    end;

    Detail.Changed:Connect(function() -- Line: 2065
        -- upvalues: SheerTights (ref), u293 (ref)
        if not SheerTights.LowDetail then
            u293();
        end;
    end);
    workspace:GetAttributeChangedSignal(SheerTights.DevAttribute):Connect(function() -- Line: 2070
        -- upvalues: SheerTights (ref), RunService (ref), u292 (ref), u293 (ref), Detail (ref)
        local u631 = SheerTights.Template(SheerTights.AssetId, RunService:IsStudio(), workspace:GetAttribute(SheerTights.DevAttribute));

        if SheerTights.Enabled and u631 ~= "" then
            if u292[u631] == nil then
                u292[u631] = "Loading";
                task.spawn(function() -- Line: 866
                    -- upvalues: u631 (copy), u292 (ref), u293 (ref), SheerTights (ref), Detail (ref)
                    local u632 = false;
                    local u633 = false;
                    local Pants = Instance.new("Pants");
                    Pants.PantsTemplate = u631;
                    pcall(function() -- Line: 870
                        -- upvalues: Pants (copy), u632 (ref), u633 (ref)
                        local v634 = { Pants };
                        game:GetService("ContentProvider"):PreloadAsync(v634, function(p635, p636) -- Line: 871
                            -- upvalues: u632 (ref), u633 (ref)
                            if p636 == Enum.AssetFetchStatus.Success then
                                u632 = true;

                                return;
                            end;

                            if p636 == Enum.AssetFetchStatus.Failure or p636 == Enum.AssetFetchStatus.TimedOut then
                                u633 = true;
                            end;
                        end);
                    end);
                    Pants:Destroy();
                    local v637 = u632 and not u633 and "Ready" or "Failed";
                    u292[u631] = v637;

                    if v637 == "Ready" then
                        if u293 and (SheerTights.LowDetail or not Detail.Low()) then
                            u293();
                        end;
                    else
                        warn("[JBS] sheer tights: the picture did not load (" .. u631 .. "), the dresses keep solid tights");
                    end;
                end);
            end;

            local _ = u292[u631] == "Ready";
        end;

        u293();
    end);
end;

u1.Sync = sync;
u1.HatsRetired = true;
u1.CasesRetired = true;

function u1.PreviewCopy(p638) -- Line: 2084
    -- upvalues: SheerTights (copy), u3 (copy), u92 (copy)
    local u639;

    if p638 then
        u639 = p638.Character;
    else
        u639 = p638;
    end;

    if not u639 then
        return nil;
    end;

    local Archivable = u639.Archivable;
    u639.Archivable = true;
    local success, result = pcall(function() -- Line: 2091
        -- upvalues: u639 (copy)
        return u639:Clone();
    end);
    u639.Archivable = Archivable;

    if not (success and result) then
        return nil;
    end;

    for _, v in {
        "JBS_Outfit",
        "JBS_Hat",
        "JBS_Case",
        "JBS_Food",
        "JBS_Held",
        "JBS_Sticks",
        "JBS_Plate",
        "JBS_Tag",
        SheerTights.Name
    } do
        local v640 = v;

        for _, child in result:GetChildren() do
            if child.Name == v640 then
                child:Destroy();
            end;
        end;
    end;

    local v641 = u3[p638];

    if v641 and v641.Character == u639 then
        for i, v in v641.Tint or {} do
            local v642 = result:FindFirstChild(i.Name);

            if v642 and v642:IsA("BasePart") then
                v642.Color = v;
            end;
        end;

        for _, v in v641.Skin and (v641.Skin.Base or {}) or {} do
            local v643;

            if v.Part.Parent == u639 then
                v643 = result:FindFirstChild(v.Part.Name);
            else
                v643 = false;
            end;

            if v643 and v643:IsA("BasePart") then
                local Reflectance = v.Reflectance;
                local Transparency = v.Transparency;
                v643.Material = v.Material;
                v643.Reflectance = Reflectance;
                v643.Transparency = Transparency;
            end;
        end;

        for i, v in v641.Clothes or {} do
            local v644 = result:FindFirstChildOfClass(i.ClassName);
            local v645 = u92[i.ClassName];

            if v644 and v645 then
                v644[v645] = v;
            end;
        end;
    end;

    return result;
end;

function u1.DressPreview(p646, p647, p648, p649) -- Line: 2135
    -- upvalues: clearOutfit (copy), dress (copy), hideClothing (copy), SkirtDriver (copy)
    if p648 then
        clearOutfit(p648);
    end;

    local v650 = {
        Preview = true,
        Tint = {},
        Clothes = {},
        Layers = {}
    };

    if p646 and (p647 and p647.Kind == "Outfit") then
        local success, result = pcall(dress, v650, p646, p647, false, p649);

        if success and result then
            v650.Outfit = result;
            hideClothing(v650, p646);
            SkirtDriver.Add(v650, p646, true);
        end;
    end;

    return v650;
end;

return u1;