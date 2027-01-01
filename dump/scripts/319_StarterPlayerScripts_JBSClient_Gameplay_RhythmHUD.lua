-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local GuiService = game:GetService("GuiService");
local UserInputService = game:GetService("UserInputService");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local Timing = require(Shared.Timing);
local UITheme = require(Shared.UITheme);
local Charts = require(Shared.Charts);
local Chairs = require(Shared.Chairs);
local Instruments = require(Shared.Instruments);
local NearMiss = require(Shared.NearMiss);
local Signal = require(Shared.Signal);
local FtueSteps = require(Shared.FtueSteps);
local Swipe = require(Shared.Swipe);
local Clock = require(script.Parent.Parent.Core.Clock);
local Settings = require(script.Parent.Parent.Core.Settings);
local State = require(script.Parent.Parent.Core.State);
local Actions = require(script.Parent.Parent.Core.Actions);
local Input = require(script.Parent.Input);
local AudioEngine = require(script.Parent.Parent.Audio.AudioEngine);
local TopStrip = require(script.Parent.TopStrip);
local NoteFit = require(script.Parent.NoteFit);
local u1 = {
    Active = false,
    LayoutChanged = Signal.new(),
    Readout = {
        Shown = 0,
        Last = nil,
        Counts = {}
    }
};

local function musicalBeat(p2, p3) -- Line: 112
    -- upvalues: Timing (copy)
    if Timing.MusicalBeat then
        return Timing.MusicalBeat(p2, p3);
    end;

    return p3;
end;

local function clockBeat(p4, p5) -- Line: 115
    -- upvalues: Timing (copy)
    if Timing.ClockBeat then
        return Timing.ClockBeat(p4, p5);
    end;

    return p5;
end;

local function secPerBeatAt(p6, p7) -- Line: 118
    -- upvalues: Timing (copy)
    if Timing.SecPerBeatAt then
        return Timing.SecPerBeatAt(p6, p7);
    end;

    return p6.SecPerBeat;
end;

local Color = UITheme.Color;
local u8 = 0.86;
local u9 = u8;
local v10 = {};
local u11 = {
    Fall = "then TAP %s",
    Doit = "then TAP %s",
    Bend = "TAP %s, keep holding",
    Gliss = "TAP %s, keep holding"
};
local u12 = {
    Fall = "The note drops off the end.",
    Doit = "The note scoops up off the end.",
    Bend = "It bends the note. Hold it to the end.",
    Gliss = "It slides into the next note. Hold it to the end."
};
local u13 = { { { 0.94, -0.34 }, { 0.42, -0.91 }, { -0.42, -0.91 }, { -0.94, -0.34 } }, { { 0.77, -0.64 }, { 0.17, -0.98 }, { -0.17, -0.98 }, { -0.77, -0.64 } } };
local u14 = 1;
local u15 = {
    Fall = "FALL!",
    Doit = "DOIT!",
    Bend = "BEND!",
    Gliss = "GLISS!"
};
local u16 = {
    Fall = true,
    Doit = true
};
local u17 = {
    Fall = "Missed FALL",
    Doit = "Missed DOIT",
    Bend = "Missed BEND",
    Gliss = "Missed GLISS"
};
local u18 = {
    Fall = "FALL",
    Doit = "DOIT",
    Bend = "BEND",
    Gliss = "GLISS"
};
local u19 = false;
local u20 = {
    [25] = true,
    [50] = true,
    [100] = true,
    [250] = true,
    [500] = true
};

for i = 0, 19 do
    table.insert(v10, NumberSequenceKeypoint.new(i / 19, i % 2 == 0 and 0.05 or 0.7));
    local _ = i;
end;

local NumberSequence_new_ret = NumberSequence.new(v10);
local u21 = {
    Receptors = {},
    Pads = {},
    Split = {},
    Lanes = {},
    Beats = {},
    Rings = {},
    Sparks = {},
    Markers = {},
    Expr = {},
    InRow = {},
    NB = require(script.Parent.NoticeBand)
};
local u22 = {};
local u23 = nil;
local u24 = {
    LaneWidth = 1,
    BeatGuide = true,
    Compact = false,
    Labels = true,
    Flash = true,
    Particles = true,
    Motion = true,
    HitSounds = true,
    Mode = "Off",
    TouchLayout = "Auto",
    Spacing = 1,
    PadSize = 1,
    Raise = 0,
    Inset = 0,
    Opacity = 0.5,
    Reverse = false,
    NoteScale = 1,
    Style = "Original",
    Skin = nil,
    Gloss = nil,
    Notes = UITheme.Lanes,
    Hit = UITheme.Color.BrassBright
};
local u25 = false;
local table_clone_ret = table.clone(UITheme.Lanes);
local Judgement = UITheme.Judgement;
local u26 = {
    JudgeAt = -1,
    ComboAt = -1,
    MileAt = -1,
    EdgeAt = -1,
    MissAt = -1,
    SoloAt = -1,
    WarnAt = -1,
    LastTick = 0,
    EdgeDirty = true,
    JudgePop = -1,
    JudgeStyle = nil,
    JudgeSide = 1,
    JudgeTurn = 0,
    JudgeRest = 0,
    ShineAt = -1,
    StarAt = -1,
    ComboBig = false,
    ComboSide = 1,
    ComboTurn = 0,
    RecAt = { -1, -1, -1, -1 },
    RecColor = {},
    LaneAt = { -1, -1, -1, -1 },
    RingAt = { -1, -1, -1, -1 },
    SparkAt = { -1, -1, -1, -1 },
    SparkSet = { 1, 1, 1, 1 },
    StarDir = { 0, 0, 0, 0 }
};

local function corner(p27, p28) -- Line: 229
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = p28 or UDim.new(0, 8);
    UICorner.Parent = p27;

    return UICorner;
end;

local function stroke(p29, p30, p31, p32) -- Line: 236
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = p30;
    UIStroke.Thickness = p31 or 1;
    UIStroke.Transparency = p32 or 0;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Parent = p29;

    return UIStroke;
end;

local function label(p33, p34, p35, p36, p37) -- Line: 246
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Text = p34;
    TextLabel.FontFace = p35;
    TextLabel.TextSize = math.min(p36, 100);
    TextLabel.TextColor3 = p37;
    TextLabel.Parent = p33;

    return TextLabel;
end;

local function frame(p38, p39, p40) -- Line: 257
    local Frame = Instance.new("Frame");
    Frame.Name = p39;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p40 or 1;
    Frame.Parent = p38;

    return Frame;
end;

local LaneLook = require(script.Parent.LaneLook);
local BodyColor = LaneLook.BodyColor;
local BodyFade = LaneLook.BodyFade;
local LineColor = LaneLook.LineColor;
local LineFade = LaneLook.LineFade;
local Outline = LaneLook.Outline;

local function readSettings() -- Line: 273
    -- upvalues: Settings (copy), u24 (copy), GuiService (copy), UITheme (copy), table_clone_ret (ref), Shared (copy), State (copy), LaneLook (copy), Color (copy), Judgement (ref)
    local v41 = Settings.Get() or {};
    local v42 = tonumber(v41.LaneWidth) or 1;
    u24.LaneWidth = math.clamp(v42, 0.75, 1.5);
    u24.BeatGuide = v41.BeatGuide ~= false;
    u24.Compact = v41.CompactHUD == true;
    u24.Labels = v41.LaneLabels ~= false;
    u24.Flash = v41.ReducedFlashing ~= true;
    local v43;

    if v41.ReducedParticles == true then
        v43 = false;
    else
        v43 = not require(script.Parent.Parent.Core.Detail).Low();
    end;

    u24.Particles = v43;
    local u44 = false;
    pcall(function() -- Line: 284
        -- upvalues: u44 (ref), GuiService (ref)
        u44 = GuiService.ReducedMotionEnabled == true;
    end);
    local v45;

    if v41.ReducedMotion == true then
        v45 = false;
    else
        v45 = not u44;
    end;

    u24.Motion = v45;
    u24.HitSounds = v41.HitSounds ~= false;
    u24.Mode = type(v41.ColorBlind) ~= "string" and "Off" or v41.ColorBlind;
    u24.TouchLayout = v41.RhythmTouchLayout ~= "Row" and v41.RhythmTouchLayout ~= "Split" and "Auto" or v41.RhythmTouchLayout;
    local v46 = tonumber(v41.TouchSpacing) or 1;
    u24.Spacing = math.clamp(v46, 0.8, 1.4);
    local v47 = tonumber(v41.TouchPadSize) or 1;
    u24.PadSize = math.clamp(v47, 0.8, 1.5);
    local v48 = tonumber(v41.TouchSplitRaise) or 0;
    u24.Raise = math.clamp(v48, 0, 0.4);
    local v49 = tonumber(v41.TouchSplitInset) or 0;
    u24.Inset = math.clamp(v49, 0, 0.2);
    local v50 = Settings.Ranges and Settings.Ranges.LaneOpacity2 or { 0.1, 1, 0.5 };
    local v51 = tonumber(v41.LaneOpacity2);
    local v52;

    if v51 and v51 == v51 then
        v52 = math.clamp(v51, v50[1], v50[2]);
    else
        v52 = v50[3];
    end;

    u24.Opacity = v52;
    u24.Reverse = v41.ReverseNotes == true;
    local v53 = Settings.Ranges and Settings.Ranges.NoteSize or { 0.1, 2.5, 1 };
    local v54 = tonumber(v41.NoteSize);
    local v55;

    if v54 and v54 == v54 then
        local v56 = math.floor(v54 * 100 + 0.5) / 100;
        v55 = math.clamp(v56, v53[1], v53[2]);
    else
        v55 = 1;
    end;

    u24.NoteScale = v55;
    local v57 = nil;
    local v58;

    if UITheme.LaneColors then
        local v59;
        v59, v58 = pcall(UITheme.LaneColors, u24.Mode, 4);

        if v59 and type(v58) == "table" then
            if #v58 < 4 then
                v58 = v57;
            end;
        else
            v58 = v57;
        end;
    else
        v58 = v57;
    end;

    table_clone_ret = v58 or table.clone(UITheme.Lanes);
    local LaneLooks = require(Shared.LaneLooks);
    u24.Style = LaneLooks.StyleOf(v41.ButtonStyle);
    local v60 = State.Profile and State.Profile.Equipped;

    if v60 then
        v60 = v60.Lane;
    end;

    u24.SkinId = v60;
    u24.Skin = LaneLooks.Skin(u24.SkinId);

    if u24.Skin then
        table_clone_ret = table.clone(u24.Skin.Lanes);
    end;

    u24.Gloss = LaneLook.GlossOf(u24.Skin);
    local v61;

    if u24.Skin and u24.Skin.Notes ~= u24.Skin.Lanes then
        v61 = u24.Skin.Notes;
    else
        v61 = table_clone_ret;
    end;

    u24.Notes = v61;
    local v62;

    if u24.Skin then
        v62 = u24.Skin.Hit;
    else
        v62 = Color.BrassBright;
    end;

    u24.Hit = v62;
    local v63 = nil;
    local v64;

    if UITheme.JudgeColors then
        local v65;
        v65, v64 = pcall(UITheme.JudgeColors, u24.Mode);

        if v65 then
            if type(v64) ~= "table" then
                v64 = v63;
            end;
        else
            v64 = v63;
        end;
    else
        v64 = v63;
    end;

    Judgement = v64 or UITheme.Judgement;
end;

local function judgeColor(p66) -- Line: 336
    -- upvalues: Judgement (ref), UITheme (copy), Color (copy)
    return Judgement[p66] or (UITheme.Judgement[p66] or Color.Cream);
end;

local function faded(p67) -- Line: 345
    -- upvalues: u24 (copy)
    return math.clamp(1 - (1 - p67) * u24.Opacity / 0.8200000000000001, 0, 1);
end;

local function panelFade(p68) -- Line: 351
    return NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.3 * p68), NumberSequenceKeypoint.new(0.5, 0.05 * p68), NumberSequenceKeypoint.new(1, 0) });
end;

local function laneBase(p69) -- Line: 356
    -- upvalues: u24 (copy), u23 (ref)
    local v70 = not u24.Skin and 0.93 or u24.Skin.Strip[p69];

    if u23 and u23.SoloOn then
        v70 = math.min(v70, 0.86);
    end;

    return math.clamp(1 - (1 - v70) * u24.Opacity / 0.8200000000000001, 0, 1);
end;

local function stripColor(p71) -- Line: 360
    -- upvalues: u23 (ref), table_clone_ret (ref), Color (copy)
    if u23 and u23.SoloOn then
        return table_clone_ret[p71]:Lerp(Color.BrassBright, 0.35);
    end;

    return table_clone_ret[p71];
end;

local u72 = {};
local u73 = {};
local u74 = (-1 / 0);

local function padKey(p75) -- Line: 376
    if p75.UserInputType == Enum.UserInputType.Touch then
        return p75;
    end;

    return p75.UserInputType == Enum.UserInputType.MouseButton1 and "Mouse" or nil;
end;

local function padDown(p76, p77, p78) -- Line: 386
    -- upvalues: u23 (ref), u72 (ref), Input (copy), u73 (ref), Swipe (copy), u74 (ref)
    local v79;

    if p76.UserInputType == Enum.UserInputType.Touch then
        v79 = p76;
    else
        v79 = p76.UserInputType == Enum.UserInputType.MouseButton1 and "Mouse" or nil;
    end;

    if not (v79 and u23) then
        return;
    end;

    if v79 ~= "Mouse" and u72[v79] ~= nil then
        return;
    end;

    if Input.LanesLive and not Input.LanesLive() then
        return;
    end;

    u72[v79] = p77;

    if v79 ~= "Mouse" then
        if p78 then
            p78 = p78.AbsoluteSize.X;
        end;

        u73[v79] = Swipe.New(p78, p76.Position.X, p76.Position.Y, os.clock());
    end;

    u74 = os.clock();
    Input.Press("Rhythm", p77);
end;

local function padMove(p80) -- Line: 408
    -- upvalues: u73 (ref), u72 (ref), u23 (ref), Input (copy), Swipe (copy), u1 (copy)
    local v81 = u73[p80];
    local v82;

    if v81 then
        v82 = u72[p80];
    else
        v82 = v81;
    end;

    if not (v82 and (u23 and not (Input.HandsOff or Input.LanesLive and not Input.LanesLive()))) then
        return;
    end;

    local v83 = u23.Holding[v82];
    local v84;

    if v83 then
        v84 = u23.Chart.Notes[v83];
    else
        v84 = v83;
    end;

    if not (v84 and (v84.Flick and not u23.Flicked[v83])) then
        return;
    end;

    local Position = p80.Position;
    local v85, v86 = Swipe.Feed(v81, Position.X, Position.Y, os.clock());

    if v85 and Swipe.Plays(v86, v84.Flick < v82 and -1 or 1) then
        u1.Swipe(v82, Input.PressTime());
    end;
end;

local function padUp(p87) -- Line: 426
    -- upvalues: u72 (ref), u73 (ref), padMove (copy), Input (copy)
    local v88;

    if p87.UserInputType == Enum.UserInputType.Touch then
        v88 = p87;
    else
        v88 = p87.UserInputType == Enum.UserInputType.MouseButton1 and "Mouse" or nil;
    end;

    local v89;

    if v88 then
        v89 = u72[v88];
    else
        v89 = v88;
    end;

    if not v89 then
        return;
    end;

    if v88 ~= "Mouse" and p87.UserInputState == Enum.UserInputState.Change then
        return;
    end;

    if u73[v88] then
        if p87.UserInputState == Enum.UserInputState.End then
            padMove(p87);
        end;

        u73[v88] = nil;
    end;

    u72[v88] = nil;

    for _, v in u72 do
        if v == v89 then
            return;
        end;
    end;

    Input.Release("Rhythm", v89);
end;

local function bindPad(u90, u91) -- Line: 454
    -- upvalues: padDown (copy), padUp (copy)
    u90.InputBegan:Connect(function(p92) -- Line: 455
        -- upvalues: padDown (ref), u91 (copy), u90 (copy)
        padDown(p92, u91, u90);
    end);
    u90.InputEnded:Connect(padUp);
end;

UserInputService.InputEnded:Connect(padUp);
UserInputService.InputChanged:Connect(function(p93) -- Line: 463
    -- upvalues: u73 (ref), padMove (copy)
    if p93.UserInputType == Enum.UserInputType.Touch and u73[p93] then
        padMove(p93);
    end;
end);

local function addSlot(p94) -- Line: 470
    -- upvalues: u14 (ref), u21 (copy), LaneLook (copy), u24 (copy), Outline (copy), Color (copy), NumberSequence_new_ret (copy), u22 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Trail";
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 5;
    Frame.Parent = p94;
    Frame.AnchorPoint = Vector2.new(0.5, u14 < 0 and 0 or 1);
    Frame.BackgroundTransparency = 0.35;
    Frame.Visible = false;
    Frame:SetAttribute("ClipIntended", true);
    local UDim_new_ret = UDim.new(0, 6);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim_new_ret or UDim.new(0, 8);
    UICorner.Parent = Frame;
    local v95 = u21.NoteSize or 46;
    local v96 = {};

    for i = 1, 4 do
        local v97 = LaneLook.Shape(p94, i, v95, u24.Notes[i], u24.Style, u24.Gloss);
        local Holder = v97.Holder;
        Holder.Name = "Note";
        Holder:SetAttribute("ClipIntended", true);
        Holder.Visible = false;
        Holder.ZIndex = 6;
        Outline(v97, Color.Cream, 2, 1);
        v96[i] = v97;
        local _ = i;
    end;

    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Transparency = NumberSequence_new_ret;
    UIGradient.Enabled = false;
    UIGradient.Parent = Frame;
    table.insert(u22, {
        Note = nil,
        Striped = false,
        Trail = Frame,
        Shapes = v96,
        TrailW = u21.TrailW or 16,
        Stripes = UIGradient
    });
end;

local function peakOnScreen(p98) -- Line: 503
    local v99 = 1;
    local v100 = 0;

    for i, v in p98 do
        while p98[v99].T + p98[v99].Hold < v.T - 3.6 do
            v99 = v99 + 1;
        end;

        v100 = math.max(v100, i - v99 + 1);
    end;

    return v100 + 8;
end;

local ColorSequence_new_ret = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(214, 214, 214)),
    ColorSequenceKeypoint.new(0.42, Color3.fromRGB(214, 214, 214)),
    ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
    ColorSequenceKeypoint.new(0.58, Color3.fromRGB(214, 214, 214)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(214, 214, 214))
});

local function buildCard(p101) -- Line: 532
    -- upvalues: Color (copy), UITheme (copy), ColorSequence_new_ret (copy), LaneLook (copy), u24 (copy), Outline (copy), table_clone_ret (ref), u21 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "ExprCard";
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromOffset(272, 246);
    Frame.ZIndex = 40;
    Frame.Visible = false;
    Frame.Parent = p101;
    local UIScale = Instance.new("UIScale");
    UIScale.Parent = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Shadow";
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 1;
    Frame2.Parent = Frame;
    Frame2.BackgroundColor3 = Color.Black;
    Frame2.BackgroundTransparency = 0.5;
    Frame2.Position = UDim2.fromOffset(5, 7);
    Frame2.Size = UDim2.fromScale(1, 1);
    local UDim_new_ret = UDim.new(0, 18);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim_new_ret or UDim.new(0, 8);
    UICorner.Parent = Frame2;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Panel";
    Frame3.BorderSizePixel = 0;
    Frame3.ZIndex = 2;
    Frame3.Parent = Frame;
    Frame3.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame3.BackgroundTransparency = 0.04;
    Frame3.Size = UDim2.fromScale(1, 1);
    local UDim_new_ret2 = UDim.new(0, 18);
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim_new_ret2 or UDim.new(0, 8);
    UICorner2.Parent = Frame3;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Color = ColorSequence.new(Color.CharcoalLift, Color.Charcoal);
    UIGradient.Rotation = 90;
    UIGradient.Parent = Frame3;
    local BrassBright = Color.BrassBright;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = BrassBright;
    UIStroke.Thickness = 3;
    UIStroke.Transparency = 0;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Parent = Frame3;
    local Display = UITheme.Font.Display;
    local BrassBright2 = Color.BrassBright;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Text = "NEW NOTE!";
    TextLabel.FontFace = Display;
    TextLabel.TextSize = 15;
    TextLabel.TextColor3 = BrassBright2;
    TextLabel.Parent = Frame3;
    TextLabel.Name = "Badge";
    TextLabel.BackgroundColor3 = Color.Burgundy;
    TextLabel.BackgroundTransparency = 0;
    TextLabel.Position = UDim2.fromOffset(16, 14);
    TextLabel.Size = UDim2.fromOffset(112, 26);
    TextLabel.ZIndex = 2;
    local UDim_new_ret3 = UDim.new(1, 0);
    local UICorner3 = Instance.new("UICorner");
    UICorner3.CornerRadius = UDim_new_ret3 or UDim.new(0, 8);
    UICorner3.Parent = TextLabel;
    local Brass = Color.Brass;
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.Color = Brass;
    UIStroke2.Thickness = 1.5;
    UIStroke2.Transparency = 0.2;
    UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke2.Parent = TextLabel;
    local Display2 = UITheme.Font.Display;
    local BrassBright3 = Color.BrassBright;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.Text = "FALL";
    TextLabel2.FontFace = Display2;
    TextLabel2.TextSize = 50;
    TextLabel2.TextColor3 = BrassBright3;
    TextLabel2.Parent = Frame3;
    TextLabel2.Name = "Title";
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.Position = UDim2.fromOffset(16, 42);
    TextLabel2.Size = UDim2.fromOffset(240, 52);
    TextLabel2.ZIndex = 2;
    local Black = Color.Black;
    local UIStroke3 = Instance.new("UIStroke");
    UIStroke3.Color = Black;
    UIStroke3.Thickness = 2;
    UIStroke3.Transparency = 0.2;
    UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke3.Parent = TextLabel2;
    UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;
    local UIGradient2 = Instance.new("UIGradient");
    UIGradient2.Color = ColorSequence_new_ret;
    UIGradient2.Offset = Vector2.new(-1.5, 0);
    UIGradient2.Parent = TextLabel2;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Hold";
    Frame4.BorderSizePixel = 0;
    Frame4.ZIndex = 2;
    Frame4.Parent = Frame3;
    Frame4.BackgroundTransparency = 1;
    Frame4.Position = UDim2.fromOffset(16, 100);
    Frame4.Size = UDim2.fromOffset(240, 46);
    local v102 = {};

    for i = 1, 4 do
        local v103 = LaneLook.Shape(Frame4, i, 44, Color.CharcoalLift, u24.Style);
        LaneLook.Fit(v103, 44, 56);
        v103.Holder.Position = UDim2.fromOffset(23, 23);
        v103.Holder.Visible = false;
        Outline(v103, table_clone_ret[i], 3, 0);
        v102[i] = v103;
        local _ = i;
    end;

    local MonoBold = UITheme.Font.MonoBold;
    local Cream = Color.Cream;
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.Text = "";
    TextLabel3.FontFace = MonoBold;
    TextLabel3.TextSize = 18;
    TextLabel3.TextColor3 = Cream;
    TextLabel3.Parent = Frame4;
    TextLabel3.AnchorPoint = Vector2.new(0.5, 0.5);
    TextLabel3.Position = UDim2.fromOffset(23, 23);
    TextLabel3.Size = UDim2.fromOffset(44, 22);
    TextLabel3.ZIndex = 5;
    local Black2 = Color.Black;
    local UIStroke4 = Instance.new("UIStroke");
    UIStroke4.Color = Black2;
    UIStroke4.Thickness = 1.5;
    UIStroke4.Transparency = 0.35;
    UIStroke4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke4.Parent = TextLabel3;
    UIStroke4.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;
    local BodyBold = UITheme.Font.BodyBold;
    local Cream2 = Color.Cream;
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.Text = "";
    TextLabel4.FontFace = BodyBold;
    TextLabel4.TextSize = 19;
    TextLabel4.TextColor3 = Cream2;
    TextLabel4.Parent = Frame4;
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel4.TextWrapped = true;
    TextLabel4.Position = UDim2.fromOffset(58, 0);
    TextLabel4.Size = UDim2.new(1, -58, 1, 0);
    TextLabel4.ZIndex = 2;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Tap";
    Frame5.BorderSizePixel = 0;
    Frame5.ZIndex = 2;
    Frame5.Parent = Frame3;
    Frame5.BackgroundTransparency = 1;
    Frame5.Position = UDim2.fromOffset(16, 152);
    Frame5.Size = UDim2.fromOffset(240, 46);
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "Ring";
    Frame6.BorderSizePixel = 0;
    Frame6.ZIndex = 1;
    Frame6.Parent = Frame5;
    Frame6.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame6.Position = UDim2.fromOffset(23, 23);
    Frame6.Size = UDim2.fromOffset(40, 40);
    Frame6.BackgroundColor3 = Color.Charcoal;
    Frame6.BackgroundTransparency = 0.1;
    local UDim_new_ret4 = UDim.new(1, 0);
    local UICorner4 = Instance.new("UICorner");
    UICorner4.CornerRadius = UDim_new_ret4 or UDim.new(0, 8);
    UICorner4.Parent = Frame6;
    local Cream3 = Color.Cream;
    local UIStroke5 = Instance.new("UIStroke");
    UIStroke5.Color = Cream3;
    UIStroke5.Thickness = 3;
    UIStroke5.Transparency = 0;
    UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke5.Parent = Frame6;
    local Display3 = UITheme.Font.Display;
    local Cream4 = Color.Cream;
    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.Text = ">";
    TextLabel5.FontFace = Display3;
    TextLabel5.TextSize = 24;
    TextLabel5.TextColor3 = Cream4;
    TextLabel5.Parent = Frame6;
    TextLabel5.AnchorPoint = Vector2.new(0.5, 0.5);
    TextLabel5.Position = UDim2.fromScale(0.5, 0.5);
    TextLabel5.Size = UDim2.fromScale(1, 1);
    TextLabel5.ZIndex = 3;
    local BodyBold2 = UITheme.Font.BodyBold;
    local Cream5 = Color.Cream;
    local TextLabel6 = Instance.new("TextLabel");
    TextLabel6.BackgroundTransparency = 1;
    TextLabel6.Text = "";
    TextLabel6.FontFace = BodyBold2;
    TextLabel6.TextSize = 19;
    TextLabel6.TextColor3 = Cream5;
    TextLabel6.Parent = Frame5;
    TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel6.TextWrapped = true;
    TextLabel6.Position = UDim2.fromOffset(58, 0);
    TextLabel6.Size = UDim2.new(1, -58, 1, 0);
    TextLabel6.ZIndex = 2;
    local BodyMedium = UITheme.Font.BodyMedium;
    local CreamDim = Color.CreamDim;
    local TextLabel7 = Instance.new("TextLabel");
    TextLabel7.BackgroundTransparency = 1;
    TextLabel7.Text = "";
    TextLabel7.FontFace = BodyMedium;
    TextLabel7.TextSize = 15;
    TextLabel7.TextColor3 = CreamDim;
    TextLabel7.Parent = Frame3;
    TextLabel7.Name = "How";
    TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel7.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel7.TextWrapped = true;
    TextLabel7.Position = UDim2.fromOffset(16, 204);
    TextLabel7.Size = UDim2.fromOffset(240, 36);
    TextLabel7.ZIndex = 2;
    u21.Card = {
        Lane = 1,
        Flick = nil,
        Dir = 1,
        Root = Frame,
        Scale = UIScale,
        Edge = UIStroke,
        Badge = TextLabel,
        Title = TextLabel2,
        Shine = UIGradient2,
        Caps = v102,
        CapKey = TextLabel3,
        Text1 = TextLabel4,
        Ring = Frame6,
        RingLine = UIStroke5,
        Arrow = TextLabel5,
        Text2 = TextLabel6,
        How = TextLabel7
    };
end;

