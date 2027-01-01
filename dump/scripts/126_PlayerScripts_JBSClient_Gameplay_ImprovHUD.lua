-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local UITheme = require(Shared.UITheme);
local Instruments = require(Shared.Instruments);
local Pitch = require(Shared.MusicTheory.Pitch);
local Chords = require(Shared.MusicTheory.Chords);
local Net = require(Shared.Net);
local Arranger = require(Shared.Arranger);
local Charts = require(Shared.Charts);
local Timing = require(Shared.Timing);
local Config = require(Shared.Config);
local ArmedNotes = require(Shared.ArmedNotes);
local u1 = Config.Audio.ImprovMinTap or 0.08;

local function musicalBeat(p2, p3) -- Line: 78
    -- upvalues: Timing (copy)
    if Timing.MusicalBeat then
        return Timing.MusicalBeat(p2, p3);
    end;

    return p3;
end;

local Clock = require(script.Parent.Parent.Core.Clock);
local Settings = require(script.Parent.Parent.Core.Settings);
local AudioEngine = require(script.Parent.Parent.Audio.AudioEngine);
local Input = require(script.Parent.Input);
local ThrowFx = require(script.Parent.Parent.UI.ThrowFx);
local PracticeSide = require(script.Parent.Parent.UI:WaitForChild("PracticeSide"));
local u4 = {
    Active = false,
    NotesPlayed = 0
};
local Color = UITheme.Color;
local u5 = nil;
local u6 = nil;
local u7 = nil;
local u8 = nil;
local u9 = nil;
local u10 = nil;
local u11 = nil;
local u12 = nil;
local u13 = {
    Title = nil,
    Badge = nil,
    BadgeText = nil,
    Partner = nil,
    PartnerDot = nil,
    PartnerText = nil
};
local u14 = {
    Row = nil,
    RowList = nil,
    Left = nil,
    Right = nil,
    Size = nil,
    Ribbon = nil,
    Split = false,
    Stack = false,
    MainY = 0.4
};
local u15 = {};
local u16 = UITheme.LaneColors("Off", 8);
local u17 = {};
local u18 = 1;
local u19 = {};
local u20 = 1;
local u21 = nil;
local u22 = nil;
local u23 = nil;
local u24 = nil;
local u25 = {
    Chip = nil,
    Key = nil,
    Shown = false,
    Buttons = {},
    Pills = {}
};
local u26 = {
    Strip = nil,
    Now = nil,
    NowScale = nil,
    Change = nil,
    Shown = nil,
    Ticks = {},
    Cells = {}
};
local RoleColors = UITheme.RoleColors;
local Off = RoleColors.Off;

local function corner(p27, p28) -- Line: 128
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = p28 or UDim.new(0, 8);
    UICorner.Parent = p27;

    return UICorner;
end;

local function stroke(p29, p30, p31, p32) -- Line: 135
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = p30;
    UIStroke.Thickness = p31 or 1;
    UIStroke.Transparency = p32 or 0;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Parent = p29;

    return UIStroke;
end;

local function label(p33, p34, p35, p36, p37) -- Line: 145
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Text = p34;
    TextLabel.FontFace = p35;
    TextLabel.TextSize = p36;
    TextLabel.TextColor3 = p37;
    TextLabel.Parent = p33;

    return TextLabel;
end;

local function reducedMotion() -- Line: 156
    -- upvalues: Settings (copy), GuiService (copy)
    if Settings.Get().ReducedMotion == true then
        return true;
    end;

    local success, result = pcall(function() -- Line: 160
        -- upvalues: GuiService (ref)
        return GuiService.ReducedMotionEnabled;
    end);

    if success then
        success = result == true;
    end;

    return success;
end;

local u38 = {};

local function touchKey(p39) -- Line: 170
    if p39.UserInputType == Enum.UserInputType.Touch then
        return p39;
    end;

    return p39.UserInputType == Enum.UserInputType.MouseButton1 and "Mouse" or nil;
end;

local function keyDown(p40, p41) -- Line: 179
    -- upvalues: u21 (ref), Input (copy), u38 (ref)
    if p40.UserInputType ~= Enum.UserInputType.Touch then
        p40 = p40.UserInputType == Enum.UserInputType.MouseButton1 and "Mouse" or nil;
    end;

    if not (p40 and u21) then
        return;
    end;

    if Input.LanesLive and not Input.LanesLive() then
        return;
    end;

    u38[p40] = p41;
    Input.Press("Improv", p41);
end;

local u42 = {};

local function octDown(p43, p44) -- Line: 194
    -- upvalues: u21 (ref), Input (copy), u42 (ref)
    if p43.UserInputType ~= Enum.UserInputType.Touch then
        p43 = p43.UserInputType == Enum.UserInputType.MouseButton1 and "Mouse" or nil;
    end;

    if not (p43 and (u21 and u21.Octave)) then
        return;
    end;

    if Input.LanesLive and not Input.LanesLive() then
        return;
    end;

    u42[p43] = p44;
    Input.SetOctaveTouch(p44, true);
end;

local function keyUp(p45) -- Line: 206
    -- upvalues: u42 (ref), Input (copy), u38 (ref)
    if p45.UserInputType ~= Enum.UserInputType.Touch then
        p45 = p45.UserInputType == Enum.UserInputType.MouseButton1 and "Mouse" or nil;
    end;

    local v46;

    if p45 then
        v46 = u42[p45];
    else
        v46 = p45;
    end;

    if v46 then
        u42[p45] = nil;

        for _, v in u42 do
            if v == v46 then
                return;
            end;
        end;

        Input.SetOctaveTouch(v46, false);

        return;
    end;

    local v47;

    if p45 then
        v47 = u38[p45];
    else
        v47 = p45;
    end;

    if not v47 then
        return;
    end;

    u38[p45] = nil;

    for _, v in u38 do
        if v == v47 then
            return;
        end;
    end;

    Input.Release("Improv", v47);
end;

UserInputService.InputEnded:Connect(keyUp);

local function buildBeatStrip(p48) -- Line: 236
    -- upvalues: Color (copy), u26 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "BeatStrip";
    Frame.BackgroundColor3 = Color.Charcoal;
    Frame.BackgroundTransparency = 0.35;
    Frame.BorderSizePixel = 0;
    Frame.Position = UDim2.new(0, 16, 0, 74);
    Frame.Size = UDim2.new(1, -32, 0, 12);
    Frame.ZIndex = 5;
    Frame.Parent = p48;
    local UDim_new_ret = UDim.new(1, 0);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim_new_ret or UDim.new(0, 8);
    UICorner.Parent = Frame;
    u26.Strip = Frame;

    for i = 1, 12 do
        local Frame2 = Instance.new("Frame");
        Frame2.BorderSizePixel = 0;
        Frame2.BackgroundColor3 = Color.CharcoalLift;
        Frame2.Visible = false;
        Frame2.ZIndex = 6;
        Frame2.Parent = Frame;
        local UDim_new_ret2 = UDim.new(0, 3);
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim_new_ret2 or UDim.new(0, 8);
        UICorner2.Parent = Frame2;
        u26.Cells[i] = Frame2;
        local _ = i;
    end;

    for i = 1, 20 do
        local Frame2 = Instance.new("Frame");
        Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame2.BorderSizePixel = 0;
        Frame2.BackgroundColor3 = Color.CreamDim;
        Frame2.Visible = false;
        Frame2.ZIndex = 6;
        Frame2.Parent = Frame;
        u26.Ticks[i] = Frame2;
        local _ = i;
    end;

    local Frame2 = Instance.new("Frame");
    Frame2.Name = "NextChange";
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Size = UDim2.fromOffset(9, 9);
    Frame2.Rotation = 45;
    Frame2.BackgroundColor3 = Color.BrassBright;
    Frame2.BorderSizePixel = 0;
    Frame2.Visible = false;
    Frame2.ZIndex = 7;
    Frame2.Parent = Frame;
    u26.Change = Frame2;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Now";
    Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame3.Position = UDim2.fromScale(0.125, 0.5);
    Frame3.Size = UDim2.fromOffset(12, 12);
    Frame3.BackgroundColor3 = Color.Cream;
    Frame3.BorderSizePixel = 0;
    Frame3.ZIndex = 8;
    Frame3.Parent = Frame;
    local UDim_new_ret2 = UDim.new(1, 0);
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim_new_ret2 or UDim.new(0, 8);
    UICorner2.Parent = Frame3;
    local Black = Color.Black;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Black;
    UIStroke.Thickness = 1.5;
    UIStroke.Transparency = 0.2;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Parent = Frame3;
    u26.Now = Frame3;
    u26.NowScale = Instance.new("UIScale");
    u26.NowScale.Parent = Frame3;
end;

