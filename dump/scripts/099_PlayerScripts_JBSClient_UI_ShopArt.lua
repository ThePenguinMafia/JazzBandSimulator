-- Decompiled with Potassium's decompiler.

local Kit = require(script.Parent.Kit);
local Progression = require(game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared"):WaitForChild("Progression"));
local Throwables = require(game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared"):WaitForChild("Throwables"));
local new = Kit.new;
local Theme = Kit.Theme;
local u1 = {};
local Color3_fromRGB = Color3.fromRGB;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_new_ret2 = Color3.new(0, 0, 0);
local u2 = Color3_fromRGB(34, 20, 12);
local u3 = Color3_fromRGB(246, 236, 214);

local function seq(...) -- Line: 35
    local v4 = { ... };

    if #v4 == 1 then
        return ColorSequence.new(v4[1]);
    end;

    local v5 = {};

    for i, v in v4 do
        v5[i] = ColorSequenceKeypoint.new((i - 1) / (#v4 - 1), v);
    end;

    return ColorSequence.new(v5);
end;

local u6 = Color3_fromRGB(255, 240, 190);
local u7 = Color3_fromRGB(232, 192, 108);
local u8 = Color3_fromRGB(144, 98, 36);
local u9 = seq(u6, u7, u8);
local u10 = seq(u8, u7, u6, u7, u8);
u1.Gold = u9;

local function rainbow() -- Line: 51
    local v11 = {};

    for i = 0, 6 do
        v11[i + 1] = ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6 % 1, 0.85, 1));
        local _ = i;
    end;

    return ColorSequence.new(v11);
end;

local u12 = {
    Moments = {
        Top = Color3_fromRGB(142, 38, 62),
        Low = Color3_fromRGB(44, 11, 20),
        Card = { Color3_fromRGB(62, 18, 30), Color3_fromRGB(30, 10, 16) },
        Edge = Color3_fromRGB(224, 138, 118),
        Ray = Color3_fromRGB(255, 196, 160)
    },
    Passes = {
        Top = Color3_fromRGB(158, 112, 38),
        Low = Color3_fromRGB(46, 29, 10),
        Card = { Color3_fromRGB(58, 41, 16), Color3_fromRGB(27, 20, 10) },
        Edge = Color3_fromRGB(240, 206, 126),
        Ray = Color3_fromRGB(255, 232, 160)
    },
    Cash = {
        Top = Color3_fromRGB(42, 124, 92),
        Low = Color3_fromRGB(9, 34, 25),
        Card = { Color3_fromRGB(18, 52, 40), Color3_fromRGB(9, 25, 19) },
        Edge = Color3_fromRGB(120, 206, 164),
        Ray = Color3_fromRGB(190, 255, 218)
    },
    Requests = {
        Top = Color3_fromRGB(66, 48, 108),
        Low = Color3_fromRGB(24, 17, 40),
        Card = { Color3_fromRGB(40, 31, 60), Color3_fromRGB(21, 17, 32) },
        Edge = Color3_fromRGB(230, 196, 126),
        Ray = Color3_fromRGB(220, 200, 255)
    },
    Stardust = {
        Top = Color3_fromRGB(86, 46, 190),
        Low = Color3_fromRGB(16, 9, 54),
        Card = { Color3_fromRGB(38, 22, 92), Color3_fromRGB(16, 10, 46) },
        Edge = Color3_fromRGB(188, 158, 255),
        Ray = Color3_fromRGB(206, 186, 255),
        Fill = seq(Color3_fromRGB(74, 48, 196), Color3_fromRGB(156, 70, 236), Color3_fromRGB(52, 120, 236))
    },
    Diamond = {
        Top = Color3_fromRGB(120, 196, 255),
        Low = Color3_fromRGB(226, 242, 255),
        Card = { Color3_fromRGB(240, 248, 255), Color3_fromRGB(200, 228, 255) },
        Edge = Color3_fromRGB(28, 95, 204),
        Ray = Color3_fromRGB(255, 255, 255),
        Fill = seq(Color3_fromRGB(28, 95, 204), Color3_fromRGB(70, 160, 250), Color3_fromRGB(24, 78, 190)),
        Lapel = Color3_fromRGB(178, 226, 255),
        Shirt = Color3_fromRGB(255, 255, 255),
        Tie = Color3_fromRGB(79, 184, 255),
        Sheet = Color3_fromRGB(236, 248, 255)
    },
    Rainbow = {
        Top = Color3_fromRGB(70, 40, 120),
        Low = Color3_fromRGB(18, 12, 40),
        Card = { Color3_fromRGB(34, 24, 66), Color3_fromRGB(16, 12, 34) },
        Edge = Color3_fromRGB(255, 170, 214),
        Ray = Color3_fromRGB(255, 224, 250),
        Fill = rainbow()
    },
    Lava = {
        Top = Color3_fromRGB(150, 48, 16),
        Low = Color3_fromRGB(34, 9, 5),
        Card = { Color3_fromRGB(66, 22, 12), Color3_fromRGB(27, 10, 6) },
        Edge = Color3_fromRGB(255, 150, 70),
        Ray = Color3_fromRGB(255, 180, 90),
        Fill = seq(Color3_fromRGB(44, 22, 18), Color3_fromRGB(255, 122, 30), Color3_fromRGB(60, 26, 18), Color3_fromRGB(255, 160, 50), Color3_fromRGB(40, 20, 16))
    },
    Rudolph = {
        Top = Color3_fromRGB(222, 184, 132),
        Low = Color3_fromRGB(246, 236, 212),
        Card = { Color3_fromRGB(250, 242, 222), Color3_fromRGB(232, 212, 172) },
        Edge = Color3_fromRGB(112, 48, 28),
        Ray = Color3_fromRGB(255, 255, 255),
        Fill = seq(Color3_fromRGB(112, 48, 28), Color3_fromRGB(160, 84, 46), Color3_fromRGB(92, 40, 24)),
        Lapel = Color3_fromRGB(238, 222, 184),
        Shirt = Color3_fromRGB(243, 231, 204),
        Tie = Color3_fromRGB(150, 34, 40),
        Sheet = Color3_fromRGB(30, 72, 44),
        Glint = Color3_fromRGB(176, 36, 44)
    },
    Santa = {
        Top = Color3_fromRGB(150, 30, 46),
        Low = Color3_fromRGB(40, 8, 14),
        Card = { Color3_fromRGB(70, 16, 26), Color3_fromRGB(30, 8, 12) },
        Edge = Color3_fromRGB(233, 196, 106),
        Ray = Color3_fromRGB(255, 226, 160),
        Fill = seq(Color3_fromRGB(108, 18, 34), Color3_fromRGB(168, 36, 52), Color3_fromRGB(92, 14, 28)),
        Lapel = Color3_fromRGB(241, 230, 207),
        Shirt = Color3_fromRGB(246, 240, 226),
        Tie = Color3_fromRGB(217, 178, 76)
    },
    Elf = {
        Top = Color3_fromRGB(40, 110, 64),
        Low = Color3_fromRGB(10, 30, 18),
        Card = { Color3_fromRGB(20, 56, 34), Color3_fromRGB(10, 26, 16) },
        Edge = Color3_fromRGB(233, 196, 106),
        Ray = Color3_fromRGB(220, 255, 200),
        Fill = seq(Color3_fromRGB(30, 72, 44), Color3_fromRGB(140, 28, 36), Color3_fromRGB(30, 72, 44)),
        Lapel = Color3_fromRGB(217, 178, 76),
        Shirt = Color3_fromRGB(246, 240, 226),
        Tie = Color3_fromRGB(165, 30, 42)
    },
    Grinch = {
        Top = Color3_fromRGB(100, 44, 104),
        Low = Color3_fromRGB(24, 8, 26),
        Card = { Color3_fromRGB(48, 20, 50), Color3_fromRGB(22, 8, 24) },
        Edge = Color3_fromRGB(155, 213, 42),
        Ray = Color3_fromRGB(214, 255, 150),
        Fill = seq(Color3_fromRGB(58, 22, 56), Color3_fromRGB(110, 46, 110), Color3_fromRGB(46, 16, 46)),
        Lapel = Color3_fromRGB(155, 213, 42),
        Shirt = Color3_fromRGB(242, 238, 220),
        Tie = Color3_fromRGB(179, 32, 46)
    },
    Ice = {
        Top = Color3_fromRGB(36, 66, 150),
        Low = Color3_fromRGB(8, 14, 40),
        Card = { Color3_fromRGB(18, 32, 78), Color3_fromRGB(8, 14, 36) },
        Edge = Color3_fromRGB(169, 212, 255),
        Ray = Color3_fromRGB(214, 236, 255),
        Fill = seq(Color3_fromRGB(20, 34, 82), Color3_fromRGB(52, 92, 172), Color3_fromRGB(16, 28, 70)),
        Lapel = Color3_fromRGB(169, 200, 238),
        Shirt = Color3_fromRGB(244, 248, 255),
        Tie = Color3_fromRGB(201, 214, 234)
    },
    Snow = {
        Top = Color3_fromRGB(24, 112, 104),
        Low = Color3_fromRGB(6, 30, 28),
        Card = { Color3_fromRGB(12, 58, 54), Color3_fromRGB(6, 26, 24) },
        Edge = Color3_fromRGB(232, 240, 236),
        Ray = Color3_fromRGB(226, 255, 248),
        Fill = seq(Color3_fromRGB(15, 74, 70), Color3_fromRGB(36, 124, 114), Color3_fromRGB(12, 60, 56)),
        Lapel = Color3_fromRGB(244, 246, 242),
        Shirt = Color3_fromRGB(244, 246, 242),
        Tie = Color3_fromRGB(11, 58, 54)
    },
    Fleur = {
        Top = Color3_fromRGB(181, 18, 106),
        Low = Color3_fromRGB(46, 6, 28),
        Card = { Color3_fromRGB(84, 14, 50), Color3_fromRGB(36, 6, 22) },
        Edge = Color3_fromRGB(232, 190, 104),
        Ray = Color3_fromRGB(255, 214, 232),
        Fill = seq(Color3_fromRGB(164, 22, 96), Color3_fromRGB(222, 64, 150), Color3_fromRGB(140, 18, 82)),
        Lapel = Color3_fromRGB(226, 181, 74),
        Shirt = Color3_fromRGB(247, 238, 223),
        Tie = Color3_fromRGB(106, 30, 74)
    },
    Sombre = {
        Top = Color3_fromRGB(84, 76, 122),
        Low = Color3_fromRGB(20, 18, 32),
        Card = { Color3_fromRGB(46, 40, 66), Color3_fromRGB(22, 20, 34) },
        Edge = Color3_fromRGB(210, 215, 224),
        Ray = Color3_fromRGB(214, 196, 255),
        Fill = seq(Color3_fromRGB(70, 66, 98), Color3_fromRGB(118, 66, 170), Color3_fromRGB(62, 58, 88)),
        Lapel = Color3_fromRGB(210, 215, 224),
        Shirt = Color3_fromRGB(233, 230, 238),
        Tie = Color3_fromRGB(108, 46, 170)
    },
    Shattered = {
        Top = Color3_fromRGB(168, 8, 40),
        Low = Color3_fromRGB(22, 8, 14),
        Card = { Color3_fromRGB(64, 10, 24), Color3_fromRGB(22, 8, 14) },
        Edge = Color3_fromRGB(201, 203, 214),
        Ray = Color3_fromRGB(255, 214, 240),
        Fill = seq(Color3_fromRGB(96, 62, 74), Color3_fromRGB(180, 0, 30), Color3_fromRGB(82, 52, 64)),
        Lapel = Color3_fromRGB(180, 0, 30),
        Shirt = Color3_fromRGB(201, 203, 214),
        Tie = Color3_fromRGB(180, 0, 30),
        Bright = Color3_fromRGB(255, 12, 68)
    },
    ShatteredSapphire = {
        Top = Color3_fromRGB(10, 63, 180),
        Low = Color3_fromRGB(6, 11, 24),
        Card = { Color3_fromRGB(0, 26, 72), Color3_fromRGB(6, 11, 24) },
        Edge = Color3_fromRGB(201, 203, 214),
        Ray = Color3_fromRGB(214, 232, 255),
        Fill = seq(Color3_fromRGB(81, 90, 96), Color3_fromRGB(0, 66, 201), Color3_fromRGB(69, 77, 82)),
        Lapel = Color3_fromRGB(0, 66, 201),
        Shirt = Color3_fromRGB(201, 203, 214),
        Tie = Color3_fromRGB(0, 66, 201),
        Bright = Color3_fromRGB(42, 134, 255)
    },
    ShatteredEmerald = {
        Top = Color3_fromRGB(6, 122, 68),
        Low = Color3_fromRGB(6, 18, 12),
        Card = { Color3_fromRGB(0, 59, 37), Color3_fromRGB(6, 18, 12) },
        Edge = Color3_fromRGB(201, 203, 214),
        Ray = Color3_fromRGB(214, 255, 232),
        Fill = seq(Color3_fromRGB(85, 96, 90), Color3_fromRGB(0, 152, 79), Color3_fromRGB(73, 82, 77)),
        Lapel = Color3_fromRGB(0, 152, 79),
        Shirt = Color3_fromRGB(201, 203, 214),
        Tie = Color3_fromRGB(0, 152, 79),
        Bright = Color3_fromRGB(22, 228, 134)
    },
    ShatteredAmethyst = {
        Top = Color3_fromRGB(90, 22, 168),
        Low = Color3_fromRGB(15, 7, 24),
        Card = { Color3_fromRGB(43, 0, 70), Color3_fromRGB(15, 7, 24) },
        Edge = Color3_fromRGB(201, 203, 214),
        Ray = Color3_fromRGB(238, 220, 255),
        Fill = seq(Color3_fromRGB(93, 84, 96), Color3_fromRGB(112, 14, 195), Color3_fromRGB(80, 72, 82)),
        Lapel = Color3_fromRGB(112, 14, 195),
        Shirt = Color3_fromRGB(201, 203, 214),
        Tie = Color3_fromRGB(112, 14, 195),
        Bright = Color3_fromRGB(176, 88, 255)
    },
    CandyCane = {
        Top = Color3_fromRGB(176, 28, 44),
        Low = Color3_fromRGB(44, 6, 12),
        Card = { Color3_fromRGB(84, 14, 24), Color3_fromRGB(36, 6, 12) },
        Edge = Color3_fromRGB(244, 238, 228),
        Ray = Color3_fromRGB(255, 228, 228),
        Fill = seq(Color3_fromRGB(160, 22, 38), Color3_fromRGB(244, 238, 228), Color3_fromRGB(160, 22, 38), Color3_fromRGB(244, 238, 228), Color3_fromRGB(160, 22, 38)),
        Lapel = Color3_fromRGB(244, 241, 234),
        Shirt = Color3_fromRGB(246, 240, 226),
        Tie = Color3_fromRGB(30, 107, 58)
    },
    Festive = {
        Top = Color3_fromRGB(54, 78, 168),
        Low = Color3_fromRGB(10, 14, 40),
        Card = { Color3_fromRGB(26, 36, 86), Color3_fromRGB(10, 14, 38) },
        Edge = Color3_fromRGB(233, 196, 106),
        Ray = Color3_fromRGB(255, 236, 170),
        Fill = seq(Color3_fromRGB(54, 78, 168), Color3_fromRGB(84, 112, 214), Color3_fromRGB(46, 66, 150)),
        Lapel = Color3_fromRGB(56, 80, 170),
        Shirt = Color3_fromRGB(244, 240, 228),
        Tie = Color3_fromRGB(217, 178, 76)
    }
};
u1.Palette = u12;

local function box(p13, p14, p15, p16, p17, p18, p19) -- Line: 116
    -- upvalues: new (copy), Color3_new_ret (copy)
    local v20 = p19 or {};
    local v21 = typeof(p18) == "Color3";
    local v22 = {
        BorderSizePixel = 0,
        Name = v20.Name or "Piece",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(p14, p15),
        Size = UDim2.fromScale(p16, p17),
        Rotation = v20.Rot or 0
    };
    local v23;

    if v21 then
        v23 = p18;
    else
        v23 = Color3_new_ret;
    end;

    v22.BackgroundColor3 = v23;
    v22.BackgroundTransparency = v20.T or 0;
    v22.ZIndex = v20.Z or 1;
    v22.Parent = p13;
    local v24 = new("Frame", v22);

    if not v21 or v20.Fade then
        local v25 = new("UIGradient", {
            Rotation = v20.Turn or 90,
            Parent = v24
        });

        if not v21 then
            v25.Color = p18;
        end;

        if v20.Fade then
            v25.Transparency = NumberSequence.new(v20.Fade[1], v20.Fade[2]);
        end;
    end;

    if v20.Round then
        local v26 = {};
        local v27;

        if v20.Round == true then
            v27 = UDim.new(1, 0);
        else
            v27 = UDim.new(v20.Round, 0);
        end;

        v26.CornerRadius = v27;
        v26.Parent = v24;
        new("UICorner", v26);
    end;

    if v20.Edge then
        new("UIStroke", {
            Color = v20.Edge[1],
            Thickness = v20.Edge[2] or 1,
            Transparency = v20.Edge[3] or 0,
            Parent = v24
        });
    end;

    if v20.Square then
        new("UIAspectRatioConstraint", {
            AspectRatio = 1,
            DominantAxis = Enum.DominantAxis.Height,
            Parent = v24
        });
    end;

    return v24;
end;

local function disc(p28, p29, p30, p31, p32, p33) -- Line: 144
    -- upvalues: box (copy)
    local v34 = p33 or {};
    v34.Round = true;

    return box(p28, p29, p30, p31, p31, p32, v34);
end;

local function glyph(p35, p36, p37, p38, p39, p40, p41, p42, p43) -- Line: 151
    -- upvalues: new (copy), Theme (copy), Color3_new_ret (copy)
    local v44 = typeof(p41) == "Color3";
    local v45 = {
        Name = "Glyph",
        BackgroundTransparency = 1,
        TextScaled = true,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(p37, p38),
        Size = UDim2.fromScale(p39, p40),
        FontFace = Theme.Font[p42 or "BodyBold"],
        Text = p36
    };
    local v46;

    if v44 then
        v46 = p41;
    else
        v46 = Color3_new_ret;
    end;

    v45.TextColor3 = v46;
    v45.ZIndex = p43 or 1;
    v45.Parent = p35;
    local v47 = new("TextLabel", v45);

    if not v44 then
        new("UIGradient", {
            Rotation = 90,
            Color = p41,
            Parent = v47
        });
    end;

    v47:SetAttribute("OverlapOK", true);

    return v47;
end;

local function spark(p48, p49, p50, p51, p52, p53) -- Line: 165
    -- upvalues: box (copy)
    box(p48, p49, p50, p51 * 0.17, p51, p52, {
        Round = true,
        T = p53
    });
    box(p48, p49, p50, p51, p51 * 0.17, p52, {
        Round = true,
        T = p53
    });
    box(p48, p49, p50, p51 * 0.34, p51 * 0.34, p52, {
        Rot = 45,
        T = p53
    });
end;

u1.spark = spark;

local function note(p54, p55, p56, p57, p58, p59) -- Line: 173
    -- upvalues: box (copy)
    box(p54, p55 - 0.12 * p57, p56 + 0.3 * p57, 0.36 * p57, 0.26 * p57, p58, {
        Round = true,
        Rot = -20,
        T = p59
    });
    box(p54, p55 + 0.02 * p57, p56 - 0.06 * p57, 0.08 * p57, 0.7 * p57, p58, {
        T = p59
    });
    box(p54, p55 + 0.14 * p57, p56 - 0.34 * p57, 0.3 * p57, 0.11 * p57, p58, {
        Round = true,
        Rot = 32,
        T = p59
    });
end;

local function pair(p60, p61, p62, p63, p64) -- Line: 178
    -- upvalues: box (copy)
    box(p60, p61 - 0.24 * p63, p62 + 0.29 * p63, 0.34 * p63, 0.25 * p63, p64, {
        Round = true,
        Rot = -20
    });
    box(p60, p61 + 0.24 * p63, p62 + 0.2 * p63, 0.34 * p63, 0.25 * p63, p64, {
        Round = true,
        Rot = -20
    });
    box(p60, p61 - 0.11 * p63, p62 - 0.04 * p63, 0.075 * p63, 0.66 * p63, p64);
    box(p60, p61 + 0.37 * p63, p62 - 0.12 * p63, 0.075 * p63, 0.66 * p63, p64);
    box(p60, p61 + 0.13 * p63, p62 - 0.39 * p63, 0.56 * p63, 0.14 * p63, p64, {
        Rot = -9
    });
end;

local function spike(p65, p66, p67, p68, p69, p70, p71) -- Line: 187
    -- upvalues: box (copy)
    for i = -3, 3 do
        local v72 = p68 + i / 3 * p70 - p66;
        local v73 = p69 - p67;
        local math_sqrt_ret = math.sqrt(v72 * v72 + v73 * v73);
        local v74 = {};
        local math_atan2_ret = math.atan2(v72, v73);
        v74.Rot = -math.deg(math_atan2_ret);
        box(p65, p66 + v72 / 2, p67 + v73 / 2, p70 * 0.46, math_sqrt_ret, p71, v74);
        local _ = i;
    end;
end;

local function coin(p75, p76, p77, p78) -- Line: 206
    -- upvalues: u8 (copy), box (copy), u9 (copy), Color3_fromRGB (copy), glyph (copy)
    local v79 = nil or {};
    v79.Round = true;
    box(p75, p76, p77 + p78 * 0.05, p78, p78, u8, v79);
    local v80 = nil or {};
    v80.Round = true;
    box(p75, p76, p77, p78, p78, u9, v80);
    local v81 = p78 * 0.8;
    local v82, v83 = Color3_fromRGB(170, 118, 44);
    local v84 = v83 or {};
    v84.Round = true;
    box(p75, p76, p77, v81, v81, v82, v84);
    local v85 = p78 * 0.74;
    local v86 = {
        Turn = 60
    } or {};
    v86.Round = true;
    box(p75, p76, p77, v85, v85, u9, v86);
    glyph(p75, "♪", p76, p77, p78 * 0.5, p78 * 0.5, Color3_fromRGB(110, 70, 20));
end;

local function stack(p87, p88, p89, p90, p91) -- Line: 215
    -- upvalues: box (copy), u10 (copy), seq (copy), Color3_fromRGB (copy), u6 (copy), u7 (copy)
    local v92 = p90 * 0.2;

    for i = 0, p91 - 1 do
        local v93;

        if i % 2 == 0 then
            v93 = u10;
        else
            v93 = seq(Color3_fromRGB(118, 78, 26), Color3_fromRGB(206, 160, 80), Color3_fromRGB(244, 214, 140), Color3_fromRGB(206, 160, 80), Color3_fromRGB(118, 78, 26));
        end;

        box(p87, p88 + (i % 3 == 1 and 0.012 or 0), p89 - i * v92, p90, v92 * 1.5, v93, {
            Round = 0.5,
            Turn = 0
        });
        local _ = i;
    end;

    local v94 = p89 - (p91 - 1) * v92 - v92 * 0.35;
    box(p87, p88, v94, p90, v92 * 1.5, seq(u6, u7), {
        Round = true
    });
    box(p87, p88, v94, p90 * 0.7, v92 * 0.9, Color3_fromRGB(206, 158, 78), {
        Round = true
    });
end;

local function bundle(p95, p96, p97, p98, p99) -- Line: 226
    -- upvalues: box (copy), Color3_fromRGB (copy), seq (copy), u9 (copy), u3 (copy), glyph (copy)
    local v100 = p98 * 0.5;

    for i = 2, 1, -1 do
        box(p95, p96 + i * 0.012, p97 + i * 0.02, p98, v100, Color3_fromRGB(34, 84, 62), {
            Round = 0.08,
            Rot = p99
        });
        local _ = i;
    end;

    local v101 = box(p95, p96, p97, p98, v100, seq(Color3_fromRGB(150, 214, 176), Color3_fromRGB(72, 148, 112)), {
        Round = 0.08,
        Rot = p99
    });
    box(v101, 0.5, 0.5, 0.92, 0.82, Color3_fromRGB(38, 100, 74), {
        Round = 0.06
    });
    box(v101, 0.5, 0.5, 0.9, 0.77, seq(Color3_fromRGB(132, 200, 160), Color3_fromRGB(84, 160, 122)), {
        Round = 0.06
    });
    box(v101, 0.5, 0.5, 0.2, 1.02, u9);
    local v102 = {
        Square = true
    } or {};
    v102.Round = true;
    box(v101, 0.5, 0.5, 0.56, 0.56, u3, v102);
    glyph(v101, "♪", 0.5, 0.5, 0.4, 0.46, Color3_fromRGB(38, 100, 74));
end;

local function glow(p103, p104, p105, p106, p107, p108) -- Line: 241
    -- upvalues: box (copy)
    for i = 0, 8 do
        local v109 = p106 * (1 - i * 0.1);
        local v110 = {
            Square = true,
            T = 1 - (1 - (p108 or 0.9)) * 0.42
        } or {};
        v110.Round = true;
        box(p103, p104, p105, v109, v109, p107, v110);
        local _ = i;
    end;
end;

u1.glow = glow;

function u1.rays(p111, p112, p113, p114, p115, p116, p117) -- Line: 250
    -- upvalues: new (copy), box (copy)
    local v118 = new("Frame", {
        Name = "Rays",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(p112, p113),
        Size = UDim2.fromScale(2.6, 2.6),
        Parent = p111
    }, { new("UIAspectRatioConstraint", {
            AspectRatio = 1,
            DominantAxis = Enum.DominantAxis.Height
        }) });

    for i = 0, p114 - 1 do
        local v119 = box(v118, 0.5, 0.5, p117 or 0.035, 1, p115, {
            Rot = i * 180 / p114
        });
        new("UIGradient", {
            Rotation = 90,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.22, 0.97),
                NumberSequenceKeypoint.new(0.5, p116 or 0.8),
                NumberSequenceKeypoint.new(0.78, 0.97),
                NumberSequenceKeypoint.new(1, 1)
            }),
            Parent = v119
        });
        local _ = i;
    end;

    return v118;
