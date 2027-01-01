-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local LaneLooks = require(Shared:WaitForChild("LaneLooks"));
local UITheme = require(Shared.UITheme);
local LaneLook = require(script.Parent.Parent:WaitForChild("Gameplay"):WaitForChild("LaneLook"));
local u1 = {};
local Color = UITheme.Color;
local LANES = LaneLooks.LANES;
u1.PHRASE = 8;
u1.BPM = 108;
u1.Notes = { { 0, 1 }, { 0.5, 2 }, { 1, 3 }, { 1.5, 4, 0, true }, { 2, 2, 1.5 }, { 2.5, 3 }, { 3, 4 }, { 4, 1, 0, true }, { 4, 4, 0, true }, { 4.5, 3 }, { 5, 2 }, { 5.5, 1 }, { 6, 3, 1.25 }, { 6.5, 1 }, { 7, 2 }, { 7.5, 4 } };
u1.AHEAD = 3.2;

local function corner(p2, p3) -- Line: 27
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = p3;
    UICorner.Parent = p2;
end;

local function frame(p4, p5, p6, p7, p8) -- Line: 33
    local Frame = Instance.new("Frame");
    Frame.Name = p5;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p6;
    Frame.BackgroundColor3 = p7;
    Frame.BackgroundTransparency = p8 or 0;
    Frame.Parent = p4;

    return Frame;
end;

local function palette(p9, p10) -- Line: 45
    -- upvalues: LaneLooks (copy), Color (copy), LaneLook (copy)
    local u11 = LaneLooks.Skin(p9);
    local v12 = LaneLooks.Colors(p9, p10);
    local v13 = {
        Skin = u11,
        Lanes = v12
    };

    if u11 and u11.Notes ~= u11.Lanes then
        v12 = u11.Notes;
    end;

    v13.Notes = v12;
    v13.Lines = not u11 and {} or u11.Lines;
    v13.Accent = u11 and u11.Accent or Color.Cream;
    local v14;

    if u11 then
        v14 = u11.Trim;
    else
        v14 = Color.Brass;
    end;

    v13.Trim = v14;
    local v15;

    if u11 then
        v15 = u11.Hit;
    else
        v15 = Color.BrassBright;
    end;

    v13.Hit = v15;

    function v13.Strip(p16) -- Line: 51
        -- upvalues: u11 (copy), LaneLooks (ref)
        if u11 then
            return u11.Strip[p16];
        end;

        return LaneLooks.STRIP;
    end;

    v13.Gloss = LaneLook.GlossOf(u11);
    v13.Seq = LaneLook.TrimOf(u11);

    return v13;
end;