local function build() -- Line: 643
    -- upvalues: Players (copy), u21 (copy), Color (copy), panelFade (copy), table_clone_ret (ref), u8 (ref), u24 (copy), LaneLook (copy), Outline (copy), UITheme (copy), padDown (copy), padUp (copy), addSlot (copy), buildCard (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "JBS_Rhythm";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.DisplayOrder = 20;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    ScreenGui.Enabled = false;
    ScreenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui");
    u21.gui = ScreenGui;
    local Frame = Instance.new("Frame");
    Frame.Name = "Highway";
    Frame.AnchorPoint = Vector2.new(0.5, 1);
    Frame.Position = UDim2.new(0.5, 0, 1, -8);
    Frame.Size = UDim2.new(0.42, 0, 0.66, 0);
    Frame.BackgroundColor3 = Color.Black;
    Frame.BackgroundTransparency = 0.18;
    Frame.ClipsDescendants = true;
    Frame.Parent = ScreenGui;
    u21.highway = Frame;
    local UDim_new_ret = UDim.new(0, 14);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim_new_ret or UDim.new(0, 8);
    UICorner.Parent = Frame;
    local Brass = Color.Brass;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Brass;
    UIStroke.Thickness = 2;
    UIStroke.Transparency = 0.25;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Parent = Frame;
    u21.edge = UIStroke;
    local UISizeConstraint = Instance.new("UISizeConstraint");
    UISizeConstraint.MinSize = Vector2.new(300, 260);
    UISizeConstraint.MaxSize = Vector2.new(620, 900);
    UISizeConstraint.Parent = Frame;
    u21.sizeLimit = UISizeConstraint;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Transparency = panelFade(1);
    UIGradient.Parent = Frame;
    u21.grad = UIGradient;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "SoloTint";
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 1;
    Frame2.Parent = Frame;
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.BackgroundColor3 = Color.Burgundy;
    Frame2.BackgroundTransparency = 0.45;
    Frame2.Visible = false;
    local UIGradient2 = Instance.new("UIGradient");
    UIGradient2.Rotation = 90;
    UIGradient2.Transparency = NumberSequence.new(0.2, 0.85);
    UIGradient2.Parent = Frame2;
    u21.tint = Frame2;
    u21.tintGrad = UIGradient2;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Lanes";
    Frame3.BackgroundTransparency = 1;
    Frame3.Size = UDim2.fromScale(1, 1);
    Frame3.ZIndex = 2;
    Frame3.Parent = Frame;

    for i = 1, 4 do
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Lane" .. i;
        Frame4.BorderSizePixel = 0;
        Frame4.ZIndex = 2;
        Frame4.Parent = Frame3;
        Frame4.Position = UDim2.fromScale((i - 1) / 4, 0);
        Frame4.Size = UDim2.fromScale(0.25, 1);
        Frame4.BackgroundColor3 = table_clone_ret[i];
        Frame4.BackgroundTransparency = 0.93;

        if i > 1 then
            local Frame5 = Instance.new("Frame");
            Frame5.Name = "Div";
            Frame5.BorderSizePixel = 0;
            Frame5.ZIndex = 2;
            Frame5.Parent = Frame4;
            Frame5.Size = UDim2.new(0, 1, 1, 0);
            Frame5.BackgroundColor3 = Color.Brass;
            Frame5.BackgroundTransparency = 0.7;
        end;

        u21.Lanes[i] = Frame4;
        local _ = i;
    end;

    for i = 1, 4 do
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Input" .. i;
        Frame4.BorderSizePixel = 0;
        Frame4.ZIndex = 3;
        Frame4.Parent = Frame;
        Frame4.Active = false;
        Frame4.BackgroundColor3 = table_clone_ret[i];
        Frame4.BackgroundTransparency = 0.82;
        Frame4.Visible = false;
        local UDim_new_ret2 = UDim.new(0, 12);
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim_new_ret2 or UDim.new(0, 8);
        UICorner2.Parent = Frame4;
        local InRow = u21.InRow;
        local v104 = {
            Lit = false,
            Box = Frame4
        };
        local v105 = table_clone_ret[i];
        local UIStroke2 = Instance.new("UIStroke");
        UIStroke2.Color = v105;
        UIStroke2.Thickness = 2.5;
        UIStroke2.Transparency = 0.15;
        UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke2.Parent = Frame4;
        v104.Stroke = UIStroke2;
        InRow[i] = v104;
        local _ = i;
    end;

    for i = 1, 24 do
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Beat";
        Frame4.BorderSizePixel = 0;
        Frame4.ZIndex = 3;
        Frame4.Parent = Frame;
        Frame4.AnchorPoint = Vector2.new(0, 0.5);
        Frame4.BackgroundColor3 = Color.Brass;
        Frame4.Size = UDim2.new(1, 0, 0, 2);
        Frame4.BackgroundTransparency = 0.86;
        Frame4.Visible = false;
        u21.Beats[i] = {
            Bar = false,
            Shown = false,
            Frame = Frame4
        };
        local _ = i;
    end;

    local Frame4 = Instance.new("Frame");
    Frame4.Name = "HitLine";
    Frame4.BorderSizePixel = 0;
    Frame4.ZIndex = 3;
    Frame4.Parent = Frame;
    Frame4.AnchorPoint = Vector2.new(0, 0.5);
    Frame4.Position = UDim2.fromScale(0, u8);
    Frame4.Size = UDim2.new(1, 0, 0, 3);
    Frame4.BackgroundColor3 = u24.Hit;
    u21.hitLine = Frame4;

    for i = 1, 4 do
        local v106 = LaneLook.Shape(Frame, i, 54, Color.CharcoalLift, u24.Style);
        v106.Holder.Position = UDim2.fromScale((i - 0.5) / 4, u8);
        v106.Holder.ZIndex = 4;
        Outline(v106, table_clone_ret[i], 3, 0);
        local MonoBold = UITheme.Font.MonoBold;
        local Cream = Color.Cream;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.BackgroundTransparency = 1;
        TextLabel.Text = "";
        TextLabel.FontFace = MonoBold;
        TextLabel.TextSize = 15;
        TextLabel.TextColor3 = Cream;
        TextLabel.Parent = Frame;
        TextLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        TextLabel.Position = UDim2.new((i - 0.5) / 4, 0, u8, 0);
        TextLabel.Size = UDim2.fromOffset(44, 18);
        TextLabel.ZIndex = 5;
        local Black = Color.Black;
        local UIStroke2 = Instance.new("UIStroke");
        UIStroke2.Color = Black;
        UIStroke2.Thickness = 1.5;
        UIStroke2.Transparency = 0.35;
        UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke2.Parent = TextLabel;
        UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;
        v106.Key = TextLabel;
        u21.Receptors[i] = v106;
        local Frame5 = Instance.new("Frame");
        Frame5.Name = "Ring";
        Frame5.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame5.BackgroundTransparency = 1;
        Frame5.Position = UDim2.fromScale((i - 0.5) / 4, u8);
        Frame5.Size = UDim2.fromOffset(54, 54);
        Frame5.Visible = false;
        Frame5.ZIndex = 7;
        Frame5.Parent = Frame;
        local UDim_new_ret2 = UDim.new(1, 0);
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim_new_ret2 or UDim.new(0, 8);
        UICorner2.Parent = Frame5;
        local Rings = u21.Rings;
        local v107 = {
            Frame = Frame5
        };
        local Perfect = UITheme.Judgement.Perfect;
        local UIStroke3 = Instance.new("UIStroke");
        UIStroke3.Color = Perfect;
        UIStroke3.Thickness = 3;
        UIStroke3.Transparency = 0;
        UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke3.Parent = Frame5;
        v107.Stroke = UIStroke3;
        Rings[i] = v107;
        local u108 = i;
        local v109 = {};

        for i2 = 1, 4 do
            local Frame6 = Instance.new("Frame");
            Frame6.Name = "Spark";
            Frame6.BorderSizePixel = 0;
            Frame6.ZIndex = 7;
            Frame6.Parent = Frame;
            Frame6.AnchorPoint = Vector2.new(0.5, 0.5);
            Frame6.Size = UDim2.fromOffset(6, 6);
            Frame6.Rotation = 45;
            Frame6.BackgroundColor3 = UITheme.Judgement.Perfect;
            Frame6.Visible = false;
            v109[i2] = Frame6;
            local _ = i2;
        end;

        u21.Sparks[u108] = v109;
        local TextButton = Instance.new("TextButton");
        TextButton.Name = "Pad" .. u108;
        TextButton.Text = "";
        TextButton.BackgroundTransparency = 1;
        TextButton.Position = UDim2.fromScale((u108 - 1) / 4, 0.55);
        TextButton.Size = UDim2.fromScale(0.25, 0.45);
        TextButton.ZIndex = 8;
        TextButton.Selectable = false;
        TextButton.AutoButtonColor = false;
        TextButton.Parent = Frame;
        TextButton.InputBegan:Connect(function(p110) -- Line: 455
            -- upvalues: padDown (ref), u108 (copy), TextButton (copy)
            padDown(p110, u108, TextButton);
        end);
        TextButton.InputEnded:Connect(padUp);
        u21.Pads[u108] = TextButton;
    end;

    local Frame5 = Instance.new("Frame");
    Frame5.Name = "SplitPads";
    Frame5.BackgroundTransparency = 1;
    Frame5.Size = UDim2.fromScale(1, 1);
    Frame5.ZIndex = 2;
    Frame5.Visible = false;
    Frame5.Parent = ScreenGui;
    u21.splitLayer = Frame5;

    for i = 1, 4 do
        local TextButton = Instance.new("TextButton");
        TextButton.Name = "SplitPad" .. i;
        TextButton.Text = "";
        TextButton.AutoButtonColor = false;
        TextButton.Selectable = false;
        TextButton.AnchorPoint = Vector2.new(0, 1);
        TextButton.BackgroundColor3 = Color.Charcoal;
        TextButton.BackgroundTransparency = 0.3;
        TextButton.BorderSizePixel = 0;
        TextButton.ZIndex = 2;
        TextButton.Parent = Frame5;
        local UDim_new_ret2 = UDim.new(0, 14);
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim_new_ret2 or UDim.new(0, 8);
        UICorner2.Parent = TextButton;
        local v111 = table_clone_ret[i];
        local UIStroke2 = Instance.new("UIStroke");
        UIStroke2.Color = v111;
        UIStroke2.Thickness = 2.5;
        UIStroke2.Transparency = 0.1;
        UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke2.Parent = TextButton;
        local v112 = LaneLook.Shape(TextButton, i, 40, table_clone_ret[i], u24.Style);
        LaneLook.Fit(v112, 40, 60);
        v112.Holder.Position = UDim2.fromScale(0.5, 0.5);
        v112.Holder.ZIndex = 3;
        TextButton.InputBegan:Connect(function(p113) -- Line: 455
            -- upvalues: padDown (ref), i (copy), TextButton (copy)
            padDown(p113, i, TextButton);
        end);
        TextButton.InputEnded:Connect(padUp);
        u21.Split[i] = {
            Down = false,
            Pad = TextButton,
            Stroke = UIStroke2,
            Holder = v112.Holder,
            Shape = v112
        };
        local _ = i;
    end;

    for i = 1, 72 do
        addSlot(Frame);
        local _ = i;
    end;

    for i = 1, 8 do
        local Display = UITheme.Font.Display;
        local Cream = Color.Cream;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.BackgroundTransparency = 1;
        TextLabel.Text = "";
        TextLabel.FontFace = Display;
        TextLabel.TextSize = 13;
        TextLabel.TextColor3 = Cream;
        TextLabel.Parent = Frame;
        TextLabel.AnchorPoint = Vector2.new(0.5, 1);
        TextLabel.Size = UDim2.fromOffset(58, 18);
        TextLabel.BackgroundColor3 = Color.Charcoal;
        TextLabel.BackgroundTransparency = 0.15;
        TextLabel.ZIndex = 7;
        TextLabel.Visible = false;
        local UDim_new_ret2 = UDim.new(1, 0);
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim_new_ret2 or UDim.new(0, 8);
        UICorner2.Parent = TextLabel;
        local Cream2 = Color.Cream;
        local UIStroke2 = Instance.new("UIStroke");
        UIStroke2.Color = Cream2;
        UIStroke2.Thickness = 1;
        UIStroke2.Transparency = 0.45;
        UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke2.Parent = TextLabel;
        local Frame6 = Instance.new("Frame");
        Frame6.Name = "FlickLink";
        Frame6.BorderSizePixel = 0;
        Frame6.ZIndex = 5;
        Frame6.Parent = Frame;
        Frame6.AnchorPoint = Vector2.new(0, 0.5);
        Frame6.BackgroundTransparency = 0.3;
        Frame6.Visible = false;
        local Frame7 = Instance.new("Frame");
        Frame7.Name = "FlickTarget";
        Frame7.BorderSizePixel = 0;
        Frame7.ZIndex = 6;
        Frame7.Parent = Frame;
        Frame7.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame7.BackgroundColor3 = Color.Charcoal;
        Frame7.BackgroundTransparency = 0.35;
        Frame7.Size = UDim2.fromOffset(36, 36);
        Frame7.Visible = false;
        local UDim_new_ret3 = UDim.new(1, 0);
        local UICorner3 = Instance.new("UICorner");
        UICorner3.CornerRadius = UDim_new_ret3 or UDim.new(0, 8);
        UICorner3.Parent = Frame7;
        local Cream3 = Color.Cream;
        local UIStroke3 = Instance.new("UIStroke");
        UIStroke3.Color = Cream3;
        UIStroke3.Thickness = 3;
        UIStroke3.Transparency = 0;
        UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke3.Parent = Frame7;
        local Display2 = UITheme.Font.Display;
        local Cream4 = Color.Cream;
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.Text = ">";
        TextLabel2.FontFace = Display2;
        TextLabel2.TextSize = 22;
        TextLabel2.TextColor3 = Cream4;
        TextLabel2.Parent = Frame7;
        TextLabel2.Size = UDim2.fromScale(1, 1);
        TextLabel2.ZIndex = 7;
        u21.Expr[i] = {
            Kind = nil,
            Lane = nil,
            Dir = nil,
            Tag = TextLabel,
            Link = Frame6,
            Target = Frame7,
            Ring = UIStroke3,
            Arrow = TextLabel2
        };
        local _ = i;
    end;

    buildCard(ScreenGui);
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "TimingReadout";
    Frame6.BackgroundTransparency = 1;
    Frame6.AnchorPoint = Vector2.new(0.5, 0);
    Frame6.Size = UDim2.new(1, -12, 0, 26);
    Frame6.ZIndex = 4;
    Frame6.Parent = Frame;
    u21.fb = Frame6;
    u21.fbScale = Instance.new("UIScale");
    u21.fbScale.Parent = Frame6;
    local Display = UITheme.Font.Display;
    local Cream = Color.Cream;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Text = "";
    TextLabel.FontFace = Display;
    TextLabel.TextSize = 22;
    TextLabel.TextColor3 = Cream;
    TextLabel.Parent = Frame6;
    u21.fbWord = TextLabel;
    u21.fbWord.AnchorPoint = Vector2.new(1, 0);
    u21.fbWord.Position = UDim2.new(0.5, -5, 0, 0);
    u21.fbWord.Size = UDim2.new(0.5, -5, 1, 0);
    u21.fbWord.TextXAlignment = Enum.TextXAlignment.Right;
    u21.fbWord.ZIndex = 14;
    u21.fbWord.TextScaled = true;
    u21.fbWordMax = Instance.new("UITextSizeConstraint");
    u21.fbWordMax.MaxTextSize = 22;
    u21.fbWordMax.MinTextSize = 12;
    u21.fbWordMax.Parent = u21.fbWord;
    local fbWord = u21.fbWord;
    local Black = Color.Black;
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.Color = Black;
    UIStroke2.Thickness = 2.5;
    UIStroke2.Transparency = 0;
    UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke2.Parent = fbWord;
    UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;
    local MonoBold = UITheme.Font.MonoBold;
    local Cream2 = Color.Cream;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.Text = "";
    TextLabel2.FontFace = MonoBold;
    TextLabel2.TextSize = 20;
    TextLabel2.TextColor3 = Cream2;
    TextLabel2.Parent = Frame6;
    u21.fbMs = TextLabel2;
    u21.fbMs.Position = UDim2.new(0.5, 5, 0, 0);
    u21.fbMs.Size = UDim2.new(0.5, -5, 1, 0);
    u21.fbMs.TextXAlignment = Enum.TextXAlignment.Left;
    u21.fbMs.RichText = true;
    u21.fbMs.ZIndex = 14;
    local fbMs = u21.fbMs;
    local Black2 = Color.Black;
    local UIStroke3 = Instance.new("UIStroke");
    UIStroke3.Color = Black2;
    UIStroke3.Thickness = 2.5;
    UIStroke3.Transparency = 0;
    UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke3.Parent = fbMs;
    UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;
    local Display2 = UITheme.Font.Display;
    local Cream3 = Color.Cream;
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.Text = "";
    TextLabel3.FontFace = Display2;
    TextLabel3.TextSize = 22;
    TextLabel3.TextColor3 = Cream3;
    TextLabel3.Parent = Frame6;
    u21.fbCenter = TextLabel3;
    u21.fbCenter.Size = UDim2.fromScale(1, 1);
    u21.fbCenter.ZIndex = 14;
    local fbCenter = u21.fbCenter;
    local Black3 = Color.Black;
    local UIStroke4 = Instance.new("UIStroke");
    UIStroke4.Color = Black3;
    UIStroke4.Thickness = 2.5;
    UIStroke4.Transparency = 0;
    UIStroke4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke4.Parent = fbCenter;
    UIStroke4.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;
    u21.fbLabels = { u21.fbWord, u21.fbMs, u21.fbCenter };
    u21.fbShine = {};

    for _, v in { u21.fbWord, u21.fbCenter } do
        local UIGradient3 = Instance.new("UIGradient");
        UIGradient3.Enabled = false;
        UIGradient3.Rotation = 20;
        UIGradient3.Parent = v;
        u21.fbShine[v] = UIGradient3;
    end;

    u21.fbStars = {};

    for i = 1, 4 do
        local BodyBold = UITheme.Font.BodyBold;
        local Cream4 = Color.Cream;
        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.Text = "★";
        TextLabel4.FontFace = BodyBold;
        TextLabel4.TextSize = 18;
        TextLabel4.TextColor3 = Cream4;
        TextLabel4.Parent = Frame6;
        TextLabel4.Name = "Star";
        TextLabel4.AnchorPoint = Vector2.new(0.5, 0.5);
        TextLabel4.Size = UDim2.fromOffset(20, 20);
        TextLabel4.ZIndex = 13;
        TextLabel4.Visible = false;
        u21.fbStars[i] = TextLabel4;
        local _ = i;
    end;

    local MonoBold2 = UITheme.Font.MonoBold;
    local BrassBright = Color.BrassBright;
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.Text = "";
    TextLabel4.FontFace = MonoBold2;
    TextLabel4.TextSize = 26;
    TextLabel4.TextColor3 = BrassBright;
    TextLabel4.Parent = Frame;
    u21.combo = TextLabel4;
    u21.combo.AnchorPoint = Vector2.new(0.5, 0.5);
    u21.combo.Position = UDim2.fromScale(0.5, 0.52);
    u21.combo.Size = UDim2.fromOffset(200, 30);
    u21.combo.ZIndex = 14;
    local combo = u21.combo;
    local Black4 = Color.Black;
    local UIStroke5 = Instance.new("UIStroke");
    UIStroke5.Color = Black4;
    UIStroke5.Thickness = 2;
    UIStroke5.Transparency = 0.2;
    UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke5.Parent = combo;
    UIStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;
    u21.comboScale = Instance.new("UIScale");
    u21.comboScale.Parent = u21.combo;
    local Display3 = UITheme.Font.Display;
    local BrassBright2 = Color.BrassBright;
    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.Text = "";
    TextLabel5.FontFace = Display3;
    TextLabel5.TextSize = 30;
    TextLabel5.TextColor3 = BrassBright2;
    TextLabel5.Parent = Frame;
    u21.mile = TextLabel5;
    u21.mile.AnchorPoint = Vector2.new(0.5, 0.5);
    u21.mile.Position = UDim2.fromScale(0.5, 0.44);
    u21.mile.Size = UDim2.new(1, -20, 0, 40);
    u21.mile.ZIndex = 14;
    u21.mile.Visible = false;
    local mile = u21.mile;
    local Black5 = Color.Black;
    local UIStroke6 = Instance.new("UIStroke");
    UIStroke6.Color = Black5;
    UIStroke6.Thickness = 2;
    UIStroke6.Transparency = 0.3;
    UIStroke6.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke6.Parent = mile;
    UIStroke6.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;
    u21.mileScale = Instance.new("UIScale");
    u21.mileScale.Parent = u21.mile;
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "TopStrip";
    Frame7.BorderSizePixel = 0;
    Frame7.ZIndex = 10;
    Frame7.Parent = Frame;
    Frame7.BackgroundColor3 = Color.Charcoal;
    Frame7.BackgroundTransparency = 0.15;
    Frame7.Size = UDim2.new(1, 0, 0, 44);
    u21.top = Frame7;
    local MonoBold3 = UITheme.Font.MonoBold;
    local Cream4 = Color.Cream;
    local TextLabel6 = Instance.new("TextLabel");
    TextLabel6.BackgroundTransparency = 1;
    TextLabel6.Text = "100.00%";
    TextLabel6.FontFace = MonoBold3;
    TextLabel6.TextSize = 20;
    TextLabel6.TextColor3 = Cream4;
    TextLabel6.Parent = Frame7;
    u21.acc = TextLabel6;
    u21.acc.Position = UDim2.fromOffset(12, 4);
    u21.acc.Size = UDim2.new(1, -24, 0, 24);
    u21.acc.TextXAlignment = Enum.TextXAlignment.Left;
    u21.acc.ZIndex = 11;
    u21.accMax = Instance.new("UITextSizeConstraint");
    u21.accMax.MaxTextSize = 100;
    u21.accMax.Parent = u21.acc;
    local Display4 = UITheme.Font.Display;
    local BrassBright3 = Color.BrassBright;
    local TextLabel7 = Instance.new("TextLabel");
    TextLabel7.BackgroundTransparency = 1;
    TextLabel7.Text = "";
    TextLabel7.FontFace = Display4;
    TextLabel7.TextSize = 15;
    TextLabel7.TextColor3 = BrassBright3;
    TextLabel7.Parent = Frame7;
    u21.section = TextLabel7;
    u21.section.AnchorPoint = Vector2.new(0.5, 0);
    u21.section.Position = UDim2.new(0.5, 0, 0, 6);
    u21.section.Size = UDim2.new(0.5, 0, 0, 20);
    u21.section.ZIndex = 11;
    u21.section.Visible = false;
    local Frame8 = Instance.new("Frame");
    Frame8.Name = "Progress";
    Frame8.BorderSizePixel = 0;
    Frame8.ZIndex = 11;
    Frame8.Parent = Frame7;
    Frame8.BackgroundColor3 = Color.CharcoalLift;
    Frame8.AnchorPoint = Vector2.new(0, 1);
    Frame8.Position = UDim2.new(0, 0, 1, 0);
    Frame8.Size = UDim2.new(1, 0, 0, 7);
    u21.prog = Frame8;
    local Frame9 = Instance.new("Frame");
    Frame9.Name = "Fill";
    Frame9.BorderSizePixel = 0;
    Frame9.ZIndex = 16;
    Frame9.Parent = Frame8;
    u21.fill = Frame9;
    u21.fill.BackgroundColor3 = Color.Brass;
    u21.fill.BackgroundTransparency = 0.3;
    u21.fill.Size = UDim2.fromScale(0, 1);
    local Frame10 = Instance.new("Frame");
    Frame10.Name = "Playhead";
    Frame10.BorderSizePixel = 0;
    Frame10.ZIndex = 17;
    Frame10.Parent = Frame8;
    u21.playhead = Frame10;
    u21.playhead.AnchorPoint = Vector2.new(0.5, 0.5);
    u21.playhead.BackgroundColor3 = Color.Cream;
    u21.playhead.Size = UDim2.fromOffset(2, 11);
    u21.playhead.Position = UDim2.fromScale(0, 0.5);
    local Frame11 = Instance.new("Frame");
    Frame11.Name = "TopSlot";
    Frame11.BackgroundTransparency = 1;
    Frame11.AnchorPoint = Vector2.new(1, 0);
    Frame11.Position = UDim2.new(1, -6, 0, 4);
    Frame11.Size = UDim2.fromOffset(168, 46);
    Frame11.ZIndex = 12;
    Frame11.Parent = Frame7;
    u21.slot = Frame11;
    local Frame12 = Instance.new("Frame");
    Frame12.Name = "SoloTag";
    Frame12.BorderSizePixel = 0;
    Frame12.ZIndex = 11;
    Frame12.Parent = Frame;
    Frame12.AnchorPoint = Vector2.new(0.5, 0);
    Frame12.Position = UDim2.new(0.5, 0, 0, 52);
    Frame12.Size = UDim2.fromOffset(132, 28);
    Frame12.BackgroundColor3 = Color.BrassBright;
    Frame12.Visible = false;
    local UDim_new_ret2 = UDim.new(1, 0);
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim_new_ret2 or UDim.new(0, 8);
    UICorner2.Parent = Frame12;
    local Cream5 = Color.Cream;
    local UIStroke7 = Instance.new("UIStroke");
    UIStroke7.Color = Cream5;
    UIStroke7.Thickness = 1.5;
    UIStroke7.Transparency = 0.2;
    UIStroke7.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke7.Parent = Frame12;
    local Display5 = UITheme.Font.Display;
    local Charcoal = Color.Charcoal;
    local TextLabel8 = Instance.new("TextLabel");
    TextLabel8.BackgroundTransparency = 1;
    TextLabel8.Text = "★  SOLO  ★";
    TextLabel8.FontFace = Display5;
    TextLabel8.TextSize = 16;
    TextLabel8.TextColor3 = Charcoal;
    TextLabel8.Parent = Frame12;
    TextLabel8.Size = UDim2.fromScale(1, 1);
    TextLabel8.ZIndex = 12;
    u21.tag = Frame12;
    u21.tagScale = Instance.new("UIScale");
    u21.tagScale.Parent = Frame12;
    local Frame13 = Instance.new("Frame");
    Frame13.Name = "SoloWarning";
    Frame13.BorderSizePixel = 0;
    Frame13.ZIndex = 12;
    Frame13.Parent = Frame;
    Frame13.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame13.Position = UDim2.fromScale(0.5, 0.25);
    Frame13.Size = UDim2.new(1, -24, 0, 66);
    Frame13.BackgroundColor3 = Color.Burgundy;
    Frame13.BackgroundTransparency = 0.08;
    Frame13.Visible = false;
    local UDim_new_ret3 = UDim.new(0, 10);
    local UICorner3 = Instance.new("UICorner");
    UICorner3.CornerRadius = UDim_new_ret3 or UDim.new(0, 8);
    UICorner3.Parent = Frame13;
    local BrassBright4 = Color.BrassBright;
    local UIStroke8 = Instance.new("UIStroke");
    UIStroke8.Color = BrassBright4;
    UIStroke8.Thickness = 2;
    UIStroke8.Transparency = 0;
    UIStroke8.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke8.Parent = Frame13;
    local Display6 = UITheme.Font.Display;
    local BrassBright5 = Color.BrassBright;
    local TextLabel9 = Instance.new("TextLabel");
    TextLabel9.BackgroundTransparency = 1;
    TextLabel9.Text = "YOUR SOLO IS NEXT";
    TextLabel9.FontFace = Display6;
    TextLabel9.TextSize = 22;
    TextLabel9.TextColor3 = BrassBright5;
    TextLabel9.Parent = Frame13;
    u21.warnTitle = TextLabel9;
    u21.warnTitle.Position = UDim2.fromOffset(0, 8);
    u21.warnTitle.Size = UDim2.new(1, 0, 0, 28);
    u21.warnTitle.ZIndex = 13;
    local BodyMedium = UITheme.Font.BodyMedium;
    local Cream6 = Color.Cream;
    local TextLabel10 = Instance.new("TextLabel");
    TextLabel10.BackgroundTransparency = 1;
    TextLabel10.Text = "";
    TextLabel10.FontFace = BodyMedium;
    TextLabel10.TextSize = 15;
    TextLabel10.TextColor3 = Cream6;
    TextLabel10.Parent = Frame13;
    u21.warnSub = TextLabel10;
    u21.warnSub.Position = UDim2.fromOffset(0, 38);
    u21.warnSub.Size = UDim2.new(1, 0, 0, 20);
    u21.warnSub.ZIndex = 13;
    u21.warn = Frame13;
    u21.warnScale = Instance.new("UIScale");
    u21.warnScale.Parent = Frame13;
    local Display7 = UITheme.Font.Display;
    local Cream7 = Color.Cream;
    local TextLabel11 = Instance.new("TextLabel");
    TextLabel11.BackgroundTransparency = 1;
    TextLabel11.Text = "";
    TextLabel11.FontFace = Display7;
    TextLabel11.TextSize = 22;
    TextLabel11.TextColor3 = Cream7;
    TextLabel11.Parent = Frame;
    u21.rest = TextLabel11;
    u21.rest.AnchorPoint = Vector2.new(0.5, 0.5);
    u21.rest.Position = UDim2.fromScale(0.5, 0.32);
    u21.rest.Size = UDim2.new(1, -20, 0, 60);
    u21.rest.TextWrapped = true;
    u21.rest.RichText = true;
    u21.rest.ZIndex = 9;
    u21.rest.BackgroundColor3 = Color.Black;
    local rest = u21.rest;
    local UDim_new_ret4 = UDim.new(0, 10);
    local UICorner4 = Instance.new("UICorner");
    UICorner4.CornerRadius = UDim_new_ret4 or UDim.new(0, 8);
    UICorner4.Parent = rest;
end;

local u114 = false;

local function layoutChanged() -- Line: 1047
    -- upvalues: u114 (ref), u1 (copy)
    if u114 then
        return;
    end;

    u114 = true;
    task.defer(function() -- Line: 1052
        -- upvalues: u114 (ref), u1 (ref)
        u114 = false;
        u1.LayoutChanged:Fire();
    end);
end;

local function placeStrip() -- Line: 1071
    -- upvalues: u21 (copy), TopStrip (copy), u24 (copy), u114 (ref), u1 (copy)
    if not (u21.top and u21.slot) then
        return;
    end;

    local v115 = u21.ToTop == true;
    local v116 = false;

    for _, child in u21.slot:GetChildren() do
        if not v116 then
            v116 = child:IsA("GuiObject") and child.Visible;
        end;
    end;

    local v117;

    if v116 then
        v117 = v116;
    elseif u21.RevUsed == true then
        v117 = u21.slot:GetAttribute("AtWall") ~= true;
    else
        v117 = false;
    end;

    local v118 = TopStrip.Layout({
        W = u21.highway.AbsoluteSize.X,
        Small = u24.Compact or v115,
        Percent = u21.AccSize or 20,
        Want = tonumber(u21.slot:GetAttribute("WantWidth")),
        Need = tonumber(u21.slot:GetAttribute("MinWidth")),
        Used = v116,
        Once = v117
    });
    local H = v118.H;
    local Wrap = v118.Wrap;
    u21.acc.TextSize = v118.Percent;
    u21.accMax.MaxTextSize = (not v117 or Wrap) and 100 or v118.Percent;
    u21.acc.Position = UDim2.fromOffset(TopStrip.PERCENT_X, v118.PercentY);
    u21.slot.Size = UDim2.fromOffset(v118.SlotW, TopStrip.SLOT_H);
    u21.slot.Position = UDim2.new(1, -TopStrip.EDGE, 0, v118.SlotY);
    u21.top.Size = UDim2.new(1, 0, 0, H);
    u21.top.BackgroundTransparency = v115 and not v116 and 0.75 or 0.15;

    if u21.TopH ~= H or (u21.SlotWrap ~= Wrap or u21.SlotUsed ~= v116) then
        u21.TopH = H;
        u21.SlotWrap = Wrap;
        u21.SlotUsed = v116;

        if u114 then
            return;
        end;

        u114 = true;
        task.defer(function() -- Line: 1052
            -- upvalues: u114 (ref), u1 (ref)
            u114 = false;
            u1.LayoutChanged:Fire();
        end);
    end;
end;

local function freeTop() -- Line: 1106
    -- upvalues: u19 (ref), u21 (copy), u8 (ref), u24 (copy)
    if not (u19 and u21.highway) then
        return u21.top.AbsoluteSize.Y;
    end;

    local math_floor_ret = math.floor(u8 * u21.highway.AbsoluteSize.Y + (u21.RingBase or 54) / 2 + 4);

    if u21.RevUnder then
        math_floor_ret = math_floor_ret + ((u24.Compact and 22 or 26) + 2);
    end;

    return math_floor_ret;
end;

local function restHome() -- Line: 1120
    -- upvalues: u19 (ref), u21 (copy), u8 (ref), u24 (copy)
    if not u19 then
        return UDim2.fromScale(0.5, 0.32);
    end;

    local UDim2_new = UDim2.new;
    local math_floor_ret = math.floor((u21.RowTop or u21.highway.AbsoluteSize.Y) * 0.68);
    local v119;

    if u19 and u21.highway then
        v119 = math.floor(u8 * u21.highway.AbsoluteSize.Y + (u21.RingBase or 54) / 2 + 4);

        if u21.RevUnder then
            v119 = v119 + ((u24.Compact and 22 or 26) + 2);
        end;
    else
        v119 = u21.top.AbsoluteSize.Y;
    end;

    return UDim2_new(0.5, 0, 0, (math.max(math_floor_ret, v119 + 34)));
end;

local function placeAround() -- Line: 1134
    -- upvalues: u21 (copy), u19 (ref), u8 (ref), u24 (copy)
    local Y = u21.highway.AbsoluteSize.Y;
    local v120 = u21.TopH or 44;

    if u19 then
        local v121;

        if u19 and u21.highway then
            v121 = math.floor(u8 * u21.highway.AbsoluteSize.Y + (u21.RingBase or 54) / 2 + 4);

            if u21.RevUnder then
                v121 = v121 + ((u24.Compact and 22 or 26) + 2);
            end;
        else
            v121 = u21.top.AbsoluteSize.Y;
        end;

        local v122 = v121 + 4;
        local RowTop = u21.RowTop;
        local v123 = RowTop or Y;
        u21.tag.AnchorPoint = Vector2.new(0.5, 1);

        if RowTop then
            u21.tag.Position = UDim2.new(0.5, 0, 0, (math.max(RowTop - 8, v122 + 28)));
        else
            u21.tag.Position = UDim2.new(0.5, 0, 1, -8);
        end;

        local warn = u21.warn;
        local UDim2_new = UDim2.new;
        local math_floor_ret = math.floor(v123 * 0.75);
        warn.Position = UDim2_new(0.5, 0, 0, (math.max(math_floor_ret, v122 + 33)));
        local math_floor_ret2 = math.floor(v123 * 0.48);
        local math_max_ret = math.max(math_floor_ret2, v122 + 15);
        u21.combo.Position = UDim2.new(0.5, 0, 0, math_max_ret);
        local mile = u21.mile;
        local UDim2_new2 = UDim2.new;
        local math_floor_ret3 = math.floor(v123 * 0.08);
        mile.Position = UDim2_new2(0.5, 0, 0, math_max_ret + math.max(36, math_floor_ret3));
    else
        u21.tag.AnchorPoint = Vector2.new(0.5, 0);
        u21.tag.Position = UDim2.new(0.5, 0, 0, v120 + 8);
        local warn = u21.warn;
        local UDim2_new = UDim2.new;
        local v124;

        if u21.gui:GetAttribute("NoticeY") then
            v124 = v120 + 41;
        else
            local math_floor_ret = math.floor(Y * 0.25);
            v124 = math.max(math_floor_ret, v120 + 41);
        end;

        warn.Position = UDim2_new(0.5, 0, 0, v124);
        local math_min_ret = math.min(u21.RefH or Y, Y);
        u21.combo.Position = UDim2.new(0.5, 0, 1, -math.floor(math_min_ret * 0.48 + 0.5));
        u21.mile.Position = UDim2.new(0.5, 0, 1, -math.floor(math_min_ret * 0.56 + 0.5));
    end;

    u21.RestTop = nil;
end;

local function applyFlow() -- Line: 1168
    -- upvalues: u14 (ref), u22 (copy), u21 (copy)
    local v125 = u14 < 0 and 0 or 1;

    for _, v in u22 do
        v.Trail.AnchorPoint = Vector2.new(0.5, v125);
    end;

    for _, v in u21.Expr do
        v.Tag.AnchorPoint = Vector2.new(0.5, v125);
    end;

    u21.grad.Rotation = u14 < 0 and -90 or 90;
    u21.tintGrad.Rotation = u14 < 0 and -90 or 90;
end;

local function paintInput(p126) -- Line: 1182
    -- upvalues: u21 (copy), u23 (ref), table_clone_ret (ref), Color (copy)
    local v127 = u21.InRow[p126];
    local v128;

    if u23 and u23.SoloOn then
        v128 = table_clone_ret[p126]:Lerp(Color.BrassBright, 0.35);
    else
        v128 = table_clone_ret[p126];
    end;

    local Box = v127.Box;
    local v129;

    if v127.Lit then
        v129 = v128:Lerp(Color.Cream, 0.2);
    else
        v129 = v128;
    end;

    Box.BackgroundColor3 = v129;
    v127.Box.BackgroundTransparency = v127.Lit and 0.45 or 0.82;
    v127.Stroke.Color = v128;
    v127.Stroke.Thickness = v127.Lit and 4 or 2.5;
    v127.Stroke.Transparency = v127.Lit and 0 or 0.15;
end;

u21.paintInput = paintInput;

local function placeInputRow(p130) -- Line: 1199
    -- upvalues: u19 (ref), u21 (copy)
    local v131 = u19 and u21.Layout == "Row";
    local v132 = u21.PadRowH or 0.45;
    local v133;

    if v131 and (p130 and p130 > 1) then
        v133 = math.floor((1 - v132) * p130);
    else
        v133 = nil;
    end;

    u21.RowTop = v133;

    if v131 then
        for i, v in u21.InRow do
            v.Box.Position = UDim2.new((i - 1) / 4, 5, 1 - v132, 5);
            v.Box.Size = UDim2.new(0.25, -10, v132, -10);
        end;
    end;

    if u21.InRowOn ~= v131 then
        u21.InRowOn = v131;

        for _, v in u21.InRow do
            v.Box.Visible = v131;
        end;
    end;
end;

local function placeHitLine(p134) -- Line: 1233
    -- upvalues: u21 (copy), u19 (ref), u24 (copy), u14 (ref), placeStrip (copy), NoteFit (copy), u9 (ref), Settings (copy), u8 (ref), applyFlow (copy), placeInputRow (copy), placeAround (copy)
    if not u21.highway then
        return;
    end;

    u19 = u24.Reverse == true;
    u14 = u19 and -1 or 1;
    local v135 = u21.gui:GetAttribute("Tall") == true;
    local v136 = (u19 and "R" or "N") .. (v135 and "T" or "") .. tostring(u21.Layout) .. ":" .. math.floor(u21.highway.AbsoluteSize.X);

    if u21.RevKey ~= v136 then
        u21.RevKey = v136;
        u21.RevTopH = nil;
        u21.RevUsed = nil;
    end;

    placeStrip();
    u21.RevTopH = math.max(u21.RevTopH or 0, u21.TopH or 44);
    u21.RevUsed = u21.RevUsed == true and true or u21.SlotUsed == true;
    local v137 = u21.RingBase or 54;
    local v138 = u24.Compact and 22 or 26;
    local v139;

    if u21.RefH and u21.RefH > 1 then
        v139 = u21.RefH;
    else
        v139 = p134;
    end;

    local v140 = (not v139 or v139 <= 1) and 0.86 or NoteFit.HitY(v139, v137, v138, 0.86);
    local v141;

    if v139 and v139 > 1 then
        v141 = v140 * v139 / 1.6;
    else
        v141 = nil;
    end;

    u21.PxRef = v141;
    local v142 = (not p134 or p134 <= 1) and 0.86 or math.clamp(1 - (1 - v140) * (v139 or p134) / p134, NoteFit.HIT_MIN, 0.95);
    u9 = v142;

    if u21.ToTop and (not v135 and (u21.PxRef and (p134 and p134 > 1))) then
        local PxRef = u21.PxRef;
        local v143 = Settings.Get() or {};
        local v144 = tonumber(v143.NoteSpeed) or 1.5;
        local v145 = v142 * p134 / (math.max(0.5, v144) * 3.2);
        u21.PxRef = math.max(PxRef, v145);
    end;

    local v146 = u19;

    if v146 then
        if v135 then
            v135 = not u21.RevUsed;
        end;
    else
        v135 = v146;
    end;

    u21.RevUnder = v135;

    if u19 then
        local v147;

        if v135 then
            v147 = v137 / 2 + 4;
        else
            v147 = (1 - u9) * (p134 or 0);
        end;

        if p134 and p134 > 1 then
            local v148 = (u21.RevTopH + v147) / p134;
            local v149 = 1 - math.max(0.86, u9);
            v142 = math.clamp(v148, v149, 0.6);
        else
            v142 = 0.14;
        end;
    end;

    u8 = v142;
    u21.PlacedH = p134;
    u21.hitLine.Position = UDim2.fromScale(0, v142);

    for i = 1, 4 do
        local v150 = u21.Receptors[i];
        v150.Holder.Position = UDim2.fromScale((i - 0.5) / 4, v142);
        v150.Key.Position = UDim2.fromScale((i - 0.5) / 4, v142);
        u21.Rings[i].Frame.Position = UDim2.fromScale((i - 0.5) / 4, v142);
        local _ = i;
    end;

    u21.fb.Size = UDim2.new(1, -12, 0, v138);
    u21.fb.AnchorPoint = Vector2.new(0.5, 0.5);
    local v151 = math.floor(v137 / 2 + 4) + v138 / 2;

    if u19 and not v135 then
        v151 = -v151;
    end;

    u21.fbHome = UDim2.new(0.5, 0, v142, v151);
    u21.fb.Position = u21.fbHome;

    if u21.FlowSet ~= u14 then
        u21.FlowSet = u14;
        applyFlow();
    end;

    if u21.PadPx and (p134 and p134 > 1) then
        u21.PadRowH = math.clamp(u21.PadPx / p134, 0.05, 0.95);

        for _, v in u21.Pads do
            v.Size = UDim2.fromScale(0.25, u21.PadRowH);
        end;
    end;

    placeInputRow(p134);
    local v152 = u19 and u21.Layout == "None";

    for i, v in u21.Pads do
        local v153;

        if v152 then
            v153 = UDim2.new((i - 1) / 4, 0, 0, u21.RevTopH + 24);
        else
            v153 = UDim2.fromScale((i - 1) / 4, 1 - (u21.PadRowH or 0.45));
        end;

        v.Position = v153;
    end;

    local X = u21.gui.AbsoluteSize.X;
    local Y = u21.gui.AbsoluteSize.Y;
    local v154;

    if u21.NB.On and (u21.Layout ~= "Split" and (X < Y and (X < 600 and (p134 and (p134 > 1 and (u21.Held and u21.Held.Top)))))) then
        local v155 = math.max(u21.Held.Top, u21.Held.Low or (-1 / 0)) - u21.gui.AbsolutePosition.Y;
        local Place = u21.NB.Place;
        local v156 = {
            H = p134,
            Strip = u21.RevTopH,
            Hit = v142
        };
        local v157;

        if u21.Layout == "Row" then
            v157 = 1 - (u21.PadRowH or 0.45);
        else
            v157 = nil;
        end;

        v156.Pads = v157;
        v156.Free = Y - 8 - p134 - v155;
        v156.Reverse = u19;
        v154 = Place(v156);
    else
        v154 = nil;
    end;

    local v158;

    if v154 then
        v158 = v154.H;
    else
        v158 = v154;
    end;

    u21.gui:SetAttribute("NoticeH", v158);
    local v159;

    if v154 then
        v159 = v154.Max;
    else
        v159 = v154;
    end;

    u21.gui:SetAttribute("NoticeMax", v159);
    local gui = u21.gui;
    local v160;

    if v154 then
        v160 = math.floor(Y - 8 - p134 + v154.Y);
    else
        v160 = v154;
    end;

    gui:SetAttribute("NoticeY", v160);
    local v161 = u21.NB.On and (v154 ~= nil and true or u21.TouchOn == true);
    u21.warn.BackgroundTransparency = not v161 and 0.08 or u21.NB.PANEL;
    local warnTitle = u21.warnTitle;
    local warnSub = u21.warnSub;
    local v162 = u21.NB.Outline(v161);
    local v163 = u21.NB.Outline(v161);
    warnTitle.TextStrokeTransparency = v162;
    warnSub.TextStrokeTransparency = v163;
    placeAround();
end;

local function placeTop() -- Line: 1329
    -- upvalues: u21 (copy), placeHitLine (copy)
    if not (u21.top and (u21.slot and u21.highway)) then
        return;
    end;

    placeHitLine(u21.highway.AbsoluteSize.Y);
end;

local function setTouchHidden() -- Line: 1340
    -- upvalues: u25 (ref), u23 (ref), u21 (copy)
    local v164;

    if u23 == nil then
        v164 = false;
    else
        v164 = u21.TouchOn == true;
    end;

    u25 = v164;
end;

local function screenSize() -- Line: 1344
    -- upvalues: u21 (copy)
    local v165;

    if u21.gui then
        v165 = u21.gui.AbsoluteSize;
    else
        v165 = Vector2.zero;
    end;

    if v165.X < 10 or v165.Y < 10 then
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            return workspace_CurrentCamera.ViewportSize;
        end;

        v165 = Vector2.new(1280, 720);
    end;

    return v165;
end;

local function applyTouchLayout(p166) -- Line: 1355
    -- upvalues: Input (copy), u24 (copy), u21 (copy), u25 (ref), u23 (ref)
    local v167 = Input.DeviceKind() == "Touch";
    local v168;

    if v167 then
        if p166.X >= p166.Y then
            if u24.TouchLayout == "Split" then
                v168 = true;
            elseif u24.TouchLayout == "Auto" then
                v168 = math.min(p166.X, p166.Y) < 600;
            else
                v168 = false;
            end;
        else
            v168 = false;
        end;
    else
        v168 = v167;
    end;

    local v169;

    if v168 then
        local math_floor_ret = math.floor(12 * u24.Spacing + 0.5);
        local math_max_ret = math.max(6, math_floor_ret);
        local v170 = math.floor(u24.Inset * p166.X) + 6;
        local v171 = math.floor(u24.Raise * p166.Y) + 10;
        local math_floor_ret2 = math.floor((p166.X - (v170 + 12) * 2 - 300 - math_max_ret * 2) / 4);
        local v172 = p166.X * 0.12;
        local math_max_ret2 = math.max(p166.X * 0.095, math_floor_ret2);
        local math_min_ret = math.min(v172, math_max_ret2);
        local v173 = math.clamp(math_min_ret, 56, 130) * u24.PadSize;
        local math_floor_ret3 = math.floor(v173);
        local math_max_ret3 = math.max(56, math_floor_ret3);
        local v174 = math.clamp(p166.Y * 0.4, 80, 220) * u24.PadSize;
        local math_floor_ret4 = math.floor(v174);
        local math_max_ret4 = math.max(56, math_floor_ret4);
        local math_min_ret2 = math.min(math_max_ret4, p166.Y - v171 - 60);
        local math_max_ret5 = math.max(56, math_min_ret2);
        local math_floor_ret5 = math.floor((p166.X - (v170 + 12) * 2 - 240 - math_max_ret * 2) / 4);

        if math_floor_ret5 < math_max_ret3 then
            math_max_ret3 = math.max(56, math_floor_ret5);
        end;

        local v175 = math_max_ret3 * 2 + math_max_ret;
        v169 = p166.X - (v170 + v175 + 12) * 2;

        if v169 < 200 then
            v168 = false;
            v169 = nil;
        else
            local v176 = {
                v170,
                v170 + math_max_ret3 + math_max_ret,
                p166.X - v170 - v175,
                p166.X - v170 - math_max_ret3
            };
            local v177 = math.min(math_max_ret3, math_max_ret5) * 0.6;
            local math_floor_ret6 = math.floor(v177);

            for i, v in u21.Split do
                v.Pad.Position = UDim2.fromOffset(v176[i], p166.Y - v171);
                v.Pad.Size = UDim2.fromOffset(math_max_ret3, math_max_ret5);
                v.Holder.Size = UDim2.fromOffset(math_floor_ret6, math_floor_ret6);
            end;

            u21.SplitPad = Vector2.new(math_max_ret3, math_max_ret5);
            u21.PadTop = p166.Y - v171 - math_max_ret5;
        end;
    else
        v169 = nil;
    end;

    local math_clamp_ret = math.clamp(0.45 * u24.PadSize, 0.36, 0.68);
    u21.PadRowH = math_clamp_ret;

    for i, v in u21.Pads do
        v.Position = UDim2.fromScale((i - 1) / 4, 1 - math_clamp_ret);
        v.Size = UDim2.fromScale(0.25, math_clamp_ret);
        v.Visible = not v168;
        local v178;

        if v167 then
            v178 = not v168;
        else
            v178 = v167;
        end;

        v.Active = v178;
    end;

    local v179;

    if v168 then
        v179 = u21.Away ~= true;
    else
        v179 = v168;
    end;

    u21.splitLayer.Visible = v179;
    u21.Layout = v168 and "Split" or (v167 and "Row" or "None");
    local v180;

    if v167 then
        if p166.X > p166.Y then
            v180 = math.min(p166.X, p166.Y) < 600;
        else
            v180 = false;
        end;
    else
        v180 = v167;
    end;

    u21.Sideways = v180;
    u21.TouchOn = v167;
    local v181;

    if u23 == nil then
        v181 = false;
    else
        v181 = u21.TouchOn == true;
    end;

    u25 = v181;

    return v169;
end;

local function tallLanes(p182, p183) -- Line: 1410
    -- upvalues: GuiService (copy), u21 (copy)
    local TopbarInset = GuiService.TopbarInset;
    local AbsolutePosition = u21.gui.AbsolutePosition;
    local v184 = TopbarInset.Max.Y - AbsolutePosition.Y - GuiService:GetGuiInset().Y;

    if TopbarInset.Height <= 0 or v184 <= 0 then
        return p183, 0, 6;
    end;

    local v185 = AbsolutePosition.X + (p182.X - p183) / 2;
    local math_max_ret = math.max(0, TopbarInset.Min.X + 4 - v185);
    local math_ceil_ret = math.ceil(math_max_ret);
    local math_max_ret2 = math.max(0, v185 + p183 - TopbarInset.Max.X);
    local math_ceil_ret2 = math.ceil(math_max_ret2);
    local math_max_ret3 = math.max(math_ceil_ret, math_ceil_ret2);

    if p183 - math_max_ret3 * 2 >= 240 then
        return p183 - math_max_ret3 * 2, 0, 6;
    end;

    if p183 - math_ceil_ret - math_ceil_ret2 >= 200 then
        return p183 - math_ceil_ret - math_ceil_ret2, (math_ceil_ret - math_ceil_ret2) / 2, 6;
    end;

    return p183, 0, v184 + 2;
end;

function u21.rowLanes(p186) -- Line: 1430
    -- upvalues: GuiService (copy), u21 (copy), NoteFit (copy)
    local TopbarInset = GuiService.TopbarInset;
    local AbsolutePosition = u21.gui.AbsolutePosition;
    local v187 = TopbarInset.Max.Y - AbsolutePosition.Y - GuiService:GetGuiInset().Y;
    local v188;

    if TopbarInset.Height > 0 then
        v188 = v187 > 0;
    else
        v188 = false;
    end;

    local v189;

    if v188 then
        v189 = TopbarInset.Min.X;
    else
        v189 = nil;
    end;

    local v190;

    if v188 then
        v190 = TopbarInset.Max.X;
    else
        v190 = nil;
    end;

    local v191, v192, v193 = NoteFit.RowLanes(p186.X, AbsolutePosition.X, v189, v190);

    if v193 and v188 then
        return v191, v192, math.ceil(v187) + 2;
    end;

    return v191, v192, 6;
end;

local function growTop(p194) -- Line: 1440
    -- upvalues: GuiService (copy), u21 (copy)
    local TopbarInset = GuiService.TopbarInset;
    local v195 = TopbarInset.Max.Y - u21.gui.AbsolutePosition.Y - GuiService:GetGuiInset().Y;

    if TopbarInset.Height <= 0 or v195 <= 0 then
        local Y = GuiService:GetGuiInset().Y;
        v195 = math.max(0, Y);
    end;

    local v196 = math.ceil(v195) + 8;
    local success, result = pcall(function() -- Line: 1447
        -- upvalues: GuiService (ref)
        return GuiService:IsTenFootInterface();
    end);

    if success and result then
        local math_floor_ret = math.floor(p194.Y * 0.05);
        v196 = math.max(v196, math_floor_ret);
    end;

    return v196;
end;

local function sizeNotes() -- Line: 1470
    -- upvalues: u21 (copy), NoteFit (copy), u24 (copy), LaneLook (copy), u22 (copy)
    local NoteBase = u21.NoteBase;

    if not (NoteBase and u21.highway) then
        return false;
    end;

    local v197 = u21.highway.AbsoluteSize.X / 4;
    local v198 = NoteFit.Size(NoteBase, u24.NoteScale, v197);
    local v199 = u21.RingLayout or 54;
    local v200 = NoteFit.Size(v199, u24.NoteScale, v197);
    local v201 = u21.RingBase ~= v200;
    u21.RingBase = v200;
    local v202, v203 = LaneLook.Extent(u24.Style, v200, v197);
    u21.RingX = v202;
    u21.RingY = v203;
    local math_floor_ret = math.floor((u24.Compact and 13 or 15) * v200 / v199 + 0.5);
    local math_clamp_ret = math.clamp(math_floor_ret, 9, 100);

    for _, v in u21.Receptors do
        LaneLook.Fit(v, v200, v197);
        v.Key.TextSize = math_clamp_ret;
        v.Key.Size = UDim2.fromOffset(math.max(44, v200), (math.max(18, math_clamp_ret + 3)));
    end;

    local math_floor_ret2 = math.floor(u21.TrailBase * v198 / NoteBase + 0.5);
    local math_max_ret = math.max(2, math_floor_ret2);
    local math_min_ret = math.min(v198, math_max_ret);

    if u24.Style == "Pill" then
        local v204 = LaneLook.Extent("Pill", v198, v197) * 0.42;
        local math_floor_ret3 = math.floor(v204);
        math_min_ret = math.max(math_min_ret, math_floor_ret3);
    end;

    for _, v in u22 do
        for _, v2 in v.Shapes do
            LaneLook.Fit(v2, v198, v197);
        end;

        v.TrailW = math_min_ret;
    end;

    u21.NoteSize = v198;
    u21.TrailW = math_min_ret;
    local math_floor_ret3 = math.floor(v198 * 0.8);
    local math_max_ret2 = math.max(3, math_floor_ret3);

    for _, v in u21.Expr do
        v.Target.Size = UDim2.fromOffset(math_max_ret2, math_max_ret2);
        local Arrow = v.Arrow;
        local math_floor_ret4 = math.floor(math_max_ret2 * 0.6);
        Arrow.TextSize = math.max(1, math_floor_ret4);
    end;

    return v201;
end;

local function receptorEdge(p205) -- Line: 1512
    -- upvalues: LaneLook (copy), u24 (copy), u14 (ref), u21 (copy)
    local v206 = LaneLook.Edge(u24.Style, p205, u14 < 0) * (u21.RingBase or 54) + 3 + 0.5;

    return math.floor(v206);
end;

local function setRoomHeight(p207) -- Line: 1517
    -- upvalues: u21 (copy)
    u21.UpH = p207;
    local Size = u21.highway.Size;
    local math_floor_ret = math.floor(p207 + 0.5);

    if Size.Y.Scale ~= 0 or Size.Y.Offset ~= math_floor_ret then
        u21.highway.Size = UDim2.new(Size.X.Scale, Size.X.Offset, 0, math_floor_ret);
    end;
end;

function u21.holdTop() -- Line: 1532
    -- upvalues: u21 (copy)
    local AbsoluteSize = u21.gui.AbsoluteSize;
    local Hold = u21.NB.Hold;
    local Held = u21.Held;
    local v208 = AbsoluteSize.X .. "x" .. AbsoluteSize.Y;
    local Attribute = u21.gui:GetAttribute("RoomTop");
    local v209;

    if u21.gui:GetAttribute("Room") == true then
        v209 = u21.gui:GetAttribute("RoomBottom");
    else
        v209 = nil;
    end;

    u21.Held = Hold(Held, v208, Attribute, v209, os.clock());

    return u21.Held;
end;

local function roomHeight() -- Line: 1538
    -- upvalues: u21 (copy)
    local UpGrow = u21.UpGrow;
    local RefH = u21.RefH;

    if u21.NB.On and (UpGrow and RefH) then
        local v210 = u21.Held and u21.Held.Low;
        local Height = u21.NB.Height;
        local v211 = {
            Gap = 6,
            Floor = 0.4,
            Grow = UpGrow,
            Ref = RefH,
            GuiH = u21.gui.AbsoluteSize.Y
        };

        if v210 then
            v210 = v210 - u21.gui.AbsolutePosition.Y;
        end;

        v211.Low = v210;

        return Height(v211);
    end;

    if not (UpGrow and (RefH and u21.gui:GetAttribute("Room") == true)) then
        return UpGrow;
    end;

    local v212;

    if u21.gui:GetAttribute("RoomOld") == true then
        v212 = math.min(UpGrow, RefH);
    else
        v212 = UpGrow;
    end;

    local Attribute = u21.gui:GetAttribute("RoomBottom");
    local Y = u21.gui.AbsoluteSize.Y;

    if type(Attribute) == "number" and Y > 1 then
        local math_floor_ret = math.floor(Y - 8 - (Attribute - u21.gui.AbsolutePosition.Y) - 6);
        v212 = math.min(v212, math_floor_ret);
    end;

    local math_floor_ret = math.floor(Y * 0.4);
    local math_min_ret = math.min(RefH, math_floor_ret);

    return math.clamp(v212, math_min_ret, UpGrow);
end;

local function applyLayout() -- Line: 1560
    -- upvalues: u21 (copy), applyTouchLayout (copy), u24 (copy), tallLanes (copy), Settings (copy), growTop (copy), roomHeight (copy), sizeNotes (copy), placeHitLine (copy), u114 (ref), u1 (copy)
    if not u21.highway then
        return;
    end;

    local v213;

    if u21.gui then
        v213 = u21.gui.AbsoluteSize;
    else
        v213 = Vector2.zero;
    end;

    if v213.X < 10 or v213.Y < 10 then
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            v213 = workspace_CurrentCamera.ViewportSize;
        else
            v213 = Vector2.new(1280, 720);
        end;
    end;

    local v214 = applyTouchLayout(v213);
    local v215 = u24.LaneWidth * (u21.Layout ~= "Row" and 1 or u24.Spacing);
    local Compact = u24.Compact;
    u21.highway.Size = UDim2.new(math.min(0.95, (Compact and 0.34 or 0.42) * v215), 0, Compact and 0.5 or 0.66, 0);
    local X = v213.X;
    local math_floor_ret = math.floor((Compact and 260 or 300) * v215);
    local v216 = math.max(200, X) * 0.95;
    local math_floor_ret2 = math.floor(v216);
    local math_min_ret = math.min(math_floor_ret, math_floor_ret2);
    local math_floor_ret3 = math.floor((Compact and 480 or 620) * v215);

    if v214 then
        math_min_ret = math.min(math_min_ret, v214);
        math_floor_ret3 = math.min(math_floor_ret3, v214);
    end;

    local v217 = Compact and 220 or 260;
    local v218 = Compact and 640 or 900;
    local v219 = Compact and 44 or 54;
    local v220 = Compact and 38 or 46;
    local v221 = false;
    local v222 = 0;

    if u21.Layout == "Row" and math.min(v213.X, v213.Y) < 600 then
        local v223;

        if v213.X < v213.Y then
            v223 = v213.X - 12;
        else
            v223 = math.min(v213.X * 0.8, 760);
        end;

        math_min_ret = math.floor(v223);
        u21.highway.Size = UDim2.new(0, math_min_ret, v213.X < v213.Y and 0.7 or 0.66, 0);
        local math_clamp_ret = math.clamp(math_min_ret / 4 * 0.66, v219, 88);
        v219 = math.floor(math_clamp_ret);
        local math_max_ret = math.max(v220, v219 * 0.86);
        v220 = math.floor(math_max_ret);

        if u21.Sideways then
            v219 = math.min(v219, 60);
            math_floor_ret3 = math_min_ret;
            v220 = 40;
        else
            math_floor_ret3 = math_min_ret;
        end;
    elseif v214 and math.min(v213.X, v213.Y) < 600 then
        local v224;
        math_min_ret, v222, v224 = tallLanes(v213, (math.min(v214, 460)));
        v220 = math.min(v220, 40);
        local math_floor_ret4 = math.floor(math_min_ret / 4 * 0.86);
        v219 = math.min(v219, math_floor_ret4);
        u21.highway.Size = UDim2.new(0, math_min_ret, 1, -8 - v224);
        math_floor_ret3 = math_min_ret;
        v221 = true;
    end;

    local Y = u21.highway.Size.Y;
    local math_floor_ret4 = math.floor(Y.Scale * v213.Y + Y.Offset + 0.5);
    local math_clamp_ret = math.clamp(math_floor_ret4, v217, v218);
    local v225 = false;
    local X2 = u21.highway.Size.X;
    local v226 = X2.Scale * v213.X + X2.Offset;
    local math_max_ret = math.max(math_min_ret, math_floor_ret3);
    local math_clamp_ret2 = math.clamp(v226, math_min_ret, math_max_ret);
    local math_min_ret2 = math.min(v213.X / 1280, v213.Y / 720);
    local math_clamp_ret3 = math.clamp(math_min_ret2, 0.8, 1.5);
    local v227 = ((v213.X - math_clamp_ret2) / 2 - 16) / math_clamp_ret3 >= 240;
    local v228 = Settings.Get() or {};
    local v229 = tonumber(v228.NoteSpeed) or 1.5;
    local math_max_ret2 = math.max(0.5, v229);
    local math_floor_ret5 = math.floor(math_clamp_ret + math_clamp_ret * 0.86 / 1.6 * (math_max_ret2 * 3.2 - 1.6));

    if v227 and not (v221 or (Compact or math.min(v213.X, v213.Y) < 600)) then
        local v230 = math.floor(v213.Y) - 8 - growTop(v213);
        local math_floor_ret6 = math.floor(math_clamp_ret * 1.6);
        local math_min_ret3 = math.min(v230, math_floor_ret6, math_floor_ret5);

        if math_clamp_ret + 40 <= math_min_ret3 then
            u21.highway.Size = UDim2.new(u21.highway.Size.X.Scale, u21.highway.Size.X.Offset, 0, math_min_ret3);
            v218 = math.max(v218, math_min_ret3);
            v225 = true;
        end;
    end;

    local v231;

    if u21.Layout == "Split" or v213.X < v213.Y then
        v231 = false;
    else
        v231 = math.min(v213.X, v213.Y) < 600;
    end;

    if v231 then
        local v232;

        if u21.Layout == "Row" then
            math_floor_ret3, v222, v232 = u21.rowLanes(v213);
        else
            local math_min_ret3 = math.min(math_clamp_ret2, v213.X * 0.5);
            math_floor_ret3, v222, v232 = tallLanes(v213, (math.floor(math_min_ret3)));
        end;

        u21.highway.Size = UDim2.new(0, math_floor_ret3, 1, -8 - v232);
        local v233 = math.floor(v213.Y) - 8 - v232;
        v217 = math.min(v217, v233);
        local math_floor_ret6 = math.floor(v213.Y);
        v218 = math.max(v218, math_floor_ret6);
        local math_floor_ret7 = math.floor(math_floor_ret3 / 4 * 0.86);
        v219 = math.min(v219, math_floor_ret7);
        v220 = math.min(v220, 40);
        math_min_ret = math_floor_ret3;
        v225 = true;
    end;

    u21.ToTop = v221 or v231;
    local v234 = nil;
    local Top = u21.holdTop().Top;
    local v235;

    if u21.Layout == "Split" or (Compact or (u24.Reverse or (v213.X >= v213.Y or (math.min(v213.X, v213.Y) >= 600 or type(Top) ~= "number")))) then
        v235 = v234;
    else
        local v236 = math.ceil(Top - u21.gui.AbsolutePosition.Y) + 6;
        local v237 = math.floor(v213.Y) - 8 - v236;
        v235 = math.min(v237, math_floor_ret5);

        if math_clamp_ret + 40 <= v235 then
            v218 = math.max(v218, v235);
        else
            v235 = v234;
        end;
    end;

    u21.UpGrow = v235;
    u21.RefH = math_clamp_ret;

    if v235 then
        local v238 = roomHeight();
        u21.UpH = v238;
        local Size = u21.highway.Size;
        local math_floor_ret6 = math.floor(v238 + 0.5);

        if Size.Y.Scale ~= 0 or Size.Y.Offset ~= math_floor_ret6 then
            u21.highway.Size = UDim2.new(Size.X.Scale, Size.X.Offset, 0, math_floor_ret6);
        end;
    else
        u21.UpH = nil;
    end;

    local v239;

    if v235 then
        v239 = math_clamp_ret;
    else
        v239 = nil;
    end;

    u21.gui:SetAttribute("RoomH", v239);
    local v240;

    if u21.Layout == "Row" and (v225 or v235) then
        v240 = (u21.PadRowH or 0.45) * math_clamp_ret;
    else
        v240 = nil;
    end;

    u21.PadPx = v240;
    u21.RefH = math_clamp_ret;
    u21.gui:SetAttribute("Low", v231);
    u21.gui:SetAttribute("TopFree", v225);

    if v222 ~= u21.HighX then
        u21.HighX = v222;
        u21.highway.Position = UDim2.new(0.5, v222, 1, -8 + (u21.DuckDrop or 0));
    end;

    local v241;

    if v221 then
        v241 = u21.PadTop;
    else
        v241 = nil;
    end;

    u21.gui:SetAttribute("PadTop", v241);
    u21.gui:SetAttribute("Tall", v221);
    u21.sizeLimit.MinSize = Vector2.new(math_min_ret, v217);
    u21.sizeLimit.MaxSize = Vector2.new(math.max(math_min_ret, math_floor_ret3), v218);
    u21.RingLayout = v219;

    for _, v in u21.Receptors do
        v.Key.Visible = u24.Labels;
    end;

    u21.NoteBase = v220;
    local math_floor_ret6 = math.floor(v220 * 0.34);
    u21.TrailBase = math.max(Compact and 13 or 16, math_floor_ret6);
    sizeNotes();

    for _, v in u21.Expr do
        v.Tag.TextSize = Compact and 11 or 13;
    end;

    u21.AccSize = Compact and 17 or 20;
    u21.section.TextSize = Compact and 13 or 15;
    u21.fbWord.TextSize = Compact and 19 or 22;
    u21.fbWordMax.MaxTextSize = u21.fbWord.TextSize;
    u21.fbCenter.TextSize = Compact and 19 or 22;
    u21.fbMs.TextSize = Compact and 17 or 20;
    u21.FbTier = Compact and 14 or 16;
    placeHitLine(u21.highway.AbsoluteSize.Y);
    u21.combo.TextSize = Compact and 21 or 26;
    u21.mile.TextSize = Compact and 24 or 30;
    u21.rest.TextSize = Compact and 18 or 22;
    u21.warnTitle.TextSize = Compact and 19 or 22;

    if u114 then
        return;
    end;

    u114 = true;
    task.defer(function() -- Line: 1052
        -- upvalues: u114 (ref), u1 (ref)
        u114 = false;
        u1.LayoutChanged:Fire();
    end);
end;

function u21.applyStyle() -- Line: 1715
    -- upvalues: u21 (copy), u24 (copy), LaneLook (copy), u22 (copy), u23 (ref)
    if not u21.highway or u21.StyleOn == u24.Style then
        return;
    end;

    u21.StyleOn = u24.Style;

    for _, v in { u21.Receptors, u21.Card.Caps } do
        for _, v2 in v do
            LaneLook.Dress(v2, u24.Style);
        end;
    end;

    for _, v in u21.Split do
        LaneLook.Dress(v.Shape, u24.Style);
    end;

    for _, v in u22 do
        local v242 = u23 and v.Note and u23.Chart.Notes[v.Note];

        if v242 then
            LaneLook.Dress(v.Shapes[v242.Lane], u24.Style, u24.Gloss);
        end;
    end;
end;

function u21.dress(p243, p244) -- Line: 1738
    -- upvalues: LaneLook (copy), u24 (copy), BodyColor (copy), Color (copy), LineColor (copy), LineFade (copy)
    LaneLook.Dress(p243, u24.Style, u24.Gloss);

    if p243.Color ~= u24.Notes[p244.Lane] then
        BodyColor(p243, u24.Notes[p244.Lane]);
    end;

    local v245 = u24.Skin and u24.Skin.Lines[p244.Lane];
    local v246;

    if p244.Acc then
        v246 = u24.Skin and u24.Skin.Accent or Color.Cream;
    else
        v246 = v245 or Color.Cream;
    end;

    if p243.LineCol ~= v246 then
        LineColor(p243, v246);
    end;

    LineFade(p243, (p244.Acc or v245) and 0 or 1);
end;

local function applyColors() -- Line: 1752
    -- upvalues: u21 (copy), u23 (ref), table_clone_ret (ref), Color (copy), LineColor (copy), u22 (copy), BodyColor (copy), u24 (copy), LaneLook (copy), u26 (copy), paintInput (copy), Judgement (ref), UITheme (copy)
    if not u21.highway then
        return;
    end;

    for i, v in u21.Lanes do
        local v247;

        if u23 and u23.SoloOn then
            v247 = table_clone_ret[i]:Lerp(Color.BrassBright, 0.35);
        else
            v247 = table_clone_ret[i];
        end;

        v.BackgroundColor3 = v247;
    end;

    for i, v in u21.Receptors do
        LineColor(v, table_clone_ret[i]);
    end;

    for _, v in u22 do
        local v248 = v;

        for i, v2 in v.Shapes do
            BodyColor(v2, u24.Notes[i]);
        end;

        local v249 = u23 and v248.Note and u23.Chart.Notes[v248.Note];

        if v249 then
            u21.dress(v248.Shapes[v249.Lane], v249);
            v248.Trail.BackgroundColor3 = table_clone_ret[v249.Lane];
        end;
    end;

    u21.hitLine.BackgroundColor3 = u24.Hit;
    local v250 = u24.Skin and LaneLook.TrimOf(u24.Skin);

    if v250 and not u21.edgeGrad then
        u21.edgeGrad = Instance.new("UIGradient");
        u21.edgeGrad.Parent = u21.edge;
    end;

    if u21.edgeGrad then
        u21.edgeGrad.Enabled = v250 ~= nil;
        u21.edgeGrad.Rotation = 35;

        if v250 then
            u21.edgeGrad.Color = v250;
        end;
    end;

    u26.EdgeDirty = true;

    for _, v in u21.Expr do
        v.Lane = nil;
    end;

    for i, v in u21.Split do
        v.Stroke.Color = table_clone_ret[i];
        BodyColor(v.Shape, table_clone_ret[i]);
        v.Down = nil;
    end;

    for i in u21.InRow do
        paintInput(i);
    end;

    local v251 = Judgement.Perfect or (UITheme.Judgement.Perfect or Color.Cream);

    for i = 1, 4 do
        u21.Rings[i].Stroke.Color = v251;
        local _ = i;

        for _, v in u21.Sparks[i] do
            v.BackgroundColor3 = v251;
        end;
    end;
end;

local function applyOpacity() -- Line: 1811
    -- upvalues: u21 (copy), u24 (copy), panelFade (copy), u26 (copy), u23 (ref)
    if not u21.highway then
        return;
    end;

    u21.highway.BackgroundTransparency = 1 - u24.Opacity;
    u21.FadeAt = nil;
    local math_clamp_ret = math.clamp((1 - u24.Opacity) / 0.18, 0, 1);

    if math_clamp_ret ~= u21.fadeScale then
        u21.fadeScale = math_clamp_ret;
        u21.grad.Transparency = panelFade(math_clamp_ret);
    end;

    u21.tint.BackgroundTransparency = math.clamp(1 - 0.55 * u24.Opacity / 0.8200000000000001, 0, 1);

    for i, v in u21.Lanes do
        if u26.LaneAt[i] < 0 then
            local v252 = not u24.Skin and 0.93 or u24.Skin.Strip[i];

            if u23 and u23.SoloOn then
                v252 = math.min(v252, 0.86);
            end;

            v.BackgroundTransparency = math.clamp(1 - (1 - v252) * u24.Opacity / 0.8200000000000001, 0, 1);
        end;
    end;
end;

Settings.Changed:Connect(function() -- Line: 1833
    -- upvalues: readSettings (copy), u21 (copy), applyLayout (copy), applyColors (copy), applyOpacity (copy)
    readSettings();
    u21.applyStyle();
    applyLayout();
    applyColors();
    applyOpacity();
end);
State.ProfileChanged:Connect(function(p253) -- Line: 1841
    -- upvalues: u24 (copy), readSettings (copy), applyColors (copy), applyOpacity (copy)
    local v254;

    if type(p253) == "table" then
        v254 = p253.Equipped;
    else
        v254 = false;
    end;

    if v254 and v254.Lane ~= u24.SkinId then
        readSettings();
        applyColors();
        applyOpacity();
    end;
end);

function u21.drawSkin(p255) -- Line: 1852
    -- upvalues: u24 (copy), u21 (copy), Shared (copy), LineColor (copy), table_clone_ret (ref), u23 (ref), Color (copy), BodyColor (copy), u22 (copy)
    if not (u24.Motion and u21.edgeGrad) or p255 - (u21.SkinAt or 0) < (u24.Particles and 0.05 or 0.1) then
        return;
    end;

    u21.SkinAt = p255;
    local LaneLooks = require(Shared.LaneLooks);

    if u24.Skin.Effect == "Shine" then
        u21.Shine = u21.Shine or {};
        LaneLooks.Move(u24.Skin, p255, u21.Shine);

        for i, v in u21.Receptors do
            LineColor(v, u21.Shine[i]);
        end;

        u21.edgeGrad.Offset = Vector2.new(-1 + 2 * (p255 / LaneLooks.SWEEP % 1), 0);

        return;
    end;

    LaneLooks.Move(u24.Skin, p255, table_clone_ret);

    for i, v in u21.Receptors do
        LineColor(v, table_clone_ret[i]);
        local v256 = u21.Lanes[i];
        local v257;

        if u23 and u23.SoloOn then
            v257 = table_clone_ret[i]:Lerp(Color.BrassBright, 0.35);
        else
            v257 = table_clone_ret[i];
        end;

        v256.BackgroundColor3 = v257;
        local v258 = u21.Split[i];

        if u21.Layout == "Split" and not v258.Down then
            v258.Stroke.Color = table_clone_ret[i];
            BodyColor(v258.Shape, table_clone_ret[i]);
        end;

        if u21.InRowOn then
            u21.paintInput(i);
        end;
    end;

    for _, v in u22 do
        local v259 = v.Note and u23.Chart.Notes[v.Note];

        if v259 then
            BodyColor(v.Shapes[v259.Lane], table_clone_ret[v259.Lane]);
            v.Trail.BackgroundColor3 = table_clone_ret[v259.Lane];
        end;
    end;

    u21.edgeGrad.Rotation = p255 * 40 % 360;
end;

Input.DeviceChanged:Connect(function() -- Line: 1891
    -- upvalues: u21 (copy), applyLayout (copy), u23 (ref), Input (copy)
    if not u21.gui then
        return;
    end;

    applyLayout();

    if u23 then
        for i = 1, 4 do
            u21.Receptors[i].Key.Text = Input.KeyLabel("Rhythm", i);
            local _ = i;
        end;
    end;
end);

local function drawPads() -- Line: 1905
    -- upvalues: u21 (copy), Input (copy), paintInput (copy), table_clone_ret (ref), Color (copy), BodyColor (copy)
    if u21.InRowOn then
        for i, v in u21.InRow do
            local v260 = Input.IsDown("Rhythm", i);

            if v.Lit ~= v260 then
                v.Lit = v260;
                paintInput(i);
            end;
        end;

        return;
    end;

    if u21.Layout ~= "Split" then
        return;
    end;

    for i, v in u21.Split do
        local v261 = Input.IsDown("Rhythm", i);

        if v.Down ~= v261 then
            v.Down = v261;
            local v262;

            if v261 then
                v262 = table_clone_ret[i];
            else
                v262 = Color.Charcoal;
            end;

            v.Pad.BackgroundColor3 = v262;
            v.Pad.BackgroundTransparency = v261 and 0.35 or 0.3;
            v.Stroke.Thickness = v261 and 4 or 2.5;
            v.Stroke.Transparency = v261 and 0 or 0.1;
            local v263;

            if v261 then
                v263 = Color.Cream;
            else
                v263 = table_clone_ret[i];
            end;

            BodyColor(v.Shape, v263);
        end;
    end;
end;

local function laneX(p264) -- Line: 1932
    return (p264 - 0.5) / 4;
end;

local u265 = {
    [1] = {
        From = 1.5,
        Pop = 0.24,
        Over = 2.2,
        Turn = 9,
        Rest = 3,
        Shine = true,
        Stars = true
    },
    [2] = {
        From = 1.28,
        Pop = 0.18,
        Over = 1.5,
        Turn = 6,
        Rest = 2.5
    },
    [3] = {
        From = 1.16,
        Pop = 0.15,
        Over = 1,
        Turn = 4,
        Rest = 2
    },
    [4] = {
        From = 1.08,
        Pop = 0.12,
        Over = 0,
        Turn = 4,
        Rest = 3
    },
    [5] = {
        From = 0.9,
        Pop = 0.12,
        Over = 0,
        Turn = 3,
        Rest = 2,
        Shake = 7
    },
    Shout = {
        From = 1.65,
        Pop = 0.28,
        Over = 2.6,
        Turn = 13,
        Rest = 4,
        Shine = true,
        Stars = true
    }
};
local u266 = {};

local function shineOf(p267) -- Line: 1957
    -- upvalues: u266 (copy)
    local v268 = p267:ToHex();
    local v269 = u266[v268];

    if not v269 then
        local Color3_new_ret = Color3.new(1, 1, 1);
        v269 = ColorSequence.new({
            ColorSequenceKeypoint.new(0, p267),
            ColorSequenceKeypoint.new(0.38, p267),
            ColorSequenceKeypoint.new(0.5, Color3_new_ret),
            ColorSequenceKeypoint.new(0.62, p267),
            ColorSequenceKeypoint.new(1, p267)
        });
        u266[v268] = v269;
    end;

    return v269;
end;

local function readoutOn(p270, p271, p272, p273) -- Line: 1972
    -- upvalues: u265 (copy), u26 (copy), u24 (copy), u21 (copy), shineOf (copy), Color (copy)
    local v274 = u265[p271] or u265[5];
    u26.JudgeAt = p270;
    u26.JudgeStyle = v274;
    u26.JudgeSide = -(u26.JudgeSide or 1);
    local math_random_ret = math.random();
    u26.JudgeTurn = u26.JudgeSide * v274.Turn * (0.6 + 0.4 * math_random_ret);
    u26.JudgeRest = -u26.JudgeSide * v274.Rest * (0.35 + 0.65 * math.random());
    u26.JudgePop = not u24.Motion and -1 or p270;

    if not u24.Motion then
        u21.fbScale.Scale = 1;
        u21.fb.Rotation = 0;
        u21.fb.Position = u21.fbHome or u21.fb.Position;
    end;

    for _, v in u21.fbLabels do
        v.TextTransparency = 0;
        v.UIStroke.Transparency = 0;
    end;

    for i, v in u21.fbShine do
        if v.Enabled then
            v.Enabled = false;

            if i ~= p272 and u26.ShineColor then
                i.TextColor3 = u26.ShineColor;
            end;
        end;
    end;

    u26.ShineAt = -1;
    u26.ShineLabel = nil;
    u26.ShineColor = nil;

    if v274.Shine and (u24.Flash and (p272 and p273)) then
        local v275 = u21.fbShine[p272];
        v275.Color = shineOf(p273);
        v275.Offset = Vector2.new(-1, 0);
        v275.Enabled = true;
        p272.TextColor3 = Color3.new(1, 1, 1);
        u26.ShineAt = p270;
        u26.ShineLabel = p272;
        u26.ShineColor = p273;
    end;

    local v276 = v274.Stars and u24.Motion and u24.Particles;
    u26.StarAt = not v276 and -1 or p270;

    for i, v in u21.fbStars do
        v.Visible = false;

        if v276 then
            v.TextColor3 = p273 or Color.Cream;
            u26.StarDir[i] = (i - 2.5) / 1.5 + (math.random() - 0.5) * 0.3;
        end;
    end;
end;

local function showJudgement(p277, p278, p279) -- Line: 2022
    -- upvalues: u21 (copy), readoutOn (copy), u1 (copy)
    u21.fbCenter.Text = string.upper(p277);
    u21.fbCenter.TextColor3 = p278;
    u21.fbCenter.Visible = true;
    u21.fbWord.Visible = false;
    u21.fbMs.Visible = false;
    readoutOn(os.clock(), p279 or 5, u21.fbCenter, p278);
    local Readout = u1.Readout;
    Readout.Shown = Readout.Shown + 1;
    u1.Readout.Last = u21.fbCenter.Text;
    u1.Readout.Counts[u21.fbCenter.Text] = (u1.Readout.Counts[u21.fbCenter.Text] or 0) + 1;
end;

local function showTiming(p280, p281) -- Line: 2041
    -- upvalues: Timing (copy), Judgement (ref), UITheme (copy), Color (copy), u21 (copy), readoutOn (copy), u1 (copy)
    local v282 = p281 < 0 and "EARLY" or "LATE";
    local v283;

    if p280 == nil then
        v283 = v282 .. " MISS";
    else
        v283 = string.upper(Timing.Label(p280, p281));
    end;

    local v284 = Timing.Label(p280, p281);
    local v285 = Judgement[v284] or (UITheme.Judgement[v284] or Color.Cream);
    u21.fbWord.Text = v283;
    u21.fbWord.TextColor3 = v285;
    local v286 = (p280 == nil or p280 == 1) and "" or string.format("  <font size=\"%d\">%s</font>", u21.FbTier or 16, v282);
    u21.fbMs.Text = string.format("%+d ms%s", p281, v286);
    u21.fbMs.TextColor3 = v285;
    u21.fbWord.Visible = true;
    u21.fbMs.Visible = true;
    u21.fbCenter.Visible = false;
    readoutOn(os.clock(), p280 or 5, u21.fbWord, v285);
    local Readout = u1.Readout;
    Readout.Shown = Readout.Shown + 1;
    u1.Readout.Last = v283 .. " " .. string.format("%+d ms", p281);
    u1.Readout.Counts[v283] = (u1.Readout.Counts[v283] or 0) + 1;
end;

local function setSolo(p287) -- Line: 2061
    -- upvalues: u23 (ref), u21 (copy), table_clone_ret (ref), Color (copy), u24 (copy), paintInput (copy), u26 (copy)
    if p287 then
        local v288;

        if u23 == nil then
            v288 = false;
        else
            v288 = u23.Featured;
        end;

        p287 = not v288;
    end;

    if not u23 or u23.SoloOn == p287 then
        return;
    end;

    u23.SoloOn = p287;
    local tag = u21.tag;
    local v289;

    if p287 then
        v289 = u21.gui:GetAttribute("Notice") ~= true;
    else
        v289 = p287;
    end;

    tag.Visible = v289;
    u21.tint.Visible = p287;

    for i, v in u21.Lanes do
        local v290;

        if u23 and u23.SoloOn then
            v290 = table_clone_ret[i]:Lerp(Color.BrassBright, 0.35);
        else
            v290 = table_clone_ret[i];
        end;

        v.BackgroundColor3 = v290;
        local v291 = not u24.Skin and 0.93 or u24.Skin.Strip[i];

        if u23 and u23.SoloOn then
            v291 = math.min(v291, 0.86);
        end;

        v.BackgroundTransparency = math.clamp(1 - (1 - v291) * u24.Opacity / 0.8200000000000001, 0, 1);
    end;

    for i in u21.InRow do
        paintInput(i);
    end;

    if p287 then
        u26.SoloAt = os.clock();
        u21.tagScale.Scale = u24.Motion and 1.35 or 1;
    end;

    u26.EdgeDirty = true;
end;

local function marker(p292) -- Line: 2084
    -- upvalues: u21 (copy)
    local v293 = u21.Markers[p292];

    if not v293 then
        local prog = u21.prog;
        v293 = Instance.new("Frame");
        v293.Name = "Marker";
        v293.BorderSizePixel = 0;
        v293.ZIndex = 12;
        v293.Parent = prog;
        u21.Markers[p292] = v293;
    end;

    v293.Visible = true;

    return v293;
end;

local u294 = {};

local function placePoint(p295) -- Line: 2098
    -- upvalues: u21 (copy)
    local X = u21.prog.AbsoluteSize.X;
    local v296 = p295.F * X;
    local Half = p295.Half;
    local math_max_ret = math.max(p295.Half, X - p295.Half);
    local math_clamp_ret = math.clamp(v296, Half, math_max_ret);
    p295.M.Position = UDim2.new(p295.F, math.floor(math_clamp_ret - v296 + 0.5), 0.5, 0);
end;

local function buildMarkers(p297, p298, p299, p300, p301) -- Line: 2105
    -- upvalues: u294 (copy), u21 (copy), Color (copy)
    local SecPerBeat = p297.SecPerBeat;
    local math_max_ret = math.max(0.001, p297.EndBeat * SecPerBeat);
    local u302 = 0;
    table.clear(u294);

    if not u21.progSized then
        u21.progSized = u21.prog:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 2111
            -- upvalues: u294 (ref), u21 (ref)
            for _, v in u294 do
                local X = u21.prog.AbsoluteSize.X;
                local v303 = v.F * X;
                local Half = v.Half;
                local math_max_ret2 = math.max(v.Half, X - v.Half);
                local math_clamp_ret = math.clamp(v303, Half, math_max_ret2);
                v.M.Position = UDim2.new(v.F, math.floor(math_clamp_ret - v303 + 0.5), 0.5, 0);
            end;
        end);
    end;

    local function seg(p304, p305, p306, p307, p308) -- Line: 2117
        -- upvalues: u302 (ref), u21 (ref), math_max_ret (copy)
        u302 = u302 + 1;
        local v309 = u302;
        local v310 = u21.Markers[v309];

        if not v310 then
            local prog = u21.prog;
            v310 = Instance.new("Frame");
            v310.Name = "Marker";
            v310.BorderSizePixel = 0;
            v310.ZIndex = 12;
            v310.Parent = prog;
            u21.Markers[v309] = v310;
        end;

        v310.Visible = true;
        v310.AnchorPoint = Vector2.new(0, 0.5);
        v310.Rotation = 0;
        v310.Position = UDim2.fromScale(math.clamp(p304 / math_max_ret, 0, 1), 0.5);
        v310.Size = UDim2.fromScale(math.clamp((p305 - p304) / math_max_ret, 0, 1), 1);
        v310.BackgroundColor3 = p306;
        v310.BackgroundTransparency = p307;
        v310.ZIndex = p308;
    end;

    local function point(p311, p312, p313, p314, p315, p316) -- Line: 2128
        -- upvalues: u302 (ref), u21 (ref), math_max_ret (copy), u294 (ref)
        u302 = u302 + 1;
        local v317 = u302;
        local v318 = u21.Markers[v317];

        if not v318 then
            local prog = u21.prog;
            v318 = Instance.new("Frame");
            v318.Name = "Marker";
            v318.BorderSizePixel = 0;
            v318.ZIndex = 12;
            v318.Parent = prog;
            u21.Markers[v317] = v318;
        end;

        v318.Visible = true;
        v318.AnchorPoint = Vector2.new(0.5, 0.5);
        v318.Rotation = p315;
        v318.Size = UDim2.fromOffset(p312, p313);
        local math_rad_ret = math.rad(p315);
        local v319 = {
            M = v318,
            F = math.clamp(p311 / math_max_ret, 0, 1)
        };
        local math_cos_ret = math.cos(math_rad_ret);
        local v320 = p312 * math.abs(math_cos_ret);
        local math_sin_ret = math.sin(math_rad_ret);
        v319.Half = (v320 + p313 * math.abs(math_sin_ret)) / 2;
        table.insert(u294, v319);
        local X = u21.prog.AbsoluteSize.X;
        local v321 = v319.F * X;
        local Half = v319.Half;
        local math_max_ret2 = math.max(v319.Half, X - v319.Half);
        local math_clamp_ret = math.clamp(v321, Half, math_max_ret2);
        v319.M.Position = UDim2.new(v319.F, math.floor(math_clamp_ret - v321 + 0.5), 0.5, 0);
        v318.BackgroundColor3 = p314;
        v318.BackgroundTransparency = 0;
        v318.ZIndex = p316;
    end;

    if p299 and p300 then
        seg(p299, p300, Color.EmeraldBright, 0.25, 12);
    end;

    local v322 = nil;

    for _, v in p297.Sections do
        if v.Kind == "Solo" and not p301 then
            seg(v.StartBeat * SecPerBeat, v.EndBeat * SecPerBeat, Color.BrassDeep, 0.35, 12);
        end;

        if v.Kind == "Shout" or v.Kind == "HeadOut" and not v322 then
            v322 = v;
        end;
    end;

    for _, v in p301 and {} or (p298 or {}) do
        local v323;

        if v.Improv then
            v323 = Color.Amber;
        else
            v323 = Color.BrassBright;
        end;

        seg(v.StartT, v.EndT, v323, 0, 13);
    end;

    if v322 then
        point(v322.StartBeat * SecPerBeat, 8, 8, Color.Cream, 45, 15);
    end;

    point(math_max_ret, 8, 8, Color.BrassBright, 45, 15);

    for i = u302 + 1, #u21.Markers do
        u21.Markers[i].Visible = false;
        local _ = i;
    end;
