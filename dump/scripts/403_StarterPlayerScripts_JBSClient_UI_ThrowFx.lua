-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local ThrowModels = require(script.Parent:WaitForChild("ThrowModels"));
local u1 = {};
local math_rad = math.rad;
local math_sin = math.sin;
local math_cos = math.cos;
local math_exp = math.exp;
local CFrame_Angles_ret = CFrame.Angles(0, 3.141592653589793, 0);
local Color3_fromRGB_ret = Color3.fromRGB(255, 204, 92);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 240, 190);
local u2 = {
    Color3.fromRGB(176, 34, 62),
    Color3.fromRGB(246, 188, 62),
    Color3.fromRGB(255, 240, 208),
    Color3.fromRGB(44, 178, 162),
    Color3.fromRGB(240, 92, 128)
};
local u3 = { Color3.fromRGB(196, 112, 84), Color3.fromRGB(226, 172, 142), Color3.fromRGB(168, 84, 62) };
local Angles = ThrowModels.Angles;

local function angle(p4, p5, p6) -- Line: 51
    -- upvalues: Angles (copy), math_rad (copy)
    if Angles[p4] then
        p6 = Angles[p4][p5] or p6;
    end;

    return math_rad(p6);
end;

local u7 = {};
local u8 = false;
local Vector3_new = Vector3.new;
local Random_new_ret = Random.new();

local function A(p9, p10, p11) -- Line: 62
    return CFrame.Angles(p9 or 0, p10 or 0, p11 or 0);
end;

local function seg(p12, p13, p14) -- Line: 65
    return math.clamp((p12 - p13) / (p14 - p13), 0, 1);
end;

local function out(p15) -- Line: 68
    return 1 - (1 - p15) ^ 3;
end;

local function back(p16) -- Line: 71
    local v17 = p16 - 1;

    return 1 + 2.2 * v17 * v17 * v17 + 1.2 * v17 * v17;
end;

local function bump(p18) -- Line: 75
    -- upvalues: math_sin (copy)
    return math_sin(3.141592653589793 * math.clamp(p18, 0, 1));
end;

function u1.FallAt(p19, p20, p21, p22, p23) -- Line: 84
    -- upvalues: math_sin (copy), Vector3_new (copy)
    local v24 = p22 <= 0 and 1 or math.clamp(p21 / p22, 0, 1);
    local v25;

    if p22 < p21 then
        local math_clamp_ret = math.clamp((p21 - p22 - 0) / 0.16, 0, 1);
        v25 = 0.12 * p23 * math_sin(3.141592653589793 * math.clamp(math_clamp_ret, 0, 1));
    else
        v25 = 0;
    end;

    local math_min_ret = math.min(1, v24 * 2);
    local v26 = 0.33 * p23 * math_sin(3.141592653589793 * math.clamp(math_min_ret, 0, 1));

    return Vector3_new(p19.X + (p20.X - p19.X) * v24, p19.Y + (p20.Y - p19.Y) * v24 + (p23 * 4 * v24 * (1 - v24) + v25), p19.Z + (p20.Z - p19.Z) * v24 + v26), v24;
end;

local function localOf(p27, p28) -- Line: 94
    return p27.Frame:PointToObjectSpace(p28);
end;

local function torsoOf(p29) -- Line: 98
    if p29 then
        p29 = p29:FindFirstChild("UpperTorso") or p29:FindFirstChild("Torso");
    end;

    if p29 and p29:IsA("BasePart") then
        return p29;
    end;

    return nil;
end;

local function depth(u30, p31) -- Line: 104
    local CFrame2 = p31.CFrame;
    local v32 = p31.Size / 2;

    local function along(p33) -- Line: 106
        -- upvalues: u30 (copy)
        local Z = u30.Frame:VectorToObjectSpace(p33).Z;

        return math.abs(Z);
    end;

    local Z = u30.Frame:VectorToObjectSpace(CFrame2.RightVector).Z;
    local v34 = math.abs(Z) * v32.X;
    local Z2 = u30.Frame:VectorToObjectSpace(CFrame2.UpVector).Z;
    local v35 = v34 + math.abs(Z2) * v32.Y;
    local Z3 = u30.Frame:VectorToObjectSpace(CFrame2.LookVector).Z;

    return v35 + math.abs(Z3) * v32.Z;
end;

local function shoulder(p36) -- Line: 116
    -- upvalues: Vector3_new (copy), depth (copy)
    local Body = p36.Body;

    if Body then
        Body = Body:FindFirstChild("UpperTorso") or Body:FindFirstChild("Torso");
    end;

    if not (Body and Body:IsA("BasePart")) then
        Body = nil;
    end;

    if not Body then
        return Vector3_new(0.8 * p36.Side, p36.Seated and 3.2 or 3.95, 0.5);
    end;

    local v37 = p36.Frame:PointToObjectSpace(Body.Position);
    local v38 = Body.Size / 2;
    local v39 = p36.Chair == "PIANO" and 0.5 or math.min(1.05, v38.X * 0.8);

    return Vector3_new(v37.X + v39 * p36.Side, v37.Y + math.min(0.75, v38.Y * 0.8), v37.Z + depth(p36, Body));
end;

local function headPoint(p40) -- Line: 130
    -- upvalues: Vector3_new (copy)
    local v41 = p40.Body and p40.Body:FindFirstChild("Head");

    if not (v41 and v41:IsA("BasePart")) then
        return Vector3_new(0, p40.Seated and 3.9 or 4.7, 0.6);
    end;

    local v42 = p40.Frame:PointToObjectSpace(v41.Position);

    return Vector3_new(v42.X, v42.Y, v42.Z + 0.6);
end;

local function floorSpot(p43) -- Line: 141
    -- upvalues: Random_new_ret (copy), Vector3_new (copy)
    local v44 = ((p43.Chair == "ACCESSORY" and 3.3 or 3) + (p43.Act.Aside or 0) + Random_new_ret:NextNumber(-0.05, 0.3)) * p43.Side;
    local v45 = -1 + Random_new_ret:NextNumber(-0.25, 0.25);
    local v46 = 0;
    local v47 = p43.Floor and p43.Floor(p43.Frame * Vector3_new(v44, 1, v45));

    if v47 then
        local Y = p43.Frame:PointToObjectSpace(v47).Y;
        v46 = math.clamp(Y, -1, 2.5);
    end;

    return Vector3_new(v44, v46, v45);
end;