function u1.new(u17, p18, p19) -- Line: 59
    -- upvalues: LaneLooks (copy), Color (copy), LANES (copy), LaneLook (copy), UITheme (copy), u1 (copy), palette (copy), RunService (copy)
    local v20 = p19 and (p19.Z or 1) or 1;
    local u21 = {
        Active = false,
        Style = "Original",
        Beat = 0,
        Id = LaneLooks.Default
    };
    local Black = Color.Black;
    local Frame = Instance.new("Frame");
    Frame.Name = "LanePreview";
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = v20;
    Frame.BackgroundColor3 = Black;
    Frame.BackgroundTransparency = 1;
    Frame.Parent = p18;
    Frame.Size = UDim2.fromScale(1, 1);
    u21.Frame = Frame;
    local Black2 = Color.Black;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Lanes";
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = v20;
    Frame2.BackgroundColor3 = Black2;
    Frame2.BackgroundTransparency = 0.25;
    Frame2.Parent = Frame;
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Position = UDim2.fromScale(0.5, 0.5);
    Frame2.Size = UDim2.new(1, -24, 1, -20);
    Frame2.ClipsDescendants = true;
    local UDim_new_ret = UDim.new(0, 6);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim_new_ret;
    UICorner.Parent = Frame2;
    local UISizeConstraint = Instance.new("UISizeConstraint");
    UISizeConstraint.MaxSize = Vector2.new(340, 4000);
    UISizeConstraint.Parent = Frame2;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Thickness = 2;
    UIStroke.Transparency = 0.1;
    UIStroke.Parent = Frame2;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Enabled = false;
    UIGradient.Rotation = 35;
    UIGradient.Parent = UIStroke;
    local u22 = {};
    local u23 = {};

    for i = 1, LANES do
        local Black3 = Color.Black;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Strip" .. i;
        Frame3.BorderSizePixel = 0;
        Frame3.ZIndex = v20 + 1;
        Frame3.BackgroundColor3 = Black3;
        Frame3.BackgroundTransparency = 0;
        Frame3.Parent = Frame2;
        Frame3.Position = UDim2.fromScale((i - 1) / LANES, 0);
        Frame3.Size = UDim2.fromScale(1 / LANES, 1);
        u22[i] = Frame3;
        local v24;

        if i > 1 then
            local Brass = Color.Brass;
            local Frame4 = Instance.new("Frame");
            Frame4.Name = "Div";
            Frame4.BorderSizePixel = 0;
            Frame4.ZIndex = v20 + 1;
            Frame4.BackgroundColor3 = Brass;
            Frame4.BackgroundTransparency = 0.7;
            Frame4.Parent = Frame3;
            Frame4.Size = UDim2.new(0, 1, 1, 0);
            v24 = i;
        else
            v24 = i;
        end;
    end;

    local BrassBright = Color.BrassBright;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "HitLine";
    Frame3.BorderSizePixel = 0;
    Frame3.ZIndex = v20 + 2;
    Frame3.BackgroundColor3 = BrassBright;
    Frame3.BackgroundTransparency = 0;
    Frame3.Parent = Frame2;
    Frame3.AnchorPoint = Vector2.new(0, 0.5);
    Frame3.Size = UDim2.new(1, 0, 0, 3);

    for i = 1, LANES do
        local v25 = LaneLook.Shape(Frame2, i, 40, Color.CharcoalLift, u21.Style);
        LaneLook.Outline(v25, Color.Cream, 3, 0);
        v25.Holder.Name = "Button" .. i;
        v25.Holder.ZIndex = v20 + 3;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Key";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = UITheme.Font.MonoBold;
        TextLabel.TextSize = 15;
        TextLabel.TextColor3 = Color.Cream;
        TextLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        TextLabel.Position = UDim2.fromScale(0.5, 0.5);
        TextLabel.Size = UDim2.fromOffset(44, 18);
        TextLabel.ZIndex = v20 + 4;
        TextLabel.Text = p19 and p19.Labels and (p19.Labels(i) or "") or "";
        TextLabel.Parent = v25.Holder;
        v25.Key = TextLabel;
        u23[i] = v25;
        local _ = i;
    end;

    local u26 = {};

    for i, v in u1.Notes do
        local Cream = Color.Cream;
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Hold";
        Frame4.BorderSizePixel = 0;
        Frame4.ZIndex = v20 + 4;
        Frame4.BackgroundColor3 = Cream;
        Frame4.BackgroundTransparency = 0.35;
        Frame4.Parent = Frame2;
        Frame4.AnchorPoint = Vector2.new(0.5, 1);
        Frame4.Visible = false;
        local UDim_new_ret2 = UDim.new(0, 6);
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim_new_ret2;
        UICorner2.Parent = Frame4;
        local v27 = LaneLook.Shape(Frame2, v[2], 36, Color.Cream, u21.Style);
        LaneLook.Outline(v27, Color.Cream, 2, 1);
        v27.Holder.Name = "Note";
        v27.Holder.ZIndex = v20 + 5;
        v27.Holder.Visible = false;
        u26[i] = {
            Shape = v27,
            Bar = Frame4,
            Beat = v[1],
            Lane = v[2],
            Hold = v[3] or 0,
            Acc = v[4] == true
        };
    end;

    local u28 = palette(u21.Id);
    local u29 = 0;
    local u30 = 0;
    local u31 = 36;
    local u32 = 0;
    local u33 = 12;

    local function layout() -- Line: 134
        -- upvalues: u17 (copy), u29 (ref), u30 (ref), Frame2 (copy), LANES (ref), u31 (ref), u32 (ref), Frame3 (copy), u23 (copy), LaneLook (ref), u26 (copy), u33 (ref), u21 (copy)
        local math_max_ret = math.max(0.01, u17.Scale or 1);
        u29 = Frame2.AbsoluteSize.X / math_max_ret;
        u30 = Frame2.AbsoluteSize.Y / math_max_ret;

        if u29 < 20 or u30 < 20 then
            return;
        end;

        local v34 = u29 / LANES;
        local math_clamp_ret = math.clamp(v34 * 0.74, 20, 54);
        local math_floor_ret = math.floor(math_clamp_ret);
        u31 = math.floor(math_floor_ret * 0.86);
        u32 = u30 - math.max(math_floor_ret / 2 + 14, u30 * 0.14);
        Frame3.Position = UDim2.fromOffset(0, u32);

        for i, v in u23 do
            LaneLook.Fit(v, math_floor_ret, v34);
            v.Holder.Position = UDim2.new((i - 0.5) / LANES, 0, 0, u32);
            local Key = v.Key;
            local math_floor_ret2 = math.floor(math_floor_ret * 15 / 54 + 0.5);
            Key.TextSize = math.clamp(math_floor_ret2, 11, 15);
        end;

        for _, v in u26 do
            LaneLook.Fit(v.Shape, u31, v34);
        end;

        local math_floor_ret2 = math.floor(u31 * 0.34);
        u33 = math.max(4, math_floor_ret2);

        if u21.Style == "Pill" then
            local v35 = LaneLook.Extent("Pill", u31, v34) * 0.42;
            local math_floor_ret3 = math.floor(v35);
            u33 = math.max(u33, math_floor_ret3);
        end;

        u21.Draw(u21.Beat);
    end;

    local u36 = {};

    local function paint() -- Line: 161
        -- upvalues: u28 (ref), LANES (ref), u22 (copy), LaneLook (ref), u23 (copy), Frame3 (copy), UIStroke (copy), UIGradient (copy), u26 (copy), u21 (copy), Color (ref)
        local v37 = u28;

        for i = 1, LANES do
            u22[i].BackgroundColor3 = v37.Lanes[i];
            u22[i].BackgroundTransparency = v37.Strip(i);
            LaneLook.LineColor(u23[i], v37.Lanes[i]);
            local _ = i;
        end;

        Frame3.BackgroundColor3 = v37.Hit;
        UIStroke.Color = v37.Trim;
        UIGradient.Enabled = v37.Seq ~= nil;

        if v37.Seq then
            UIGradient.Color = v37.Seq;
        end;

        for _, v in u26 do
            local v38 = v37.Lines[v.Lane];
            LaneLook.Dress(v.Shape, u21.Style, v37.Gloss);
            LaneLook.BodyColor(v.Shape, v37.Notes[v.Lane]);
            local v39;

            if v.Acc then
                v39 = v37.Accent;
            else
                v39 = v38 or Color.Cream;
            end;

            LaneLook.LineColor(v.Shape, v39);
            LaneLook.LineFade(v.Shape, (v.Acc or v38) and 0 or 1);
            v.Bar.BackgroundColor3 = v37.Lanes[v.Lane];
        end;
    end;

    function u21.Draw(p40) -- Line: 185
        -- upvalues: u21 (copy), u30 (ref), u32 (ref), u1 (ref), u26 (copy), LANES (ref), u33 (ref), u23 (copy), LaneLook (ref), Color (ref), u28 (ref), u22 (copy)
        u21.Beat = p40;

        if u30 < 20 then
            return;
        end;

        local v41 = u32 / u1.AHEAD;
        local v42 = {};

        for _, v in u26 do
            local v43 = (v.Beat - p40) % u1.PHRASE;

            if v.Hold > 0 and u1.PHRASE - v.Hold < v43 then
                v43 = v43 - u1.PHRASE;
            end;

            local v44 = -((v.Beat - p40) % u1.PHRASE - u1.PHRASE);

            if v44 < 0.4 or v43 < 0 then
                v42[v.Lane] = math.max(v42[v.Lane] or 0, v43 < 0 and 1 or 1 - v44 / 0.4);
            end;

            local v45 = v43 < u1.AHEAD + 0.5;
            v.Shape.Holder.Visible = v45;
            local v46 = u32 - math.max(0, v43) * v41;

            if v45 then
                v.Shape.Holder.Position = UDim2.new((v.Lane - 0.5) / LANES, 0, 0, v46);
            end;

            if v45 then
                v45 = v.Hold > 0;
            end;

            v.Bar.Visible = v45;

            if v.Bar.Visible then
                v.Bar.Position = UDim2.new((v.Lane - 0.5) / LANES, 0, 0, v46);
                local Bar = v.Bar;
                local UDim2_fromOffset = UDim2.fromOffset;
                local v47 = (v.Hold + math.min(0, v43)) * v41;
                local math_floor_ret = math.floor(v47);
                Bar.Size = UDim2_fromOffset(u33, (math.max(0, math_floor_ret)));
            end;
        end;

        for i, v in u23 do
            local v48 = v42[i] or 0;
            LaneLook.BodyColor(v, Color.CharcoalLift:Lerp(u28.Lanes[i], v48 * 0.85));
            u22[i].BackgroundTransparency = u28.Strip(i) - 0.14 * v48;
        end;
    end;

    local function move(p49) -- Line: 221
        -- upvalues: u28 (ref), LaneLooks (ref), u36 (copy), u23 (copy), LaneLook (ref), LANES (ref), u22 (copy), u26 (copy), UIGradient (copy)
        local Skin = u28.Skin;

        if not (Skin and (Skin.Effect and LaneLooks.Move(Skin, p49, u36))) then
            return;
        end;

        for i, v in u23 do
            LaneLook.LineColor(v, u36[i]);
        end;

        if Skin.Effect ~= "Rainbow" then
            UIGradient.Offset = Vector2.new(-1 + 2 * (p49 / LaneLooks.SWEEP % 1), 0);

            return;
        end;

        for i = 1, LANES do
            u28.Lanes[i] = u36[i];
            u22[i].BackgroundColor3 = u36[i];
            local _ = i;
        end;

        for _, v in u26 do
            LaneLook.BodyColor(v.Shape, u36[v.Lane]);
            v.Bar.BackgroundColor3 = u36[v.Lane];
        end;

        UIGradient.Rotation = p49 * 40 % 360;
    end;

    function u21.Show(p50) -- Line: 245
        -- upvalues: LaneLooks (ref), u21 (copy), u23 (copy), LaneLook (ref), u28 (ref), palette (ref), paint (copy), layout (copy)
        local v51 = LaneLooks.StyleOf(p50.Style);
        u21.Still = p50.Still == true;

        if v51 ~= u21.Style then
            u21.Style = v51;

            for _, v in u23 do
                LaneLook.Dress(v, v51);
            end;
        end;

        u21.Id = p50.Skin or LaneLooks.Default;
        u28 = palette(u21.Id, p50.Mode);
        paint();
        layout();

        if u21.Still then
            u21.Draw(1.1);
        end;
    end;

    local u52 = nil;

    function u21.SetActive(p53) -- Line: 264
        -- upvalues: u21 (copy), u52 (ref), RunService (ref), move (copy), u1 (ref)
        local v54 = p53 == true;

        if v54 == u21.Active then
            return;
        end;

        u21.Active = v54;

        if u52 then
            u52:Disconnect();
            u52 = nil;
        end;

        if v54 then
            local u55 = 0;
            u52 = RunService.RenderStepped:Connect(function(p56) -- Line: 276
                -- upvalues: u21 (ref), u55 (ref), move (ref), u1 (ref)
                if u21.Still then
                    return;
                end;

                local os_clock_ret = os.clock();

                if os_clock_ret - u55 >= 0.05 then
                    u55 = os_clock_ret;
                    move(os_clock_ret);
                end;

                u21.Draw((u21.Beat + p56 * u1.BPM / 60) % u1.PHRASE);
            end);
        end;
    end;

    u21.Move = move;
    Frame2:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout);
    paint();
    layout();

    function u21.DevState() -- Line: 295
        -- upvalues: u21 (copy), u29 (ref), u30 (ref), u31 (ref)
        return {
            Style = u21.Style,
            Skin = u21.Id,
            Active = u21.Active,
            W = u29,
            H = u30,
            Note = u31
        };
    end;

    return u21;
