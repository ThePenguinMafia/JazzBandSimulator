-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {
    Root = { "LowerTorso", "Root" },
    Waist = { "UpperTorso", "Waist" },
    Neck = { "Head", "Neck" },
    RightShoulder = { "RightUpperArm", "RightShoulder" },
    RightElbow = { "RightLowerArm", "RightElbow" },
    RightWrist = { "RightHand", "RightWrist" },
    LeftShoulder = { "LeftUpperArm", "LeftShoulder" },
    LeftElbow = { "LeftLowerArm", "LeftElbow" },
    LeftWrist = { "LeftHand", "LeftWrist" },
    RightHip = { "RightUpperLeg", "RightHip" },
    RightKnee = { "RightLowerLeg", "RightKnee" },
    RightAnkle = { "RightFoot", "RightAnkle" },
    LeftHip = { "LeftUpperLeg", "LeftHip" },
    LeftKnee = { "LeftLowerLeg", "LeftKnee" },
    LeftAnkle = { "LeftFoot", "LeftAnkle" }
};
local u3 = {
    Root = { "HumanoidRootPart", "RootJoint" },
    Neck = { "Torso", "Neck" },
    RightShoulder = { "Torso", "Right Shoulder" },
    LeftShoulder = { "Torso", "Left Shoulder" },
    RightHip = { "Torso", "Right Hip" },
    LeftHip = { "Torso", "Left Hip" }
};
u1.R15Names = u2;
u1.R6Names = u3;
local CFrame_identity = CFrame.identity;

local function wrap(p4) -- Line: 32
    local v5, v6, v7, v8;

    if p4:IsA("Motor6D") then
        v5 = p4.C0;
        v6 = p4.C1;
        v7 = p4.Part0;
        v8 = p4.Part1;
    else
        local Attachment0 = p4.Attachment0;
        local Attachment1 = p4.Attachment1;

        if not (Attachment0 and Attachment1) then
            return nil;
        end;

        v5 = Attachment0.CFrame;
        v6 = Attachment1.CFrame;
        v7 = Attachment0.Parent;
        v8 = Attachment1.Parent;
    end;

    if not (v7 and v8) then
        return nil;
    end;

    local Rotation = v5.Rotation;
    local v9, v10, v11 = Rotation:ToEulerAnglesXYZ();

    return {
        Inst = p4,
        C0 = v5,
        C1 = v6,
        C1i = v6:Inverse(),
        R0 = Rotation,
        R0i = Rotation:Inverse(),
        Conv = math.abs(v9) + math.abs(v10) + math.abs(v11) > 0.001,
        Part0 = v7,
        Part1 = v8
    };
end;

function u1.find(u12) -- Line: 56
    -- upvalues: u2 (copy), wrap (copy), u3 (copy)
    local u13 = {
        Kind = nil,
        AC = false,
        Count = 0,
        Joints = {},
        Model = u12
    };

    if not u12 then
        return u13;
    end;

    local success, result = pcall(function() -- Line: 61
        -- upvalues: u12 (copy), u13 (copy), u2 (ref), wrap (ref), u3 (ref)
        if not (u12:FindFirstChild("UpperTorso") or u12:FindFirstChild("LowerTorso")) then
            if u12:FindFirstChild("Torso") then
                u13.Kind = "R6";

                for i, v in u3 do
                    local v14 = u12:FindFirstChild(v[1]);

                    if v14 then
                        v14 = v14:FindFirstChild(v[2]);
                    end;

                    if v14 and v14:IsA("Motor6D") then
                        local v15 = wrap(v14);

                        if v15 then
                            u13.Joints[i] = v15;
                            local v16 = u13;
                            v16.Count = v16.Count + 1;
                        end;
                    end;
                end;
            end;

            return;
        end;

        u13.Kind = "R15";
        local v17 = nil;

        for i, v in u2 do
            local v18 = u12:FindFirstChild(v[1]);
            local v19;

            if v18 then
                v19 = v18:FindFirstChild(v[2]);
            else
                v19 = v18;
            end;

            local v20 = nil;
            local v21;

            if v19 and v19:IsA("Motor6D") then
                v20 = wrap(v19);
                v21 = i;
            elseif v19 and (v19:IsA("AnimationConstraint") and (v19.Attachment1 and v19.Attachment1.Parent == v18)) then
                v20 = wrap(v19);

                if v20 then
                    u13.AC = true;
                    v21 = i;
                else
                    v21 = i;
                end;
            elseif v18 then
                if v17 == nil then
                    v21 = i;
                    v17 = {};

                    for _, descendant in u12:GetDescendants() do
                        if descendant:IsA("AnimationConstraint") and (descendant.Attachment1 and descendant.Attachment1.Parent) then
                            v17[descendant.Attachment1.Parent] = descendant;
                        end;
                    end;
                else
                    v21 = i;
                end;

                local v22 = v17[v18];

                if v22 then
                    v20 = wrap(v22);

                    if v20 then
                        u13.AC = true;
                    end;
                end;
            else
                v21 = i;
            end;

            if v20 then
                u13.Joints[v21] = v20;
                local v23 = u13;
                v23.Count = v23.Count + 1;
            end;
        end;
    end);

    if not success then
        warn("[JBS] rig lookup:", result);
        u13.Joints = {};
        u13.Count = 0;
    end;

    return u13;
