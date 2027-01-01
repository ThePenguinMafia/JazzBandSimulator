-- Decompiled with Potassium's decompiler.

local v1 = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil");
local u2 = v1.getUserFlag("UserPlayerScriptsCCLIntegrationD") or v1.getUserFlag("UserPlayerScriptsCCLIntegrationDGA");
local UserFlag = v1.getUserFlag("UserControlModuleDisabledUpdate");
local StarterPlayer = game:GetService("StarterPlayer");
local UserGameSettings = UserSettings():GetService("UserGameSettings");
local Workspace = game:GetService("Workspace");
local AvatarAbilitiesInterface = require(script.Parent:WaitForChild("AvatarAbilitiesInterface"));
local UserFlag2 = v1.getUserFlag("UserAbilitiesUserInterfaceB");
local u3 = UserFlag2 and "ControlState" or "PlayerControlState";
local u4 = {};
u4.__index = u4;

function u4._calculatePlayerInputValues(p5: userdata) -- Line: 16
    local Character = p5.Character;

    if Character == nil then
        return Vector3.new(0, 0, 0), Vector3.new(0, 0, 1), false;
    end;

    local Humanoid = Character:FindFirstChild("Humanoid");

    if Humanoid == nil then
        return Vector3.new(0, 0, 0), Vector3.new(0, 0, 1), false;
    end;

    local InputContexts = p5:FindFirstChild("InputContexts");

    if InputContexts == nil then
        return Vector3.new(0, 0, 0), Vector3.new(0, 0, 1), false;
    end;

    local CharacterContext = InputContexts:FindFirstChild("CharacterContext");

    if CharacterContext == nil then
        return Vector3.new(0, 0, 0), Vector3.new(0, 0, 1), false;
    end;

    local MoveAction = CharacterContext.MoveAction;
    local RotationAction = CharacterContext:FindFirstChild("RotationAction");
    local v6;

    if RotationAction == nil then
        v6 = false;
    else
        v6 = RotationAction:GetState();
    end;

    local function isValidInput2D(p7) -- Line: 37
        return p7.X == p7.X and (p7.Y == p7.Y and p7.X ~= (1 / 0)) and p7.Y ~= (1 / 0);
    end;

    local function isValidInput3D(p8: vector) -- Line: 46
        return p8.X == p8.X and (p8.Y == p8.Y and (p8.Z == p8.Z and (p8.X ~= (1 / 0) and p8.Y ~= (1 / 0)))) and p8.Z ~= (1 / 0);
    end;

    local v9;

    if MoveAction == nil then
        v9 = Vector2.new(0, 0);
    else
        v9 = MoveAction:GetState();
    end;

    local LookVector = p5:GetCameraState().CFrame.LookVector;

    if v9.X ~= v9.X or (v9.Y ~= v9.Y or v9.X == (1 / 0)) or v9.Y == (1 / 0) or (LookVector.X ~= LookVector.X or (LookVector.Y ~= LookVector.Y or (LookVector.Z ~= LookVector.Z or (LookVector.X == (1 / 0) or LookVector.Y == (1 / 0)))) or LookVector.Z == (1 / 0) or LookVector.Magnitude <= 0) then
        return Vector3.new(0, 0, 0), Vector3.new(0, 0, 1), false;
    end;

    if Humanoid and Humanoid:GetState() ~= Enum.HumanoidStateType.Swimming then
        LookVector = Vector3.new(LookVector.X, 0, LookVector.Z).Unit;
    end;

    local Unit = LookVector:Cross(Vector3.new(0, 1, 0)).Unit;

    return LookVector * v9.Y + Unit * v9.X, LookVector, v6;
end;

function u4.CloneInputsIfAbsent(p10: userdata) -- Line: 77
    -- upvalues: StarterPlayer (copy)
    if p10:FindFirstChild("InputContexts") then
        return;
    end;

    local v11 = StarterPlayer.PlayerModule.InputContexts:Clone();
    v11.CharacterContext.Enabled = true;
    v11.CameraContext.Enabled = true;
    v11.Parent = p10;
end;