end;

function u1.group(p120, p121, p122, p123) -- Line: 265
    -- upvalues: u12 (copy), new (copy), Kit (copy), Color3_new_ret (copy), seq (copy)
    local v124 = u12[p121] or u12.Passes;
    local v125 = new("CanvasGroup", {
        Name = "Art",
        BorderSizePixel = 0,
        BackgroundColor3 = v124.Low,
        Size = UDim2.fromScale(1, 1),
        ZIndex = p122 or 9,
        Parent = p120
    }, { Kit.corner(p123 or UDim.new(0, 8)) });
    v125:SetAttribute("ClipIntended", true);
    new("Frame", {
        Name = "Wash",
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3_new_ret,
        Parent = v125
    }, { new("UIGradient", {
            Rotation = 90,
            Color = seq(v124.Top, v124.Low)
        }) });

    return v125, v124;
end;

function u1.scene(p126, p127, p128) -- Line: 278
    -- upvalues: u1 (copy), glow (copy), new (copy)
    local v129, v130 = u1.group(p126, p127, p128);
    u1.rays(v129, 0.5, 0.52, 9, v130.Ray, 0.78);
    glow(v129, 0.5, 0.52, 1.3, v130.Ray, 0.86);

    return v129, new("Frame", {
        Name = "Pic",
        BackgroundTransparency = 1,
        ZIndex = 3,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.95, 0.95),
        Parent = v129
    }, { new("UIAspectRatioConstraint", {
            AspectRatio = 1
        }), new("UIScale", {
            Name = "Pop",
            Scale = 1
        }) });
