-- Decompiled with Potassium's decompiler.

local u1 = {};
local Color3_new_ret = Color3.new(0, 0, 0);
u1.PILL_TALL = 0.46;
u1.PILL_GAP = 8;
u1.Gloss = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(190, 190, 190));
u1.Metal = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 252, 236)),
    ColorSequenceKeypoint.new(0.36, Color3.fromRGB(255, 238, 196)),
    ColorSequenceKeypoint.new(0.52, Color3.fromRGB(212, 178, 118)),
    ColorSequenceKeypoint.new(0.64, Color3.fromRGB(255, 246, 214)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(222, 190, 136))
});
u1.MetalSoft = ColorSequence.new(Color3.fromRGB(255, 252, 236), Color3.fromRGB(222, 188, 130));

function u1.GlossOf(p2) -- Line: 35
    -- upvalues: u1 (copy)
    if p2 and p2.Effect == "Shine" then
        return u1.Metal;
    end;

    return u1.Gloss;
end;

local u3 = {
    Shine = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(200, 160, 110)),
        ColorSequenceKeypoint.new(0.4, Color3.fromRGB(200, 160, 110)),
        ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
        ColorSequenceKeypoint.new(0.6, Color3.fromRGB(200, 160, 110)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 160, 110))
    })
};
local v4 = {};

for i = 0, 6 do
    v4[i + 1] = ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6 % 1, 0.62, 1));
    local _ = i;
end;

u3.Rainbow = ColorSequence.new(v4);

function u1.TrimOf(p5) -- Line: 53
    -- upvalues: u3 (copy)
    if p5 and p5.Effect then
        return u3[p5.Effect];
    end;

    return nil;
end;

local u6 = {};

for i = 0, 2 do
    u6[i + 1] = {
        X = 0.5,
        Y = 0.5,
        W = 0.46,
        H = 0.7967433714816835,
        GX = 1.1547005383792517,
        GY = 2,
        Turn = i * 60,
        Corner = UDim.new(0, 2)
    };
    local _ = i;
end;

u1.ArrowTurn = { 270, 180, 0, 90 };
local UDim_new_ret = UDim.new(0.22, 0);
local u7 = {};

for i, v in u1.ArrowTurn do
    local math_rad_ret = math.rad(v);
    local math_cos_ret = math.cos(math_rad_ret);
    local math_sin_ret = math.sin(math_rad_ret);

    local function part(p8, p9, p10, p11, p12) -- Line: 78
        -- upvalues: math_cos_ret (copy), math_sin_ret (copy), v (copy), UDim_new_ret (copy)
        local v13 = p8 - 0.5;
        local v14 = p9 - 0.5;
        local v15 = (p12 + v) % 180;

        if math.abs(v15 - 90) < 0.01 then
            v15 = 0;
        else
            local v16 = p10;
            p10 = p11;
            p11 = v16;
        end;

        return {
            GX = 2,
            GY = 2,
            Soft = true,
            X = 0.5 + v13 * math_cos_ret - v14 * math_sin_ret,
            Y = 0.5 + v13 * math_sin_ret + v14 * math_cos_ret,
            W = p11,
            H = p10,
            Turn = v15,
            Corner = UDim_new_ret
        };
    end;

    u7[i] = { part(0.5, 0.5650000000000001, 0.25, 0.73, 0), part(0.37272077938642145, 0.32727922061357856, 0.61, 0.25, 135), (part(0.6272792206135785, 0.32727922061357856, 0.61, 0.25, 45)) };
end;

u1.Parts = {
    Hexagon = u6,
    Arrows = u7
};

local function partsOf(p17, p18) -- Line: 96
    -- upvalues: u7 (copy), u6 (copy)
    if p17 == "Arrows" then
        return u7[p18];
    end;

    if p17 == "Original" and p18 == 4 then
        return u6;
    end;

    return nil;
end;

