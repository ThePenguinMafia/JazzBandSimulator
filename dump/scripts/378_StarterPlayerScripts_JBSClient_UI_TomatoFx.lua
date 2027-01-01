-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local u1 = {
    Art = {
        Wall = "rbxassetid://120491125477529",
        Floor = "rbxassetid://139292054321319",
        Burst = "rbxassetid://137699740149682",
        Drop = "rbxassetid://134820519820071"
    },
    Speed = 1
};
local u2 = { 0.03, 0.03, 0.03, 0.03, 0.035, 0.035, 0.04, 0.04, 0.045, 0.05, 0.16, 0.2, 0.22, 0.24, 0.26 };

function u1.Ready() -- Line: 48
    -- upvalues: u1 (copy)
    for _, v in u1.Art do
        if v == "" or v == "rbxassetid://0" then
            return false;
        end;
    end;

    return true;
end;

local u3 = false;

function u1.Preload() -- Line: 60
    -- upvalues: u3 (ref), u1 (copy), ContentProvider (copy)
    if not u3 then
        local v4 = true;

        for _, v in u1.Art do
            if v == "" or v == "rbxassetid://0" then
                v4 = false;
                break;
            end;
        end;

        if v4 then
            u3 = true;
            local Art = u1.Art;
            task.spawn(function() -- Line: 66
                -- upvalues: ContentProvider (ref), Art (copy)
                pcall(function() -- Line: 67
                    -- upvalues: ContentProvider (ref), Art (ref)
                    ContentProvider:PreloadAsync({
                        Art.Wall,
                        Art.Floor,
                        Art.Burst,
                        Art.Drop
                    });
                end);
            end);
        end;
    end;
end;

local function holder(p5: string, p6, p7: vector) -- Line: 73
    local Part = Instance.new("Part");
    Part.Name = p5;
    Part.Size = p7;
    Part.CFrame = p6;
    Part.Transparency = 1;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    pcall(function() -- Line: 84
        -- upvalues: Part (copy)
        Part.AudioCanCollide = false;
    end);

    return Part;
end;

local function sheet(p8: userdata, p9: any, p10: string, p11: table) -- Line: 93
    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Name = "Splat";
    SurfaceGui.Face = p9;
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize;
    SurfaceGui.CanvasSize = Vector2.new(256, 256);
    SurfaceGui.LightInfluence = p11.Light or 0.7;
    SurfaceGui.ClipsDescendants = true;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Frames";
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = p10;
    ImageLabel.ImageColor3 = p11.Tint or Color3.new(1, 1, 1);
    ImageLabel.ImageRectSize = Vector2.new(256, 256);
    ImageLabel.ImageRectOffset = Vector2.zero;
    ImageLabel.Parent = SurfaceGui;
    SurfaceGui.Parent = p8;

    return ImageLabel;
end;