end;

local function resetFX() -- Line: 2168
    -- upvalues: u26 (copy), BodyColor (copy), u21 (copy), Color (copy), u24 (copy)
    for i = 1, 4 do
        u26.RecAt[i] = -1;
        u26.LaneAt[i] = -1;
        u26.RingAt[i] = -1;
        u26.SparkAt[i] = -1;
        BodyColor(u21.Receptors[i], Color.CharcoalLift);
        u21.Rings[i].Frame.Visible = false;
        local _ = i;

        for _, v in u21.Sparks[i] do
            v.Visible = false;
        end;
    end;

    u26.JudgeAt = -1;
    u26.ComboAt = -1;
    u26.MileAt = -1;
    u26.EdgeAt = -1;
    u26.MissAt = -1;
    u26.SoloAt = -1;
    u26.WarnAt = -1;
    u26.JudgePop = -1;
    u26.ShineAt = -1;
    u26.StarAt = -1;
    u26.ShineLabel = nil;
    u26.ShineColor = nil;
    u26.EdgeDirty = true;
    local fbMs = u21.fbMs;
    local fbCenter = u21.fbCenter;
    u21.fbWord.Text = "";
    fbMs.Text = "";
    fbCenter.Text = "";
    u21.fbScale.Scale = 1;
    u21.fb.Rotation = 0;

    if u21.fbHome then
        u21.fb.Position = u21.fbHome;
    end;

    for _, v in u21.fbShine do
        v.Enabled = false;
    end;

    for _, v in u21.fbStars do
        v.Visible = false;
    end;

    u21.mile.Visible = false;
    u21.warn.Visible = false;
    u21.comboScale.Scale = 1;
    u21.combo.Rotation = 0;
    u21.combo.TextColor3 = Color.BrassBright;
    u21.hitLine.BackgroundColor3 = u24.Hit;
