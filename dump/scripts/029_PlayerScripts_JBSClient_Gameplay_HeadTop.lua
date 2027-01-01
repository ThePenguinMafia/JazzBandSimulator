-- Decompiled with Potassium's decompiler.

local u8 = {
    SizeOffset = Vector2.new(0, 0.5),
    FORWARD = 1,

    Rise = function(p1, p2) -- Line: 16, Name: Rise
        local v3 = p2.Size.Y / 2;

        for _, child in p1:GetChildren() do
            local v4 = child:IsA("Accessory") and child:FindFirstChild("Handle");

            if v4 and (v4:IsA("BasePart") and v4:FindFirstChildWhichIsA("Attachment")) then
                local v5 = p2.CFrame:ToObjectSpace(v4.CFrame);
                local v6 = v4.Size / 2;

                if (v5.Position * Vector3.new(1, 0, 1)).Magnitude < 2 then
                    local v7 = math.abs(v5.XVector.Y) * v6.X + math.abs(v5.YVector.Y) * v6.Y + math.abs(v5.ZVector.Y) * v6.Z;
                    v3 = math.max(v3, v5.Position.Y + v7);
                end;
            end;
        end;

        return math.clamp(v3 + 0.3, 1.1, 4.2);
    end,

    WIDTH = 220,
    NAME_H = 18,
    NAME_SIZE = 16,
    PLATE_H = 24,
    PLATE_TEXT = 16
};

function u8.Stack(p9, p10, p11) -- Line: 54
    -- upvalues: u8 (copy)
    local v12;

    if p10.Title == "" then
        v12 = 0;
    else
        local v13 = p10.Above() + 1;
        p10.Frame.Position = UDim2.new(0.5, 0, 0, v13);
        v12 = v13 + (p10.Drawn or p10.Height) + p10.Below() + 1;
    end;

    if p11 then
        local UDim2_fromOffset_ret = UDim2.fromOffset(0, 0);
        local UDim2_new_ret = UDim2.new(1, 0, 0, v12);
        p11.Position = UDim2_fromOffset_ret;
        p11.Size = UDim2_new_ret;
    end;

    local UDim2_fromOffset_ret = UDim2.fromOffset(0, v12);
    local UDim2_new_ret = UDim2.new(1, 0, 0, u8.NAME_H);
    p9.Position = UDim2_fromOffset_ret;
    p9.Size = UDim2_new_ret;

    return v12 + u8.NAME_H;
end;

function u8.ScaleAt(p14) -- Line: 73
    if p14 <= 26 then
        return 1;
    end;

    local v15 = math.floor((26 / p14) ^ 0.6 * 20 + 0.5) / 20;

    return math.max(0.55, v15);
end;

local RunService = game:GetService("RunService");
local u16 = {};
local u17 = nil;

local function apply(p18, p19) -- Line: 84
    local math_floor_ret = math.floor(p19.W * p19.S + 0.5);
    local math_floor_ret2 = math.floor(p19.H * p19.S + 0.5);

    if p18.Size.X.Offset ~= math_floor_ret or p18.Size.Y.Offset ~= math_floor_ret2 then
        p18.Size = UDim2.fromOffset(math_floor_ret, math_floor_ret2);
    end;

    if p19.Scale.Scale ~= p19.S then
        p19.Scale.Scale = p19.S;
    end;
end;

local function look() -- Line: 94
    -- upvalues: u16 (copy), u8 (copy), apply (copy), u17 (ref)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera.CFrame.Position;
    end;

    local v20 = false;

    for i, v in u16 do
        if i.Parent == nil then
            u16[i] = nil;
        else
            v20 = true;
            local Adornee = i.Adornee;

            if workspace_CurrentCamera and (i.Enabled and (Adornee and Adornee:IsA("BasePart"))) then
                local v21 = u8.ScaleAt((Adornee.Position - workspace_CurrentCamera).Magnitude);

                if v21 ~= v.S then
                    v.S = v21;
                    apply(i, v);
                end;
            end;
        end;
    end;

    if not v20 and u17 then
        u17:Disconnect();
        u17 = nil;
    end;
end;

function u8.Size(p22, p23, p24) -- Line: 121
    -- upvalues: u16 (copy), u8 (copy), u17 (ref), RunService (copy), look (copy), apply (copy)
    local v25 = u16[p22];

    if not v25 then
        local Far = p22:FindFirstChild("Far");

        if not Far then
            Far = Instance.new("UIScale");
            Far.Name = "Far";
            Far.Parent = p22;
        end;

        v25 = {
            S = 1,
            Scale = Far,
            W = p23,
            H = p24
        };
        u16[p22] = v25;
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local Adornee = p22.Adornee;

        if workspace_CurrentCamera and (Adornee and Adornee:IsA("BasePart")) then
            v25.S = u8.ScaleAt((Adornee.Position - workspace_CurrentCamera.CFrame.Position).Magnitude);
        end;

        if not u17 then
            local u26 = 0;
            u17 = RunService.Heartbeat:Connect(function(p27) -- Line: 138
                -- upvalues: u26 (ref), look (ref)
                u26 = u26 - p27;

                if u26 <= 0 then
                    u26 = 0.12;
                    look();
                end;
            end);
        end;
    end;

    v25.W = p23;
    v25.H = p24;
    apply(p22, v25);
end;

function u8.DevScale(p28) -- Line: 152
    -- upvalues: u16 (copy)
    local v29 = u16[p28];

    if v29 then
        v29 = v29.S;
    end;

    return v29;
end;

return u8;