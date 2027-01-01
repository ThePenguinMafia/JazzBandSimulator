-- Decompiled with Potassium's decompiler.

local AssetService = game:GetService("AssetService");
local ContentProvider = game:GetService("ContentProvider");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local TomatoFx = require(script.Parent:WaitForChild("TomatoFx"));
local u1 = {
    Mesh = "rbxassetid://92725335757728",
    MeshSize = Vector3.new(1.119, 1.124, 1.071),
    Art = {
        Wall = "rbxassetid://104267245268297",
        Floor = "rbxassetid://136618060258329",
        Burst = "rbxassetid://137502818975570"
    }
};
local Color3_fromRGB_ret = Color3.fromRGB(178, 197, 228);
u1.Light = 0.3;
u1.Tint = Color3_fromRGB_ret;
local Color3_fromRGB_ret2 = Color3.fromRGB(206, 225, 255);
local Color3_fromRGB_ret3 = Color3.fromRGB(200, 221, 255);
local u2 = {
    Color3_fromRGB_ret2,
    Color3_fromRGB_ret3,
    Color3_fromRGB_ret2,
    (Color3.fromRGB(189, 213, 255))
};

local function phone() -- Line: 41
    -- upvalues: UserInputService (copy)
    return UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled;
end;

local function secs(p3: number) -- Line: 45
    -- upvalues: TomatoFx (copy)
    return p3 / math.max(TomatoFx.Speed, 0.02);
end;

local function lump(p4: vector, p5) -- Line: 50
    local Part = Instance.new("Part");
    Part.Name = "Snow";
    Part.Size = p4;
    Part.Color = p5;
    Part.Material = Enum.Material.SmoothPlastic;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Massless = true;
    pcall(function() -- Line: 62
        -- upvalues: Part (copy)
        Part.AudioCanCollide = false;
    end);
    local SpecialMesh = Instance.new("SpecialMesh");
    SpecialMesh.MeshType = Enum.MeshType.Sphere;
    SpecialMesh.Parent = Part;

    return Part;
end;

local u6 = nil;
local u7 = false;
local u8 = {};

function u1.ArtReady() -- Line: 76
    -- upvalues: u1 (copy), u8 (copy)
    for _, v in u1.Art do
        if not u8[v] then
            return false;
        end;
    end;

    return true;
end;

function u1.Preload() -- Line: 87
    -- upvalues: u7 (ref), u1 (copy), ContentProvider (copy), u8 (copy), AssetService (copy), Color3_fromRGB_ret2 (copy), u6 (ref)
    if u7 then
        return;
    end;

    u7 = true;
    task.spawn(function() -- Line: 92
        -- upvalues: u1 (ref), ContentProvider (ref), u8 (ref)
        local u9 = {};

        for _, v in u1.Art do
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Image = v;
            table.insert(u9, ImageLabel);
        end;

        for i = 1, 4 do
            pcall(function() -- Line: 101
                -- upvalues: ContentProvider (ref), u9 (copy), u8 (ref)
                ContentProvider:PreloadAsync(u9, function(p10, p11) -- Line: 102
                    -- upvalues: u8 (ref)
                    u8[p10] = u8[p10] or p11 == Enum.AssetFetchStatus.Success;
                end);
            end);
            local v12 = true;

            for _, v in u1.Art do
                if not u8[v] then
                    v12 = false;
                    break;
                end;
            end;

            if v12 then
                break;
            end;

            task.wait(i * 5);
        end;

        for _, v in u9 do
            v:Destroy();
        end;
    end);

    if u1.Mesh ~= "" then
        task.spawn(function() -- Line: 116
            -- upvalues: AssetService (ref), u1 (ref), Color3_fromRGB_ret2 (ref), u6 (ref)
            for i = 1, 3 do
                local success, result = pcall(function() -- Line: 118
                    -- upvalues: AssetService (ref), u1 (ref)
                    return AssetService:CreateMeshPartAsync(Content.fromUri(u1.Mesh), {
                        CollisionFidelity = Enum.CollisionFidelity.Box
                    });
                end);

                if success and result then
                    result.Size = u1.MeshSize;
                    result.Color = Color3_fromRGB_ret2;
                    result.Material = Enum.Material.SmoothPlastic;
                    result.Anchored = true;
                    result.CanCollide = false;
                    result.CanQuery = false;
                    result.CanTouch = false;
                    result.CastShadow = false;
                    pcall(function() -- Line: 127
                        -- upvalues: result (copy)
                        result.AudioCanCollide = false;
                    end);
                    u6 = result;

                    return;
                end;

                task.wait(i * 4);
                local _ = i;
            end;
        end);
    end;
