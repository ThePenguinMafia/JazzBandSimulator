-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Season = require(ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared"):WaitForChild("Season"));
local u1 = {
    IceBlue = Color3.fromRGB(120, 190, 250),
    Snow = Color3.fromRGB(236, 246, 255),

    On = function() -- Line: 22, Name: On
        -- upvalues: Season (copy)
        return Season.Xmas == true;
    end
};

function u1.sprig(p2, p3, p4, p5, p6) -- Line: 27
    -- upvalues: u1 (copy)
    if not (u1.On() and p2) then
        return nil;
    end;

    local v7 = p4 or 28;
    local v8 = p6 or 7;
    local v9 = p3 == "TopRight";
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "XmasHolly";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = "rbxassetid://132901907949716";
    ImageLabel.Size = UDim2.fromOffset(v7, v7);
    ImageLabel.AnchorPoint = Vector2.new(v9 and 1 or 0, 0);
    local v10;

    if v9 then
        v10 = UDim2.new(1, v8, 0, -v8);
    else
        v10 = UDim2.fromOffset(-v8, -v8);
    end;

    ImageLabel.Position = v10;
    ImageLabel.Rotation = v9 and 90 or 0;
    ImageLabel.ZIndex = p5 or 8;
    ImageLabel.Active = false;
    ImageLabel.Parent = p2;

    return ImageLabel;
end;

function u1.snowflake(p11, p12, p13) -- Line: 52
    -- upvalues: u1 (copy)
    if not (u1.On() and p11) then
        return nil;
    end;

    local v14 = p12 or 20;
    local u15 = p13 or 8;
    local Frame = Instance.new("Frame");
    Frame.Name = "XmasSnowflake";
    Frame.BackgroundTransparency = 1;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0, 0);
    Frame.Size = UDim2.fromOffset(v14, v14);
    Frame.ZIndex = u15;
    Frame.Active = false;
    Instance.new("UIAspectRatioConstraint").Parent = Frame;

    local function bar(p16, p17, p18, p19, p20) -- Line: 66
        -- upvalues: u1 (ref), u15 (ref), Frame (copy)
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Bar";
        Frame2.BorderSizePixel = 0;
        Frame2.BackgroundColor3 = u1.Snow;
        Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame2.Position = UDim2.fromScale(p16, p17);
        Frame2.Size = UDim2.fromScale(p18, p19);
        Frame2.Rotation = p20;
        Frame2.ZIndex = u15;
        Frame2.Active = false;
        Frame2.Parent = Frame;
    end;

    bar(0.5, 0.5, 0.12, 0.94, 0);
    bar(0.5, 0.5, 0.12, 0.94, 60);
    bar(0.5, 0.5, 0.12, 0.94, 120);

    for i = 0, 5 do
        local math_rad_ret = math.rad(i * 60);
        local v21 = math.sin(math_rad_ret) * 0.28 + 0.5;
        local v22 = 0.5 - math.cos(math_rad_ret) * 0.28;
        local v23 = i;

        for _, v in { -45, 45 } do
            local v24 = v23 * 60 + v;
            local math_rad_ret2 = math.rad(v24);
            local v25 = v21 + math.sin(math_rad_ret2) * 0.09;
            local math_rad_ret3 = math.rad(v24);
            bar(v25, v22 - math.cos(math_rad_ret3) * 0.09, 0.096, 0.18, v24);
        end;
    end;

    Frame.Parent = p11;

    return Frame;
end;

function u1.window(p26) -- Line: 96
    -- upvalues: u1 (copy)
    if not (u1.On() and p26) then
        return;
    end;

    local math_max_ret = math.max(p26.ZIndex + 3, 8);
    u1.sprig(p26, "TopLeft", 30, math_max_ret, 8);
    u1.sprig(p26, "TopRight", 30, math_max_ret, 8);
end;

return u1;