end;

local u134 = {
    ImprovPass = function(p131, p132) -- Line: 294, Name: ImprovPass
        -- upvalues: box (copy), u6 (copy), new (copy), pair (copy), Color3_new_ret2 (copy), u9 (copy), note (copy), spark (copy), Color3_new_ret (copy)
        for i = 0, 4 do
            box(p132, 0.5, i * 0.1 + 0.3, 1.3, 0.014, u6, {
                Rot = -7,
                T = 0.62,
                Z = 2
            });
            local _ = i;
        end;

        local v133 = new("Frame", {
            Name = "Main",
            BackgroundTransparency = 1,
            ZIndex = 2,
            Size = UDim2.fromScale(1, 1),
            Parent = p131
        });
        pair(v133, 0.485, 0.545, 0.95, Color3_new_ret2);

        for _, child in v133:GetChildren() do
            child.BackgroundTransparency = 0.6;
        end;

        pair(v133, 0.46, 0.52, 0.95, u9);
        note(p131, 0.02, 0.3, 0.3, u6, 0.1);
        note(p131, 0.98, 0.66, 0.32, u6, 0.1);
        note(p131, 1.2, 0.2, 0.22, u6, 0.3);
        note(p131, -0.14, 0.72, 0.22, u6, 0.3);
        spark(p131, 1.02, 0.36, 0.18, Color3_new_ret);
        spark(p131, 0, 0.92, 0.14, Color3_new_ret, 0.1);
        spark(p131, -0.1, 0.12, 0.12, Color3_new_ret, 0.2);
    end
};
local u135 = { { 8, 1 }, { 4, 2 }, { 2, 4 } };

function u134.Throwables(p136, u137) -- Line: 322
    -- upvalues: Throwables (copy), new (copy), u135 (copy)
    local u138 = {};

    for _, v in Throwables.List do
        if not v.Free and v.Icon ~= "" then
            local v139 = {
                BackgroundTransparency = 1,
                Name = v.Id,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Image = v.Icon,
                ScaleType = Enum.ScaleType.Fit,
                Parent = p136
            };
            table.insert(u138, new("ImageLabel", v139));
        end;
    end;

    local function arrange() -- Line: 329
        -- upvalues: u137 (copy), u135 (ref), u138 (copy)
        local AbsoluteSize = u137.AbsoluteSize;
        local X = AbsoluteSize.X;
        local Y = AbsoluteSize.Y;

        if X < 2 or Y < 2 then
            return;
        end;

        local v140 = -1;
        local v141 = 1;
        local v142 = 0;
        local v143 = 0;

        for _, v in u135 do
            local v144 = X * 0.92 / v[1];
            local v145 = Y * 0.92 / v[2];

            if v140 < math.min(v144, v145) then
                v141 = v[1];
                v140 = math.min(v144, v145);
                v143 = v145;
                v142 = v144;
            end;
        end;

        local v146 = math.min(X, Y) * 0.95;
        local v147 = (X - v146) / 2;
        local v148 = (Y - v146) / 2;
        local v149 = v140 * 0.86 / v146;

        for i, v in u138 do
            local math_floor_ret = math.floor((i - 1) / v141);
            local UDim2_fromScale_ret = UDim2.fromScale((X * 0.04 + ((i - 1) % v141 + 0.5) * v142 - v147) / v146, (Y * 0.04 + (math_floor_ret + 0.5) * v143 - v148) / v146);
            local UDim2_fromScale_ret2 = UDim2.fromScale(v149, v149);
            v.Position = UDim2_fromScale_ret;
            v.Size = UDim2_fromScale_ret2;
        end;
    end;

    arrange();
    u137:GetPropertyChangedSignal("AbsoluteSize"):Connect(arrange);
end;

local u150 = { {
        Name = "Trumpet",
        Image = "rbxassetid://119825037458000",
        Side = -1,
        Wide = 0.48
    }, {
        Name = "Sax",
        Image = "rbxassetid://125295924460760",
        Side = 1,
        Wide = 0.6
    } };

local function uploaded(p151) -- Line: 377
    local v152 = tonumber(string.match(p151 or "", "(%d+)%s*$"));
    local v153;

    if v152 == nil then
        v153 = false;
    else
        v153 = v152 > 0;
    end;

    return v153;
end;

local function stickerFoot(p154, p155, p156, p157) -- Line: 384
    if p154 then
        p154 = p154:FindFirstChild("BestValue");
    end;

    local v158;

    if p154 then
        v158 = p154:FindFirstChild("Tag");
    else
        v158 = p154;
    end;

    if not (p154 and (p154:IsA("GuiObject") and (p154.Visible and (v158 and (v158:IsA("GuiObject") and v158.AbsoluteSize.X > 0))))) then
        return nil;
    end;

    local math_rad_ret = math.rad(v158.Rotation);
    local v159 = v158.AbsoluteSize / 2 * 1.06;
    local v160 = v158.AbsolutePosition + v158.AbsoluteSize / 2 - p155.AbsolutePosition;
    local v161 = v159.X * math.cos(math_rad_ret);
    local Y = v159.Y;
    local math_sin_ret = math.sin(math_rad_ret);
    local v162 = v161 + Y * math.abs(math_sin_ret);

    if v160.X + v162 < p156 or p157 < v160.X - v162 then
        return nil;
    end;

    local v163 = v160.X - v159.X * math.cos(math_rad_ret);
    local v164 = v160.X + v159.X * math.cos(math_rad_ret);
    local math_clamp_ret = math.clamp(p157, v163, v164);

    return v160.Y + (math_clamp_ret - v160.X) * math.tan(math_rad_ret) + v159.Y / math.cos(math_rad_ret) + 6 + 3;
end;

local function vipSides(p165, u166, u167, u168) -- Line: 403
    -- upvalues: u150 (copy), new (copy), stickerFoot (copy)
    local u169 = {};

    for _, v in u150 do
        local v170 = tonumber(string.match(v.Image or "", "(%d+)%s*$"));
        local v171;

        if v170 == nil then
            v171 = false;
        else
            v171 = v170 > 0;
        end;

        if v171 then
            u169[v] = new("ImageLabel", {
                BackgroundTransparency = 1,
                ZIndex = 2,
                Name = "Vip" .. v.Name,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Image = v.Image,
                ScaleType = Enum.ScaleType.Fit,
                Parent = p165
            });
        end;
    end;

    if next(u169) == nil then
        return false;
    end;

    local u172 = 0;

    for _, v in u150 do
        u172 = math.max(u172, v.Wide);
    end;

    local Parent = u166.Parent;
    local u173;

    if Parent then
        u173 = Parent:FindFirstChild("Amount");
    else
        u173 = Parent;
    end;

    local function u182() -- Line: 419
        -- upvalues: u166 (copy), u167 (copy), u173 (copy), u172 (ref), u169 (copy), stickerFoot (ref), Parent (copy), u168 (copy)
        local AbsoluteSize = u166.AbsoluteSize;
        local X = AbsoluteSize.X;
        local Y = AbsoluteSize.Y;

        if X < 2 or Y < 2 then
            return;
        end;

        local v174 = u167();
        local v175 = math.min(X, Y) * 0.95;
        local v176 = (X - v175) / 2;
        local v177 = (Y - v175) / 2;
        local v178 = v175 * v174 / 2;
        local math_max_ret = math.max(3, v175 * v174 * 0.04);
        local math_max_ret2 = math.max(v177, 4);
        local v179 = Y - 4;

        if v174 < 1 then
            v179 = Y - 6 - 38 - 4;

            if u173 and (u173:IsA("GuiObject") and u173.AbsoluteSize.Y > 0) then
                v179 = u173.AbsolutePosition.Y - u166.AbsolutePosition.Y - 4;
            end;
        end;

        local v180 = X / 2 - v178 - math_max_ret - 4;
        local math_min_ret = math.min(v179 - math_max_ret2, v180 / u172);

        for i in u169 do
            if i.Side > 0 then
                local v181 = stickerFoot(Parent, u166, X / 2 + v178 + math_max_ret, X / 2 + v178 + math_max_ret + i.Wide * math_min_ret);

                if v181 and math_max_ret2 < v181 then
                    math_max_ret2 = math.min(v181, v179);
                    math_min_ret = math.min(v179 - math_max_ret2, v180 / u172);
                end;
            end;
        end;

        if u168 then
            u168.Visible = math_min_ret < 32;
        end;

        for i, v in u169 do
            v.Visible = math_min_ret >= 32;
            v.Position = UDim2.fromScale((X / 2 + i.Side * (v178 + math_max_ret + i.Wide * math_min_ret / 2) - v176) / v175, ((math_max_ret2 + v179) / 2 - v177) / v175);
            v.Size = UDim2.fromScale(math.max(math_min_ret, 0) / v175, math.max(math_min_ret, 0) / v175);
        end;
    end;

    u182();
    u166:GetPropertyChangedSignal("AbsoluteSize"):Connect(u182);
    p165:GetAttributeChangedSignal("ClearShare"):Connect(u182);

    if u173 and u173:IsA("GuiObject") then
        u173:GetPropertyChangedSignal("AbsolutePosition"):Connect(u182);
        u173:GetPropertyChangedSignal("AbsoluteSize"):Connect(u182);
    end;

    local function watch(p183) -- Line: 474
        -- upvalues: u182 (copy)
        if p183.Name == "BestValue" and p183:IsA("GuiObject") then
            p183:GetPropertyChangedSignal("Visible"):Connect(u182);
            local Tag = p183:FindFirstChild("Tag");

            if Tag and Tag:IsA("GuiObject") then
                Tag:GetPropertyChangedSignal("AbsoluteSize"):Connect(u182);
            end;

            u182();
        end;
    end;

    if Parent then
        local BestValue = Parent:FindFirstChild("BestValue");

        if BestValue then
            watch(BestValue);
        else
            local u184 = nil;
            u184 = Parent.ChildAdded:Connect(function(p185) -- Line: 490
                -- upvalues: u184 (ref), watch (copy)
                if p185.Name == "BestValue" then
                    u184:Disconnect();
                    task.defer(watch, p185);
                end;
            end);
        end;
    end;

    return true;
end;