local function fall(p48, p49, p50, p51, p52) -- Line: 154
    -- upvalues: Vector3_new (copy), u1 (copy)
    local v53 = p48.Rest + Vector3_new(0, p52, 0);

    if not p48.Plain then
        return u1.FallAt(p48.Hit, v53, p49, p50, p51);
    end;

    local math_clamp_ret = math.clamp(p49 / p50, 0, 1);

    return u1.FallAt(p48.Hit, v53, p50 * math_clamp_ret * math_clamp_ret, p50, 0);
end;

local function put(p54, p55, p56, p57, p58) -- Line: 165
    -- upvalues: CFrame_Angles_ret (copy)
    local v59 = (p58 or Vector3.new(1, 1, 1)) * p54.Scale;
    p54.At = p55;
    p54.Built.Pose(p54.Frame * CFrame.new(p55) * p56 * CFrame_Angles_ret * CFrame.new(-p54.Act.Mid * v59), p57, v59);
end;

local function see(p60, p61) -- Line: 171
    if p60.Transparency ~= p61 then
        p60.Transparency = p61;
    end;
end;

local function addBit(p62, p63, p64) -- Line: 181
    -- upvalues: Random_new_ret (copy)
    if not p63 then
        return;
    end;

    p63.Parent = p62.Built.Model;
    local v65 = Random_new_ret:NextNumber(0, 6.283185307179586);
    p64.Part = p63;
    p64.Phase = v65;
    table.insert(p62.Bits, p64);
end;

local function moveBits(p66, p67, p68) -- Line: 189
    -- upvalues: math_exp (copy), math_sin (copy), Vector3_new (copy), CFrame_Angles_ret (copy)
    for _, v in p66.Bits do
        local v69 = p67 - v.Born;

        if v69 < 0 then
            local Part = v.Part;

            if Part.Transparency ~= 1 then
                Part.Transparency = 1;
            end;
        else
            local v70 = 0;
            local v71, v72;

            if v.Landed then
                v71 = v.Stop;
                v72 = v.Landed;
                v70 = v69 - v.Landed;
            else
                local v73 = 1 - math_exp(-(v.Drag or 5) * v69);
                local v74 = (v.Swing or 0) * (math_sin(5.5 * v69 + v.Phase) - math_sin(v.Phase));
                v71 = v.From + v.Out * v73 + Vector3_new(v74, -(v.Fall or 0) * v69 - (v.Drop or 0) * v69 * v69, 0);
                local v75;

                if v.Ground then
                    v75 = v.Ground + (v.Lie or 0);
                else
                    v75 = nil;
                end;

                if v75 and v71.Y <= v75 then
                    v71 = Vector3_new(v71.X, v75, v71.Z);
                    v.Landed = v69;
                    v.Stop = v71;
                    v72 = v69;
                else
                    v72 = v69;
                end;
            end;

            v.Part.CFrame = p66.Frame * CFrame.new(v71) * v.Turn(v72, v.Phase, v70) * CFrame_Angles_ret;
            local Part = v.Part;
            local v76;

            if v.Life then
                local v77 = v.Life - 0.25;
                v76 = math.clamp((v69 - v77) / (v.Life - v77), 0, 1);
            else
                v76 = 0;
            end;

            local math_max_ret = math.max(p68, v76);

            if Part.Transparency ~= math_max_ret then
                Part.Transparency = math_max_ret;
            end;
        end;
    end;
end;

local function count(p78, p79) -- Line: 216
    -- upvalues: u7 (copy)
    local v80 = p78.Def.Bits or 0;

    if p78.Small then
        v80 = v80 * 0.65;
    end;

    if #u7 > 4 then
        v80 = v80 * 0.5;
    end;

    local math_floor_ret = math.floor(v80 + 0.5);

    return math.max(p79 or 2, math_floor_ret);
end;

local function glints(p81, p82, p83) -- Line: 228
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy)
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Name = "Glint";
    ParticleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds";
    ParticleEmitter.Color = ColorSequence.new(Color3_fromRGB_ret2, Color3_fromRGB_ret);
    ParticleEmitter.LightEmission = 0.7;
    ParticleEmitter.LightInfluence = 0.2;
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.3, 0.34), NumberSequenceKeypoint.new(1, 0) });
    ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 0.6) });
    ParticleEmitter.Lifetime = NumberRange.new(0.28, 0.45);
    ParticleEmitter.Speed = NumberRange.new(0.2, 0.7);
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180);
    local NumberRange_new_ret = NumberRange.new(0, 90);
    local NumberRange_new_ret2 = NumberRange.new(-60, 60);
    ParticleEmitter.Rotation = NumberRange_new_ret;
    ParticleEmitter.RotSpeed = NumberRange_new_ret2;
    ParticleEmitter.ZOffset = 0.6;
    ParticleEmitter.Rate = p83;
    ParticleEmitter.Parent = p82;
    p81.Glints = ParticleEmitter;
end;

