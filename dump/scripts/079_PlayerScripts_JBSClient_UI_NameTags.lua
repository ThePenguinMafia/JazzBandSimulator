-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local UITheme = require(Shared.UITheme);
local HeadTop = require(script.Parent.Parent.Gameplay.HeadTop);
local TitlePlate = require(script.Parent.Parent.Gameplay.TitlePlate);
local u1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(246, 206, 98);
local u2 = {};

local function build(p3) -- Line: 34
    -- upvalues: HeadTop (copy), UITheme (copy), TitlePlate (copy)
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "JBS_Tag";
    BillboardGui.Size = UDim2.fromOffset(HeadTop.WIDTH, HeadTop.NAME_H);
    BillboardGui.SizeOffset = HeadTop.SizeOffset;
    BillboardGui.StudsOffset = Vector3.new(0, 2, HeadTop.FORWARD);
    BillboardGui.MaxDistance = 90;
    BillboardGui.LightInfluence = 0;
    BillboardGui.ResetOnSpawn = false;
    BillboardGui.ClipsDescendants = false;
    BillboardGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "PlayerName";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Size = UDim2.new(1, 0, 0, HeadTop.NAME_H);
    TextLabel.FontFace = UITheme.Font.BodyBold;
    TextLabel.TextSize = HeadTop.NAME_SIZE;
    TextLabel.TextColor3 = UITheme.Color.Cream;
    TextLabel.TextStrokeTransparency = 0.2;
    TextLabel.Parent = BillboardGui;

    return BillboardGui, TextLabel, TitlePlate.Build(BillboardGui, "", {
        Name = "Title",
        Height = HeadTop.PLATE_H,
        TextSize = HeadTop.PLATE_TEXT,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, TitlePlate.RowTop)
    });
end;

local function plateShows(p4) -- Line: 60
    local JBS_Plate = p4:FindFirstChild("JBS_Plate");

    if not (JBS_Plate and (JBS_Plate:IsA("BillboardGui") and JBS_Plate.Enabled)) then
        return false;
    end;

    local Adornee = JBS_Plate.Adornee;
    local v5;

    if Adornee == nil then
        v5 = false;
    else
        v5 = Adornee:IsDescendantOf(workspace);
    end;

    return v5;
end;

local function drop(p6) -- Line: 69
    -- upvalues: u2 (copy)
    local v7 = u2[p6];
    u2[p6] = nil;

    if v7 then
        for _, v in v7.Conns do
            v:Disconnect();
        end;

        if v7.Gui then
            v7.Gui:Destroy();
        end;
    end;
end;

local u8 = nil;

local function bind(u9, p10) -- Line: 84
    -- upvalues: u2 (copy), u8 (ref)
    local v11 = u2[u9];
    u2[u9] = nil;

    if v11 then
        for _, v in v11.Conns do
            v:Disconnect();
        end;

        if v11.Gui then
            v11.Gui:Destroy();
        end;
    end;

    local u12 = {
        Gui = nil,
        Name = nil,
        Sub = nil,
        Character = p10,
        Conns = {}
    };
    u2[u9] = u12;

    local function changed(p13) -- Line: 88
        -- upvalues: u12 (copy), u8 (ref), u9 (copy)
        if p13.Name == "Head" or (p13.Name == "JBS_Plate" or (p13 == u12.Gui or (p13:IsA("Accessory") or p13:IsA("Humanoid")))) then
            task.defer(u8, u9);
        end;
    end;

    table.insert(u12.Conns, p10.ChildAdded:Connect(changed));
    table.insert(u12.Conns, p10.ChildRemoved:Connect(changed));
    table.insert(u12.Conns, p10.AncestryChanged:Connect(function() -- Line: 95
        -- upvalues: u8 (ref), u9 (copy)
        task.defer(u8, u9);
    end));

    return u12;
end;

u8 = function(p14) -- Line: 102, Name: ensure
    -- upvalues: Players (copy), u2 (copy), bind (copy), build (copy), HeadTop (copy), Color3_fromRGB_ret (copy), UITheme (copy)
    if p14.Parent ~= Players then
        local v15 = u2[p14];
        u2[p14] = nil;

        if v15 then
            for _, v in v15.Conns do
                v:Disconnect();
            end;

            if v15.Gui then
                v15.Gui:Destroy();
            end;
        end;

        return;
    end;

    local Character = p14.Character;

    if not Character then
        local v16 = u2[p14];
        u2[p14] = nil;

        if v16 then
            for _, v in v16.Conns do
                v:Disconnect();
            end;

            if v16.Gui then
                v16.Gui:Destroy();
            end;
        end;

        return;
    end;

    local v17 = u2[p14];

    if not v17 or v17.Character ~= Character then
        v17 = bind(p14, Character);
    end;

    local Head = Character:FindFirstChild("Head");

    if not (Head and (Head:IsA("BasePart") and Head:IsDescendantOf(workspace))) then
        return;
    end;

    if v17.Gui and v17.Gui.Parent == Character then
        if v17.Gui.Adornee ~= Head then
            v17.Gui.Adornee = Head;
        end;
    else
        if v17.Gui then
            v17.Gui:Destroy();
        end;

        local v18, v19, v20 = build(Character);
        v17.Gui = v18;
        v17.Name = v19;
        v17.Sub = v20;
        v17.Gui.Adornee = Head;
        v17.Gui.Parent = Character;
    end;

    local v21 = Character:FindFirstChildOfClass("Humanoid");

    if v21 and v21.DisplayDistanceType ~= Enum.HumanoidDisplayDistanceType.None then
        v21.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
    end;

    local v22 = HeadTop.Rise(Character, Head);

    if math.abs(v17.Gui.StudsOffset.Y - v22) > 0.05 then
        v17.Gui.StudsOffset = Vector3.new(0, v22, HeadTop.FORWARD);
    end;

    local v23 = p14:GetAttribute("JBS_VIP") == true;
    local v24;

    if v23 then
        v24 = "★ " .. p14.DisplayName;
    else
        v24 = p14.DisplayName;
    end;

    if v17.Name.Text ~= v24 then
        v17.Name.Text = v24;
    end;

    local v25;

    if v23 then
        v25 = Color3_fromRGB_ret;
    else
        v25 = UITheme.Color.Cream;
    end;

    v17.Name.TextColor3 = v25;
    local Name = v17.Name;
    local v26;

    if v23 then
        v26 = Color3.fromRGB(60, 38, 8);
    else
        v26 = Color3.new(0, 0, 0);
    end;

    Name.TextStrokeColor3 = v26;
    local Attribute = p14:GetAttribute("JBS_Title");
    v17.Sub.SetTitle(Attribute);
    HeadTop.Size(v17.Gui, HeadTop.WIDTH, HeadTop.Stack(v17.Name, v17.Sub, nil));
    local Gui = v17.Gui;
    local JBS_Plate = Character:FindFirstChild("JBS_Plate");
    local v27;

    if JBS_Plate and (JBS_Plate:IsA("BillboardGui") and JBS_Plate.Enabled) then
        local Adornee = JBS_Plate.Adornee;

        if Adornee == nil then
            v27 = false;
        else
            v27 = Adornee:IsDescendantOf(workspace);
        end;
    else
        v27 = false;
    end;

    Gui.Enabled = not v27;