function u134.VIP(u186, p187, u188) -- Line: 501
    -- upvalues: new (copy), vipSides (copy), box (copy), Color3_fromRGB (copy), spike (copy), u9 (copy), u6 (copy), Color3_new_ret (copy), spark (copy), Color3_new_ret2 (copy), Progression (copy), seq (copy), glyph (copy), u7 (copy)
    if u188 then
        u188 = u188.Amount;
    end;

    local function share() -- Line: 506
        -- upvalues: u188 (copy), u186 (copy)
        if not u188 then
            return 1;
        end;

        local v189 = tonumber(u186:GetAttribute("ClearShare")) or 0.68;

        return math.clamp(v189, 0.2, 1);
    end;

    local u190;

    if u188 then
        local v191 = {
            Name = "Clear",
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromScale(0.5, 0)
        };
        local UDim2_fromScale = UDim2.fromScale;
        local v192;

        if u188 then
            local v193 = tonumber(u186:GetAttribute("ClearShare")) or 0.68;
            v192 = math.clamp(v193, 0.2, 1);
        else
            v192 = 1;
        end;

        local v194;

        if u188 then
            local v195 = tonumber(u186:GetAttribute("ClearShare")) or 0.68;
            v194 = math.clamp(v195, 0.2, 1);
        else
            v194 = 1;
        end;

        v191.Size = UDim2_fromScale(v192, v194);
        v191.Parent = u186;
        u190 = new("Frame", v191);
        u186:GetAttributeChangedSignal("ClearShare"):Connect(function() -- Line: 512
            -- upvalues: u190 (copy), u188 (copy), u186 (copy)
            local UDim2_fromScale2 = UDim2.fromScale;
            local v196;

            if u188 then
                local v197 = tonumber(u186:GetAttribute("ClearShare")) or 0.68;
                v196 = math.clamp(v197, 0.2, 1);
            else
                v196 = 1;
            end;

            local v198;

            if u188 then
                local v199 = tonumber(u186:GetAttribute("ClearShare")) or 0.68;
                v198 = math.clamp(v199, 0.2, 1);
            else
                v198 = 1;
            end;

            u190.Size = UDim2_fromScale2(v196, v198);
        end);
    else
        u190 = u186;
    end;

    local v200 = new("Frame", {
        Name = "SideSparks",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Parent = u190
    });
    local v201 = vipSides(u186, p187, share, v200);

    for _, v in { { -0.42, 24 }, { -0.16, 10 }, { 1.16, -10 }, { 1.42, -24 } } do
        box(u190, v[1] - v[2] * 0.006, 0.3, 0.2, 1.7, Color3_fromRGB(255, 240, 200), {
            Turn = -90,
            Rot = v[2],
            Fade = { 0.62, 1 }
        });
    end;

    for _, v in {
        {
            0.2,
            0.2,
            0.27,
            0.075,
            0.08,
            Color3_fromRGB(255, 214, 120)
        },
        {
            0.8,
            0.2,
            0.73,
            0.075,
            0.08,
            Color3_fromRGB(255, 214, 120)
        },
        {
            0.34,
            0.13,
            0.385,
            0.085,
            0.09,
            Color3_fromRGB(206, 48, 78)
        },
        {
            0.66,
            0.13,
            0.615,
            0.085,
            0.09,
            Color3_fromRGB(64, 116, 214)
        },
        {
            0.5,
            0.07,
            0.5,
            0.1,
            0.11,
            Color3_fromRGB(52, 166, 120)
        }
    } do
        spike(u190, v[1], v[2], v[3], 0.4, v[4], u9);
        local v202 = v[1];
        local v203 = v[2];
        local v204 = v[5];
        local v205 = v[6];
        local v206 = {
            Edge = { u6, 1.5 }
        } or {};
        v206.Round = true;
        box(u190, v202, v203, v204, v204, v205, v206);
        local v207 = v[1] - v[5] * 0.16;
        local v208 = v[2] - v[5] * 0.16;
        local v209 = v[5] * 0.3;
        local v210 = {
            T = 0.25
        } or {};
        v210.Round = true;
        box(u190, v207, v208, v209, v209, Color3_new_ret, v210);
    end;

    box(u190, 0.5, 0.4, 0.62, 0.11, u9, {
        Round = 0.2
    });

    for i, v in { 0.28, 0.39, 0.5, 0.61, 0.72 } do
        local v211;

        if i % 2 == 1 then
            v211 = Color3_fromRGB(206, 48, 78);
        else
            v211 = Color3_fromRGB(64, 116, 214);
        end;

        local v212 = nil or {};
        v212.Round = true;
        box(u190, v, 0.4, 0.05, 0.05, v211, v212);
    end;

    spark(v200, -0.34, 0.4, 0.16, Color3_new_ret, 0.1);
    spark(v200, 1.34, 0.34, 0.18, Color3_new_ret);
    v200.Visible = v200.Visible or not v201;
    spark(u190, 1.1, 0.12, 0.1, Color3_new_ret, 0.1);
    spark(u190, -0.12, 0.14, 0.1, Color3_new_ret, 0.2);
    box(u190, 0.5, 0.735, 0.98, 0.46, Color3_new_ret2, {
        Round = 0.16,
        T = 0.55
    });
    box(u190, 0.5, 0.715, 0.98, 0.46, u9, {
        Round = 0.16
    });
    local Finish_GoldSwirl = Progression.CosmeticById.Finish_GoldSwirl;

    if Finish_GoldSwirl then
        Finish_GoldSwirl = Finish_GoldSwirl.Wrap;
    end;

    if Finish_GoldSwirl then
        local v213 = box(u190, 0.5, 0.715, 0.87, 0.35, Color3_fromRGB(20, 20, 22), {
            Round = 0.1
        });
        v213.Name = "SwirlBoard";
        new("ImageLabel", {
            Name = "Swirl",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Image = Finish_GoldSwirl.Image,
            ScaleType = Enum.ScaleType.Tile,
            TileSize = UDim2.fromScale(0.5, 1.243),
            Parent = v213
        }, { new("UICorner", {
                CornerRadius = UDim.new(0.1, 0)
            }) });
        box(v213, 0.5, 0.5, 1, 1, Color3_new_ret2, {
            Round = 0.1,
            T = 0.72
        });
    else
        box(u190, 0.5, 0.715, 0.87, 0.35, seq(Color3_fromRGB(120, 22, 46), Color3_fromRGB(54, 10, 22)), {
            Round = 0.1
        });
    end;

    for i = 0, 6 do
        local v214 = i;

        for _, v in { 0.512, 0.918 } do
            local v215, v216 = Color3_fromRGB(255, 250, 222);
            local v217 = v216 or {};
            v217.Round = true;
            box(u190, v214 * 0.14 + 0.08, v, 0.05, 0.05, v215, v217);
        end;
    end;

    for i = 0, 1 do
        local v218 = i;

        for _, v in { 0.034, 0.966 } do
            local v219, v220 = Color3_fromRGB(255, 250, 222);
            local v221 = v220 or {};
            v221.Round = true;
            box(u190, v, v218 * 0.14 + 0.64, 0.05, 0.05, v219, v221);
        end;
    end;

    local v222;

    if Finish_GoldSwirl then
        v222 = seq(Color3_new_ret, u6, u7);
    else
        v222 = u9;
    end;

    local v223 = glyph(u190, "VIP", 0.5, 0.735, 0.8, 0.34, v222, "Display");

    if Finish_GoldSwirl then
        new("UIStroke", {
            Thickness = 2,
            Transparency = 0.05,
            Color = Color3_fromRGB(14, 11, 8),
            Parent = v223
        });
    end;
end;

function u134.GuaranteedSolo(p224, p225) -- Line: 573
    -- upvalues: box (copy), Color3_fromRGB (copy), seq (copy), u10 (copy), u8 (copy), u9 (copy), Color3_new_ret (copy), spark (copy)
    for _, v in { -16, 0, 16 } do
        box(p225, 0.5 - v * 0.004, 0.36, 0.2, 1.3, Color3_fromRGB(255, 238, 200), {
            Turn = 90,
            Z = 2,
            Rot = v,
            Fade = { 0.55, 1 }
        });
    end;

    box(p224, 0.5, 0.9, 1.2, 0.2, seq(Color3_fromRGB(255, 226, 160), Color3_fromRGB(150, 82, 40)), {
        Round = true
    });
    box(p224, 0.5, 0.885, 1, 0.13, Color3_fromRGB(255, 236, 190), {
        Round = true,
        T = 0.35
    });
    box(p224, 0.5, 0.87, 0.36, 0.07, u10, {
        Round = true,
        Turn = 0
    });
    box(p224, 0.5, 0.72, 0.055, 0.3, u10, {
        Turn = 0
    });
    box(p224, 0.5, 0.35, 0.4, 0.5, u8, {
        Round = 0.5
    });
    box(p224, 0.5, 0.34, 0.36, 0.46, seq(Color3_fromRGB(250, 246, 232), Color3_fromRGB(190, 182, 166), Color3_fromRGB(110, 102, 92)), {
        Round = 0.5,
        Turn = 0
    });

    for i = 0, 5 do
        box(p224, 0.5, i * 0.056 + 0.2, i == 0 and 0.24 or 0.34, 0.02, Color3_fromRGB(52, 44, 40), {
            Round = true
        });
        local _ = i;
    end;

    box(p224, 0.5, 0.34, 0.06, 0.46, u10, {
        Turn = 0,
        Round = 0.4
    });
    box(p224, 0.5, 0.55, 0.42, 0.1, u9, {
        Round = 0.4
    });
    local v226, v227 = Color3_fromRGB(206, 48, 78);
    local v228 = v227 or {};
    v228.Round = true;
    box(p224, 0.5, 0.55, 0.06, 0.06, v226, v228);
    box(p224, 0.39, 0.32, 0.04, 0.26, Color3_new_ret, {
        Round = true,
        T = 0.35
    });

    for i = 0, 13 do
        local v229 = i * 0.262 + -1.2;
        local v230;

        if math.abs(v229 - 0.5) > 0.3 then
            local v231 = Color3_fromRGB(20, 5, 10);
            local v232 = {
                T = 0.1
            } or {};
            v232.Round = true;
            box(p224, v229, (i % 2 == 0 and 0.03 or 0) + 0.93, 0.2, 0.2, v231, v232);
            box(p224, v229, 1.1, 0.3, 0.24, Color3_fromRGB(20, 5, 10), {
                Round = 0.5,
                T = 0.1
            });
            v230 = i;
        else
            v230 = i;
        end;
    end;

    spark(p224, 0.84, 0.2, 0.18, Color3_new_ret);
    spark(p224, 0.14, 0.34, 0.13, Color3_new_ret, 0.1);
end;

function u134.FeaturedEncore(p233, p234) -- Line: 605
    -- upvalues: box (copy), seq (copy), Color3_fromRGB (copy), u9 (copy), u7 (copy), glyph (copy), spark (copy), Color3_new_ret (copy)
    box(p234, 0.5, 0.95, 1.1, 0.24, seq(Color3_fromRGB(150, 92, 46), Color3_fromRGB(62, 33, 16)), {
        Z = 2
    });

    for i = 0, 1 do
        local v235 = i;

        for i2 = 0, 4 do
            local v236 = i2 * 0.042 + 0.015;

            if v235 ~= 0 then
                v236 = 1 - v236;
            end;

            box(p234, v236, 0.5, 0.05, 1.1, seq(Color3_fromRGB(188, 36, 62), Color3_fromRGB(104, 16, 34), Color3_fromRGB(66, 8, 20)), {
                Z = 2,
                Turn = v235 == 0 and 0 or 180
            });
            local _ = i2;
        end;

        box(p234, v235 == 0 and 0.1 or 0.9, 0.66, 0.2, 0.06, u9, {
            Round = 0.5,
            Z = 2
        });
    end;

    for i = 0, 6 do
        box(p234, i / 6, 0, 0.19, 0.46, u7, {
            Round = 0.5,
            Z = 2
        });
        local _ = i;
    end;

    for i = 0, 6 do
        box(p234, i / 6, 0, 0.18, 0.4, seq(Color3_fromRGB(196, 40, 66), Color3_fromRGB(98, 14, 32)), {
            Round = 0.5,
            Z = 2
        });
        local _ = i;
    end;

    glyph(p233, "★", 0.51, 0.53, 0.86, 0.86, Color3_fromRGB(40, 8, 16));
    glyph(p233, "★", 0.5, 0.5, 0.86, 0.86, u9);
    glyph(p233, "★", 0.5, 0.505, 0.46, 0.46, Color3_fromRGB(255, 250, 226));

    for _, v in { { 0.26, 0.95, -24 }, { 0.78, 0.97, 28 }, { 0.6, 1, -8 } } do
        box(p233, v[1] + 0.06, v[2], 0.2, 0.025, Color3_fromRGB(52, 128, 74), {
            Round = true,
            Rot = v[3]
        });
        local v237 = v[1] - 0.04;
        local v238 = v[2] - 0.01 - v[3] * 0.0012;
        local v239, v240 = Color3_fromRGB(232, 46, 78);
        local v241 = v240 or {};
        v241.Round = true;
        box(p233, v237, v238, 0.1, 0.1, v239, v241);
        local v242 = v[1] - 0.045;
        local v243 = v[2] - 0.018 - v[3] * 0.0012;
        local v244, v245 = Color3_fromRGB(255, 132, 150);
        local v246 = v245 or {};
        v246.Round = true;
        box(p233, v242, v243, 0.05, 0.05, v244, v246);
    end;

    spark(p233, 0.88, 0.26, 0.15, Color3_new_ret);
    spark(p233, 0.12, 0.4, 0.12, Color3_new_ret, 0.1);
end;

local function horn(p247, p248, p249, p250, p251, p252) -- Line: 635
    -- upvalues: new (copy), box (copy), Color3_fromRGB (copy), u10 (copy), u9 (copy), u6 (copy)
    local v253 = new("Frame", {
        Name = "Horn",
        BackgroundTransparency = 1,
        ZIndex = 2,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(p248, p249),
        Size = UDim2.fromScale(p250, p250),
        Rotation = p252 or 0,
        Parent = p247
    });
    local v254 = -p251;
    box(v253, 0.5 - v254 * 0.44, 0.5, 0.06, 0.05, Color3_fromRGB(214, 216, 224), {
        Round = true
    });
    box(v253, 0.5 - v254 * 0.47, 0.5, 0.025, 0.09, Color3_fromRGB(170, 172, 184), {
        Round = true
    });
    box(v253, 0.5 - v254 * 0.05, 0.5, 0.76, 0.045, u10, {
        Round = true
    });
    box(v253, 0.5 - v254 * 0.06, 0.6, 0.5, 0.04, u10, {
        Round = true
    });
    box(v253, 0.5 - v254 * 0.31, 0.55, 0.05, 0.14, u9, {
        Round = true
    });
    box(v253, 0.5 + v254 * 0.19, 0.55, 0.05, 0.14, u9, {
        Round = true
    });

    for i = -1, 1 do
        box(v253, 0.5 - v254 * 0.04 + i * 0.08, 0.42, 0.05, 0.16, u10, {
            Turn = 0,
            Round = 0.3
        });
        box(v253, 0.5 - v254 * 0.04 + i * 0.08, 0.335, 0.07, 0.03, u6, {
            Round = true
        });
        local _ = i;
    end;

    for i = 0, 6 do
        local v255 = i / 6;
        box(v253, 0.5 + v254 * (v255 * 0.16 + 0.3), 0.5, 0.04, v255 * 0.27 * v255 + 0.05, u10, {
            Turn = 0,
            Round = 0.5
        });
        local _ = i;
    end;

    box(v253, 0.5 + v254 * 0.47, 0.5, 0.035, 0.34, u6, {
        Round = true
    });
    box(v253, 0.5 + v254 * 0.475, 0.5, 0.018, 0.27, Color3_fromRGB(96, 56, 20), {
        Round = true
    });

    return v253;
end;

function u134.FeaturedDuet(p256, p257) -- Line: 663
    -- upvalues: box (copy), Color3_fromRGB (copy), seq (copy), u10 (copy), u8 (copy), u9 (copy), horn (copy), note (copy), u6 (copy), spark (copy), Color3_new_ret (copy)
    for _, v in { { 0.16, -26 }, { 0.84, 26 } } do
        box(p257, v[1], 0.34, 0.22, 1.3, Color3_fromRGB(255, 238, 200), {
            Turn = 90,
            Z = 2,
            Rot = v[2],
            Fade = { 0.5, 1 }
        });
    end;

    box(p256, 0.5, 0.93, 1.2, 0.18, seq(Color3_fromRGB(255, 226, 160), Color3_fromRGB(150, 82, 40)), {
        Round = true
    });
    box(p256, 0.5, 0.915, 1, 0.11, Color3_fromRGB(255, 236, 190), {
        Round = true,
        T = 0.35
    });
    box(p256, 0.5, 0.89, 0.26, 0.05, u10, {
        Round = true,
        Turn = 0
    });
    box(p256, 0.5, 0.71, 0.04, 0.36, u10, {
        Turn = 0
    });
    box(p256, 0.5, 0.36, 0.24, 0.32, u8, {
        Round = 0.5
    });
    box(p256, 0.5, 0.35, 0.21, 0.29, seq(Color3_fromRGB(250, 246, 232), Color3_fromRGB(190, 182, 166), Color3_fromRGB(110, 102, 92)), {
        Round = 0.5,
        Turn = 0
    });

    for i = 0, 4 do
        box(p256, 0.5, i * 0.05 + 0.25, i == 0 and 0.13 or 0.19, 0.014, Color3_fromRGB(52, 44, 40), {
            Round = true
        });
        local _ = i;
    end;

    box(p256, 0.5, 0.52, 0.25, 0.055, u9, {
        Round = 0.4
    });
    local v258, v259 = Color3_fromRGB(206, 48, 78);
    local v260 = v259 or {};
    v260.Round = true;
    box(p256, 0.5, 0.52, 0.04, 0.04, v258, v260);
    horn(p256, 0.2, 0.46, 0.52, -1, -12);
    horn(p256, 0.8, 0.46, 0.52, 1, 12);
    note(p256, 0.1, 0.13, 0.2, u6, 0.1);
    note(p256, 0.92, 0.11, 0.17, u6, 0.2);
    spark(p256, 0.3, 0.12, 0.13, Color3_new_ret);
    spark(p256, 0.72, 0.2, 0.11, Color3_new_ret, 0.1);