end;

local RunService = game:GetService("RunService");
local u324 = {
    Runs = 0,
    Frames = 0,
    Draws = 0,
    Notes = 0,
    Changes = 0,
    Wrong = 0,
    Moves = 0,
    Swaps = 0,
    Stale = 0,
    Examples = {}
};

local function probeWanted() -- Line: 2218
    -- upvalues: RunService (copy), Players (copy)
    local v325 = RunService:IsStudio() and Players.LocalPlayer:GetAttribute("JBS_LaneProbe") == true;

    return v325;
end;

local function probeNote(p326) -- Line: 2222
    -- upvalues: u324 (copy)
    if #u324.Examples < 20 then
        table.insert(u324.Examples, p326);
    end;
end;

local function newProbe() -- Line: 2228
    -- upvalues: u324 (copy)
    local v327 = u324;
    v327.Runs = v327.Runs + 1;

    return {
        Lane = {},
        Obj = {},
        SlotLast = {}
    };
end;

local function probeFrame(p328) -- Line: 2234
    -- upvalues: u324 (copy), u23 (ref), u22 (copy)
    local v329 = u324;
    v329.Frames = v329.Frames + 1;
    local Notes = u23.Chart.Notes;

    for i = 1, #u22 do
        local v330 = u22[i];
        local Note = v330.Note;
        local v331 = i;
        local v332 = nil;

        for i2, v in v330.Shapes do
            if v.Holder.Visible then
                local v333 = math.floor(v.Holder.Position.X.Scale * 4 + 0.0001) + 1;

                if Note then
                    local v334 = Notes[Note];
                    local v335 = u324;
                    v335.Draws = v335.Draws + 1;

                    if v333 ~= v334.Lane or i2 ~= v334.Lane then
                        local v336 = u324;
                        v336.Wrong = v336.Wrong + 1;
                        local string_format_ret = string.format("note %d (lane %d) drawn in lane %d with shape %d", Note, v334.Lane, v333, i2);

                        if #u324.Examples < 20 then
                            table.insert(u324.Examples, string_format_ret);
                        end;
                    end;

                    local v337 = p328.Lane[Note];

                    if v337 == nil then
                        p328.Lane[Note] = v333;
                        local v338 = u324;
                        v338.Notes = v338.Notes + 1;
                    elseif v337 ~= v333 then
                        local v339 = u324;
                        v339.Changes = v339.Changes + 1;
                        local string_format_ret = string.format("note %d moved from lane %d to %d at %.3f s", Note, v337, v333, v334.T);

                        if #u324.Examples < 20 then
                            table.insert(u324.Examples, string_format_ret);
                        end;
                    end;

                    local v340 = p328.Obj[Note];

                    if v340 and v340 ~= v.Holder then
                        local v341 = u324;
                        v341.Moves = v341.Moves + 1;
                    end;

                    p328.Obj[Note] = v.Holder;
                    v332 = Note;
                else
                    local v342 = u324;
                    v342.Stale = v342.Stale + 1;
                    local string_format_ret = string.format("stale shape: slot %d lane %d visible with no note", v331, i2);

                    if #u324.Examples < 20 then
                        table.insert(u324.Examples, string_format_ret);
                    end;
                end;
            end;
        end;

        local v343 = p328.SlotLast[v331];

        if v343 and (v332 and v343 ~= v332) then
            local v344 = u324;
            v344.Swaps = v344.Swaps + 1;
        end;

        p328.SlotLast[v331] = v332;
    end;
