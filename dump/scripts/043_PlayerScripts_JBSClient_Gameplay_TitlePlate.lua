-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local GuiService = game:GetService("GuiService");
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local UITheme = require(Shared.UITheme);
local TitleStyles = require(Shared.TitleStyles);
local u1 = nil;
pcall(function() -- Line: 41
    -- upvalues: u1 (ref)
    u1 = require(script.Parent.Parent:WaitForChild("Core"):WaitForChild("Settings"));
end);
local u2 = {};
local Height = TitleStyles.Height;
u2.Height = Height;
u2.TextSize = 14;
u2.Row = 28;
u2.RowTop = 4;
u2.Tallest = TitleStyles.Tallest;

function u2.HeightFor(p3) -- Line: 58
    -- upvalues: Height (copy), u2 (copy)
    return math.floor(Height * p3 / u2.TextSize + 0.5);
end;

local Color3_new_ret = Color3.new(1, 1, 1);

local function make(p4, p5, p6) -- Line: 69
    local Instance_new_ret = Instance.new(p4);

    for i, v in p5 do
        Instance_new_ret[i] = v;
    end;

    Instance_new_ret.Parent = p6;

    return Instance_new_ret;
end;

local function round(p7) -- Line: 78
    return math.floor(p7 + 0.5);
end;

local u8 = {};

local function fontOf(u9) -- Line: 83
    -- upvalues: u8 (copy), UITheme (copy)
    local v10 = u9.Font .. "|" .. (u9.Weight or "") .. "|" .. tostring(u9.Italic == true);
    local v11 = u8[v10];

    if not v11 then
        local v12;
        v12, v11 = pcall(function() -- Line: 87
            -- upvalues: u9 (copy)
            local Font_fromEnum_ret = Font.fromEnum(Enum.Font[u9.Font]);
            local v13;

            if u9.Weight then
                v13 = Enum.FontWeight[u9.Weight];
            else
                v13 = Font_fromEnum_ret.Weight;
            end;

            local v14;

            if u9.Italic then
                v14 = Enum.FontStyle.Italic;
            else
                v14 = Enum.FontStyle.Normal;
            end;

            return Font.new(Font_fromEnum_ret.Family, v13, v14);
        end);

        if not v12 then
            v11 = UITheme.Font.BodyBold;
        end;

        u8[v10] = v11;
    end;

    return v11;
end;

local Vector2_new_ret = Vector2.new(-1.3, 0);
local u15 = {};
local u16 = nil;

local function reduced() -- Line: 105
    -- upvalues: u1 (ref), GuiService (copy)
    if u1 and u1.Get().ReducedMotion == true then
        return true;
    end;

    local success, result = pcall(function() -- Line: 109
        -- upvalues: GuiService (ref)
        return GuiService.ReducedMotionEnabled;
    end);

    if success then
        success = result == true;
    end;

    return success;
end;

local function inView(p17, p18) -- Line: 116
    if not p17:IsDescendantOf(game) then
        return nil;
    end;

    while p17 and p17:IsA("GuiObject") do
        if not p17.Visible then
            return false;
        end;

        p17 = p17.Parent;
    end;

    if not (p17 and (p17:IsA("LayerCollector") and p17.Enabled)) then
        return false;
    end;

    if not p17:IsA("BillboardGui") then
        return true;
    end;

    local v19 = p17.Adornee or p17.Parent;

    if not (p18 and (v19 and (v19:IsA("BasePart") and (v19.Position - p18.CFrame.Position).Magnitude <= 60))) then
        return false;
    end;

    local _, v20 = p18:WorldToViewportPoint(v19.Position);

    return v20;
end;

local function band(p21, p22) -- Line: 142
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0, p21),
        ColorSequenceKeypoint.new(0.38, p21),
        ColorSequenceKeypoint.new(0.5, p22),
        ColorSequenceKeypoint.new(0.62, p21),
        ColorSequenceKeypoint.new(1, p21)
    });
end;