end;

local function flying(p261, p262) -- Line: 689
    -- upvalues: u8 (copy), box (copy), u9 (copy), Color3_fromRGB (copy)
    for _, v in p262 do
        local v263 = v[1];
        local v264 = v[2] + v[3] * 0.06;
        local v265 = v[3];
        local v266 = nil or {};
        v266.Round = true;
        box(p261, v263, v264, v265, v265, u8, v266);
        local v267 = v[1];
        local v268 = v[2];
        local v269 = v[3];
        local v270 = nil or {};
        v270.Round = true;
        box(p261, v267, v268, v269, v269, u9, v270);
        local v271 = v[1];
        local v272 = v[2];
        local v273 = v[3] * 0.62;
        local v274, v275 = Color3_fromRGB(186, 136, 58);
        local v276 = v275 or {};
        v276.Round = true;
        box(p261, v271, v272, v273, v273, v274, v276);
    end;
end;

function u134.JazzCashPack(p277) -- Line: 696
    -- upvalues: flying (copy), stack (copy), coin (copy), spark (copy), Color3_new_ret (copy)
    flying(p277, { { 1.3, 0.34, 0.12 }, { -0.14, 0.4, 0.1 } });
    stack(p277, 0.26, 0.84, 0.32, 3);
    coin(p277, 0.62, 0.54, 0.56);
    stack(p277, 0.8, 0.9, 0.26, 2);
    spark(p277, 0.86, 0.2, 0.16, Color3_new_ret);
end;

function u134.JazzCashPackMedium(p278) -- Line: 703
    -- upvalues: flying (copy), bundle (copy), stack (copy), coin (copy), spark (copy), Color3_new_ret (copy)
    flying(p278, { { 1.36, 0.36, 0.14 }, { -0.32, 0.4, 0.13 }, { 1.22, 0.1, 0.1 }, { -0.12, 0.14, 0.1 } });
    bundle(p278, 0.44, 0.3, 0.6, -10);
    stack(p278, 0.04, 0.86, 0.3, 4);
    stack(p278, 0.94, 0.88, 0.3, 6);
    stack(p278, 0.3, 0.92, 0.3, 3);
    coin(p278, 0.6, 0.64, 0.52);
    spark(p278, 0.2, 0.14, 0.16, Color3_new_ret);
    spark(p278, 0.86, 0.22, 0.14, Color3_new_ret, 0.1);
end;

function u134.JazzCashPackLarge(p279, p280) -- Line: 713
    -- upvalues: glow (copy), Color3_fromRGB (copy), flying (copy), bundle (copy), stack (copy), coin (copy), spark (copy), Color3_new_ret (copy)
    glow(p280, 0.5, 0.5, 1.7, Color3_fromRGB(255, 236, 160), 0.84);
    flying(p279, { { 1.5, 0.3, 0.16 }, { -0.5, 0.34, 0.16 }, { 1.36, 0.08, 0.12 }, { -0.34, 0.1, 0.12 }, { 1.62, 0.62, 0.13 }, { -0.64, 0.66, 0.13 }, { 1.74, 0.14, 0.1 }, { -0.76, 0.16, 0.1 } });
    bundle(p279, 0.02, 0.36, 0.56, -18);
    bundle(p279, 0.98, 0.36, 0.56, 18);
    bundle(p279, 0.5, 0.2, 0.66, 0);
    stack(p279, -0.16, 0.9, 0.3, 5);
    stack(p279, 1.16, 0.9, 0.3, 4);
    stack(p279, 0.12, 0.92, 0.3, 8);
    stack(p279, 0.88, 0.92, 0.3, 9);
    stack(p279, 0.33, 0.96, 0.28, 6);
    stack(p279, 0.67, 0.96, 0.28, 5);
    coin(p279, 0.28, 0.8, 0.32);
    coin(p279, 0.74, 0.82, 0.3);
    coin(p279, 0.5, 0.64, 0.5);
    spark(p279, 0.24, 0.1, 0.2, Color3_new_ret);
    spark(p279, 0.84, 0.16, 0.16, Color3_new_ret);
    spark(p279, 0.66, 0.46, 0.12, Color3_new_ret);
    spark(p279, -0.1, 0.24, 0.12, Color3_new_ret, 0.1);
end;

function u134.Default(p281) -- Line: 735
    -- upvalues: pair (copy), u9 (copy)
    pair(p281, 0.47, 0.53, 0.9, u9);
end;

u1.Keys = {};

local function crescent(p282, p283) -- Line: 196
    -- upvalues: box (copy)
    for i = -22, 22 do
        local math_rad_ret = math.rad(i * 122 / 22);
        local v284 = (1 - (i / 22.2) ^ 2) * 0.23 + 0.02;
        box(p282, 0.5 - math.cos(math_rad_ret) * (0.5 - v284 / 2), math.sin(math_rad_ret) * (0.5 - v284 / 2) + 0.5, v284, 0.1, p283, {
            Rot = -math.deg(math_rad_ret)
        });
        local _ = i;
    end;
end;

for i in u134 do
    table.insert(u1.Keys, i);
end;

table.sort(u1.Keys);

function u1.draw(p285, p286, p287, p288) -- Line: 746
    -- upvalues: u134 (copy)
    local success, result = pcall(u134[p285] or u134.Default, p286, p287 or p286, p288 or {});

    if not success then
        warn("[JBS UI] shop art " .. tostring(p285) .. ": " .. tostring(result));
    end;
end;

local u310 = {
    Outfit = function(p289, p290, p291, p292) -- Line: 756, Name: Outfit
        -- upvalues: Color3_fromRGB (copy), box (copy), u3 (copy), spark (copy), Color3_new_ret (copy)
        local v293 = p292.Lapel or Color3_fromRGB(26, 18, 30);
        local v294 = p292.Tie or Color3_fromRGB(26, 18, 30);
        box(p289, 0.21, 0.6, 0.18, 0.58, p290, {
            Rot = 9,
            Round = 0.35,
            Turn = 60
        });
        box(p289, 0.79, 0.6, 0.18, 0.58, p290, {
            Rot = -9,
            Round = 0.35,
            Turn = 60
        });
        box(p289, 0.5, 0.6, 0.52, 0.7, p290, {
            Round = 0.12,
            Turn = 45
        });
        box(p289, 0.5, 0.36, 0.23, 0.23, p292.Shirt or u3, {
            Rot = 45
        });
        box(p289, 0.385, 0.45, 0.1, 0.38, v293, {
            Rot = -27,
            Round = 0.2
        });
        box(p289, 0.615, 0.45, 0.1, 0.38, v293, {
            Rot = 27,
            Round = 0.2
        });
        box(p289, 0.445, 0.28, 0.11, 0.09, v294, {
            Rot = 14,
            Round = 0.25
        });
        box(p289, 0.555, 0.28, 0.11, 0.09, v294, {
            Rot = -14,
            Round = 0.25
        });
        local v295 = nil or {};
        v295.Round = true;
        box(p289, 0.5, 0.28, 0.07, 0.07, v294, v295);
        local v296 = nil or {};
        v296.Round = true;
        box(p289, 0.5, 0.7, 0.05, 0.05, v294, v296);
        local v297 = nil or {};
        v297.Round = true;
        box(p289, 0.5, 0.82, 0.05, 0.05, v294, v297);

        if p291 then
            spark(p289, 0.36, 0.72, 0.1, Color3_new_ret);
            spark(p289, 0.64, 0.66, 0.08, Color3_new_ret);
            spark(p289, 0.2, 0.62, 0.07, Color3_new_ret);
            spark(p289, 0.8, 0.74, 0.07, Color3_new_ret);
        end;
    end,

    Finish = function(p298, p299, p300, p301) -- Line: 776, Name: Finish
        -- upvalues: u6 (copy), new (copy), box (copy), Color3_new_ret2 (copy), spark (copy), Color3_new_ret (copy)
        local v302 = p301.Tie or u6;
        local v303 = new("Frame", {
            Name = "Horn",
            BackgroundTransparency = 1,
            Rotation = -16,
            Size = UDim2.fromScale(1, 1),
            Parent = p298
        });
        box(v303, 0.46, 0.57, 0.46, 0.22, Color3_new_ret2, {
            Round = 0.5,
            T = 1,
            Edge = { v302, 3, 0.1 }
        });
        box(v303, 0.46, 0.46, 0.72, 0.075, p299, {
            Round = 0.4,
            Turn = 0
        });
        box(v303, 0.76, 0.46, 0.12, 0.13, p299, {
            Turn = 0
        });
        box(v303, 0.83, 0.46, 0.08, 0.22, p299, {
            Round = 0.2,
            Turn = 0
        });
        box(v303, 0.89, 0.46, 0.06, 0.36, p299, {
            Round = 0.4,
            Turn = 0
        });

        for i = 0, 2 do
            box(v303, i * 0.1 + 0.38, 0.52, 0.075, 0.34, p299, {
                Round = 0.3,
                Turn = 0
            });
            local v304 = nil or {};
            v304.Round = true;
            box(v303, i * 0.1 + 0.38, 0.32, 0.07, 0.07, v302, v304);
            local _ = i;
        end;

        box(v303, 0.1, 0.46, 0.05, 0.12, v302, {
            Round = 0.4
        });

        if p300 then
            spark(p298, 0.7, 0.2, 0.14, Color3_new_ret);
            spark(p298, 0.3, 0.8, 0.1, Color3_new_ret);
        end;
    end,

    Stand = function(p305, p306, p307, p308) -- Line: 794, Name: Stand
        -- upvalues: u3 (copy), box (copy), Color3_fromRGB (copy), spark (copy), Color3_new_ret (copy)
        local v309 = p308.Sheet or u3;
        box(p305, 0.3, 0.72, 0.06, 0.34, p306, {
            Turn = 45
        });
        box(p305, 0.3, 0.9, 0.4, 0.07, p306, {
            Round = 0.3,
            Turn = 0
        });
        box(p305, 0.3, 0.42, 0.5, 0.42, p306, {
            Round = 0.08,
            Turn = 45
        });
        box(p305, 0.3, 0.42, 0.4, 0.32, Color3_fromRGB(20, 12, 30), {
            Round = 0.06,
            T = 0.35
        });
        box(p305, 0.22, 0.32, 0.15, 0.2, v309, {
            Rot = -4
        });
        box(p305, 0.38, 0.32, 0.15, 0.2, v309, {
            Rot = 4
        });
        box(p305, 0.93, 0.55, 0.06, 0.78, p306, {
            Turn = 90
        });
        box(p305, 0.9, 0.3, 0.12, 0.24, p306, {
            Round = 0.3,
            Turn = 45
        });
        box(p305, 0.78, 0.62, 0.34, 0.09, p306, {
            Round = 0.4,
            Turn = 0
        });
        box(p305, 0.65, 0.79, 0.055, 0.3, p306, {
            Turn = 90
        });

        if p307 then
            spark(p305, 0.18, 0.5, 0.1, Color3_new_ret);
            spark(p305, 0.42, 0.52, 0.08, Color3_new_ret);
            spark(p305, 0.78, 0.2, 0.12, Color3_new_ret);
        end;
    end
};

function u1.lookIcon(p311, p312, p313) -- Line: 813
    -- upvalues: u12 (copy), u310 (copy), u9 (copy)
    local v314 = u12[p312] or u12.Passes;
    local success, result = pcall(u310[p311] or u310.Outfit, p313, v314.Fill or u9, p312 == "Stardust", v314);

    if not success then
        warn("[JBS UI] shop look " .. tostring(p311) .. ": " .. tostring(result));
    end;
end;