local function showFrame(p12: userdata, p13: number) -- Line: 114
    p12.ImageRectOffset = Vector2.new(p13 % 4 * 256, p13 // 4 * 256);
end;

local function run(u14: userdata, u15: userdata, p16: boolean, u17: function) -- Line: 120
    -- upvalues: u1 (copy), TweenService (copy), RunService (copy), u2 (copy)
    local math_max_ret = math.max(u1.Speed, 0.02);

    local function finish() -- Line: 122
        -- upvalues: math_max_ret (copy), u15 (copy), TweenService (ref), u14 (copy), u17 (copy)
        task.delay(0.25 / math_max_ret, function() -- Line: 123
            -- upvalues: u15 (ref), TweenService (ref), u14 (ref), math_max_ret (ref), u17 (ref)
            if u15.Parent then
                TweenService:Create(u14, TweenInfo.new(0.5 / math_max_ret), {
                    ImageTransparency = 1
                }):Play();
            end;

            task.delay(0.5 / math_max_ret + 0.05, function() -- Line: 127
                -- upvalues: u15 (ref), u17 (ref)
                u15:Destroy();
                u17();
            end);
        end);
    end;

    if p16 then
        u14.ImageRectOffset = Vector2.new(256, 512);
        u14.ImageTransparency = 1;
        TweenService:Create(u14, TweenInfo.new(0.12), {
            ImageTransparency = 0
        }):Play();
        task.delay(0.6, finish);

        return;
    end;

    local u18 = 0;
    local u19 = 0;
    u14.ImageRectOffset = Vector2.new(0, 0);
    local u20 = nil;
    u20 = RunService.Heartbeat:Connect(function(p21) -- Line: 143
        -- upvalues: u15 (copy), u20 (ref), u19 (ref), math_max_ret (copy), u18 (ref), u2 (ref), u14 (copy), TweenService (ref), u17 (copy)
        if not u15.Parent then
            u20:Disconnect();

            return;
        end;

        u19 = u19 + p21 * math_max_ret;

        while u18 < 15 and u19 >= u2[u18 + 1] do
            u19 = u19 - u2[u18 + 1];
            u18 = u18 + 1;
            local v22 = u18;
            u14.ImageRectOffset = Vector2.new(v22 % 4 * 256, v22 // 4 * 256);
        end;

        if u18 >= 15 then
            u20:Disconnect();
            task.delay(0.25 / math_max_ret, function() -- Line: 123
                -- upvalues: u15 (ref), TweenService (ref), u14 (ref), math_max_ret (ref), u17 (ref)
                if u15.Parent then
                    TweenService:Create(u14, TweenInfo.new(0.5 / math_max_ret), {
                        ImageTransparency = 1
                    }):Play();
                end;

                task.delay(0.5 / math_max_ret + 0.05, function() -- Line: 127
                    -- upvalues: u15 (ref), u17 (ref)
                    u15:Destroy();
                    u17();
                end);
            end);
        end;
    end);
end;

function u1.Scaled(p23: userdata, p24: number) -- Line: 161
    if p24 == 1 then
        return p23;
    end;

    local v25 = {};

    for _, v in p23.Keypoints do
        table.insert(v25, NumberSequenceKeypoint.new(v.Time, v.Value * p24, v.Envelope * p24));
    end;

    return NumberSequence.new(v25);
end;

local function burst(p26: userdata, p27: vector, p28: vector, p29: boolean) -- Line: 174
    -- upvalues: holder (copy), u1 (copy)
    local u30 = holder("TomatoBurst", CFrame.lookAt(p27, p27 + p28), Vector3.new(0.2, 0.2, 0.2));
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = u30;
    u30.Parent = p26;
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Name = "Spray";
    ParticleEmitter.Texture = u1.Art.Burst;
    ParticleEmitter.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4;
    ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.OneShot;
    ParticleEmitter.Enabled = false;
    ParticleEmitter.Rate = 0;
    ParticleEmitter.Lifetime = NumberRange.new(p29 and 0.35 or 0.55);
    ParticleEmitter.Speed = NumberRange.new(0);
    ParticleEmitter.Rotation = NumberRange.new(0, 360);
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 3), NumberSequenceKeypoint.new(1, 4.2) });
    ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.7, 0.1), NumberSequenceKeypoint.new(1, 1) });
    ParticleEmitter.LightInfluence = 0.6;
    ParticleEmitter.ZOffset = 0.8;
    ParticleEmitter.TimeScale = math.clamp(u1.Speed, 0.02, 1);
    ParticleEmitter.Parent = Attachment;
    ParticleEmitter:Emit(1);

    if not p29 then
        local ParticleEmitter2 = Instance.new("ParticleEmitter");
        ParticleEmitter2.Name = "Drops";
        ParticleEmitter2.Texture = u1.Art.Drop;
        ParticleEmitter2.Enabled = false;
        ParticleEmitter2.Rate = 0;
        ParticleEmitter2.EmissionDirection = Enum.NormalId.Front;
        ParticleEmitter2.SpreadAngle = Vector2.new(70, 70);
        ParticleEmitter2.Speed = NumberRange.new(6, 13);
        ParticleEmitter2.Drag = 0.6;
        ParticleEmitter2.Acceleration = Vector3.new(0, -80, 0);
        ParticleEmitter2.Lifetime = NumberRange.new(0.35, 0.7);
        ParticleEmitter2.Orientation = Enum.ParticleOrientation.VelocityParallel;
        ParticleEmitter2.Squash = NumberSequence.new({ NumberSequenceKeypoint.new(0, -0.7), NumberSequenceKeypoint.new(1, -0.2) });
        ParticleEmitter2.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.15, 0.06), NumberSequenceKeypoint.new(1, 0.07, 0.03) });
        ParticleEmitter2.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.8, 0), NumberSequenceKeypoint.new(1, 1) });
        ParticleEmitter2.LightInfluence = 0.6;
        ParticleEmitter2.ZOffset = 0.4;
        ParticleEmitter2.TimeScale = ParticleEmitter.TimeScale;
        ParticleEmitter2.Parent = Attachment;
        ParticleEmitter2:Emit(16);
    end;

    task.delay(1.3 / ParticleEmitter.TimeScale, function() -- Line: 224
        -- upvalues: u30 (copy)
        u30:Destroy();
    end);
end;