local function build() -- Line: 295
    -- upvalues: u5 (ref), Players (copy), u6 (ref), Color (copy), u14 (copy), UITheme (copy), u13 (copy), u7 (ref), u24 (ref), u23 (ref), u8 (ref), u9 (ref), u10 (ref), u11 (ref), buildBeatStrip (copy), u22 (ref), u25 (copy), u12 (ref), u17 (copy), u19 (copy), u21 (ref), Input (copy), u38 (ref), keyUp (copy), u15 (copy), u42 (ref)
    u5 = Instance.new("ScreenGui");
    u5.Name = "JBS_Improv";
    u5.ResetOnSpawn = false;
    u5.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    u5.DisplayOrder = 21;
    u5.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    u5.Enabled = false;
    u5.Parent = Players.LocalPlayer:WaitForChild("PlayerGui");
    u6 = Instance.new("Frame");
    u6.Name = "Panel";
    u6.AnchorPoint = Vector2.new(0.5, 1);
    u6.Position = UDim2.new(0.5, 0, 1, -8);
    u6.Size = UDim2.new(0.62, 0, 0.6, 0);
    u6.BackgroundColor3 = Color.Black;
    u6.BackgroundTransparency = 0.2;
    u6.ClipsDescendants = true;
    u6.Parent = u5;
    local UDim_new_ret = UDim.new(0, 16);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim_new_ret or UDim.new(0, 8);
    UICorner.Parent = u6;
    local Brass = Color.Brass;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Brass;
    UIStroke.Thickness = 2;
    UIStroke.Transparency = 0.15;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Parent = u6;
    local UISizeConstraint = Instance.new("UISizeConstraint");
    UISizeConstraint.MinSize = Vector2.new(420, 260);
    UISizeConstraint.MaxSize = Vector2.new(980, 760);
    UISizeConstraint.Parent = u6;
    u14.Size = UISizeConstraint;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Color = ColorSequence.new(Color.BurgundyDeep, Color.Black);
    UIGradient.Parent = u6;
    local Frame = Instance.new("Frame");
    Frame.Name = "Header";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.new(1, 0, 0, 74);
    Frame.ZIndex = 5;
    Frame.Parent = u6;
    local Display = UITheme.Font.Display;
    local Brass2 = Color.Brass;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Text = "IMPROVISE";
    TextLabel.FontFace = Display;
    TextLabel.TextSize = 14;
    TextLabel.TextColor3 = Brass2;
    TextLabel.Parent = Frame;
    TextLabel.Position = UDim2.fromOffset(16, 8);
    TextLabel.Size = UDim2.new(0.42, -16, 0, 18);
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 5;
    u13.Title = TextLabel;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Role";
    Frame2.AnchorPoint = Vector2.new(0.5, 0);
    Frame2.Position = UDim2.new(0.5, 0, 0, 7);
    Frame2.Size = UDim2.fromOffset(128, 22);
    Frame2.BackgroundColor3 = Color.Brass;
    Frame2.BorderSizePixel = 0;
    Frame2.Visible = false;
    Frame2.ZIndex = 6;
    Frame2.Parent = Frame;
    local UDim_new_ret2 = UDim.new(1, 0);
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim_new_ret2 or UDim.new(0, 8);
    UICorner2.Parent = Frame2;
    u13.Badge = Frame2;
    local Display2 = UITheme.Font.Display;
    local Black = Color.Black;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.Text = "";
    TextLabel2.FontFace = Display2;
    TextLabel2.TextSize = 14;
    TextLabel2.TextColor3 = Black;
    TextLabel2.Parent = Frame2;
    u13.BadgeText = TextLabel2;
    u13.BadgeText.Size = UDim2.fromScale(1, 1);
    u13.BadgeText.ZIndex = 7;
    local Display3 = UITheme.Font.Display;
    local Cream = Color.Cream;
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.Text = "";
    TextLabel3.FontFace = Display3;
    TextLabel3.TextSize = 38;
    TextLabel3.TextColor3 = Cream;
    TextLabel3.Parent = Frame;
    u7 = TextLabel3;
    u7.Position = UDim2.fromOffset(16, 26);
    u7.Size = UDim2.new(0.4, 0, 0, 40);
    u7.TextXAlignment = Enum.TextXAlignment.Left;
    u7.TextScaled = true;
    u7.ZIndex = 5;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = 38;
    UITextSizeConstraint.MinTextSize = 18;
    UITextSizeConstraint.Parent = u7;
    u24 = Instance.new("UIScale");
    u24.Parent = u7;
    local Display4 = UITheme.Font.Display;
    local Cream2 = Color.Cream;
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.Text = "";
    TextLabel4.FontFace = Display4;
    TextLabel4.TextSize = 38;
    TextLabel4.TextColor3 = Cream2;
    TextLabel4.Parent = Frame;
    u23 = TextLabel4;
    u23.Name = "ChordGhost";
    u23.Position = u7.Position;
    u23.Size = u7.Size;
    u23.TextXAlignment = Enum.TextXAlignment.Left;
    u23.TextTransparency = 1;
    u23.TextScaled = true;
    u23.ZIndex = 5;
    UITextSizeConstraint:Clone().Parent = u23;
    local DisplayLight = UITheme.Font.DisplayLight;
    local CreamDim = Color.CreamDim;
    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.Text = "";
    TextLabel5.FontFace = DisplayLight;
    TextLabel5.TextSize = 20;
    TextLabel5.TextColor3 = CreamDim;
    TextLabel5.Parent = Frame;
    u8 = TextLabel5;
    u8.AnchorPoint = Vector2.new(0.5, 0);
    u8.Position = UDim2.new(0.5, 0, 0, 36);
    u8.Size = UDim2.new(0.3, 0, 0, 26);
    u8.ZIndex = 5;
    local Body = UITheme.Font.Body;
    local CreamDim2 = Color.CreamDim;
    local TextLabel6 = Instance.new("TextLabel");
    TextLabel6.BackgroundTransparency = 1;
    TextLabel6.Text = "";
    TextLabel6.FontFace = Body;
    TextLabel6.TextSize = 15;
    TextLabel6.TextColor3 = CreamDim2;
    TextLabel6.Parent = Frame;
    u9 = TextLabel6;
    u9.AnchorPoint = Vector2.new(1, 0);
    u9.Position = UDim2.new(1, -16, 0, 10);
    u9.Size = UDim2.new(0.35, 0, 0, 20);
    u9.TextXAlignment = Enum.TextXAlignment.Right;
    u9.ZIndex = 5;
    local BodyBold = UITheme.Font.BodyBold;
    local BrassBright = Color.BrassBright;
    local TextLabel7 = Instance.new("TextLabel");
    TextLabel7.BackgroundTransparency = 1;
    TextLabel7.Text = "";
    TextLabel7.FontFace = BodyBold;
    TextLabel7.TextSize = 16;
    TextLabel7.TextColor3 = BrassBright;
    TextLabel7.Parent = Frame;
    u10 = TextLabel7;
    u10.AnchorPoint = Vector2.new(1, 0);
    u10.Position = UDim2.new(1, -16, 0, 34);
    u10.Size = UDim2.new(0.35, 0, 0, 22);
    u10.TextXAlignment = Enum.TextXAlignment.Right;
    u10.ZIndex = 5;
    local Frame3 = Instance.new("Frame");
    Frame3.BackgroundColor3 = Color.CharcoalLift;
    Frame3.BorderSizePixel = 0;
    Frame3.Position = UDim2.new(0, 16, 0, 66);
    Frame3.Size = UDim2.new(1, -32, 0, 4);
    Frame3.ZIndex = 5;
    Frame3.Parent = Frame;
    local UDim_new_ret3 = UDim.new(1, 0);
    local UICorner3 = Instance.new("UICorner");
    UICorner3.CornerRadius = UDim_new_ret3 or UDim.new(0, 8);
    UICorner3.Parent = Frame3;
    u11 = Instance.new("Frame");
    u11.BackgroundColor3 = Color.Brass;
    u11.BorderSizePixel = 0;
    u11.Size = UDim2.fromScale(0, 1);
    u11.ZIndex = 6;
    u11.Parent = Frame3;
    local UDim_new_ret4 = UDim.new(1, 0);
    local UICorner4 = Instance.new("UICorner");
    UICorner4.CornerRadius = UDim_new_ret4 or UDim.new(0, 8);
    UICorner4.Parent = u11;
    buildBeatStrip(u6);
    local BodyMedium = UITheme.Font.BodyMedium;
    local CreamDim3 = Color.CreamDim;
    local TextLabel8 = Instance.new("TextLabel");
    TextLabel8.BackgroundTransparency = 1;
    TextLabel8.Text = "";
    TextLabel8.FontFace = BodyMedium;
    TextLabel8.TextSize = 14;
    TextLabel8.TextColor3 = CreamDim3;
    TextLabel8.Parent = u6;
    u22 = TextLabel8;
    u22.Position = UDim2.fromOffset(16, 92);
    u22.Size = UDim2.new(0.5, -16, 0, 18);
    u22.TextXAlignment = Enum.TextXAlignment.Left;
    u22.TextTruncate = Enum.TextTruncate.AtEnd;
    u22.Visible = false;
    u22.ZIndex = 6;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "OctaveKeys";
    Frame4.AnchorPoint = Vector2.new(1, 0);
    Frame4.Position = UDim2.new(1, -14, 0, 92);
    Frame4.Size = UDim2.fromOffset(0, 22);
    Frame4.AutomaticSize = Enum.AutomaticSize.X;
    Frame4.BackgroundTransparency = 1;
    Frame4.Visible = false;
    Frame4.ZIndex = 6;
    Frame4.Parent = u6;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.Padding = UDim.new(0, 6);
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Parent = Frame4;
    u25.Chip = Frame4;

    for i, v in { -1, 1 } do
        local BodyBold2 = UITheme.Font.BodyBold;
        local CreamDim4 = Color.CreamDim;
        local TextLabel9 = Instance.new("TextLabel");
        TextLabel9.BackgroundTransparency = 1;
        TextLabel9.Text = "";
        TextLabel9.FontFace = BodyBold2;
        TextLabel9.TextSize = 14;
        TextLabel9.TextColor3 = CreamDim4;
        TextLabel9.Parent = Frame4;
        TextLabel9.Name = v == 1 and "Up" or "Down";
        TextLabel9.LayoutOrder = i;
        TextLabel9.Size = UDim2.fromOffset(0, 22);
        TextLabel9.AutomaticSize = Enum.AutomaticSize.X;
        TextLabel9.BackgroundTransparency = 0.1;
        TextLabel9.BackgroundColor3 = Color.CharcoalLift;
        TextLabel9.ZIndex = 7;
        local UDim_new_ret5 = UDim.new(1, 0);
        local UICorner5 = Instance.new("UICorner");
        UICorner5.CornerRadius = UDim_new_ret5 or UDim.new(0, 8);
        UICorner5.Parent = TextLabel9;
        local UIPadding = Instance.new("UIPadding");
        UIPadding.PaddingLeft = UDim.new(0, 9);
        UIPadding.PaddingRight = UDim.new(0, 9);
        UIPadding.Parent = TextLabel9;
        u25.Pills[v] = TextLabel9;
    end;

    local Display5 = UITheme.Font.Display;
    local Cream3 = Color.Cream;
    local TextLabel9 = Instance.new("TextLabel");
    TextLabel9.BackgroundTransparency = 1;
    TextLabel9.Text = "";
    TextLabel9.FontFace = Display5;
    TextLabel9.TextSize = 26;
    TextLabel9.TextColor3 = Cream3;
    TextLabel9.Parent = u6;
    u12 = TextLabel9;
    u12.AnchorPoint = Vector2.new(0.5, 0.5);
    u12.Position = UDim2.fromScale(0.5, 0.42);
    u12.Size = UDim2.new(1, -40, 0, 70);
    u12.TextWrapped = true;
    u12.ZIndex = 9;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Ribbon";
    Frame5.BackgroundTransparency = 1;
    Frame5.Position = UDim2.new(0, 10, 0, 90);
    Frame5.Size = UDim2.new(1, -20, 0.62, -90);
    Frame5.ClipsDescendants = true;
    Frame5.ZIndex = 3;
    Frame5.Parent = u6;
    u14.Ribbon = Frame5;

    for i = 1, 48 do
        local Frame6 = Instance.new("Frame");
        Frame6.BorderSizePixel = 0;
        Frame6.AnchorPoint = Vector2.new(0.5, 1);
        Frame6.Visible = false;
        Frame6.ZIndex = 3;
        Frame6.Parent = Frame5;
        local UDim_new_ret5 = UDim.new(0, 5);
        local UICorner5 = Instance.new("UICorner");
        UICorner5.CornerRadius = UDim_new_ret5 or UDim.new(0, 8);
        UICorner5.Parent = Frame6;
        u17[i] = {
            Lane = 1,
            Start = 0,
            Stop = nil,
            Frame = Frame6
        };
        local _ = i;
    end;

    for i = 1, 24 do
        local Frame6 = Instance.new("Frame");
        Frame6.BorderSizePixel = 0;
        Frame6.AnchorPoint = Vector2.new(0.5, 1);
        Frame6.BackgroundColor3 = Color.Black;
        Frame6.BackgroundTransparency = 0.6;
        Frame6.Visible = false;
        Frame6.ZIndex = 3;
        Frame6.Parent = Frame5;
        local UDim_new_ret5 = UDim.new(0, 5);
        local UICorner5 = Instance.new("UICorner");
        UICorner5.CornerRadius = UDim_new_ret5 or UDim.new(0, 8);
        UICorner5.Parent = Frame6;
        local Cream4 = Color.Cream;
        local UIStroke2 = Instance.new("UIStroke");
        UIStroke2.Color = Cream4;
        UIStroke2.Thickness = 2;
        UIStroke2.Transparency = 0;
        UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke2.Parent = Frame6;
        u19[i] = {
            Lane = 1,
            Start = 0,
            Stop = nil,
            Partner = true,
            Frame = Frame6,
            Stroke = UIStroke2
        };
        local _ = i;
    end;

    local Frame6 = Instance.new("Frame");
    Frame6.Name = "Partner";
    Frame6.AnchorPoint = Vector2.new(1, 0);
    Frame6.Position = UDim2.new(1, -14, 0, 90);
    Frame6.Size = UDim2.new(0.45, 0, 0, 22);
    Frame6.BackgroundTransparency = 1;
    Frame6.Visible = false;
    Frame6.ZIndex = 6;
    Frame6.Parent = u6;
    u13.Partner = Frame6;
    local Frame7 = Instance.new("Frame");
    Frame7.AnchorPoint = Vector2.new(1, 0.5);
    Frame7.Position = UDim2.new(1, 0, 0.5, 0);
    Frame7.Size = UDim2.fromOffset(12, 12);
    Frame7.BackgroundColor3 = Color.CharcoalLift;
    Frame7.BorderSizePixel = 0;
    Frame7.ZIndex = 6;
    Frame7.Parent = Frame6;
    local UDim_new_ret5 = UDim.new(1, 0);
    local UICorner5 = Instance.new("UICorner");
    UICorner5.CornerRadius = UDim_new_ret5 or UDim.new(0, 8);
    UICorner5.Parent = Frame7;
    local Cream4 = Color.Cream;
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.Color = Cream4;
    UIStroke2.Thickness = 1;
    UIStroke2.Transparency = 0.3;
    UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke2.Parent = Frame7;
    u13.PartnerDot = Frame7;
    local BodyBold2 = UITheme.Font.BodyBold;
    local CreamDim4 = Color.CreamDim;
    local TextLabel10 = Instance.new("TextLabel");
    TextLabel10.BackgroundTransparency = 1;
    TextLabel10.Text = "";
    TextLabel10.FontFace = BodyBold2;
    TextLabel10.TextSize = 14;
    TextLabel10.TextColor3 = CreamDim4;
    TextLabel10.Parent = Frame6;
    u13.PartnerText = TextLabel10;
    u13.PartnerText.Size = UDim2.new(1, -20, 1, 0);
    u13.PartnerText.TextXAlignment = Enum.TextXAlignment.Right;
    u13.PartnerText.TextTruncate = Enum.TextTruncate.AtEnd;
    u13.PartnerText.ZIndex = 6;
    local Frame8 = Instance.new("Frame");
    Frame8.Name = "Lanes";
    Frame8.BackgroundTransparency = 1;
    Frame8.AnchorPoint = Vector2.new(0, 1);
    Frame8.Position = UDim2.new(0, 10, 1, -10);
    Frame8.Size = UDim2.new(1, -20, 0.38, 0);
    Frame8.ZIndex = 4;
    Frame8.Parent = u6;

    local function hlist(p49, p50) -- Line: 537
        local UIListLayout2 = Instance.new("UIListLayout");
        UIListLayout2.FillDirection = Enum.FillDirection.Horizontal;
        UIListLayout2.HorizontalAlignment = p50;
        UIListLayout2.VerticalAlignment = Enum.VerticalAlignment.Bottom;
        UIListLayout2.Padding = UDim.new(0, 6);
        UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout2.Parent = p49;

        return UIListLayout2;
    end;

    u14.Row = Frame8;
    u14.RowList = hlist(Frame8, Enum.HorizontalAlignment.Center);

    for i, v in {
        Left = Vector2.new(0, 1),
        Right = Vector2.new(1, 1)
    } do
        local Frame9 = Instance.new("Frame");
        Frame9.Name = "Thumb" .. i;
        Frame9.BackgroundTransparency = 1;
        Frame9.AnchorPoint = v;
        Frame9.ZIndex = 4;
        Frame9.Visible = false;
        Frame9.Parent = u5;
        u14[i] = Frame9;
        local v51;

        if i == "Left" then
            v51 = Enum.HorizontalAlignment.Left;
        else
            v51 = Enum.HorizontalAlignment.Right;
        end;

        u14[i .. "List"] = hlist(Frame9, v51);
    end;

    for i = 1, 8 do
        local TextButton = Instance.new("TextButton");
        TextButton.Name = "Lane" .. i;
        TextButton.LayoutOrder = i;
        TextButton.Text = "";
        TextButton.AutoButtonColor = false;
        TextButton.Selectable = false;
        TextButton.Size = UDim2.new(0.125, -6, 1, 0);
        TextButton.BackgroundColor3 = Color.CharcoalSoft;
        TextButton.ZIndex = 4;
        TextButton.Parent = Frame8;
        local UDim_new_ret6 = UDim.new(0, 12);
        local UICorner6 = Instance.new("UICorner");
        UICorner6.CornerRadius = UDim_new_ret6 or UDim.new(0, 8);
        UICorner6.Parent = TextButton;
        local v52 = UITheme.ImprovLanes[i];
        local UIStroke3 = Instance.new("UIStroke");
        UIStroke3.Color = v52;
        UIStroke3.Thickness = 2;
        UIStroke3.Transparency = 0.35;
        UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke3.Parent = TextButton;
        local Frame9 = Instance.new("Frame");
        Frame9.BackgroundColor3 = UITheme.ImprovLanes[i];
        Frame9.BorderSizePixel = 0;
        Frame9.Size = UDim2.new(1, 0, 0, 6);
        Frame9.ZIndex = 5;
        Frame9.Parent = TextButton;
        local UDim_new_ret7 = UDim.new(0, 3);
        local UICorner7 = Instance.new("UICorner");
        UICorner7.CornerRadius = UDim_new_ret7 or UDim.new(0, 8);
        UICorner7.Parent = Frame9;
        local Display6 = UITheme.Font.Display;
        local Cream5 = Color.Cream;
        local TextLabel11 = Instance.new("TextLabel");
        TextLabel11.BackgroundTransparency = 1;
        TextLabel11.Text = "";
        TextLabel11.FontFace = Display6;
        TextLabel11.TextSize = 28;
        TextLabel11.TextColor3 = Cream5;
        TextLabel11.Parent = TextButton;
        TextLabel11.AnchorPoint = Vector2.new(0.5, 0.5);
        TextLabel11.Position = UDim2.fromScale(0.5, 0.4);
        TextLabel11.Size = UDim2.new(1, -4, 0, 32);
        TextLabel11.TextScaled = true;
        TextLabel11.ZIndex = 6;
        local UITextSizeConstraint2 = Instance.new("UITextSizeConstraint");
        UITextSizeConstraint2.MaxTextSize = 30;
        UITextSizeConstraint2.Parent = TextLabel11;
        local v53 = TextLabel11:Clone();
        v53.Name = "Ghost";
        v53.TextTransparency = 1;
        v53.Parent = TextButton;
        local Body2 = UITheme.Font.Body;
        local CreamDim5 = Color.CreamDim;
        local TextLabel12 = Instance.new("TextLabel");
        TextLabel12.BackgroundTransparency = 1;
        TextLabel12.Text = "";
        TextLabel12.FontFace = Body2;
        TextLabel12.TextSize = 14;
        TextLabel12.TextColor3 = CreamDim5;
        TextLabel12.Parent = TextButton;
        TextLabel12.AnchorPoint = Vector2.new(0.5, 0.5);
        TextLabel12.Position = UDim2.fromScale(0.5, 0.64);
        TextLabel12.Size = UDim2.new(1, -4, 0, 16);
        TextLabel12.ZIndex = 6;
        local Body3 = UITheme.Font.Body;
        local Amber = Color.Amber;
        local TextLabel13 = Instance.new("TextLabel");
        TextLabel13.BackgroundTransparency = 1;
        TextLabel13.Text = "";
        TextLabel13.FontFace = Body3;
        TextLabel13.TextSize = 12;
        TextLabel13.TextColor3 = Amber;
        TextLabel13.Parent = TextButton;
        TextLabel13.AnchorPoint = Vector2.new(0.5, 0);
        TextLabel13.Position = UDim2.new(0.5, 0, 0, 10);
        TextLabel13.Size = UDim2.new(1, -4, 0, 14);
        TextLabel13.ZIndex = 6;
        local Frame10 = Instance.new("Frame");
        Frame10.Name = "KeyCap";
        Frame10.AnchorPoint = Vector2.new(0.5, 1);
        Frame10.Position = UDim2.new(0.5, 0, 1, -8);
        Frame10.Size = UDim2.new(1, -14, 0.28, 0);
        Frame10.BackgroundColor3 = Color.Cream;
        Frame10.BorderSizePixel = 0;
        Frame10.ZIndex = 6;
        Frame10.Parent = TextButton;
        local UDim_new_ret8 = UDim.new(0, 10);
        local UICorner8 = Instance.new("UICorner");
        UICorner8.CornerRadius = UDim_new_ret8 or UDim.new(0, 8);
        UICorner8.Parent = Frame10;
        local v54 = UITheme.ImprovLanes[i];
        local UIStroke4 = Instance.new("UIStroke");
        UIStroke4.Color = v54;
        UIStroke4.Thickness = 3;
        UIStroke4.Transparency = 0;
        UIStroke4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke4.Parent = Frame10;
        local UISizeConstraint2 = Instance.new("UISizeConstraint");
        UISizeConstraint2.MinSize = Vector2.new(24, 24);
        UISizeConstraint2.Parent = Frame10;
        local MonoBold = UITheme.Font.MonoBold;
        local Black2 = Color.Black;
        local TextLabel14 = Instance.new("TextLabel");
        TextLabel14.BackgroundTransparency = 1;
        TextLabel14.Text = "";
        TextLabel14.FontFace = MonoBold;
        TextLabel14.TextSize = 34;
        TextLabel14.TextColor3 = Black2;
        TextLabel14.Parent = Frame10;
        TextLabel14.AnchorPoint = Vector2.new(0.5, 0.5);
        TextLabel14.Position = UDim2.fromScale(0.5, 0.5);
        TextLabel14.Size = UDim2.new(1, -6, 1, -4);
        TextLabel14.ZIndex = 7;
        TextLabel14.TextScaled = true;
        local UITextSizeConstraint3 = Instance.new("UITextSizeConstraint");
        UITextSizeConstraint3.MaxTextSize = 34;
        UITextSizeConstraint3.MinTextSize = 12;
        UITextSizeConstraint3.Parent = TextLabel14;
        local Frame11 = Instance.new("Frame");
        Frame11.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame11.Position = UDim2.fromScale(0.5, 0.8);
        Frame11.Size = UDim2.fromOffset(10, 10);
        Frame11.BackgroundColor3 = Color.BrassBright;
        Frame11.BorderSizePixel = 0;
        Frame11.Visible = false;
        Frame11.ZIndex = 6;
        Frame11.Parent = TextButton;
        local Frame12 = Instance.new("Frame");
        Frame12.Name = "Shade";
        Frame12.BackgroundColor3 = Color.Black;
        Frame12.BackgroundTransparency = 0.45;
        Frame12.BorderSizePixel = 0;
        Frame12.Size = UDim2.fromScale(1, 1);
        Frame12.Visible = false;
        Frame12.ZIndex = 8;
        Frame12.Parent = TextButton;
        local UDim_new_ret9 = UDim.new(0, 12);
        local UICorner9 = Instance.new("UICorner");
        UICorner9.CornerRadius = UDim_new_ret9 or UDim.new(0, 8);
        UICorner9.Parent = Frame12;
        local UDim_new_ret10 = UDim.new(1, 0);
        local UICorner10 = Instance.new("UICorner");
        UICorner10.CornerRadius = UDim_new_ret10 or UDim.new(0, 8);
        UICorner10.Parent = Frame11;
        local Cream6 = Color.Cream;
        local UIStroke5 = Instance.new("UIStroke");
        UIStroke5.Color = Cream6;
        UIStroke5.Thickness = 2;
        UIStroke5.Transparency = 1;
        UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke5.Parent = Frame11;
        local BodyBold3 = UITheme.Font.BodyBold;
        local BrassBright2 = Color.BrassBright;
        local TextLabel15 = Instance.new("TextLabel");
        TextLabel15.BackgroundTransparency = 1;
        TextLabel15.Text = "";
        TextLabel15.FontFace = BodyBold3;
        TextLabel15.TextSize = 12;
        TextLabel15.TextColor3 = BrassBright2;
        TextLabel15.Parent = TextButton;
        TextLabel15.Name = "Octave";
        TextLabel15.Position = UDim2.fromOffset(6, 8);
        TextLabel15.Size = UDim2.new(1, -12, 0, 14);
        TextLabel15.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel15.Visible = false;
        TextLabel15.ZIndex = 7;
        TextButton.InputBegan:Connect(function(p55) -- Line: 663
            -- upvalues: i (copy), u21 (ref), Input (ref), u38 (ref)
            local v56 = i;

            if p55.UserInputType ~= Enum.UserInputType.Touch then
                p55 = p55.UserInputType == Enum.UserInputType.MouseButton1 and "Mouse" or nil;
            end;

            if p55 then
                if not u21 then
                    return;
                end;

                if Input.LanesLive and not Input.LanesLive() then
                    return;
                end;

                u38[p55] = v56;
                Input.Press("Improv", v56);
            end;
        end);
        TextButton.InputEnded:Connect(keyUp);
        u15[i] = {
            Role = nil,
            Tween = nil,
            Pad = TextButton,
            Edge = UIStroke3,
            Top = Frame9,
            Main = TextLabel11,
            Ghost = v53,
            Sub = TextLabel12,
            Next = TextLabel13,
            Key = TextLabel14,
            Cap = Frame10,
            CapEdge = UIStroke4,
            CapSize = UISizeConstraint2,
            Shade = Frame12,
            Dot = Frame11,
            DotCorner = UICorner10,
            DotRing = UIStroke5,
            Rest = Color.CharcoalSoft,
            Oct = TextLabel15
        };
        local _ = i;
    end;

    for _, v in { 1, -1 } do
        local TextButton = Instance.new("TextButton");
        TextButton.Name = v == 1 and "OctaveUp" or "OctaveDown";
        TextButton.Text = v == 1 and "Octave up" or "Octave down";
        TextButton.FontFace = UITheme.Font.BodyBold;
        TextButton.TextSize = 14;
        TextButton.TextWrapped = true;
        TextButton.TextColor3 = Color.Cream;
        TextButton.AutoButtonColor = false;
        TextButton.Selectable = false;
        TextButton.BackgroundColor3 = Color.CharcoalSoft;
        TextButton.Visible = false;
        TextButton.ZIndex = 6;
        TextButton.Parent = u5;
        local UDim_new_ret6 = UDim.new(0, 10);
        local UICorner6 = Instance.new("UICorner");
        UICorner6.CornerRadius = UDim_new_ret6 or UDim.new(0, 8);
        UICorner6.Parent = TextButton;
        local Brass3 = Color.Brass;
        local UIStroke3 = Instance.new("UIStroke");
        UIStroke3.Color = Brass3;
        UIStroke3.Thickness = 2;
        UIStroke3.Transparency = 0.3;
        UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke3.Parent = TextButton;
        TextButton.InputBegan:Connect(function(p57) -- Line: 692
            -- upvalues: v (copy), u21 (ref), Input (ref), u42 (ref)
            local v58 = v;

            if p57.UserInputType ~= Enum.UserInputType.Touch then
                p57 = p57.UserInputType == Enum.UserInputType.MouseButton1 and "Mouse" or nil;
            end;

            if p57 and u21 then
                if not u21.Octave then
                    return;
                end;

                if Input.LanesLive and not Input.LanesLive() then
                    return;
                end;

                u42[p57] = v58;
                Input.SetOctaveTouch(v58, true);
            end;
        end);
        TextButton.InputEnded:Connect(keyUp);
        u25.Buttons[v] = TextButton;
    end;
