-- Decompiled with Potassium's decompiler.

local UserInputService = game:GetService("UserInputService");
local CommonUtils = require(script.Parent.Parent:WaitForChild("CommonUtils"));
local InputSlots = require(script.Parent:WaitForChild("InputSlots"));
local u1 = CommonUtils.get("ConnectionUtil");
local DPadUp = Enum.KeyCode.DPadUp;
local M = Enum.KeyCode.M;
local Color3_fromRGB_ret = Color3.fromRGB(18, 18, 21);
local BuilderSans = Enum.Font.BuilderSans;
local Color3_fromRGB_ret2 = Color3.fromRGB(247, 247, 248);
local BuilderSansBold = Enum.Font.BuilderSansBold;
local Color3_fromRGB_ret3 = Color3.fromRGB(247, 247, 248);
local Color3_fromRGB_ret4 = Color3.fromRGB(18, 18, 21);
local u2 = {};

for _, v in {
    Enum.KeyCode.ButtonA,
    Enum.KeyCode.ButtonB,
    Enum.KeyCode.ButtonX,
    Enum.KeyCode.ButtonY,
    Enum.KeyCode.ButtonL1,
    Enum.KeyCode.ButtonR1,
    Enum.KeyCode.ButtonL2,
    Enum.KeyCode.ButtonR2,
    Enum.KeyCode.ButtonL3,
    Enum.KeyCode.ButtonR3,
    Enum.KeyCode.ButtonStart,
    Enum.KeyCode.ButtonSelect,
    Enum.KeyCode.DPadLeft,
    Enum.KeyCode.DPadRight,
    Enum.KeyCode.DPadUp,
    Enum.KeyCode.DPadDown,
    Enum.KeyCode.Thumbstick1,
    Enum.KeyCode.Thumbstick2
} do
    u2[v] = true;
end;

local u3 = {
    [Enum.KeyCode.ButtonCenter] = true,
    [Enum.KeyCode.ButtonUp] = true,
    [Enum.KeyCode.ButtonDown] = true,
    [Enum.KeyCode.ButtonLeft] = true,
    [Enum.KeyCode.ButtonRight] = true
};

local function actionKeyCode(p4: userdata) -- Line: 85
    -- upvalues: UserInputService (copy), u2 (copy), u3 (copy)
    for _, child in p4:GetChildren() do
        if child:IsA("InputBinding") then
            local KeyCode = child.KeyCode;
            local v5;

            if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
                v5 = u2[KeyCode] == true;
            elseif KeyCode == Enum.KeyCode.None then
                v5 = false;
            else
                v5 = not u2[KeyCode] and not u3[KeyCode];
            end;

            if v5 then
                return KeyCode;
            end;
        end;
    end;

    return nil;
end;

local function createEntryFrame(p6: userdata, p7: string, p8: number) -- Line: 105
    local Frame = Instance.new("Frame");
    Frame.Name = p7;
    Frame.LayoutOrder = p8;
    Frame.Size = UDim2.fromOffset(0, 28);
    Frame.AutomaticSize = Enum.AutomaticSize.X;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p6;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingRight = UDim.new(0, 8);
    UIPadding.Parent = Frame;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 4);
    UIListLayout.Parent = Frame;

    return Frame;
end;