function u1.sky(p315, p316) -- Line: 822
    -- upvalues: u12 (copy), Kit (copy), new (copy), Color3_new_ret (copy), seq (copy), Color3_fromRGB (copy), u1 (copy), box (copy), Theme (copy), spark (copy), crescent (copy)
    local v317 = u12[p316] or u12.Passes;
    p315.BackgroundColor3 = v317.Low;
    p315:ClearAllChildren();
    Kit.corner(UDim.new(0, 12)).Parent = p315;
    local v318 = {
        Name = "Wash",
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3_new_ret,
        Parent = p315
    };
    local v319 = {};
    local v320 = {
        Rotation = 25
    };
    local v321;

    if p316 == "Rainbow" then
        v321 = seq(Color3_fromRGB(96, 30, 92), Color3_fromRGB(60, 36, 128), Color3_fromRGB(22, 64, 120), Color3_fromRGB(16, 78, 74));
    elseif p316 == "Diamond" then
        v321 = seq(Color3_fromRGB(58, 148, 248), Color3_fromRGB(176, 220, 255), Color3_fromRGB(242, 249, 255), Color3_fromRGB(250, 253, 255), Color3_fromRGB(186, 222, 255));
    else
        v321 = seq(v317.Top, v317.Low, v317.Low:Lerp(v317.Top, 0.45));
    end;

    v320.Color = v321;
    v319[1] = new("UIGradient", v320);
    new("Frame", v318, v319);
    local v322 = {
        Group = p315,
        Stars = {},
        Rays = u1.rays(p315, 0.18, 0.5, 14, v317.Ray, 0.78, 0.026)
    };
    local v323 = new("Frame", {
        Name = "Lamp",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.18, 0.5),
        Size = UDim2.fromScale(1, 1),
        Parent = p315
    });
    new("UIAspectRatioConstraint", {
        AspectRatio = 1,
        DominantAxis = Enum.DominantAxis.Height,
        Parent = v323
    });

    for i = 0, 11 do
        local v324 = 1.35 - i * 0.1;
        local Ray = v317.Ray;
        local v325 = {
            T = p316 == "Diamond" and 0.9 or 0.958
        } or {};
        v325.Round = true;
        box(v323, 0.5, 0.5, v324, v324, Ray, v325);
        local _ = i;
    end;

    v322.Lamp = v323;

    if p316 == "Diamond" then
        for i, v in { { 0.1, 0.3, 24, 0.12, 0.62 }, { 0.3, 0.7, -32, 0.1, 0.6 }, { 0.47, 0.2, 38, 0.07, 0.5 }, { 0.62, 0.75, 22, 0.16, 0.5 }, { 0.8, 0.3, -28, 0.12, 0.45 }, { 0.94, 0.6, 30, 0.1, 0.45 } } do
            local v326 = v[1];
            local v327 = v[4];
            local v328;

            if i % 2 == 1 then
                v328 = Color3_new_ret;
            else
                v328 = Color3_fromRGB(96, 176, 255);
            end;

            box(p315, v326, 0.5, v327, 3, v328, {
                Rot = v[3],
                Fade = { v[5], 1 },
                Turn = i % 2 == 1 and 90 or -90
            }).Name = "Facet";
        end;
    end;

    local Random_new_ret = Random.new(41);

    for i = 1, 34 do
        local v329 = i % 7 == 0 and 6 or (i % 3 == 0 and 4 or 2);
        local v330;

        if p316 == "Rainbow" then
            v330 = Color3.fromHSV(i * 0.13 % 1, 0.45, 1);
        elseif p316 == "Lava" then
            v330 = Color3_fromRGB(255, 160, 70);
        elseif p316 == "Diamond" then
            if i % 3 == 0 then
                v330 = Color3_fromRGB(70, 150, 250);
            else
                v330 = Color3_new_ret;
            end;
        elseif i % 5 == 0 then
            v330 = Color3_fromRGB(255, 226, 160);
        else
            v330 = Color3_fromRGB(236, 230, 255);
        end;

        local v331 = new("Frame", {
            Name = "Star",
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(Random_new_ret:NextNumber(0.01, 0.99), Random_new_ret:NextNumber(0.03, 0.97)),
            Size = UDim2.fromOffset(v329, v329),
            BackgroundColor3 = v330,
            BackgroundTransparency = Random_new_ret:NextNumber(0.1, 0.5),
            Parent = p315
        }, { Kit.corner(Theme.Radius.Pill) });
        local v332;

        if v329 > 2 then
            table.insert(v322.Stars, v331);
            v332 = i;
        else
            v332 = i;
        end;
    end;

    v322.Glints = {};

    if p316 == "Diamond" or v317.Glint then
        for i, v in { { 0.045, 0.2, 0.2 }, { 0.3, 0.16, 0.14 }, { 0.03, 0.8, 0.13 }, { 0.8, 0.22, 0.17 }, { 0.265, 0.86, 0.17 } } do
            local v333 = new("Frame", {
                Name = "Glint",
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(v[1], v[2]),
                Size = UDim2.fromScale(v[3], v[3]),
                Parent = p315
            }, { new("UIAspectRatioConstraint", {
                    AspectRatio = 1,
                    DominantAxis = Enum.DominantAxis.Height
                }), new("UIScale", {
                    Name = "Twinkle",
                    Scale = 1
                }) });
            local v334;

            if i % 2 == 0 then
                v334 = v317.Glint or Color3_fromRGB(40, 120, 240);
            else
                v334 = Color3_new_ret;
            end;

            spark(v333, 0.5, 0.5, 1, v334);
            table.insert(v322.Glints, v333.Twinkle);
        end;
    end;

    if p316 == "Stardust" then
        local v335 = new("Frame", {
            Name = "Moon",
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.335, 0.2),
            Size = UDim2.fromScale(0.2, 0.2),
            Parent = p315
        }, { new("UIAspectRatioConstraint", {
                AspectRatio = 1,
                DominantAxis = Enum.DominantAxis.Height
            }) });
        v335.Rotation = -18;
        crescent(v335, Color3_fromRGB(255, 222, 150));
        v322.Moon = v335;
    end;

    return v322;
end;

local u336 = {
    Stardust = seq(Color3_fromRGB(190, 160, 255), Color3_fromRGB(110, 84, 255), Color3_fromRGB(255, 226, 160), Color3_fromRGB(90, 150, 255), Color3_fromRGB(190, 160, 255)),
    Rainbow = rainbow(),
    Lava = seq(Color3_fromRGB(255, 206, 96), Color3_fromRGB(255, 112, 24), Color3_fromRGB(158, 32, 8), Color3_fromRGB(255, 136, 34), Color3_fromRGB(255, 206, 96))
};

local function line(p337, p338, p339, p340, p341, p342, p343, p344) -- Line: 891
    -- upvalues: box (copy)
    local v345 = p340 - p338;
    local v346 = p341 - p339;
    local v347 = (math.sqrt(v345 * v345 + v346 * v346) + p342 * 0.8) / 2;
    local v348 = {
        Round = true
    };
    local math_atan2_ret = math.atan2(v346, v345);
    v348.Rot = math.deg(math_atan2_ret);
    v348.T = p344;

    return box(p337, (p338 + p340) / 4, (p339 + p341) / 2, v347, p342, p343, v348);
end;

local u368 = {
    Stardust = function(p349, p350) -- Line: 896, Name: Stardust
        -- upvalues: box (copy), seq (copy), Color3_fromRGB (copy), new (copy), spark (copy), Color3_new_ret (copy), crescent (copy)
        box(p349, 0.5, 0.5, 1, 1, seq(Color3_fromRGB(40, 26, 130), Color3_fromRGB(92, 38, 168), Color3_fromRGB(26, 58, 152)), {
            Turn = 20
        });
        local Random_new_ret = Random.new(7);

        for i = 1, 26 do
            local v351 = Random_new_ret:NextNumber(0.04, 0.96);
            local v352 = i % 5 == 0 and 0.07 or Random_new_ret:NextNumber(0.025, 0.045);
            local v353 = Random_new_ret:NextNumber(0.01, 0.99);
            local v354;

            if i % 6 == 0 then
                v354 = Color3_fromRGB(255, 226, 160);
            else
                v354 = Color3_fromRGB(236, 230, 255);
            end;

            local v355 = {
                Square = true,
                T = Random_new_ret:NextNumber(0, 0.45)
            } or {};
            v355.Round = true;
            box(p350, v353, v351, v352, v352, v354, v355);
            local _ = i;
        end;

        for _, v in { { 0.1, 0.3, 0.24 }, { 0.22, 0.78, 0.16 }, { 0.62, 0.14, 0.13 }, { 0.8, 0.82, 0.15 } } do
            spark(new("Frame", {
                Name = "Spark",
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(v[1], v[2]),
                Size = UDim2.fromScale(v[3] / 2, v[3]),
                Parent = p350
            }), 0.5, 0.5, 1, Color3_new_ret);
        end;

        crescent(new("Frame", {
            Name = "Moon",
            BackgroundTransparency = 1,
            Rotation = -18,
            ZIndex = 3,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(1, -14, 0.27, 0),
            Size = UDim2.fromScale(0.3, 0.3),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            Parent = p349
        }), Color3_fromRGB(255, 222, 150));
    end,

    Rainbow = function(p356, p357) -- Line: 912, Name: Rainbow
        -- upvalues: box (copy), Color3_new_ret (copy), Color3_new_ret2 (copy)
        local v358 = {};

        for i = 0, 6 do
            v358[i + 1] = ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6 % 1, 0.9, 0.66));
            local _ = i;
        end;

        box(p356, 0.5, 0.5, 1, 1, ColorSequence.new(v358), {
            Turn = 16
        });
        box(p356, 0.5, 0.24, 1, 0.48, Color3_new_ret, {
            Fade = { 0.62, 0.9 }
        });

        for _, v in { { 0.16, 0.06, 0.6 }, { 0.23, 0.02, 0.45 }, { 0.8, 0.07, 0.62 }, { 0.88, 0.02, 0.45 } } do
            box(p357, v[1], 0.5, v[2], 1.6, Color3_new_ret, {
                Rot = 24,
                T = v[3]
            });
        end;

        box(p356, 0.5, 0.86, 1, 0.28, Color3_new_ret2, {
            Fade = { 1, 0.55 }
        });
    end,

    Lava = function(p359, p360) -- Line: 925, Name: Lava
        -- upvalues: box (copy), seq (copy), Color3_fromRGB (copy), line (copy)
        box(p359, 0.5, 0.5, 1, 1, seq(Color3_fromRGB(46, 26, 22), Color3_fromRGB(30, 18, 16), Color3_fromRGB(64, 24, 12)));
        box(p359, 0.5, 0.7, 1, 0.6, Color3_fromRGB(255, 92, 16), {
            Fade = { 1, 0.5 }
        });

        for _, v in { { { 0, 0.36 }, { 0.16, 0.46 }, { 0.26, 0.3 }, { 0.42, 0.18 }, { 0.5, 0 } }, { { 0.16, 0.46 }, { 0.22, 0.66 }, { 0.12, 0.84 }, { 0.2, 1 } }, { { 0.22, 0.66 }, { 0.46, 0.8 }, { 0.62, 0.78 }, { 0.8, 0.92 }, { 0.98, 0.86 }, { 1.1, 1 } }, { { 1.12, 0 }, { 1.2, 0.14 }, { 1.42, 0.1 }, { 1.56, 0.26 }, { 1.74, 0.3 }, { 1.84, 0.48 }, { 2, 0.52 } }, { { 1.74, 0.3 }, { 1.82, 0.14 }, { 1.78, 0 } }, { { 1.84, 0.48 }, { 1.72, 0.68 }, { 1.5, 0.78 }, { 1.44, 1 } }, { { 1.72, 0.68 }, { 1.88, 0.82 }, { 2, 0.84 } } } do
            local v361 = v;

            for _, v2 in {
                { 0.12, Color3_fromRGB(255, 84, 12), 0.72 },
                { 0.06, Color3_fromRGB(255, 116, 26), 0.25 },
                { 0.024, Color3_fromRGB(255, 216, 120), 0 }
            } do
                local v362 = v2;

                for i = 1, #v361 - 1 do
                    line(p360, v361[i][1], v361[i][2], v361[i + 1][1], v361[i + 1][2], v362[1], v362[2], v362[3]);
                    local _ = i;
                end;
            end;
        end;

        for _, v in { { 0.3, 0.88, 0.035 }, { 0.7, 0.2, 0.035 }, { 0.62, 0.9, 0.04 }, { 0.05, 0.64, 0.04 }, { 0.95, 0.2, 0.045 } } do
            local v363 = v[1];
            local v364 = v[2];
            local v365 = v[3];
            local v366 = Color3_fromRGB(255, 180, 80);
            local v367 = {
                Square = true,
                T = 0.15
            } or {};
            v367.Round = true;
            box(p360, v363, v364, v365, v365, v366, v367);
        end;
    end
};

