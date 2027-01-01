-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local u1 = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("ConnectionUtil");
local u2 = require(script.Parent:WaitForChild("AvatarAbilitiesInterface")).get(Players.LocalPlayer);
local InputSlots = require(script.Parent:WaitForChild("InputSlots"));
local AbilityButton = require(script.Parent:WaitForChild("AbilityButton"));
local u3 = { 28, 44 };
local u4 = { 36, 56 };
local u5 = { 16, 12 };
local u6 = { 16, 12 };

local function IsPortrait() -- Line: 32
    -- upvalues: Players (copy)
    local v7 = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if v7 then
        return v7.CurrentScreenOrientation == Enum.ScreenOrientation.Portrait;
    end;

    return false;
end;

local u8 = {};
u8.__index = u8;

function u8.new(p9) -- Line: 49
    -- upvalues: u8 (copy), u1 (copy)
    local v10 = setmetatable({}, u8);
    v10.parentUIFrame = p9;
    v10.managedButtons = {};
    v10.created = false;
    v10.enabled = false;
    v10.enabledChangedEvent = Instance.new("BindableEvent");
    v10.selectionMode = false;
    v10.selectedVisibleSlot = 1;
    v10.numVisibleSlots = 0;
    v10.abilityButtonsByVisibleSlot = {};
    v10.selectionRing = nil;
    v10.activeActionSlot = nil;
    v10.activeButton = nil;
    v10.scrollHighlightDirection = "none";
    v10.connections = u1.new();
    v10.inputFolder = nil;
    v10.navContext = nil;

    return v10;
end;

function u8.Enable(p11, p12) -- Line: 74
    if p11.enabled == p12 then
        return;
    end;

    p11.enabled = p12;

    if p12 and not p11.created then
        p11:Create();
        p11.created = true;
    end;

    if not p12 then
        p11:ExitSelectionMode();
    end;

    if p11.created then
        p11:UpdateInputMode();
    end;

    p11.enabledChangedEvent:Fire();
end;

function u8.CreateOverflowScrollButton(u13: table, u14: string) -- Line: 96
    -- upvalues: Players (copy), u3 (copy), u4 (copy), u5 (copy), u6 (copy), InputSlots (copy), u1 (copy), u8 (copy)
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = "ScrollButton";
    ImageButton.BackgroundTransparency = 1;
    ImageButton.Image = "rbxassetid://120193229129639";
    ImageButton.PressedImage = "rbxassetid://122643389561468";
    ImageButton.Parent = u13.parentUIFrame;

    local function ResizeButton() -- Line: 104
        -- upvalues: u13 (copy), Players (ref), u3 (ref), u4 (ref), u5 (ref), u6 (ref), InputSlots (ref), ImageButton (copy), u14 (copy)
        local math_min_ret = math.min(u13.parentUIFrame.AbsoluteSize.x, u13.parentUIFrame.AbsoluteSize.y);
        local v15 = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");
        local v16;

        if v15 then
            v16 = v15.CurrentScreenOrientation == Enum.ScreenOrientation.Portrait;
        else
            v16 = false;
        end;

        local v17 = math_min_ret <= 500;
        local v18 = v17 and u3 or u4;
        local v19 = v17 and u5 or u6;
        local v20 = v18[1];
        local v21 = v18[2];
        local v22 = v19[1];
        local v23 = v19[2];
        local v24 = 0.5 * (v21 - v20);
        local NumOverflowSlots = InputSlots.GetNumOverflowSlots();
        local v25 = NumOverflowSlots * (v17 and 44 or 56) + (NumOverflowSlots + 1) * (v17 and 8 or 10);
        ImageButton.Size = UDim2.fromOffset(v20, v21);

        if u14 == "previous" then
            if v16 then
                ImageButton.Position = UDim2.new(1, -v22 - v21 + v24, 0, v23 + v20 + v25 - v24);
                ImageButton.Rotation = 270;

                return;
            end;

            ImageButton.Position = UDim2.new(1, -v22 - 2 * v20 - v25, 0, v23);
            ImageButton.Rotation = 0;

            return;
        end;

        if v16 then
            ImageButton.Position = UDim2.new(1, -v22 - v21 + v24, 0, v23 - v24);
            ImageButton.Rotation = 90;

            return;
        end;

        ImageButton.Position = UDim2.new(1, -v22 - v20, 0, v23);
        ImageButton.Rotation = 180;
    end;

    ResizeButton();
    local u26 = u1.new();
    u26:trackConnection("ParentResize", u13.parentUIFrame:GetPropertyChangedSignal("AbsoluteSize"):Connect(ResizeButton));
    ImageButton.Activated:Connect(function() -- Line: 161
        -- upvalues: u14 (copy), InputSlots (ref)
        if u14 == "previous" then
            InputSlots.setOverflowScrollIndex(InputSlots.getOverflowScrollIndex() + 1);

            return;
        end;

        InputSlots.setOverflowScrollIndex(InputSlots.getOverflowScrollIndex() - 1);
    end);
    ImageButton.Destroying:Connect(function() -- Line: 169
        -- upvalues: u26 (copy)
        u26:disconnectAll();
    end);
    ImageButton.Selectable = false;

    if u8.IsGamepad() then
        ImageButton.Active = false;
        ImageButton.AutoButtonColor = false;
    end;

    return ImageButton;