function u1.OnChest(p31: userdata?, p32: vector, p33: vector) -- Line: 233
    if p31 then
        p31 = p31:FindFirstChild("UpperTorso") or p31:FindFirstChild("Torso");
    end;

    if not (p31 and p31:IsA("BasePart")) then
        return CFrame.lookAt(p32, p32 + p33), nil;
    end;

    local v34 = p31.CFrame.LookVector * Vector3.new(1, 0, 1);

    if v34.Magnitude > 0.1 then
        p33 = v34.Unit;
    end;

    local v35 = p31.Position + p33 * (p31.Size.Z / 2 + 0.12) + Vector3.new(0, 0.1, 0);
    local CFrame_lookAt_ret = CFrame.lookAt(v35, v35 + p33);
    local CFrame_Angles = CFrame.Angles;
    local math_random_ret = math.random(-12, 12);

    return CFrame_lookAt_ret * CFrame_Angles(0, 0, (math.rad(math_random_ret))), p31;
end;

function u1.StainSize(p36: userdata?) -- Line: 247
    if not p36 then
        return 2.6;
    end;

    local math_min_ret = math.min(p36.Size.X, p36.Size.Y - 0.2);

    return math.clamp(math_min_ret, 0.8, 2.6);
end;

local function stain(p37: userdata, p38: userdata?, p39: vector, p40: vector, p41: table, p42: boolean, p43: function) -- Line: 255
    -- upvalues: u1 (copy), holder (copy), sheet (copy), run (copy)
    local v44, v45 = u1.OnChest(p38, p39, p40);
    local v46 = u1.StainSize(v45);
    local v47 = holder("TomatoStain", v44, (Vector3.new(v46, v46, 0.05)));

    if v45 then
        v47.Anchored = false;
        v47.Massless = true;
        local WeldConstraint = Instance.new("WeldConstraint");
        WeldConstraint.Part0 = v45;
        WeldConstraint.Part1 = v47;
        WeldConstraint.Parent = v47;
    end;

    local v48 = sheet(v47, Enum.NormalId.Front, p41.Wall, p41);
    v47.Parent = p37;
    run(v48, v47, p42, p43);
end;

local function puddle(u49: userdata, u50: vector, u51: number, u52: table, u53: boolean, u54: function) -- Line: 273
    -- upvalues: u1 (copy), holder (copy), sheet (copy), run (copy)
    task.delay((u53 and 0.15 or 0.3) / math.max(u1.Speed, 0.02), function() -- Line: 274
        -- upvalues: u50 (copy), holder (ref), u51 (copy), sheet (ref), u52 (copy), u49 (copy), run (ref), u53 (copy), u54 (copy)
        local v55 = holder("TomatoPuddle", CFrame.new(u50 + Vector3.new(0, 0.03, 0)) * CFrame.Angles(0, math.random() * 3.141592653589793 * 2, 0), (Vector3.new(u51, 0.05, u51)));
        local v56 = sheet(v55, Enum.NormalId.Top, u52.Floor, u52);
        v55.Parent = u49;
        run(v56, v55, u53, u54);
    end);
end;

function u1.Play(p57: table, u58: function) -- Line: 298
    -- upvalues: u1 (copy), burst (copy), stain (copy), holder (copy), sheet (copy), run (copy)
    local u59 = p57.Reduced == true;
    local v60 = p57.Toward * Vector3.new(1, 0.25, 1);
    local v61 = v60.Magnitude <= 0.05 and Vector3.new(0, 0, 1) or v60.Unit;
    local u62 = 1;

    local function gone() -- Line: 303
        -- upvalues: u62 (ref), u58 (copy)
        u62 = u62 - 1;

        if u62 == 0 then
            u58();
        end;
    end;

    local u63 = p57.Art or u1.Art;

    if not p57.Art then
        u1.Preload();
    end;

    local v64 = p57.Burst or burst;

    if not p57.NoBurst then
        v64(p57.Folder, p57.At + v61 * 0.3, v61, u59);
    end;

    u62 = u62 + 1;
    stain(p57.Folder, p57.Body, p57.At, v61, u63, u59, gone);

    if p57.Landing then
        u62 = u62 + 1;
        local Folder = p57.Folder;
        local Landing = p57.Landing;
        local u65 = (p57.PuddleSize or 2.2) * 1.5;
        task.delay((u59 and 0.15 or 0.3) / math.max(u1.Speed, 0.02), function() -- Line: 274
            -- upvalues: Landing (copy), holder (ref), u65 (copy), sheet (ref), u63 (copy), Folder (copy), run (ref), u59 (copy), gone (copy)
            local v66 = holder("TomatoPuddle", CFrame.new(Landing + Vector3.new(0, 0.03, 0)) * CFrame.Angles(0, math.random() * 3.141592653589793 * 2, 0), (Vector3.new(u65, 0.05, u65)));
            local v67 = sheet(v66, Enum.NormalId.Top, u63.Floor, u63);
            v66.Parent = Folder;
            run(v67, v66, u59, gone);
        end);
    end;

    u62 = u62 - 1;

    if u62 == 0 then
        u58();
    end;
end;

return u1;