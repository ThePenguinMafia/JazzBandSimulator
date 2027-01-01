-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local UserGameSettings = UserSettings():GetService("UserGameSettings");
local Season = require(ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared"):WaitForChild("Season"));
local Detail = require(script.Parent.Parent:WaitForChild("Core"):WaitForChild("Detail"));
local v1 = {};
local CFrame_Angles_ret = CFrame.Angles(0, 3.141592653589793, 0);

local function reduced() -- Line: 27
    -- upvalues: UserGameSettings (copy)
    local success, result = pcall(function() -- Line: 28
        -- upvalues: UserGameSettings (ref)
        return UserGameSettings.ReducedMotion;
    end);

    if success then
        success = result == true;
    end;

    return success;
end;

local function lowGraphics() -- Line: 34
    -- upvalues: Detail (copy), UserGameSettings (copy)
    if Detail.Low() then
        return true;
    end;

    local success, result = pcall(function() -- Line: 38
        -- upvalues: UserGameSettings (ref)
        return UserGameSettings.SavedQualityLevel;
    end);

    if success then
        if result == Enum.SavedQualitySetting.Automatic then
            success = false;
        else
            success = result.Value <= 3;
        end;
    end;

    return success;
end;

local u2 = {};
local u3 = {};

local function collectBulbs(p4) -- Line: 47
    -- upvalues: u2 (copy), u3 (copy)
    table.clear(u2);
    local v5 = 0;

    for _, descendant in p4:GetDescendants() do
        if descendant:IsA("MeshPart") and (descendant:GetAttribute("Twinkle") and (descendant.Name == "Bulbs" or string.match(descendant.Name, "^StringLights"))) then
            local v6 = descendant:FindFirstChildOfClass("SurfaceAppearance");

            if v6 then
                v5 = v5 + 1;
                u3[v6] = u3[v6] or v6.EmissiveStrength;
                table.insert(u2, { v6, u3[v6], v5 * 0.37 % 1 });
            end;
        end;
    end;
end;

local function startTwinkle(u7) -- Line: 64
    -- upvalues: collectBulbs (copy), RunService (copy), u2 (copy), UserGameSettings (copy), Detail (copy)
    collectBulbs(u7);
    local u8 = false;
    u7.DescendantAdded:Connect(function(p9) -- Line: 67
        -- upvalues: u8 (ref), collectBulbs (ref), u7 (copy)
        if p9:IsA("SurfaceAppearance") and not u8 then
            u8 = true;
            task.delay(0.5, function() -- Line: 70
                -- upvalues: u8 (ref), collectBulbs (ref), u7 (ref)
                u8 = false;
                collectBulbs(u7);
            end);
        end;
    end);
    local u10 = 0;
    local u11 = 0;
    RunService.Heartbeat:Connect(function(p12) -- Line: 77
        -- upvalues: u10 (ref), u2 (ref), UserGameSettings (ref), Detail (ref), u11 (ref)
        u10 = u10 + p12;

        if u10 < 0.2 or #u2 == 0 then
            return;
        end;

        u10 = 0;
        local success, result = pcall(function() -- Line: 28
            -- upvalues: UserGameSettings (ref)
            return UserGameSettings.ReducedMotion;
        end);

        if success then
            success = result == true;
        end;

        if not success then
            if Detail.Low() then
                success = true;
            else
                local v13;
                success, v13 = pcall(function() -- Line: 38
                    -- upvalues: UserGameSettings (ref)
                    return UserGameSettings.SavedQualityLevel;
                end);

                if success then
                    if v13 == Enum.SavedQualitySetting.Automatic then
                        success = false;
                    else
                        success = v13.Value <= 3;
                    end;
                end;
            end;
        end;

        local v14 = os.clock() / 2.6;
        u11 = u11 % 3 + 1;

        for i, v in u2 do
            local v15 = v[1];

            if i % 3 == u11 - 1 and v15.Parent then
                local v16 = success and 1 or (math.sin(6.283185307179586 * (v14 + v[3])) * 0.5 + 0.5) * 0.28 + 0.72;
                v15.EmissiveStrength = v[2] * v16;
            end;
        end;
    end);
end;

local function hatTemplate() -- Line: 97
    -- upvalues: ReplicatedStorage (copy)
    local JBSAssets = ReplicatedStorage:FindFirstChild("JBSAssets");

    if JBSAssets then
        JBSAssets = JBSAssets:FindFirstChild("Xmas");
    end;

    if JBSAssets then
        JBSAssets = JBSAssets:FindFirstChild("SantaHat");
    end;

    if not JBSAssets then
        return nil;
    end;

    if JBSAssets:IsA("Model") then
        return JBSAssets;
    end;

    return nil;
end;

local function putHat(p17, p18) -- Line: 110
    -- upvalues: CFrame_Angles_ret (copy)
    if not p17:IsA("Model") or p17:FindFirstChild("XmasHat") then
        return;
    end;

    local Head = p17:WaitForChild("Head", 10);

    if not (Head and Head:IsA("BasePart")) then
        return;
    end;

    local v19 = Head.Size.X / 1.2;
    local v20 = Head.CFrame * CFrame.new(0, Head.Size.Y / 2 - 0.09 * v19, 0) * CFrame_Angles_ret;
    local Model = Instance.new("Model");
    Model.Name = "XmasHat";

    for _, child in p18:GetChildren() do
        if child:IsA("MeshPart") then
            local v21 = child:Clone();
            v21.Size = child.Size * v19;
            v21.CFrame = v20 * CFrame.new((child:GetAttribute("BBoxCenter") or Vector3.new(0, 0, 0)) * v19) * CFrame_Angles_ret;
            v21.Anchored = false;
            v21.CanCollide = false;
            v21.CanQuery = false;
            v21.CanTouch = false;
            v21.Massless = true;
            v21.CastShadow = false;
            local WeldConstraint = Instance.new("WeldConstraint");
            WeldConstraint.Part0 = Head;
            WeldConstraint.Part1 = v21;
            WeldConstraint.Parent = v21;
            v21.Parent = Model;
        end;
    end;

    for _, child in p17:GetChildren() do
        if child:IsA("Accessory") then
            local success, result = pcall(function() -- Line: 140
                -- upvalues: child (copy)
                return child.AccessoryType;
            end);
            local Handle = child:FindFirstChild("Handle");

            if success and (result == Enum.AccessoryType.Hair and (Handle and Handle:IsA("BasePart"))) then
                Handle.Transparency = 1;
            end;
        end;
    end;

    Model.Parent = p17;
end;

local function startHats() -- Line: 152
    -- upvalues: ReplicatedStorage (copy), putHat (copy)
    local JBSAssets = ReplicatedStorage:FindFirstChild("JBSAssets");

    if JBSAssets then
        JBSAssets = JBSAssets:FindFirstChild("Xmas");
    end;

    if JBSAssets then
        JBSAssets = JBSAssets:FindFirstChild("SantaHat");
    end;

    if JBSAssets then
        if not JBSAssets:IsA("Model") then
            JBSAssets = nil;
        end;
    else
        JBSAssets = nil;
    end;

    if not JBSAssets then
        return;
    end;

    local JazzClub = workspace:WaitForChild("JazzClub", 30);

    if JazzClub then
        JazzClub = JazzClub:WaitForChild("Stage", 30);
    end;

    if JazzClub then
        JazzClub = JazzClub:WaitForChild("BandNpcs", 30);
    end;

    if not JazzClub then
        return;
    end;

    JazzClub.ChildAdded:Connect(function(u22) -- Line: 163, Name: onNpc
        -- upvalues: JazzClub (copy), putHat (ref), JBSAssets (copy)
        task.delay(1.2, function() -- Line: 164
            -- upvalues: u22 (copy), JazzClub (ref), putHat (ref), JBSAssets (ref)
            if u22.Parent == JazzClub then
                pcall(putHat, u22, JBSAssets);
            end;
        end);
    end);

    for _, child in JazzClub:GetChildren() do
        task.delay(1.2, function() -- Line: 164
            -- upvalues: child (copy), JazzClub (copy), putHat (ref), JBSAssets (copy)
            if child.Parent == JazzClub then
                pcall(putHat, child, JBSAssets);
            end;
        end);
    end;
end;

function v1.Start() -- Line: 176
    -- upvalues: Season (copy), startTwinkle (copy), startHats (copy)
    if not Season.Xmas then
        return;
    end;

    task.spawn(function() -- Line: 180
        -- upvalues: startTwinkle (ref), startHats (ref)
        local JazzClub = workspace:WaitForChild("JazzClub", 30);

        if JazzClub then
            JazzClub = JazzClub:WaitForChild("Xmas", 30);
        end;

        if not JazzClub then
            return;
        end;

        startTwinkle(JazzClub);
        startHats();
    end);
end;

return v1;