end;

local function safeEnsure(p28) -- Line: 155
    -- upvalues: u8 (ref), u1 (copy)
    local success, result = pcall(u8, p28);

    if not (success or u1.Warned) then
        u1.Warned = true;
        warn("[JBS UI] NameTags: " .. tostring(result));
    end;
end;

local function hook(u29) -- Line: 163
    -- upvalues: u8 (ref), u1 (copy)
    u29.CharacterAdded:Connect(function() -- Line: 164
        -- upvalues: u29 (copy), u8 (ref), u1 (ref)
        local success, result = pcall(u8, u29);

        if not (success or u1.Warned) then
            u1.Warned = true;
            warn("[JBS UI] NameTags: " .. tostring(result));
        end;
    end);

    for _, v in { "JBS_Title", "JBS_VIP" } do
        u29:GetAttributeChangedSignal(v):Connect(function() -- Line: 168
            -- upvalues: u29 (copy), u8 (ref), u1 (ref)
            local success, result = pcall(u8, u29);

            if not (success or u1.Warned) then
                u1.Warned = true;
                warn("[JBS UI] NameTags: " .. tostring(result));
            end;
        end);
    end;

    u29:GetPropertyChangedSignal("DisplayName"):Connect(function() -- Line: 172
        -- upvalues: u29 (copy), u8 (ref), u1 (ref)
        local success, result = pcall(u8, u29);

        if not (success or u1.Warned) then
            u1.Warned = true;
            warn("[JBS UI] NameTags: " .. tostring(result));
        end;
    end);
    local success, result = pcall(u8, u29);

    if not (success or u1.Warned) then
        u1.Warned = true;
        warn("[JBS UI] NameTags: " .. tostring(result));
    end;
end;

function u1.Start(p30, p31) -- Line: 178
    -- upvalues: Players (copy), hook (copy), drop (copy), u8 (ref), u1 (copy)
    if p31 and p31.Mock then
        return;
    end;

    Players.PlayerAdded:Connect(hook);

    for _, v in Players:GetPlayers() do
        task.spawn(hook, v);
    end;

    Players.PlayerRemoving:Connect(drop);
    task.spawn(function() -- Line: 187
        -- upvalues: Players (ref), u8 (ref), u1 (ref)
        while true do
            task.wait(1);
            debug.profilebegin("JBS NameTags");

            for _, v in Players:GetPlayers() do
                local success, result = pcall(u8, v);

                if not (success or u1.Warned) then
                    u1.Warned = true;
                    warn("[JBS UI] NameTags: " .. tostring(result));
                end;
            end;

            debug.profileend();
        end;
    end);
end;

function u1.DevState() -- Line: 200
    -- upvalues: u2 (copy)
    local v32 = {};

    for i, v in u2 do
        local Gui = v.Gui;
        local v33 = tostring(i.UserId);
        local v34 = {};
        v34.Name = v.Name and v.Name.Text;
        v34.Title = v.Sub and v.Sub.Title;
        local v35;

        if Gui == nil then
            v35 = false;
        else
            v35 = Gui.Enabled;
        end;

        v34.Enabled = v35;
        local v36;

        if Gui == nil then
            v36 = false;
        else
            v36 = Gui.Parent ~= nil;
        end;

        v34.Parent = v36;
        local v37;

        if Gui == nil or (Gui.Adornee == nil or Gui.Adornee ~= v.Character:FindFirstChild("Head")) then
            v37 = false;
        else
            v37 = Gui.Adornee:IsDescendantOf(workspace);
        end;

        v34.Adorned = v37;

        if Gui then
            Gui = Gui.StudsOffset.Y;
        end;

        v34.Rise = Gui;
        local JBS_Plate = v.Character:FindFirstChild("JBS_Plate");
        local v38;

        if JBS_Plate and (JBS_Plate:IsA("BillboardGui") and JBS_Plate.Enabled) then
            local Adornee = JBS_Plate.Adornee;

            if Adornee == nil then
                v38 = false;
            else
                v38 = Adornee:IsDescendantOf(workspace);
            end;
        else
            v38 = false;
        end;

        v34.Plate = v38;
        v32[v33] = v34;
    end;

    return v32;
end;

return u1;