end;

local u24 = {
    R15 = 15,
    R6 = 6
};

function u1.whole(p25) -- Line: 132
    -- upvalues: u24 (copy)
    local v26;

    if p25 == nil or p25.Kind == nil then
        v26 = false;
    else
        v26 = p25.Count >= (u24[p25.Kind] or 1);
    end;

    return v26;
end;

function u1.signature(p27) -- Line: 136
    -- upvalues: u24 (copy)
    if not (p27 and (p27.Kind ~= nil and p27.Count >= (u24[p27.Kind] or 1))) then
        return nil;
    end;

    local v28 = 0;

    for _, v in p27.Joints do
        local Part1 = v.Part1;

        if not (v.Inst.Parent and (v.Part0.Parent and Part1.Parent)) then
            return nil;
        end;

        local Size = Part1.Size;
        v28 = v28 + (Size.X + Size.Y * 3.1 + Size.Z * 7.3);
    end;

    return v28;
end;

function u1.same(p29, p30) -- Line: 153
    -- upvalues: u1 (copy)
    if p30 == nil then
        return false;
    end;

    local v31 = u1.signature(p29);
    local v32;

    if v31 == nil then
        v32 = false;
    else
        v32 = math.abs(v31 - p30) < 0.001;
    end;

    return v32;
end;

function u1.toLocal(p33, p34) -- Line: 162
    if p33.Conv then
        return p33.R0i * p34 * p33.R0;
    end;

    return p34;
end;

function u1.set(p35, p36) -- Line: 167
    if p35.Conv then
        p36 = p35.R0i * p36 * p35.R0;
    end;

    p35.Inst.Transform = p36;
end;

function u1.setRaw(p37, p38) -- Line: 176
    p37.Inst.Transform = p38;
end;

function u1.fk(p39, p40, p41) -- Line: 183
    -- upvalues: CFrame_identity (copy), u1 (copy)
    local v42 = CFrame_identity;

    for _, v in p40 do
        local v43 = p39.Joints[v];

        if not v43 then
            return nil;
        end;

        local v44;

        if p41 then
            v44 = p41[v];
        else
            v44 = p41;
        end;

        local v45 = v42 * v43.C0;
        local v46;

        if v44 then
            v46 = u1.toLocal(v43, v44);
        else
            v46 = CFrame_identity;
        end;

        v42 = v45 * v46 * v43.C1i;
    end;

    return v42;
end;

function u1.leg(p47, p48) -- Line: 199
    local Joints = p47.Joints;
    local Root = Joints.Root;
    local v49 = Joints[p48 .. "Hip"];
    local v50 = Joints[p48 .. "Knee"];
    local v51 = Joints[p48 .. "Ankle"];

    if p47.Kind ~= "R15" or not (Root and (v49 and (v50 and (v51 and not v50.Conv)))) then
        return nil;
    end;

    local v52 = v49.C1i * v50.C0;
    local v53 = v50.C1i * v51.C0;
    local Position = v52.Position;
    local Rotation = v52.Rotation;
    local Position2 = v53.Position;
    local v54 = Rotation:VectorToObjectSpace(Position);
    local v55 = v54.Y * Position2.Y + v54.Z * Position2.Z;
    local v56 = v54.Z * Position2.Y - v54.Y * Position2.Z;
    local v57 = Position:Dot(Position) + Position2:Dot(Position2) + 2 * v54.X * Position2.X;
    local math_sqrt_ret = math.sqrt(v55 * v55 + v56 * v56);

    if math_sqrt_ret < 0.0001 then
        return nil;
    end;

    local math_atan2_ret = math.atan2(v56, v55);
    local math_max_ret = math.max(1e-6, v57 + math_sqrt_ret * 2);
    local v58 = math.sqrt(math_max_ret) * 0.998;
    local math_max_ret2 = math.max(1e-6, v57 + math_sqrt_ret * 2 * -0.8660254037844387);
    local math_sqrt_ret2 = math.sqrt(math_max_ret2);
    local v59 = Root.C0 * Root.C1i * v49.C0 * v49.C1i * v50.C0 * v50.C1i * v51.C0;
    local v60 = v59 * v51.C1i;
    local Part1 = v51.Part1;
    local v61 = not Part1 and Vector3.new(0, 0, 0) or v51.C1i * Vector3.new(0, -Part1.Size.Y / 2, Part1.Size.Z / 2);
    local v62;

    if Part1 then
        v62 = v60 * Vector3.new(0, -Part1.Size.Y / 2, -Part1.Size.Z / 2);
    else
        v62 = v59.Position;
    end;

    local v63;

    if Part1 then
        v63 = v60 * Vector3.new(0, -Part1.Size.Y / 2, Part1.Size.Z / 2);
    else
        v63 = v59.Position;
    end;

    return {
        Side = p48,
        Root = Root,
        Hip = v49,
        Knee = v50,
        Ankle = v51,
        KneeInHip = v52,
        AnkleInKnee = v53,
        T = Position,
        Rt = Rotation,
        S = Position2,
        K = v57,
        R = math_sqrt_ret,
        Phi = math_atan2_ret,
        DMax = v58,
        DMin = math_sqrt_ret2,
        AnkleRest = v59.Position,
        FootRestRot = v60.Rotation,
        Heel = v61,
        ToeRest = v62,
        HeelRest = v63,
        Length = Position.Magnitude + Position2.Magnitude
    };