local function createKeyIndicator(p9: userdata, p10: any, p11: number) -- Line: 130
    -- upvalues: UserInputService (copy), Color3_fromRGB_ret3 (copy), BuilderSansBold (copy), Color3_fromRGB_ret4 (copy)
    if p10 and UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
        local ImageForKeyCode = UserInputService:GetImageForKeyCode(p10);

        if ImageForKeyCode ~= "" then
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = "Key";
            ImageLabel.LayoutOrder = p11;
            ImageLabel.Size = UDim2.fromOffset(24, 24);
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Image = ImageForKeyCode;
            ImageLabel.Parent = p9;

            return;
        end;
    end;

    local v12;

    if p10 and p10 ~= Enum.KeyCode.None then
        v12 = UserInputService:GetStringForKeyCode(p10, Enum.KeyCodeStringFormat.Abbreviated);

        if v12:match("^%s*$") then
            v12 = p10.Name;
        end;
    else
        v12 = "?";
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Key";
    TextLabel.LayoutOrder = p11;
    TextLabel.AutomaticSize = Enum.AutomaticSize.XY;
    TextLabel.Size = UDim2.new(0, 0, 0, 0);
    TextLabel.BackgroundColor3 = Color3_fromRGB_ret3;
    TextLabel.BackgroundTransparency = 0;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = BuilderSansBold;
    TextLabel.TextSize = 14;
    TextLabel.TextColor3 = Color3_fromRGB_ret4;
    TextLabel.Text = v12;
    TextLabel.Parent = p9;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 2);
    UICorner.Parent = TextLabel;
    local UISizeConstraint = Instance.new("UISizeConstraint");
    UISizeConstraint.MinSize = Vector2.new(10, 10);
    UISizeConstraint.Parent = TextLabel;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingLeft = UDim.new(0, 5);
    UIPadding.PaddingRight = UDim.new(0, 5);
    UIPadding.PaddingTop = UDim.new(0, 1);
    UIPadding.PaddingBottom = UDim.new(0, 2);
    UIPadding.Parent = TextLabel;
end;