function u4.FireCustomInputs(p12: userdata) -- Line: 88
    -- upvalues: UserGameSettings (copy)
    local InputContexts = p12:FindFirstChild("InputContexts");

    if not InputContexts then
        return;
    end;

    local CharacterContext = InputContexts:FindFirstChild("CharacterContext");

    if not CharacterContext then
        return;
    end;

    if not InputContexts:FindFirstChild("CameraContext") then
        return;
    end;

    local RotationAction = CharacterContext:FindFirstChild("RotationAction");
    local v13 = RotationAction and RotationAction:FindFirstChild("RotationScriptableBinding");

    if v13 then
        v13:Fire(UserGameSettings.RotationType == Enum.RotationType.CameraRelative);
    end;
end;

function u4.SendInputToCCLCharacter(p14: userdata) -- Line: 113
    -- upvalues: AvatarAbilitiesInterface (copy), u4 (copy)
    if not p14 then
        return;
    end;

    local v15 = AvatarAbilitiesInterface.get(p14);
    local InputContexts = p14:FindFirstChild("InputContexts");

    if not InputContexts then
        return;
    end;

    local CharacterContext = InputContexts:FindFirstChild("CharacterContext");

    if not CharacterContext then
        return;
    end;

    for _, v in v15:GetAbilities() do
        local v16 = CharacterContext:FindFirstChild(v .. "Action");

        if v16 then
            v15:SendInput(v, v16:GetState());
        end;
    end;

    local v17, v18, v19 = u4._calculatePlayerInputValues(p14);
    v15:SendInput("Move", v17);
    v15:SendInput("CameraLookDirection", v18);
    v15:SendInput("CameraRelativeRotation", v19);
end;

function u4.SendInputToHumanoidForServerAuth(p20: userdata) -- Line: 140
    -- upvalues: u4 (copy)
    local Character = p20.Character;

    if Character == nil then
        return;
    end;

    local Humanoid = Character:FindFirstChild("Humanoid");

    if Humanoid == nil then
        return;
    end;

    local InputContexts = p20:FindFirstChild("InputContexts");

    if InputContexts == nil then
        return;
    end;

    local CharacterContext = InputContexts:FindFirstChild("CharacterContext");

    if CharacterContext == nil then
        return;
    end;

    local JumpAction = CharacterContext.JumpAction;
    local v21, v22, v23 = u4._calculatePlayerInputValues(p20);
    Humanoid:Move(v21);
    Humanoid.AutoRotate = not v23;

    if v23 and (Humanoid.SeatPart == nil and (Humanoid.RootPart ~= nil and not (Humanoid.Sit or Humanoid.RootPart:IsGrounded()))) then
        Humanoid.RootPart.CFrame = CFrame.new(Humanoid.RootPart.CFrame.Position, Humanoid.RootPart.CFrame.Position + v22);
    end;

    local v24;

    if JumpAction == nil then
        v24 = false;
    else
        v24 = JumpAction:GetState();
    end;

    Humanoid.Jump = v24;
end;

function u4.setupPlayerControlState(p25) -- Line: 180
    p25:AddVector3Field("Move", Vector3.new(0, 0, 0), 1);
    p25:AddBoolField("Jump", false);
    p25:AddBoolField("RotateToLookDirection", false);
    p25:AddUnitVector3Field("LookDirection", Vector3.new(0, 0, 1));
end;

function u4.watchForPlayerControlState(p26: userdata) -- Line: 188
    -- upvalues: u3 (copy), u4 (copy)
    local function watchCharacter(p27: userdata) -- Line: 189
        -- upvalues: u3 (ref), u4 (ref)
        local function onPCSAdded(p28: userdata) -- Line: 190
            -- upvalues: u3 (ref), u4 (ref)
            if p28:IsA(u3) then
                u4.setupPlayerControlState(p28);
            end;
        end;

        local v29 = p27:FindFirstChildOfClass(u3);

        if v29 then
            u4.setupPlayerControlState(v29);
        end;

        p27.ChildAdded:Connect(onPCSAdded);
    end;

    if p26.Character then
        local Character = p26.Character;

        local function v31(p30: userdata) -- Line: 190
            -- upvalues: u3 (ref), u4 (ref)
            if p30:IsA(u3) then
                u4.setupPlayerControlState(p30);
            end;
        end;

        local v32 = Character:FindFirstChildOfClass(u3);

        if v32 then
            u4.setupPlayerControlState(v32);
        end;

        Character.ChildAdded:Connect(v31);
    end;

    p26.CharacterAdded:Connect(watchCharacter);