end;

local function isPhone() -- Line: 703
    -- upvalues: UserInputService (copy), u5 (ref)
    if not UserInputService.TouchEnabled then
        return false;
    end;

    local v59;

    if u5 then
        v59 = u5.AbsoluteSize;
    else
        v59 = Vector2.zero;
    end;

    if v59.X < 10 then
        v59 = workspace.CurrentCamera.ViewportSize;
    end;

    return math.min(v59.X, v59.Y) < 600;
end;

local function wantSplit() -- Line: 714
    -- upvalues: Settings (copy), UserInputService (copy), u5 (ref)
    local ImprovTouchLayout = Settings.Get().ImprovTouchLayout;

    if ImprovTouchLayout == "Split" then
        return true;
    end;

    if ImprovTouchLayout == "Row" then
        return false;
    end;

    if not UserInputService.TouchEnabled then
        return false;
    end;

    local v60;

    if u5 then
        v60 = u5.AbsoluteSize;
    else
        v60 = Vector2.zero;
    end;

    if v60.X < 10 then
        v60 = workspace.CurrentCamera.ViewportSize;
    end;

    return math.min(v60.X, v60.Y) < 600;
end;

local function layoutHeader(p61) -- Line: 726
    -- upvalues: u14 (copy), u7 (ref), u23 (ref), u8 (ref), u10 (ref), u9 (ref), u13 (copy)
    if u14.Narrow == p61 then
        return;
    end;

    u14.Narrow = p61;
    local v62;

    if p61 then
        v62 = Enum.TextXAlignment.Right;
    else
        v62 = Enum.TextXAlignment.Center;
    end;

    u7.Size = UDim2.new(p61 and 0.5 or 0.4, p61 and -20 or 0, 0, 40);
    u23.Size = u7.Size;
    u8.AnchorPoint = Vector2.new(p61 and 1 or 0.5, 0);
    local v63;

    if p61 then
        v63 = UDim2.new(1, -16, 0, 45);
    else
        v63 = UDim2.new(0.5, 0, 0, 36);
    end;

    u8.Position = v63;
    local v64;

    if p61 then
        v64 = UDim2.new(0.5, 0, 0, 20);
    else
        v64 = UDim2.new(0.3, 0, 0, 26);
    end;

    u8.Size = v64;
    u8.TextSize = p61 and 16 or 20;
    u8.TextXAlignment = v62;
    u10.Position = UDim2.new(1, -16, 0, p61 and 25 or 34);
    u10.Size = UDim2.new(p61 and 0.5 or 0.35, 0, 0, p61 and 20 or 22);
    u9.Position = UDim2.new(1, -16, 0, p61 and 5 or 10);
    u9.Size = UDim2.new(p61 and 0.5 or 0.35, 0, 0, 20);
    u13.Badge.AnchorPoint = Vector2.new(p61 and 0 or 0.5, 0);
    local Badge = u13.Badge;
    local v65;

    if p61 then
        v65 = UDim2.fromOffset(16, 92);
    else
        v65 = UDim2.new(0.5, 0, 0, 7);
    end;

    Badge.Position = v65;
end;

local function topReserve(p66) -- Line: 750
    -- upvalues: u5 (ref)
    local v67 = u5 and u5.Parent;

    if v67 then
        v67 = v67:FindFirstChild("JBS_UI");
    end;

    local v68 = 0;

    for _, v in p66 and { "TopBar", "LeaveStage", "PracticeMetronome", "PracticeLoopLine" } or { "TopBar" } do
        local v69 = v67 and v67.Enabled and v67:FindFirstChild(v, true);

        if v69 and (v69:IsA("GuiObject") and v69.Visible) then
            v68 = math.max(v68, v69.AbsolutePosition.Y + v69.AbsoluteSize.Y - u5.AbsolutePosition.Y + 8);
        end;
    end;

    local v70 = p66 and (v67 and v67.Enabled) and v67:FindFirstChild("TopBar", true);
    local v71;

    if v70 then
        v71 = v67:FindFirstChild("LeaveStage", true);
    else
        v71 = v70;
    end;

    if v70 and (v70:IsA("GuiObject") and (v70.Visible and (v71 and (v71:IsA("GuiObject") and (v71.Visible and u5.AbsoluteSize.X < u5.AbsoluteSize.Y))))) then
        v68 = math.max(v68, v70.AbsolutePosition.Y + v70.AbsoluteSize.Y - u5.AbsolutePosition.Y + 69 * (v70.AbsoluteSize.Y / 50) + 8);
    end;

    return v68;
end;

