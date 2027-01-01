-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local Device = require(script.Parent:WaitForChild("JBSClient"):WaitForChild("Core"):WaitForChild("Device"));
local u1 = Device.Console and Device.Lean;
local Detail = require(script.Parent:WaitForChild("JBSClient"):WaitForChild("Core"):WaitForChild("Detail"));
local u2 = {};

local function add(p3: userdata) -- Line: 29
    -- upvalues: u2 (copy)
    if p3:IsA("Light") then
        u2[p3] = true;
    end;
end;

local function remove(p4: userdata) -- Line: 34
    -- upvalues: u2 (copy)
    if p4:IsA("Light") then
        u2[p4] = nil;
    end;
end;

for _, v in CollectionService:GetTagged("Culled") do
    if v:IsA("Light") then
        u2[v] = true;
    end;
end;

CollectionService:GetInstanceAddedSignal("Culled"):Connect(add);
CollectionService:GetInstanceRemovedSignal("Culled"):Connect(remove);

local function set(p5: userdata, p6: boolean) -- Line: 45
    if p5.Enabled ~= p6 then
        p5.Enabled = p6;
    end;
end;

local u7 = 0;
RunService.Heartbeat:Connect(function(p8: number) -- Line: 54
    -- upvalues: u7 (ref), u1 (copy), UserInputService (copy), Detail (copy), u2 (copy)
    u7 = u7 + p8;

    if u7 < 0.1 then
        return;
    end;

    u7 = 0;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return;
    end;

    local Position = workspace_CurrentCamera.CFrame.Position;
    local v9 = u1 or (UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled or Detail.Low());
    local v10 = v9 and 40 or 90;
    local v11 = {};

    for i in u2 do
        local Parent = i.Parent;
        local v12;

        if Parent and Parent:IsA("BasePart") then
            v12 = Parent.Position;
        elseif Parent and Parent:IsA("Attachment") then
            v12 = Parent.WorldPosition;
        else
            v12 = nil;
        end;

        if v12 == nil then
            u2[i] = nil;
        else
            local Magnitude = (v12 - Position).Magnitude;

            if v9 and Magnitude <= v10 then
                table.insert(v11, {
                    light = i,
                    d = Magnitude
                });
            else
                local v13 = Magnitude <= v10;

                if i.Enabled ~= v13 then
                    i.Enabled = v13;
                end;
            end;
        end;
    end;

    if v9 then
        table.sort(v11, function(p14: table, p15: table) -- Line: 83
            return p14.d < p15.d;
        end);

        for i, v in v11 do
            local light = v.light;
            local v16 = i <= 10;

            if light.Enabled ~= v16 then
                light.Enabled = v16;
            end;
        end;
    end;
end);