-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local Workspace = game:GetService("Workspace");
task.spawn(function() -- Line: 24, Name: cameraWall
    -- upvalues: Workspace (copy)
    local Exterior = Workspace:WaitForChild("JazzClub"):WaitForChild("Exterior", 120);

    if Exterior then
        Exterior = Exterior:WaitForChild("Bounds", 60);
    end;

    if Exterior then
        Exterior = Exterior:WaitForChild("South", 60);
    end;

    if not (Exterior and Exterior:IsA("BasePart")) then
        return;
    end;

    local Part = Instance.new("Part");
    Part.Name = "JBS_StreetCameraWall";
    local v1 = Exterior.Position.Z - Exterior.Size.Z / 2;
    local v2 = Exterior.Position.Y - Exterior.Size.Y / 2;
    Part.Size = Vector3.new(Exterior.Size.X, 15 - v2, 14);
    Part.CFrame = CFrame.new(Exterior.Position.X, (15 + v2) / 2, v1 + 7);
    Part.Anchored = true;
    Part.CanCollide = true;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.AudioCanCollide = false;
    local SpecialMesh = Instance.new("SpecialMesh");
    SpecialMesh.MeshType = Enum.MeshType.Brick;
    SpecialMesh.Scale = Vector3.new(0, 0, 0);
    SpecialMesh.Parent = Part;
    Part.Parent = Workspace;
end);
task.spawn(function() -- Line: 51, Name: firstLook
    -- upvalues: Players (copy), RunService (copy), Workspace (copy)
    local LocalPlayer = Players.LocalPlayer;
    local os_clock_ret = os.clock();

    while LocalPlayer:GetAttribute("JBS_Start") == nil and os.clock() - os_clock_ret < 30 do
        task.wait();
    end;

    if LocalPlayer:GetAttribute("JBS_Start") ~= "Street" then
        return;
    end;

    local u3 = 0;
    local Attribute = LocalPlayer:GetAttribute("JBS_StartAt");
    local u4;

    if typeof(Attribute) == "CFrame" then
        u4 = Attribute * CFrame.new(0, 5.8, 6.1) * CFrame.Angles(-0.17453292519943295, 0, 0);
    else
        u4 = nil;
    end;

    RunService:BindToRenderStep("JBS_StreetStart", Enum.RenderPriority.Camera.Value + 1, function() -- Line: 64
        -- upvalues: Workspace (ref), LocalPlayer (copy), os_clock_ret (copy), RunService (ref), u3 (ref), u4 (copy)
        local CurrentCamera = Workspace.CurrentCamera;
        local Character = LocalPlayer.Character;
        local v5;

        if Character then
            v5 = Character:FindFirstChildOfClass("Humanoid");
        else
            v5 = Character;
        end;

        if Character then
            Character = Character:FindFirstChild("HumanoidRootPart");
        end;

        if os.clock() - os_clock_ret > 60 then
            RunService:UnbindFromRenderStep("JBS_StreetStart");

            return;
        end;

        if not (CurrentCamera and (v5 and (Character and (Character:IsA("BasePart") and (CurrentCamera.CameraType == Enum.CameraType.Custom and CurrentCamera.CameraSubject == v5))))) then
            u3 = 0;

            if CurrentCamera and (u4 and (not v5 and CurrentCamera.CameraType ~= Enum.CameraType.Scriptable)) then
                CurrentCamera.CFrame = u4;
            end;

            return;
        end;

        u3 = u3 + 1;

        if u3 < 3 then
            return;
        end;

        RunService:UnbindFromRenderStep("JBS_StreetStart");
        local v6 = Character.CFrame.LookVector * Vector3.new(1, 0, 1);

        if v6.Magnitude > 0.1 then
            local Position = CurrentCamera.CFrame.Position;
            CurrentCamera.CFrame = CFrame.lookAt(Position, Position + v6) * CFrame.Angles(-0.17453292519943295, 0, 0);
        end;
    end);
end);