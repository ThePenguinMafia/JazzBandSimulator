-- Decompiled with Potassium's decompiler.

local AssetService = game:GetService("AssetService");
local u1 = {
    Mesh = "rbxassetid://101603133003115",
    Size = Vector3.new(1.739, 3.153, 1.021),
    Lie = 1.392772743091475,
    Rest = 0.29
};
local u2 = nil;
local u3 = false;

local function prepare(u4: userdata) -- Line: 22
    -- upvalues: u1 (copy)
    u4.Name = "Rose";
    u4.Size = u1.Size;
    u4.Anchored = true;
    u4.CanCollide = false;
    u4.CanQuery = false;
    u4.CanTouch = false;
    u4.CastShadow = false;
    u4.Material = Enum.Material.SmoothPlastic;
    u4.Color = Color3.new(1, 1, 1);
    pcall(function() -- Line: 32
        -- upvalues: u4 (copy)
        u4.AudioCanCollide = false;
    end);

    return u4;
end;

function u1.Preload() -- Line: 39
    -- upvalues: u3 (ref), u1 (copy), AssetService (copy), u2 (ref), prepare (copy)
    if u3 or u1.Mesh == "" then
        return;
    end;

    u3 = true;
    task.spawn(function() -- Line: 44
        -- upvalues: AssetService (ref), u1 (ref), u2 (ref), prepare (ref)
        for i = 1, 3 do
            local success, result = pcall(function() -- Line: 46
                -- upvalues: AssetService (ref), u1 (ref)
                return AssetService:CreateMeshPartAsync(Content.fromUri(u1.Mesh), {
                    CollisionFidelity = Enum.CollisionFidelity.Box
                });
            end);

            if success and result then
                u2 = prepare(result);

                return;
            end;

            task.wait(i * 4);
            local _ = i;
        end;
    end);
end;

function u1.Build() -- Line: 59
    -- upvalues: u1 (copy), u2 (ref)
    u1.Preload();
    local v5 = u2;

    if not v5 then
        return nil;
    end;

    local Model = Instance.new("Model");
    Model.Name = "Rose";
    local v6 = v5:Clone();
    v6.CFrame = CFrame.identity;
    v6.Parent = Model;
    Model.PrimaryPart = v6;

    return Model;
end;

return u1;