local function createLabel(p13: userdata, p14: string, p15: number) -- Line: 183
    -- upvalues: BuilderSans (copy), Color3_fromRGB_ret2 (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Label";
    TextLabel.LayoutOrder = p15;
    TextLabel.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel.Size = UDim2.fromOffset(0, 28);
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Font = BuilderSans;
    TextLabel.TextSize = 18;
    TextLabel.TextColor3 = Color3_fromRGB_ret2;
    TextLabel.Text = p14;
    TextLabel.Parent = p13;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingTop = UDim.new(0, -0);
    UIPadding.PaddingBottom = UDim.new(0, 0);
    UIPadding.Parent = TextLabel;
end;

local u16 = {};
u16.__index = u16;

function u16.new(p17: userdata) -- Line: 211
    -- upvalues: u16 (copy), u1 (copy)
    local v18 = setmetatable({}, u16);
    v18.parent = p17;
    v18.characterContext = nil;
    v18.created = false;
    v18.enabled = false;
    v18.bar = nil;
    v18.connections = u1.new();
    v18.contextConnections = u1.new();

    return v18;
end;

function u16.GetInputContextsParent(p19) -- Line: 226
    return script:FindFirstAncestor("PlayerModule");
end;

function u16.ResolveCharacterContext(p20) -- Line: 230
    local InputContextsParent = p20:GetInputContextsParent();

    if InputContextsParent then
        InputContextsParent = InputContextsParent:FindFirstChild("InputContexts");
    end;

    if InputContextsParent then
        return InputContextsParent:FindFirstChild("CharacterContext");
    end;

    return nil;
end;

function u16.ResolveAndBind(u21) -- Line: 239
    u21.connections:disconnect("ResolveWatcher");
    local v22 = u21:ResolveCharacterContext();

    if v22 then
        u21:BindCharacterContext(v22);

        return;
    end;

    local InputContextsParent = u21:GetInputContextsParent();

    if not InputContextsParent then
        return;
    end;

    local function bindWhenCharacterContextReady(p23: userdata) -- Line: 253
        -- upvalues: u21 (copy)
        local CharacterContext = p23:FindFirstChild("CharacterContext");

        if not CharacterContext then
            u21.connections:trackConnection("ResolveWatcher", p23.ChildAdded:Connect(function(p24) -- Line: 262
                -- upvalues: u21 (ref)
                if p24.Name == "CharacterContext" then
                    u21.connections:disconnect("ResolveWatcher");
                    u21:BindCharacterContext(p24);
                end;
            end));

            return;
        end;

        u21.connections:disconnect("ResolveWatcher");
        u21:BindCharacterContext(CharacterContext);
    end;

    local InputContexts = InputContextsParent:FindFirstChild("InputContexts");

    if InputContexts then
        bindWhenCharacterContextReady(InputContexts);

        return;
    end;

    u21.connections:trackConnection("ResolveWatcher", InputContextsParent.ChildAdded:Connect(function(p25) -- Line: 278
        -- upvalues: bindWhenCharacterContextReady (copy)
        if p25.Name == "InputContexts" then
            bindWhenCharacterContextReady(p25);
        end;
    end));
end;

function u16.BindCharacterContext(u26: table, p27: userdata?) -- Line: 286
    -- upvalues: InputSlots (copy)
    u26.characterContext = p27;
    u26.contextConnections:disconnectAll();

    if p27 then
        local function watchAction(p28: userdata) -- Line: 292
            -- upvalues: u26 (copy)
            u26.contextConnections:trackConnection(p28.Name .. "_Enabled", p28:GetPropertyChangedSignal("Enabled"):Connect(function() -- Line: 295
                -- upvalues: u26 (ref)
                u26:Rebuild();
            end));
            u26.contextConnections:trackConnection(p28.Name .. "_AttributeChanged", p28.AttributeChanged:Connect(function() -- Line: 301
                -- upvalues: u26 (ref)
                u26:Rebuild();
            end));
            u26.contextConnections:trackConnection(p28.Name .. "_DisplayName", p28:GetPropertyChangedSignal("DisplayName"):Connect(function() -- Line: 307
                -- upvalues: u26 (ref)
                u26:Rebuild();
            end));
        end;

        for i = 1, InputSlots.GetNumAbilitySlots() do
            local v29 = p27:FindFirstChild("AbilityAction" .. i);
            local v30;

            if v29 then
                watchAction(v29);
                v30 = i;
            else
                v30 = i;
            end;
        end;

        u26.contextConnections:trackConnection("ChildAdded", p27.ChildAdded:Connect(function(p31) -- Line: 320
            -- upvalues: watchAction (copy), u26 (copy)
            if p31:IsA("InputAction") and string.match(p31.Name, "^AbilityAction%d+$") then
                watchAction(p31);
                u26:Rebuild();
            end;
        end));
        u26.contextConnections:trackConnection("ChildRemoved", p27.ChildRemoved:Connect(function(p32) -- Line: 329
            -- upvalues: u26 (copy)
            if p32:IsA("InputAction") and string.match(p32.Name, "^AbilityAction%d+$") then
                u26.contextConnections:disconnect(p32.Name .. "_Enabled");
                u26.contextConnections:disconnect(p32.Name .. "_AttributeChanged");
                u26.contextConnections:disconnect(p32.Name .. "_DisplayName");
                u26:Rebuild();
            end;
        end));
    end;

    u26:Rebuild();
end;

function u16.IsVisiblePlatform(p33) -- Line: 343
    -- upvalues: UserInputService (copy)
    local PreferredInput = UserInputService.PreferredInput;

    return PreferredInput == Enum.PreferredInput.KeyboardAndMouse and true or PreferredInput == Enum.PreferredInput.Gamepad;
end;

function u16.Enable(p34: table, p35: boolean) -- Line: 348
    if p34.enabled == p35 then
        return;
    end;

    p34.enabled = p35;

    if p35 and not p34.created then
        p34:Create();
        p34.created = true;
    end;

    p34:Rebuild();
end;

function u16.CreateEntry(p36: table, p37: number, p38: string, p39: any) -- Line: 362
    -- upvalues: createEntryFrame (copy), createKeyIndicator (copy), createLabel (copy)
    local v40 = createEntryFrame(p36.bar, "Slot" .. p37, p37);
    createKeyIndicator(v40, p39, 1);
    createLabel(v40, p38, 2);
end;

function u16.CreateActionEntry(p41: table, p42: string, p43: number, p44: string, p45: any) -- Line: 369
    -- upvalues: createEntryFrame (copy), createKeyIndicator (copy), createLabel (copy)
    local v46 = createEntryFrame(p41.bar, p42, p43);
    createKeyIndicator(v46, p45, 1);
    createLabel(v46, p44, 2);
end;

function u16.Rebuild(p47) -- Line: 381
    -- upvalues: UserInputService (copy), InputSlots (copy), DPadUp (copy), M (copy), actionKeyCode (copy)
    if not p47.bar then
        return;
    end;

    for _, child in p47.bar:GetChildren() do
        if child:IsA("Frame") then
            child:Destroy();
        end;
    end;

    local characterContext = p47.characterContext;

    if not (p47.enabled and (p47:IsVisiblePlatform() and characterContext)) then
        p47.bar.Visible = false;

        return;
    end;

    local v48 = false;
    local PreferredInput = UserInputService.PreferredInput;

    if #InputSlots.GetAbilitiesInOverflow() > 0 then
        local v49;

        if PreferredInput == Enum.PreferredInput.Gamepad then
            v49 = DPadUp;
        elseif PreferredInput == Enum.PreferredInput.KeyboardAndMouse then
            v49 = M;
        else
            v49 = nil;
        end;

        if v49 then
            p47:CreateActionEntry("MoreActions", InputSlots.GetNumAbilitySlots() + 1, "More Actions", v49);
            v48 = true;
        end;
    end;

    for i = 1, InputSlots.GetNumAbilitySlots() do
        local v50 = characterContext:FindFirstChild("AbilityAction" .. i);
        local v51;

        if v50 and v50.Enabled then
            local DisplayName = v50.DisplayName;

            if type(DisplayName) == "string" and DisplayName ~= "" then
                p47:CreateEntry(i, DisplayName, (actionKeyCode(v50)));
                v51 = i;
                v48 = true;
            else
                v51 = i;
            end;
        else
            v51 = i;
        end;
    end;

    p47.bar.Visible = v48;
end;

function u16.Create(u52) -- Line: 429
    -- upvalues: Color3_fromRGB_ret (copy), UserInputService (copy), InputSlots (copy)
    if not u52.parent then
        return;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "AbilityKeybindBar";
    Frame.AnchorPoint = Vector2.new(1, 1);
    Frame.Position = UDim2.new(1, -17, 1, -17);
    Frame.Size = UDim2.fromOffset(0, 28);
    Frame.AutomaticSize = Enum.AutomaticSize.XY;
    Frame.BackgroundColor3 = Color3_fromRGB_ret;
    Frame.BackgroundTransparency = 0.4;
    Frame.BorderSizePixel = 0;
    Frame.Visible = false;
    Frame.Parent = u52.parent;
    u52.bar = Frame;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(1, 0);
    UICorner.Parent = Frame;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingLeft = UDim.new(0, 16);
    UIPadding.PaddingRight = UDim.new(0, 12);
    UIPadding.PaddingTop = UDim.new(0, 4);
    UIPadding.PaddingBottom = UDim.new(0, 4);
    UIPadding.Parent = Frame;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 8);
    UIListLayout.Parent = Frame;
    u52.connections:trackConnection("PreferredInput", UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function() -- Line: 468
        -- upvalues: u52 (copy)
        u52:Rebuild();
    end));
    u52.connections:trackConnection("SlotMapChanged", InputSlots.GetSlotMapChangedSignal():Connect(function() -- Line: 475
        -- upvalues: u52 (copy)
        u52:Rebuild();
    end));
    u52.connections:trackConnection("ParentDestroying", u52.parent.Destroying:Connect(function() -- Line: 482
        -- upvalues: u52 (copy)
        u52:Teardown();
    end));
    u52:ResolveAndBind();
end;

function u16.Teardown(p53) -- Line: 490
    p53.connections:disconnectAll();
    p53.contextConnections:disconnectAll();

    if p53.bar then
        p53.bar:Destroy();
        p53.bar = nil;
    end;

    p53.created = false;
end;

return u16;