local function layout() -- Line: 773
    -- upvalues: u5 (ref), Settings (copy), UserInputService (copy), u14 (copy), u21 (ref), Input (copy), u25 (copy), u15 (copy), u6 (ref), topReserve (copy), PracticeSide (copy), layoutHeader (copy)
    if not u5 then
        return;
    end;

    local v72 = Settings.Get();
    local v73 = tonumber(v72.TouchSpacing) or 1;
    local math_clamp_ret = math.clamp(v73, 0.8, 1.4);
    local v74 = tonumber(v72.TouchPadSize) or 1;
    local math_clamp_ret2 = math.clamp(v74, 0.8, 1.5);
    local AbsoluteSize = u5.AbsoluteSize;

    if AbsoluteSize.X < 10 then
        AbsoluteSize = workspace.CurrentCamera.ViewportSize;
    end;

    local v75;

    if UserInputService.TouchEnabled then
        local v76;

        if u5 then
            v76 = u5.AbsoluteSize;
        else
            v76 = Vector2.zero;
        end;

        if v76.X < 10 then
            v76 = workspace.CurrentCamera.ViewportSize;
        end;

        v75 = math.min(v76.X, v76.Y) < 600;
    else
        v75 = false;
    end;

    if v75 then
        v75 = AbsoluteSize.X < AbsoluteSize.Y;
    end;

    local v77 = not v75;

    if v77 then
        local ImprovTouchLayout = Settings.Get().ImprovTouchLayout;

        if ImprovTouchLayout == "Split" then
            v77 = true;
        elseif ImprovTouchLayout == "Row" or not UserInputService.TouchEnabled then
            v77 = false;
        else
            local v78;

            if u5 then
                v78 = u5.AbsoluteSize;
            else
                v78 = Vector2.zero;
            end;

            if v78.X < 10 then
                v78 = workspace.CurrentCamera.ViewportSize;
            end;

            v77 = math.min(v78.X, v78.Y) < 600;
        end;
    end;

    u14.Split = v77;
    u14.Stack = v75;
    local v79;

    if u21 == nil or u21.Octave ~= true then
        v79 = false;
    else
        v79 = Input.DeviceKind() == "Touch";
    end;

    local v80 = u25.Buttons[1];
    local v81 = u25.Buttons[-1];
    u25.Shown = v79;
    v80.Visible = v79;
    v81.Visible = v79;
    local v82;

    if v75 then
        local math_floor_ret = math.floor((math_clamp_ret - 0.8) * 15 + 6 + 0.5);
        local v83 = tonumber(v72.TouchSplitInset) or 0;
        local v84 = math.clamp(v83, 0, 0.2) * AbsoluteSize.X;
        local v85 = math.floor(v84) + 6;
        local v86 = tonumber(v72.TouchSplitRaise) or 0;
        local v87 = math.clamp(v86, 0, 0.4) * AbsoluteSize.Y;
        local v88 = math.floor(v87) + 10;
        local math_floor_ret2 = math.floor((AbsoluteSize.X - v85 * 2 - math_floor_ret * 3) / 4);
        local v89 = math_floor_ret2 * 4 + math_floor_ret * 3;
        local math_floor_ret3 = math.floor((AbsoluteSize.X - v89) / 2);
        local v90 = not v79 and 0 or math_floor_ret + 44;
        local v91 = math.clamp(AbsoluteSize.Y * 0.17, 72, 160) * math_clamp_ret2;
        local math_floor_ret4 = math.floor(v91);
        local math_floor_ret5 = math.floor((AbsoluteSize.Y - v88 - math_floor_ret - 180 - v90) / 2);
        local math_min_ret = math.min(math_floor_ret4, math_floor_ret5);
        local math_max_ret = math.max(44, math_min_ret);

        if v79 then
            local math_max_ret2 = math.max(math_floor_ret2, 96);
            local v92 = math.floor(v89 / 2) - math_floor_ret;
            local math_min_ret2 = math.min(math_max_ret2, v92);
            local v93 = -(v88 + math_max_ret * 2 + math_floor_ret * 2);

            for _, v in { v80, v81 } do
                v.Parent = u5;
                v.Size = UDim2.fromOffset(math_min_ret2, 44);
            end;

            local Vector2_new_ret = Vector2.new(0, 1);
            local UDim2_new_ret = UDim2.new(0, math_floor_ret3, 1, v93);
            v81.AnchorPoint = Vector2_new_ret;
            v81.Position = UDim2_new_ret;
            local Vector2_new_ret2 = Vector2.new(1, 1);
            local UDim2_new_ret2 = UDim2.new(0, math_floor_ret3 + v89, 1, v93);
            v80.AnchorPoint = Vector2_new_ret2;
            v80.Position = UDim2_new_ret2;
        end;

        for _, v in { "Left", "Right" } do
            local v94 = u14[v];
            local v95 = v ~= "Right" and 0 or math_max_ret + math_floor_ret;
            v94.Size = UDim2.fromOffset(v89, math_max_ret);
            local v96;

            if v == "Left" then
                v96 = UDim2.new(0, math_floor_ret3, 1, -v88);
            else
                v96 = UDim2.new(0, math_floor_ret3 + v89, 1, -(v88 + v95));
            end;

            v94.Position = v96;
            v94.Visible = true;
            u14[v .. "List"].Padding = UDim.new(0, math_floor_ret);
        end;

        for i = 1, 8 do
            local Pad = u15[i].Pad;
            local v97;

            if i <= 4 then
                v97 = u14.Left;
            else
                v97 = u14.Right;
            end;

            Pad.Parent = v97;
            Pad.Size = UDim2.new(0, math_floor_ret2, 1, 0);
            local _ = i;
        end;

        u14.Row.Visible = false;
        u14.Key = Vector2.new(math_floor_ret2, math_max_ret);
        local v98 = math_max_ret * 2 + math_floor_ret + v88 + 8 + v90;
        u6.AnchorPoint = Vector2.new(0.5, 1);
        u6.Position = UDim2.new(0.5, 0, 1, -v98);
        local UDim2_fromOffset = UDim2.fromOffset;
        local v99 = AbsoluteSize.Y - v98;
        local v100 = topReserve(true);
        local v101 = v99 - math.max(18, v100);
        local math_clamp_ret3 = math.clamp(v101, 100, 260);
        u6.Size = UDim2_fromOffset(v89, (math.floor(math_clamp_ret3)));
        u14.Size.MinSize = Vector2.new(200, 100);
        u14.Ribbon.Size = UDim2.new(1, -20, 1, -96);
        v82 = v89 < 520;
    elseif v77 then
        local math_floor_ret = math.floor((math_clamp_ret - 0.8) * 25 + 6 + 0.5);
        local v102 = tonumber(v72.TouchSplitInset) or 0;
        local v103 = math.clamp(v102, 0, 0.2) * AbsoluteSize.X;
        local v104 = math.floor(v103) + 10;
        local v105 = tonumber(v72.TouchSplitRaise) or 0;
        local v106 = math.clamp(v105, 0, 0.4) * AbsoluteSize.Y;
        local v107 = math.floor(v106) + 10;
        local math_floor_ret2 = math.floor((AbsoluteSize.X / 2 - v104 - 8 - math_floor_ret * 3) / 4);
        local v108 = math.clamp((AbsoluteSize.X * 0.46 - math_floor_ret * 3) / 4, 44, 150) * math_clamp_ret2;
        local math_min_ret = math.min(v108, math_floor_ret2);
        local math_floor_ret3 = math.floor(math_min_ret);
        local math_max_ret = math.max(44, math_floor_ret3);
        local v109 = math_max_ret * 4 + math_floor_ret * 3;
        local v110 = math.clamp(AbsoluteSize.Y * 0.36, 72, 210) * math_clamp_ret2;
        local math_floor_ret4 = math.floor(v110);
        local math_min_ret2 = math.min(math_floor_ret4, AbsoluteSize.Y - v107 - 120);
        local math_max_ret2 = math.max(44, math_min_ret2);

        for _, v in { "Left", "Right" } do
            local v111 = u14[v];
            v111.Size = UDim2.fromOffset(v109, math_max_ret2);
            local v112;

            if v == "Left" then
                v112 = UDim2.new(0, v104, 1, -v107);
            else
                v112 = UDim2.new(1, -v104, 1, -v107);
            end;

            v111.Position = v112;
            v111.Visible = true;
            u14[v .. "List"].Padding = UDim.new(0, math_floor_ret);
        end;

        for i = 1, 8 do
            local Pad = u15[i].Pad;
            local v113;

            if i <= 4 then
                v113 = u14.Left;
            else
                v113 = u14.Right;
            end;

            Pad.Parent = v113;
            Pad.Size = UDim2.new(0, math_max_ret, 1, 0);
            local _ = i;
        end;

        local v114 = PracticeSide.PanelWidth(AbsoluteSize.X, u14.SideNeed);

        if v79 then
            local math_clamp_ret3 = math.clamp(math_max_ret, 72, 96);
            local v115 = -(v107 + math_max_ret2 + math_floor_ret);
            local v116 = math.floor((AbsoluteSize.X - v114) / 2) - math_clamp_ret3 - 4;
            local math_min_ret3 = math.min(v104, v116);
            local math_max_ret3 = math.max(4, math_min_ret3);

            for _, v in { v80, v81 } do
                v.Parent = u5;
                v.Size = UDim2.fromOffset(math_clamp_ret3, 44);
            end;

            local Vector2_new_ret = Vector2.new(0, 1);
            local UDim2_new_ret = UDim2.new(0, math_max_ret3, 1, v115);
            v81.AnchorPoint = Vector2_new_ret;
            v81.Position = UDim2_new_ret;
            local Vector2_new_ret2 = Vector2.new(1, 1);
            local UDim2_new_ret2 = UDim2.new(1, -math_max_ret3, 1, v115);
            v80.AnchorPoint = Vector2_new_ret2;
            v80.Position = UDim2_new_ret2;
        end;

        u14.Row.Visible = false;
        u14.Key = Vector2.new(math_max_ret, math_max_ret2);
        u6.AnchorPoint = Vector2.new(0.5, 1);
        u6.Position = UDim2.new(0.5, 0, 1, -(math_max_ret2 + v107 + 8));
        local v117 = AbsoluteSize.Y - math_max_ret2 - v107 - 8;
        local v118 = topReserve();
        local v119 = v117 - math.max(18, v118);
        local UDim2_fromOffset = UDim2.fromOffset;
        local math_clamp_ret3 = math.clamp(v119, 100, 260);
        u6.Size = UDim2_fromOffset(v114, (math.floor(math_clamp_ret3)));
        v82 = v114 < 520;
        u14.Size.MinSize = Vector2.new(260, 100);
        u14.Ribbon.Size = UDim2.new(1, -20, 1, -96);
    else
        local math_floor_ret = math.floor((math_clamp_ret - 0.8) * 15 + 6 + 0.5);

        for i = 1, 8 do
            local Pad = u15[i].Pad;
            Pad.Parent = u14.Row;
            Pad.Size = UDim2.new(0.125, -math_floor_ret, 1, 0);
            local _ = i;
        end;

        u14.RowList.Padding = UDim.new(0, math_floor_ret);
        u14.Row.Visible = true;
        u14.Left.Visible = false;
        u14.Right.Visible = false;
        local v120 = v79 and 72 or 0;
        u14.Row.Position = UDim2.new(0, (not v79 and 0 or v120 + math_floor_ret) + 10, 1, -10);
        u14.Row.Size = UDim2.new(1, -((not v79 and 0 or (v120 + math_floor_ret) * 2) + 20), 0.38, 0);

        if v79 then
            for _, v in { v80, v81 } do
                v.Parent = u6;
                v.Size = UDim2.new(0, v120, 0.38, 0);
            end;

            local Vector2_new_ret = Vector2.new(0, 1);
            local UDim2_new_ret = UDim2.new(0, 10, 1, -10);
            v81.AnchorPoint = Vector2_new_ret;
            v81.Position = UDim2_new_ret;
            local Vector2_new_ret2 = Vector2.new(1, 1);
            local UDim2_new_ret2 = UDim2.new(1, -10, 1, -10);
            v80.AnchorPoint = Vector2_new_ret2;
            v80.Position = UDim2_new_ret2;
        end;

        u6.AnchorPoint = Vector2.new(0.5, 1);
        u6.Position = UDim2.new(0.5, 0, 1, -8);
        u6.Size = UDim2.new(0.62, 0, 0.6, 0);
        u14.Size.MinSize = Vector2.new(math.min(420, AbsoluteSize.X - 16), 260);
        u14.Ribbon.Size = UDim2.new(1, -20, 0.62, -90);
        u14.Key = nil;
        v82 = math.max(AbsoluteSize.X * 0.62, u14.Size.MinSize.X) < 520;
    end;

    layoutHeader(v82);
end;

local function harmonicRole(p121, p122) -- Line: 931
    -- upvalues: Chords (copy)
    if p121 and p122 then
        return Chords.Role(p121, p122 % 12);
    end;

    return nil;
end;

local function roleLook(p123, p124) -- Line: 939
    -- upvalues: u15 (copy), Off (ref), Color (copy), u21 (ref)
    local v125 = u15[p123];

    if not v125 then
        return;
    end;

    local v126;

    if p124 then
        v126 = Off[p124];
    else
        v126 = p124;
    end;

    v125.Role = p124;

    if v126 then
        v125.Dot.Visible = true;
        v125.Dot.BackgroundColor3 = v126;

        if p124 == "Root" then
            v125.Dot.Size = UDim2.fromOffset(10, 10);
            v125.Dot.Rotation = 45;
            v125.DotCorner.CornerRadius = UDim.new(0, 2);
            v125.Dot.BackgroundTransparency = 0;
            v125.DotRing.Transparency = 1;
        elseif p124 == "Chord" then
            v125.Dot.Size = UDim2.fromOffset(10, 10);
            v125.Dot.Rotation = 0;
            v125.DotCorner.CornerRadius = UDim.new(1, 0);
            v125.Dot.BackgroundTransparency = 0;
            v125.DotRing.Transparency = 1;
        else
            v125.Dot.Size = UDim2.fromOffset(11, 11);
            v125.Dot.Rotation = 0;
            v125.DotCorner.CornerRadius = UDim.new(1, 0);
            v125.Dot.BackgroundTransparency = 1;
            v125.DotRing.Color = v126;
            v125.DotRing.Transparency = 0;
        end;

        v125.Rest = Color.CharcoalSoft:Lerp(v126, p124 == "Root" and 0.2 or 0.13);
    else
        v125.Dot.Visible = false;
        v125.Rest = Color.CharcoalSoft;
    end;

    if not (u21 and u21.Held[p123]) then
        if v125.Tween then
            v125.Tween:Cancel();
            v125.Tween = nil;
        end;

        v125.Pad.BackgroundColor3 = v125.Rest;
    end;
end;

local function applyColors() -- Line: 983
    -- upvalues: Settings (copy), u16 (ref), UITheme (copy), Off (ref), RoleColors (copy), u15 (copy), roleLook (copy), u17 (copy), u19 (copy)
    local ColorBlind = Settings.Get().ColorBlind;
    u16 = UITheme.LaneColors(ColorBlind, 8);
    Off = RoleColors[ColorBlind] or RoleColors.Off;

    for i, v in u15 do
        v.Edge.Color = u16[i];
        v.CapEdge.Color = u16[i];
        v.Top.BackgroundColor3 = u16[i];
        roleLook(i, v.Role);
    end;

    for _, v in u17 do
        if v.Frame.Visible then
            v.Frame.BackgroundColor3 = u16[v.Lane] or v.Frame.BackgroundColor3;
        end;
    end;

    for _, v in u19 do
        if v.Frame.Visible then
            v.Stroke.Color = u16[v.Lane] or v.Stroke.Color;
        end;
    end;
end;