end;

function u1.ProbeStats() -- Line: 2279
    -- upvalues: RunService (copy), Players (copy), u324 (copy)
    local v345 = {};
    local v346 = RunService:IsStudio() and Players.LocalPlayer:GetAttribute("JBS_LaneProbe") == true;
    v345.On = v346;
    v345.Runs = u324.Runs;
    v345.Frames = u324.Frames;
    v345.Notes = u324.Notes;
    v345.Draws = u324.Draws;
    v345.Changes = u324.Changes;
    v345.Wrong = u324.Wrong;
    v345.Moves = u324.Moves;
    v345.Swaps = u324.Swaps;
    v345.Stale = u324.Stale;
    v345.Examples = u324.Examples;

    return v345;
end;

local function takeSlot(p347, p348) -- Line: 2290
    -- upvalues: u22 (copy), NoteFit (copy), u23 (ref), u21 (copy), BodyFade (copy), table_clone_ret (ref)
    for i = 0, #u22 - 1 do
        local v349 = NoteFit.Slot(p347, i, #u22);
        local v350 = u22[v349];

        if v350.Note == nil then
            v350.Note = p347;
            u23.SlotOf[p347] = v349;

            for i2, v in v350.Shapes do
                v.Holder.Visible = i2 == p348.Lane;
            end;

            v350.HeadGone = false;
            local v351 = v350.Shapes[p348.Lane];
            u21.dress(v351, p348);
            BodyFade(v351, 0);
            v350.BodyT = 0;
            v350.Trail.Visible = p348.Hold > 0;

            if p348.Hold > 0 then
                v350.Trail.BackgroundColor3 = table_clone_ret[p348.Lane];
            end;

            v350.Visible = true;

            return v349;
        end;

        local _ = i;
    end;

    return nil;
end;

local function releaseSlot(p352) -- Line: 2317
    -- upvalues: u23 (ref)
    if p352.Note and u23 then
        u23.SlotOf[p352.Note] = nil;
    end;

    p352.Note = nil;
    p352.Trail.Visible = false;

    for _, v in p352.Shapes do
        v.Holder.Visible = false;
    end;

    p352.Visible = false;
end;

local function takeExtra(p353) -- Line: 2330
    -- upvalues: u21 (copy), u23 (ref)
    for i = 1, 8 do
        local v354 = u21.Expr[i];

        if v354.Note == nil then
            v354.Note = p353;
            u23.XOf[p353] = i;

            return v354;
        end;

        local _ = i;
    end;

    return nil;
end;

local function releaseExtra(p355) -- Line: 2342
    -- upvalues: u23 (ref)
    if p355.Note and u23 then
        u23.XOf[p355.Note] = nil;
    end;

    p355.Note = nil;
    p355.Tag.Visible = false;
    p355.Target.Visible = false;
    p355.Link.Visible = false;
end;

local function hookTop() -- Line: 2353
    -- upvalues: u21 (copy), placeTop (copy), placeHitLine (copy), sizeNotes (copy), u114 (ref), u1 (copy)
    local u356 = {};
    u21.slot.ChildAdded:Connect(function(p357) -- Line: 2355
        -- upvalues: u356 (copy), placeTop (ref), u21 (ref), placeHitLine (ref)
        if p357:IsA("GuiObject") then
            u356[p357] = p357:GetPropertyChangedSignal("Visible"):Connect(placeTop);
        end;

        if u21.top and u21.slot then
            if not u21.highway then
                return;
            end;

            placeHitLine(u21.highway.AbsoluteSize.Y);
        end;
    end);
    u21.slot.ChildRemoved:Connect(function(p358) -- Line: 2361
        -- upvalues: u356 (copy), u21 (ref), placeHitLine (ref)
        if u356[p358] then
            u356[p358]:Disconnect();
            u356[p358] = nil;
        end;

        if u21.top and u21.slot then
            if not u21.highway then
                return;
            end;

            placeHitLine(u21.highway.AbsoluteSize.Y);
        end;
    end);
    u21.slot:GetAttributeChangedSignal("WantWidth"):Connect(placeTop);
    u21.slot:GetAttributeChangedSignal("MinWidth"):Connect(placeTop);
    u21.slot:GetAttributeChangedSignal("AtWall"):Connect(placeTop);
    u21.highway:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 2371
        -- upvalues: sizeNotes (ref), placeHitLine (ref), u21 (ref), u114 (ref), u1 (ref)
        if sizeNotes() then
            placeHitLine(u21.highway.AbsoluteSize.Y);
        end;

        if u21.top and (u21.slot and u21.highway) then
            placeHitLine(u21.highway.AbsoluteSize.Y);
        end;

        if u114 then
            return;
        end;

        u114 = true;
        task.defer(function() -- Line: 1052
            -- upvalues: u114 (ref), u1 (ref)
            u114 = false;
            u1.LayoutChanged:Fire();
        end);
    end);
end;

function u1.Begin(p359) -- Line: 2387
    -- upvalues: readSettings (copy), u21 (copy), build (copy), applyLayout (copy), u23 (ref), roomHeight (copy), hookTop (copy), u72 (ref), u73 (ref), peakOnScreen (copy), u22 (copy), addSlot (copy), Timing (copy), u18 (copy), Input (copy), u25 (ref), resetFX (copy), setSolo (copy), applyColors (copy), applyOpacity (copy), buildMarkers (copy), RunService (copy), Players (copy), newProbe (copy), restHome (copy), u1 (copy), u114 (ref)
    readSettings();

    if not u21.gui then
        build();
        u21.gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(applyLayout);
        u21.gui:GetAttributeChangedSignal("RoomTop"):Connect(applyLayout);

        local function warned() -- Line: 2398
            -- upvalues: u21 (ref)
            u21.gui:SetAttribute("Warn", u21.warn.Visible or (u21.Card.Root.Visible or nil));
        end;

        u21.warn:GetPropertyChangedSignal("Visible"):Connect(warned);
        u21.Card.Root:GetPropertyChangedSignal("Visible"):Connect(warned);
        u21.gui:GetAttributeChangedSignal("Notice"):Connect(function() -- Line: 2403
            -- upvalues: u21 (ref), u23 (ref)
            local tag = u21.tag;
            local v360;

            if u23 == nil or u23.SoloOn ~= true then
                v360 = false;
            else
                v360 = u21.gui:GetAttribute("Notice") ~= true;
            end;

            tag.Visible = v360;
        end);

        local function roomChanged() -- Line: 2406
            -- upvalues: u21 (ref), roomHeight (ref), u23 (ref)
            if not (u21.UpGrow and u21.RefH) then
                return;
            end;

            if not u21.NB.On then
                local v361 = roomHeight();

                if v361 < (u21.UpH or u21.UpGrow) or not u23 then
                    u21.UpH = v361;
                    local Size = u21.highway.Size;
                    local math_floor_ret = math.floor(v361 + 0.5);

                    if Size.Y.Scale ~= 0 or Size.Y.Offset ~= math_floor_ret then
                        u21.highway.Size = UDim2.new(Size.X.Scale, Size.X.Offset, 0, math_floor_ret);
                    end;
                end;

                return;
            end;

            u21.holdTop();
            local v362 = roomHeight();
            u21.UpH = v362;
            local Size = u21.highway.Size;
            local math_floor_ret = math.floor(v362 + 0.5);

            if Size.Y.Scale ~= 0 or Size.Y.Offset ~= math_floor_ret then
                u21.highway.Size = UDim2.new(Size.X.Scale, Size.X.Offset, 0, math_floor_ret);
            end;
        end;

        for _, v in { "Room", "RoomBottom", "RoomOld" } do
            u21.gui:GetAttributeChangedSignal(v):Connect(roomChanged);
        end;

        hookTop();
    end;

    u72 = {};
    u73 = {};
    local v363 = peakOnScreen(p359.Chart.Notes);
    local math_min_ret = math.min(160, v363);

    while #u22 < math_min_ret do
        addSlot(u21.highway);
    end;

    u21.RevKey = nil;
    u21.Held = nil;
    u21.applyStyle();
    applyLayout();
    local Chart = p359.Chart;
    u23 = {
        Chart = Chart,
        Session = p359.Session,
        Plan = p359.Plan,
        Cb = p359.Callbacks,
        Judged = {},
        Holding = {},
        TailDone = {},
        Next = 1,
        MissCursor = 1,
        HeadJ = {},
        HoldWrong = {},
        Locked = 0,
        Lock = nil,
        Poly = p359.Poly == true,
        HeldIgnored = 0,
        WeightSum = 0,
        Count = 0,
        Combo = 0,
        MaxCombo = 0,
        Counts = { 0, 0, 0, 0, 0 },
        Windows = Chart.Windows,
        MaxW = Timing.MaxWindow(Chart.Windows),
        LaneNotes = {},
        Skip = {},
        Turns = p359.Turns or {},
        FromT = p359.FromT,
        ToT = p359.ToT,
        ShowCount = p359.CountIn == true,
        JoinIn = p359.JoinIn == true,
        Featured = p359.Featured == true,
        SoloOn = nil,
        WarnKey = nil,
        RestKey = nil,
        SecName = nil,
        Flicked = {},
        ExprHinted = {},
        ExprOut = {},
        FlickCount = 0,
        ExprCount = 0,
        Swiped = 0,
        SwipeEarly = 0,
        SlotOf = {},
        XOf = {},
        Frame = 0,
        LastNote = {},
        HitAt = {},
        UpAt = {},
        HitDown = {},
        Passed = {},
        MissShown = {},
        DuckFrom = {}
    };

    for _, v in Chart.Notes do
        if u18[v.Expr or ""] then
            local v364 = u23;
            v364.ExprCount = v364.ExprCount + 1;
        end;
    end;

    u21.Card.Root.Visible = false;

    for i = 1, 4 do
        u23.LaneNotes[i] = {};
        local _ = i;
    end;

    for i, v in Chart.Notes do
        table.insert(u23.LaneNotes[v.Lane], i);
    end;

    u23.JudgedTotal = Chart.Judged;

    if u23.FromT or u23.ToT then
        local v365 = u23.FromT or (-1 / 0);
        local v366 = u23.ToT or (1 / 0);
        local v367 = 0;
        local v368 = nil;

        for i, v in Chart.Notes do
            if v.T < v365 - 1e-6 or v.T >= v366 - 1e-6 then
                u23.Judged[i] = true;
                u23.Skip[i] = true;
            else
                v367 = v367 + 1;

                if not v368 then
                    v368 = i;
                end;
            end;
        end;

        u23.Next = v368 or #Chart.Notes + 1;
        u23.JudgedTotal = math.max(1, v367);
    end;

    u23.LaneCursor = { 1, 1, 1, 1 };

    for i = 1, 4 do
        u21.Receptors[i].Key.Text = Input.KeyLabel("Rhythm", i);
        local _ = i;
    end;

    for _, v in u21.Split do
        v.Down = nil;
    end;

    for _, v in u21.InRow do
        v.Lit = false;
    end;

    local v369;

    if u23 == nil then
        v369 = false;
    else
        v369 = u21.TouchOn == true;
    end;

    u25 = v369;
    resetFX();
    setSolo(false);
    applyColors();
    applyOpacity();
    buildMarkers(p359.Plan, u23.Turns, u23.FromT, u23.ToT, u23.Featured);

    for _, v in u22 do
        v.Trail.Visible = false;
        local v370 = v;

        for _, v2 in v.Shapes do
            v2.Holder.Visible = false;
        end;

        v370.Visible = false;
        v370.Note = nil;
    end;

    for _, v in u21.Expr do
        v.Note = nil;
        v.Tag.Visible = false;
        v.Target.Visible = false;
        v.Link.Visible = false;
    end;

    if u23.Probe == nil then
        local v371 = RunService:IsStudio() and Players.LocalPlayer:GetAttribute("JBS_LaneProbe") == true;

        if v371 then
            u23.Probe = newProbe();
        end;
    end;

    u21.gui.Enabled = true;
    u21.highway.Visible = true;
    u21.highway.Position = UDim2.new(0.5, u21.HighX or 0, 1, -8);
    u21.DuckDrop = 0;
    u21.rest.Position = restHome();
    local rest = u21.rest;
    u21.rest.BackgroundTransparency = 1;
    rest.TextStrokeTransparency = 1;
    u21.StripAt = 1;
    u21.RestTop = -1;
    u1.Active = true;
    u21.acc.Text = "100.00%";
    u21.combo.Text = "";
    u21.combo.Visible = true;
    u21.rest.Text = "";
    u21.section.Text = "";

    if u114 then
        return;
    end;

    u114 = true;
    task.defer(function() -- Line: 1052
        -- upvalues: u114 (ref), u1 (ref)
        u114 = false;
        u1.LayoutChanged:Fire();
    end);
end;

function u1.End() -- Line: 2548
    -- upvalues: u23 (ref), u1 (copy), u72 (ref), u73 (ref), u25 (ref), u21 (copy), u114 (ref)
    u23 = nil;
    u1.Active = false;
    u72 = {};
    u73 = {};
    local v372;

    if u23 == nil then
        v372 = false;
    else
        v372 = u21.TouchOn == true;
    end;

    u25 = v372;

    if u21.gui then
        u21.gui.Enabled = false;
        u21.Card.Root.Visible = false;
    end;

    if u114 then
        return;
    end;

    u114 = true;
    task.defer(function() -- Line: 1052
        -- upvalues: u114 (ref), u1 (ref)
        u114 = false;
        u1.LayoutChanged:Fire();
    end);
end;