local u71 = {
    Sheen = function(p23, p24, p25) -- Line: 153, Name: Sheen
        -- upvalues: TitleStyles (copy), Color3_new_ret (copy), Vector2_new_ret (copy), band (copy)
        local v26 = TitleStyles.Color(p24.Text);
        local v27 = TitleStyles.Color(p24.Lit or "#FFFFFF");
        p25.TextColor3 = Color3_new_ret;
        local v28 = {
            Rotation = 18,
            Offset = Vector2_new_ret,
            Color = band(v26, v27)
        };
        local UIGradient = Instance.new("UIGradient");

        for i, v in v28 do
            UIGradient[i] = v;
        end;

        UIGradient.Parent = p25;
        local u29 = p24.Period or 5;
        local u30 = false;

        return function(p31) -- Line: 159
            -- upvalues: u29 (copy), UIGradient (copy), u30 (ref), Vector2_new_ret (ref)
            local v32 = p31 % u29;

            if v32 >= 1.3 then
                if u30 then
                    UIGradient.Offset = Vector2_new_ret;
                    u30 = false;
                end;

                return;
            end;

            UIGradient.Offset = Vector2.new(-1.1 + 2.2 * v32 / 1.3, 0);
            u30 = true;
        end, function() -- Line: 168
            -- upvalues: UIGradient (copy), Vector2_new_ret (ref), u30 (ref)
            UIGradient.Offset = Vector2_new_ret;
            u30 = false;
        end;
    end,

    Neon = function(p33, p34, u35, u36) -- Line: 175, Name: Neon
        -- upvalues: TitleStyles (copy)
        local u37 = p34.StrokeAlpha or 0.35;
        local u38 = p34.Period or 2.4;
        local u39 = TitleStyles.Color(p34.Text);
        local u40 = TitleStyles.Color(p34.Lit or p34.Text);

        return function(p41) -- Line: 179
            -- upvalues: u38 (copy), u36 (copy), u37 (copy), u35 (copy), u39 (copy), u40 (copy)
            local math_sin_ret = math.sin(p41 * 2 * 3.141592653589793 / u38);
            local v42;

            if p41 % 6.7 < 0.24 then
                v42 = math.floor(p41 * 24) % 2 == 0;
            else
                v42 = false;
            end;

            u36.Transparency = v42 and 0.85 or math.clamp(u37 - math_sin_ret * 0.2, 0.05, 0.9);
            u35.TextTransparency = v42 and 0.45 or 0;
            u35.TextColor3 = u39:Lerp(u40, math_sin_ret * 0.25 + 0.25);
        end, function() -- Line: 185
            -- upvalues: u36 (copy), u37 (copy), u35 (copy), u39 (copy)
            u36.Transparency = u37;
            u35.TextTransparency = 0;
            u35.TextColor3 = u39;
        end;
    end,

    Pulse = function(p43, p44, u45) -- Line: 193, Name: Pulse
        -- upvalues: TitleStyles (copy)
        local u46 = TitleStyles.Color(p44.Text);
        local u47 = TitleStyles.Color(p44.Lit or "#FFFFFF");
        local u48 = p44.Period or 3;

        return function(p49) -- Line: 196
            -- upvalues: u45 (copy), u46 (copy), u47 (copy), u48 (copy)
            u45.TextColor3 = u46:Lerp(u47, 0.5 - math.cos(p49 * 2 * 3.141592653589793 / u48) * 0.5);
        end, function() -- Line: 198
            -- upvalues: u45 (copy), u46 (copy)
            u45.TextColor3 = u46;
        end;
    end,

    Beat = function(p50, p51, u52, u53) -- Line: 204, Name: Beat
        -- upvalues: TitleStyles (copy)
        local u54 = TitleStyles.Color(p51.Text);
        local u55 = TitleStyles.Color(p51.Lit or "#FFFFFF");
        local u56 = p51.Period or 1.2;
        local u57 = p51.StrokeAlpha or 0.2;

        return function(p58) -- Line: 208
            -- upvalues: u56 (copy), u52 (copy), u54 (copy), u55 (copy), u53 (copy), u57 (copy)
            local math_max_ret = math.max(0, 1 - p58 % u56 / u56 * 3.5);
            u52.TextColor3 = u54:Lerp(u55, math_max_ret);
            u53.Transparency = u57 + (1 - math_max_ret) * 0.25;
        end, function() -- Line: 213
            -- upvalues: u52 (copy), u54 (copy), u53 (copy), u57 (copy)
            u52.TextColor3 = u54;
            u53.Transparency = u57;
        end;
    end,

    Marquee = function(p59, p60, p61) -- Line: 220, Name: Marquee
        -- upvalues: TitleStyles (copy), Color3_new_ret (copy)
        local v62 = TitleStyles.Color(p60.Text);
        local v63 = TitleStyles.Color(p60.Lit or "#FFFFFF");
        p61.TextColor3 = Color3_new_ret;
        local v64 = {};

        for i = 0, 5 do
            local v65;

            if i % 2 == 0 then
                v65 = v63;
            else
                v65 = v62;
            end;

            table.insert(v64, ColorSequenceKeypoint.new(i / 6, v65));
            local ColorSequenceKeypoint_new = ColorSequenceKeypoint.new;
            local math_min_ret = math.min(1, (i + 1) / 6 - 0.001);
            table.insert(v64, ColorSequenceKeypoint_new(math_min_ret, v65));
            local _ = i;
        end;

        v64[#v64] = ColorSequenceKeypoint.new(1, v64[#v64].Value);
        local v66 = {
            Color = ColorSequence.new(v64),
            Offset = Vector2.zero
        };
        local UIGradient = Instance.new("UIGradient");

        for i, v in v66 do
            UIGradient[i] = v;
        end;

        UIGradient.Parent = p61;
        local u67 = p60.Period or 0.9;
        local u68 = -1;

        return function(p69) -- Line: 233
            -- upvalues: u67 (copy), u68 (ref), UIGradient (copy)
            local v70 = math.floor(p69 / (u67 / 2)) % 2;

            if v70 ~= u68 then
                u68 = v70;
                UIGradient.Offset = Vector2.new(v70 / 6, 0);
            end;
        end, function() -- Line: 239
            -- upvalues: UIGradient (copy), u68 (ref)
            UIGradient.Offset = Vector2.zero;
            u68 = -1;
        end;
    end
};

local function rest(p72) -- Line: 245
    if p72.Moved then
        p72.Moved = false;

        for _, v in p72.Rests do
            v();
        end;
    end;
end;

local function runLoop() -- Line: 254
    -- upvalues: u16 (ref), RunService (copy), u1 (ref), GuiService (copy), u15 (copy), inView (copy)
    if u16 then
        return;
    end;

    local u73 = 0;
    local u74 = 0.5;
    u16 = RunService.Heartbeat:Connect(function(p75) -- Line: 259
        -- upvalues: u73 (ref), u74 (ref), u1 (ref), GuiService (ref), u15 (ref), inView (ref), u16 (ref)
        u73 = u73 + p75;

        if u73 < 0.041666666666666664 then
            return;
        end;

        u74 = u74 + u73;
        u73 = 0;

        if u74 >= 0.5 then
            u74 = 0;
            local workspace_CurrentCamera = workspace.CurrentCamera;
            local v76;

            if u1 and u1.Get().ReducedMotion == true then
                v76 = true;
            else
                local v77;
                v76, v77 = pcall(function() -- Line: 109
                    -- upvalues: GuiService (ref)
                    return GuiService.ReducedMotionEnabled;
                end);

                if v76 then
                    v76 = v77 == true;
                end;
            end;

            for i in u15 do
                local v78 = inView(i.Frame, workspace_CurrentCamera);
                local v79;

                if v78 == true then
                    v79 = not v76;
                else
                    v79 = false;
                end;

                i.InView = v79;
                i.Missed = v78 ~= nil and 0 or (i.Missed or 0) + 1;

                if i.Missed >= 2 then
                    u15[i] = nil;
                end;

                if not i.InView and i.Moved then
                    i.Moved = false;

                    for _, v in i.Rests do
                        v();
                    end;
                end;
            end;

            if next(u15) == nil then
                u16:Disconnect();
                u16 = nil;

                return;
            end;
        end;

        local os_clock_ret = os.clock();

        for i in u15 do
            if i.InView then
                i.Moved = true;

                for _, v in i.Steps do
                    v(os_clock_ret);
                end;
            end;
        end;
    end);
end;

local function enlist(p80) -- Line: 300
    -- upvalues: u15 (copy), u16 (ref), RunService (copy), u1 (ref), GuiService (copy), inView (copy)
    if p80.Steps and (#p80.Steps > 0 and not u15[p80]) then
        p80.Missed = 0;
        p80.InView = false;
        u15[p80] = true;

        if u16 then
            return;
        end;

        local u81 = 0;
        local u82 = 0.5;
        u16 = RunService.Heartbeat:Connect(function(p83) -- Line: 259
            -- upvalues: u81 (ref), u82 (ref), u1 (ref), GuiService (ref), u15 (ref), inView (ref), u16 (ref)
            u81 = u81 + p83;

            if u81 < 0.041666666666666664 then
                return;
            end;

            u82 = u82 + u81;
            u81 = 0;

            if u82 >= 0.5 then
                u82 = 0;
                local workspace_CurrentCamera = workspace.CurrentCamera;
                local v84;

                if u1 and u1.Get().ReducedMotion == true then
                    v84 = true;
                else
                    local v85;
                    v84, v85 = pcall(function() -- Line: 109
                        -- upvalues: GuiService (ref)
                        return GuiService.ReducedMotionEnabled;
                    end);

                    if v84 then
                        v84 = v85 == true;
                    end;
                end;

                for i in u15 do
                    local v86 = inView(i.Frame, workspace_CurrentCamera);
                    local v87;

                    if v86 == true then
                        v87 = not v84;
                    else
                        v87 = false;
                    end;

                    i.InView = v87;
                    i.Missed = v86 ~= nil and 0 or (i.Missed or 0) + 1;

                    if i.Missed >= 2 then
                        u15[i] = nil;
                    end;

                    if not i.InView and i.Moved then
                        i.Moved = false;

                        for _, v in i.Rests do
                            v();
                        end;
                    end;
                end;

                if next(u15) == nil then
                    u16:Disconnect();
                    u16 = nil;

                    return;
                end;
            end;

            local os_clock_ret = os.clock();

            for i in u15 do
                if i.InView then
                    i.Moved = true;

                    for _, v in i.Steps do
                        v(os_clock_ret);
                    end;
                end;
            end;
        end);
    end;
end;

function u2.Chain(p88) -- Line: 310
    local v89 = 1;

    while p88 and p88:IsA("GuiBase2d") do
        local v90 = p88:FindFirstChildOfClass("UIScale");

        if v90 then
            v89 = v89 * v90.Scale;
        end;

        p88 = p88.Parent;
    end;

    return math.max(v89, 0.01);
end;

local function drawPlain(p91, p92, p93, p94) -- Line: 324
    -- upvalues: TitleStyles (copy), Color3_new_ret (copy), Height (copy), UITheme (copy)
    local Frame = p91.Frame;
    Frame.AutomaticSize = Enum.AutomaticSize.X;
    Frame.Size = UDim2.fromOffset(0, p92);
    local Color = TitleStyles.Color;
    local v95 = {
        Name = "Body",
        BorderSizePixel = 0,
        BackgroundColor3 = Color3_new_ret,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, p92)
    };
    local Frame2 = Instance.new("Frame");

    for i, v in v95 do
        Frame2[i] = v;
    end;

    Frame2.Parent = Frame;
    local v96 = {
        CornerRadius = UDim.new(0, (math.floor(6 * p92 / Height + 0.5)))
    };
    local UICorner = Instance.new("UICorner");

    for i, v in v96 do
        UICorner[i] = v;
    end;

    UICorner.Parent = Frame2;
    local v97 = {
        Rotation = 90,
        Color = ColorSequence.new(Color(TitleStyles.NeutralFill[1]), Color(TitleStyles.NeutralFill[2]))
    };
    local UIGradient = Instance.new("UIGradient");

    for i, v in v97 do
        UIGradient[i] = v;
    end;

    UIGradient.Parent = Frame2;
    local v98 = {
        Thickness = math.max(1, 1.5 * p92 / Height),
        Color = Color(TitleStyles.NeutralBorder),
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    };
    local UIStroke = Instance.new("UIStroke");

    for i, v in v98 do
        UIStroke[i] = v;
    end;

    UIStroke.Parent = Frame2;
    pcall(function() -- Line: 333
        -- upvalues: UIStroke (copy)
        UIStroke.BorderStrokePosition = Enum.BorderStrokePosition.Inner;
    end);
    local math_floor_ret = math.floor(8 * p92 / Height + 0.5);
    local v99 = {
        PaddingLeft = UDim.new(0, math_floor_ret),
        PaddingRight = UDim.new(0, math_floor_ret)
    };
    local UIPadding = Instance.new("UIPadding");

    for i, v in v99 do
        UIPadding[i] = v;
    end;

    UIPadding.Parent = Frame2;
    local v100 = {
        Name = "Text",
        BackgroundTransparency = 1,
        TextWrapped = false,
        TextStrokeTransparency = 0.5,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromScale(0, 1),
        Text = p93,
        FontFace = UITheme.Font.BodyBold
    };
    local math_floor_ret2 = math.floor(p91.TextSize * p92 / p91.Height + 0.01);
    v100.TextSize = math.max(1, math_floor_ret2);
    v100.TextColor3 = Color(p94.Text);
    v100.TextStrokeColor3 = Color(p94.Stroke);
    local TextLabel = Instance.new("TextLabel");

    for i, v in v100 do
        TextLabel[i] = v;
    end;

    TextLabel.Parent = Frame2;
end;

local function draw(p101, p102) -- Line: 345
    -- upvalues: u15 (copy), TitleStyles (copy), drawPlain (copy), Vector2_new_ret (copy), u16 (ref), RunService (copy), u1 (ref), GuiService (copy), inView (copy), u2 (copy), Height (copy), fontOf (copy), u71 (copy)
    local Frame = p101.Frame;
    p101.Drawn = p102;

    if p101.Moved then
        p101.Moved = false;

        for _, v in p101.Rests do
            v();
        end;
    end;

    p101.Steps = {};
    p101.Rests = {};
    p101.Moved = false;
    p101.Lay = nil;
    u15[p101] = nil;
    Frame:ClearAllChildren();
    local Title = p101.Title;
    Frame.Visible = Title ~= "";
    Frame.AutomaticSize = Enum.AutomaticSize.None;
    Frame.Size = UDim2.fromOffset(0, p102);

    if Title == "" then
        return;
    end;

    local v103 = TitleStyles.Get(Title);
    local v104 = TitleStyles.Layout(v103, p102);

    if not v104 then
        drawPlain(p101, p102, Title, v103);

        return;
    end;

    p101.Lay = v104;
    local Plate = v103.Plate;
    local Color = TitleStyles.Color;
    local math_floor_ret = math.floor(v104.Width + 0.5);
    Frame.Size = UDim2.fromOffset(math_floor_ret, p102);
    local v105 = {
        Name = "Art",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 1,
        Image = TitleStyles.Sheets[Plate.Sheet] or "",
        ImageRectOffset = Vector2.new(Plate.Rect[1], Plate.Rect[2]),
        ImageRectSize = Vector2.new(Plate.Rect[3], Plate.Rect[4]),
        Position = UDim2.fromOffset(0, -math.floor(v104.Above + 0.5)),
        Size = UDim2.fromOffset(math_floor_ret, (math.floor(Plate.Rect[4] * v104.K + 0.5)))
    };
    local ImageLabel = Instance.new("ImageLabel");

    for i, v in v105 do
        ImageLabel[i] = v;
    end;

    ImageLabel.Parent = Frame;
    local Text = v104.Text;

    if v103.Shine then
        local v106 = {
            Name = "Shine",
            BorderSizePixel = 0,
            ZIndex = 2,
            BackgroundColor3 = Color(v103.Shine),
            Position = UDim2.fromOffset(math.floor(Text[1] + 0.5), (math.floor(Text[2] + 0.5))),
            Size = UDim2.fromOffset(math.floor(Text[3] + 0.5), (math.floor(Text[4] + 0.5)))
        };
        local Frame2 = Instance.new("Frame");

        for i, v in v106 do
            Frame2[i] = v;
        end;

        Frame2.Parent = Frame;
        local v107 = {
            Rotation = 20,
            Offset = Vector2_new_ret,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.4, 1),
                NumberSequenceKeypoint.new(0.5, v103.ShineAlpha or 0.72),
                NumberSequenceKeypoint.new(0.6, 1),
                NumberSequenceKeypoint.new(1, 1)
            })
        };
        local UIGradient = Instance.new("UIGradient");

        for i, v in v107 do
            UIGradient[i] = v;
        end;

        UIGradient.Parent = Frame2;
        local u108 = (v103.Period or 5) * 2;
        local u109 = false;
        table.insert(p101.Steps, function(p110) -- Line: 392
            -- upvalues: u108 (copy), UIGradient (copy), u109 (ref), Vector2_new_ret (ref)
            local v111 = (p110 + 0.6) % u108;

            if v111 >= 1.3 then
                if u109 then
                    UIGradient.Offset = Vector2_new_ret;
                    u109 = false;
                end;

                return;
            end;

            UIGradient.Offset = Vector2.new(-1.1 + 2.2 * v111 / 1.3, 0);
            u109 = true;
        end);
        table.insert(p101.Rests, function() -- Line: 402
            -- upvalues: UIGradient (copy), Vector2_new_ret (ref), u109 (ref)
            UIGradient.Offset = Vector2_new_ret;
            u109 = false;
        end);
    end;

    if v103.NoText then
        if p101.Steps and (#p101.Steps > 0 and not u15[p101]) then
            p101.Missed = 0;
            p101.InView = false;
            u15[p101] = true;

            if u16 then
                return;
            end;

            local u112 = 0;
            local u113 = 0.5;
            u16 = RunService.Heartbeat:Connect(function(p114) -- Line: 259
                -- upvalues: u112 (ref), u113 (ref), u1 (ref), GuiService (ref), u15 (ref), inView (ref), u16 (ref)
                u112 = u112 + p114;

                if u112 < 0.041666666666666664 then
                    return;
                end;

                u113 = u113 + u112;
                u112 = 0;

                if u113 >= 0.5 then
                    u113 = 0;
                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    local v115;

                    if u1 and u1.Get().ReducedMotion == true then
                        v115 = true;
                    else
                        local v116;
                        v115, v116 = pcall(function() -- Line: 109
                            -- upvalues: GuiService (ref)
                            return GuiService.ReducedMotionEnabled;
                        end);

                        if v115 then
                            v115 = v116 == true;
                        end;
                    end;

                    for i in u15 do
                        local v117 = inView(i.Frame, workspace_CurrentCamera);
                        local v118;

                        if v117 == true then
                            v118 = not v115;
                        else
                            v118 = false;
                        end;

                        i.InView = v118;
                        i.Missed = v117 ~= nil and 0 or (i.Missed or 0) + 1;

                        if i.Missed >= 2 then
                            u15[i] = nil;
                        end;

                        if not i.InView and i.Moved then
                            i.Moved = false;

                            for _, v in i.Rests do
                                v();
                            end;
                        end;
                    end;

                    if next(u15) == nil then
                        u16:Disconnect();
                        u16 = nil;

                        return;
                    end;
                end;

                local os_clock_ret = os.clock();

                for i in u15 do
                    if i.InView then
                        i.Moved = true;

                        for _, v in i.Steps do
                            v(os_clock_ret);
                        end;
                    end;
                end;
            end);
        end;

        return;
    end;

    local v119 = v104.TextSize * math.min(1, p101.TextSize / p101.Height / (u2.TextSize / Height)) + 0.01;
    local math_floor_ret2 = math.floor(v119);
    local math_max_ret = math.max(1, math_floor_ret2);

    if v103.Shadow then
        local math_floor_ret3 = math.floor(math_max_ret * 0.07 + 0.5);
        local math_max_ret2 = math.max(1, math_floor_ret3);
        local v120 = {
            Name = "Shadow",
            BackgroundTransparency = 1,
            TextWrapped = false,
            ZIndex = 3,
            Position = UDim2.fromOffset(math.floor(Text[1] + 0.5) + math_max_ret2, math.floor(Text[2] + 0.5) + math_max_ret2),
            Size = UDim2.fromOffset(math.floor(Text[3] + 0.5), (math.floor(Text[4] + 0.5))),
            Text = Title,
            FontFace = fontOf(v103),
            TextSize = math_max_ret,
            TextColor3 = Color3.new(0, 0, 0),
            TextTransparency = v103.Shadow,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center
        };
        local TextLabel = Instance.new("TextLabel");

        for i, v in v120 do
            TextLabel[i] = v;
        end;

        TextLabel.Parent = Frame;
    end;

    local v121 = {
        Name = "Text",
        BackgroundTransparency = 1,
        TextWrapped = false,
        Position = UDim2.fromOffset(math.floor(Text[1] + 0.5), (math.floor(Text[2] + 0.5))),
        Size = UDim2.fromOffset(math.floor(Text[3] + 0.5), (math.floor(Text[4] + 0.5))),
        Text = Title,
        FontFace = fontOf(v103),
        TextSize = math_max_ret,
        TextColor3 = Color(v103.Text),
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        ZIndex = v103.Shadow and 4 or 3
    };
    local TextLabel = Instance.new("TextLabel");

    for i, v in v121 do
        TextLabel[i] = v;
    end;

    TextLabel.Parent = Frame;
    local v122 = {
        Color = Color(v103.Stroke),
        Transparency = v103.StrokeAlpha or 0.2,
        Thickness = math.max(1, (v103.StrokeSize or 1.2) * p102 / Height),
        LineJoinMode = Enum.LineJoinMode.Round
    };
    local UIStroke = Instance.new("UIStroke");

    for i, v in v122 do
        UIStroke[i] = v;
    end;

    UIStroke.Parent = TextLabel;
    local v123 = v103.Anim and u71[v103.Anim];

    if v123 then
        local v124, v125 = v123(p101, v103, TextLabel, UIStroke);
        table.insert(p101.Steps, v124);
        table.insert(p101.Rests, v125);
    end;

    if p101.Steps and (#p101.Steps > 0 and not u15[p101]) then
        p101.Missed = 0;
        p101.InView = false;
        u15[p101] = true;

        if u16 then
            return;
        end;

        local u126 = 0;
        local u127 = 0.5;
        u16 = RunService.Heartbeat:Connect(function(p128) -- Line: 259
            -- upvalues: u126 (ref), u127 (ref), u1 (ref), GuiService (ref), u15 (ref), inView (ref), u16 (ref)
            u126 = u126 + p128;

            if u126 < 0.041666666666666664 then
                return;
            end;

            u127 = u127 + u126;
            u126 = 0;

            if u127 >= 0.5 then
                u127 = 0;
                local workspace_CurrentCamera = workspace.CurrentCamera;
                local v129;

                if u1 and u1.Get().ReducedMotion == true then
                    v129 = true;
                else
                    local v130;
                    v129, v130 = pcall(function() -- Line: 109
                        -- upvalues: GuiService (ref)
                        return GuiService.ReducedMotionEnabled;
                    end);

                    if v129 then
                        v129 = v130 == true;
                    end;
                end;

                for i in u15 do
                    local v131 = inView(i.Frame, workspace_CurrentCamera);
                    local v132;

                    if v131 == true then
                        v132 = not v129;
                    else
                        v132 = false;
                    end;

                    i.InView = v132;
                    i.Missed = v131 ~= nil and 0 or (i.Missed or 0) + 1;

                    if i.Missed >= 2 then
                        u15[i] = nil;
                    end;

                    if not i.InView and i.Moved then
                        i.Moved = false;

                        for _, v in i.Rests do
                            v();
                        end;
                    end;
                end;

                if next(u15) == nil then
                    u16:Disconnect();
                    u16 = nil;

                    return;
                end;
            end;

            local os_clock_ret = os.clock();

            for i in u15 do
                if i.InView then
                    i.Moved = true;

                    for _, v in i.Steps do
                        v(os_clock_ret);
                    end;
                end;
            end;
        end);
    end;
end;

local u133 = {
    Left = 0,
    Center = 0.5,
    Right = 1
};

function u2.Build(p134, p135, p136) -- Line: 445
    -- upvalues: u133 (copy), Height (copy), u2 (copy), TitleStyles (copy), draw (copy), u15 (copy), u16 (ref), RunService (copy), u1 (ref), GuiService (copy), inView (copy)
    local v137 = p136 or {};
    local v138 = u133[v137.Align or "Center"] or 0.5;
    local u139 = {
        Title = "",
        MaxWidth = nil,
        Natural = nil,
        Height = v137.Height or Height,
        Even = v137.Even == true,
        Steps = {},
        Rests = {}
    };
    u139.TextSize = v137.TextSize or math.floor(u139.Height * u2.TextSize / Height + 0.5);
    local v140 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Visible = false,
        Name = v137.Name or "TitlePlate",
        Size = UDim2.fromOffset(0, u139.Height),
        AnchorPoint = v137.AnchorPoint or Vector2.new(v138, 0.5),
        Position = v137.Position or UDim2.fromScale(v138, 0.5),
        ZIndex = v137.ZIndex or 1,
        LayoutOrder = v137.LayoutOrder or 0
    };
    local Frame = Instance.new("Frame");

    for i, v in v140 do
        Frame[i] = v;
    end;

    Frame.Parent = nil;
    u139.Frame = Frame;

    function u139.Width() -- Line: 456
        -- upvalues: u139 (copy), Frame (copy), u2 (ref)
        if u139.Lay then
            return math.floor(u139.Lay.Width + 0.5);
        end;

        return Frame.AbsoluteSize.X / u2.Chain(Frame);
    end;

    function u139.Above() -- Line: 462
        -- upvalues: u139 (copy)
        return (not u139.Lay or u139.Title == "") and 0 or math.ceil(u139.Lay.Above);
    end;

    function u139.Below() -- Line: 465
        -- upvalues: u139 (copy)
        return (not u139.Lay or u139.Title == "") and 0 or math.ceil(u139.Lay.Below);
    end;

    function u139.RowTop() -- Line: 470
        -- upvalues: u2 (ref), u139 (copy)
        local RowTop = u2.RowTop;
        local v141 = u139.Above() + 1;

        return math.max(RowTop, v141);
    end;

    function u139.RowHeight() -- Line: 473
        -- upvalues: u139 (copy), u2 (ref)
        local v142 = u139.Drawn or u139.Height;
        local Row = u2.Row;
        local v143 = u139.RowTop() + v142 + u139.Below() + 1;

        return math.max(Row, v143);
    end;

    local function fit() -- Line: 479
        -- upvalues: u139 (copy), TitleStyles (ref), draw (ref)
        if u139.Title == "" then
            return;
        end;

        if u139.Drawn == u139.Height then
            local v144 = u139.Width();

            if v144 > 4 then
                u139.Natural = v144;
            end;
        end;

        local v145 = TitleStyles.FitHeight(u139.Height, u139.Natural, u139.MaxWidth, u139.Even and u139.Lay ~= nil, 12);

        if v145 ~= u139.Drawn then
            draw(u139, v145);

            if u139.OnFit then
                u139.OnFit();
            end;
        end;
    end;

    local u146 = false;

    local function fitSoon() -- Line: 499
        -- upvalues: u146 (ref), Frame (copy), fit (copy)
        if not u146 then
            u146 = true;
            task.defer(function() -- Line: 502
                -- upvalues: u146 (ref), Frame (ref), fit (ref)
                u146 = false;

                if Frame.Parent then
                    fit();
                end;
            end);
        end;
    end;

    function u139.SetTitle(p147) -- Line: 511
        -- upvalues: u139 (copy), u15 (ref), u16 (ref), RunService (ref), u1 (ref), GuiService (ref), inView (ref), Frame (copy), draw (ref), fit (copy), u146 (ref)
        local v148 = type(p147) ~= "string" and "" or p147;

        if v148 == u139.Title and u139.Drawn then
            local v149 = u139;

            if v149.Steps and (#v149.Steps > 0 and not u15[v149]) then
                v149.Missed = 0;
                v149.InView = false;
                u15[v149] = true;

                if u16 then
                    return;
                end;

                local u150 = 0;
                local u151 = 0.5;
                u16 = RunService.Heartbeat:Connect(function(p152) -- Line: 259
                    -- upvalues: u150 (ref), u151 (ref), u1 (ref), GuiService (ref), u15 (ref), inView (ref), u16 (ref)
                    u150 = u150 + p152;

                    if u150 < 0.041666666666666664 then
                        return;
                    end;

                    u151 = u151 + u150;
                    u150 = 0;

                    if u151 >= 0.5 then
                        u151 = 0;
                        local workspace_CurrentCamera = workspace.CurrentCamera;
                        local v153;

                        if u1 and u1.Get().ReducedMotion == true then
                            v153 = true;
                        else
                            local v154;
                            v153, v154 = pcall(function() -- Line: 109
                                -- upvalues: GuiService (ref)
                                return GuiService.ReducedMotionEnabled;
                            end);

                            if v153 then
                                v153 = v154 == true;
                            end;
                        end;

                        for i in u15 do
                            local v155 = inView(i.Frame, workspace_CurrentCamera);
                            local v156;

                            if v155 == true then
                                v156 = not v153;
                            else
                                v156 = false;
                            end;

                            i.InView = v156;
                            i.Missed = v155 ~= nil and 0 or (i.Missed or 0) + 1;

                            if i.Missed >= 2 then
                                u15[i] = nil;
                            end;

                            if not i.InView and i.Moved then
                                i.Moved = false;

                                for _, v in i.Rests do
                                    v();
                                end;
                            end;
                        end;

                        if next(u15) == nil then
                            u16:Disconnect();
                            u16 = nil;

                            return;
                        end;
                    end;

                    local os_clock_ret = os.clock();

                    for i in u15 do
                        if i.InView then
                            i.Moved = true;

                            for _, v in i.Steps do
                                v(os_clock_ret);
                            end;
                        end;
                    end;
                end);
            end;

            return;
        end;

        u139.Title = v148;
        u139.Natural = nil;
        Frame:SetAttribute("Title", v148);
        draw(u139, u139.Height);

        if u139.Lay and u139.MaxWidth then
            fit();

            return;
        end;

        if not u146 then
            u146 = true;
            task.defer(function() -- Line: 502
                -- upvalues: u146 (ref), Frame (ref), fit (ref)
                u146 = false;

                if Frame.Parent then
                    fit();
                end;
            end);
        end;
    end;

    function u139.SetHeight(p157, p158) -- Line: 526
        -- upvalues: u2 (ref), Height (ref), u139 (copy), draw (ref), fit (copy), u146 (ref), Frame (copy)
        local v159 = p158 or math.floor(p157 * u2.TextSize / Height + 0.5);

        if p157 ~= u139.Height or v159 ~= u139.TextSize then
            u139.Height = p157;
            u139.TextSize = v159;
            u139.Natural = nil;
            draw(u139, p157);

            if u139.Lay and u139.MaxWidth then
                fit();

                return;
            end;

            if not u146 then
                u146 = true;
                task.defer(function() -- Line: 502
                    -- upvalues: u146 (ref), Frame (ref), fit (ref)
                    u146 = false;

                    if Frame.Parent then
                        fit();
                    end;
                end);
            end;
        end;
    end;

    function u139.SetMaxWidth(p160) -- Line: 538
        -- upvalues: u139 (copy), Frame (copy), fitSoon (copy), fit (copy), u146 (ref)
        u139.MaxWidth = p160;

        if p160 and not u139.Watch then
            u139.Watch = Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitSoon);
        end;

        if u139.Lay then
            fit();

            return;
        end;

        if not u146 then
            u146 = true;
            task.defer(function() -- Line: 502
                -- upvalues: u146 (ref), Frame (ref), fit (ref)
                u146 = false;

                if Frame.Parent then
                    fit();
                end;
            end);
        end;
    end;

    function u139.Destroy() -- Line: 550
        -- upvalues: u15 (ref), u139 (copy), Frame (copy)
        u15[u139] = nil;
        Frame:Destroy();
    end;

    u139.SetTitle(p135);

    if v137.MaxWidth then
        u139.SetMaxWidth(v137.MaxWidth);
    end;

    Frame.Parent = p134;

    return u139;
end;

function u2.DevState() -- Line: 564
    -- upvalues: u15 (copy), u16 (ref), u1 (ref), GuiService (copy)
    local v161 = 0;
    local v162 = 0;

    for i in u15 do
        v161 = v161 + 1;

        if i.InView then
            v162 = v162 + 1;
        end;
    end;

    local v163 = {
        Shining = v161,
        InView = v162,
        Loop = u16 ~= nil
    };
    local v164;

    if u1 and u1.Get().ReducedMotion == true then
        v164 = true;
    else
        local v165;
        v164, v165 = pcall(function() -- Line: 109
            -- upvalues: GuiService (ref)
            return GuiService.ReducedMotionEnabled;
        end);

        if v164 then
            v164 = v165 == true;
        end;
    end;

    v163.Reduced = v164;

    return v163;
end;

return u2;