local function refreshKeys() -- Line: 1005
    -- upvalues: Settings (copy), u15 (copy), Input (copy), u14 (copy), u25 (copy)
    local v127 = Settings.Get().LaneLabels ~= false;
    local v128 = false;

    for i, v in u15 do
        v.Key.Text = Input.KeyLabel("Improv", i);
        local v129;

        if v127 then
            v129 = v.Key.Text ~= "";
        else
            v129 = v127;
        end;

        v.Cap.Visible = v129;
        v128 = v128 or v.Cap.Visible;
        v.CapSize.MaxSize = Vector2.new(#v.Key.Text > 2 and 120 or 64, 56);
    end;

    u14.MainY = v128 and 0.26 or 0.4;

    for _, v in u15 do
        local Main = v.Main;
        local v130;

        if v128 then
            v130 = UDim2.new(1, -4, 0.2, 0);
        else
            v130 = UDim2.new(1, -4, 0, 32);
        end;

        Main.Size = v130;
        v.Ghost.Size = v.Main.Size;
        v.Main.Position = UDim2.fromScale(0.5, u14.MainY);
        v.Sub.Position = UDim2.fromScale(0.5, v128 and 0.45 or 0.64);
        v.Dot.Position = UDim2.fromScale(0.5, v128 and 0.585 or 0.8);
        v.Next.Position = UDim2.new(0.5, 0, 0, v128 and 5 or 10);
    end;

    u25.Key = nil;
end;

local u131 = {
    ImprovTouchLayout = true,
    TouchSpacing = true,
    TouchPadSize = true,
    TouchSplitRaise = true,
    TouchSplitInset = true
};
local u132 = {
    Keys = true,
    PadKeys = true,
    PadLayout = true,
    PadImprov = true,
    LaneLabels = true
};
local u133 = false;

local function startListening() -- Line: 1038
    -- upvalues: u133 (ref), u5 (ref), layout (copy), Input (copy), refreshKeys (copy), Settings (copy), u131 (copy), u132 (copy), applyColors (copy)
    if u133 then
        return;
    end;

    u133 = true;
    u5:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout);
    Input.DeviceChanged:Connect(function() -- Line: 1044
        -- upvalues: refreshKeys (ref), layout (ref)
        refreshKeys();
        layout();
    end);
    Settings.Changed:Connect(function(p134, p135) -- Line: 1048
        -- upvalues: u131 (ref), u132 (ref), layout (ref), refreshKeys (ref), applyColors (ref)
        local v136 = p135 or {};
        local v137 = false;
        local v138 = false;

        for i in v136 do
            v137 = v137 or u131[i] == true;
            v138 = v138 or u132[i] == true;
        end;

        if v137 then
            layout();
        end;

        if v138 then
            task.defer(refreshKeys);
        end;

        if v136.ColorBlind then
            applyColors();
        end;
    end);
end;

local function currentWindow(p139) -- Line: 1068
    -- upvalues: u21 (ref)
    if not u21 then
        return nil, nil;
    end;

    local v140 = nil;

    for _, v in u21.Windows do
        if v.StartBeat - 0.5 <= p139 and p139 < v.EndBeat then
            return v, nil;
        end;

        if p139 < v.StartBeat and not v140 then
            v140 = v;
        end;
    end;

    return nil, v140;
end;

local function laneMap(p141, p142) -- Line: 1084
    -- upvalues: u21 (ref)
    local Timeline = u21.Plan.Timeline;
    local v143 = Timeline:LaneMaps(u21.Inst, p141.SlotStart, p141.SlotEnd);

    return v143[Timeline:IndexAt((math.max(p142, p141.StartBeat)))], v143[Timeline:IndexAt((math.max(p142, p141.StartBeat))) + 1];
end;

local function writtenName(p144) -- Line: 1090
    -- upvalues: Pitch (copy), u21 (ref)
    return Pitch.Name((p144 + u21.Inst.Written) % 12, u21.Plan.Flats);
end;

local function lightLane(p145, p146) -- Line: 1094
    -- upvalues: u15 (copy), u16 (ref), Color (copy), Settings (copy), GuiService (copy), TweenService (copy)
    local v147 = u15[p145];

    if not v147 then
        return;
    end;

    local v148 = u16[p145];

    if v147.Tween then
        v147.Tween:Cancel();
        v147.Tween = nil;
    end;

    if v147.TextTween then
        v147.TextTween:Cancel();
        v147.TextTween = nil;
    end;

    v147.Cap.Position = UDim2.new(0.5, 0, 1, p146 and -5 or -8);
    local Cap = v147.Cap;
    local v149;

    if p146 then
        v149 = v148:Lerp(Color.Cream, 0.4);
    else
        v149 = Color.Cream;
    end;

    Cap.BackgroundColor3 = v149;

    if p146 then
        v147.Pad.BackgroundColor3 = v148:Lerp(Color.Black, 0.35);
        v147.Edge.Transparency = 0;
        local v150;

        if Settings.Get().ReducedMotion == true then
            v150 = true;
        else
            local v151;
            v150, v151 = pcall(function() -- Line: 160
                -- upvalues: GuiService (ref)
                return GuiService.ReducedMotionEnabled;
            end);

            if v150 then
                v150 = v151 == true;
            end;
        end;

        if not v150 then
            v147.TextTween = TweenService:Create(v147.Main, TweenInfo.new(0.08), {
                TextColor3 = Color.Black
            });
            v147.TextTween:Play();
        end;
    else
        v147.Tween = TweenService:Create(v147.Pad, TweenInfo.new(0.16), {
            BackgroundColor3 = v147.Rest or Color.CharcoalSoft
        });
        v147.Tween:Play();
        v147.Edge.Transparency = 0.35;
        v147.Main.TextColor3 = Color.Cream;
    end;
end;

local function ribbonStart(p152, p153) -- Line: 1127
    -- upvalues: u17 (copy), u18 (ref), u16 (ref)
    local v154 = u17[u18];
    u18 = u18 % 48 + 1;
    v154.Lane = p152;
    v154.Start = p153;
    v154.Stop = nil;
    v154.Frame.BackgroundColor3 = u16[p152];
    v154.Frame.Visible = true;

    return v154;
end;

local function partnerRibbonStart(p155, p156) -- Line: 1138
    -- upvalues: u19 (copy), u20 (ref), u16 (ref), Color (copy)
    local v157 = u19[u20];
    u20 = u20 % 24 + 1;
    v157.Lane = p155;
    v157.Start = p156;
    v157.Stop = nil;
    v157.Stroke.Color = u16[p155] or Color.Cream;
    v157.Frame.Visible = true;

    return v157;
end;

local function compMap(p158, p159) -- Line: 1150
    -- upvalues: u21 (ref), Charts (copy)
    local Timeline = u21.Plan.Timeline;
    local math_max_ret = math.max(p159, p158.StartBeat);
    local v160 = p158.SlotStart * 4096 + Timeline:IndexAt(math_max_ret);
    local v161 = u21.CompCache[v160];

    if v161 == nil then
        v161 = Charts.CompMap(u21.Plan, u21.Inst, p158.SlotStart, p158.SlotEnd, math_max_ret) or false;
        u21.CompCache[v160] = v161;
    end;

    return v161 or nil;
end;

local function mapsAt(p162, p163) -- Line: 1164
    -- upvalues: compMap (copy), laneMap (copy)
    if p162.Role ~= "Comp" then
        return laneMap(p162, p163);
    end;

    local v164 = compMap(p162, p163);
    local v165;

    if v164 and v164.Segment.EndBeat < p162.SlotEnd then
        v165 = compMap(p162, v164.Segment.EndBeat + 0.001) or nil;
    else
        v165 = nil;
    end;

    return v164, v165;
end;

local function chairName(p166) -- Line: 1173
    -- upvalues: u21 (ref), Instruments (copy)
    if not p166 then
        return "";
    end;

    local v167 = u21.Plan.Parts[p166];

    if v167 then
        v167 = Instruments.Get(v167.Instrument);
    end;

    if v167 then
        return v167.Name;
    end;

    return p166 == "DRUMS" and "Drums" or tostring(p166);
end;

local u168 = {
    Solo = "solos",
    Call = "calls",
    Response = "answers",
    Phrase = "takes the phrase",
    Melody = "plays the melody",
    Comp = "comps"
};

local function duetTitle(p169) -- Line: 1188
    -- upvalues: Arranger (copy), u21 (ref), Instruments (copy)
    if not (p169 and (p169.PartnerChair and p169.Format ~= "Solo")) then
        return "IMPROVISE";
    end;

    local v170 = Arranger.DuetFormatById[p169.Format];
    local v171;

    if p169.Format == "Trade" then
        v171 = "Trading";
    elseif v170 then
        v171 = v170.Name;
    else
        v171 = tostring(p169.Format);
    end;

    local string_upper_ret = string.upper(v171);
    local string_upper = string.upper;
    local PartnerChair = p169.PartnerChair;
    local v172;

    if PartnerChair then
        local v173 = u21.Plan.Parts[PartnerChair];

        if v173 then
            v173 = Instruments.Get(v173.Instrument);
        end;

        if v173 then
            v172 = v173.Name;
        else
            v172 = PartnerChair == "DRUMS" and "Drums" or tostring(PartnerChair);
        end;
    else
        v172 = "";
    end;

    return string_upper_ret .. "  with  " .. string_upper(v172);
end;

function u4.Begin(p174) -- Line: 1201
    -- upvalues: u5 (ref), build (copy), u21 (ref), Instruments (copy), u4 (copy), u38 (ref), u42 (ref), Input (copy), startListening (copy), layout (copy), u15 (copy), Color (copy), applyColors (copy), refreshKeys (copy)
    if not u5 then
        build();
    end;

    local v175 = p174.Plan.Parts[p174.Chair];
    local v176 = {};

    for _, v in p174.Windows do
        if v.PartnerChair then
            v176[v.PartnerChair] = true;
        end;
    end;

    u21 = {
        PartnerNotes = 0,
        CtxW = nil,
        PartnerKey = nil,
        BadgeKey = nil,
        SegKey = nil,
        RoleKey = nil,
        XfadeAt = nil,
        ChordStep = nil,
        HintKey = nil,
        ArmT = nil,
        ArmedAny = false,
        Plan = p174.Plan,
        Session = p174.Session,
        Chair = p174.Chair,
        Windows = p174.Windows,
        Inst = Instruments.Get(v175.Instrument),
        InstId = v175.Instrument,
        Held = {},
        Echo = {
            Match = 0,
            Mismatch = 0
        },
        LocalPitch = {},
        Conductor = p174.Conductor,
        Partners = v176,
        PartnerHeld = {},
        CompCache = {},
        Arm = {
            Now = 0,
            Late = 0
        },
        Live = p174.Live ~= false,
        Wrap = p174.Wrap
    };
    u4.NotesPlayed = 0;
    u38 = {};
    u42 = {};
    u21.Poly = Instruments.ImprovPoly(u21.Inst);
    u21.PadChords = u21.Poly and not u21.Inst.Kit;
    Input.SetImprovChords(u21.PadChords, 2);
    u21.Octave = not u21.Inst.Kit;
    Input.SetImprovOctave(u21.Octave);
    startListening();
    layout();

    for i in u15 do
        local v177 = u15[i];

        if v177 then
            v177.Role = nil;
            v177.Dot.Visible = false;
            v177.Rest = Color.CharcoalSoft;

            if not (u21 and u21.Held[i]) then
                if v177.Tween then
                    v177.Tween:Cancel();
                    v177.Tween = nil;
                end;

                v177.Pad.BackgroundColor3 = v177.Rest;
            end;
        end;
    end;

    applyColors();
    refreshKeys();
    u5.Enabled = false;
    u4.Wanted = false;
    u4.Active = true;
end;

function u4.End() -- Line: 1251
    -- upvalues: u21 (ref), u4 (copy), Clock (copy), u38 (ref), u42 (ref), AudioEngine (copy), Input (copy), u5 (ref), u15 (copy), u14 (copy), u23 (ref), u7 (ref), u24 (ref), u25 (copy), u17 (copy), u19 (copy)
    if u21 then
        for i in table.clone(u21.Held) do
            u4.Release(i, Clock.ServerNow());
        end;
    end;

    u21 = nil;
    u4.Active = false;
    u4.Wanted = false;
    u38 = {};
    u42 = {};
    AudioEngine.DisarmImprov();
    Input.SetImprovChords(false);
    Input.SetImprovOctave(false);

    if u5 then
        u5.Enabled = false;

        for _, v in u15 do
            v.Ghost.Text = "";
            v.Ghost.TextTransparency = 1;
            v.Main.TextTransparency = 0;
            v.Main.Position = UDim2.fromScale(0.5, u14.MainY);
            v.Sub.TextTransparency = 0;
        end;

        u23.Text = "";
        u23.TextTransparency = 1;
        u7.TextTransparency = 0;
        u24.Scale = 1;
        u25.Chip.Visible = false;
        u25.Key = nil;

        for _, v in u25.Buttons do
            v.Visible = false;
        end;

        for _, v in u15 do
            v.Oct.Visible = false;
        end;

        for _, v in u17 do
            v.Frame.Visible = false;
        end;

        for _, v in u19 do
            v.Frame.Visible = false;
        end;
    end;
end;

function u4.SetWindows(p178) -- Line: 1299
    -- upvalues: u21 (ref)
    if not u21 or type(p178) ~= "table" then
        return false;
    end;

    local v179 = {};

    for _, v in p178 do
        if v.PartnerChair then
            v179[v.PartnerChair] = true;
        end;
    end;

    u21.Windows = p178;
    u21.Partners = v179;
    u21.ArmT = nil;

    return true;
end;

function u4.SetConductor(p180) -- Line: 1316
    -- upvalues: u21 (ref)
    if u21 and p180 then
        u21.Conductor = p180;
    end;
end;

function u4.SetSideNeed(p181) -- Line: 1325
    -- upvalues: u14 (copy), u5 (ref), u21 (ref), layout (copy)
    local v182;

    if type(p181) == "number" and p181 > 0 then
        v182 = math.floor(p181 + 0.5);
    else
        v182 = nil;
    end;

    if u14.SideNeed ~= v182 then
        u14.SideNeed = v182;

        if u5 and u21 then
            layout();
        end;
    end;
end;

function u4.Show(p183) -- Line: 1335
    -- upvalues: u5 (ref), u21 (ref), u4 (copy), layout (copy)
    if u5 then
        local v184;

        if p183 == true then
            v184 = u21 ~= nil;
        else
            v184 = false;
        end;

        u4.Wanted = v184;

        if v184 and not u5.Enabled then
            u5.Enabled = true;
            layout();
        end;

        u5.Enabled = v184;
    end;
end;

function u4.IsShown() -- Line: 1347
    -- upvalues: u5 (ref)
    local v185;

    if u5 == nil then
        v185 = false;
    else
        v185 = u5.Enabled;
    end;

    return v185;
end;

local function playedAt(p186) -- Line: 1354
    -- upvalues: Clock (copy)
    return p186 + Clock.Lead - Clock.AudioOffset;
end;

local function beatAt(p187) -- Line: 1358
    -- upvalues: Clock (copy), u21 (ref)
    return (p187 + Clock.Lead - Clock.AudioOffset - u21.Session.StartTime) / u21.Plan.SecPerBeat;
end;