end;

function u8.SetScrollHighlight(p27: table, p28: string) -- Line: 183
    if p27.scrollHighlightDirection == p28 then
        return;
    end;

    p27.scrollHighlightDirection = p28;

    if p27.created then
        p27:CreateButtons();
    end;
end;

function u8.GetScrollDirectionForMove(p29: table, p30: string) -- Line: 193
    -- upvalues: InputSlots (copy)
    if not (p29.selectionMode and (not p29.activeActionSlot and p30 ~= "none")) then
        return "none";
    end;

    local v31 = #InputSlots.GetAbilitiesInOverflow() - InputSlots.GetNumOverflowSlots();
    local math_max_ret = math.max(0, v31);
    local OverflowScrollIndex = InputSlots.getOverflowScrollIndex();
    local v32 = p29.selectedVisibleSlot + (p30 == "previous" and 1 or -1);

    return v32 < 1 and OverflowScrollIndex > 0 and "next" or (p29.numVisibleSlots < v32 and OverflowScrollIndex < math_max_ret and "previous" or "none");
end;

function u8.IsGamepad() -- Line: 212
    -- upvalues: UserInputService (copy)
    return UserInputService.PreferredInput == Enum.PreferredInput.Gamepad;
end;

function u8.IsKeyboardMouse() -- Line: 216
    -- upvalues: UserInputService (copy)
    return UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse;
end;

function u8.SupportsSelection() -- Line: 220
    -- upvalues: u8 (copy)
    return u8.IsGamepad() or u8.IsKeyboardMouse();
end;

function u8.EnsureSelectionRing(p33) -- Line: 224
    if p33.selectionRing then
        return;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "SelectionRing";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.new(1, 8, 1, 8);
    Frame.Position = UDim2.fromOffset(-4, -4);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(1, 0);
    UICorner.Parent = Frame;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Thickness = 3;
    UIStroke.Color = Color3.new(1, 1, 1);
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Parent = Frame;
    p33.selectionRing = Frame;
end;