function u1.setButton(p369, p370) -- Line: 948
    -- upvalues: Theme (copy), new (copy), u12 (copy), Kit (copy), u368 (copy), Color3_new_ret (copy), u336 (copy), u9 (copy), Color3_new_ret2 (copy), Color3_fromRGB (copy)
    local Medium = Theme.Radius.Medium;
    local v371 = p369:FindFirstChildOfClass("UIStroke");

    if v371 then
        v371.Enabled = false;
    end;

    local ZIndex = p369.ZIndex;
    local u372 = new("CanvasGroup", {
        Name = "Cloth",
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = (u12[p370] or u12.Passes).Low,
        ZIndex = ZIndex,
        Parent = p369
    }, { Kit.corner(Medium) });
    u372:SetAttribute("ClipIntended", true);
    local u373 = new("Frame", {
        Name = "Pic",
        BackgroundTransparency = 1,
        ZIndex = 2,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        Parent = u372
    }, { new("UIAspectRatioConstraint", {
            AspectRatio = 2,
            AspectType = Enum.AspectType.ScaleWithParentSize,
            DominantAxis = Enum.DominantAxis.Width
        }) });
    u372:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 960, Name: cover
        -- upvalues: u372 (copy), u373 (copy)
        local AbsoluteSize = u372.AbsoluteSize;
        u373.Size = UDim2.fromScale(AbsoluteSize.X <= 0 and 1 or math.max(1, 2 * AbsoluteSize.Y / AbsoluteSize.X), 1);
    end);
    local AbsoluteSize = u372.AbsoluteSize;
    u373.Size = UDim2.fromScale(AbsoluteSize.X <= 0 and 1 or math.max(1, 2 * AbsoluteSize.Y / AbsoluteSize.X), 1);
    local success, result = pcall(u368[p370] or u368.Stardust, u372, u373);

    if not success then
        warn("[JBS UI] set button " .. tostring(p370) .. ": " .. tostring(result));
    end;

    local u374 = new("UIStroke", {
        Thickness = 2,
        Color = Color3_new_ret,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    });
    local u375 = new("UIGradient", {
        Rotation = 35,
        Color = u336[p370] or u9,
        Parent = u374
    });
    new("Frame", {
        Name = "Outline",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        ZIndex = ZIndex + 2,
        Parent = p369
    }, { Kit.corner(Medium), u374 });
    local v376 = new("UIStroke", {
        Thickness = 1.5,
        Transparency = 0.1,
        Color = Color3_new_ret,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    });
    local u377 = new("Frame", {
        Name = "Shown",
        BackgroundTransparency = 1,
        Visible = false,
        Position = UDim2.fromOffset(4, 4),
        Size = UDim2.new(1, -8, 1, -8),
        ZIndex = ZIndex + 2,
        Parent = p369
    }, { Kit.corner(Theme.Radius.Small or Medium), v376 });
    new("UIStroke", {
        Thickness = 1.75,
        Transparency = 0.15,
        Color = Color3_new_ret2,
        LineJoinMode = Enum.LineJoinMode.Round,
        Parent = p369.Label
    });
    local u378 = {
        On = false
    };
    local u379 = false;

    local function show() -- Line: 980
        -- upvalues: u372 (copy), u378 (copy), Color3_new_ret (ref), u379 (ref), Color3_fromRGB (ref), u374 (copy), u377 (copy)
        local v380;

        if u378.On then
            v380 = Color3_new_ret;
        elseif u379 then
            v380 = Color3_fromRGB(224, 224, 224);
        else
            v380 = Color3_fromRGB(176, 176, 176);
        end;

        u372.GroupColor3 = v380;
        u374.Thickness = u378.On and 3.5 or 2.25;
        u374.Transparency = (u378.On or u379) and 0 or 0.15;
        u377.Visible = u378.On;
    end;

    for _, v in {
        { p369.MouseEnter, true },
        { p369.MouseLeave, false },
        { p369.SelectionGained, true },
        { p369.SelectionLost, false }
    } do
        v[1]:Connect(function() -- Line: 987
            -- upvalues: u379 (ref), v (copy), show (copy)
            u379 = v[2];
            show();
        end);
    end;

    function u378.Lit(p381) -- Line: 992
        -- upvalues: u378 (copy), show (copy)
        u378.On = p381;
        show();
    end;

    function u378.Spin(p382) -- Line: 996
        -- upvalues: u378 (copy), u375 (copy), Kit (ref)
        if u378.Tween then
            u378.Tween:Cancel();
            u378.Tween = nil;
        end;

        u375.Rotation = 35;

        if p382 and not Kit.Reduced() then
            u378.Tween = game:GetService("TweenService"):Create(u375, TweenInfo.new(9, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {
                Rotation = 395
            });
            u378.Tween:Play();
        end;
    end;

    show();

    return u378;
end;

function u1.header(p383, p384, p385, p386, p387) -- Line: 1013
    -- upvalues: u12 (copy), new (copy), Color3_new_ret (copy), seq (copy), u6 (copy), Kit (copy)
    local v388 = u12[p386] or u12.Passes;
    local v389 = new("Frame", {
        Name = "Head",
        BackgroundTransparency = 1,
        ZIndex = 7,
        Size = UDim2.new(1, 0, 0, 40),
        LayoutOrder = p385,
        Parent = p383
    });

    for i = 1, 3 do
        new("Frame", {
            Name = "Bar",
            BorderSizePixel = 0,
            ZIndex = 7,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, (i - 1) * 8, 0, 34),
            Size = UDim2.fromOffset(5, i * 7 + 8),
            BackgroundColor3 = Color3_new_ret,
            Parent = v389
        }, { new("UIGradient", {
                Rotation = 90,
                Color = seq(u6, v388.Edge, v388.Top)
            }) });
        local _ = i;
    end;

    new("Frame", {
        Name = "Line",
        BorderSizePixel = 0,
        ZIndex = 7,
        Position = UDim2.new(0, 0, 0, 36),
        Size = UDim2.new(1, 0, 0, 2),
        BackgroundColor3 = v388.Edge,
        Parent = v389
    }, { new("UIGradient", {
            Transparency = NumberSequence.new(0, 1)
        }) });
    local v390 = Kit.text({
        Name = "Title",
        Font = "Display",
        Size = 23,
        Color = "AccentBright",
        Z = 7,
        Wrap = false,
        Text = string.upper(p384),
        Dim = UDim2.new(p387 and 0.58 or 1, -32, 0, 32),
        Pos = UDim2.fromOffset(32, 4),
        Parent = v389
    });
    Kit.scaleDown(v390, 16);
    local v391;

    if p387 then
        v391 = Kit.text({
            Name = "Sub",
            Size = 14,
            Color = "TextDim",
            Z = 7,
            Text = p387,
            Dim = UDim2.new(0.42, -4, 0, 34),
            Anchor = Vector2.new(1, 0),
            Pos = UDim2.new(1, -4, 0, 0),
            X = Enum.TextXAlignment.Right,
            Parent = v389
        });
    else
        v391 = nil;
    end;

    return v389, v391;
end;

function u1.ribbon(p392, p393, p394) -- Line: 1034
    -- upvalues: new (copy), Color3_new_ret (copy), Kit (copy), seq (copy), u6 (copy), Color3_fromRGB (copy)
    local v395 = new("Frame", {
        Name = "Sticker",
        BorderSizePixel = 0,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 28),
        BackgroundColor3 = Color3_new_ret,
        ZIndex = p394,
        Parent = p392
    }, {
        Kit.corner(UDim.new(0, 6)),
        new("UIGradient", {
            Rotation = 90,
            Color = seq(u6, Color3_fromRGB(246, 206, 112), Color3_fromRGB(206, 152, 60))
        }),
        new("UIStroke", {
            Thickness = 2,
            Color = Color3_fromRGB(88, 28, 43),
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        }),
        Kit.pad(0, 10, 0, 10)
    });
    Kit.text({
        Name = "Word",
        Font = "BodyBold",
        Size = 16,
        Wrap = false,
        Text = p393,
        Dim = UDim2.new(0, 0, 1, 0),
        Auto = Enum.AutomaticSize.X,
        X = Enum.TextXAlignment.Center,
        Color = Color3_fromRGB(70, 18, 32),
        Parent = v395,
        Z = p394 + 1
    });

    return v395;
end;

function u1.sheen(p396) -- Line: 1046
    -- upvalues: new (copy), Color3_new_ret (copy), Kit (copy), Theme (copy)
    local v397 = new("Frame", {
        Name = "Sheen",
        BorderSizePixel = 0,
        Visible = false,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3_new_ret,
        ZIndex = p396.ZIndex + 2,
        Parent = p396
    }, { Kit.corner(Theme.Radius.Medium) });
    local v398 = new("UIGradient", {
        Rotation = 20,
        Offset = Vector2.new(-1, 0),
        Parent = v397
    });
    v398.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.4, 1),
        NumberSequenceKeypoint.new(0.5, 0.5),
        NumberSequenceKeypoint.new(0.6, 1),
        NumberSequenceKeypoint.new(1, 1)
    });

    return {
        Run = 0,
        Button = p396,
        Frame = v397,
        Gradient = v398
    };
end;