local function sample(p19, p20) -- Line: 106
    local Keypoints = p19.Keypoints;

    if p20 <= 0 then
        return Keypoints[1].Value;
    end;

    for i = 2, #Keypoints do
        local v21 = Keypoints[i - 1];
        local v22 = Keypoints[i];

        if p20 <= v22.Time then
            return v21.Value:Lerp(v22.Value, (p20 - v21.Time) / math.max(1e-6, v22.Time - v21.Time));
        end;

        local _ = i;
    end;

    return Keypoints[#Keypoints].Value;
end;

local u23 = {};

local function slice(p24, p25) -- Line: 125
    -- upvalues: u1 (copy), u23 (copy), sample (copy)
    if p24.W == 0.46 and (p24.H == 0.7967433714816835 and p25 == u1.Gloss) then
        return p25;
    end;

    if p24.Soft and p25 == u1.Metal then
        p25 = u1.MetalSoft;
    end;

    local v26 = u23[p25];

    if not v26 then
        v26 = {};
        u23[p25] = v26;
    end;

    local v27 = v26[p24];

    if not v27 then
        local math_rad_ret = math.rad(p24.Turn);
        local W = p24.W;
        local math_sin_ret = math.sin(math_rad_ret);
        local math_abs_ret = math.abs(math_sin_ret);
        local v28 = W / math.max(1e-6, math_abs_ret);
        local H = p24.H;
        local math_cos_ret = math.cos(math_rad_ret);
        local math_abs_ret2 = math.abs(math_cos_ret);
        local v29 = H / math.max(1e-6, math_abs_ret2);
        local v30 = math.min(v28, v29) / 2;
        local v31 = p24.Y - v30;
        local v32 = { ColorSequenceKeypoint.new(0, sample(p25, v31)) };

        for _, v in p25.Keypoints do
            local v33 = (v.Time - v31) / (v30 * 2);

            if v33 > 0.001 and v33 < 0.999 then
                table.insert(v32, ColorSequenceKeypoint.new(v33, v.Value));
            end;
        end;

        table.insert(v32, ColorSequenceKeypoint.new(1, sample(p25, v31 + v30 * 2)));
        v27 = ColorSequence.new(v32);
        v26[p24] = v27;
    end;

    return v27;
end;

local function round(p34, p35) -- Line: 155
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = p35;
    UICorner.Parent = p34;
end;

local function rects(p36, p37, p38, p39, p40, p41, p42) -- Line: 161
    -- upvalues: slice (copy)
    local v43 = {};

    for i, v in p40 do
        local Frame = Instance.new("Frame");
        Frame.Name = p37;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = p38;
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.fromScale(v.X, v.Y);
        Frame.Size = UDim2.new(v.W, p39 * v.GX, v.H, p39 * v.GY);
        Frame.Rotation = v.Turn;
        local Corner = v.Corner;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = Corner;
        UICorner.Parent = Frame;

        if p41 then
            local UIGradient = Instance.new("UIGradient");
            UIGradient.Color = slice(v, p41);
            UIGradient.Rotation = 90 - v.Turn;
            UIGradient.Parent = Frame;
            p42[i] = UIGradient;
        end;

        Frame.Parent = p36;
        v43[i] = Frame;
    end;

    return v43;
end;

local function paintRects(p44) -- Line: 189
    -- upvalues: Color3_new_ret (copy)
    local v45;

    if p44.Fade > 0 then
        v45 = p44.Color:Lerp(Color3_new_ret, p44.Fade);
    else
        v45 = p44.Color;
    end;

    for _, v in p44.Rects do
        v.BackgroundColor3 = v45;
    end;
end;

function u1.BodyColor(p46, p47) -- Line: 195
    -- upvalues: Color3_new_ret (copy)
    p46.Color = p47;

    if not p46.Rects then
        p46.Body.BackgroundColor3 = p47;

        return;
    end;

    local v48;

    if p46.Fade > 0 then
        v48 = p46.Color:Lerp(Color3_new_ret, p46.Fade);
    else
        v48 = p46.Color;
    end;

    for _, v in p46.Rects do
        v.BackgroundColor3 = v48;
    end;
end;

function u1.BodyFade(p49, p50) -- Line: 203
    -- upvalues: Color3_new_ret (copy)
    p49.Fade = p50;

    if not p49.Rects then
        p49.Body.BackgroundTransparency = p50;

        return;
    end;

    local v51;

    if p49.Fade > 0 then
        v51 = p49.Color:Lerp(Color3_new_ret, p49.Fade);
    else
        v51 = p49.Color;
    end;

    for _, v in p49.Rects do
        v.BackgroundColor3 = v51;
    end;
end;

function u1.LineFade(p52, p53) -- Line: 212
    -- upvalues: rects (copy)
    p52.LineT = p53;

    if not p52.Rects then
        p52.Line.Transparency = p53;

        return;
    end;

    if p53 < 1 and not p52.LineRects then
        p52.LineRects = rects(p52.Holder, "Line", 1, p52.LineTh, p52.Parts, nil);

        for _, v in p52.LineRects do
            v.BackgroundColor3 = p52.LineCol;
        end;
    end;

    for _, v in p52.LineRects or {} do
        v.Visible = p53 < 1;
    end;
end;

function u1.LineColor(p54, p55) -- Line: 228
    p54.LineCol = p55;

    if p54.Rects then
        for _, v in p54.LineRects or {} do
            v.BackgroundColor3 = p55;
        end;

        return;
    end;

    p54.Line.Color = p55;
end;

function u1.Outline(p56, p57, p58, p59) -- Line: 238
    -- upvalues: u1 (copy)
    p56.LineCol = p57;
    p56.LineTh = p58;
    p56.LineT = p59;

    if p56.Rects then
        u1.LineFade(p56, p59);

        return;
    end;

    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = p57;
    UIStroke.Thickness = p58;
    UIStroke.Transparency = p59;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Parent = p56.Body;
    p56.Line = UIStroke;
end;

function u1.PillWidth(p60, p61) -- Line: 256
    -- upvalues: u1 (copy)
    local v62;

    if p61 and p61 > 1 then
        local v63 = math.floor(p61) - u1.PILL_GAP;
        v62 = math.max(p60, v63);
    else
        v62 = p60 * 1.5;
    end;

    local v64 = math.min(p60 * 2, v62) + 0.5;

    return math.floor(v64);
end;

function u1.Extent(p65, p66, p67) -- Line: 262
    -- upvalues: u1 (copy)
    if p65 == "Pill" then
        return u1.PillWidth(p66, p67), math.floor(p66 * u1.PILL_TALL + 0.5);
    end;

    return p66, p66;
end;

function u1.Fit(p68, p69, p70) -- Line: 269
    -- upvalues: u1 (copy)
    p68.Px = p69;
    p68.Room = p70;
    p68.Holder.Size = UDim2.fromOffset(p69, p69);

    if p68.Style == "Pill" then
        p68.Body.Size = UDim2.new(0, u1.PillWidth(p69, p70), u1.PILL_TALL, 0);
    end;
end;

local u71 = {
    Original = { 0.43, 0.4525, 0.37, 0.39837168574084175 },
    Arrows = { 0.4, 0.43, 0.36, 0.4 },
    Pill = {
        u1.PILL_TALL / 2,
        u1.PILL_TALL / 2,
        u1.PILL_TALL / 2,
        u1.PILL_TALL / 2
    },
    Circle = { 0.43, 0.43, 0.43, 0.43 }
};

function u1.Edge(p72, p73, p74) -- Line: 287
    -- upvalues: u71 (copy)
    if p74 and (p72 == "Arrows" and (p73 == 2 or p73 == 3)) then
        p73 = 5 - p73;
    end;

    return (u71[p72] or u71.Original)[p73] or 0.45;
end;

local function fill(p75) -- Line: 295
    -- upvalues: u7 (copy), u6 (copy), rects (copy), u1 (copy)
    local Style = p75.Style;
    local Lane = p75.Lane;
    local v76;

    if Style == "Arrows" then
        v76 = u7[Lane];
    elseif Style == "Original" and Lane == 4 then
        v76 = u6;
    else
        v76 = nil;
    end;

    p75.Parts = v76;
    p75.Grads = {};

    if v76 then
        p75.Rects = rects(p75.Holder, "Body", 2, 0, v76, p75.Gloss, p75.Grads);

        return;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "Body";
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 2;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0.5, 0.5);

    if p75.Style == "Pill" then
        Frame.Size = UDim2.fromScale(1.5, u1.PILL_TALL);
        local UDim_new_ret2 = UDim.new(1, 0);
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim_new_ret2;
        UICorner.Parent = Frame;
    elseif p75.Style == "Circle" or p75.Lane == 1 then
        Frame.Size = UDim2.fromScale(0.86, 0.86);
        local UDim_new_ret2 = UDim.new(1, 0);
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim_new_ret2;
        UICorner.Parent = Frame;
    elseif p75.Lane == 2 then
        Frame.Size = UDim2.fromScale(0.64, 0.64);
        Frame.Rotation = 45;
        local UDim_new_ret2 = UDim.new(0, 3);
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim_new_ret2;
        UICorner.Parent = Frame;
    else
        Frame.Size = UDim2.fromScale(0.74, 0.74);
        local UDim_new_ret2 = UDim.new(0, 5);
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim_new_ret2;
        UICorner.Parent = Frame;
    end;

    local UIGradient = Instance.new("UIGradient");
    UIGradient.Color = p75.Gloss;
    UIGradient.Rotation = 90;
    UIGradient.Parent = Frame;
    p75.Grads[1] = UIGradient;
    Frame.Parent = p75.Holder;
    p75.Body = Frame;