function u8.EnsureInputObjects(u34) -- Line: 248
    if u34.inputFolder then
        return;
    end;

    local AbilitiesOverflowInput = script:FindFirstChild("AbilitiesOverflowInput");

    if AbilitiesOverflowInput then
        AbilitiesOverflowInput:Destroy();
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "AbilitiesOverflowInput";
    local InputContext = Instance.new("InputContext");
    InputContext.Name = "AbilitiesOverflowNavContext";
    InputContext.Priority = 500;
    InputContext.Sink = true;
    InputContext.Enabled = false;
    InputContext.Parent = Folder;

    local function createNavAction(p35, p36) -- Line: 268
        -- upvalues: InputContext (copy)
        local InputAction = Instance.new("InputAction");
        InputAction.Name = p35;
        InputAction.Type = Enum.InputActionType.Bool;
        InputAction.Parent = InputContext;

        for i, v in p36 do
            local InputBinding = Instance.new("InputBinding");
            InputBinding.Name = "Binding" .. i;
            InputBinding.KeyCode = v;
            InputBinding.Parent = InputAction;
        end;

        return InputAction;
    end;

    local v37 = createNavAction("NavPreviousAction", { Enum.KeyCode.ButtonL1, Enum.KeyCode.DPadLeft, Enum.KeyCode.Left });
    u34.connections:trackConnection("NavPrevious", v37.StateChanged:Connect(function(p38) -- Line: 288
        -- upvalues: u34 (copy)
        if p38 then
            u34:SetScrollHighlight(u34:GetScrollDirectionForMove("previous"));

            return;
        end;

        u34:SetScrollHighlight("none");
        u34:MoveSelection("previous");
    end));
    local v39 = createNavAction("NavNextAction", { Enum.KeyCode.ButtonR1, Enum.KeyCode.DPadRight, Enum.KeyCode.Right });
    u34.connections:trackConnection("NavNext", v39.StateChanged:Connect(function(p40) -- Line: 302
        -- upvalues: u34 (copy)
        if p40 then
            u34:SetScrollHighlight(u34:GetScrollDirectionForMove("next"));

            return;
        end;

        u34:SetScrollHighlight("none");
        u34:MoveSelection("next");
    end));
    local v41 = createNavAction("ExitAction", { Enum.KeyCode.ButtonB });
    u34.connections:trackConnection("Exit", v41.Pressed:Connect(function() -- Line: 315
        -- upvalues: u34 (copy)
        u34:ExitSelectionMode();
    end));
    local v42 = createNavAction("ActivateAction", { Enum.KeyCode.ButtonA, Enum.KeyCode.Return, Enum.KeyCode.KeypadEnter });
    u34.connections:trackConnection("Activate", v42.StateChanged:Connect(function(p43) -- Line: 324
        -- upvalues: u34 (copy)
        if p43 then
            u34.activeActionSlot = u34.selectedVisibleSlot;
            u34.activeButton = u34.abilityButtonsByVisibleSlot[u34.activeActionSlot];

            if u34.activeButton then
                u34.activeButton:SetSelectionPressed(true);
            end;
        elseif u34.activeActionSlot then
            u34:ExitSelectionMode();
        end;
    end));
    createNavAction("AbilitySinkAction", {
        Enum.KeyCode.ButtonX,
        Enum.KeyCode.ButtonY,
        Enum.KeyCode.ButtonL2,
        Enum.KeyCode.ButtonR2,
        Enum.KeyCode.DPadDown
    });
    Folder.Parent = script;
    u34.inputFolder = Folder;
    u34.navContext = InputContext;
end;

function u8.UpdateInputMode(p44) -- Line: 351
    -- upvalues: u8 (copy)
    if not p44.parentUIFrame then
        return;
    end;

    if u8.SupportsSelection() then
        p44:EnsureInputObjects();

        if not p44.enabled and p44.selectionMode then
            p44:ExitSelectionMode();
        end;
    elseif p44.selectionMode then
        p44:ExitSelectionMode();
    end;

    p44.parentUIFrame.Visible = true;
end;

function u8.EnterSelectionMode(p45) -- Line: 370
    -- upvalues: u8 (copy)
    if p45.selectionMode then
        return;
    end;

    if not (u8.SupportsSelection() and p45.enabled) then
        return;
    end;

    if p45.numVisibleSlots <= 0 then
        return;
    end;

    p45.selectionMode = true;

    if p45.navContext then
        p45.navContext.Enabled = true;
    end;

    p45.parentUIFrame.Visible = true;
    p45.selectedVisibleSlot = math.clamp(p45.selectedVisibleSlot, 1, p45.numVisibleSlots);
    p45:RefreshSelection();
end;

function u8.ExitSelectionMode(p46) -- Line: 390
    p46.selectionMode = false;

    if p46.navContext then
        p46.navContext.Enabled = false;
    end;

    if p46.scrollHighlightDirection ~= "none" then
        p46.scrollHighlightDirection = "none";

        if p46.created then
            p46:CreateButtons();
        end;
    end;

    if p46.activeButton then
        p46.activeButton:SetSelectionPressed(false);
        p46.activeButton = nil;
    end;

    p46.activeActionSlot = nil;

    if p46.selectionRing then
        p46.selectionRing.Parent = nil;
    end;
end;