local u84 = {};
u84.Rose = {
    Mid = Vector3.new(0, 0, 0),
    Seat = true,
    Steady = true,
    Lie = 1.3264502315156905,
    Rest = 0.45,

    Fly = function(p85, p86) -- Line: 275, Name: Fly
        -- upvalues: u84 (copy), CFrame_Angles_ret (copy)
        local v87 = p85.Plain and 0 or 6.283185307179586;
        local v88 = CFrame.Angles(0, p85.Yaw or 0, 0) * CFrame.Angles(p86 * (v87 + u84.Rose.Lie) or 0, 0, 0);

        return p85.Frame.Rotation:Inverse() * v88 * CFrame_Angles_ret;
    end,

    Land = function(p89) -- Line: 281, Name: Land
        -- upvalues: u84 (copy)
        return p89.To, u84.Rose.Fly(p89, 1);
    end
};
local CFrame_Angles_ret2 = CFrame.Angles(0.9075712110370514, 0, 0);
u84.Cash = {
    Mid = Vector3.new(0, 0, 0),
    Chest = true,
    Falls = true,
    Thick = 0.35,
    FallT = 0.4,
    Floor = 0.45,

    Fly = function(p90, p91) -- Line: 296, Name: Fly
        -- upvalues: CFrame_Angles_ret2 (copy)
        return CFrame.Angles(0, 0, -0.24434609527920614 * p91 or 0) * CFrame_Angles_ret2 * CFrame.Angles(-5.026548245743669 * (1 - p91) or 0, 0.8726646259971648 * (1 - p91) or 0, 0);
    end,

    Begin = function(p92) -- Line: 299, Name: Begin
        -- upvalues: u7 (copy), ThrowModels (copy), Random_new_ret (copy), Vector3_new (copy), math_sin (copy)
        local v93 = p92.Def.Bits or 0;

        if p92.Small then
            v93 = v93 * 0.65;
        end;

        if #u7 > 4 then
            v93 = v93 * 0.5;
        end;

        local math_floor_ret = math.floor(v93 + 0.5);
        local math_max_ret = math.max(4, math_floor_ret);

        for i = 1, math_max_ret do
            local v94 = ThrowModels.Bit("CashStack", "Bill", p92.Scale);
            local u95 = i % 2 == 0 and 1 or -1;
            local u96 = Random_new_ret:NextNumber(0.35, 0.95);
            local u97 = Random_new_ret:NextNumber(-0.6, 0.6);
            local v104 = {
                Born = 0.02,
                Drop = 1.1,
                Swing = 0.16,
                Drag = 6,
                From = p92.To + Vector3_new(0, (i / math_max_ret - 0.5) * 0.4, 0.15 + (i / math_max_ret - 0.5) * 0.3),
                Out = Vector3_new(0.2 + ((i - 0.5) / math_max_ret * 2 - 1) * 1.15, Random_new_ret:NextNumber(0.35, 1), u95 * 0.2 + 0.45),
                Fall = Random_new_ret:NextNumber(1.25, 1.75),
                Ground = p92.Rest.Y,
                Lie = 0.05 * p92.Scale,

                Turn = function(p98, p99, p100) -- Line: 311, Name: Turn
                    -- upvalues: u97 (copy), u95 (copy), math_sin (ref), u96 (copy)
                    local math_min_ret = math.min(1, p98 * 6);
                    local v101 = math_sin(4.6 * p98 + p99) * 0.5235987755982988 * math_min_ret + -0.24434609527920614;
                    local CFrame_Angles_ret3 = CFrame.Angles(0, (u97 + u95 * 1.1 * p98) * math_min_ret or 0, v101 or 0);
                    local v102 = 0.9075712110370514 + (u96 - 0.9 + math_sin(6.2 * p98 + p99) * 0.55) * math_min_ret;
                    local v103 = CFrame_Angles_ret3 * CFrame.Angles(v102 or 0, 0, 0);

                    if p100 > 0 then
                        return v103:Lerp(CFrame.Angles(0, u97 + u95 * 1.1 * p98 or 0, 0), 1 - (1 - math.clamp((p100 - 0) / 0.15, 0, 1)) ^ 3);
                    end;

                    return v103;
                end
            };
            local v105;

            if v94 then
                v94.Parent = p92.Built.Model;
                local v106 = Random_new_ret:NextNumber(0, 6.283185307179586);
                v104.Part = v94;
                v104.Phase = v106;
                table.insert(p92.Bits, v104);
                v105 = i;
            else
                v105 = i;
            end;
        end;
    end,

    Land = function(p107, p108) -- Line: 320, Name: Land
        -- upvalues: math_sin (copy), fall (copy), u84 (copy), CFrame_Angles_ret2 (copy)
        local math_clamp_ret = math.clamp((p108 - 0.08) / 0.42, 0, 1);
        local math_clamp_ret2 = math.clamp((p108 - 0) / 0.12, 0, 1);
        local v109 = 1 + 0.1 * math_sin(3.141592653589793 * math.clamp(math_clamp_ret2, 0, 1));
        local v110 = math_clamp_ret > 0 and {
            BandA = CFrame.new(-0.9 * (1 - (1 - math_clamp_ret) ^ 3), 0.5 * (1 - (1 - math_clamp_ret) ^ 3) - 1.1 * math_clamp_ret * math_clamp_ret, -0.5 * (1 - (1 - math_clamp_ret) ^ 3)) * CFrame.Angles(-2.4 * math_clamp_ret or 0, 0, 2.2 * math_clamp_ret or 0),
            BandB = CFrame.new(0.9 * (1 - (1 - math_clamp_ret) ^ 3), 0.7 * (1 - (1 - math_clamp_ret) ^ 3) - 1.2 * math_clamp_ret * math_clamp_ret, 0.4 * (1 - (1 - math_clamp_ret) ^ 3)) * CFrame.Angles(2.2 * math_clamp_ret or 0, 0, -2 * math_clamp_ret or 0)
        } or nil;
        local v111, v112 = fall(p107, p108 - 0.1, u84.Cash.FallT, 0.8, 0.23 * p107.Scale);

        return v111, (CFrame.Angles(0, 0, -0.24434609527920614) * CFrame_Angles_ret2):Lerp(CFrame.Angles(0, 0.4363323129985824 * p107.Side or 0, 0), 1 - (1 - v112) ^ 3), v110, Vector3.new(1, 1, 1) * v109, {
            BandA = math.clamp((math_clamp_ret - 0.5) / 0.5, 0, 1),
            BandB = math.clamp((math_clamp_ret - 0.5) / 0.5, 0, 1)
        };
    end
};

local function starAt(p113, p114) -- Line: 340
    -- upvalues: Vector3_new (copy)
    return p113.Hit + Vector3_new(0, 1.4 * (1 - (1 - math.clamp((p114 - 0.12) / (p113.Impact + p113.Fade - 0.12), 0, 1)) ^ 2.4), 0);
end;