end;

function u1.Shape(p77, p78, p79, p80, p81, p82) -- Line: 332
    -- upvalues: u1 (copy), fill (copy)
    local Frame = Instance.new("Frame");
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromOffset(p79, p79);
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    local v83 = {
        Fade = 0,
        Holder = Frame,
        Lane = p78,
        Color = p80,
        Style = p81 or "Original",
        Gloss = p82 or u1.Gloss,
        Px = p79
    };
    fill(v83);
    u1.BodyColor(v83, p80);
    Frame.Parent = p77;

    return v83;
end;

function u1.Dress(p84, p85, p86) -- Line: 346
    -- upvalues: u1 (copy), fill (copy), slice (copy)
    local v87 = p86 or u1.Gloss;

    if p84.Style == p85 then
        if p84.Gloss ~= v87 then
            p84.Gloss = v87;

            for i, v in p84.Grads do
                local v88;

                if p84.Parts then
                    v88 = slice(p84.Parts[i], v87);
                else
                    v88 = v87;
                end;

                v.Color = v88;
            end;
        end;

        return;
    end;

    for _, v in p84.Rects or { p84.Body } do
        v:Destroy();
    end;

    for _, v in p84.LineRects or {} do
        v:Destroy();
    end;

    p84.Body = nil;
    p84.Rects = nil;
    p84.Line = nil;
    p84.LineRects = nil;
    p84.Style = p85;
    p84.Gloss = v87;
    fill(p84);
    u1.BodyColor(p84, p84.Color);
    u1.BodyFade(p84, p84.Fade);

    if p84.LineTh then
        u1.Outline(p84, p84.LineCol, p84.LineTh, p84.LineT);
    end;

    u1.Fit(p84, p84.Px, p84.Room);
end;

return u1;