function u8.MoveSelection(p47: table, p48: string) -- Line: 414
    -- upvalues: InputSlots (copy)
    if not p47.selectionMode then
        return;
    end;

    if p47.activeActionSlot then
        return;
    end;

    if p48 == "none" then
        return;
    end;

    local v49 = #InputSlots.GetAbilitiesInOverflow() - InputSlots.GetNumOverflowSlots();
    local math_max_ret = math.max(0, v49);
    local OverflowScrollIndex = InputSlots.getOverflowScrollIndex();
    local v50 = p47.selectedVisibleSlot + (p48 == "previous" and 1 or -1);

    if v50 < 1 then
        if OverflowScrollIndex > 0 then
            p47.selectedVisibleSlot = 1;
            InputSlots.setOverflowScrollIndex(OverflowScrollIndex - 1);
        end;
    elseif p47.numVisibleSlots < v50 then
        if OverflowScrollIndex < math_max_ret then
            p47.selectedVisibleSlot = p47.numVisibleSlots;
            InputSlots.setOverflowScrollIndex(OverflowScrollIndex + 1);
        end;
    else
        p47.selectedVisibleSlot = v50;
    end;

    p47:RefreshSelection();
end;

function u8.RefreshSelection(p51) -- Line: 449
    -- upvalues: u8 (copy)
    if not (u8.SupportsSelection() and p51.selectionMode) then
        return;
    end;

    if p51.numVisibleSlots <= 0 then
        return;
    end;

    p51.selectedVisibleSlot = math.clamp(p51.selectedVisibleSlot, 1, p51.numVisibleSlots);
    local v52 = p51.abilityButtonsByVisibleSlot[p51.selectedVisibleSlot];

    if v52 then
        p51:EnsureSelectionRing();
        p51.selectionRing.Parent = v52.instance;
        p51.selectionRing.Visible = true;
    end;
end;

function u8.Teardown(p53) -- Line: 466
    p53.connections:disconnectAll();
    p53.created = false;
    p53:ExitSelectionMode();

    if p53.inputFolder then
        p53.inputFolder:Destroy();
        p53.inputFolder = nil;
        p53.navContext = nil;
    end;

    if p53.selectionRing then
        p53.selectionRing:Destroy();
        p53.selectionRing = nil;
    end;
end;