end;

function u1.Row(p57, p58, p59) -- Line: 302
    -- upvalues: Color (copy), LANES (copy), LaneLook (copy), palette (copy), LaneLooks (copy)
    local Black = Color.Black;
    local Frame = Instance.new("Frame");
    Frame.Name = "ButtonRow";
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p58;
    Frame.BackgroundColor3 = Black;
    Frame.BackgroundTransparency = 0.35;
    Frame.Parent = p57;
    Frame.Size = UDim2.new(1, 0, 0, p59);
    local UDim_new_ret = UDim.new(0, 12);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim_new_ret;
    UICorner.Parent = Frame;
    local u60 = {};

    for i = 1, LANES do
        local v61 = LaneLook.Shape(Frame, i, 40, Color.Cream, "Original");
        LaneLook.Outline(v61, Color.Cream, 2, 1);
        LaneLook.Fit(v61, 40, 76);
        v61.Holder.Position = UDim2.new(0.5, (i - (LANES + 1) / 2) * 78, 0.5, 0);
        v61.Holder.ZIndex = p58 + 1;
        u60[i] = v61;
        local _ = i;
    end;

    return {
        Frame = Frame,

        Show = function(p62, p63, p64) -- Line: 316, Name: Show
            -- upvalues: palette (ref), u60 (copy), LaneLook (ref), LaneLooks (ref), Color (ref)
            local v65 = palette(p63, p64);

            for i, v in u60 do
                LaneLook.Dress(v, LaneLooks.StyleOf(p62), v65.Gloss);
                LaneLook.BodyColor(v, v65.Notes[i]);
                LaneLook.LineColor(v, v65.Lines[i] or Color.Cream);
                LaneLook.LineFade(v, v65.Lines[i] and 0 or 1);
            end;
        end
    };
end;

return u1;