function u1.sweep(u399) -- Line: 1057
    -- upvalues: Kit (copy), Theme (copy)
    u399.Run = u399.Run + 1;
    local Run = u399.Run;
    u399.Frame.Visible = true;
    u399.Gradient.Offset = Vector2.new(-1, 0);
    Kit.tween(u399.Gradient, Theme.Motion.Shine, {
        Offset = Vector2.new(1, 0)
    }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
    task.delay(Theme.Motion.Shine + 0.05, function() -- Line: 1063
        -- upvalues: u399 (copy), Run (copy)
        if u399.Run == Run then
            u399.Frame.Visible = false;
        end;
    end);
end;

local function stickerBody(p400, p401) -- Line: 1078
    -- upvalues: new (copy), Kit (copy), Color3_new_ret (copy)
    local TweenService = game:GetService("TweenService");
    local u402 = new("UIScale", {
        Name = "Pulse",
        Scale = 1,
        Parent = p400
    });
    new("Frame", {
        Name = "Shadow",
        BorderSizePixel = 0,
        BackgroundTransparency = 0.5,
        ZIndex = 1,
        Position = UDim2.fromOffset(0, p401.Drop),
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = p401.Shade,
        Parent = p400
    }, { Kit.corner(UDim.new(0, p401.Radius)) });
    new("Frame", {
        Name = "Body",
        BorderSizePixel = 0,
        ZIndex = 2,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3_new_ret,
        Parent = p400
    }, { Kit.corner(UDim.new(0, p401.Radius)), new("UIGradient", {
            Rotation = 0,
            Color = p401.Color
        }), new("UIStroke", {
            Color = Color3_new_ret,
            Thickness = p401.Edge,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        }) });
    local u403 = new("Frame", {
        Name = "Shine",
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 3,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3_new_ret,
        Parent = p400
    }, { Kit.corner(UDim.new(0, p401.Radius)) });
    local u404 = new("UIGradient", {
        Rotation = 20,
        Offset = Vector2.new(-3, 0),
        Parent = u403
    });
    u404.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.38, 1),
        NumberSequenceKeypoint.new(0.5, 0.4),
        NumberSequenceKeypoint.new(0.62, 1),
        NumberSequenceKeypoint.new(1, 1)
    });
    local u405 = TweenService:Create(u402, TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Scale = p401.Pulse
    });
    local u406 = TweenService:Create(u404, TweenInfo.new(4, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {
        Offset = Vector2.new(1, 0)
    });
    local u407 = {
        On = false
    };

    function u407.Set(p408) -- Line: 1101
        -- upvalues: u407 (copy), u405 (copy), u406 (copy), u402 (copy), u404 (copy), u403 (copy)
        local v409 = p408 == true;

        if v409 == u407.On then
            return;
        end;

        u407.On = v409;
        u405:Cancel();
        u406:Cancel();
        u402.Scale = 1;
        u404.Offset = Vector2.new(-3, 0);
        u403.Visible = v409;

        if v409 then
            u405:Play();
            u406:Play();
        end;
    end;

    return u407;
end;

function u1.bestValue(p410, p411, p412, p413) -- Line: 1140
    -- upvalues: new (copy), stickerBody (copy), seq (copy), Color3_fromRGB (copy), Kit (copy), u2 (copy)
    local u414 = p412 or "BEST VALUE";
    local u415 = p413 or 6;
    local u416 = new("CanvasGroup", {
        Name = "BestValue",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        ZIndex = p411,
        Parent = p410
    });
    local u417 = new("Frame", {
        Name = "Tag",
        BackgroundTransparency = 1,
        Rotation = 7,
        ZIndex = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Parent = u416
    });
    local u418 = stickerBody(u417, {
        Drop = 6,
        Edge = 2.5,
        Radius = 8,
        Pulse = 1.06,
        Color = seq(Color3_fromRGB(255, 228, 96), Color3_fromRGB(255, 156, 38), Color3_fromRGB(244, 84, 36)),
        Shade = Color3_fromRGB(48, 12, 0)
    });
    Kit.text({
        Name = "Word",
        Font = "Display",
        Size = 19,
        Z = 4,
        Wrap = false,
        Text = u414,
        Dim = UDim2.fromScale(1, 1),
        X = Enum.TextXAlignment.Center,
        Color = u2,
        Parent = u417
    });

    local function fit(p419) -- Line: 1150
        -- upvalues: u417 (copy), u416 (copy), u415 (ref)
        local v420 = math.ceil(p419) + 26;
        u417.Size = UDim2.fromOffset(v420, 34);
        u416.Size = UDim2.fromOffset(v420 + 24, 78);
        u416.Position = UDim2.new(1, -(6 + v420 / 2), 0, u415);
    end;

    function u418.Foot() -- Line: 1156
        -- upvalues: u414 (ref), u415 (ref)
        return math.ceil(u415 + 1.06 * (16.873284577902474 + (#u414 * 19 * 0.62 + 26) / 2 * 0.12186934340514748 + 2.5));
    end;

    fit(#u414 * 19 * 0.62);
    task.spawn(function() -- Line: 1161
        -- upvalues: Kit (ref), u414 (ref), u416 (copy), fit (copy)
        local v421 = Kit.measure(u414, "Display", 19);

        if u416.Parent and v421 then
            fit(v421.X + 2);
        end;
    end);
    u418.Frame = u416;
    u416.Destroying:Connect(function() -- Line: 1168
        -- upvalues: u418 (copy)
        u418.Set(false);
    end);

    return u418;
end;

function u1.limitedSticker(p422, p423, p424) -- Line: 1177
    -- upvalues: new (copy), stickerBody (copy), seq (copy), Color3_fromRGB (copy), Kit (copy)
    local u425 = p424 or {};
    local u426 = u425.Size or 16;
    local u427 = new("CanvasGroup", {
        Name = "LimitedSticker",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        ZIndex = p423,
        Parent = p422
    });
    local u428 = new("Frame", {
        Name = "Tag",
        BackgroundTransparency = 1,
        ZIndex = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Rotation = u425.Left and -7 or 7,
        Parent = u427
    });
    local u429 = stickerBody(u428, {
        Drop = 5,
        Edge = 2,
        Radius = 8,
        Pulse = 1.05,
        Color = seq(Color3_fromRGB(226, 52, 60), Color3_fromRGB(176, 24, 40), Color3_fromRGB(126, 14, 30)),
        Shade = Color3_fromRGB(36, 4, 8)
    });
    local u430 = Kit.text({
        Name = "Word",
        Text = "LIMITED TIME!",
        Font = "Display",
        Z = 4,
        Wrap = false,
        Size = u426,
        Dim = UDim2.fromScale(1, 1),
        X = Enum.TextXAlignment.Center,
        Color = Color3_fromRGB(255, 244, 214),
        Parent = u428
    });
    local u431 = u425.Drop or 6;

    local function boxOf(p432, p433) -- Line: 1185
        -- upvalues: u426 (copy)
        local v434 = math.ceil(p432) + (u426 < p433 and 6 or 11) * 2;
        local math_floor_ret = math.floor(u426 * 1.8);

        return v434, math.max(math_floor_ret, p433 + 6);
    end;

    local function u438(p435) -- Line: 1188
        -- upvalues: u430 (copy), u426 (copy), u428 (copy), u427 (copy), u425 (ref), u431 (copy), u429 (copy)
        local TextSize = u430.TextSize;
        local v436 = math.ceil(p435) + (u426 < TextSize and 6 or 11) * 2;
        local math_floor_ret = math.floor(u426 * 1.8);
        local math_max_ret = math.max(math_floor_ret, TextSize + 6);
        u428.Size = UDim2.fromOffset(v436, math_max_ret);
        u427.Size = UDim2.fromOffset(v436 + 24, math_max_ret + 44);
        local v437;

        if u425.Left then
            v437 = UDim2.new(0, 6 + v436 / 2, 0, u431);
        else
            v437 = UDim2.new(1, -(6 + v436 / 2), 0, u431);
        end;

        u427.Position = v437;
        u429.Width = v436;
    end;

    function u429.Foot() -- Line: 1198
        -- upvalues: u426 (copy), Kit (ref), u431 (copy)
        local math_max_ret = math.max(u426, Kit.MinText);
        local v439 = math.ceil(math_max_ret * 13 * 0.6) + (u426 < math_max_ret and 6 or 11) * 2;
        local math_floor_ret = math.floor(u426 * 1.8);
        local math_max_ret2 = math.max(math_floor_ret, math_max_ret + 6);

        return math.ceil(u431 + 1.05 * (math_max_ret2 / 2 * 0.992546151641322 + v439 / 2 * 0.12186934340514748 + 2));
    end;

    local function measure() -- Line: 1206
        -- upvalues: u430 (copy), u438 (copy), Kit (ref), u427 (copy)
        local TextSize = u430.TextSize;
        u438(13 * TextSize * 0.6);
        task.spawn(function() -- Line: 1209
            -- upvalues: Kit (ref), TextSize (copy), u427 (ref), u430 (ref), u438 (ref)
            local v440 = Kit.measure("LIMITED TIME!", "Display", TextSize);

            if u427.Parent and (v440 and u430.TextSize == TextSize) then
                u438(v440.X + 2);
            end;
        end);
    end;

    local TextSize = u430.TextSize;
    u438(13 * TextSize * 0.6);
    task.spawn(function() -- Line: 1209
        -- upvalues: Kit (ref), TextSize (copy), u427 (copy), u430 (copy), u438 (copy)
        local v441 = Kit.measure("LIMITED TIME!", "Display", TextSize);

        if u427.Parent and (v441 and u430.TextSize == TextSize) then
            u438(v441.X + 2);
        end;
    end);
    u430:GetPropertyChangedSignal("TextSize"):Connect(measure);
    u429.Frame = u427;
    u427.Destroying:Connect(function() -- Line: 1219
        -- upvalues: u429 (copy)
        u429.Set(false);
    end);

    return u429;
end;

u1.LimitedWidth = 124;
local u442 = {};

local function wordsWidth(u443) -- Line: 1243
    -- upvalues: u442 (copy)
    local v444 = u442[u443];

    if v444 == nil then
        local v445;
        v445, v444 = pcall(function() -- Line: 1247
            -- upvalues: u443 (copy)
            return game:GetService("TextService"):GetTextSize("LIMITED TIME", u443, Enum.Font.BuilderSansBold, Vector2.new(100000, 100000)).X;
        end);

        if not (v445 and (type(v444) == "number" and v444 > 0)) then
            v444 = 12 * u443 * 0.62;
        end;

        u442[u443] = v444;
    end;

    return v444;
end;

function u1.limitedTag(p446, p447) -- Line: 1255
    -- upvalues: new (copy), stickerBody (copy), seq (copy), Color3_fromRGB (copy), Kit (copy), Color3_new_ret (copy), wordsWidth (copy)
    local u448 = new("Frame", {
        Name = "LimitedTime",
        BackgroundTransparency = 1,
        Visible = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromOffset(124, 44),
        ZIndex = p447,
        Parent = p446
    });
    local u449 = stickerBody(u448, {
        Drop = 3,
        Edge = 2,
        Radius = 8,
        Pulse = 1.04,
        Color = seq(Color3_fromRGB(240, 112, 30), Color3_fromRGB(228, 58, 36), Color3_fromRGB(186, 20, 52)),
        Shade = Color3_fromRGB(64, 6, 16)
    });
    local u450 = Kit.text({
        Name = "Words",
        Text = "LIMITED TIME",
        Font = "BodyBold",
        Size = 13,
        Z = 4,
        Wrap = false,
        Dim = UDim2.new(1, -10, 0, 16),
        Pos = UDim2.fromOffset(5, 4),
        X = Enum.TextXAlignment.Center,
        Color = Color3_fromRGB(255, 244, 214),
        Parent = u448
    });
    local u451 = Kit.text({
        Name = "Clock",
        Text = "0d 00h 00m",
        Font = "MonoBold",
        Size = 17,
        Z = 4,
        Wrap = false,
        Dim = UDim2.new(1, -10, 0, 20),
        Pos = UDim2.fromOffset(5, 20),
        X = Enum.TextXAlignment.Center,
        Color = Color3_new_ret,
        Parent = u448
    });

    for _, v in { u450, u451 } do
        v.TextStrokeColor3 = Color3_fromRGB(70, 0, 12);
        v.TextStrokeTransparency = 0.55;
    end;

    u450:SetAttribute("OverlapOK", true);
    u451:SetAttribute("OverlapOK", true);
    u449.Frame = u448;
    u449.Clock = u451;

    function u449.Fit(p452, p453) -- Line: 1269
        -- upvalues: Kit (ref), wordsWidth (ref), u450 (copy), u451 (copy), u448 (copy)
        local math_max_ret = math.max(13, Kit.MinText);
        local math_min_ret = math.min(100, math_max_ret);
        local v454 = wordsWidth(math_min_ret) * 1.06 + 2;
        local math_ceil_ret = math.ceil(v454);
        local v455 = math_min_ret + 3;
        Kit.minText(u450, 13);
        u450.TextWrapped = false;

        if p453 then
            local math_max_ret2 = math.max(15, Kit.MinText);
            local math_min_ret2 = math.min(100, math_max_ret2);
            local v456 = math.ceil(math_min_ret2 * 0.6 * 10) + 2;
            local math_max_ret3 = math.max(v455, math_min_ret2 + 3);
            local math_max_ret4 = math.max(p452, 40);
            local math_min_ret3 = math.min(math_max_ret4, math_ceil_ret + 8 + v456 + 10);
            Kit.minText(u451, math_min_ret2);
            local Right = Enum.TextXAlignment.Right;
            u450.TextXAlignment = Enum.TextXAlignment.Left;
            u451.TextXAlignment = Right;
            local UDim2_fromOffset_ret = UDim2.fromOffset(5, 4);
            local UDim2_fromOffset_ret2 = UDim2.fromOffset(math_ceil_ret, math_max_ret3);
            u450.Position = UDim2_fromOffset_ret;
            u450.Size = UDim2_fromOffset_ret2;
            local UDim2_new_ret = UDim2.new(1, -(5 + v456), 0, 4);
            local UDim2_fromOffset_ret3 = UDim2.fromOffset(v456, math_max_ret3);
            u451.Position = UDim2_new_ret;
            u451.Size = UDim2_fromOffset_ret3;
            local v457 = math_max_ret3 + 4 + 4;
            u448.Size = UDim2.fromOffset(math_min_ret3, v457);

            return v457, math_min_ret3;
        end;

        local math_clamp_ret = math.clamp(p452, 40, 124);
        local math_floor_ret = math.floor(math_clamp_ret);
        local v458 = math_floor_ret - 10;
        local v459 = math_ceil_ret <= v458 and 1 or 2;
        local math_floor_ret2 = math.floor(v458 / 6.1);
        local math_max_ret2 = math.max(12, Kit.MinText);
        local math_min_ret2 = math.min(100, math_max_ret2);
        local math_clamp_ret2 = math.clamp(math_floor_ret2, math_min_ret2, 17);
        u450.TextWrapped = v459 > 1;
        local Center = Enum.TextXAlignment.Center;
        u450.TextXAlignment = Enum.TextXAlignment.Center;
        u451.TextXAlignment = Center;
        local UDim2_fromOffset_ret = UDim2.fromOffset(5, 4);
        local UDim2_new_ret = UDim2.new(1, -10, 0, v459 * v455);
        u450.Position = UDim2_fromOffset_ret;
        u450.Size = UDim2_new_ret;
        Kit.minText(u451, math_clamp_ret2);
        local UDim2_fromOffset_ret2 = UDim2.fromOffset(5, v459 * v455 + 4);
        local UDim2_new_ret2 = UDim2.new(1, -10, 0, math_clamp_ret2 + 3);
        u451.Position = UDim2_fromOffset_ret2;
        u451.Size = UDim2_new_ret2;
        local v460 = v459 * v455 + 4 + math_clamp_ret2 + 3 + 4;
        u448.Size = UDim2.fromOffset(math_floor_ret, v460);

        return v460, math_floor_ret;
    end;

    u449.Fit(124);
    u448.Destroying:Connect(function() -- Line: 1305
        -- upvalues: u449 (copy)
        u449.Set(false);
    end);

    return u449;
end;

function u1.record(p461, p462) -- Line: 1313
    -- upvalues: u1 (copy), glow (copy), new (copy), seq (copy), Color3_fromRGB (copy), box (copy), Color3_new_ret2 (copy), Color3_new_ret (copy), u9 (copy), glyph (copy), u2 (copy), Kit (copy), Theme (copy)
    local Covers = require(script.Parent.Covers);
    local v463, v464 = u1.group(p461, "Requests", p462);
    v463.Name = "Record";
    u1.rays(v463, 0.5, 0.55, 9, v464.Ray, 0.78);
    glow(v463, 0.5, 0.5, 1.4, v464.Ray, 0.94);
    local v465 = new("Frame", {
        Name = "Pic",
        BackgroundTransparency = 1,
        ZIndex = 3,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.84, 0.84),
        Parent = v463
    }, { new("UIAspectRatioConstraint", {
            AspectRatio = 1
        }) });
    local u466 = new("Frame", {
        Name = "Vinyl",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.82, 0.5),
        Size = UDim2.fromScale(0.94, 0.94),
        Parent = v465
    });
    local v467 = seq(Color3_fromRGB(46, 46, 52), Color3_fromRGB(10, 10, 12), Color3_fromRGB(40, 40, 46));
    local v468 = {
        Turn = 40
    } or {};
    v468.Round = true;
    box(u466, 0.5, 0.5, 1, 1, v467, v468);

    for _, v in { 0.88, 0.74, 0.6 } do
        local v469 = {
            T = 1,
            Edge = { Color3_fromRGB(90, 90, 98), 1, 0.45 }
        } or {};
        v469.Round = true;
        box(u466, 0.5, 0.5, v, v, Color3_new_ret2, v469);
    end;

    box(u466, 0.5, 0.5, 0.06, 0.96, Color3_new_ret, {
        Rot = 30,
        T = 0.88,
        Round = true
    });
    box(u466, 0.5, 0.5, 0.06, 0.96, Color3_new_ret, {
        Rot = 120,
        T = 0.93,
        Round = true
    });
    local v470 = {
        Turn = 45
    } or {};
    v470.Round = true;
    local u471 = box(u466, 0.5, 0.5, 0.4, 0.4, u9, v470);
    local u472 = glyph(u466, "♪", 0.5, 0.42, 0.2, 0.16, u2);
    local v473 = nil or {};
    v473.Round = true;
    box(u466, 0.5, 0.5, 0.06, 0.06, Color3_new_ret2, v473);
    local u474 = new("CanvasGroup", {
        Name = "Sleeve",
        BorderSizePixel = 0,
        ZIndex = 2,
        BackgroundColor3 = Color3_fromRGB(60, 24, 40),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.3, 0.5),
        Size = UDim2.fromScale(0.96, 0.96),
        Parent = v465
    }, { Kit.corner(UDim.new(0, 6)) });
    local v475 = {
        Frame = v463
    };
    local u476 = false;

    function v475.Set(p477) -- Line: 1338
        -- upvalues: u476 (ref), u474 (copy), Covers (copy), u471 (copy), box (ref), seq (ref), Color3_fromRGB (ref), glyph (ref), u9 (ref), u472 (copy), u2 (ref), u466 (copy), Kit (ref), Theme (ref)
        local v478;

        if p477 then
            v478 = p477.Id or nil;
        else
            v478 = nil;
        end;

        if u476 == v478 then
            return;
        end;

        local v479 = u476 == false;
        u476 = v478;

        for _, child in u474:GetChildren() do
            if child:IsA("GuiObject") then
                child:Destroy();
            end;
        end;

        if p477 then
            Covers.Draw(u474, p477, {
                Z = 1,
                Monogram = true,
                Radius = UDim.new(0, 6)
            });
            u471.UIGradient.Color = ColorSequence.new(p477.Art[2] or p477.Art[1], p477.Art[1]);
        else
            box(u474, 0.5, 0.5, 1, 1, seq(Color3_fromRGB(124, 36, 60), Color3_fromRGB(48, 14, 26)));
            glyph(u474, "♪", 0.5, 0.5, 0.5, 0.5, u9);
            u471.UIGradient.Color = u9;
        end;

        u472.TextColor3 = u2;

        if not v479 then
            u466.Rotation = 0;
            Kit.tween(u466, 1.4, {
                Rotation = 360
            }, Theme.Motion.EaseOut);
        end;
    end;

    v475.Set(nil);

    return v475;
end;

return u1;