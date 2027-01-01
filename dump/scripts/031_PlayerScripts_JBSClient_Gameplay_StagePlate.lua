-- Decompiled with Potassium's decompiler.

local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
require(Shared.Chairs);
local UITheme = require(Shared.UITheme);
local HeadTop = require(script.Parent:WaitForChild("HeadTop"));
local TitlePlate = require(script.Parent:WaitForChild("TitlePlate"));
local u9 = {
    Dress = function(p1, p2, p3) -- Line: 17, Name: Dress
        -- upvalues: UITheme (copy), HeadTop (copy)
        local Plate = p1.Plate;
        local PlayerName = Plate.PlayerName;
        local Title = Plate.Title;
        local v4 = p2:GetAttribute("JBS_VIP") == true;
        local v5;

        if v4 then
            v5 = "★ " .. p2.DisplayName;
        else
            v5 = p2.DisplayName;
        end;

        PlayerName.Text = v5;
        local v6;

        if v4 then
            v6 = Color3.fromRGB(246, 206, 98);
        else
            v6 = UITheme.Color.Cream;
        end;

        PlayerName.TextColor3 = v6;
        local v7;

        if v4 then
            v7 = Color3.fromRGB(60, 38, 8);
        else
            v7 = Color3.new(0, 0, 0);
        end;

        PlayerName.TextStrokeColor3 = v7;
        local Attribute = p2:GetAttribute("JBS_Title");
        p1.TitlePlate.SetTitle(Attribute);
        Title.Visible = p1.TitlePlate.Title ~= "";
        HeadTop.Size(Plate, HeadTop.WIDTH, HeadTop.Stack(PlayerName, p1.TitlePlate, Title));
        local Adornee = Plate.Adornee;

        if Adornee and Adornee:IsA("BasePart") then
            local v8 = HeadTop.Rise(p1.Model, Adornee);

            if math.abs(Plate.StudsOffset.Y - v8) > 0.05 then
                Plate.StudsOffset = Vector3.new(0, v8, HeadTop.FORWARD);
            end;
        end;
    end
};

function u9.Make(p10, p11, p12) -- Line: 39
    -- upvalues: HeadTop (copy), UITheme (copy), TitlePlate (copy), u9 (copy)
    if p10.Plate then
        p10.Plate:Destroy();
        p10.Plate = nil;
    end;

    if not p11 then
        return;
    end;

    local Head = p10.Model:FindFirstChild("Head");

    if not Head then
        return;
    end;

    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "JBS_Plate";
    BillboardGui.Size = UDim2.fromOffset(HeadTop.WIDTH, 42);
    BillboardGui.SizeOffset = HeadTop.SizeOffset;
    BillboardGui.MaxDistance = 140;
    BillboardGui.LightInfluence = 0;
    BillboardGui.ClipsDescendants = false;
    BillboardGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    BillboardGui.Adornee = Head;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "PlayerName";
    TextLabel.BackgroundTransparency = 1;
    local NAME_SIZE = HeadTop.NAME_SIZE;
    local Cream = UITheme.Color.Cream;
    TextLabel.FontFace = UITheme.Font.BodyBold;
    TextLabel.TextSize = NAME_SIZE;
    TextLabel.TextColor3 = Cream;
    TextLabel.TextStrokeTransparency = 0.35;
    TextLabel.Parent = BillboardGui;
    local Frame = Instance.new("Frame");
    Frame.Name = "Title";
    Frame.BackgroundTransparency = 1;
    Frame.Parent = BillboardGui;
    p10.TitlePlate = TitlePlate.Build(Frame, "", {
        Height = HeadTop.PLATE_H,
        TextSize = HeadTop.PLATE_TEXT,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, TitlePlate.RowTop)
    });
    p10.Plate = BillboardGui;
    u9.Dress(p10, p11, p12);
    BillboardGui.Parent = p10.Model;
end;

return u9;