u84.Star = {
    Mid = Vector3.new(0, 0.065, 0),
    Head = true,
    Thick = 0.25,

    Start = function(p115) -- Line: 347, Name: Start
        -- upvalues: glints (copy)
        glints(p115, p115.Built.Parts.Star, p115.Small and 10 or 16);
    end,

    Fly = function(p116, p117) -- Line: 350, Name: Fly
        -- upvalues: math_sin (copy)
        local v118 = math_sin(9.42477796076938 * p117) * 0.4886921905584123;

        return CFrame.Angles(0, v118 or 0, 0) * CFrame.Angles(0, 0, 9.42477796076938 * (1 - p117) or 0);
    end,

    Begin = function(p119) -- Line: 353, Name: Begin
        -- upvalues: u7 (copy), Random_new_ret (copy), ThrowModels (copy), math_cos (copy), math_sin (copy), Vector3_new (copy), A (copy)
        if p119.Plain then
            return;
        end;

        if p119.Glints then
            p119.Glints.Rate = 3;
        end;

        local v120 = p119.Def.Bits or 0;

        if p119.Small then
            v120 = v120 * 0.65;
        end;

        if #u7 > 4 then
            v120 = v120 * 0.5;
        end;

        local math_floor_ret = math.floor(v120 + 0.5);
        local math_max_ret = math.max(3, math_floor_ret);

        for i = 1, math_max_ret do
            local v121 = 0.6981317007977318 + 6.283185307179586 * (i - 1) / math_max_ret + Random_new_ret:NextNumber(-0.2, 0.2);
            local u122 = i % 2 == 0 and 5 or -5;
            local v123 = ThrowModels.Bit("GoldenStar", "Star", 0.26 * p119.Scale);
            local v125 = {
                Born = 0.06,
                Life = 0.8,
                Fall = 0.25,
                Drag = 7,
                From = p119.To,
                Out = Vector3_new(math_cos(v121) * 1.35, math_sin(v121) * 1.25, 0.2),

                Turn = function(p124) -- Line: 366, Name: Turn
                    -- upvalues: A (ref), u122 (copy)
                    return A(0, 0, u122 * p124);
                end
            };
            local v126;

            if v123 then
                v123.Parent = p119.Built.Model;
                local v127 = Random_new_ret:NextNumber(0, 6.283185307179586);
                v125.Part = v123;
                v125.Phase = v127;
                table.insert(p119.Bits, v125);
                v126 = i;
            else
                v126 = i;
            end;
        end;
    end,

    Land = function(p128, p129) -- Line: 372, Name: Land
        -- upvalues: math_sin (copy), Vector3_new (copy)
        if p128.Glints and p128.Impact <= p129 then
            p128.Glints.Rate = 0;
        end;

        local math_clamp_ret = math.clamp((p129 - 0) / 0.12, 0, 1);
        local v130 = math_sin(3.141592653589793 * math.clamp(math_clamp_ret, 0, 1));
        local math_max_ret = math.max(0, p129 - 0.12);
        local v131 = p128.Hit + Vector3_new(0, 1.4 * (1 - (1 - math.clamp((p129 - 0.12) / (p128.Impact + p128.Fade - 0.12), 0, 1)) ^ 2.4), 0) + Vector3_new(0, 0, 0.12 * v130);
        local v132 = math_sin(math_max_ret * 2.4) * 0.3141592653589793;

        return v131, CFrame.Angles(0, v132 or 0, 0) * CFrame.Angles(0, 0, math_max_ret * -0.9 or 0), nil, Vector3_new(1 + 0.1 * v130, 1 - 0.15 * v130, 1);
    end,

    Plain = function(p133, p134) -- Line: 381, Name: Plain
        -- upvalues: Vector3_new (copy), u84 (copy)
        return p133.Hit + Vector3_new(0, 1.4 * (1 - (1 - math.clamp((p134 - 0.12) / (p133.Impact + p133.Fade - 0.12), 0, 1)) ^ 2.4), 0), u84.Star.Fly(p133, 1);
    end
};
local u135 = math_rad(Angles.ConfettiBomb and (Angles.ConfettiBomb.LidOpen or 112) or 112);
u84.Confetti = {
    Mid = Vector3.new(0, 0.02, 0),
    Head = true,
    Falls = true,
    Thick = 0.55,
    FallT = 0.42,
    Floor = 0.65,

    Lid = function(p136) -- Line: 397, Name: Lid
        -- upvalues: u135 (copy)
        local v137 = {};
        local v138 = math.clamp((p136 - -0.07) / 0.22, 0, 1) - 1;
        v137.Lid = CFrame.Angles(u135 * (1 + 2.2 * v138 * v138 * v138 + 1.2 * v138 * v138) or 0, 0, 0);

        return v137;
    end,

    Fly = function(p139, p140) -- Line: 400, Name: Fly
        -- upvalues: math_sin (copy), u84 (copy)
        local v141 = math_sin(6.283185307179586 * p140) * 0.4537856055185257;

        return CFrame.Angles(0.3839724354387525 * p140 or 0, -0.9599310885968813 * (1 - p140) or 0, v141 or 0), u84.Confetti.Lid((p140 - 1) * p139.Flight);
    end,

    Begin = function(p142) -- Line: 403, Name: Begin
        -- upvalues: u7 (copy), ThrowModels (copy), u2 (copy), Random_new_ret (copy), math_cos (copy), math_sin (copy), Vector3_new (copy), A (copy)
        local v143 = p142.Def.Bits or 0;

        if p142.Small then
            v143 = v143 * 0.65;
        end;

        if #u7 > 4 then
            v143 = v143 * 0.5;
        end;

        local math_floor_ret = math.floor(v143 + 0.5);
        local math_max_ret = math.max(6, math_floor_ret);

        for i = 1, math_max_ret do
            local v144 = ThrowModels.Bit("ConfettiBomb", i % 3 == 0 and "Curl" or "Flat", 1.75 * p142.Scale);

            if v144 then
                v144.Color = u2[(i - 1) % #u2 + 1];
            end;

            local v145 = 6.283185307179586 * i / math_max_ret * 2.4;
            local v146 = 0.55 + 1.05 * (i * 7 % math_max_ret) / math_max_ret;
            local u147 = Random_new_ret:NextNumber(-7, 7);
            local u148 = Random_new_ret:NextNumber(-5, 5);
            local u149 = Random_new_ret:NextNumber(-6, 6);
            local v152 = {
                Born = 0.02,
                Swing = 0.14,
                Drag = 6.5,
                Life = Random_new_ret:NextNumber(0.8, 1.35),
                From = p142.To + Vector3.new(0, 0.25, 0.1),
                Out = Vector3_new(math_cos(v145) * v146, 0.8 + Random_new_ret:NextNumber(0, 0.8), 0.35 + math_sin(v145) * v146 * 0.4),
                Fall = Random_new_ret:NextNumber(1, 1.7),

                Turn = function(p150, p151) -- Line: 417, Name: Turn
                    -- upvalues: A (ref), u147 (copy), u148 (copy), u149 (copy)
                    return A(p151 + u147 * p150, u148 * p150, p151 + u149 * p150);
                end
            };
            local v153;

            if v144 then
                v144.Parent = p142.Built.Model;
                local v154 = Random_new_ret:NextNumber(0, 6.283185307179586);
                v152.Part = v144;
                v152.Phase = v154;
                table.insert(p142.Bits, v152);
                v153 = i;
            else
                v153 = i;
            end;
        end;
    end,

    Land = function(p155, p156) -- Line: 423, Name: Land
        -- upvalues: math_sin (copy), fall (copy), u84 (copy), Vector3_new (copy)
        local math_clamp_ret = math.clamp((p156 - 0) / 0.22, 0, 1);
        local v157 = math_sin(3.141592653589793 * math.clamp(math_clamp_ret, 0, 1));
        local v158, v159 = fall(p155, p156 - 0.2, u84.Confetti.FallT, 0.7, 0.52 * p155.Scale);
        local v160 = 1 - (1 - v159) ^ 3;
        local CFrame_Angles_ret3 = CFrame.Angles(0.3839724354387525 * (1 - v160) or 0, 0.5235987755982988 * p155.Side * v160 or 0, -0.10471975511965978 * v157 - 1.5707963267948966 * p155.Side * v160 or 0);

        return v158 + Vector3_new(0, -0.2 * v157, 0), CFrame_Angles_ret3, u84.Confetti.Lid(p156), Vector3_new(1 + 0.08 * v157, 1 - 0.12 * v157, 1 + 0.08 * v157);
    end
};
local CFrame_Angles_ret3 = CFrame.Angles(1.5707963267948966, 0, 0);
local u161 = Angles.BananaPeel or {
    PeelA = -18,
    PeelB = 70,
    PeelC = 166,
    PeelD = 252
};

local function peels(p162) -- Line: 437
    -- upvalues: u161 (copy), math_rad (copy), math_cos (copy), math_sin (copy), Vector3_new (copy)
    local v163 = {};

    for i, v in u161 do
        local v164 = Vector3_new(-math_cos((math_rad(v))), 0, (math_sin((math_rad(v)))));
        v163[i] = CFrame.fromAxisAngle(v164:Cross(Vector3.new(0, 1, 0)), p162(v));
    end;

    return v163;
end;

u84.Banana = {
    Mid = Vector3.new(0, 0.3, 0),
    Chest = true,
    Falls = true,
    FallT = 0.34,
    Floor = 0.4,

    Fly = function(p165, u166) -- Line: 451, Name: Fly
        -- upvalues: CFrame_Angles_ret3 (copy), math_sin (copy), peels (copy)
        local v167 = CFrame.Angles(0, 0, 0.8726646259971648 * (1 - u166) or 0) * CFrame_Angles_ret3;
        local v168 = math_sin(6.283185307179586 * u166) * 1.2217304763960306 * (1 - u166);

        return v167 * CFrame.Angles(-8.168140899333462 * (1 - u166) or 0, 0, v168 or 0), peels(function(p169) -- Line: 452
            -- upvalues: u166 (copy), math_sin (ref)
            return math_sin(u166 * 17 + p169) * 0.3141592653589793;
        end);
    end,

    Land = function(p170, p171) -- Line: 456, Name: Land
        -- upvalues: math_sin (copy), u84 (copy), u1 (copy), math_exp (copy), CFrame_Angles_ret3 (copy), peels (copy), Vector3_new (copy)
        local u172;

        if p171 < 0.16 then
            local math_clamp_ret = math.clamp((p171 - 0) / 0.2, 0, 1);
            u172 = math_sin(3.141592653589793 * math.clamp(math_clamp_ret, 0, 1));
        else
            local math_clamp_ret = math.clamp((p171 - 0) / 0.2, 0, 1);
            u172 = math_sin(3.141592653589793 * math.clamp(math_clamp_ret, 0, 1)) * (1 - math.clamp((p171 - 0.16) / 0.04000000000000001, 0, 1));
        end;

        local v173 = p171 - 0.15;
        local FallT = u84.Banana.FallT;
        local v174 = p170.Rest + Vector3.new(0, 0.3, 0);
        local v175, u176;

        if p170.Plain then
            local math_clamp_ret = math.clamp(v173 / FallT, 0, 1);
            v175, u176 = u1.FallAt(p170.Hit, v174, FallT * math_clamp_ret * math_clamp_ret, FallT, 0);
        else
            v175, u176 = u1.FallAt(p170.Hit, v174, v173, FallT, 0.9);
        end;

        local v177 = p171 - 0.49;
        local u178 = v177 <= 0 and 0 or math_exp(-7 * v177) * 0.29670597283903605 * math_sin(26 * v177);
        local v179 = CFrame_Angles_ret3:Lerp(CFrame.Angles(0.24434609527920614, 0, 0), 1 - (1 - u176) ^ 3);

        return v175, CFrame.Angles(0, 0, u178 * 0.5 or 0) * v179 * CFrame.Angles(0, 2.443460952792061 * u176 or 0, 0), peels(function(p180) -- Line: 462
            -- upvalues: u172 (copy), u176 (copy), math_sin (ref), u178 (copy)
            return -0.20943951023931956 * u172 + 0.4537856055185257 * math_sin(3.141592653589793 * math.clamp(u176, 0, 1)) + u178 * (p180 % 2 == 0 and 1 or -1);
        end), Vector3_new(1 + 0.12 * u172, 1 - 0.45 * u172, 1 + 0.12 * u172);
    end
};
local u181 = -math_rad(Angles.FoldingChair and (Angles.FoldingChair.FoldRear or -46) or -46);
local u182 = -math_rad(Angles.FoldingChair and Angles.FoldingChair.FoldSeat or -101);

local function folded(p183) -- Line: 470
    -- upvalues: u181 (copy), u182 (copy)
    return {
        Rear = CFrame.Angles(u181 * p183 or 0, 0, 0),
        Seat = CFrame.Angles(u182 * p183 or 0, 0, 0)
    };
end;

u84.Chair = {
    Mid = Vector3.new(0, 1, 0),
    Chest = true,
    Falls = true,
    Aside = 0.35,
    FallT = 0.42,
    Floor = 1,

    Fly = function(p184, p185) -- Line: 483, Name: Fly
        -- upvalues: u181 (copy), u182 (copy)
        local v186 = CFrame.Angles(0, 0.4188790204786391, 0.2792526803190927 * p185 or 0) * CFrame.Angles(-9.42477796076938 * (1 - p185) ^ 1.15 or 0, 0, 0);
        local v187 = math.clamp((p185 - 0.6) / 0.21999999999999997, 0, 1) - 1;
        local v188 = 1 - (1 + 2.2 * v187 * v187 * v187 + 1.2 * v187 * v187);

        return v186, {
            Rear = CFrame.Angles(u181 * v188 or 0, 0, 0),
            Seat = CFrame.Angles(u182 * v188 or 0, 0, 0)
        };
    end,

    Land = function(p189, p190) -- Line: 486, Name: Land
        -- upvalues: fall (copy), u84 (copy), math_sin (copy), Vector3_new (copy), u181 (copy), u182 (copy)
        local v191 = fall(p189, p190 - 0.07, u84.Chair.FallT, 1, 0.494 * p189.Scale);
        local v192 = 1 - (1 - math.clamp((p190 - 0.24) / 0.18, 0, 1)) ^ 3;
        local math_clamp_ret = math.clamp((p190 - 0) / 0.14, 0, 1);
        local v193 = math_sin(3.141592653589793 * math.clamp(math_clamp_ret, 0, 1));
        local v194 = 1 - (1 - math.clamp((p190 - 0.22) / 0.28, 0, 1)) ^ 3;

        return v191 + Vector3_new(0, 0, 0.15 * v193), CFrame.Angles(0, 0.4188790204786391 * (1 - v194) or 0, 0.2792526803190927 + -1.8151424220741028 * v194 or 0) * CFrame.Angles(-0.4537856055185257 * v193 or 0, 0, 0), {
            Rear = CFrame.Angles(u181 * v192 or 0, 0, 0),
            Seat = CFrame.Angles(u182 * v192 or 0, 0, 0)
        }, Vector3.new(1, 1, 1) * (1 + 0.06 * v193);
    end
};

local function bend(p195, p196, p197, p198) -- Line: 496
    local Pivots = p195.Pivots;
    local Scale = p195.Scale;
    local CFrame_Angles_ret4 = CFrame.Angles(0, 0, -p196 or 0);
    local v199 = (Pivots.Strap - Pivots.Toe) * Scale;

    return {
        Toe = CFrame_Angles_ret4,
        Heel = CFrame.Angles(0, 0, p197 or 0),
        Strap = CFrame.new(CFrame_Angles_ret4 * v199 - v199) * CFrame.Angles(0, 0, -p196 * 0.5 + p198 or 0)
    };
end;

u84.FlipFlop = {
    Mid = Vector3.new(0, 0.12, 0),
    Chest = true,
    Falls = true,
    FallT = 0.36,
    Floor = 0.35,

    Fly = function(p200, p201) -- Line: 514, Name: Fly
        -- upvalues: math_sin (copy), CFrame_Angles_ret3 (copy), bend (copy)
        local v202 = math_sin(p201 * 20);

        return CFrame.Angles(0, 0, 0.6632251157578453) * CFrame_Angles_ret3 * CFrame.Angles(0, 0, -12.566370614359172 * (1 - p201) or 0), bend(p200, v202 * 0.2617993877991494, math_sin(p201 * 20 + 0.8) * -0.17453292519943295, math_sin(p201 * 20 + 1.6) * 0.12217304763960307);
    end,

    Land = function(p203, p204) -- Line: 518, Name: Land
        -- upvalues: math_exp (copy), math_cos (copy), u84 (copy), u1 (copy), CFrame_Angles_ret3 (copy), bend (copy), math_sin (copy)
        local v205 = math_exp(-8 * p204) * math_cos(27 * p204);
        local v206 = p204 - 0.07;
        local FallT = u84.FlipFlop.FallT;
        local v207 = p203.Rest + Vector3.new(0, 0.14, 0);
        local v208, v209;

        if p203.Plain then
            local math_clamp_ret = math.clamp(v206 / FallT, 0, 1);
            v208, v209 = u1.FallAt(p203.Hit, v207, FallT * math_clamp_ret * math_clamp_ret, FallT, 0);
        else
            v208, v209 = u1.FallAt(p203.Hit, v207, v206, FallT, 0.95);
        end;

        local v210 = 1 - (1 - v209) ^ 3;
        local v211 = CFrame_Angles_ret3:Lerp(CFrame.Angles(0.20943951023931956, 0, 0), v210);

        return v208, CFrame.Angles(0, 0, 0.6632251157578453 * (1 - v210) or 0) * CFrame.Angles(0, -1.0471975511965976 * v210 or 0, 0) * v211 * CFrame.Angles(0, 0, -6.283185307179586 * v210 or 0), bend(p203, v205 * 0.4537856055185257, v205 * 0.4188790204786391, math_exp(-6 * p204) * 0.17453292519943295 * math_sin(30 * p204));
    end
};
u84.Brick = {
    Mid = Vector3.new(0, 0, 0),
    Head = true,
    Falls = true,
    Thick = 0.25,

    Fly = function(p212, p213) -- Line: 541, Name: Fly
        -- upvalues: CFrame_Angles_ret3 (copy)
        return CFrame.Angles(0, 0, -0.2792526803190927) * CFrame_Angles_ret3 * CFrame.Angles(-3.455751918948773 * (1 - p213) or 0, 0, 0.4188790204786391 * (1 - p213) or 0);
    end,

    Begin = function(p214) -- Line: 544, Name: Begin
        -- upvalues: u84 (copy), CFrame_Angles_ret (copy), ThrowModels (copy), Random_new_ret (copy), Vector3_new (copy), u7 (copy), u3 (copy), A (copy)
        local u215 = u84.Brick.Fly(p214, 1);
        local XVector = (u215 * CFrame_Angles_ret).XVector;
        local Plain = p214.Plain;

        for _, v in { -1, 1 } do
            local v216 = ThrowModels.Bit("Brick", "Brick", p214.Scale);

            if v216 then
                v216.Size = v216.Size * Vector3.new(0.5, 1, 1);
            end;

            local u217 = XVector.X * v >= 0 and 1 or -1;
            local u218 = Random_new_ret:NextNumber(0.85, 1.15);
            local CFrame_Angles_ret4 = CFrame.Angles(0, u217 * 0.3490658503988659 * u218 or 0, 0);
            local v219 = {
                Born = 0.06,
                Drag = 6,
                Drop = 7,
                From = p214.Hit + XVector * (v * (0.3792 * p214.Scale + (Plain and 0.08 or 0)))
            };
            local v220;

            if Plain then
                v220 = Vector3_new(u217 * 1.2, 0, 0);
            else
                v220 = Vector3_new(u217 * 1.2 * u218, 0.3, 0.12);
            end;

            v219.Out = v220;
            v219.Ground = p214.Rest.Y;
            v219.Lie = 0.258 * p214.Scale;

            function v219.Turn(p221, p222, p223) -- Line: 562
                -- upvalues: Plain (copy), CFrame_Angles_ret4 (copy), u215 (copy), u218 (copy), u217 (copy)
                if Plain then
                    if p223 > 0 then
                        return CFrame_Angles_ret4;
                    end;

                    return u215;
                end;

                local v224 = 0.4363323129985824 * (1 - (1 - math.clamp((p221 - 0) / 0.18, 0, 1)) ^ 3) * u218 + 0.9599310885968813 * p221;
                local v225 = CFrame.Angles(0, 0, -u217 * v224 or 0) * u215;

                if p223 > 0 then
                    return v225:Lerp(CFrame_Angles_ret4, 1 - (1 - math.clamp((p223 - 0) / 0.12, 0, 1)) ^ 3);
                end;

                return v225;
            end;

            if v216 then
                v216.Parent = p214.Built.Model;
                local v226 = Random_new_ret:NextNumber(0, 6.283185307179586);
                v219.Part = v216;
                v219.Phase = v226;
                table.insert(p214.Bits, v219);
            end;
        end;

        if Plain then
            return;
        end;

        local v227 = p214.Def.Bits or 0;

        if p214.Small then
            v227 = v227 * 0.65;
        end;

        if #u7 > 4 then
            v227 = v227 * 0.5;
        end;

        local math_floor_ret = math.floor(v227 + 0.5);

        for i = 1, math.max(2, math_floor_ret) do
            local v228 = ThrowModels.Bit("ConfettiBomb", "Flat", Random_new_ret:NextNumber(0.75, 1.1));

            if v228 then
                v228.Color = u3[(i - 1) % #u3 + 1];
            end;

            local v229 = i % 2 == 0 and 1 or -1;
            local v232 = {
                Born = 0,
                Life = 0.55,
                Drop = 5,
                Drag = 5,
                From = p214.To + Vector3_new(v229 * 0.55, i * 0.15, 0.2),
                Out = Vector3_new(v229 * 0.7, i * 0.15 + 0.55, 0.4),

                Turn = function(p230, p231) -- Line: 584, Name: Turn
                    -- upvalues: A (ref)
                    return A(p231 + 9 * p230, 7 * p230, p231);
                end
            };
            local v233;

            if v228 then
                v228.Parent = p214.Built.Model;
                local v234 = Random_new_ret:NextNumber(0, 6.283185307179586);
                v232.Part = v228;
                v232.Phase = v234;
                table.insert(p214.Bits, v232);
                v233 = i;
            else
                v233 = i;
            end;
        end;
    end,

    Land = function(p235, p236) -- Line: 590, Name: Land
        -- upvalues: u84 (copy)
        return p235.Hit, u84.Brick.Fly(p235, 1), nil, nil, {
            Brick = p236 >= 0.06 and 1 or 0
        };
    end,

    Plain = function(p237, p238) -- Line: 593, Name: Plain
        -- upvalues: u84 (copy)
        return p237.Hit, u84.Brick.Fly(p237, 1), nil, nil, {
            Brick = p238 >= 0.06 and 1 or 0
        };
    end
};

local function remove(p239) -- Line: 599
    -- upvalues: u7 (copy), u8 (ref), RunService (copy)
    if p239.Gone then
        return;
    end;

    p239.Gone = true;
    local table_find_ret = table.find(u7, p239);

    if table_find_ret then
        table.remove(u7, table_find_ret);
    end;

    p239.Built.Model:Destroy();

    if #u7 == 0 and u8 then
        u8 = false;
        RunService:UnbindFromRenderStep("JBS_ThrowFx");
    end;

    p239.Done();
end;

local function fadeTo(p240, p241, p242) -- Line: 616
    for i, v in p240.Built.Parts do
        local math_max_ret = math.max(p241, p242 and (p242[i] or 0) or 0);

        if v.Transparency ~= math_max_ret then
            v.Transparency = math_max_ret;
        end;
    end;
end;

local function aim(p243) -- Line: 622
    -- upvalues: headPoint (copy), shoulder (copy), u84 (copy), Vector3_new (copy)
    local Act = p243.Act;

    if Act.Chest or Act.Head then
        local v244;

        if Act.Head then
            v244 = headPoint(p243);
        else
            v244 = shoulder(p243);
        end;

        p243.To = v244 + Vector3_new(0, 0, Act.Thick or Act.Mid.Y * p243.Scale * (Act == u84.Chair and 0.3 or 1));
        p243.Hit = p243.To;
    end;
end;

local function step(p245, p246, p247) -- Line: 632
    -- upvalues: remove (copy), aim (copy), put (copy), fall (copy), fadeTo (copy), moveBits (copy)
    local Token = p245.Token;

    if p245.Out and not p245.Built.Model.Parent then
        remove(p245);

        return;
    end;

    if Token and Token.Cancelled then
        remove(p245);

        return;
    end;

    local Act = p245.Act;
    local v248 = p246 - p245.T0;

    if p245.Flight <= v248 and not p245.Landed then
        if Token and (Token.Pending and p245.Held < 3) then
            p245.Held = p245.Held + p247;
            p245.T0 = p245.T0 + p247;
            v248 = p245.Flight;
        else
            p245.Landed = true;
            aim(p245);

            if Act.Begin and (Act.Plain or not p245.Plain) then
                Act.Begin(p245);
            end;
        end;
    end;

    local v249;

    if p245.Cut then
        local Cut = p245.Cut;
        v249 = math.clamp((p246 - Cut) / (p245.Cut + 0.2 - Cut), 0, 1);
    else
        v249 = 0;
    end;

    if p245.Landed then
        local v250 = v248 - p245.Flight;
        local Impact = p245.Impact;
        local math_clamp_ret = math.clamp((v250 - Impact) / (p245.Impact + p245.Fade - Impact), 0, 1);
        v249 = math.max(v249, math_clamp_ret);
        local v251 = nil;
        local v252, v253, v254, v255;

        if p245.Plain then
            if Act.Plain then
                v252, v253, v254, v255, v251 = Act.Plain(p245, v250);
            else
                v253, v254, v255 = Act.Fly(p245, 1);

                if Act.Falls then
                    v252 = fall(p245, v250 - 0.1, Act.FallT, 0, (Act.Floor or 0) * p245.Scale);
                else
                    v252 = p245.To;
                end;
            end;
        else
            v252, v253, v254, v255, v251 = Act.Land(p245, v250);
        end;

        put(p245, v252, v253, v254, v255);
        fadeTo(p245, v249, v251);
        moveBits(p245, v250, v249);
    else
        local math_clamp_ret = math.clamp(v248 / p245.Flight, 0, 1);
        aim(p245);
        local v256;

        if Act.Chest or (Act.Head or Act.Seat) then
            v256 = math_clamp_ret;
        else
            v256 = 1 - (1 - math_clamp_ret) ^ 1.7;
        end;

        local To = p245.To;
        local v257 = p245.From * (1 - v256) ^ 2 + (To + p245.Bow) * (v256 * 2 * (1 - v256)) + To * v256 ^ 2;
        local v258, v259, v260 = Act.Fly(p245, p245.Plain and not Act.Steady and 1 or math_clamp_ret);
        put(p245, v257, v258, v259, v260);

        if v249 > 0 then
            for _, v in p245.Built.Parts do
                local math_max_ret = math.max(v249, 0);

                if v.Transparency ~= math_max_ret then
                    v.Transparency = math_max_ret;
                end;
            end;
        end;
    end;

    if v249 >= 1 then
        remove(p245);
    end;
end;

local u261 = false;

local function beat(p262) -- Line: 695
    -- upvalues: u7 (copy), step (copy), u261 (ref), remove (copy)
    local os_clock_ret = os.clock();

    for _, v in table.clone(u7) do
        local v263;

        if v.Hold then
            v263 = v.T0 + v.Hold;
        else
            v263 = os_clock_ret;
        end;

        local success, result = pcall(step, v, v263, p262);

        if not success then
            if not u261 then
                u261 = true;
                warn("[JBS] throw effect:", result);
            end;

            pcall(remove, v);
        end;
    end;
end;

function u1.Behind() -- Line: 711
    -- upvalues: u7 (copy)
    for _, v in u7 do
        if v.Mine then
            return true;
        end;
    end;

    return false;
end;

function u1.Play(p264, p265) -- Line: 726
    -- upvalues: u84 (copy), ThrowModels (copy), u1 (copy), floorSpot (copy), Vector3_new (copy), aim (copy), RunService (copy), u7 (copy), step (copy), remove (copy), u8 (ref), beat (copy)
    local Def = p264.Def;
    local v266;

    if Def then
        v266 = u84[Def.Act];
    else
        v266 = Def;
    end;

    if not v266 then
        return false;
    end;

    local v267 = ThrowModels.Build(Def.Model);

    if not v267 then
        return false;
    end;

    local Unit = (p264.View * Vector3.new(1, 0, 1)).Unit;
    local v268, v269 = u1.Screen();
    local v270 = {
        Held = 0,
        Def = Def,
        Act = v266,
        Built = v267,
        Done = p265 or function() -- Line: 739
        end,
        Bits = {},
        Frame = CFrame.fromMatrix(p264.Mark, (Vector3.new(0, 1, 0)):Cross(Unit), Vector3.new(0, 1, 0), Unit),
        Chair = p264.Chair,
        Body = p264.Body,
        Seated = p264.Seated,
        Floor = p264.Floor,
        Token = p264.Token,
        Small = v268,
        Side = v269 and -1 or 1,
        Plain = p264.Reduced == true,
        Mine = p264.Mine == true,
        Scale = Def.Scale or 1,
        Flight = Def.Flight or 0.45,
        Impact = Def.Impact or 0.5,
        Fade = Def.Fade or 0.35,
        Pivots = {},
        Yaw = p264.Yaw or 0
    };

    for _, v in ThrowModels.Pieces[Def.Model or ""] or {} do
        v270.Pivots[v.Name] = v.Pivot;
    end;

    v270.From = v270.Frame:PointToObjectSpace(p264.From);
    local v271 = v270.From.X >= 0 and 1 or -1;

    if v266.Seat then
        local v272;

        if p264.Landing then
            v272 = v270.Frame:PointToObjectSpace(p264.Landing);
        else
            v272 = floorSpot(v270);
        end;

        v270.To = v272 + Vector3_new(0, v266.Rest * v270.Scale, 0);
        local Magnitude = (v270.To - v270.From).Magnitude;
        v270.Flight = math.clamp(Magnitude / 30, 0.45, 1.3);
        v270.Bow = (v270.From - v270.To) / 2 + Vector3_new(0, math.clamp(Magnitude * 0.22, 2.5, 12) * 2, 0);
    elseif v266.Chest or v266.Head then
        if v266.Falls then
            v270.Rest = floorSpot(v270);
        end;

        aim(v270);
        v270.Bow = Vector3_new(v271 * 2.2, 1.5, v270.From.Z < 6 and 5.5 or 2.2);
    else
        v270.To = floorSpot(v270);
        v270.Bow = Vector3_new(v271 * 1.5, 6.5, 3.5);
    end;

    if v270.Plain then
        if not (v266.Plain or (v266.Falls or v266.Seat)) then
            v270.Impact = 0.35;
        end;
    elseif v266.Start then
        v266.Start(v270);
    end;

    v270.T0 = os.clock();
    v270.Hold = RunService:IsStudio() and tonumber(workspace:GetAttribute("JBS_ThrowAt")) or nil;
    table.insert(u7, v270);
    local success, result = pcall(step, v270, v270.T0, 0);

    if success then
        v267.Model.Parent = p264.Folder;
        v270.Out = true;

        if not u8 then
            u8 = true;
            RunService:BindToRenderStep("JBS_ThrowFx", Enum.RenderPriority.Camera.Value + 2, beat);
        end;

        return true;
    end;

    warn("[JBS] throw effect:", result);

    function v270.Done() -- Line: 786
    end;

    pcall(remove, v270);

    return false;
end;

function u1.Finish() -- Line: 801
    -- upvalues: u7 (copy)
    local os_clock_ret = os.clock();

    for _, v in u7 do
        v.Cut = v.Cut or os_clock_ret;
        v.Hold = nil;
    end;
end;

function u1.Preload() -- Line: 808
    -- upvalues: ThrowModels (copy)
    ThrowModels.Preload();
end;

function u1.Screen() -- Line: 813
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v273 = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize or Vector2.new(1280, 720);
    local v274 = v273.X < v273.Y * 0.7;

    return v274 or math.min(v273.X, v273.Y) < 560, v274;
end;

function u1.DevState() -- Line: 820
    -- upvalues: u7 (copy), u8 (ref)
    local v275 = 0;
    local v276 = 0;

    for _, v in u7 do
        v275 = v275 + #v.Built.Model:GetChildren();

        if v.Mine then
            v276 = v276 + 1;
        end;
    end;

    return {
        Live = #u7,
        Parts = v275,
        Running = u8,
        Mine = v276
    };
end;

u1.Acts = u84;

return u1;