end;

function u1.Build(p13: boolean?) -- Line: 140
    -- upvalues: u1 (copy), u6 (ref), lump (copy), Color3_fromRGB_ret3 (copy), UserInputService (copy), u2 (copy)
    u1.Preload();
    local Model = Instance.new("Model");
    Model.Name = "Snowball";
    local v14;

    if u6 then
        v14 = u6:Clone();
    else
        v14 = lump(Vector3.new(0.98, 0.95, 1), Color3_fromRGB_ret3);
        local v15;

        if p13 then
            v15 = 10;
        else
            v15 = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and 10 or 18;
        end;

        for i = 1, v15 do
            local v16 = 1 - (i - 0.5) * 2 / v15;
            local v17 = i * 2.39996;
            local math_sqrt_ret = math.sqrt(1 - v16 * v16);
            local v18 = math.cos(v17) * math_sqrt_ret;
            local v19 = math.sin(v17) * math_sqrt_ret;
            local Vector3_new_ret = Vector3.new(v18, v16, v19);
            local v20 = i * 5 % 4 * 0.08 + 0.42;
            local v21 = lump(Vector3.new(v20, v20 * 0.9, v20), u2[i % #u2 + 1]);
            v21.CFrame = CFrame.new(Vector3_new_ret * (0.5 - v20 * 0.44));
            v21.Parent = Model;
            local _ = i;
        end;
    end;

    v14.Name = "Ball";
    v14.CFrame = CFrame.identity;
    v14.Parent = Model;
    Model.PrimaryPart = v14;

    if not p13 then
        local ParticleEmitter = Instance.new("ParticleEmitter");
        ParticleEmitter.Name = "Powder";
        ParticleEmitter.Texture = "rbxasset://textures/particles/smoke_main.dds";
        ParticleEmitter.Color = ColorSequence.new(Color3_fromRGB_ret3);
        ParticleEmitter.Rate = 18;
        ParticleEmitter.Lifetime = NumberRange.new(0.2, 0.35);
        ParticleEmitter.Speed = NumberRange.new(0, 0.6);
        ParticleEmitter.SpreadAngle = Vector2.new(180, 180);
        ParticleEmitter.Rotation = NumberRange.new(0, 360);
        ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.7), NumberSequenceKeypoint.new(1, 0.25) });
        ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.55), NumberSequenceKeypoint.new(1, 1) });
        ParticleEmitter.LightInfluence = 0.4;
        ParticleEmitter.Parent = v14;
    end;

    return Model;
end;

local function emitter(p22: string, p23: string, p24: userdata) -- Line: 185
    -- upvalues: TomatoFx (copy)
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Name = p22;
    ParticleEmitter.Texture = p23;
    ParticleEmitter.Enabled = false;
    ParticleEmitter.Rate = 0;
    ParticleEmitter.EmissionDirection = Enum.NormalId.Front;
    ParticleEmitter.Rotation = NumberRange.new(0, 360);
    ParticleEmitter.LightInfluence = 0.25;
    ParticleEmitter.TimeScale = math.clamp(TomatoFx.Speed, 0.02, 1);
    ParticleEmitter.Parent = p24;

    return ParticleEmitter;
end;