function u1.FirstChange(p373, p374) -- Line: 2563
    local v375 = type(p373) == "table" and (p373.Notes or {}) or {};
    local v376 = type(p374) == "table" and (p374.Notes or {}) or {};

    for i = 1, math.max(#v375, #v376) do
        local v377 = v375[i];
        local v378 = v376[i];

        if not (v377 ~= nil and (v378 ~= nil and (math.abs(v377.T - v378.T) <= 1e-6 and (v377.Lane == v378.Lane and (math.abs((v377.Hold or 0) - (v378.Hold or 0)) <= 1e-6 and v377.Chord == v378.Chord)))) and (v377.Solo == true == (v378.Solo == true) and (v377.Expr == v378.Expr and v377.Flick == v378.Flick))) then
            return i;
        end;

        local _ = i;
    end;

    return #v376 + 1;
end;

function u1.RedrawMarkers() -- Line: 2579
    -- upvalues: u23 (ref), u21 (copy), buildMarkers (copy)
    if u23 and u21.prog then
        buildMarkers(u23.Plan, u23.Turns, u23.FromT, u23.ToT, u23.Featured);
    end;
end;

function u1.ReplaceChart(p379, p380) -- Line: 2592
    -- upvalues: u23 (ref), u1 (copy), u21 (copy), u22 (copy), Timing (copy), u18 (copy), peakOnScreen (copy), addSlot (copy), applyLayout (copy)
    if not (u23 and (type(p379) == "table" and type(p379.Notes) == "table")) then
        return nil;
    end;

    local v381 = u1.FirstChange(u23.Chart, p379);

    for i in u23.Flicked do
        if v381 <= i then
            u23.FlickCount = math.max(0, u23.FlickCount - 1);
        end;
    end;

    if u21.Card.Note and v381 <= u21.Card.Note then
        u21.Card.Note = nil;
    end;

    for _, v in {
        u23.Judged,
        u23.TailDone,
        u23.HoldWrong,
        u23.Skip,
        u23.Flicked,
        u23.Passed,
        u23.MissShown,
        u23.ExprOut,
        u23.HeadJ
    } do
        local v382 = v;

        for i in v do
            if v381 <= i then
                v382[i] = nil;
            end;
        end;
    end;

    for _, v in { u23.Holding, u23.LastNote } do
        local v383 = v;

        for i, v2 in v do
            if v381 <= v2 then
                v383[i] = nil;
            end;
        end;
    end;

    for _, v in u22 do
        if v.Note and v381 <= v.Note then
            if v.Note and u23 then
                u23.SlotOf[v.Note] = nil;
            end;

            v.Note = nil;
            v.Trail.Visible = false;

            for _, v2 in v.Shapes do
                v2.Holder.Visible = false;
            end;

            v.Visible = false;
        end;
    end;

    for i = 1, 8 do
        local v384 = u21.Expr[i];
        local v385;

        if v384.Note and v381 <= v384.Note then
            if v384.Note and u23 then
                u23.XOf[v384.Note] = nil;
            end;

            v384.Note = nil;
            v384.Tag.Visible = false;
            v384.Target.Visible = false;
            v384.Link.Visible = false;
            v385 = i;
        else
            v385 = i;
        end;
    end;

    u23.Chart = p379;
    local Windows = p379.Windows;
    local v386 = Timing.MaxWindow(p379.Windows);
    u23.Windows = Windows;
    u23.MaxW = v386;
    u23.ExprCount = 0;

    for i = 1, 4 do
        u23.LaneNotes[i] = {};
        local _ = i;
    end;

    for i, v in p379.Notes do
        table.insert(u23.LaneNotes[v.Lane], i);

        if u18[v.Expr or ""] then
            local v387 = u23;
            v387.ExprCount = v387.ExprCount + 1;
        end;
    end;

    u23.JudgedTotal = p379.Judged;

    if u23.FromT or u23.ToT then
        local v388 = u23.FromT or (-1 / 0);
        local v389 = u23.ToT or (1 / 0);
        local v390 = 0;

        for i, v in p379.Notes do
            if v381 <= i and (v.T < v388 - 1e-6 or v.T >= v389 - 1e-6) then
                u23.Judged[i] = true;
                u23.Skip[i] = true;
            end;

            if not u23.Skip[i] then
                v390 = v390 + 1;
            end;
        end;

        u23.JudgedTotal = math.max(1, v390);
    end;

    for i = 1, 4 do
        local v391 = u23.LaneNotes[i];
        local v392 = 1;

        while v392 <= #v391 and u23.Judged[v391[v392]] do
            v392 = v392 + 1;
        end;

        u23.LaneCursor[i] = v392;
    end;

    u23.Next = math.min(u23.Next, v381);
    local v393 = peakOnScreen(p379.Notes);
    local math_min_ret = math.min(160, v393);

    if #u22 < math_min_ret then
        while #u22 < math_min_ret do
            addSlot(u21.highway);
        end;

        applyLayout();
    end;

    if p380 then
        u23.Turns = p380;
    end;

    u23.WarnKey = nil;
    u23.RestKey = nil;
    table.clear(u23.DuckFrom);
    u1.RedrawMarkers();

    return v381;
end;

function u1.LaneRect() -- Line: 2685
    -- upvalues: u21 (copy), u23 (ref)
    local highway = u21.highway;

    if not (u23 and (highway and (u21.gui.Enabled and highway.Visible))) then
        return nil;
    end;

    local AbsolutePosition = highway.AbsolutePosition;
    local AbsoluteSize = highway.AbsoluteSize;
    local v394 = AbsolutePosition.Y - (u21.DuckDrop or 0);

    return Rect.new(AbsolutePosition.X, v394, AbsolutePosition.X + AbsoluteSize.X, v394 + AbsoluteSize.Y);
end;

function u1.TopSlot() -- Line: 2700
    -- upvalues: u23 (ref), u21 (copy)
    if u23 and u21.slot then
        return u21.slot;
    end;

    return nil;
end;

function u1.LayoutInfo() -- Line: 2717
    -- upvalues: u23 (ref), u21 (copy), u1 (copy), u19 (ref), u8 (ref)
    if not (u23 and u21.gui) then
        return nil;
    end;

    local v395 = {};

    if u21.splitLayer.Visible then
        for _, v in u21.Split do
            local AbsolutePosition = v.Pad.AbsolutePosition;
            local AbsoluteSize = v.Pad.AbsoluteSize;
            table.insert(v395, Rect.new(AbsolutePosition.X, AbsolutePosition.Y, AbsolutePosition.X + AbsoluteSize.X, AbsolutePosition.Y + AbsoluteSize.Y));
        end;
    end;

    return {
        Lanes = u1.LaneRect(),
        Pads = v395,
        Tall = u21.gui:GetAttribute("Tall") == true,
        Low = u21.gui:GetAttribute("Low") == true,
        Layout = u21.Layout,
        TopH = u21.TopH,
        Slot = u1.TopSlot(),
        Reverse = u19,
        HitY = u8,
        RevTopH = u21.RevTopH,
        RevUnder = u21.RevUnder == true,
        InputRow = u1.InputRowInfo(),
        NoteSize = u21.NoteSize,
        NoteBase = u21.NoteBase,
        TrailW = u21.TrailW,
        RecSize = u21.RingBase,
        RecBase = u21.RingLayout,
        NoticeY = u21.gui:GetAttribute("NoticeY"),
        NoticeH = u21.gui:GetAttribute("NoticeH"),
        NoticeMax = u21.gui:GetAttribute("NoticeMax"),
        Held = u21.Held
    };
end;

function u1.InputRowInfo() -- Line: 2740
    -- upvalues: u21 (copy)
    local v396;

    if u21.InRowOn == true and u21.gui ~= nil then
        v396 = u21.gui.Enabled and u21.highway.Visible;
    else
        v396 = false;
    end;

    local v397 = {};

    if v396 then
        for _, v in u21.InRow do
            local AbsolutePosition = v.Box.AbsolutePosition;
            local AbsoluteSize = v.Box.AbsoluteSize;
            table.insert(v397, Rect.new(AbsolutePosition.X, AbsolutePosition.Y, AbsolutePosition.X + AbsoluteSize.X, AbsolutePosition.Y + AbsoluteSize.Y));
        end;
    end;

    local v398 = {
        Shown = v396,
        Boxes = v397
    };
    local v399;

    if v396 then
        v399 = u21.RowTop;
    else
        v399 = nil;
    end;

    v398.Top = v399;

    return v398;
end;

function u1.PadBusy(p400) -- Line: 2757
    -- upvalues: u23 (ref), u21 (copy), u72 (ref), u74 (ref)
    if u23 and (u21.Layout == "Row" or u21.Layout == "Split") then
        return next(u72) ~= nil and true or os.clock() - u74 < (tonumber(p400) or 0.35);
    end;

    return false;
end;

function u1.TouchInfo() -- Line: 2766
    -- upvalues: u73 (ref), u21 (copy), u25 (ref), u1 (copy), u23 (ref)
    local v401 = 0;

    for _ in u73 do
        v401 = v401 + 1;
    end;

    local v402 = {
        Layout = u21.Layout,
        Pad = u21.SplitPad,
        TouchHidden = u25,
        InputRow = u1.InputRowInfo()
    };
    local v403 = {
        Fingers = v401
    };
    v403.Swiped = u23 and u23.Swiped;
    v403.Early = u23 and u23.SwipeEarly;
    v402.Swipe = v403;

    return v402;
end;

function u1.RestText() -- Line: 2776
    -- upvalues: u21 (copy)
    return u21.rest and u21.rest.Text or nil;
end;

function u1.SetVisible(p404) -- Line: 2780
    -- upvalues: u21 (copy), u114 (ref), u1 (copy)
    if u21.highway then
        local Visible = u21.highway.Visible;
        u21.highway.Visible = p404;

        if p404 == false and u21.Card then
            u21.Card.Root.Visible = false;
        end;

        u21.Away = p404 == false;
        local v405;

        if u21.Layout == "Split" then
            v405 = p404 ~= false;
        else
            v405 = false;
        end;

        u21.splitLayer.Visible = v405;

        if Visible ~= u21.highway.Visible then
            if u114 then
                return;
            end;

            u114 = true;
            task.defer(function() -- Line: 1052
                -- upvalues: u114 (ref), u1 (ref)
                u114 = false;
                u1.LayoutChanged:Fire();
            end);
        end;
    end;
end;

function u1.Stats() -- Line: 2795
    -- upvalues: u23 (ref)
    return u23 and {
        WeightSum = u23.WeightSum,
        Count = u23.Count,
        Combo = u23.Combo,
        MaxCombo = u23.MaxCombo,
        Counts = u23.Counts,
        Judged = u23.JudgedTotal or u23.Chart.Judged,
        Expressive = u23.ExprCount,
        Expressed = u23.FlickCount,
        Locked = u23.Locked,
        HeldIgnored = u23.HeldIgnored,
        Swiped = u23.Swiped,
        SwipeEarly = u23.SwipeEarly
    } or nil;
end;

function u1.ChordHeld(p406) -- Line: 2808
    -- upvalues: u23 (ref)
    local v407 = u23 and u23.Chart.Notes[p406];

    if not (v407 and v407.Chord) then
        return false;
    end;

    for _, v in u23.Holding do
        local v408 = u23.Chart.Notes[v];

        if v ~= p406 and (v408 and v408.Chord == v407.Chord) then
            return true;
        end;
    end;

    return false;
end;

local function milestone(p409) -- Line: 2822
    -- upvalues: u26 (copy), u21 (copy), u24 (copy), AudioEngine (copy)
    local os_clock_ret = os.clock();
    u26.MileAt = os_clock_ret;
    u26.ComboAt = os_clock_ret;
    u26.ComboBig = true;
    u21.mile.Text = string.format("%d COMBO!", p409);
    u21.mile.Visible = true;
    u21.mile.TextTransparency = 0;
    u21.mileScale.Scale = u24.Motion and 1.4 or 1;

    if u24.Flash then
        u26.EdgeAt = os_clock_ret;
    end;

    if u24.HitSounds then
        AudioEngine.PlayUI(p409 >= 100 and "ComboBig" or "Combo", 0.75);
    end;
end;

local function settle(p410) -- Line: 2845
    -- upvalues: u23 (ref), Timing (copy), u21 (copy)
    local v411 = u23;
    v411.WeightSum = v411.WeightSum + p410;
    local v412 = u23;
    v412.Count = v412.Count + 1;
    local v413 = Timing.Category(p410);
    local Counts = u23.Counts;
    Counts[v413] = Counts[v413] + 1;
    local v414 = Timing.Accuracy(u23.WeightSum, u23.Count);
    u21.acc.Text = string.format("%.2f%%  %s", v414, Timing.Grade(v414));
end;

local function comboUp() -- Line: 2855
    -- upvalues: u23 (ref), u21 (copy), u20 (copy), milestone (copy), u26 (copy)
    local v415 = u23;
    v415.Combo = v415.Combo + 1;
    u23.MaxCombo = math.max(u23.MaxCombo, u23.Combo);
    local Combo = u23.Combo;
    u21.combo.Text = Combo < 5 and "" or Combo .. " COMBO";

    if u20[Combo] or Combo > 500 and Combo % 250 == 0 then
        milestone(Combo);

        return;
    end;

    if Combo >= 5 then
        u26.ComboAt = os.clock();
        u26.ComboBig = Combo % 5 == 0;

        if u26.ComboBig then
            u26.ComboSide = -u26.ComboSide;
            u26.ComboTurn = u26.ComboSide * (4 + 3 * math.random());
        end;
    end;
end;

local function comboBreak() -- Line: 2872
    -- upvalues: u23 (ref), u21 (copy)
    u23.Combo = 0;
    u21.combo.Text = "";
end;

local function register(p416, p417) -- Line: 2878
    -- upvalues: u23 (ref), settle (copy), Timing (copy), comboUp (copy), u21 (copy)
    local v418 = u23.Chart.Notes[p417];

    if p416 and (v418 and v418.Hold > 0) then
        u23.HeadJ[p417] = p416;
    else
        settle(Timing.Weight(p416));
    end;

    if p416 then
        comboUp();

        return;
    end;

    u23.Combo = 0;
    u21.combo.Text = "";
end;

function u1.BreakCombo(p419) -- Line: 2895
    -- upvalues: u23 (ref), u21 (copy), u26 (copy), showJudgement (copy), Judgement (ref), UITheme (copy), Color (copy)
    if not u23 then
        return;
    end;

    u23.Combo = 0;
    u21.combo.Text = "";
    u26.MissAt = os.clock();

    if p419 then
        showJudgement(p419, Judgement.Miss or (UITheme.Judgement.Miss or Color.Cream));
    end;
end;

local u422 = {
    Shown = 0,
    Last = nil,
    Done = {},
    Streak = {},

    on = function() -- Line: 2926, Name: on
        -- upvalues: Settings (copy)
        local v420 = Settings.Get();
        local v421;

        if type(v420) == "table" then
            v421 = v420.Hints == false;
        else
            v421 = false;
        end;

        return not v421;
    end
};

function u422.saved(p423) -- Line: 2931
    -- upvalues: FtueSteps (copy), u422 (copy), State (copy)
    local v424 = FtueSteps.ExprTipId(p423);

    if u422.Done[v424] then
        return true;
    end;

    local Profile = State.Profile;

    if Profile then
        if type(Profile.Hints) == "table" then
            Profile = Profile.Hints[v424];
        else
            Profile = false;
        end;
    end;

    return Profile == true and true or Profile == 1;
end;

function u422.save(p425) -- Line: 2942
    -- upvalues: FtueSteps (copy), u422 (copy), Actions (copy)
    local u426 = FtueSteps.ExprTipId(p425);

    if u422.Done[u426] then
        return;
    end;

    u422.Done[u426] = true;
    task.spawn(function() -- Line: 2948
        -- upvalues: Actions (ref), u426 (copy)
        for i = 1, 3 do
            local success, result = pcall(Actions.Call, "Hint", {
                state = "Done",
                id = u426
            });

            if success and (type(result) == "table" and result.ok) then
                return;
            end;

            task.wait(2.5);
            local _ = i;
        end;
    end);
end;

function u422.fill(p427, p428, p429, p430) -- Line: 2960
    -- upvalues: u18 (copy), Color (copy), LineColor (copy), table_clone_ret (ref), BodyColor (copy), Input (copy), u21 (copy), Swipe (copy), u11 (copy), u12 (copy)
    local v431 = not (p430 and p430.Lane) and 3 or p430.Lane;
    local v432 = not p430 and 4 or p430.Flick;
    p427.Kind = p428;
    p427.Lane = v431;
    p427.Flick = v432;
    p427.Dir = v432 and v432 < v431 and -1 or 1;
    p427.Badge.Text = p429 == "Again" and "TRY THIS" or (p429 == "Swipe" and "NEW WAY!" or "NEW NOTE!");
    p427.Badge.Visible = true;
    p427.Title.Text = u18[p428] or string.upper((tostring(p428)));
    p427.Title.TextColor3 = Color.BrassBright;
    p427.Edge.Color = Color.BrassBright;

    for i, v in p427.Caps do
        v.Holder.Visible = i == v431;
    end;

    local v433 = p427.Caps[v431];
    LineColor(v433, table_clone_ret[v431]);
    BodyColor(v433, Color.CharcoalLift);
    p427.CapHeld = false;
    local v434 = Input.KeyLabel("Rhythm", v431);
    p427.CapKey.Text = v434;
    p427.Text1.Text = v434 == "" and "HOLD the note" or "HOLD " .. v434;
    local v435;

    if u21.TouchOn == true and v432 ~= nil then
        v435 = Swipe.CARD[p428] ~= nil;
    else
        v435 = false;
    end;

    p427.Swipe = v435;

    if v432 then
        local v436 = Input.KeyLabel("Rhythm", v432);
        p427.RingCol = table_clone_ret[v432];
        p427.Arrow.Text = p427.Dir > 0 and ">" or "<";
        local Text2 = p427.Text2;
        local v437;

        if p427.Swipe then
            v437 = Swipe.CARD[p428];
        else
            v437 = string.format(u11[p428] or "then TAP %s", v436 == "" and "the arrow lane" or v436);
        end;

        Text2.Text = v437;
    else
        p427.RingCol = table_clone_ret[v431];
        p427.Arrow.Text = "";
        p427.Text2.Text = "to the very end";
    end;

    p427.RingLine.Color = p427.RingCol;
    p427.How.Text = u12[p428] or "";
end;

function u422.place(p438) -- Line: 3007
    -- upvalues: u21 (copy), u19 (ref), u8 (ref), u24 (copy)
    local gui = u21.gui;
    local highway = u21.highway;
    local AbsolutePosition = gui.AbsolutePosition;
    local AbsoluteSize = gui.AbsoluteSize;
    local AbsoluteSize2 = highway.AbsoluteSize;
    local v439 = highway.AbsolutePosition.X - AbsolutePosition.X;
    local v440 = highway.AbsolutePosition.Y - AbsolutePosition.Y - (u21.DuckDrop or 0);
    local u441 = math.min(AbsoluteSize.X, AbsoluteSize.Y) < 600 and 0.7 or math.clamp(AbsoluteSize.Y / 900, 0.8, 1.2);

    local function fit(p442, p443) -- Line: 3014
        -- upvalues: u441 (copy)
        local math_min_ret = math.min(u441, p442 / 272, p443 / 246);

        if math_min_ret >= 0.78 then
            return math_min_ret, false;
        end;

        return math.min(u441, p442 / 272, p443 / 204), true;
    end;

    local v444 = v439 - 14;
    local v445, v446;

    if gui:GetAttribute("Tall") == true then
        v445 = (tonumber(gui:GetAttribute("PadTop")) or AbsoluteSize.Y * 0.55) - 10;
        v446 = 60;
    elseif gui:GetAttribute("Low") == true then
        v445 = v440 + AbsoluteSize2.Y - 92;
        v446 = 60;
    elseif gui:GetAttribute("TopFree") == true then
        local v447 = math.floor(AbsoluteSize.Y * 0.55) + 8;
        v446 = math.max(v440 + 4, v447);
        v445 = v440 + AbsoluteSize2.Y - 150;
    else
        v446 = v440 + 4;
        v445 = v440 + AbsoluteSize2.Y - 150;
    end;

    local v448 = v444 - 12;
    local v449 = v445 - v446;
    local math_min_ret = math.min(u441, v448 / 272, v449 / 246);
    local v450;

    if math_min_ret >= 0.78 then
        v450 = false;
    else
        math_min_ret = math.min(u441, v448 / 272, v449 / 204);
        v450 = true;
    end;

    p438.Where = "Left";
    local v451, v452;

    if math_min_ret >= 0.5 then
        v451 = v444 - 272 * math_min_ret / 2;
        v452 = v446 + (v450 and 204 or 246) * math_min_ret / 2;
    else
        p438.Where = "Lanes";
        local v453 = AbsoluteSize2.X / 2 - 12;
        local v454 = AbsoluteSize2.Y * 0.45;
        math_min_ret = math.min(u441, v453 / 272, v454 / 246);

        if math_min_ret >= 0.78 then
            v450 = false;
        else
            math_min_ret = math.min(u441, v453 / 272, v454 / 204);
            v450 = true;
        end;

        local v455;

        if u19 then
            local v456;

            if u19 and u21.highway then
                v456 = math.floor(u8 * u21.highway.AbsoluteSize.Y + (u21.RingBase or 54) / 2 + 4);

                if u21.RevUnder then
                    v456 = v456 + ((u24.Compact and 22 or 26) + 2);
                end;
            else
                v456 = u21.top.AbsoluteSize.Y;
            end;

            v455 = v456 + 6;
        else
            v455 = (u21.TopH or 44) + 6;
        end;

        v451 = v439 + AbsoluteSize2.X * (p438.Lane <= 2 and 0.75 or 0.25);
        v452 = v440 + v455 + (v450 and 204 or 246) * math_min_ret / 2;
    end;

    if p438.Compact ~= v450 then
        p438.Compact = v450;
        p438.How.Visible = not v450;
        p438.Root.Size = UDim2.fromOffset(272, v450 and 204 or 246);
    end;

    p438.Root.Position = UDim2.fromOffset(math.floor(v451 + 0.5), (math.floor(v452 + 0.5)));

    return math.max(0.05, math_min_ret);
end;

function u422.show(p457, p458, p459, p460) -- Line: 3057
    -- upvalues: u21 (copy), u23 (ref), u422 (copy)
    local Card = u21.Card;

    if not (Card and u23) then
        return;
    end;

    u422.fill(Card, p457, p458, p460);
    Card.Mode = p458;
    Card.Note = p459;
    Card.ShownAt = os.clock();
    Card.Closing = nil;
    Card.ResolvedAt = nil;
    Card.Success = nil;
    Card.SuccessAt = nil;
    Card.Scale.Scale = 0.01;
    Card.Root.Rotation = 0;
    Card.Root.Visible = true;
    local v461 = u422;
    v461.Shown = v461.Shown + 1;
    u422.Last = {
        Kind = p457,
        Mode = p458,
        At = os.clock()
    };
end;

function u422.first(p462, p463) -- Line: 3073
    -- upvalues: u422 (copy), State (copy), u21 (copy), FtueSteps (copy)
    if not u422.on() or State.Profile == nil then
        return;
    end;

    local v464;

    if u21.TouchOn == true and p463.Flick ~= nil then
        v464 = not u422.saved(FtueSteps.ExprSwipe);
    else
        v464 = false;
    end;

    if u422.saved(p463.Expr) then
        if v464 then
            u422.save(FtueSteps.ExprSwipe);
            u422.show(p463.Expr, "Swipe", p462, p463);
        end;

        return;
    end;

    u422.save(p463.Expr);

    if v464 then
        u422.save(FtueSteps.ExprSwipe);
    end;

    u422.show(p463.Expr, "New", p462, p463);
end;

local function exprOutcome(p465, p466) -- Line: 3092
    -- upvalues: u23 (ref), u18 (copy), u21 (copy), Judgement (ref), UITheme (copy), Color (copy), u422 (copy)
    local v467 = u23 and u23.Chart.Notes[p465];

    if not (v467 and (u18[v467.Expr or ""] and u23.ExprOut[p465] == nil)) then
        return;
    end;

    u23.ExprOut[p465] = p466;
    local Card = u21.Card;

    if Card and (Card.Root.Visible and not (Card.Closing or (Card.Note ~= p465 or Card.ResolvedAt))) then
        Card.ResolvedAt = os.clock();
        Card.Success = p466;

        if p466 then
            Card.SuccessAt = Card.ResolvedAt;
            Card.Title.Text = "NICE!";
            Card.Title.TextColor3 = Judgement.Great or (UITheme.Judgement.Great or Color.Cream);
            Card.Edge.Color = Judgement.Great or (UITheme.Judgement.Great or Color.Cream);
            Card.Badge.Visible = false;
        end;
    end;

    local Expr = v467.Expr;

    if p466 then
        u422.Streak[Expr] = 0;

        return;
    end;

    u422.Streak[Expr] = (u422.Streak[Expr] or 0) + 1;

    if u422.Streak[Expr] >= 3 then
        u422.Streak[Expr] = 0;

        if u422.on() then
            u422.show(Expr, "Again", nil, v467);
        end;
    end;
end;

local function drawCard(p468) -- Line: 3130
    -- upvalues: u21 (copy), u23 (ref), u422 (copy), u24 (copy), BodyColor (copy), table_clone_ret (ref), Color (copy)
    local Card = u21.Card;

    if not (Card and Card.Root.Visible) then
        return;
    end;

    if not (u23 and (u21.highway.Visible and u422.on())) then
        Card.Root.Visible = false;

        return;
    end;

    local v469 = p468 - Card.ShownAt;

    if not Card.Closing then
        local v470;

        if Card.ResolvedAt then
            v470 = Card.ResolvedAt + (Card.Success and 1.1 or 1.8);
        elseif Card.Note then
            v470 = Card.ShownAt + 14;
        else
            v470 = Card.ShownAt + 6.5;
        end;

        if v470 <= p468 then
            Card.Closing = p468;
        end;
    end;

    local v471 = u422.place(Card);
    local v472 = 1;
    local v473 = 0;

    if Card.Closing then
        local v474 = (p468 - Card.Closing) / 0.22;

        if v474 >= 1 then
            Card.Root.Visible = false;

            return;
        end;

        if u24.Motion then
            v472 = 1 - v474 * v474;
            v473 = 6 * v474;
        end;
    elseif u24.Motion then
        if v469 < 0.4 then
            local v475 = v469 / 0.4 - 1;
            v472 = 1 + 2.70158 * v475 ^ 3 + 1.70158 * v475 ^ 2;
            v473 = -8 * v475 * v475;
        else
            v472 = math.sin(v469 * 5.4) * 0.018 + 1;
        end;

        if Card.SuccessAt then
            v472 = v472 * (math.max(0, 1 - (p468 - Card.SuccessAt) / 0.3) * 0.1 + 1);
        end;
    end;

    Card.Scale.Scale = math.max(0.01, v471 * v472);
    Card.Root.Rotation = v473;
    local v476 = v469 % 1.8 / 1.8;
    local v477;

    if v476 < 0.62 then
        v477 = not Card.ResolvedAt;
    else
        v477 = false;
    end;

    if Card.CapHeld ~= v477 then
        Card.CapHeld = v477;
        local v478 = Card.Caps[Card.Lane];
        local v479;

        if v477 then
            v479 = table_clone_ret[Card.Lane]:Lerp(Color.CharcoalLift, 0.3);
        else
            v479 = Color.CharcoalLift;
        end;

        BodyColor(v478, v479);
    end;

    local v480 = (Card.ResolvedAt or (v476 < 0.34 or v476 >= 0.62)) and 0 or math.sin((v476 - 0.34) / 0.28 * 3.141592653589793);
    local v481 = not u24.Motion and 0 or v480 * 0.28;
    Card.Ring.Size = UDim2.fromOffset(math.floor((v481 + 1) * 40 + 0.5), (math.floor((v481 + 1) * 40 + 0.5)));
    Card.Ring.BackgroundColor3 = Color.Charcoal:Lerp(Card.RingCol or Color.Cream, v480 * 0.55);
    Card.RingLine.Thickness = v480 * 2 + 3;
    local v482 = not (u24.Motion and Card.Swipe) and 0 or math.floor(Card.Dir * 8 * v480 + 0.5);
    Card.Arrow.Position = UDim2.new(0.5, not (u24.Motion and (Card.Flick and not Card.Swipe)) and 0 or math.floor(Card.Dir * 5 * v480 + 0.5), 0.5, 0);
    Card.Caps[Card.Lane].Holder.Position = UDim2.fromOffset(v482 + 23, 23);
    Card.CapKey.Position = UDim2.fromOffset(v482 + 23, 23);

    if not u24.Flash or Card.Success then
        if Card.Shine.Offset.X ~= 1.5 then
            Card.Shine.Offset = Vector2.new(1.5, 0);
        end;

        return;
    end;

    local v483 = v469 % 2.4 / 0.9;
    Card.Shine.Offset = Vector2.new(v483 >= 1 and 1.5 or -1 + 2 * v483, 0);
    Card.Edge.Color = Color.Brass:Lerp(Color.BrassBright, math.sin(v469 * 4) * 0.5 + 0.5);
end;

function u1.ResetTips() -- Line: 3200
    -- upvalues: u422 (copy)
    table.clear(u422.Done);
    table.clear(u422.Streak);
end;

function u1.TipState() -- Line: 3207
    -- upvalues: u21 (copy), u422 (copy), FtueSteps (copy)
    local Card = u21.Card;

    if not Card then
        return {
            Built = false
        };
    end;

    local v484 = {};

    for i, v in u422.Streak do
        v484[i] = v;
    end;

    local v485 = {};

    for i in u422.Done do
        table.insert(v485, i);
    end;

    return {
        Built = true,
        Visible = Card.Root.Visible,
        Kind = Card.Kind,
        Mode = Card.Mode,
        Note = Card.Note,
        Where = Card.Where,
        Compact = Card.Compact,
        Scale = Card.Scale.Scale,
        X = Card.Root.AbsolutePosition.X,
        Y = Card.Root.AbsolutePosition.Y,
        W = Card.Root.AbsoluteSize.X,
        H = Card.Root.AbsoluteSize.Y,
        Title = Card.Title.Text,
        Step1 = Card.Text1.Text,
        Step2 = Card.Text2.Text,
        How = Card.How.Text,
        Shown = u422.Shown,
        Last = u422.Last,
        Streak = v484,
        Done = v485,
        TipsOn = u422.on(),
        Badge = Card.Badge.Text,
        Swipe = Card.Swipe == true,
        SwipeSaved = u422.saved(FtueSteps.ExprSwipe)
    };
end;

function u1.DevTip(p486) -- Line: 3226
    -- upvalues: u1 (copy), u23 (ref), u18 (copy), u422 (copy), FtueSteps (copy)
    if not game:GetService("RunService"):IsStudio() then
        return false;
    end;

    if p486 == "reset" then
        u1.ResetTips();

        return true;
    end;

    if type(p486) ~= "table" or not u23 then
        return false;
    end;

    if u18[p486.Seen or ""] then
        u422.Done[FtueSteps.ExprTipId(p486.Seen)] = true;

        return true;
    end;

    local v487 = p486.Kind or "Fall";

    if not u18[v487] then
        return false;
    end;

    local v488 = {
        Lane = p486.Lane or 3,
        Flick = p486.Flick or 4,
        Expr = v487
    };

    if p486.First == true then
        u422.first(nil, v488);

        return true;
    end;

    u422.show(v487, p486.Mode or "New", nil, v488);

    return true;
end;

local function finishTail(p489, p490, p491, p492) -- Line: 3259
    -- upvalues: u23 (ref), settle (copy), Timing (copy), comboUp (copy), u21 (copy), showJudgement (copy), Judgement (ref), UITheme (copy), Color (copy), exprOutcome (copy)
    if u23.TailDone[p489] then
        return;
    end;

    u23.TailDone[p489] = true;
    local v493;

    if p490 then
        v493 = 1;
    else
        local v494 = math.clamp(p492 or 1, 0, 1) * 1000 + 0.5;
        v493 = math.floor(v494) / 1000;
    end;

    local v495 = u23.HeadJ[p489];
    u23.HeadJ[p489] = nil;

    if v495 ~= nil then
        settle(Timing.HoldWeight(v495, v493, p490));
    end;

    if p490 then
        comboUp();
    else
        u23.Combo = 0;
        u21.combo.Text = "";
        showJudgement(p491 or "Let go!", Judgement.Miss or (UITheme.Judgement.Miss or Color.Cream));
    end;

    if u23.Chart.Notes[p489].Expr and not u23.Flicked[p489] then
        exprOutcome(p489, false);
    end;

    u23.Cb.Tail(p489, p490, v493);
end;

local function noteDone(p496) -- Line: 3284
    -- upvalues: u23 (ref)
    local v497 = u23.Chart.Notes[p496];
    local v498 = u23.LastNote[v497.Lane];

    if v498 == nil or v497.T >= u23.Chart.Notes[v498].T then
        u23.LastNote[v497.Lane] = p496;
    end;
end;

local function lockAfter(p499) -- Line: 3299
    -- upvalues: u23 (ref), NearMiss (copy)
    u23.Lock = NearMiss.Lock(u23.Lock, u23.Chart.Notes[p499]);
end;

local function locked(p500, p501) -- Line: 3304
    -- upvalues: NearMiss (copy), u23 (ref)
    local v502;

    if p501 then
        v502 = u23.Chart.Notes[p501];
    else
        v502 = nil;
    end;

    return NearMiss.Locked(u23.Lock, p500, v502, u23.MaxW, u23.Poly);
end;

local function missNote(p503) -- Line: 3309
    -- upvalues: u23 (ref), NearMiss (copy), settle (copy), Timing (copy), u21 (copy), u26 (copy), exprOutcome (copy)
    u23.Judged[p503] = true;
    local v504 = u23.Chart.Notes[p503];
    local v505 = u23.LastNote[v504.Lane];

    if v505 == nil or v504.T >= u23.Chart.Notes[v505].T then
        u23.LastNote[v504.Lane] = p503;
    end;

    u23.Lock = NearMiss.Lock(u23.Lock, u23.Chart.Notes[p503]);
    local _ = u23.Chart.Notes[p503];
    settle(Timing.Weight(nil));
    u23.Combo = 0;
    u21.combo.Text = "";
    u26.MissAt = os.clock();

    if u23.Chart.Notes[p503].Expr then
        exprOutcome(p503, false);
    end;

    u23.Cb.Miss(p503);
end;

local function nearMiss(p506, p507) -- Line: 3335
    -- upvalues: u23 (ref), NearMiss (copy), missNote (copy), showTiming (copy)
    local Notes = u23.Chart.Notes;
    local v508 = u23.LaneNotes[p506];
    local v509 = u23.MaxW + NearMiss.REACH;
    local v510 = nil;
    local v511 = (1 / 0);

    for i = u23.LaneCursor[p506], #v508 do
        local v512 = v508[i];

        if v509 < Notes[v512].T - p507 then
            break;
        end;

        local v513;

        if u23.Judged[v512] then
            v513 = i;
        else
            local math_abs_ret = math.abs(p507 - Notes[v512].T);

            if math_abs_ret <= v509 and math_abs_ret < v511 then
                v513 = i;
                v511 = math_abs_ret;
                v510 = v512;
            else
                v513 = i;
            end;
        end;
    end;

    local v514 = u23.LastNote[p506];
    local v515 = not v514 and 0 or Notes[v514].T + (not u23.TailDone[v514] and 0 or Notes[v514].Hold);
    local v516, v517 = NearMiss.HeldAt(u23.Holding, Notes, u23.HoldWrong, p507);
    local v518, v519, v520 = NearMiss.Decide({
        T = p507,
        MaxW = u23.MaxW,
        Ahead = v510 and {
            I = v510,
            T = Notes[v510].T
        } or nil,
        Behind = v514 and {
            I = v514,
            T = v515,
            Passed = u23.Passed[v514] == true,
            Shown = u23.MissShown[v514] == true
        } or nil,
        HitAt = u23.HitAt[p506],
        UpAt = u23.UpAt[p506],
        Held = v516,
        Used = v517
    });

    if v516 and v518 ~= "ignore" then
        for _, v in u23.Holding do
            u23.HoldWrong[v] = true;
        end;
    elseif v516 and (v517 and v518 == "ignore") then
        local v521 = u23;
        v521.HeldIgnored = v521.HeldIgnored + 1;
    end;

    if u23.Cb.Near and v518 ~= "ignore" then
        u23.Cb.Near(v518, v519, p506, p507, v516);

        if not u23 then
            return;
        end;
    end;

    if (v518 == "spend" or v518 == "late") and (v519 and v520) then
        u23.MissShown[v519] = true;

        if v518 == "spend" then
            missNote(v519);

            if not u23 then
                return;
            end;
        end;

        showTiming(nil, (math.floor(v520 * 1000 + 0.5)));
    end;
end;

local function express(p522) -- Line: 3395
    -- upvalues: u23 (ref), u18 (copy), exprOutcome (copy)
    u23.Flicked[p522] = true;

    if u18[u23.Chart.Notes[p522].Expr or ""] then
        local v523 = u23;
        v523.FlickCount = v523.FlickCount + 1;
    end;

    exprOutcome(p522, true);

    if u23.Cb.Express then
        u23.Cb.Express(p522);
    end;
end;

local function tryFlick(p524, p525, p526, p527) -- Line: 3409
    -- upvalues: u23 (ref), Swipe (copy), Charts (copy), u18 (copy), exprOutcome (copy), showJudgement (copy), u15 (copy), Judgement (ref), UITheme (copy), Color (copy), u26 (copy), u24 (copy), AudioEngine (copy), u16 (copy), finishTail (copy)
    for i, v in u23.Holding do
        local v528 = u23.Chart.Notes[v];
        local v529;

        if p527 then
            v529 = i == p527;
        else
            v529 = v528.Flick == p524;
        end;

        if v529 and (not u23.Flicked[v] and Swipe.InWindow(v528, p525, Charts.FLICK_EARLY, Charts.FLICK_LATE)) then
            u23.Flicked[v] = true;

            if u18[u23.Chart.Notes[v].Expr or ""] then
                local v530 = u23;
                v530.FlickCount = v530.FlickCount + 1;
            end;

            exprOutcome(v, true);

            if u23.Cb.Express then
                u23.Cb.Express(v);
            end;

            local v531 = Swipe.FlickGuard(u23, v528, p525, p527 ~= nil);
            showJudgement(u15[v528.Expr] or "NICE!", Judgement.Perfect or (UITheme.Judgement.Perfect or Color.Cream), "Shout");
            u26.LaneAt[v531] = p526;
            u26.LaneAt[i] = p526;

            if u24.Flash then
                u26.RingAt[v531] = p526;
            end;

            if u24.HitSounds and (AudioEngine.DeviceTag() == "pc" and p526 - u26.LastTick > 0.07) then
                u26.LastTick = p526;
                AudioEngine.PlayUI("HitPerfect", 0.6);
            end;

            if u16[v528.Expr] then
                u23.Holding[i] = nil;
                finishTail(v, true);
            end;

            return true;
        end;
    end;

    return false;
end;

function u1.Swipe(p532, p533) -- Line: 3438
    -- upvalues: u23 (ref), Clock (copy), tryFlick (copy), Charts (copy)
    local v534 = u23 and u23.Holding[p532];
    local v535;

    if v534 then
        v535 = u23.Chart.Notes[v534];
    else
        v535 = v534;
    end;

    if not (v535 and (v535.Flick and not u23.Flicked[v534])) then
        return false;
    end;

    local v536 = Clock.JudgeTime(u23.Session, p533);

    if tryFlick(nil, v536, os.clock(), p532) then
        if u23 then
            local v537 = u23;
            v537.Swiped = v537.Swiped + 1;
        end;

        return true;
    end;

    if type(v535.FlickT) == "number" and v536 < v535.FlickT - Charts.FLICK_EARLY then
        local v538 = u23;
        v538.SwipeEarly = v538.SwipeEarly + 1;
    end;

    return false;
end;

function u1.DevSwipe(p539) -- Line: 3458
    -- upvalues: u1 (copy), u23 (ref), u21 (copy)
    if game:GetService("RunService"):IsStudio() then
        return require(script.Parent.SwipeDev)(p539, u1, function() -- Line: 3462
            -- upvalues: u23 (ref)
            return u23;
        end, u21);
    end;

    return false;
end;

function u1.Press(p540, p541) -- Line: 3468
    -- upvalues: u23 (ref), u26 (copy), table_clone_ret (ref), Clock (copy), tryFlick (copy), NearMiss (copy), nearMiss (copy), Timing (copy), settle (copy), comboUp (copy), u21 (copy), Judgement (ref), UITheme (copy), Color (copy), showTiming (copy), u24 (copy), AudioEngine (copy)
    if not u23 then
        return;
    end;

    local os_clock_ret = os.clock();
    u26.RecAt[p540] = os_clock_ret;
    u26.RecColor[p540] = table_clone_ret[p540];
    local v542 = Clock.JudgeTime(u23.Session, p541);

    if next(u23.Holding) ~= nil and tryFlick(p540, v542, os_clock_ret) then
        return;
    end;

    local v543 = u23.LaneNotes[p540];
    local v544 = (1 / 0);
    local v545 = nil;

    for i = u23.LaneCursor[p540], #v543 do
        local v546 = v543[i];
        local v547 = u23.Chart.Notes[v546];

        if v547.T - v542 > u23.MaxW then
            break;
        end;

        local v548;

        if u23.Judged[v546] then
            v548 = i;
        else
            local math_abs_ret = math.abs(v542 - v547.T);

            if math_abs_ret <= u23.MaxW and math_abs_ret < v544 then
                v545 = v546;
                v548 = i;
                v544 = math_abs_ret;
            else
                v548 = i;
            end;
        end;
    end;

    local v549;

    if v545 then
        v549 = u23.Chart.Notes[v545];
    else
        v549 = nil;
    end;

    if NearMiss.Locked(u23.Lock, v542, v549, u23.MaxW, u23.Poly) then
        local v550 = u23;
        v550.Locked = v550.Locked + 1;

        return;
    end;

    if not v545 then
        nearMiss(p540, v542);

        return;
    end;

    local v551 = u23.Chart.Notes[v545];
    local v552 = v542 - v551.T;
    local math_floor_ret = math.floor(v552 * 1000 + 0.5);
    local v553 = Timing.Judge(math_floor_ret / 1000, u23.Windows);
    u23.Judged[v545] = true;
    local v554 = u23.Chart.Notes[v545];
    local v555 = u23.LastNote[v554.Lane];

    if v555 == nil or v554.T >= u23.Chart.Notes[v555].T then
        u23.LastNote[v554.Lane] = v545;
    end;

    u23.HitAt[p540] = v542;
    u23.UpAt[p540] = nil;
    u23.HitDown[p540] = true;
    local v556 = u23.Chart.Notes[v545];

    if v553 and (v556 and v556.Hold > 0) then
        u23.HeadJ[v545] = v553;
    else
        settle(Timing.Weight(v553));
    end;

    if v553 then
        comboUp();
    else
        u23.Combo = 0;
        u21.combo.Text = "";
    end;

    local v557 = Timing.Label(v553, v552);
    local v558 = Judgement[v557] or (UITheme.Judgement[v557] or Color.Cream);
    showTiming(v553, math_floor_ret);

    if v553 == 1 then
        u26.RecColor[p540] = v558;
        u26.LaneAt[p540] = os_clock_ret;

        if u24.Flash then
            u26.RingAt[p540] = os_clock_ret;
        end;

        if u24.Particles then
            u26.SparkAt[p540] = os_clock_ret;
            u26.SparkSet[p540] = 3 - u26.SparkSet[p540];
        end;
    elseif v553 == 2 then
        u26.LaneAt[p540] = os_clock_ret;
    end;

    if u24.HitSounds and (v553 and (v553 <= 2 and (AudioEngine.DeviceTag() == "pc" and os_clock_ret - u26.LastTick > 0.07))) then
        u26.LastTick = os_clock_ret;
        AudioEngine.PlayUI(v553 == 1 and "HitPerfect" or "HitGreat", 0.7);
    end;

    u23.Cb.Hit(v545, math_floor_ret, v553);

    if not u23 then
        return;
    end;

    if v551.Hold > 0 then
        if v553 then
            u23.Holding[p540] = v545;

            return;
        end;

        u23.Lock = NearMiss.Lock(u23.Lock, u23.Chart.Notes[v545]);
    end;
end;

function u1.Release(p559, p560) -- Line: 3552
    -- upvalues: u23 (ref), Clock (copy), Timing (copy), finishTail (copy), u17 (copy), NearMiss (copy)
    if not u23 then
        return;
    end;

    local v561 = Clock.JudgeTime(u23.Session, p560);

    if u23.HitDown[p559] then
        u23.HitDown[p559] = nil;
        u23.UpAt[p559] = v561;
    end;

    local v562 = u23.Holding[p559];

    if not v562 then
        return;
    end;

    u23.Holding[p559] = nil;
    local v563 = u23.Chart.Notes[v562];
    local v564 = Timing.HoldCompleted(v563.T, v563.Hold, v561);

    if v564 and (v563.Flick and not u23.Flicked[v562]) then
        finishTail(v562, false, u17[v563.Expr], 1);

        return;
    end;

    if not v564 then
        u23.Lock = NearMiss.Lock(u23.Lock, u23.Chart.Notes[v562]);
    end;

    finishTail(v562, v564, nil, Timing.SustainRatio(v563.T, v563.Hold, v561));
end;

function u1.Settle(p565) -- Line: 3588
    -- upvalues: u23 (ref), Clock (copy), finishTail (copy), u17 (copy)
    if not (u23 and (p565 == nil or u23.Session == p565)) then
        return;
    end;

    local v566 = Clock.SongTime(u23.Session) - Clock.AudioOffset;

    for i = 1, 4 do
        local v567 = u23.Holding[i];
        local v568;

        if v567 then
            u23.Holding[i] = nil;
            local v569 = u23.Chart.Notes[v567];

            if v569.Flick and (not u23.Flicked[v567] and v569.FlickT <= v566) then
                finishTail(v567, false, u17[v569.Expr], 1);
            else
                finishTail(v567, true);
            end;

            if not u23 then
                return;
            end;

            v568 = i;
        else
            v568 = i;
        end;
    end;
end;

local function drawBeats(p570, p571, p572, p573) -- Line: 3611
    -- upvalues: u24 (copy), u23 (ref), u8 (ref), Timing (copy), u21 (copy), u14 (ref)
    local v574 = 0;

    if u24.BeatGuide then
        local Plan = u23.Plan;
        local SecPerBeat = Plan.SecPerBeat;
        local v575 = Plan.Meter or 4;
        local v576 = u8 * p573;
        local v577 = (p570 - 0.06) / SecPerBeat;

        if Timing.MusicalBeat then
            v577 = Timing.MusicalBeat(Plan, v577);
        end;

        local math_ceil_ret = math.ceil(v577);

        while v574 < 24 do
            local v578;

            if Timing.ClockBeat then
                v578 = Timing.ClockBeat(Plan, math_ceil_ret);
            else
                v578 = math_ceil_ret;
            end;

            local v579 = v578 * SecPerBeat - p570;

            if p571 < v579 then
                break;
            end;

            v574 = v574 + 1;
            local v580 = u21.Beats[v574];
            local v581 = math_ceil_ret % v575 == 0;

            if v580.Bar ~= v581 then
                v580.Bar = v581;
                v580.Frame.Size = UDim2.new(1, 0, 0, v581 and 3 or 2);
                v580.Frame.BackgroundTransparency = v581 and 0.6 or 0.86;
            end;

            v580.Frame.Position = UDim2.fromOffset(0, (math.floor(v576 - u14 * v579 * p572 + 0.5)));

            if not v580.Shown then
                v580.Shown = true;
                v580.Frame.Visible = true;
            end;

            math_ceil_ret = math_ceil_ret + 1;
        end;
    end;

    for i = v574 + 1, 24 do
        local v582 = u21.Beats[i];
        local v583;

        if v582.Shown then
            v582.Shown = false;
            v582.Frame.Visible = false;
            v583 = i;
        else
            v583 = i;
        end;
    end;
end;

local function drawFX(p584) -- Line: 3652
    -- upvalues: u24 (copy), u21 (copy), NoteFit (copy), u26 (copy), BodyColor (copy), Color (copy), u23 (ref), u13 (copy), u8 (ref), u14 (ref), Judgement (ref), UITheme (copy)
    if u24.Skin and u24.Skin.Effect then
        u21.drawSkin(p584);
    end;

    local v585 = u21.RingBase or 54;
    local math_min_ret = math.min(v585, NoteFit.SPREAD);

    for i = 1, 4 do
        local v586 = u26.RecAt[i];

        if v586 >= 0 then
            local v587 = (p584 - v586) / 0.18;

            if v587 >= 1 then
                u26.RecAt[i] = -1;
                BodyColor(u21.Receptors[i], Color.CharcoalLift);
            else
                BodyColor(u21.Receptors[i], (u26.RecColor[i] or Color.Cream):Lerp(Color.CharcoalLift, v587 * v587));
            end;
        end;

        local v588 = u26.LaneAt[i];

        if v588 >= 0 then
            local v589 = (p584 - v588) / 0.22;
            local v590 = not u24.Skin and 0.93 or u24.Skin.Strip[i];

            if u23 and u23.SoloOn then
                v590 = math.min(v590, 0.86);
            end;

            local math_clamp_ret = math.clamp(1 - (1 - v590) * u24.Opacity / 0.8200000000000001, 0, 1);

            if v589 >= 1 then
                u26.LaneAt[i] = -1;
                u21.Lanes[i].BackgroundTransparency = math_clamp_ret;
            else
                local math_min_ret2 = math.min(u24.Flash and 0.76 or 0.84, math_clamp_ret - 0.02);
                u21.Lanes[i].BackgroundTransparency = math_min_ret2 + (math_clamp_ret - math_min_ret2) * v589;
            end;
        end;

        local v591 = u26.RingAt[i];
        local v592 = u21.Rings[i];

        if v591 >= 0 then
            local v593 = (p584 - v591) / 0.3;

            if v593 >= 1 then
                u26.RingAt[i] = -1;
                v592.Frame.Visible = false;
            else
                local v594 = math_min_ret * 0.85 * (1 - (1 - v593) ^ 3);
                v592.Frame.Size = UDim2.fromOffset(math.floor((u21.RingX or v585) + v594), (math.floor((u21.RingY or v585) + v594)));
                v592.Stroke.Transparency = v593;
                v592.Frame.Visible = true;
            end;
        end;

        local v595 = u26.SparkAt[i];
        local v596;

        if v595 >= 0 then
            local v597 = (p584 - v595) / 0.34;
            local v598 = u21.Sparks[i];

            if v597 >= 1 then
                u26.SparkAt[i] = -1;
                v596 = i;

                for _, v in v598 do
                    v.Visible = false;
                end;
            else
                local v599 = v585 * 0.2 + math_min_ret * 0.85 * (1 - (1 - v597) ^ 2);
                local v600 = u13[u26.SparkSet[i]];
                local v601 = (i - 0.5) / 4;
                v596 = i;

                for i2, v in v598 do
                    local v602 = v600[i2];
                    v.Position = UDim2.new(v601, v602[1] * v599, u8, v602[2] * v599 * u14);
                    v.BackgroundTransparency = v597;
                    v.Visible = true;
                end;
            end;
        else
            v596 = i;
        end;
    end;

    if u26.JudgePop >= 0 then
        local JudgeStyle = u26.JudgeStyle;
        local v603 = not JudgeStyle and 1 or (p584 - u26.JudgePop) / JudgeStyle.Pop;

        if v603 >= 1 or not (u24.Motion and JudgeStyle) then
            u26.JudgePop = -1;
            u21.fbScale.Scale = 1;
            u21.fb.Rotation = not u24.Motion and 0 or u26.JudgeRest;
            u21.fb.Position = u21.fbHome or u21.fb.Position;
        else
            local v604 = v603 - 1;
            local v605 = 1 + (JudgeStyle.Over + 1) * v604 ^ 3 + JudgeStyle.Over * v604 ^ 2;
            u21.fbScale.Scale = math.max(0.05, JudgeStyle.From + (1 - JudgeStyle.From) * v605);
            u21.fb.Rotation = u26.JudgeTurn + (u26.JudgeRest - u26.JudgeTurn) * v605;

            if JudgeStyle.Shake and u21.fbHome then
                local v606 = JudgeStyle.Shake * (1 - v603) * math.sin(v603 * 22) + 0.5;
                local math_floor_ret = math.floor(v606);
                u21.fb.Position = u21.fbHome + UDim2.fromOffset(math_floor_ret, 0);
            end;
        end;
    end;

    if u26.ShineAt >= 0 then
        local v607 = (p584 - u26.ShineAt) / 0.34;
        local ShineLabel = u26.ShineLabel;

        if v607 >= 1 or not ShineLabel then
            u26.ShineAt = -1;

            if ShineLabel then
                u21.fbShine[ShineLabel].Enabled = false;
                ShineLabel.TextColor3 = u26.ShineColor or ShineLabel.TextColor3;
            end;
        else
            u21.fbShine[ShineLabel].Offset = Vector2.new(-1 + 2 * v607, 0);
        end;
    end;

    if u26.StarAt >= 0 then
        local v608 = (p584 - u26.StarAt) / 0.42;

        if v608 >= 1 then
            u26.StarAt = -1;

            for _, v in u21.fbStars do
                v.Visible = false;
            end;
        else
            local v609 = 1 - (1 - v608) ^ 2;
            local v610 = u21.fb.AbsoluteSize.X / math.max(0.05, u21.fbScale.Scale);

            for i, v in u21.fbStars do
                local v611 = u26.StarDir[i];
                v.Position = UDim2.new(0.5, math.floor(v611 * (0.16 + 0.26 * v609) * v610), 0.5, (math.floor(((i == 2 or i == 3) and 1 or -1) * 12 * v609)));
                v.Rotation = v611 * 140 * v609;
                v.TextTransparency = v608 * v608;
                v.TextSize = math.floor(20 - 8 * v608);
                v.Visible = true;
            end;
        end;
    end;

    if u26.JudgeAt >= 0 then
        local v612 = p584 - u26.JudgeAt;

        if v612 > 0.55 then
            local math_clamp_ret = math.clamp((v612 - 0.55) / 0.25, 0, 1);

            for _, v in u21.fbLabels do
                v.TextTransparency = math_clamp_ret;
                v.UIStroke.Transparency = math_clamp_ret;
            end;

            if math_clamp_ret >= 1 then
                u26.JudgeAt = -1;
            end;
        end;
    end;

    if u26.ComboAt >= 0 then
        local ComboBig = u26.ComboBig;
        local v613 = (p584 - u26.ComboAt) / (ComboBig and 0.28 or 0.12);

        if v613 >= 1 or not u24.Motion then
            u26.ComboAt = -1;
            u21.comboScale.Scale = 1;
            u21.combo.Rotation = 0;
            u21.combo.TextColor3 = Color.BrassBright;
        elseif ComboBig then
            local v614 = v613 - 1;
            local v615 = 1 + 2.8 * v614 ^ 3 + 1.8 * v614 ^ 2;
            u21.comboScale.Scale = 1.34 - 0.34 * v615;
            u21.combo.Rotation = u26.ComboTurn * (1 - v615);

            if u24.Flash then
                u21.combo.TextColor3 = Color.Cream:Lerp(Color.BrassBright, (math.min(1, v613 * 1.6)));
            end;
        else
            u21.comboScale.Scale = 1 + 0.1 * (1 - v613) * (1 - v613);
        end;
    end;

    if u26.MileAt >= 0 then
        local v616 = p584 - u26.MileAt;

        if v616 >= 1.3 then
            u26.MileAt = -1;
            u21.mile.Visible = false;
        else
            if u24.Motion then
                local math_clamp_ret = math.clamp(v616 / 0.25, 0, 1);
                u21.mileScale.Scale = 1.4 - (1 - (1 - math_clamp_ret) ^ 3) * 0.4;
            end;

            u21.mile.TextTransparency = v616 <= 0.8 and 0 or (v616 - 0.8) / 0.5;
        end;
    end;

    if u26.SoloAt >= 0 then
        local v617 = (p584 - u26.SoloAt) / 0.3;

        if v617 >= 1 or not u24.Motion then
            u26.SoloAt = -1;
            u21.tagScale.Scale = 1;
        else
            u21.tagScale.Scale = 1 + 0.35 * (1 - v617) ^ 3;
        end;
    end;

    if u26.WarnAt >= 0 then
        local v618 = (p584 - u26.WarnAt) / 0.3;

        if v618 >= 1 or not u24.Motion then
            u26.WarnAt = -1;
            u21.warnScale.Scale = 1;
        else
            u21.warnScale.Scale = 0.85 + 0.15 * (1 - (1 - v618) ^ 3);
        end;
    end;

    if u26.MissAt >= 0 then
        local v619 = (p584 - u26.MissAt) / 0.25;

        if v619 >= 1 then
            u26.MissAt = -1;
            u21.hitLine.BackgroundColor3 = u24.Hit;
        else
            u21.hitLine.BackgroundColor3 = (Judgement.Miss or (UITheme.Judgement.Miss or Color.Cream)):Lerp(u24.Hit, v619);
        end;
    end;

    local v620 = u23.SoloOn == true;

    if u26.EdgeAt >= 0 or u26.EdgeDirty then
        u26.EdgeDirty = false;
        local v621 = 0;

        if u26.EdgeAt >= 0 then
            local v622 = (p584 - u26.EdgeAt) / 0.6;

            if v622 >= 1 then
                u26.EdgeAt = -1;
                u26.EdgeDirty = true;
            else
                v621 = 1 - v622;
            end;
        end;

        local v623;

        if u24.Skin then
            v623 = u24.Skin.Trim;
        elseif v620 then
            v623 = Color.BrassBright;
        else
            v623 = Color.Brass;
        end;

        u21.edge.Color = v623:Lerp(Color.Cream, v621 * 0.5);
        u21.edge.Thickness = (v620 and 3 or 2) + v621 * 2.5;
        u21.edge.Transparency = (v620 and 0.05 or 0.25) * (1 - v621);
    end;
end;

local function updateSolo(p624) -- Line: 3884
    -- upvalues: u23 (ref), setSolo (copy), Timing (copy), u21 (copy), u24 (copy), u26 (copy)
    local math_clamp_ret = math.clamp(2 * (u23.Plan.SecPerBeat * (u23.Plan.Meter or 4)), 3, 8);
    local v625 = (1 / 0);
    local v626 = false;
    local v627 = nil;

    for _, v in u23.Turns do
        v626 = not (v.Improv or (v.StartT > p624 or p624 >= v.EndT)) and true or v626;

        if v.First then
            local v628 = v.StartT - p624;

            if v628 > 0 and (v628 <= (v.Lead or math_clamp_ret) + 0.02 and v628 < v625) then
                v627 = v;
                v625 = v628;
            end;
        end;
    end;

    setSolo(v626);

    if v627 then
        local Plan = u23.Plan;
        local SecPerBeat = Plan.SecPerBeat;
        local v629 = v627.StartT / SecPerBeat;

        if Timing.MusicalBeat then
            v629 = Timing.MusicalBeat(Plan, v629);
        end;

        local v630 = p624 / SecPerBeat;

        if Timing.MusicalBeat then
            v630 = Timing.MusicalBeat(Plan, v630);
        end;

        local math_ceil_ret = math.ceil((v629 - v630) / (Plan.Meter or 4) - 1e-6);
        local math_max_ret = math.max(1, math_ceil_ret);
        local v631 = v627.Improv == true;
        local v632 = (v631 and 100 or 0) + math_max_ret;

        if u23.WarnKey ~= v632 then
            u23.WarnKey = v632;
            u21.warnTitle.Text = v631 and "IMPROVISATION TIME" or "YOUR SOLO IS NEXT";
            u21.warnSub.Text = string.format("%s  ·  in %d bar%s", v631 and "Your improvised solo" or "Your written solo", math_max_ret, math_max_ret == 1 and "" or "s");

            if not u21.warn.Visible then
                u21.warn.Visible = true;
                u21.warnScale.Scale = u24.Motion and 0.85 or 1;
                u26.WarnAt = os.clock();
            end;
        end;
    elseif u21.warn.Visible then
        u21.warn.Visible = false;
        u23.WarnKey = nil;
    end;
end;

local function drawExpr(p633, p634, p635, p636, p637, p638, p639, p640) -- Line: 3926
    -- upvalues: u18 (copy), u23 (ref), u14 (ref), u21 (copy), Color (copy), u8 (ref), table_clone_ret (ref)
    local Expr = p634.Expr;

    if p633.Kind ~= Expr then
        p633.Kind = Expr;
        p633.Tag.Text = u18[Expr] or string.upper(Expr);
    end;

    local v641 = u23.Flicked[p635] == true;
    p633.Tag.Position = UDim2.new((p634.Lane - 0.5) / 4, 0, 0, p636 - u14 * (u21.NoteSize or 46) * 0.55);
    local v642;

    if v641 then
        v642 = Color.BrassBright;
    else
        v642 = Color.Cream;
    end;

    p633.Tag.TextColor3 = v642;
    p633.Tag.Visible = true;
    local Flick = p634.Flick;

    if not (Flick and (p640 and not (v641 or u23.TailDone[p635]))) then
        if p633.Target.Visible then
            p633.Target.Visible = false;
            p633.Link.Visible = false;
        end;

        return;
    end;

    local v643 = u8 * p639 - u14 * math.max(0, (p634.FlickT - p637) * p638);

    if p633.Lane ~= Flick then
        p633.Lane = Flick;
        p633.Ring.Color = table_clone_ret[Flick];
        p633.Link.BackgroundColor3 = table_clone_ret[Flick];
    end;

    local v644 = p634.Lane < Flick and 1 or -1;

    if p633.Dir ~= v644 then
        p633.Dir = v644;
        p633.Arrow.Text = v644 > 0 and ">" or "<";
    end;

    local v645 = (math.min(Flick, p634.Lane) - 0.5) / 4;
    local v646 = (math.max(Flick, p634.Lane) - 0.5) / 4;
    p633.Link.Position = UDim2.new(v645, 0, 0, v643);
    p633.Link.Size = UDim2.new(v646 - v645, 0, 0, 3);
    p633.Target.Position = UDim2.new((Flick - 0.5) / 4, 0, 0, v643);
    p633.Target.Visible = true;
    p633.Link.Visible = true;
end;

local function richEscape(p647) -- Line: 3964
    return string.gsub(p647, "[&<>\"\']", {
        ["&"] = "&amp;",
        ["<"] = "&lt;",
        [">"] = "&gt;",
        ["\""] = "&quot;",
        ["\'"] = "&apos;"
    });
end;

local function soloRestText(p648, p649, p650) -- Line: 3970
    -- upvalues: u23 (ref), Instruments (copy), Chairs (copy), u21 (copy)
    local v651 = {};
    local v652 = u23 and u23.Chart and u23.Chart.Chair;

    for _, v in p648.Featured or {} do
        if v ~= v652 then
            local v653 = u23 and (u23.Plan and u23.Plan.Parts) and u23.Plan.Parts[v];

            if v653 then
                v653 = Instruments.Get(v653.Instrument);
            end;

            local v654 = Chairs.Get(v);
            local v655 = v653 and v653.Name;

            if not v655 then
                if v654 then
                    v655 = v654.Short or v;
                else
                    v655 = v;
                end;
            end;

            if not table.find(v651, v655) then
                table.insert(v651, v655);
            end;
        end;
    end;

    local v656 = #v651 <= 0 and "" or table.concat(v651, " & ") .. "  ·  ";
    local math_floor_ret = math.floor((u21.rest.TextSize or 22) * 0.68 + 0.5);
    local math_max_ret = math.max(12, math_floor_ret);

    return string.format("SOLO · listen\n<font size=\"%d\">%s%s in %d bar%s</font>", math_max_ret, string.gsub(v656, "[&<>\"\']", {
        ["&"] = "&amp;",
        ["<"] = "&lt;",
        [">"] = "&gt;",
        ["\""] = "&quot;",
        ["\'"] = "&apos;"
    }), p650 and "loop again" or "back", p649, p649 == 1 and "" or "s");
end;

local function updateDuck(p657) -- Line: 3994
    -- upvalues: u23 (ref), u24 (copy), u19 (ref), u21 (copy), u8 (ref), restHome (copy)
    local os_clock_ret = os.clock();
    local v658 = u23.Duck or 0;
    local v659 = p657 and 1 or 0;

    if v658 == v659 then
        v659 = v658;
    else
        if u24.Motion then
            local math_min_ret = math.min(0.1, os_clock_ret - (u23.DuckClock or os_clock_ret));

            if v658 < v659 then
                v659 = math.min(v659, v658 + math_min_ret / 0.45);
            else
                v659 = math.max(v659, v658 - math_min_ret / 0.45);
            end;
        end;

        u23.Duck = v659;
    end;

    u23.DuckClock = os_clock_ret;
    local v660;

    if u19 and u21.highway then
        v660 = math.floor(u8 * u21.highway.AbsoluteSize.Y + (u21.RingBase or 54) / 2 + 4);

        if u21.RevUnder then
            v660 = v660 + ((u24.Compact and 22 or 26) + 2);
        end;
    else
        v660 = u21.top.AbsoluteSize.Y;
    end;

    local v661 = v660 + (u24.Compact and 58 or 70);
    local v662 = u21.NB.Stays(u21.TouchOn);
    local v663, v664 = u21.NB.Duck(u21.TouchOn, v659, u21.highway.AbsoluteSize.Y, v661);

    if v664 ~= u21.FadeAt then
        u21.FadeAt = v664;
        u21.highway.BackgroundTransparency = u21.NB.Fade(1 - u24.Opacity, v664 or 0);
    end;

    local v665 = (not v664 or u21.rest.Text == "") and 1 or u21.NB.Strip(v664);

    if v665 ~= u21.StripAt then
        u21.StripAt = v665;
        local rest = u21.rest;
        local rest2 = u21.rest;
        local v666 = u21.NB.Outline(v665 < 1);
        rest.BackgroundTransparency = v665;
        rest2.TextStrokeTransparency = v666;
    end;

    if v663 ~= u21.DuckDrop then
        u21.DuckDrop = v663;
        u21.highway.Position = UDim2.new(0.5, u21.HighX or 0, 1, -8 + v663);
    end;

    local v667;

    if p657 or v659 > 0 then
        v667 = not v662;
    else
        v667 = false;
    end;

    local v668;

    if u23.JoinY then
        v668 = u23.JoinY + 0.5;
    else
        v668 = not v667 and -1 or v660;
    end;

    if v668 ~= u21.RestTop then
        u21.RestTop = v668;
        local rest = u21.rest;
        local v669;

        if u23.JoinY then
            v669 = UDim2.new(0.5, 0, 0, u23.JoinY);
        elseif v667 then
            v669 = UDim2.new(0.5, 0, 0, v660 + (u24.Compact and 28 or 34));
        else
            v669 = restHome();
        end;

        rest.Position = v669;
    end;
end;

local function updateRoom() -- Line: 4044
    -- upvalues: u21 (copy), roomHeight (copy), u24 (copy)
    if u21.NB.On then
        return;
    end;

    local os_clock_ret = os.clock();
    local math_min_ret = math.min(0.1, os_clock_ret - (u21.UpClock or os_clock_ret));
    u21.UpClock = os_clock_ret;
    local v670;

    if u21.gui == nil then
        v670 = false;
    else
        v670 = u21.gui:GetAttribute("Room") == true;
    end;

    if v670 then
        u21.RoomFreeAt = nil;
    elseif not u21.RoomFreeAt then
        u21.RoomFreeAt = os_clock_ret;
    end;

    local UpGrow = u21.UpGrow;
    local RefH = u21.RefH;

    if not (UpGrow and (RefH and u21.highway)) then
        return;
    end;

    local v671 = u21.UpH or UpGrow;
    local v672;

    if v670 then
        v672 = roomHeight();
    elseif v671 < UpGrow then
        if os_clock_ret - u21.RoomFreeAt < 0.4 then
            v672 = v671;
        else
            v672 = UpGrow;
        end;
    else
        v672 = UpGrow;
    end;

    if v671 == v672 then
        return;
    end;

    if v672 < v671 or not u24.Motion then
        u21.UpH = v672;
        local Size = u21.highway.Size;
        local math_floor_ret = math.floor(v672 + 0.5);

        if Size.Y.Scale ~= 0 or Size.Y.Offset ~= math_floor_ret then
            u21.highway.Size = UDim2.new(Size.X.Scale, Size.X.Offset, 0, math_floor_ret);
        end;

        return;
    end;

    local v673 = v671 + math.max(1, (UpGrow - RefH) * math_min_ret / 0.3);
    local math_min_ret2 = math.min(v672, v673);
    u21.UpH = math_min_ret2;
    local Size = u21.highway.Size;
    local math_floor_ret = math.floor(math_min_ret2 + 0.5);

    if Size.Y.Scale ~= 0 or Size.Y.Offset ~= math_floor_ret then
        u21.highway.Size = UDim2.new(Size.X.Scale, Size.X.Offset, 0, math_floor_ret);
    end;
end;

local function duckFrom(p674) -- Line: 4076
    -- upvalues: u23 (ref), Charts (copy)
    local v675 = u23.DuckFrom[p674];

    if v675 then
        return v675;
    end;

    local StartT = p674.StartT;
    local Notes = u23.Chart.Notes;
    local v676 = #Notes;
    local v677 = 1;
    local v678 = 0;

    while v677 <= v676 do
        local v679 = (v677 + v676) // 2;

        if Notes[v679].T < p674.StartT then
            v677 = v679 + 1;
        else
            v676 = v679 - 1;
            v679 = v678;
        end;

        v678 = v679;
    end;

    for i = v678, math.max(1, v678 - 8), -1 do
        local v680 = Notes[i];
        StartT = math.max(StartT, v680.T + v680.Hold + u23.MaxW + (not v680.Flick and 0 or Charts.FLICK_LATE));
        local _ = i;
    end;

    u23.DuckFrom[p674] = StartT;

    return StartT;
end;

function u1.DuckState() -- Line: 4104
    -- upvalues: u23 (ref), u21 (copy)
    local v681 = {
        Duck = u23 and (u23.Duck or 0) or 0,
        Drop = u21.DuckDrop or 0
    };
    local v682;

    if u23 == nil then
        v682 = false;
    else
        v682 = u21.NB.Stays(u21.TouchOn);
    end;

    v681.Stays = v682;

    return v681;
end;

local function midY(p683, p684) -- Line: 4109
    return p683.Position.Y.Scale * p684 + p683.Position.Y.Offset;
end;

function u1.Update() -- Line: 4114
    -- upvalues: u23 (ref), Clock (copy), showJudgement (copy), Judgement (ref), UITheme (copy), Color (copy), missNote (copy), u18 (copy), exprOutcome (copy), Charts (copy), finishTail (copy), u17 (copy), u21 (copy), placeHitLine (copy), Settings (copy), u9 (ref), u8 (ref), takeSlot (copy), u22 (copy), u14 (ref), LaneLook (copy), u24 (copy), BodyFade (copy), takeExtra (copy), drawExpr (copy), u422 (copy), probeFrame (copy), drawBeats (copy), drawFX (copy), drawCard (copy), drawPads (copy), updateSolo (copy), u19 (ref), Timing (copy), duckFrom (copy), updateDuck (copy), updateRoom (copy), soloRestText (copy)
    if not u23 then
        return;
    end;

    local v685 = Clock.SongTime(u23.Session);
    local v686 = v685 - Clock.AudioOffset;
    local v687 = v685 + Clock.VisualOffset;
    local Notes = u23.Chart.Notes;

    for i = 1, 4 do
        local v688 = u23.LaneNotes[i];
        local v689 = u23.LaneCursor[i];
        local v690 = i;

        while v689 <= #v688 do
            local v691 = v688[v689];
            local v692 = Notes[v691];

            if u23.Judged[v691] then
                v689 = v689 + 1;
            else
                if v692.T + u23.MaxW >= v686 then
                    break;
                end;

                showJudgement("Miss", Judgement.Miss or (UITheme.Judgement.Miss or Color.Cream));
                u23.Passed[v691] = true;
                missNote(v691);
                v689 = v689 + 1;

                if not u23 then
                    return;
                end;
            end;
        end;

        u23.LaneCursor[v690] = v689;
        local v693 = u23.Holding[v690];

        if v693 then
            local v694 = Notes[v693];

            if v694.Expr == "Vibrato" and (not u23.Flicked[v693] and v694.FlickT <= v686) then
                u23.Flicked[v693] = true;

                if u18[u23.Chart.Notes[v693].Expr or ""] then
                    local v695 = u23;
                    v695.FlickCount = v695.FlickCount + 1;
                end;

                exprOutcome(v693, true);

                if u23.Cb.Express then
                    u23.Cb.Express(v693);
                end;
            end;

            if v694.T + v694.Hold + ((not v694.Flick or u23.Flicked[v693]) and 0 or Charts.FLICK_LATE) <= v686 then
                u23.Holding[v690] = nil;

                if v694.Flick and not u23.Flicked[v693] then
                    finishTail(v693, false, u17[v694.Expr]);
                else
                    finishTail(v693, true);
                end;
            end;
        end;
    end;

    if not u23 then
        return;
    end;

    local Y = u21.highway.AbsoluteSize.Y;

    if Y ~= u21.PlacedH then
        placeHitLine(Y);
    end;

    local v696 = Settings.Get().NoteSpeed or 1.5;
    local math_max_ret = math.max(0.5, v696);
    local v697 = 1.6 / math_max_ret;
    local v698;

    if u21.Sideways then
        v698 = math.min(v697, u9 * Y / (math_max_ret * 285));
    elseif u21.PxRef then
        v698 = math.min(3.2, u9 * Y / (u21.PxRef * math_max_ret));

        if not u21.UpGrow then
            v698 = math.max(v697, v698);
        end;
    else
        v698 = v697;
    end;

    local v699 = u9 * Y / v698;
    local v700 = u8 * Y;
    local v701 = u23;
    v701.Frame = v701.Frame + 1;
    local Frame = u23.Frame;

    while u23.Next <= #Notes and Notes[u23.Next].T + Notes[u23.Next].Hold < v687 - 0.4 do
        local v702 = u23;
        v702.Next = v702.Next + 1;
    end;

    local Next = u23.Next;

    while Next <= #Notes do
        local v703 = Notes[Next];
        local v704 = v703.T - v687;

        if v698 < v704 then
            break;
        end;

        local v705;

        if u23.Skip[Next] or u23.Judged[Next] and (v703.Hold <= 0 and (v703.Hold <= 0 or u23.Holding[v703.Lane] ~= Next)) then
            v705 = nil;
        else
            v705 = u23.SlotOf[Next] or takeSlot(Next, v703);
        end;

        if v705 then
            local v706 = u22[v705];
            v706.Seen = Frame;
            local v707 = v700 - u14 * v704 * v699;
            local v708 = v706.Shapes[v703.Lane];
            local v709 = u23.Holding[v703.Lane] == Next;
            local v710;

            if v709 then
                v710 = v700;
            else
                v710 = v707;
            end;

            local v711 = false;
            local v712;

            if v703.Hold > 0 and (u23.Judged[Next] and not v709) then
                local v713 = LaneLook.Edge(u24.Style, v703.Lane, u14 < 0) * (u21.RingBase or 54) + 3 + 0.5;
                v712 = v700 - u14 * math.floor(v713);

                if u14 * (v707 - v712) >= 0 then
                    v711 = true;
                else
                    v712 = v710;
                end;
            else
                v712 = v710;
            end;

            if v706.HeadGone ~= v711 then
                v706.HeadGone = v711;
                v708.Holder.Visible = not v711;
            end;

            v708.Holder.Position = UDim2.new((v703.Lane - 0.5) / 4, 0, 0, v710);
            local v714 = u23.Judged[Next] and not v709 and 0.6 or 0;

            if v706.BodyT ~= v714 then
                v706.BodyT = v714;
                BodyFade(v708, v714);
            end;

            if v703.Hold > 0 then
                local v715 = v700 - u14 * (v703.T + v703.Hold - v687) * v699;
                v706.Trail.Position = UDim2.new((v703.Lane - 0.5) / 4, 0, 0, v712);
                v706.Trail.Size = UDim2.new(0, v706.TrailW, 0, (math.max(0, u14 * (v712 - v715))));
            end;

            local v716 = u18[v703.Expr or ""] ~= nil;

            if v706.Striped ~= v716 then
                v706.Striped = v716;
                v706.Stripes.Enabled = v716;
            end;

            if v716 and not v711 then
                local v717 = u23.XOf[Next];
                local v718;

                if v717 then
                    v718 = u21.Expr[v717];
                else
                    v718 = takeExtra(Next);
                end;

                if v718 then
                    v718.Seen = Frame;
                    drawExpr(v718, v703, Next, v710, v687, v699, Y, v709 or not u23.Judged[Next]);
                end;

                if not u23.ExprHinted[v703.Expr] then
                    u23.ExprHinted[v703.Expr] = true;
                    u422.first(Next, v703);
                end;

                local Card = u21.Card;

                if Card.Root.Visible and not (Card.Closing or (Card.Note ~= nil or (Card.Kind ~= v703.Expr or u23.Judged[Next]))) then
                    Card.Note = Next;
                    u422.fill(Card, v703.Expr, Card.Mode, v703);
                end;
            end;
        end;

        Next = Next + 1;
    end;

    for i = 1, #u22 do
        local v719 = u22[i];
        local v720;

        if v719.Note and v719.Seen ~= Frame then
            if v719.Note and u23 then
                u23.SlotOf[v719.Note] = nil;
            end;

            v719.Note = nil;
            v719.Trail.Visible = false;
            v720 = i;

            for _, v in v719.Shapes do
                v.Holder.Visible = false;
            end;

            v719.Visible = false;
        else
            v720 = i;
        end;
    end;

    for i = 1, 8 do
        local v721 = u21.Expr[i];
        local v722;

        if v721.Note and v721.Seen ~= Frame then
            if v721.Note and u23 then
                u23.XOf[v721.Note] = nil;
            end;

            v721.Note = nil;
            v721.Tag.Visible = false;
            v721.Target.Visible = false;
            v721.Link.Visible = false;
            v722 = i;
        else
            v722 = i;
        end;
    end;

    if u23.Probe then
        probeFrame(u23.Probe);
    end;

    drawBeats(v687, v698, v699, Y);
    drawFX(os.clock());
    drawCard(os.clock());
    drawPads();
    updateSolo(v685);
    local Plan = u23.Plan;
    local SecPerBeat = Plan.SecPerBeat;
    local math_clamp_ret = math.clamp(v685 / (Plan.EndBeat * SecPerBeat), 0, 1);
    u21.fill.Size = UDim2.fromScale(math_clamp_ret, 1);
    u21.playhead.Position = UDim2.fromScale(math_clamp_ret, 0.5);
    local v723 = v685 / SecPerBeat;
    local v724 = "";

    for _, v in Plan.Sections do
        if v.StartBeat <= v723 and v723 < v.EndBeat then
            v724 = v.Name;
        end;
    end;

    if u23.SecName ~= v724 then
        u23.SecName = v724;
        u21.section.Text = string.upper(v724);
    end;

    local v725 = (1 / 0);

    for i = 1, 4 do
        local v726 = u23.LaneNotes[i][u23.LaneCursor[i]];
        local v727;

        if v726 and not u23.Skip[v726] then
            v725 = math.min(v725, Notes[v726].T);
            v727 = i;
        else
            v727 = i;
        end;
    end;

    local v728 = v725 - v686;
    local v729 = Plan.Meter or 4;
    local v730 = u23.Chart.Silent or {};
    local v731 = 0;
    local v732 = 0;
    local v733 = 0;
    local v734 = 0;
    local v735 = nil;

    for i, v in v730 do
        if v.StartT - 0.05 <= v686 and v686 < v.EndT - 0.05 then
            v734 = v.EndBeat;
            v733 = i;
            v735 = v;

            for i2 = i + 1, #v730 do
                if v730[i2].StartBeat > v734 + 0.001 then
                    break;
                end;

                v734 = math.max(v734, v730[i2].EndBeat);
                local _ = i2;
            end;

            break;
        end;
    end;

    local v736 = false;

    if not v735 then
        for _, v in u23.Chart.Rejoin or {} do
            if v.StartT - 0.05 <= v686 and v686 < v.EndT - 0.05 then
                v736 = true;
                break;
            end;
        end;
    end;

    local v737 = Clock.HeardTime(u23.Session);
    local JoinIn = u23.JoinIn;

    if JoinIn then
        if u23.FromT == nil then
            JoinIn = false;
        else
            JoinIn = v737 < u23.FromT;
        end;
    end;

    if JoinIn then
        v735 = nil;
    else
        u23.JoinY = nil;
    end;

    local v738;

    if v735 and (u23.ToT and v734 * SecPerBeat > u23.ToT + 0.001) then
        v734 = u23.ToT / SecPerBeat;
        v738 = true;
    else
        v738 = false;
    end;

    if JoinIn then
        local math_ceil_ret = math.ceil(u23.FromT - v737);
        v732 = math.max(1, math_ceil_ret);
        v731 = v732 + 1000000;
        local Y2 = u21.highway.AbsoluteSize.Y;
        local v739;

        if u19 and u21.RowTop then
            local RowTop = u21.RowTop;
            local v740;

            if u19 and u21.highway then
                v740 = math.floor(u8 * u21.highway.AbsoluteSize.Y + (u21.RingBase or 54) / 2 + 4);

                if u21.RevUnder then
                    v740 = v740 + ((u24.Compact and 22 or 26) + 2);
                end;
            else
                v740 = u21.top.AbsoluteSize.Y;
            end;

            v739 = (RowTop - v740 - 46) / 1.3;
        else
            v739 = (1 / 0);
        end;

        local math_min_ret = math.min(Y2 * 0.14, v739);
        local math_clamp_ret2 = math.clamp(math_min_ret, 34, 64);
        u23.JoinSize = math.floor(math_clamp_ret2);
        local v741 = (u23.JoinSize * 1.3 + 30) / 2;

        if u19 then
            local v742 = u21.RowTop or Y2;
            local math_min_ret2 = math.min(v742 * 0.68, v742 - v741 - 8);
            local v743;

            if u19 and u21.highway then
                v743 = math.floor(u8 * u21.highway.AbsoluteSize.Y + (u21.RingBase or 54) / 2 + 4);

                if u21.RevUnder then
                    v743 = v743 + ((u24.Compact and 22 or 26) + 2);
                end;
            else
                v743 = u21.top.AbsoluteSize.Y;
            end;

            local math_max_ret2 = math.max(math_min_ret2, v743 + 8 + v741);
            u23.JoinY = math.floor(math_max_ret2);
        else
            local math_max_ret2 = math.max(Y2 * 0.32, u21.top.AbsoluteSize.Y + 8 + v741);
            u23.JoinY = math.floor(math_max_ret2);
        end;
    elseif u21.warn.Visible then
        v731 = 0;
    elseif v735 and v685 >= 0 then
        local v744;

        if Timing.MusicalBeat then
            v744 = Timing.MusicalBeat(Plan, v734);
        else
            v744 = v734;
        end;

        local v745 = v686 / SecPerBeat;

        if Timing.MusicalBeat then
            v745 = Timing.MusicalBeat(Plan, v745);
        end;

        local math_ceil_ret = math.ceil((v744 - v745) / v729 - 1e-6);
        v732 = math.max(1, math_ceil_ret);
        v731 = -(v733 * 1000 + math.min(v732, 999));
    elseif v737 < 0 or u23.FromT and v737 < u23.FromT then
        local v746 = (u23.FromT or 0) - v737;
        local v747 = (u23.FromT or 0) / SecPerBeat;
        local v748;

        if Timing.SecPerBeatAt then
            v748 = Timing.SecPerBeatAt(Plan, v747);
        else
            v748 = Plan.SecPerBeat;
        end;

        local math_ceil_ret = math.ceil(v746 / v748);
        v731 = not (u23.ShowCount and (math_ceil_ret >= 1 and math_ceil_ret <= v729)) and 1 or 1000 + (v729 - math_ceil_ret + 1);
        v732 = v729 - math_ceil_ret + 1;
    elseif v736 and v728 < (1 / 0) then
        v731 = 2;
    elseif v728 > 4 and v728 < (1 / 0) then
        local v749 = v725 / SecPerBeat;

        if Timing.MusicalBeat then
            v749 = Timing.MusicalBeat(Plan, v749);
        end;

        local v750 = v686 / SecPerBeat;

        if Timing.MusicalBeat then
            v750 = Timing.MusicalBeat(Plan, v750);
        end;

        v732 = math.ceil((v749 - v750) / v729);

        if v732 <= 2 then
            v731 = 2;
        else
            v731 = v732 + 2000;
        end;
    elseif v728 == (1 / 0) and (v685 > 0 and u23.ToT) then
        v731 = 4;
    end;

    local v751;

    if v735 and (v685 >= 0 and not u21.warn.Visible) then
        local v752 = v734 * SecPerBeat;
        local v753;

        if Timing.SecPerBeatAt then
            v753 = Timing.SecPerBeatAt(Plan, v734);
        else
            v753 = Plan.SecPerBeat;
        end;

        local v754 = v753 * v729;

        while v733 > 1 and v730[v733 - 1].EndBeat >= v730[v733].StartBeat - 0.001 do
            v733 = v733 - 1;
        end;

        local v755 = duckFrom(v730[v733]);

        if v752 - v755 >= 2 * v754 + 0.9 and v755 <= v686 then
            v751 = v752 - v686 > v754 + 0.45;
        else
            v751 = false;
        end;
    else
        v751 = false;
    end;

    updateDuck(v751);
    updateRoom();

    if u23.RestKey ~= v731 then
        u23.RestKey = v731;
        local v756 = "";
        u21.rest.Size = UDim2.new(1, -20, 0, v731 < 1000000 and 60 or u23.JoinSize * 1.3 + 40);

        if v731 >= 1000000 then
            v756 = string.format("You join in\n<font size=\"%d\">%d</font>", u23.JoinSize, v732);
        elseif v731 > 1000 and v731 < 2000 then
            v756 = tostring(v732);
        elseif v731 == 1 then
            v756 = "Get ready";
        elseif v731 == 2 then
            v756 = "Get ready...";
        elseif v731 > 2000 then
            v756 = string.format("Rest  -  %d bars", v732);
        elseif v731 == 4 then
            v756 = "Loop again in a moment...";
        elseif v731 < 0 then
            v756 = soloRestText(v735, v732, v738);
        end;

        u21.rest.Text = v756;
    end;

    local v757 = false;

    if u19 then
        local combo = u21.combo;
        local v758 = combo.Position.Y.Scale * Y + combo.Position.Y.Offset;
        local TextSize = u21.combo.TextSize;
        local v759, v760;

        if u21.warn.Visible then
            local warn = u21.warn;

            if math.abs(v758 - (warn.Position.Y.Scale * Y + warn.Position.Y.Offset)) < (TextSize + 66) / 2 + 4 then
                v757 = true;
            elseif u21.rest.Text ~= "" then
                v759 = u21.rest.TextBounds.Y;

                if v759 < 1 then
                    v759 = u21.rest.Size.Y.Offset;
                end;

                v760 = u21.rest;
                v757 = math.abs(v758 - (v760.Position.Y.Scale * Y + v760.Position.Y.Offset)) < (TextSize + v759) / 2 + 4;
            end;
        elseif u21.rest.Text ~= "" then
            v759 = u21.rest.TextBounds.Y;

            if v759 < 1 then
                v759 = u21.rest.Size.Y.Offset;
            end;

            v760 = u21.rest;
            v757 = math.abs(v758 - (v760.Position.Y.Scale * Y + v760.Position.Y.Offset)) < (TextSize + v759) / 2 + 4;
        end;
    end;

    if u21.combo.Visible == v757 then
        u21.combo.Visible = not v757;
    end;
end;

return u1;