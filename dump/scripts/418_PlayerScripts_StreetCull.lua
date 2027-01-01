-- Decompiled with Potassium's decompiler.

local Exterior = workspace:WaitForChild("JazzClub"):WaitForChild("Exterior", 120);

if not Exterior then
    return;
end;

local u1 = {};

local function add(p2: userdata) -- Line: 19
    -- upvalues: u1 (copy)
    if p2:IsA("SurfaceGui") then
        u1[p2] = true;
    end;
end;

for _, descendant in Exterior:GetDescendants() do
    if descendant:IsA("SurfaceGui") then
        u1[descendant] = true;
    end;
end;

Exterior.DescendantAdded:Connect(add);
Exterior.DescendantRemoving:Connect(function(p3) -- Line: 28
    -- upvalues: u1 (copy)
    if p3:IsA("SurfaceGui") then
        u1[p3] = nil;
    end;
end);

while true do
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        local Position = workspace_CurrentCamera.CFrame.Position;
        local v4;

        if Position.Z < 60.5 and Position.Z > -60 then
            v4 = math.abs(Position.X) < 100;
        else
            v4 = false;
        end;

        for i in u1 do
            local v5 = i.Adornee or i.Parent;
            local v6;

            if v4 and (v5 and v5:IsA("BasePart")) then
                local Position2 = v5.Position;
                local v7 = Position2.Z - Position.Z;

                if v7 <= 0.1 then
                    v6 = false;
                else
                    local v8 = (61 - Position.Z) / v7;
                    local v9 = Position.X + (Position2.X - Position.X) * v8;
                    local v10 = math.max(v5.Size.X, v5.Size.Z) / 2 * math.clamp(v8, 0, 1);
                    v6 = math.abs(v9) <= v10 + 9;
                end;
            else
                v6 = true;
            end;

            if i.Enabled ~= v6 then
                i.Enabled = v6;
            end;
        end;
    end;

    task.wait(0.25);
end;