function u4.Press(p188, p189) -- Line: 1362
    -- upvalues: u21 (ref), Clock (copy), currentWindow (copy), AudioEngine (copy), Input (copy), Charts (copy), Config (copy), lightLane (copy), u17 (copy), u18 (ref), u16 (ref), u4 (copy), Net (copy)
    if not u21 then
        return;
    end;

    local v190 = (p189 + Clock.Lead - Clock.AudioOffset - u21.Session.StartTime) / u21.Plan.SecPerBeat;
    local v191 = currentWindow(v190);

    if not v191 or v191.EndBeat < v190 then
        return;
    end;

    local v192 = p189 + Clock.Lead - Clock.AudioOffset;
    local Inst = u21.Inst;
    local v193 = AudioEngine.MixerNow() + 0.004;
    local v194 = nil;
    local v195 = false;
    local v196 = 0;
    local v197;

    if Inst.Kit then
        local v198 = Inst.Lanes8 and Inst.Lanes8[p188];

        if not v198 then
            return;
        end;

        v197 = AudioEngine.PlayArmedHit(v198.Hit, 0.85 * (v198.Vol or 1), "Mine", v198.Speed or 1);

        if not v197 then
            v197 = AudioEngine.Hit(v198.Hit, v193, nil, 0.85 * (v198.Vol or 1), "Mine", v198.Speed or 1);
            v195 = true;
        end;
    else
        v196 = Input.OctaveShift();
        v194 = Charts.ImprovPitch(u21.Plan, Inst, v191, v190, p188, v196);

        if not v194 then
            return;
        end;

        local v199 = v191.Role == "Comp" and 0.6 or 0.8;
        v197 = AudioEngine.PlayArmed(u21.InstId, v194, v199, "Mine");

        if not v197 then
            v197 = AudioEngine.Note(u21.InstId, v194, v193, nil, v199, "Mine");
            v195 = true;
        end;
    end;

    if not u21.Poly then
        local Armed = Config.Audio.Armed;
        local v200;

        if v195 or not (Inst.Kit or Armed.Skip) then
            v200 = nil;
        else
            v200 = Armed.HandOver;
        end;

        for i, v in table.clone(u21.Held) do
            if i ~= p188 then
                if not Inst.Kit then
                    AudioEngine.Release(v.Handle, v193, v200);
                end;

                if v.Ribbon then
                    v.Ribbon.Stop = p189;
                end;

                lightLane(i, false);
                u21.Held[i] = nil;
            end;
        end;

        if Inst.Kit and (u21.LastHit and u21.LastHit ~= v197) then
            AudioEngine.Release(u21.LastHit, v193, v200);
        end;
    end;

    if Inst.Kit then
        u21.LastHit = v197;
    end;

    if v195 then
        local Arm = u21.Arm;
        Arm.Late = Arm.Late + 1;
    else
        local Arm = u21.Arm;
        Arm.Now = Arm.Now + 1;
    end;

    local Held = u21.Held;
    local v201 = {
        Handle = v197,
        Pitch = v194
    };
    local v202 = u17[u18];
    u18 = u18 % 48 + 1;
    v202.Lane = p188;
    v202.Start = p189;
    v202.Stop = nil;
    v202.Frame.BackgroundColor3 = u16[p188];
    v202.Frame.Visible = true;
    v201.Ribbon = v202;
    v201.Late = v195;
    v201.Oct = v196;
    Held[p188] = v201;
    u21.LocalPitch[p188] = v194;
    local v203 = u4;
    v203.NotesPlayed = v203.NotesPlayed + 1;
    lightLane(p188, true);

    if u21.Live then
        local v204 = Net.Event("Improv");

        if v196 == 0 then
            v196 = nil;
        end;

        v204:FireServer(p188, true, v192, v196);
    end;
end;

function u4.Release(p205, p206) -- Line: 1441
    -- upvalues: u21 (ref), lightLane (copy), AudioEngine (copy), u1 (copy), Net (copy), Clock (copy)
    if not u21 then
        return;
    end;

    local v207 = u21.Held[p205];
    lightLane(p205, false);

    if not v207 then
        return;
    end;

    u21.Held[p205] = nil;

    if v207.Handle and not u21.Inst.Kit then
        local v208 = AudioEngine.MixerNow() + 0.004;
        local v209 = AudioEngine.NoteTimes(v207.Handle);

        if v209 then
            v208 = math.max(v208, v209 + (v207.Late and 0.3 or u1));
        end;

        AudioEngine.Release(v207.Handle, v208);
    end;

    if v207.Ribbon then
        v207.Ribbon.Stop = p206;
    end;

    if u21.Live then
        Net.Event("Improv"):FireServer(p205, false, p206 + Clock.Lead - Clock.AudioOffset);
    end;
end;

function u4.OnEcho(p210) -- Line: 1469
    -- upvalues: u21 (ref)
    if not (u21 and (p210.on and not u21.Inst.Kit)) then
        return;
    end;

    if p210.p == u21.LocalPitch[p210.l] then
        local Echo = u21.Echo;
        Echo.Match = Echo.Match + 1;

        return;
    end;

    local Echo = u21.Echo;
    Echo.Mismatch = Echo.Mismatch + 1;
end;

function u4.EchoStats() -- Line: 1480
    -- upvalues: u21 (ref)
    return u21 and u21.Echo or nil;
end;

function u4.ArmStats() -- Line: 1485
    -- upvalues: u21 (ref), AudioEngine (copy)
    if not u21 then
        return nil;
    end;

    local v211 = AudioEngine.ArmStats();
    local Late = u21.Arm.Late;
    v211.Now = u21.Arm.Now;
    v211.Late = Late;

    return v211;
end;

function u4.PartnerNote(p212) -- Line: 1495
    -- upvalues: u21 (ref), Clock (copy), u19 (copy), u20 (ref), u16 (ref), Color (copy)
    if not (u21 and (type(p212) == "table" and u21.Partners[p212.c])) then
        return;
    end;

    local v213 = tonumber(p212.l);

    if not (v213 and (v213 >= 1 and v213 <= 8)) then
        return;
    end;

    local v214 = tostring(p212.c) .. ":" .. v213;
    local v215 = Clock.ServerNow();
    local v216 = u21.PartnerHeld[v214];

    if v216 then
        v216.Stop = v215;
        u21.PartnerHeld[v214] = nil;
    end;

    if p212.on then
        local v217 = u21;
        v217.PartnerNotes = v217.PartnerNotes + 1;
        local v218 = u19[u20];
        u20 = u20 % 24 + 1;
        v218.Lane = v213;
        v218.Start = v215;
        v218.Stop = nil;
        v218.Stroke.Color = u16[v213] or Color.Cream;
        v218.Frame.Visible = true;

        if p212.h then
            v218.Stop = v215 + 0.12;

            return;
        end;

        u21.PartnerHeld[v214] = v218;
    end;
end;

function u4.DuetStatus() -- Line: 1522
    -- upvalues: u21 (ref), u5 (ref), u13 (copy), u10 (ref), u12 (ref)
    if not u21 then
        return nil;
    end;

    local CtxW = u21.CtxW;
    local v219 = {};
    local v220;

    if u5 == nil then
        v220 = false;
    else
        v220 = u5.Enabled;
    end;

    v219.Shown = v220;
    v219.Title = u13.Title and u13.Title.Text;

    if CtxW then
        CtxW = CtxW.Role;
    end;

    v219.Role = CtxW;
    v219.Turn = u10 and u10.Text;
    v219.Hint = u12 and u12.Text;
    v219.PartnerNotes = u21.PartnerNotes;

    return v219;
end;

function u4.HudStatus() -- Line: 1534
    -- upvalues: u21 (ref), u15 (copy), u26 (copy), u7 (ref), u14 (copy), u22 (ref), Input (copy), u25 (copy)
    if not u21 then
        return nil;
    end;

    local v221 = {};
    local v222 = {};

    for i, v in u15 do
        v221[i] = v.Role or "-";
        v222[i] = v.Main.Text;
    end;

    local v223 = 0;

    for _, v in u26.Cells do
        if v.Visible then
            v223 = v223 + 1;
        end;
    end;

    local v224 = {};
    v224.Chord = u7 and u7.Text;
    v224.Roles = table.concat(v221, " ");
    v224.Keys = table.concat(v222, " ");
    v224.Strip = u26.Shown;
    v224.NowShown = u26.Now and u26.Now.Visible;
    v224.Cells = v223;
    v224.Change = u26.Change and u26.Change.Visible;
    v224.Fading = u21.XfadeAt ~= nil;
    v224.Split = u14.Split;
    v224.Stack = u14.Stack;
    v224.Key = u14.Key and { u14.Key.X, u14.Key.Y };
    v224.ChordHint = u22 and (u22.Visible and u22.Text) or nil;
    v224.Poly = u21.Poly;
    local v225;

    if u21.Octave then
        v225 = Input.OctaveShift();
    else
        v225 = nil;
    end;

    v224.Octave = v225;
    v224.OctKeys = u21.Octave and { Input.KeyLabel("Octave", 1), Input.KeyLabel("Octave", 2) } or nil;
    local v226;

    if u25.Chip == nil then
        v226 = false;
    else
        v226 = u25.Chip.Visible;
    end;

    v224.OctChip = v226;
    v224.OctButtons = u25.Shown;
    local v227 = 0;

    for _, v in u15 do
        v227 = v227 + (v.Oct.Visible and 1 or 0);
    end;

    v224.OctMarks = v227;

    return v224;
end;

local u228 = {
    Ionian = "Major",
    Dorian = "Dorian",
    Phrygian = "Phrygian",
    Lydian = "Lydian",
    Mixolydian = "Mixolydian",
    Aeolian = "Natural minor",
    Locrian = "Locrian",
    LocrianNat2 = "Locrian #2",
    MelodicMinor = "Melodic minor",
    LydianDominant = "Lydian dominant",
    Altered = "Altered",
    HalfWholeDim = "Half-whole diminished",
    WholeHalfDim = "Whole-half diminished",
    WholeTone = "Whole tone",
    Blues = "Blues",
    MinorBlues = "Minor blues",
    MajorPentatonic = "Major pentatonic",
    MinorPentatonic = "Minor pentatonic",
    HarmonicMinor = "Harmonic minor",
    PhrygianDominant = "Phrygian dominant",
    Bebop = "Bebop dominant",
    BebopMajor = "Bebop major"
};

local function isDuet(p229) -- Line: 1578
    local v230;

    if p229 == nil or p229.PartnerChair == nil then
        v230 = false;
    else
        v230 = p229.Format ~= "Solo";
    end;

    return v230;
end;

local function plural(p231) -- Line: 1582
    return p231 == 1 and "" or "s";
end;

local function turnText(p232, p233, p234) -- Line: 1587
    -- upvalues: Arranger (copy), u21 (ref), Timing (copy)
    local v235 = Arranger.RoleText[p232.Role] or "Solo";
    local Plan = u21.Plan;
    local EndBeat = p232.EndBeat;

    if Timing.MusicalBeat then
        EndBeat = Timing.MusicalBeat(Plan, EndBeat);
    end;

    local Plan2 = u21.Plan;
    local v236;

    if Timing.MusicalBeat then
        v236 = Timing.MusicalBeat(Plan2, p233);
    else
        v236 = p233;
    end;

    local v237 = EndBeat - v236;
    local math_ceil_ret = math.ceil(v237 / p234);
    local math_max_ret = math.max(0, math_ceil_ret);

    if p233 < p232.StartBeat then
        local v238;

        if p232 == nil or p232.PartnerChair == nil then
            v238 = false;
        else
            v238 = p232.Format ~= "Solo";
        end;

        return not v238 and "Your turn - now!" or v235 .. " - now!";
    end;

    if (p232.Pickup or 0) > 0 and p233 < p232.StartBeat + p232.Pickup then
        return "Pickup - lead in!";
    end;

    local v239;

    if p232 == nil or p232.PartnerChair == nil then
        v239 = false;
    else
        v239 = p232.Format ~= "Solo";
    end;

    if not v239 then
        return string.format("Your turn: %d bar%s", math_max_ret, math_max_ret == 1 and "" or "s");
    end;

    local v240 = p232.TurnPlan and p232.TurnPlan.Turns[(p232.Turn or 0) + 1];
    local v241;

    if v240 then
        v241 = v240.Roles[u21.Chair];
    else
        v241 = v240;
    end;

    if v241 and v241 ~= p232.Role then
        return string.format("%s: %d bar%s, then %s", v235, math_max_ret, math_max_ret == 1 and "" or "s", Arranger.RoleText[v241] or v241);
    end;

    if not (v240 and (not v241 and v237 <= p234)) then
        return string.format("%s: %d bar%s", v235, math_max_ret, math_max_ret == 1 and "" or "s");
    end;

    local string_format = string.format;
    local math_ceil_ret2 = math.ceil(v237);

    return string_format("Hand off in %d", (math.max(1, math_ceil_ret2)));
end;

local function listenText(p242, p243, p244) -- Line: 1609
    -- upvalues: u21 (ref), Timing (copy), Arranger (copy), Instruments (copy), u168 (copy)
    if not p242 then
        local CtxW = u21.CtxW;
        local v245;

        if CtxW == nil or CtxW.PartnerChair == nil then
            v245 = false;
        else
            v245 = CtxW.Format ~= "Solo";
        end;

        return v245 and "Great duet!" or "Great solo!";
    end;

    local Plan = u21.Plan;
    local StartBeat = p242.StartBeat;

    if Timing.MusicalBeat then
        StartBeat = Timing.MusicalBeat(Plan, StartBeat);
    end;

    local Plan2 = u21.Plan;
    local v246;

    if Timing.MusicalBeat then
        v246 = Timing.MusicalBeat(Plan2, p243);
    else
        v246 = p243;
    end;

    local v247 = StartBeat - v246;
    local math_ceil_ret = math.ceil(v247 / p244);
    local v248;

    if p242 == nil or p242.PartnerChair == nil then
        v248 = false;
    else
        v248 = p242.Format ~= "Solo";
    end;

    local string_lower_ret = string.lower(Arranger.RoleText[p242.Role] or "turn");

    if v247 <= p244 then
        return (not v248 or p242.Role == "Solo") and "Get ready..." or string.format("Get ready - your %s!", string_lower_ret);
    end;

    if not v248 then
        return string.format("Listen - your turn in %d bar%s", math_ceil_ret, math_ceil_ret == 1 and "" or "s");
    end;

    local v249 = Arranger.TurnAt(p242.TurnPlan, p243);
    local v250;

    if v249 then
        v250 = v249.Order[1];
    else
        v250 = v249;
    end;

    if not v250 or v250 == u21.Chair then
        return string.format("Listen - your %s in %d bar%s", string_lower_ret, math_ceil_ret, math_ceil_ret == 1 and "" or "s");
    end;

    local string_format = string.format;
    local v251;

    if v250 then
        local v252 = u21.Plan.Parts[v250];

        if v252 then
            v252 = Instruments.Get(v252.Instrument);
        end;

        if v252 then
            v251 = v252.Name;
        else
            v251 = v250 == "DRUMS" and "Drums" or tostring(v250);
        end;
    else
        v251 = "";
    end;

    return string_format("Listen - %s %s. Your %s in %d bar%s", v251, u168[v249.Roles[v250]] or "plays", string_lower_ret, math_ceil_ret, math_ceil_ret == 1 and "" or "s");