end;

function u4.createPlayerControlState(u33: userdata) -- Line: 208
    -- upvalues: UserFlag2 (copy), u3 (copy), u4 (copy)
    local function createForCharacter(p34: userdata) -- Line: 209
        -- upvalues: UserFlag2 (ref), u3 (ref), u33 (copy), u4 (ref)
        if UserFlag2 then
            if p34:FindFirstChildOfClass(u3) then
                return;
            end;
        elseif p34:FindFirstChild(u3) then
            return;
        end;

        local Instance_new_ret = Instance.new(u3);
        Instance_new_ret.Owner = u33;
        Instance_new_ret.Parent = p34;
        u4.setupPlayerControlState(Instance_new_ret);
    end;

    if u33.Character then
        local Character = u33.Character;
        local v35;

        if UserFlag2 then
            if not Character:FindFirstChildOfClass(u3) then
                v35 = Instance.new(u3);
                v35.Owner = u33;
                v35.Parent = Character;
                u4.setupPlayerControlState(v35);
            end;
        elseif not Character:FindFirstChild(u3) then
            v35 = Instance.new(u3);
            v35.Owner = u33;
            v35.Parent = Character;
            u4.setupPlayerControlState(v35);
        end;
    end;

    u33.CharacterAdded:Connect(createForCharacter);
end;

function u4.writeInputToCS(p36: userdata, p37: any) -- Line: 231
    -- upvalues: UserFlag (copy), UserFlag2 (copy), u3 (copy), UserGameSettings (copy), Workspace (copy), u2 (copy), AvatarAbilitiesInterface (copy)
    assert(not UserFlag);
    local data = p37.data;
    local Character = p36.Character;

    if not Character then
        return;
    end;

    local v38;

    if UserFlag2 then
        v38 = Character:FindFirstChildOfClass(u3);
    else
        v38 = Character:FindFirstChild(u3);
    end;

    if not v38 then
        return;
    end;

    if not p37.humanoid then
        return;
    end;

    local isJumping = data.controlModule.isJumping;
    local worldMoveVector = data.controlModule.worldMoveVector;
    local v39 = UserGameSettings.RotationType == Enum.RotationType.CameraRelative;
    local v40 = Workspace.CurrentCamera and Workspace.CurrentCamera.CFrame.LookVector or Vector3.new(0, 0, 1);
    local Vector3_new_ret = Vector3.new(v40.X, 0, v40.Z);
    local v41 = {
        Move = worldMoveVector,
        RotateToLookDirection = v39,
        LookDirection = Vector3_new_ret.Magnitude <= 0.001 and Vector3.new(0, 0, 1) or Vector3_new_ret.Unit
    };

    if not (u2 and AvatarAbilitiesInterface.get(p36):isEnabled()) then
        v41.Jump = isJumping;
    end;

    v38:UpdateFields(v41);
end;

function u4.processPCSInputs(p42: userdata) -- Line: 271
    -- upvalues: UserFlag2 (copy), u3 (copy)
    local Character = p42.Character;

    if Character == nil then
        return;
    end;

    local Humanoid = Character:FindFirstChild("Humanoid");

    if Humanoid == nil then
        return;
    end;

    local v43;

    if UserFlag2 then
        v43 = Character:FindFirstChildOfClass(u3);
    else
        v43 = Character:FindFirstChild(u3);
    end;

    if v43 == nil then
        return;
    end;

    local State = v43:GetState();
    local Move = State.Move;
    local Jump = State.Jump;
    local RotateToLookDirection = State.RotateToLookDirection;
    local LookDirection = State.LookDirection;

    if Move then
        Humanoid:Move(Move);
    end;

    Humanoid.AutoRotate = not RotateToLookDirection;

    if RotateToLookDirection and (LookDirection ~= nil and (Humanoid.RootPart ~= nil and not (Humanoid.Sit or (Humanoid.SeatPart ~= nil or Humanoid.RootPart:IsGrounded())))) then
        Humanoid.RootPart.CFrame = CFrame.new(Humanoid.RootPart.CFrame.Position, Humanoid.RootPart.CFrame.Position + LookDirection);
    end;

    Humanoid.Jump = Jump or false;
end;

return u4;