function u8.CreateButtons(p54) -- Line: 484
    -- upvalues: u2 (copy), InputSlots (copy), u3 (copy), u4 (copy), Players (copy), u5 (copy), u6 (copy), AbilityButton (copy), u8 (copy)
    if p54.selectionRing then
        p54.selectionRing.Parent = nil;
    end;

    for _, v in p54.managedButtons do
        v:Destroy();
    end;

    p54.managedButtons = {};
    p54.abilityButtonsByVisibleSlot = {};
    p54.numVisibleSlots = 0;

    if not u2:isEnabled() then
        return;
    end;

    local AbilitiesInOverflow = InputSlots.GetAbilitiesInOverflow();
    local math_min_ret = math.min(#AbilitiesInOverflow, InputSlots.GetNumOverflowSlots());
    local v55 = nil;
    local v56 = nil;
    local v57, v58;

    if #AbilitiesInOverflow > InputSlots.GetNumOverflowSlots() then
        local OverflowScrollIndex = InputSlots.getOverflowScrollIndex();
        local v59 = #AbilitiesInOverflow - InputSlots.GetNumOverflowSlots();

        if OverflowScrollIndex > 0 then
            v56 = p54:CreateOverflowScrollButton("next");
            table.insert(p54.managedButtons, v56);
        end;

        if OverflowScrollIndex < v59 then
            v55 = p54:CreateOverflowScrollButton("previous");
            table.insert(p54.managedButtons, v55);
        end;

        v57 = u3[1] + 8;
        v58 = u4[1] + 10;
    else
        v57 = 0;
        v58 = 0;
    end;

    if p54.scrollHighlightDirection == "previous" and v55 then
        v55.Image = "rbxassetid://122643389561468";
    elseif p54.scrollHighlightDirection == "next" and v56 then
        v56.Image = "rbxassetid://122643389561468";
    end;

    for i = 1, math_min_ret do
        local v60 = AbilitiesInOverflow[i + InputSlots.getOverflowScrollIndex()];
        local OverflowAction = InputSlots.GetOverflowAction(i);
        local v61;

        if v60 and OverflowAction then
            local AbilityConfig = u2:GetAbilityConfig(v60);
            local v62 = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");
            local v63;

            if v62 then
                v63 = v62.CurrentScreenOrientation == Enum.ScreenOrientation.Portrait;
            else
                v63 = false;
            end;

            local v64;

            if v63 then
                v64 = {
                    small = { 44, u5[1], u5[2] + v57 + (i - 1) * 52 },
                    large = { 56, u6[1], u6[2] + v58 + (i - 1) * 66 }
                };
            else
                v64 = {
                    small = { 44, u5[1] + v57 + (i - 1) * 52, u5[2] },
                    large = { 56, u6[1] + v58 + (i - 1) * 66, u6[2] }
                };
            end;

            local v65 = AbilityButton.create(p54, v60, AbilityConfig, OverflowAction, v64, true, true);
            table.insert(p54.managedButtons, v65);
            p54.abilityButtonsByVisibleSlot[i] = v65;
            p54.numVisibleSlots = i;

            if i == p54.activeActionSlot then
                p54.activeButton = v65;
                v65:SetSelectionPressed(true);
                v61 = i;
            else
                v61 = i;
            end;
        else
            v61 = i;
        end;
    end;

    p54.parentUIFrame.Visible = true;

    if p54.selectionMode then
        if p54.numVisibleSlots <= 0 then
            p54:ExitSelectionMode();

            return;
        end;

        if u8.SupportsSelection() then
            p54:RefreshSelection();
        end;
    end;
end;

function u8.Create(u66) -- Line: 586
    -- upvalues: InputSlots (copy), u2 (copy), UserInputService (copy), u8 (copy), GuiService (copy), Players (copy)
    if not u66.parentUIFrame then
        return;
    end;

    u66:CreateButtons();
    u66.connections:trackConnection("SlotMapChanged", InputSlots.GetSlotMapChangedSignal():Connect(function() -- Line: 595
        -- upvalues: u66 (copy)
        u66:CreateButtons();
        u66.selectedVisibleSlot = u66.numVisibleSlots;
        u66:RefreshSelection();
    end));
    u66.connections:trackConnection("AbilitiesEnabledChanged", u2:GetEnabledChangedSignal():Connect(function() -- Line: 603
        -- upvalues: u66 (copy)
        u66:CreateButtons();
    end));
    u66.connections:trackConnection("ScrollIndexChanged", InputSlots.getScrollIndexChangedEvent():Connect(function() -- Line: 609
        -- upvalues: u66 (copy)
        u66:CreateButtons();
    end));
    u66.connections:trackConnection("PreferredInput", UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function() -- Line: 615
        -- upvalues: u66 (copy)
        u66:UpdateInputMode();
        u66:CreateButtons();
    end));
    u66.connections:trackConnection("InputBegan", UserInputService.InputBegan:Connect(function(p67, p68) -- Line: 623
        -- upvalues: u66 (copy), u8 (ref)
        if p68 then
            return;
        end;

        if not u66.enabled then
            return;
        end;

        local v69;

        if u8.IsGamepad() and p67.KeyCode == Enum.KeyCode.DPadUp then
            v69 = true;
        else
            v69 = u8.IsKeyboardMouse() and p67.KeyCode == Enum.KeyCode.M;
        end;

        if not v69 then
            return;
        end;

        if u66.selectionMode then
            u66:ExitSelectionMode();

            return;
        end;

        u66:EnterSelectionMode();
    end));
    u66.connections:trackConnection("MenuOpened", GuiService.MenuOpened:Connect(function() -- Line: 645
        -- upvalues: u66 (copy)
        if u66.selectionMode then
            u66:ExitSelectionMode();
        end;
    end));
    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui", 5);

    if PlayerGui then
        u66.connections:trackConnection("ScreenOrientation", PlayerGui:GetPropertyChangedSignal("CurrentScreenOrientation"):Connect(function() -- Line: 656
            -- upvalues: u66 (copy)
            u66:CreateButtons();
        end));
    end;

    u66.parentUIFrame.Destroying:Connect(function() -- Line: 662
        -- upvalues: u66 (copy)
        u66:Teardown();
    end);
    u66:UpdateInputMode();
end;

return u8;