local function burst(p25: userdata, u26: vector, p27: vector, p28: boolean) -- Line: 201
    -- upvalues: lump (copy), Color3_fromRGB_ret2 (copy), u1 (copy), u8 (copy), emitter (copy), u2 (copy), RunService (copy), TomatoFx (copy)
    local u29 = lump(Vector3.new(0.2, 0.2, 0.2), Color3_fromRGB_ret2);
    u29.Name = "SnowBurst";
    u29.Transparency = 1;
    u29.CFrame = CFrame.lookAt(u26, u26 + p27);
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = u29;
    u29.Parent = p25;
    local v30 = true;

    for _, v in u1.Art do
        if not u8[v] then
            v30 = false;
            break;
        end;
    end;

    if v30 then
        local v31 = emitter("Puff", u1.Art.Burst, Attachment);
        v31.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4;
        v31.FlipbookMode = Enum.ParticleFlipbookMode.OneShot;
        v31.Lifetime = NumberRange.new(p28 and 0.5 or 0.75);
        v31.Speed = NumberRange.new(0);
        v31.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 3), NumberSequenceKeypoint.new(1, 4.4) });
        v31.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.8, 0.1), NumberSequenceKeypoint.new(1, 1) });
        v31.ZOffset = 0.8;
        v31:Emit(1);
    end;

    local v32 = emitter("Powder", "rbxasset://textures/particles/smoke_main.dds", Attachment);
    v32.Color = ColorSequence.new(Color3.fromRGB(218, 232, 255));
    v32.SpreadAngle = Vector2.new(85, 85);
    v32.Speed = NumberRange.new(4, 13);
    v32.Drag = 5;
    v32.Acceleration = Vector3.new(0, -3, 0);
    v32.RotSpeed = NumberRange.new(-50, 50);
    v32.Lifetime = NumberRange.new(0.5, 0.95);
    v32.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1.1, 0.2), NumberSequenceKeypoint.new(0.3, 2.5, 0.5), NumberSequenceKeypoint.new(1, 3.5, 0.6) });
    v32.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.4, 0.3), NumberSequenceKeypoint.new(1, 1) });
    v32.ZOffset = 1.2;
    v32:Emit(p28 and 3 or 8);

    if not p28 then
        local v33 = emitter("Grains", "rbxasset://textures/particles/smoke_main.dds", Attachment);
        v33.Color = ColorSequence.new(Color3.fromRGB(232, 241, 255));
        v33.SpreadAngle = Vector2.new(75, 75);
        v33.Speed = NumberRange.new(7, 15);
        v33.Drag = 1.5;
        v33.Acceleration = Vector3.new(0, -32, 0);
        v33.Lifetime = NumberRange.new(0.4, 0.75);
        v33.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.34, 0.12), NumberSequenceKeypoint.new(1, 0.16, 0.06) });
        v33.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.7, 0.1), NumberSequenceKeypoint.new(1, 1) });
        v33.ZOffset = 1.4;
        v33:Emit(10);
        local u34 = {};

        for i = 1, 5 do
            local v35 = 0.11 + math.random() * 0.12;
            local v36 = lump(Vector3.new(v35 * 1.3, v35 * 0.75, v35), u2[i % #u2 + 1]);
            v36.Position = u26;
            v36.Parent = p25;
            local v37 = math.random() - 0.5;
            local v38 = 0.15 + math.random() * 0.7;
            local v39 = math.random() - 0.5;
            local v40 = {
                P = v36,
                V = (p27 * 0.6 + Vector3.new(v37, v38, v39)).Unit * (5 + math.random() * 5)
            };
            table.insert(u34, v40);
            local _ = i;
        end;

        local os_clock_ret = os.clock();
        local u41 = nil;
        u41 = RunService.Heartbeat:Connect(function() -- Line: 255
            -- upvalues: os_clock_ret (copy), TomatoFx (ref), u29 (copy), u34 (copy), u26 (copy), u41 (ref)
            local v42 = (os.clock() - os_clock_ret) * math.clamp(TomatoFx.Speed, 0.02, 1);
            local v43 = v42 >= 0.65 and true or not u29.Parent;

            for _, v in u34 do
                if v43 then
                    v.P:Destroy();
                else
                    v.P.CFrame = CFrame.new(u26 + v.V * v42 + Vector3.new(0, -17 * v42 * v42, 0)) * CFrame.Angles(v42 * 9, v42 * 6, 0);
                end;
            end;

            if v43 then
                u41:Disconnect();
            end;
        end);
    end;

    task.delay(1.3 / math.max(TomatoFx.Speed, 0.02), function() -- Line: 270
        -- upvalues: u29 (copy)
        u29:Destroy();
    end);
end;

local u44 = { { -0.08, 0.04, 1.12, 0.94, 0.4, 0, 0 }, { 0.42, 0.2, 0.82, 0.7, 0.34, 0, 0 }, { -0.5, 0.26, 0.66, 0.56, 0.32, 0, 0 }, { 0.26, -0.36, 0.84, 0.6, 0.36, 0.95, 0 }, { -0.46, -0.3, 0.6, 0.62, 0.34, 0.7, 0 }, { 0.12, 0.52, 0.6, 0.4, 0.26, 0, 0 }, { -0.1, -0.62, 0.44, 0.42, 0.3, 1.25, 0 }, { 0.74, -0.12, 0.4, 0.34, 0.22, 0, 0 }, { -0.84, 0.02, 0.3, 0.26, 0.18, 0, 0 }, { 0.66, -0.56, 0.24, 0.2, 0.16, 0.5, 0 }, { -0.3, 0.6, 0.26, 0.22, 0.16, 0, 0 }, { 0.62, 0.56, 0.2, 0.18, 0.13, 0, 0 }, { -0.28, 0.14, 0.42, 0.36, 0.2, 0, 0.14 }, { 0.12, -0.04, 0.5, 0.4, 0.22, 0, 0.13 }, { 0.04, 0.28, 0.36, 0.28, 0.18, 0, 0.12 }, { 0.5, 0.06, 0.34, 0.32, 0.18, 0, 0.11 }, { -0.24, -0.22, 0.38, 0.3, 0.2, 0.6, 0.12 }, { 0.36, -0.3, 0.3, 0.26, 0.18, 0.95, 0.12 }, { 0.42, 0.34, 0.28, 0.24, 0.16, 0, 0.1 }, { -0.54, 0.3, 0.26, 0.24, 0.16, 0, 0.1 } };

local function tween(p45: userdata, p46: number, p47: table, p48: any, p49: any) -- Line: 300
    -- upvalues: TweenService (copy), TomatoFx (copy)
    TweenService:Create(p45, TweenInfo.new(p46 / math.max(TomatoFx.Speed, 0.02), p48, p49 or Enum.EasingDirection.Out), p47):Play();
end;

local function patch(p50: userdata, p51: userdata?, p52: vector, p53: vector, p54: boolean, u55: function) -- Line: 304
    -- upvalues: TomatoFx (copy), lump (copy), Color3_fromRGB_ret2 (copy), UserInputService (copy), u44 (copy), u2 (copy), TweenService (copy)
    local v56, v57 = TomatoFx.OnChest(p51, p52, p53);
    local u58 = lump(Vector3.new(0.1, 0.1, 0.1), Color3_fromRGB_ret2);
    u58.Name = "SnowPatch";
    u58.Transparency = 1;
    u58.CFrame = v56;

    if v57 then
        u58.Anchored = false;
        local WeldConstraint = Instance.new("WeldConstraint");
        WeldConstraint.Part0 = v57;
        WeldConstraint.Part1 = u58;
        WeldConstraint.Parent = u58;
    end;

    u58.Parent = p50;
    local u59 = {};
    local v60;

    if p54 then
        v60 = 5;
    elseif UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
        v60 = #u44 - 8;
    else
        v60 = #u44;
    end;

    for i, v in u44 do
        if v60 < i then
            break;
        end;

        local Vector3_new_ret = Vector3.new(v[3], v[4], v[5]);
        local v61 = lump(Vector3_new_ret, u2[i % #u2 + 1]);
        v61.Anchored = false;
        local CFrame_new_ret = CFrame.new(-v[1], v[2], -v[7]);
        local CFrame_Angles = CFrame.Angles;
        local math_random_ret = math.random(-20, 20);
        local v62 = CFrame_new_ret * CFrame_Angles(0, 0, (math.rad(math_random_ret)));
        v61.CFrame = v56 * v62;
        local Weld = Instance.new("Weld");
        Weld.Part0 = u58;
        Weld.Part1 = v61;
        Weld.C0 = v62;
        Weld.Parent = v61;

        if p54 then
            v61.Transparency = 1;
            local Linear = Enum.EasingStyle.Linear;
            TweenService:Create(v61, TweenInfo.new(0.12 / math.max(TomatoFx.Speed, 0.02), Linear, Enum.EasingDirection.Out), {
                Transparency = 0
            }):Play();
        else
            v61.Size = Vector3_new_ret * 0.25;
            local Back = Enum.EasingStyle.Back;
            TweenService:Create(v61, TweenInfo.new(0.2 / math.max(TomatoFx.Speed, 0.02), Back, Enum.EasingDirection.Out), {
                Size = Vector3_new_ret
            }):Play();
        end;

        v61.Parent = u58;
        table.insert(u59, {
            P = v61,
            W = Weld,
            Size = Vector3_new_ret,
            Home = v62,
            Slide = v[6]
        });
    end;

    if not p54 then
        task.delay(0.6 / math.max(TomatoFx.Speed, 0.02), function() -- Line: 342
            -- upvalues: u58 (copy), u59 (copy), TweenService (ref), TomatoFx (ref)
            if not u58.Parent then
                return;
            end;

            for _, v in u59 do
                if v.Slide > 0 then
                    local W = v.W;
                    local v63 = {
                        C0 = CFrame.new(0, -v.Slide, 0) * v.Home
                    };
                    local Quad = Enum.EasingStyle.Quad;
                    local In = Enum.EasingDirection.In;
                    TweenService:Create(W, TweenInfo.new(0.85 / math.max(TomatoFx.Speed, 0.02), Quad, In or Enum.EasingDirection.Out), v63):Play();
                    local v64 = {
                        Size = v.Size * 0.72
                    };
                    local Sine = Enum.EasingStyle.Sine;
                    TweenService:Create(v.P, TweenInfo.new(0.85 / math.max(TomatoFx.Speed, 0.02), Sine, Enum.EasingDirection.Out), v64):Play();
                else
                    local v65 = v.Size.X < 0.35 and 0.1 or 0.62;
                    local v66 = {
                        C0 = v.Home.Rotation + v.Home.Position * Vector3.new(0.6, 0.55, 0.6)
                    };
                    local Sine = Enum.EasingStyle.Sine;
                    local In = Enum.EasingDirection.In;
                    TweenService:Create(v.W, TweenInfo.new(0.95 / math.max(TomatoFx.Speed, 0.02), Sine, In or Enum.EasingDirection.Out), v66):Play();
                    local P = v.P;
                    local v67 = {
                        Size = v.Size * Vector3.new(v65, v65, v65 * 0.8)
                    };
                    local Sine2 = Enum.EasingStyle.Sine;
                    local In2 = Enum.EasingDirection.In;
                    TweenService:Create(P, TweenInfo.new((v65 < 0.2 and 0.4 or 0.95) / math.max(TomatoFx.Speed, 0.02), Sine2, In2 or Enum.EasingDirection.Out), v67):Play();
                end;
            end;
        end);
    end;

    task.delay((p54 and 0.8 or 1.3) / math.max(TomatoFx.Speed, 0.02), function() -- Line: 360
        -- upvalues: u59 (copy), TweenService (ref), TomatoFx (ref), u58 (copy), u55 (copy)
        for _, v in u59 do
            local Linear = Enum.EasingStyle.Linear;
            TweenService:Create(v.P, TweenInfo.new(0.35 / math.max(TomatoFx.Speed, 0.02), Linear, Enum.EasingDirection.Out), {
                Transparency = 1
            }):Play();
        end;

        task.delay(0.4 / math.max(TomatoFx.Speed, 0.02), function() -- Line: 364
            -- upvalues: u58 (ref), u55 (ref)
            u58:Destroy();
            u55();
        end);
    end);
end;

local u68 = { { 0, 0, 0.62, 0.3, 0.56 }, { -0.24, 0.1, 0.42, 0.22, 0.4 }, { 0.24, 0.08, 0.38, 0.24, 0.4 }, { 0.08, -0.24, 0.4, 0.2, 0.34 }, { -0.2, -0.2, 0.26, 0.16, 0.24 }, { 0.42, -0.14, 0.16, 0.1, 0.15 }, { -0.08, -0.06, 0.24, 0.36, 0.22 }, { 0.14, 0.04, 0.2, 0.34, 0.2 }, { -0.16, 0.14, 0.18, 0.3, 0.18 }, { 0.02, 0.2, 0.16, 0.26, 0.16 } };

local function heap(u69: userdata, u70: vector, u71: number, u72: boolean, u73: function) -- Line: 376
    -- upvalues: TomatoFx (copy), UserInputService (copy), u68 (copy), lump (copy), u2 (copy), TweenService (copy)
    task.delay((u72 and 0.15 or 0.3) / math.max(TomatoFx.Speed, 0.02), function() -- Line: 377
        -- upvalues: u70 (copy), u72 (copy), UserInputService (ref), u68 (ref), u71 (copy), lump (ref), u2 (ref), TweenService (ref), TomatoFx (ref), u69 (copy), u73 (copy)
        local Model = Instance.new("Model");
        Model.Name = "SnowHeap";
        local v74 = CFrame.new(u70) * CFrame.Angles(0, math.random() * 3.141592653589793 * 2, 0);
        local v75;

        if u72 then
            v75 = 3;
        elseif UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
            v75 = #u68 - 4;
        else
            v75 = #u68;
        end;

        for i, v in u68 do
            if v75 < i then
                break;
            end;

            local u76 = Vector3.new(v[3], v[4], v[5]) * u71;
            local u77 = lump(u76, u2[i % #u2 + 1]);
            u77.CFrame = v74 * CFrame.new(v[1] * u71, 0.02, v[2] * u71);

            if u72 then
                u77.Transparency = 1;
                local Linear = Enum.EasingStyle.Linear;
                TweenService:Create(u77, TweenInfo.new(0.12 / math.max(TomatoFx.Speed, 0.02), Linear, Enum.EasingDirection.Out), {
                    Transparency = 0
                }):Play();
            else
                u77.Size = u76 * 0.2;
                local Back = Enum.EasingStyle.Back;
                TweenService:Create(u77, TweenInfo.new(0.22 / math.max(TomatoFx.Speed, 0.02), Back, Enum.EasingDirection.Out), {
                    Size = u76
                }):Play();
            end;

            u77.Parent = Model;
            task.delay((u72 and 0.8 or 1.2) / math.max(TomatoFx.Speed, 0.02), function() -- Line: 398
                -- upvalues: u77 (copy), u72 (ref), u76 (copy), TweenService (ref), TomatoFx (ref)
                if u77.Parent then
                    local v78 = {
                        Transparency = 1
                    };
                    local v79;

                    if u72 then
                        v79 = u76;
                    else
                        v79 = u76 * Vector3.new(1, 0.3, 1);
                    end;

                    v78.Size = v79;
                    local Sine = Enum.EasingStyle.Sine;
                    TweenService:Create(u77, TweenInfo.new(0.5 / math.max(TomatoFx.Speed, 0.02), Sine, Enum.EasingDirection.Out), v78):Play();
                end;
            end);
        end;

        Model.Parent = u69;
        task.delay(((u72 and 0.8 or 1.2) + 0.55) / math.max(TomatoFx.Speed, 0.02), function() -- Line: 405
            -- upvalues: Model (copy), u73 (ref)
            Model:Destroy();
            u73();
        end);
    end);
end;

function u1.Play(p80: any, u81: function) -- Line: 415
    -- upvalues: u1 (copy), u8 (copy), burst (copy), TomatoFx (copy), patch (copy), UserInputService (copy), u68 (copy), lump (copy), u2 (copy), TweenService (copy)
    local v82 = true;

    for _, v in u1.Art do
        if not u8[v] then
            v82 = false;
            break;
        end;
    end;

    if v82 then
        local table_clone_ret = table.clone(p80);
        table_clone_ret.Art = {
            Wall = u1.Art.Wall,
            Floor = u1.Art.Floor,
            Light = u1.Light,
            Tint = u1.Tint
        };
        table_clone_ret.Burst = burst;
        TomatoFx.Play(table_clone_ret, u81);

        return;
    end;

    local u83 = p80.Reduced == true;
    local v84 = p80.Toward * Vector3.new(1, 0.25, 1);
    local v85 = v84.Magnitude <= 0.05 and Vector3.new(0, 0, 1) or v84.Unit;
    local u86 = (p80.Landing and 1 or 0) + 2;

    local function gone() -- Line: 426
        -- upvalues: u86 (ref), u81 (copy)
        u86 = u86 - 1;

        if u86 == 0 then
            u81();
        end;
    end;

    if not p80.NoBurst then
        burst(p80.Folder, p80.At + v85 * 0.3, v85, u83);
    end;

    patch(p80.Folder, p80.Body, p80.At, v85, u83, gone);

    if p80.Landing then
        local Folder = p80.Folder;
        local Landing = p80.Landing;
        local u87 = p80.PuddleSize or 2.2;
        task.delay((u83 and 0.15 or 0.3) / math.max(TomatoFx.Speed, 0.02), function() -- Line: 377
            -- upvalues: Landing (copy), u83 (copy), UserInputService (ref), u68 (ref), u87 (copy), lump (ref), u2 (ref), TweenService (ref), TomatoFx (ref), Folder (copy), gone (copy)
            local Model = Instance.new("Model");
            Model.Name = "SnowHeap";
            local v88 = CFrame.new(Landing) * CFrame.Angles(0, math.random() * 3.141592653589793 * 2, 0);
            local v89;

            if u83 then
                v89 = 3;
            elseif UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
                v89 = #u68 - 4;
            else
                v89 = #u68;
            end;

            for i, v in u68 do
                if v89 < i then
                    break;
                end;

                local u90 = Vector3.new(v[3], v[4], v[5]) * u87;
                local u91 = lump(u90, u2[i % #u2 + 1]);
                u91.CFrame = v88 * CFrame.new(v[1] * u87, 0.02, v[2] * u87);

                if u83 then
                    u91.Transparency = 1;
                    local Linear = Enum.EasingStyle.Linear;
                    TweenService:Create(u91, TweenInfo.new(0.12 / math.max(TomatoFx.Speed, 0.02), Linear, Enum.EasingDirection.Out), {
                        Transparency = 0
                    }):Play();
                else
                    u91.Size = u90 * 0.2;
                    local Back = Enum.EasingStyle.Back;
                    TweenService:Create(u91, TweenInfo.new(0.22 / math.max(TomatoFx.Speed, 0.02), Back, Enum.EasingDirection.Out), {
                        Size = u90
                    }):Play();
                end;

                u91.Parent = Model;
                task.delay((u83 and 0.8 or 1.2) / math.max(TomatoFx.Speed, 0.02), function() -- Line: 398
                    -- upvalues: u91 (copy), u83 (ref), u90 (copy), TweenService (ref), TomatoFx (ref)
                    if u91.Parent then
                        local v92 = {
                            Transparency = 1
                        };
                        local v93;

                        if u83 then
                            v93 = u90;
                        else
                            v93 = u90 * Vector3.new(1, 0.3, 1);
                        end;

                        v92.Size = v93;
                        local Sine = Enum.EasingStyle.Sine;
                        TweenService:Create(u91, TweenInfo.new(0.5 / math.max(TomatoFx.Speed, 0.02), Sine, Enum.EasingDirection.Out), v92):Play();
                    end;
                end);
            end;

            Model.Parent = Folder;
            task.delay(((u83 and 0.8 or 1.2) + 0.55) / math.max(TomatoFx.Speed, 0.02), function() -- Line: 405
                -- upvalues: Model (copy), gone (ref)
                Model:Destroy();
                gone();
            end);
        end);
    end;

    u86 = u86 - 1;

    if u86 == 0 then
        u81();
    end;
end;

return u1;