end;

local function updateDuet(p253, p254, p255) -- Line: 1631
    -- upvalues: u21 (ref), u13 (copy), duetTitle (copy), Arranger (copy), Color (copy), Instruments (copy)
    local v256 = p253 or (p254 or (u21.CtxW or u21.Windows[1]));

    if v256 ~= u21.CtxW then
        u21.CtxW = v256;
        u13.Title.Text = duetTitle(v256);
    end;

    local v257;

    if p253 then
        local v258;

        if p253 == nil or p253.PartnerChair == nil then
            v258 = false;
        else
            v258 = p253.Format ~= "Solo";
        end;

        if v258 then
            v257 = p253.Role;
        else
            v257 = nil;
        end;
    else
        v257 = nil;
    end;

    if v257 ~= u21.BadgeKey then
        u21.BadgeKey = v257;
        u13.Badge.Visible = v257 ~= nil;

        if v257 then
            local v259 = v257 == "Comp";
            u13.BadgeText.Text = string.upper(Arranger.RoleText[v257] or v257);
            local v260;

            if v259 then
                v260 = Color.CharcoalLift;
            else
                v260 = Color.Brass;
            end;

            u13.Badge.BackgroundColor3 = v260;
            local v261;

            if v259 then
                v261 = Color.Cream;
            else
                v261 = Color.Black;
            end;

            u13.BadgeText.TextColor3 = v261;
        end;
    end;

    local v262;

    if v256 then
        local v263;

        if v256 == nil or v256.PartnerChair == nil then
            v263 = false;
        else
            v263 = v256.Format ~= "Solo";
        end;

        if v263 then
            v262 = v256.PartnerChair or nil;
        else
            v262 = nil;
        end;
    else
        v262 = nil;
    end;

    local v264;

    if v262 == nil or u21.Conductor == nil then
        v264 = false;
    else
        v264 = u21.Conductor:IsActive(v262, p255);
    end;

    local v265;

    if v262 then
        v265 = v262 .. (v264 and "+" or "-");
    else
        v265 = nil;
    end;

    if v265 ~= u21.PartnerKey then
        u21.PartnerKey = v265;
        u13.Partner.Visible = v262 ~= nil;

        if v262 then
            local PartnerText = u13.PartnerText;
            local string_upper = string.upper;
            local v266;

            if v262 then
                local v267 = u21.Plan.Parts[v262];

                if v267 then
                    v267 = Instruments.Get(v267.Instrument);
                end;

                if v267 then
                    v266 = v267.Name;
                else
                    v266 = v262 == "DRUMS" and "Drums" or tostring(v262);
                end;
            else
                v266 = "";
            end;

            PartnerText.Text = string_upper(v266) .. (v264 and "  playing" or "");
            local v268;

            if v264 then
                v268 = Color.Cream;
            else
                v268 = Color.CreamDim;
            end;

            u13.PartnerText.TextColor3 = v268;
            local v269;

            if v264 then
                v269 = Color.BrassBright;
            else
                v269 = Color.CharcoalLift;
            end;

            u13.PartnerDot.BackgroundColor3 = v269;
            local PartnerDot = u13.PartnerDot;
            local v270;

            if v264 then
                v270 = UDim2.fromOffset(14, 14);
            else
                v270 = UDim2.fromOffset(10, 10);
            end;

            PartnerDot.Size = v270;
        end;
    end;
end;

local function drawRibbon(p271, p272, p273, p274, p275) -- Line: 1666
    -- upvalues: u14 (copy)
    local Split = u14.Split;
    local v276 = p275 and 0.5 or 1;

    for _, v in p271 do
        if v.Frame.Visible then
            local v277 = (p272 - v.Start) * p273;
            local v278 = not v.Stop and 0 or math.max(0, (p272 - v.Stop) * p273);

            if p274 + 10 < v278 then
                v.Frame.Visible = false;
            else
                local v279 = (v.Lane - 0.5) / 8;

                if u14.Stack then
                    v279 = ((v.Lane - 1) % 4 + (v.Lane <= 4 and 0.3 or 0.7)) / 4;
                elseif Split then
                    if v.Lane <= 4 then
                        v279 = (v.Lane - 0.5) / 4 * 0.42;
                    else
                        v279 = 0.58 + (v.Lane - 4.5) / 4 * 0.42;
                    end;
                end;

                v.Frame.Position = UDim2.new(v279, 0, 1, -v278);
                v.Frame.Size = UDim2.new((Split and 0.105 or 0.125) * v276, v276 * -18, 0, (math.max(6, v277 - v278)));

                if p275 then
                    v.Stroke.Transparency = math.clamp(v278 / p274, 0, 0.9);
                else
                    v.Frame.BackgroundTransparency = math.clamp(v278 / p274, 0, 0.9);
                end;
            end;
        end;
    end;
end;

local function drawBeatStrip(p280, p281, p282, p283) -- Line: 1695
    -- upvalues: Settings (copy), u26 (copy), Color (copy)
    local v284 = Settings.Get().BeatGuide ~= false;

    if u26.Shown ~= v284 then
        u26.Shown = v284;
        u26.Strip.Visible = v284;
    end;

    if not v284 then
        return;
    end;

    local math_floor_ret = math.floor(p281 or 4);
    local math_max_ret = math.max(1, math_floor_ret);
    local v285 = 2 * math_max_ret;

    if p283 then
        local v286 = math.floor(p280) % math_max_ret;

        for i, v in u26.Cells do
            local v287 = i <= math_max_ret;
            v.Visible = v287;

            if v287 then
                v.Position = UDim2.new((i - 1) / math_max_ret, 1, 0, 2);
                v.Size = UDim2.new(1 / math_max_ret, -2, 1, -4);
                local v288;

                if i - 1 == v286 then
                    v288 = Color.BrassBright;
                elseif i == 1 then
                    v288 = Color.CharcoalSoft:Lerp(Color.Brass, 0.35);
                else
                    v288 = Color.CharcoalLift;
                end;

                v.BackgroundColor3 = v288;
            end;
        end;

        for _, v in u26.Ticks do
            v.Visible = false;
        end;

        u26.Now.Visible = false;
        local v289 = p280 - p280 % math_max_ret;
        local v290;

        if p282 then
            if v289 <= p282 then
                v290 = p282 < v289 + math_max_ret;
            else
                v290 = false;
            end;
        else
            v290 = p282;
        end;

        u26.Change.Visible = v290 == true;

        if v290 then
            u26.Change.Position = UDim2.fromScale((p282 - v289 + 0.5) / math_max_ret, 0.5);
        end;

        return;
    end;

    for _, v in u26.Cells do
        v.Visible = false;
    end;

    local math_ceil_ret = math.ceil(p280 - 0.125 * v285);
    local v291 = 0;

    for i = math_ceil_ret, math_ceil_ret + v285 do
        local v292 = (i - p280) / v285 + 0.125;
        local v293;

        if v292 >= 0 and (v292 <= 1 and v291 < 20) then
            v291 = v291 + 1;
            local v294 = u26.Ticks[v291];
            local v295 = i % math_max_ret == 0;
            v294.Position = UDim2.fromScale(v292, 0.5);
            local v296;

            if v295 then
                v296 = UDim2.fromOffset(3, 12);
            else
                v296 = UDim2.fromOffset(2, 6);
            end;

            v294.Size = v296;
            local v297;

            if v295 then
                v297 = Color.Brass;
            else
                v297 = Color.CreamDim;
            end;

            v294.BackgroundColor3 = v297;
            v294.BackgroundTransparency = i < p280 and 0.6 or 0.1;
            v294.Visible = true;
            v293 = i;
        else
            v293 = i;
        end;
    end;

    for i = v291 + 1, 20 do
        u26.Ticks[i].Visible = false;
        local _ = i;
    end;

    local v298 = p280 - math.floor(p280);
    local v299 = math.floor(p280) % math_max_ret == 0;
    local v300 = (1 - math.clamp(v298 / 0.35, 0, 1)) ^ 2;
    u26.Now.Visible = true;
    u26.NowScale.Scale = (v299 and 0.55 or 0.3) * v300 + 1;
    local Now = u26.Now;
    local v301;

    if v299 then
        v301 = Color.BrassBright:Lerp(Color.Cream, 1 - v300);
    else
        v301 = Color.Cream;
    end;

    Now.BackgroundColor3 = v301;
    u26.Now.BackgroundTransparency = (1 - v300) * 0.35;

    if p282 then
        p282 = (p282 - p280) / v285 + 0.125;
    end;

    local v302;

    if p282 == nil or p282 < 0 then
        v302 = false;
    else
        v302 = p282 <= 1;
    end;

    u26.Change.Visible = v302;

    if v302 then
        u26.Change.Position = UDim2.fromScale(p282, 0.5);
    end;
end;

local function startCrossfade(p303) -- Line: 1769
    -- upvalues: u15 (copy), u23 (ref), u7 (ref), u21 (ref), u14 (copy), u24 (ref)
    for _, v in u15 do
        v.Ghost.Text = v.Main.Text;
        v.Ghost.TextColor3 = v.Main.TextColor3;
    end;

    u23.Text = u7.Text;

    if not p303 and u23.Text ~= "" then
        u21.XfadeAt = os.clock();

        return;
    end;

    u21.XfadeAt = nil;

    for _, v in u15 do
        v.Ghost.TextTransparency = 1;
        v.Main.TextTransparency = 0;
        v.Main.Position = UDim2.fromScale(0.5, u14.MainY);
        v.Sub.TextTransparency = 0;
    end;

    u23.TextTransparency = 1;
    u7.TextTransparency = 0;
    u7.Position = UDim2.fromOffset(16, 26);
    u24.Scale = 1;
end;

local function drawCrossfade(p304) -- Line: 1792
    -- upvalues: u21 (ref), u15 (copy), u14 (copy), u23 (ref), u7 (ref), u24 (ref)
    local XfadeAt = u21.XfadeAt;

    if not XfadeAt then
        return;
    end;

    local math_clamp_ret = math.clamp((p304 - XfadeAt) / 0.18, 0, 1);
    local v305 = 1 - (1 - math_clamp_ret) ^ 3;

    for _, v in u15 do
        v.Ghost.TextTransparency = v305;
        v.Ghost.Position = UDim2.new(0.5, 0, u14.MainY, v305 * -6);
        v.Main.TextTransparency = 1 - v305;
        v.Main.Position = UDim2.new(0.5, 0, u14.MainY, (1 - v305) * 6);
        v.Sub.TextTransparency = 1 - v305;
    end;

    u23.TextTransparency = v305;
    u23.Position = UDim2.fromOffset(16, 26 - v305 * 6);
    u7.TextTransparency = 1 - v305;
    u7.Position = UDim2.fromOffset(16, (1 - v305) * 6 + 26);
    local math_clamp_ret2 = math.clamp((p304 - XfadeAt) / 0.25, 0, 1);
    u24.Scale = (1 - math_clamp_ret2) * 0.1 * (1 - math_clamp_ret2) + 1;

    if math_clamp_ret >= 1 and math_clamp_ret2 >= 1 then
        u21.XfadeAt = nil;

        for _, v in u15 do
            v.Ghost.Text = "";
        end;

        u23.Text = "";
        u24.Scale = 1;
    end;
end;

local function updateChordHint(p306) -- Line: 1823
    -- upvalues: u21 (ref), Input (copy), u22 (ref)
    local v307;

    if p306 == nil then
        v307 = false;
    else
        v307 = p306.Role == "Comp";
    end;

    local v308 = v307 and 1 or 2;

    if u21.PadChords and u21.ChordStep ~= v308 then
        u21.ChordStep = v308;
        Input.SetImprovChords(true, v308);
    end;

    local v309;

    if p306 == nil then
        v309 = false;
    else
        v309 = u21.PadChords;

        if v309 then
            if Input.DeviceKind() == "Gamepad" then
                v309 = Input.ChordsActive();
            else
                v309 = false;
            end;
        end;
    end;

    local v310;

    if v309 then
        v310 = Input.PadLabel("ButtonL2") .. Input.PadLabel("ButtonR2");
    else
        v310 = nil;
    end;

    if v310 ~= u21.HintKey then
        u21.HintKey = v310;
        u22.Visible = v309;

        if v309 then
            u22.Text = string.format("Hold %s: triad  ·  %s: 7th chord", Input.PadLabel("ButtonL2"), Input.PadLabel("ButtonR2"));
        end;
    end;
end;