end;

function u1.lowerTorso(p64, p65) -- Line: 241
    return p64.Root.C0 * p65 * p64.Root.C1i;
end;

function u1.solveLeg(p66, p67, p68, p69) -- Line: 248
    local v70 = p67 * p66.Hip.C0;
    local v71 = v70:PointToObjectSpace(p68);
    local Magnitude = v71.Magnitude;
    local v72 = false;

    if p66.DMax < Magnitude then
        v71 = v71 * (p66.DMax / Magnitude);
        Magnitude = p66.DMax;
        v72 = true;
    elseif Magnitude < p66.DMin then
        if Magnitude > 0.0001 then
            v71 = v71 * (p66.DMin / Magnitude);
        else
            v71 = Vector3.new(0, -p66.DMin, 0);
        end;

        Magnitude = p66.DMin;
        v72 = true;
    end;

    local v73 = (Magnitude * Magnitude - p66.K) / (2 * p66.R);
    local v74 = p66.Phi - math.acos(v73 > 1 and 1 or (v73 < -1 and -1 or v73));
    local math_cos_ret = math.cos(v74);
    local math_sin_ret = math.sin(v74);
    local S = p66.S;
    local v75 = p66.T + p66.Rt:VectorToWorldSpace((Vector3.new(S.X, S.Y * math_cos_ret - S.Z * math_sin_ret, S.Y * math_sin_ret + S.Z * math_cos_ret)));
    local math_max_ret = math.max(0, v71.X * v71.X + v71.Y * v71.Y - v75.X * v75.X);
    local v76 = -math.sqrt(math_max_ret);
    local v77 = math.atan2(v71.Y, v71.X) - math.atan2(v76, v75.X);
    local v78 = math.atan2(v71.Z, v76) - math.atan2(v75.Z, v75.Y);
    local v79 = CFrame.Angles(0, 0, v77) * CFrame.Angles(v78, 0, 0);
    local CFrame_Angles_ret = CFrame.Angles(v74, 0, 0);

    return v79, CFrame_Angles_ret, (v70 * v79 * p66.KneeInHip * CFrame_Angles_ret * p66.AnkleInKnee).Rotation:Inverse() * (p69 or p66.FootRestRot) * p66.Ankle.C1.Rotation, v72;
end;

function u1.heelTurn(p80, p81, p82) -- Line: 280
    if p82 == 0 then
        return p81;
    end;

    local Heel = p80.Heel;

    return p81 * CFrame.new(Heel) * CFrame.Angles(p82, 0, 0) * CFrame.new(-Heel);
end;

function u1.footTarget(p83, p84, p85) -- Line: 293
    local Vector3_new_ret = Vector3.new(p84[1] * p85, p84[2] * p85, p84[3] * p85);
    local v86 = p84[7] or 0;
    local v87 = (p84[8] or 0) * p85;
    local v88 = p83.FootRestRot * CFrame.Angles(math.rad(p84[4] * p85), 0, 0);

    if v86 ~= 0 or v87 ~= 0 then
        v88 = CFrame.Angles(0, math.rad(v86 + v87), 0) * v88;
    end;

    if p84[6] ~= 1 or p84[4] == 0 and v87 == 0 then
        return p83.AnkleRest + Vector3_new_ret, v88;
    end;

    local v89 = v88 * p83.FootRestRot:Inverse();
    local v90 = p83.ToeRest - p83.AnkleRest;

    if v86 ~= 0 then
        v90 = CFrame.Angles(0, math.rad(v86), 0) * v90;
    end;

    return p83.AnkleRest + Vector3_new_ret + v90 + v89:VectorToWorldSpace(p83.AnkleRest - p83.ToeRest), v88;
end;

function u1.anklePoint(p91, p92, p93, p94) -- Line: 312
    -- upvalues: u1 (copy)
    return (u1.lowerTorso(p91, p92) * p91.Hip.C0 * p93 * p91.KneeInHip * p94 * p91.AnkleInKnee).Position;
end;

return u1;