local function armStep(p311, p312, u313) -- Line: 1845
    -- upvalues: u21 (ref), Input (copy), AudioEngine (copy), ArmedNotes (copy), compMap (copy), Instruments (copy), Config (copy)
    local os_clock_ret = os.clock();
    local Timeline = u21.Plan.Timeline;
    local v314 = Timeline and (Timeline:IndexAt(p311) or 0) or 0;
    local v315 = not u21.Octave and 0 or Input.OctaveShift();

    if u21.ArmT and (os_clock_ret - u21.ArmT < 0.1 and (v314 == u21.ArmIdx and (u21.Arm.Late == u21.ArmLate and v315 == u21.ArmOct))) then
        return;
    end;

    local Late = u21.Arm.Late;
    u21.ArmT = os_clock_ret;
    u21.ArmIdx = v314;
    u21.ArmLate = Late;
    u21.ArmOct = v315;
    local v316 = p312;

    if v316 or (not u313 or (u313.StartBeat - p311) * u21.Plan.SecPerBeat > 2.5) then
        u313 = v316;
    end;

    if not u313 then
        if u21.ArmedAny then
            u21.ArmedAny = false;
            AudioEngine.DisarmImprov();
        end;

        return;
    end;

    local Inst = u21.Inst;
    local v317 = {};

    if Inst.Kit then
        for i = 1, 8 do
            local v318 = Inst.Lanes8 and Inst.Lanes8[i];
            local v319;

            if v318 then
                table.insert(v317, {
                    H = v318.Hit
                });
                v319 = i;
            else
                v319 = i;
            end;
        end;
    else
        local math_max_ret = math.max(p311, u313.StartBeat);
        local v320 = ArmedNotes.Horizon(u21.Plan.SecPerBeat, AudioEngine.ArmLead());
        local v326 = ArmedNotes.Ahead(function(p321) -- Line: 1878
            -- upvalues: u313 (ref), compMap (ref), u21 (ref)
            local v322 = u313;

            if v322.Role == "Comp" then
                local v323 = compMap(v322, p321);
                local _ = v323 and (v323.Segment.EndBeat < v322.SlotEnd and compMap(v322, v323.Segment.EndBeat + 0.001));

                return v323;
            end;

            local Timeline2 = u21.Plan.Timeline;
            local v324 = Timeline2:LaneMaps(u21.Inst, v322.SlotStart, v322.SlotEnd);
            local v325 = v324[Timeline2:IndexAt((math.max(p321, v322.StartBeat)))];
            local _ = v324[Timeline2:IndexAt((math.max(p321, v322.StartBeat))) + 1];

            return v325;
        end, math_max_ret, u313.EndBeat, v320);

        for _, v in u21.Windows do
            if v ~= u313 and (math_max_ret < v.StartBeat and v.StartBeat - math_max_ret <= v320) then
                local StartBeat = v.StartBeat;
                local v327;

                if v.Role == "Comp" then
                    v327 = compMap(v, StartBeat);
                    local _ = v327 and (v327.Segment.EndBeat < v.SlotEnd and compMap(v, v327.Segment.EndBeat + 0.001));
                else
                    local Timeline2 = u21.Plan.Timeline;
                    local v328 = Timeline2:LaneMaps(u21.Inst, v.SlotStart, v.SlotEnd);
                    v327 = v328[Timeline2:IndexAt((math.max(StartBeat, v.StartBeat)))];
                    local _ = v328[Timeline2:IndexAt((math.max(StartBeat, v.StartBeat))) + 1];
                end;

                table.insert(v326, v327);
            end;
        end;

        local Wrap = u21.Wrap;

        if Wrap and Wrap.ToBeat - math_max_ret <= v320 then
            local v329 = u21.Windows[1];

            if v329 and v329.StartBeat <= Wrap.FromBeat + 1e-6 then
                local math_max_ret2 = math.max(Wrap.FromBeat, v329.StartBeat);
                local v330;

                if v329.Role == "Comp" then
                    v330 = compMap(v329, math_max_ret2);
                    local _ = v330 and (v330.Segment.EndBeat < v329.SlotEnd and compMap(v329, v330.Segment.EndBeat + 0.001));
                else
                    local Timeline2 = u21.Plan.Timeline;
                    local v331 = Timeline2:LaneMaps(u21.Inst, v329.SlotStart, v329.SlotEnd);
                    v330 = v331[Timeline2:IndexAt((math.max(math_max_ret2, v329.StartBeat)))];
                    local _ = v331[Timeline2:IndexAt((math.max(math_max_ret2, v329.StartBeat))) + 1];
                end;

                table.insert(v326, v330);
            end;
        end;

        v317 = ArmedNotes.Keys(v326, 8, function(p332) -- Line: 1896
            -- upvalues: Instruments (ref), Inst (copy)
            return Instruments.Fit(Inst, p332);
        end, 2, {
            Oct = { 1, -1 },
            N = Config.Audio.Armed.Shift or 1,
            Full = v315,

            Fit = function(p333, p334) -- Line: 1900, Name: Fit
                -- upvalues: Instruments (ref), Inst (copy)
                return Instruments.OctaveFit(Inst, p333, p334);
            end
        });
    end;

    u21.ArmedAny = true;
    AudioEngine.ArmImprov(u21.InstId, v317, "Mine");
end;

local function updateOctave(p335, p336) -- Line: 1913
    -- upvalues: u21 (ref), Input (copy), u13 (copy), u25 (copy), Color (copy), u15 (copy), Instruments (copy)
    local v337 = not u21.Octave and 0 or Input.OctaveShift();
    local v338 = not u21.Octave and "" or Input.KeyLabel("Octave", 1);
    local v339 = not u21.Octave and "" or Input.KeyLabel("Octave", 2);
    local v340;

    if p335 == nil or (u21.Octave ~= true or Input.DeviceKind() == "Touch") then
        v340 = false;
    else
        v340 = v338 ~= "" and true or v339 ~= "";
    end;

    local v341;

    if u13.Partner == nil then
        v341 = false;
    else
        v341 = u13.Partner.Visible;
    end;

    local table_concat_ret = table.concat({
        tostring(v340),
        tostring(v337),
        v338,
        v339,
        tostring(v341),
        tostring(u21.SegKey),
        (tostring(p336 ~= nil))
    }, "|");

    if table_concat_ret == u25.Key then
        return;
    end;

    u25.Key = table_concat_ret;
    u25.Chip.Visible = v340;
    u25.Chip.Position = UDim2.new(1, -14, 0, v341 and 116 or 92);

    for i, v in u25.Pills do
        local v342;

        if i == 1 then
            v342 = v338;
        else
            v342 = v339;
        end;

        local v343 = v337 == i;
        v.Visible = v342 ~= "";
        v.Text = string.format("%s: octave %s", v342, i == 1 and "up" or "down");
        local v344;

        if v343 then
            v344 = Color.BrassBright;
        else
            v344 = Color.CharcoalLift;
        end;

        v.BackgroundColor3 = v344;
        local v345;

        if v343 then
            v345 = Color.Black;
        else
            v345 = Color.CreamDim;
        end;

        v.TextColor3 = v345;
    end;

    for i, v in u25.Buttons do
        local v346 = v337 == i;
        local v347;

        if v346 then
            v347 = Color.Brass;
        else
            v347 = Color.CharcoalSoft;
        end;

        v.BackgroundColor3 = v347;
        local v348;

        if v346 then
            v348 = Color.Black;
        else
            v348 = Color.Cream;
        end;

        v.TextColor3 = v348;
    end;

    for i, v in u15 do
        local v349;

        if v337 == 0 or (p335 == nil or (p336 == nil or not p336.Pitches[i])) then
            v349 = false;
        else
            local v350 = Instruments.Fit(u21.Inst, p336.Pitches[i]);
            v349 = Instruments.OctaveFit(u21.Inst, v350, v337) ~= v350;
        end;

        v.Oct.Visible = v349;
        v.Oct.Text = v337 == 1 and "up" or "down";
    end;
end;

function u4.Update() -- Line: 1950
    -- upvalues: u21 (ref), Clock (copy), currentWindow (copy), armStep (copy), u5 (ref), Settings (copy), GuiService (copy), updateDuet (copy), updateChordHint (copy), u15 (copy), u12 (ref), u10 (ref), turnText (copy), u11 (ref), u7 (ref), u8 (ref), u9 (ref), Color (copy), compMap (copy), startCrossfade (copy), roleLook (copy), Chords (copy), Timing (copy), u228 (copy), Pitch (copy), u6 (ref), ThrowFx (copy), listenText (copy), updateOctave (copy), drawBeatStrip (copy), drawCrossfade (copy), u17 (copy), drawRibbon (copy), u19 (copy)
    if not u21 then
        return;
    end;

    local v351 = Clock.ServerNow();
    local v352 = (v351 + Clock.Lead - Clock.AudioOffset - u21.Session.StartTime) / u21.Plan.SecPerBeat;
    local v353, v354 = currentWindow(v352);
    armStep(v352, v353, v354);

    if not u5.Enabled then
        return;
    end;

    local SecPerBeat = u21.Plan.SecPerBeat;
    local Meter = u21.Plan.Meter;
    local v355 = Settings.Get().ImprovLabels or "Degrees";
    local v356 = Settings.Get().HarmonyGuide ~= false;
    local Inst = u21.Inst;
    local v357;

    if Settings.Get().ReducedMotion == true then
        v357 = true;
    else
        local v358;
        v357, v358 = pcall(function() -- Line: 160
            -- upvalues: GuiService (ref)
            return GuiService.ReducedMotionEnabled;
        end);

        if v357 then
            v357 = v358 == true;
        end;
    end;

    local v359 = nil;
    updateDuet(v353, v354, v351);
    updateChordHint(v353);

    if u21.Dim ~= (v353 == nil) then
        u21.Dim = v353 == nil;

        for _, v in u15 do
            v.Shade.Visible = u21.Dim;
        end;
    end;

    local v360 = nil;

    if v353 then
        u12.Text = "";
        u10.Text = turnText(v353, v352, Meter);
        u11.Size = UDim2.fromScale(math.clamp((v352 - v353.StartBeat) / (v353.EndBeat - v353.StartBeat), 0, 1), 1);

        if Inst.Kit then
            u7.Text = "Drum solo";
            u8.Text = "";
            u9.Text = Inst.Name;

            if u21.RoleKey ~= "Kit" then
                u21.RoleKey = "Kit";

                for i = 1, 8 do
                    local v361 = u15[i];
                    local v362;

                    if v361 then
                        v361.Role = nil;
                        v361.Dot.Visible = false;
                        v361.Rest = Color.CharcoalSoft;

                        if u21 and u21.Held[i] then
                            v362 = i;
                        else
                            if v361.Tween then
                                v361.Tween:Cancel();
                                v361.Tween = nil;
                            end;

                            v361.Pad.BackgroundColor3 = v361.Rest;
                            v362 = i;
                        end;
                    else
                        v362 = i;
                    end;
                end;
            end;

            for i = 1, 8 do
                local v363 = Inst.Lanes8[i];
                local string_gsub_ret = string.gsub(v363 and v363.Hit or "", "(%l)(%u)", "%1 %2");
                u15[i].Main.Text = string_gsub_ret;
                u15[i].Sub.Text = "";
                u15[i].Next.Text = "";
                local _ = i;
            end;
        else
            local v364, v365;

            if v353.Role == "Comp" then
                v364 = compMap(v353, v352);

                if v364 and v364.Segment.EndBeat < v353.SlotEnd then
                    v365 = compMap(v353, v364.Segment.EndBeat + 0.001) or nil;
                else
                    v365 = nil;
                end;
            else
                local Timeline = u21.Plan.Timeline;
                local v366 = Timeline:LaneMaps(u21.Inst, v353.SlotStart, v353.SlotEnd);
                v364 = v366[Timeline:IndexAt((math.max(v352, v353.StartBeat)))];
                v365 = v366[Timeline:IndexAt((math.max(v352, v353.StartBeat))) + 1];
            end;

            if v364 then
                local Segment = v364.Segment;
                local v367 = (v353.Role == "Comp" and "C" or "S") .. Segment.Index .. ":" .. tostring(v353.SlotStart);

                if v367 ~= u21.SegKey then
                    local v368 = u21.SegKey == nil;
                    u21.SegKey = v367;
                    startCrossfade(v357 or v368);
                end;

                local v369 = v367 .. (v356 and "+" or "-");

                if v369 == u21.RoleKey then
                    v360 = v364;
                else
                    u21.RoleKey = v369;
                    v360 = v364;

                    for i = 1, 8 do
                        local v370;

                        if v356 then
                            local Chord = Segment.Chord;
                            local v371 = v364.Pitches[i];

                            if Chord and v371 then
                                v370 = Chords.Role(Chord, v371 % 12);
                            else
                                v370 = nil;
                            end;
                        else
                            v370 = nil;
                        end;

                        roleLook(i, v370);
                        local _ = i;
                    end;
                end;

                u7.Text = Segment.Chord.Symbol;
                local Plan = u21.Plan;
                local EndBeat = Segment.EndBeat;

                if Timing.MusicalBeat then
                    EndBeat = Timing.MusicalBeat(Plan, EndBeat);
                end;

                local Plan2 = u21.Plan;

                if Timing.MusicalBeat then
                    v352 = Timing.MusicalBeat(Plan2, v352);
                end;

                local v372 = EndBeat - v352;
                local v373;

                if v356 then
                    if v365 then
                        v373 = v365.Segment.StartBeat < v353.EndBeat;
                    else
                        v373 = v365;
                    end;
                else
                    v373 = v356;
                end;

                if v373 then
                    v359 = v365.Segment.StartBeat;
                else
                    v359 = nil;
                end;

                local v374;

                if v373 then
                    local string_format = string.format;
                    local Symbol = v365.Segment.Chord.Symbol;
                    local math_ceil_ret = math.ceil(v372);
                    v374 = string_format("next  %s  in %d", Symbol, (math.max(1, math_ceil_ret)));
                else
                    v374 = "";
                end;

                u8.Text = v374;
                local v375 = Segment.LaneScale or Segment.Scale;
                u9.Text = not v356 and "" or (v353.Role == "Comp" and "Chord tones" or (u228[v375] or v375)) .. (v355 == "Written" and "  (written)" or "");

                for i = 1, 8 do
                    local v376 = u15[i];
                    local v377 = v364.Pitches[i];
                    local v378 = v364.Degrees[i] or tostring(i);
                    local v379 = v364.Names[i];

                    if v355 == "Concert" then
                        v376.Main.Text = v379;
                        v376.Sub.Text = v378;
                    elseif v355 == "Written" then
                        v376.Main.Text = Pitch.Name((v377 + u21.Inst.Written) % 12, u21.Plan.Flats);
                        v376.Sub.Text = v378;
                    else
                        v376.Main.Text = v378;
                        v376.Sub.Text = v379;
                    end;

                    local v380;

                    if v373 and v372 <= 1 then
                        local v381 = v365.Pitches[i];
                        local Next = v376.Next;
                        local v382;

                        if v381 == v377 then
                            v382 = "";
                        else
                            local v383;

                            if v355 == "Degrees" then
                                v383 = v365.Degrees[i];
                            elseif v355 == "Written" then
                                v383 = Pitch.Name((v381 + u21.Inst.Written) % 12, u21.Plan.Flats);
                            else
                                v383 = v365.Names[i];
                            end;

                            v382 = "> " .. v383;
                        end;

                        Next.Text = v382;
                        v380 = i;
                    else
                        v376.Next.Text = "";
                        v380 = i;
                    end;
                end;
            else
                v360 = v364;
            end;
        end;

        u6.BackgroundTransparency = ThrowFx.Behind() and 0.5 or 0.2;
    else
        u12.Text = listenText(v354, v352, Meter);
        u10.Text = "";
        u11.Size = UDim2.fromScale(0, 1);
        u6.BackgroundTransparency = 0.35;
    end;

    updateOctave(v353, v360);
    local Plan = u21.Plan;
    local v384 = Clock.HeardTime(u21.Session) / SecPerBeat;

    if Timing.MusicalBeat then
        v384 = Timing.MusicalBeat(Plan, v384);
    end;

    if v359 then
        local Plan2 = u21.Plan;

        if Timing.MusicalBeat then
            v359 = Timing.MusicalBeat(Plan2, v359);
        end;
    end;

    drawBeatStrip(v384, Meter, v359, v357);

    if v357 and u21.XfadeAt then
        startCrossfade(true);
    end;

    drawCrossfade(os.clock());
    local math_max_ret = math.max(1, u17[1].Frame.Parent.AbsoluteSize.Y);
    local v385 = math_max_ret / 3.2;
    drawRibbon(u17, v351, v385, math_max_ret, false);
    drawRibbon(u19, v351, v385, math_max_ret, true);
end;

return u4;