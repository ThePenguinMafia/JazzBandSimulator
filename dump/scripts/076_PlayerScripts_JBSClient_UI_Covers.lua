-- Decompiled with Potassium's decompiler.

local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Songs = require(Shared.Songs);
local Kit = require(script.Parent.Kit);
local new = Kit.new;
local v1 = {};
local u2 = {
    MidnightOnFifth = { "Skyline", 1 },
    BrassAfterDark = { "Fan", 1 },
    BlueStreetShuffle = { "Steps", 1 },
    BrooklynBounce = { "Stripes", 1 },
    VelvetRain = { "Rain", 1 },
    BourbonStreetStomp = { "Keys", 1 },
    GoldenHourGroove = { "Sunset", 1 },
    SaxInTheCity = { "Skyline", 2 },
    HavanaMoonlight = { "Moon", 1 },
    OneMoreChorus = { "Spotlights", 1 },
    ThreeInTheMorning = { "Rings", 1 },
    TheWalkingCat = { "Diamonds", 1 },
    PocketChange = { "Chevrons", 1 },
    DowntownHeat = { "Burst", 1 },
    LastCallBlues = { "Steps", 2 },
    TheBrassDistrict = { "Arches", 1 },
    HarlemAfterHours = { "Skyline", 3 },
    FourBarsOfTrouble = { "Stripes", 2 },
    SeventhStreetSerenade = { "Moon", 2 },
    TheFinalDownbeat = { "Target", 1 },
    InTheMood = { "Spotlights", 1 },
    FlyMeToTheMoon = { "Moon", 2 },
    LullabyOfBirdland = { "Skyline", 3 },
    BeyondTheSea = { "Sunset", 1 },
    FavoriteThings = { "Rings", 1 },
    Caravan = { "Chevrons", 1 },
    SunnySide = { "Street", 1 },
    JumpUpSuperStar = { "Leap", 1 },
    Rush = { "Rush", 1 },
    SaudadeVemCorrendo = { "Bay", 1 },
    Misty = { "Mist", 1 },
    NightInTunisia = { "Medina", 1 },
    NewYorkNewYork = { "Towers", 1 },
    NicasDream = { "Dream", 1 },
    ImStillStanding = { "Standing", 1 },
    IsntSheLovely = { "Cradle", 1 },
    DontGetAroundMuchAnymore = { "Armchair", 1 },
    FromTheStart = { "Hearts", 1 },
    CoconutMall = { "Palms", 1 },
    MoonlightSerenade = { "Serenade", 1 },
    Malaguena = { "Guitar", 1 },
    HitTheRoadJack = { "Road", 1 },
    TakeFive = { "Five", 1 },
    PinkPanther = { "Prowl", 1 },
    WorkSong = { "Spike", 1 },
    RhapsodyInBlue = { "Gliss", 1 },
    StLouisBlues = { "Riverboat", 1 },
    FiveNights = { "Keys", 1 }
};
v1.Motif = u2;
local u3 = { { "Keys", 1 }, { "Chevrons", 1 }, { "Stripes", 1 }, { "Steps", 1 }, { "Rain", 1 }, { "Spotlights", 1 }, { "Skyline", 2 }, { "Stripes", 2 }, { "Moon", 1 } };

local function motifOf(p4) -- Line: 79
    -- upvalues: u2 (copy), u3 (copy)
    return u2[p4.Id] or u3[(math.floor(p4.Seed or 0) + #p4.Title) % #u3 + 1];
end;

local u5 = {
    TakeFive = {
        "Take Five",
        1959,
        Color3.fromRGB(24, 34, 64),
        Color3.fromRGB(242, 182, 109)
    },
    PinkPanther = {
        "The Pink Panther",
        1963,
        Color3.fromRGB(24, 34, 64),
        Color3.fromRGB(176, 84, 96)
    },
    WorkSong = {
        "Work Song",
        1960,
        Color3.fromRGB(242, 182, 109),
        Color3.fromRGB(88, 28, 43)
    },
    RhapsodyInBlue = {
        "Rhapsody in Blue",
        1924,
        Color3.fromRGB(24, 34, 64),
        Color3.fromRGB(30, 92, 100)
    },
    StLouisBlues = {
        "St. Louis Blues",
        1914,
        Color3.fromRGB(30, 92, 100),
        Color3.fromRGB(201, 164, 92)
    }
};
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_new_ret2 = Color3.new(0, 0, 0);

local function block(p6, p7, p8, p9, p10, p11) -- Line: 95
    -- upvalues: new (copy)
    local v12 = p11 or {};
    local v13 = new("Frame", {
        BorderSizePixel = 0,
        BackgroundColor3 = p8,
        BackgroundTransparency = v12.T or 0,
        AnchorPoint = v12.Anchor or Vector2.zero,
        Position = p9,
        Size = p10,
        Rotation = v12.Rot or 0,
        ZIndex = p7,
        Parent = p6
    });

    if v12.Round then
        new("UICorner", {
            CornerRadius = UDim.new(1, 0),
            Parent = v13
        });
    end;

    if v12.Fade then
        new("UIGradient", {
            Rotation = v12.Fade,
            Transparency = NumberSequence.new(v12.T or 0, 1),
            Parent = v13
        });
        v13.BackgroundTransparency = 0;
    end;

    return v13;
end;

local function disc(p14, p15, p16, p17, p18, p19, p20) -- Line: 114
    -- upvalues: new (copy)
    local v21 = p20 or {};
    local v22 = new("Frame", {
        BorderSizePixel = 0,
        BackgroundColor3 = p16,
        BackgroundTransparency = v21.Ring and 1 or (v21.T or 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(p17, p18),
        Size = UDim2.fromScale(p19, p19),
        ZIndex = p15,
        Parent = p14
    }, { new("UIAspectRatioConstraint", {
            AspectRatio = 1,
            DominantAxis = Enum.DominantAxis.Height
        }), new("UICorner", {
            CornerRadius = UDim.new(1, 0)
        }) });

    if v21.Ring then
        new("UIStroke", {
            Color = p16,
            Thickness = v21.Ring,
            Transparency = v21.T or 0,
            Parent = v22
        });
    end;

    return v22;
end;

local u156 = {
    Skyline = function(p23, p24, p25, p26, p27, p28) -- Line: 134, Name: Skyline
        -- upvalues: disc (copy), Color3_new_ret (copy), block (copy), Color3_new_ret2 (copy)
        if p27 == 1 then
            disc(p23, p24, p26:Lerp(Color3_new_ret, 0.35), 0.82, 0.3, 0.34);
        elseif p27 == 2 then
            block(p23, p24, p26, UDim2.fromScale(0, 0.35), UDim2.fromScale(1, 0.65), {
                Fade = -90,
                T = 0.25
            });
        else
            for i = 1, 7 do
                block(p23, p24, p26:Lerp(Color3_new_ret, 0.5), UDim2.fromScale(p28:NextNumber(0.05, 0.95), p28:NextNumber(0.08, 0.45)), UDim2.fromOffset(3, 3), {
                    Rot = 45
                });
                local _ = i;
            end;
        end;

        local v29 = p25:Lerp(Color3_new_ret2, 0.55);
        local v30 = 0;
        local v31 = 0;

        while v30 < 1 do
            local v32 = p28:NextNumber(0.07, 0.13);
            local v33 = p28:NextNumber(0.35, 0.85);
            block(p23, p24 + 1, v29, UDim2.fromScale(v30, 1 - v33), UDim2.fromScale(v32 + 0.004, v33));

            if v31 < 8 and p28:NextNumber() < 0.6 then
                v31 = v31 + 1;
                block(p23, p24 + 2, p26:Lerp(Color3_new_ret, 0.3), UDim2.fromScale(v30 + v32 * 0.3, 1 - v33 + v33 * p28:NextNumber(0.15, 0.6)), UDim2.fromOffset(3, 4), {
                    T = 0.1
                });
            end;

            v30 = v30 + v32;
        end;
    end,

    Fan = function(p34, p35, p36, p37) -- Line: 161, Name: Fan
        -- upvalues: block (copy), disc (copy), Color3_new_ret (copy)
        for i = 1, 13 do
            block(p34, p35, p37, UDim2.fromScale(0.5, 1), UDim2.new(0, 3, 1.15, 0), {
                T = 0.55,
                Anchor = Vector2.new(0.5, 1),
                Rot = (i - 1) * 13 + -78
            });
            local _ = i;
        end;

        disc(p34, p35 + 1, p37, 0.5, 1, 0.62);
        disc(p34, p35 + 2, p37:Lerp(Color3_new_ret, 0.3), 0.5, 1, 0.84, {
            Ring = 2,
            T = 0.3
        });
    end,

    Steps = function(p38, p39, p40, p41, p42) -- Line: 171, Name: Steps
        -- upvalues: block (copy), Color3_new_ret (copy)
        for i = 1, 5 do
            local v43 = 0.9 - (i - 1) * 0.17;
            block(p38, p39 + i, p41:Lerp(p40, (i - 1) * 0.12), UDim2.fromScale(p42 ~= 1 and 0 or (1 - v43) / 2, 1 - i * 0.16), UDim2.fromScale(v43, 0.16), {
                T = i * 0.06 + 0.05
            });
            local _ = i;
        end;

        block(p38, p39 + 6, p41:Lerp(Color3_new_ret, 0.4), UDim2.fromScale(0, 0.9), UDim2.new(1, 0, 0, 2), {
            T = 0.3
        });
    end,

    Stripes = function(p44, p45, p46, p47, p48) -- Line: 181, Name: Stripes
        -- upvalues: block (copy), Color3_new_ret (copy)
        local v49 = p48 == 1 and 28 or -28;

        for i = 0, 9 do
            local v50;

            if i == 4 then
                v50 = p47:Lerp(Color3_new_ret, 0.25);
            else
                v50 = p47;
            end;

            block(p44, p45, v50, UDim2.fromScale(i * 0.13 + -0.1, 0.5), UDim2.new(0.045, 0, 2.2, 0), {
                Anchor = Vector2.new(0.5, 0.5),
                Rot = v49,
                T = i == 4 and 0.1 or 0.55
            });
            local _ = i;
        end;
    end,

    Rain = function(p51, p52, p53, p54, p55, p56) -- Line: 190, Name: Rain
        -- upvalues: disc (copy), block (copy), Color3_new_ret (copy)
        disc(p51, p52, p54, 0.3, 0.75, 1.1, {
            T = 0.75
        });

        for i = 1, 18 do
            local v57 = p56:NextNumber(0.18, 0.45);
            block(p51, p52 + 1, p54:Lerp(Color3_new_ret, 0.4), UDim2.fromScale(p56:NextNumber(0.02, 0.98), p56:NextNumber(-0.1, 1 - v57)), UDim2.new(0, 1, v57, 0), {
                Rot = 8,
                T = 0.35
            });
            local _ = i;
        end;
    end,

    Keys = function(p58, p59, p60, p61) -- Line: 199, Name: Keys
        -- upvalues: Color3_new_ret (copy), block (copy), Color3_new_ret2 (copy)
        local v62 = p61:Lerp(Color3_new_ret, 0.55);

        for i = 0, 13 do
            block(p58, p59, v62, UDim2.fromScale(i / 14 + 0.003, 0.42), UDim2.fromScale(0.06542857142857142, 0.58));
            local _ = i;
        end;

        local v63 = { 1, 1, 0, 1, 1, 1, 0 };

        for i = 0, 12 do
            local v64;

            if v63[i % 7 + 1] == 1 then
                block(p58, p59 + 1, p60:Lerp(Color3_new_ret2, 0.6), UDim2.fromScale((i + 1) / 14, 0.42), UDim2.fromScale(0.04285714285714286, 0.34), {
                    Anchor = Vector2.new(0.5, 0)
                });
                v64 = i;
            else
                v64 = i;
            end;
        end;

        block(p58, p59 + 2, p61, UDim2.fromScale(0, 0.38), UDim2.new(1, 0, 0, 3));
    end,

    Sunset = function(p65, p66, p67, p68) -- Line: 215, Name: Sunset
        -- upvalues: disc (copy), Color3_new_ret (copy), block (copy)
        disc(p65, p66, p68:Lerp(Color3_new_ret, 0.15), 0.5, 0.86, 1.15);

        for i = 1, 4 do
            block(p65, p66 + 1, p67, UDim2.fromScale(0, i * 0.09 + 0.58), UDim2.new(1, 0, i * 0.012 + 0.02, 0));
            local _ = i;
        end;
    end,

    Moon = function(p69, p70, p71, p72, p73, p74) -- Line: 223, Name: Moon
        -- upvalues: disc (copy), Color3_new_ret (copy), block (copy)
        local v75 = p71:Lerp(p72, 0.12);
        disc(p69, p70 + 1, p72:Lerp(Color3_new_ret, 0.4), 0.74, 0.4, 0.62);
        disc(p69, p70 + 2, v75, 0.8, 0.32, 0.56);

        if p73 == 1 then
            for i = 1, 4 do
                block(p69, p70 + 1, p72:Lerp(Color3_new_ret, 0.3), UDim2.fromScale(i * 0.03 + 0.5, i * 0.08 + 0.62), UDim2.new(0.5 - i * 0.07, 0, 0, 2), {
                    T = i * 0.12 + 0.2
                });
                local _ = i;
            end;

            return;
        end;

        for i = 1, 6 do
            block(p69, p70 + 1, p72:Lerp(Color3_new_ret, 0.5), UDim2.fromScale(p74:NextNumber(0.04, 0.55), p74:NextNumber(0.1, 0.85)), UDim2.fromOffset(4, 4), {
                Rot = 45
            });
            local _ = i;
        end;
    end,

    Spotlights = function(p76, p77, p78, p79) -- Line: 240, Name: Spotlights
        -- upvalues: block (copy), Color3_new_ret (copy), Color3_new_ret2 (copy), disc (copy)
        block(p76, p77, p79:Lerp(Color3_new_ret, 0.4), UDim2.fromScale(0.1, 0), UDim2.new(0.16, 0, 1.4, 0), {
            Rot = -24,
            Fade = 90,
            T = 0.35,
            Anchor = Vector2.new(0.5, 0)
        });
        block(p76, p77, p79:Lerp(Color3_new_ret, 0.4), UDim2.fromScale(0.9, 0), UDim2.new(0.16, 0, 1.4, 0), {
            Rot = 24,
            Fade = 90,
            T = 0.35,
            Anchor = Vector2.new(0.5, 0)
        });
        block(p76, p77 + 1, p78:Lerp(Color3_new_ret2, 0.5), UDim2.fromScale(0, 0.84), UDim2.fromScale(1, 0.16));
        block(p76, p77 + 2, p79, UDim2.fromScale(0, 0.84), UDim2.new(1, 0, 0, 2));
        disc(p76, p77 + 2, p79:Lerp(Color3_new_ret, 0.3), 0.5, 0.84, 0.16);
    end,

    Rings = function(p80, p81, p82, p83) -- Line: 249, Name: Rings
        -- upvalues: disc (copy), Color3_new_ret (copy)
        for i = 1, 3 do
            local v84;

            if i == 2 then
                v84 = p83:Lerp(Color3_new_ret, 0.3);
            else
                v84 = p83;
            end;

            disc(p80, p81 + i, v84, (i - 2) * 0.16 + 0.5, 0.52, 0.62, {
                Ring = 3,
                T = i == 2 and 0 or 0.25
            });
            local _ = i;
        end;
    end,

    Diamonds = function(p85, p86, p87, p88) -- Line: 256, Name: Diamonds
        -- upvalues: new (copy)
        for i = 0, 2 do
            local v89 = i;

            for i2 = 0, 8 do
                local v90;

                if v89 == 1 then
                    v90 = i2 == 5;
                else
                    v90 = false;
                end;

                local v91 = new("Frame", {
                    BorderSizePixel = 0,
                    Rotation = 45,
                    BackgroundColor3 = p88,
                    BackgroundTransparency = v90 and 0 or 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale((i2 + v89 % 2 * 0.5) / 8, v89 * 0.32 + 0.18),
                    Size = UDim2.fromScale(0.26, 0.26),
                    ZIndex = p86,
                    Parent = p85
                }, { new("UIAspectRatioConstraint", {
                        AspectRatio = 1,
                        DominantAxis = Enum.DominantAxis.Height
                    }) });
                local v92;

                if v90 then
                    v92 = i2;
                else
                    new("UIStroke", {
                        Thickness = 1.5,
                        Transparency = 0.35,
                        Color = p88,
                        Parent = v91
                    });
                    v92 = i2;
                end;
            end;
        end;
    end,

    Chevrons = function(p93, p94, p95, p96) -- Line: 276, Name: Chevrons
        -- upvalues: Color3_new_ret (copy), block (copy), new (copy), disc (copy)
        for i = 0, 1 do
            local v97 = i * 0.3 + 0.62;
            local v98;

            if i == 0 then
                v98 = p96;
            else
                v98 = p96:Lerp(Color3_new_ret, 0.35);
            end;

            block(p93, p94 + i * 2 + 1, v98, UDim2.fromScale(0, v97), UDim2.fromScale(1, 1 - v97 + 0.02), {
                T = 0.1
            });
            local v99 = i;

            for i2 = 0, 10 do
                new("Frame", {
                    BorderSizePixel = 0,
                    BackgroundTransparency = 0.1,
                    Rotation = 45,
                    BackgroundColor3 = v98,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(i2 / 10, v97),
                    Size = UDim2.fromScale(0.24, 0.24),
                    ZIndex = p94 + v99 * 2,
                    Parent = p93
                }, { new("UIAspectRatioConstraint", {
                        AspectRatio = 1,
                        DominantAxis = Enum.DominantAxis.Height
                    }) }).Name = "Tooth";
                local _ = i2;
            end;
        end;

        disc(p93, p94 + 4, p96:Lerp(Color3_new_ret, 0.4), 0.7, 0.28, 0.2);
    end,

    Street = function(p100, p101, p102, p103) -- Line: 295, Name: Street
        -- upvalues: block (copy), Color3_new_ret (copy), disc (copy), Color3_new_ret2 (copy)
        for i = 0, 3 do
            block(p100, p101, p103:Lerp(Color3_new_ret, 0.2), UDim2.fromScale(0.76, 0.24), UDim2.new(0, 3, 0.4, 0), {
                T = 0.35,
                Anchor = Vector2.new(0.5, 0.5),
                Rot = i * 45 + 22.5
            });
            local _ = i;
        end;

        disc(p100, p101 + 1, p103:Lerp(Color3_new_ret, 0.35), 0.76, 0.24, 0.24);
        local v104 = p102:Lerp(Color3_new_ret2, 0.5);
        local v105 = p103:Lerp(p102, 0.2);

        for i, v in { { 0, 0.17, 0.5 }, { 0.17, 0.16, 0.44 }, { 0.33, 0.17, 0.54 }, { 0.5, 0.16, 0.5 }, { 0.66, 0.18, 0.57 }, { 0.84, 0.16, 0.48 } } do
            local v106 = i > 3;
            local v107;

            if v106 then
                v107 = v105;
            else
                v107 = v104;
            end;

            local v108;

            if v106 then
                v108 = Color3_new_ret;
            else
                v108 = p102;
            end;

            local v109 = v107:Lerp(v108, i % 2 == 0 and 0.22 or 0);
            block(p100, p101 + 1, v109, UDim2.fromScale(v[1], v[3]), UDim2.fromScale(v[2] + 0.004, 0.88 - v[3]));
            local v110 = p102:Lerp(Color3_new_ret2, 0.55);
            local v111;

            if v106 then
                v111 = v110;
            else
                v111 = p103:Lerp(Color3_new_ret, 0.25);
            end;

            block(p100, p101 + 2, v111, UDim2.fromScale(v[1] + v[2] * 0.22, v[3] + 0.06), UDim2.fromScale(v[2] * 0.22, 0.08), {
                T = 0.15
            });

            if not v106 then
                v110 = p102:Lerp(p103, 0.25);
            end;

            block(p100, p101 + 2, v110, UDim2.fromScale(v[1] + v[2] * 0.56, 0.72), UDim2.fromScale(v[2] * 0.26, 0.16), {
                T = 0.1
            });
        end;

        block(p100, p101 + 3, v104:Lerp(p102, 0.5), UDim2.fromScale(0, 0.88), UDim2.fromScale(0.5, 0.06));
        block(p100, p101 + 3, p103:Lerp(Color3_new_ret, 0.55), UDim2.fromScale(0.5, 0.88), UDim2.fromScale(0.5, 0.06));
        block(p100, p101 + 3, p102:Lerp(Color3_new_ret2, 0.65), UDim2.fromScale(0, 0.94), UDim2.fromScale(1, 0.06));
    end,

    Leap = function(p112, p113, p114, p115) -- Line: 320, Name: Leap
        -- upvalues: block (copy), Color3_new_ret (copy), disc (copy), new (copy)
        for i = 0, 4 do
            block(p112, p113, p115, UDim2.fromScale(0, i * 0.09 + 0.54), UDim2.new(1, 0, 0, 2), {
                T = 0.55
            });
            local _ = i;
        end;

        local v116 = p115:Lerp(Color3_new_ret, 0.2);

        for i, v in { { 0.07, 0.9, 0.33, 0.81, 0.2, 4 }, { 0.33, 0.81, 0.61, 0.72, 0.28, 4 }, { 0.61, 0.72, 0.72, 0.42, 0.06, 2 } } do
            disc(p112, p113 + 2, v116, v[1], v[2], 0.11 + i * 0.01);
            local v117 = i;
            local v118 = v;

            for i2 = 1, v[6] do
                local v119 = i2 / (v118[6] + 1);
                disc(p112, p113 + 1, v116, v118[1] + (v118[3] - v118[1]) * v119, v118[2] + (v118[4] - v118[2]) * v119 - 4 * v118[5] * v119 * (1 - v119), 0.035 + v117 * 0.006, {
                    T = 0.55 - v117 * 0.12
                });
                local _ = i2;
            end;
        end;

        disc(p112, p113 + 1, p115, 0.79, 0.26, 0.5, {
            T = 0.82
        });
        local v120 = new("Frame", {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.79, 0.26),
            Size = UDim2.fromScale(0.36, 0.36),
            ZIndex = p113 + 2,
            Parent = p112
        }, { new("UIAspectRatioConstraint", {
                AspectRatio = 1,
                DominantAxis = Enum.DominantAxis.Height
            }) });
        local v121 = p115:Lerp(Color3_new_ret, 0.6);
        disc(v120, p113 + 3, v121, 0.36, 0.78, 0.4);
        block(v120, p113 + 3, v121, UDim2.fromScale(0.47, 0.06), UDim2.fromScale(0.09, 0.74));
        block(v120, p113 + 3, v121, UDim2.fromScale(0.64, 0.2), UDim2.fromScale(0.36, 0.11), {
            Rot = 38,
            Anchor = Vector2.new(0.5, 0.5)
        });
    end,

    Rush = function(p122, p123, p124, p125) -- Line: 350, Name: Rush
        -- upvalues: Color3_new_ret (copy), block (copy), Color3_new_ret2 (copy), new (copy), disc (copy)
        local v126 = p125:Lerp(Color3_new_ret, 0.25);

        for _, v in { { 0.47, 0.16, 0.6, 0.018 }, { 0.56, 0.02, 0.64, 0.03 }, { 0.66, 0.24, 0.62, 0.018 }, { 0.75, 0, 0.58, 0.036 }, { 0.86, 0.3, 0.66, 0.02 }, { 0.14, 0.58, 0.9, 0.018 }, { 0.25, 0.66, 1, 0.026 } } do
            block(p122, p123, v126, UDim2.fromScale(v[2], v[1]), UDim2.fromScale(v[3] - v[2], v[4]), {
                Fade = 180,
                T = 0.15
            });
        end;

        block(p122, p123, p124:Lerp(Color3_new_ret2, 0.5), UDim2.fromScale(0, 0.93), UDim2.fromScale(1, 0.07));
        block(p122, p123 + 1, p125, UDim2.fromScale(0, 0.93), UDim2.new(1, 0, 0, 2));
        local v127 = new("Frame", {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.73, 0.64),
            Size = UDim2.fromScale(0.5, 0.48),
            ZIndex = p123 + 2,
            Parent = p122
        }, { new("UIAspectRatioConstraint", {
                AspectRatio = 1.15,
                DominantAxis = Enum.DominantAxis.Height
            }) });
        local v128 = p125:Lerp(Color3_new_ret, 0.6);

        for i = 0, 3 do
            local v129 = i * 0.24 + 0.1;
            disc(v127, p123 + 3, v128, v129, 0.84, 0.24);
            block(v127, p123 + 3, v128, UDim2.fromScale(v129 + 0.07, 0.08), UDim2.fromScale(0.035, 0.76));
            local _ = i;
        end;

        for i = 0, 1 do
            block(v127, p123 + 3, v128, UDim2.fromScale(0.17, i * 0.17 + 0.08), UDim2.fromScale(0.755, 0.1));
            local _ = i;
        end;
    end,

    Bay = function(p130, p131, p132, p133) -- Line: 380, Name: Bay
        -- upvalues: Color3_new_ret2 (copy), Color3_new_ret (copy), disc (copy), block (copy)
        local v134 = p132:Lerp(Color3_new_ret2, 0.65);
        local v135 = p133:Lerp(Color3_new_ret, 0.65);
        disc(p130, p131, p133:Lerp(Color3_new_ret, 0.35), 0.68, 0.32, 0.32);
        block(p130, p131 + 1, p132:Lerp(Color3_new_ret2, 0.2), UDim2.fromScale(0.3, 0.5), UDim2.fromScale(0.56, 0.5), {
            Round = true
        });
        block(p130, p131 + 2, p132:Lerp(Color3_new_ret2, 0.42), UDim2.fromScale(0.76, 0.28), UDim2.fromScale(0.2, 0.72), {
            Round = true
        });
        block(p130, p131 + 2, p132:Lerp(Color3_new_ret2, 0.35), UDim2.fromScale(-0.14, 0.5), UDim2.fromScale(0.56, 0.5), {
            Round = true
        });
        block(p130, p131 + 3, p132:Lerp(p133, 0.34), UDim2.fromScale(0, 0.68), UDim2.fromScale(1, 0.15));

        for i, v in { 0.34, 0.24, 0.15 } do
            block(p130, p131 + 4, p133:Lerp(Color3_new_ret, 0.4), UDim2.fromScale(0.6 - v / 2, 0.685 + i * 0.034), UDim2.new(v, 0, 0, 2), {
                T = 0.1 + i * 0.12
            });
        end;

        block(p130, p131 + 4, v135, UDim2.fromScale(0, 0.83), UDim2.fromScale(1, 0.17));

        for i = 0, 8 do
            local v136 = i % 2 == 0;
            local v137;

            if v136 then
                v137 = v134;
            else
                v137 = p132:Lerp(Color3_new_ret2, 0.3);
            end;

            disc(p130, p131 + (v136 and 6 or 5), v137, i / 8, 1, 0.21);
            disc(p130, p131 + 6, v135, i / 8, 1, 0.1);
            local _ = i;
        end;
    end,

    Mist = function(p138, p139, p140, p141) -- Line: 400, Name: Mist
        -- upvalues: Color3_new_ret (copy), disc (copy), Color3_new_ret2 (copy), block (copy)
        local v142 = p141:Lerp(Color3_new_ret, 0.55);
        local v143 = p141:Lerp(Color3_new_ret, 0.7);
        disc(p138, p139, v142, 0.76, 0.3, 0.5, {
            T = 0.86
        });
        disc(p138, p139, v142, 0.76, 0.3, 0.38, {
            T = 0.76
        });
        disc(p138, p139 + 1, p141:Lerp(Color3_new_ret, 0.82), 0.76, 0.3, 0.25, {
            T = 0.05
        });

        for i, v in {
            {
                -0.2,
                0.5,
                0.78,
                p140:Lerp(p141, 0.5)
            },
            {
                0.44,
                0.46,
                0.84,
                p140:Lerp(p141, 0.62)
            },
            {
                0.14,
                0.6,
                0.66,
                p140:Lerp(Color3_new_ret2, 0.12)
            },
            {
                -0.3,
                0.72,
                0.8,
                p140:Lerp(Color3_new_ret2, 0.4)
            },
            {
                0.5,
                0.74,
                0.9,
                p140:Lerp(Color3_new_ret2, 0.5)
            }
        } do
            block(p138, p139 + 1 + (i > 2 and 1 or 0), v[4], UDim2.fromScale(v[1], v[2]), UDim2.fromScale(v[3], 0.9), {
                Round = true
            });
        end;

        for i, v in { { -0.12, 0.48, 0.66, 0.07, 0.55 }, { 0.46, 0.56, 0.7, 0.08, 0.5 }, { -0.2, 0.64, 0.9, 0.08, 0.45 }, { 0.3, 0.74, 0.9, 0.09, 0.4 }, { -0.15, 0.84, 0.8, 0.09, 0.35 }, { 0.1, 0.92, 1, 0.12, 0.3 } } do
            block(p138, p139 + 3, v143, UDim2.fromScale(v[1], v[2]), UDim2.fromScale(v[3], v[4]), {
                Round = true,
                Fade = i % 2 == 1 and 0 or 180,
                T = v[5]
            });
        end;
    end,

    Burst = function(p144, p145, p146, p147) -- Line: 419, Name: Burst
        -- upvalues: block (copy), disc (copy), Color3_new_ret (copy)
        for i = 0, 11 do
            block(p144, p145, p147, UDim2.fromScale(0.5, 0.5), UDim2.new(0, 3, 2.4, 0), {
                T = 0.5,
                Anchor = Vector2.new(0.5, 0.5),
                Rot = i * 15
            });
            local _ = i;
        end;

        disc(p144, p145 + 1, p147:Lerp(Color3_new_ret, 0.2), 0.5, 0.5, 0.42);
        disc(p144, p145 + 2, p147:Lerp(Color3_new_ret, 0.5), 0.5, 0.5, 0.66, {
            Ring = 2,
            T = 0.2
        });
    end,

    Arches = function(p148, p149, p150, p151) -- Line: 428, Name: Arches
        -- upvalues: disc (copy), Color3_new_ret (copy), block (copy)
        for i = 1, 4 do
            disc(p148, p149 + i, p151:Lerp(Color3_new_ret, (i - 1) * 0.12), 0.5, 1, i * 0.35 + 0.5, {
                Ring = 3,
                T = i * 0.12 + 0.1
            });
            local _ = i;
        end;

        block(p148, p149 + 5, p151, UDim2.fromScale(0, 0.96), UDim2.fromScale(1, 0.04));
    end,

    Target = function(p152, p153, p154, p155) -- Line: 436, Name: Target
        -- upvalues: disc (copy), block (copy), Color3_new_ret (copy)
        for i = 1, 3 do
            disc(p152, p153 + i, p155, 0.5, 0.5, i * 0.3, {
                Ring = 2,
                T = (i - 1) * 0.25
            });
            local _ = i;
        end;

        disc(p152, p153, p155, 0.5, 0.5, 0.18, {
            T = 0.1
        });
        block(p152, p153 + 4, p155:Lerp(Color3_new_ret, 0.45), UDim2.fromScale(0.5, 0.5), UDim2.new(0, 3, 1.2, 0), {
            Rot = 35,
            Anchor = Vector2.new(0.5, 0.5)
        });
        block(p152, p153 + 4, p155:Lerp(Color3_new_ret, 0.45), UDim2.fromScale(0.5, 0.5), UDim2.new(0, 3, 1.2, 0), {
            Rot = -35,
            Anchor = Vector2.new(0.5, 0.5)
        });
    end
};

local function soft(p157, p158) -- Line: 448
    -- upvalues: new (copy)
    new("UICorner", {
        CornerRadius = UDim.new(p158, 0),
        Parent = p157
    });

    return p157;
end;

local function pane(p159, p160, p161, p162, p163, p164) -- Line: 454
    -- upvalues: new (copy)
    return new("Frame", {
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Position = UDim2.fromScale(p161, p162),
        Size = UDim2.fromScale(p163, p164),
        ZIndex = p160,
        Parent = p159
    });
end;

local function skyAt(p165, p166, p167) -- Line: 459
    -- upvalues: Color3_new_ret2 (copy)
    return p165:Lerp(Color3_new_ret2, 0.15):Lerp(p165:Lerp(p166, 0.28), (math.clamp(p167, 0, 1)));
end;

local function bite(p168, p169, p170, p171, p172, p173, p174) -- Line: 462
    -- upvalues: disc (copy), Color3_new_ret (copy), new (copy), Color3_new_ret2 (copy), skyAt (copy)
    local v175 = disc(p168, p169, Color3_new_ret, p172, p173, p174);
    local v176 = {
        Rotation = 90
    };
    v176.Color = ColorSequence.new(p170:Lerp(Color3_new_ret2, 0.15):Lerp(p170:Lerp(p171, 0.28), (math.clamp(p173 - p174 / 2, 0, 1))), skyAt(p170, p171, p173 + p174 / 2));
    v176.Parent = v175;
    new("UIGradient", v176);
end;

local function square(p177, p178, p179, p180, p181) -- Line: 468
    -- upvalues: new (copy)
    return new("Frame", {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(p179, p180),
        Size = UDim2.fromScale(p181, p181),
        ZIndex = p178,
        Parent = p177
    }, { new("UIAspectRatioConstraint", {
            AspectRatio = 1,
            DominantAxis = Enum.DominantAxis.Height
        }) });
end;

local function heart(p182, p183, p184, p185, p186, p187) -- Line: 477
    -- upvalues: square (copy), block (copy), disc (copy)
    local v188 = square(p182, p183, p185, p186, p187);
    block(v188, p183, p184, UDim2.fromScale(0.5, 0.54), UDim2.fromScale(0.5, 0.5), {
        Rot = 45,
        Anchor = Vector2.new(0.5, 0.5)
    });
    disc(v188, p183, p184, 0.323, 0.363, 0.5);
    disc(v188, p183, p184, 0.677, 0.363, 0.5);
end;

function u156.Medina(p189, p190, p191, p192) -- Line: 484
    -- upvalues: disc (copy), Color3_new_ret (copy), bite (copy), Color3_new_ret2 (copy), block (copy)
    disc(p189, p190, p192:Lerp(Color3_new_ret, 0.45), 0.82, 0.2, 0.27);
    bite(p189, p190 + 1, p191, p192, 0.875, 0.165, 0.23);

    for _, v in { { 0.54, 0.1 }, { 0.66, 0.2 }, { 0.72, 0.5 }, { 0.93, 0.44 }, { 0.75, 0.41 }, { 0.08, 0.46 }, { 0.49, 0.5 } } do
        disc(p189, p190, p192:Lerp(Color3_new_ret, 0.6), v[1], v[2], 0.016);
    end;

    local v193 = p191:Lerp(Color3_new_ret2, 0.55);

    for _, v in { { 0.575, 0.46, 0.07, 0.4 }, { 0.56, 0.45, 0.1, 0.025 }, { 0.588, 0.34, 0.044, 0.12 }, { 0.578, 0.335, 0.064, 0.016 }, { 0.605, 0.22, 0.01, 0.09 } } do
        block(p189, p190 + 1, v193, UDim2.fromScale(v[1], v[2]), UDim2.fromScale(v[3], v[4]));
    end;

    disc(p189, p190 + 1, v193, 0.61, 0.315, 0.066);
    disc(p189, p190 + 1, v193, 0.34, 0.62, 0.26);
    block(p189, p190 + 1, v193, UDim2.fromScale(0.335, 0.45), UDim2.fromScale(0.01, 0.06));
    disc(p189, p190 + 1, v193, 0.84, 0.66, 0.16);
    disc(p189, p190 + 1, v193, 0.14, 0.56, 0.06);
    block(p189, p190 + 1, v193, UDim2.fromScale(0.115, 0.56), UDim2.fromScale(0.05, 0.2));

    for _, v in { { 0, 0.71, 0.3 }, { 0.2, 0.63, 0.28 }, { 0.46, 0.69, 0.28 }, { 0.72, 0.665, 0.24 }, { 0.92, 0.73, 0.1 } } do
        block(p189, p190 + 1, v193, UDim2.fromScale(v[1], v[2]), UDim2.fromScale(v[3], 0.9 - v[2]));
    end;

    for _, v in { { 0.31, 0.665, 0.06, 0.12 }, { 0.235, 0.7, 0.03, 0.07 }, { 0.415, 0.7, 0.03, 0.07 }, { 0.6, 0.51, 0.02, 0.05 }, { 0.82, 0.7, 0.04, 0.08 }, { 0.12, 0.745, 0.03, 0.06 } } do
        block(p189, p190 + 2, p192:Lerp(Color3_new_ret, 0.2), UDim2.fromScale(v[1], v[2]), UDim2.fromScale(v[3], v[4]), {
            Round = true
        });
    end;

    disc(p189, p190 + 3, p192:Lerp(p191, 0.55), 0.8, 1.42, 1.3);
    disc(p189, p190 + 4, p192:Lerp(p191, 0.3), 0.12, 1.4, 1.14);
    disc(p189, p190 + 5, p192:Lerp(p191, 0.1), 0.98, 1.42, 1.1);
end;

function u156.Towers(p194, p195, p196, p197) -- Line: 518
    -- upvalues: disc (copy), Color3_new_ret2 (copy), Color3_new_ret (copy), block (copy)
    disc(p194, p195, p197, 0.71, 0.42, 1, {
        T = 0.86
    });
    disc(p194, p195, p197, 0.71, 0.42, 0.66, {
        T = 0.82
    });
    local v198 = p196:Lerp(p197, 0.3);
    local v199 = p196:Lerp(Color3_new_ret2, 0.55);
    local v200 = p197:Lerp(Color3_new_ret, 0.35);

    for _, v in { { 0.05, 0.6, 0.1 }, { 0.3, 0.5, 0.12 }, { 0.47, 0.44, 0.09 }, { 0.88, 0.4, 0.1 } } do
        block(p194, p195 + 1, v198, UDim2.fromScale(v[1], v[2]), UDim2.fromScale(v[3], 1 - v[2]));
    end;

    for i, v in { { 0.36, 0.64 }, { 0.28, 0.44 }, { 0.2, 0.27 }, { 0.12, 0.19 }, { 0.06, 0.14 } } do
        block(p194, p195 + 2, p197:Lerp(Color3_new_ret, 0.06 * i), UDim2.fromScale(0.71 - v[1] / 2, v[2]), UDim2.fromScale(v[1], 1 - v[2]));
    end;

    block(p194, p195 + 2, v200, UDim2.fromScale(0.704, 0.03), UDim2.fromScale(0.012, 0.12));

    for i, v in { 0.633, 0.672, 0.71, 0.748, 0.787 } do
        local v201 = (i == 1 or i == 5) and 0.31 or 0.23;
        block(p194, p195 + 3, p196:Lerp(p197, 0.12), UDim2.fromScale(v - 0.007, v201), UDim2.fromScale(0.014, 1 - v201));
    end;

    for i, v in { { -0.01, 0.72, 0.15, 2, 3 }, { 0.14, 0.52, 0.17, 3, 5 }, { 0.33, 0.66, 0.14, 2, 4 }, { 0.46, 0.8, 0.2, 3, 2 }, { 0.84, 0.58, 0.17, 3, 5 } } do
        block(p194, p195 + 4, v199, UDim2.fromScale(v[1], v[2]), UDim2.fromScale(v[3], 1 - v[2]));
        local v202 = v[3] / (v[4] + 0.4);
        local v203 = (1 - v[2]) / (v[5] + 0.6);
        local v204 = v;
        local v205 = i;

        for i2 = 0, v[4] * v[5] - 1 do
            local v206;

            if (i2 * 7 + v205 * 3) % 5 < 3 then
                block(p194, p195 + 5, v200, UDim2.fromScale(v204[1] + v202 * (i2 % v204[4] + 0.4), v204[2] + v203 * (math.floor(i2 / v204[4]) + 0.4)), UDim2.fromScale(v202 * 0.6, v203 * 0.45), {
                    T = 0.1
                });
                v206 = i2;
            else
                v206 = i2;
            end;
        end;
    end;

    block(p194, p195 + 4, v199, UDim2.fromScale(0.215, 0.44), UDim2.fromScale(0.02, 0.08));
end;

function u156.Dream(p207, p208, p209, p210) -- Line: 549
    -- upvalues: Color3_new_ret (copy), disc (copy), block (copy), Color3_new_ret2 (copy)
    local v211 = p210:Lerp(Color3_new_ret, 0.7);
    disc(p207, p208, v211, 0.72, 0.32, 0.62, {
        T = 0.86
    });
    disc(p207, p208 + 1, v211, 0.72, 0.32, 0.46);

    for _, v in { { 0.64, 0.24, 0.09 }, { 0.8, 0.3, 0.06 }, { 0.72, 0.17, 0.05 } } do
        disc(p207, p208 + 2, p210:Lerp(Color3_new_ret, 0.45), v[1], v[2], v[3], {
            T = 0.3
        });
    end;

    for _, v in { { 0.6, 0.39, 0.5, 0.06, 0.1 }, { 0.5, 0.44, 0.36, 0.055, 0.2 }, { 0.84, 0.2, 0.3, 0.045, 0.25 }, { -0.1, 0.5, 0.42, 0.05, 0.45 }, { 0.14, 0.54, 0.4, 0.045, 0.55 } } do
        block(p207, p208 + 3, p209:Lerp(p210, 0.75):Lerp(Color3_new_ret, 0.25), UDim2.fromScale(v[1], v[2]), UDim2.fromScale(v[3], v[4]), {
            Round = true,
            T = v[5]
        });
    end;

    for _, v in { { 0.53, 0.1 }, { 0.95, 0.08 }, { 0.52, 0.26 }, { 0.44, 0.47 }, { 0.06, 0.45 } } do
        disc(p207, p208, Color3_new_ret, v[1], v[2], 0.018, {
            T = 0.1
        });
    end;

    local function top(p212) -- Line: 567
        return math.sin(p212 / 14 * 3.141592653589793 * 2 + 0.5) * 0.085 + 0.71;
    end;

    local v213 = { 1, 1, 0, 1, 1, 1, 0 };

    for i = 0, 13 do
        block(p207, p208 + 4, p210:Lerp(Color3_new_ret, 0.78), UDim2.fromScale(i / 14 + 0.004, math.sin((i + 0.5) / 14 * 3.141592653589793 * 2 + 0.5) * 0.085 + 0.71), UDim2.fromScale(0.06342857142857142, 0.5));
        block(p207, p208 + 5, p210, UDim2.fromScale(i / 14, math.sin((i + 0.5) / 14 * 3.141592653589793 * 2 + 0.5) * 0.085 + 0.71), UDim2.new(0.07142857142857142, 0, 0.018, 0));
        local v214;

        if v213[i % 7 + 1] == 1 and i < 13 then
            block(p207, p208 + 6, p209:Lerp(Color3_new_ret2, 0.6), UDim2.fromScale((i + 1) / 14, math.sin((i + 1) / 14 * 3.141592653589793 * 2 + 0.5) * 0.085 + 0.71), UDim2.fromScale(0.04428571428571428, 0.16), {
                Anchor = Vector2.new(0.5, 0)
            });
            v214 = i;
        else
            v214 = i;
        end;
    end;
end;

function u156.Standing(p215, p216, p217, p218) -- Line: 579
    -- upvalues: disc (copy), Color3_new_ret (copy), Color3_new_ret2 (copy), block (copy)
    for i = 3, 1, -1 do
        disc(p215, p216, p218, 0.7, 0.46, i * 0.16 + 0.5, {
            T = 0.9 - (3 - i) * 0.04
        });
        local _ = i;
    end;

    disc(p215, p216 + 1, p218:Lerp(Color3_new_ret, 0.25), 0.7, 0.46, 0.54);
    local v219 = p217:Lerp(p218, 0.45);
    local v220 = p217:Lerp(Color3_new_ret2, 0.6);

    for _, v in { { 0.06, 0.57, 0.14 }, { 0.28, 0.71, 0.14 }, { 0.91, 0.62, 0.14 } } do
        block(p215, p216 + 2, v219, UDim2.fromScale(v[1], v[2] + 0.03), UDim2.fromScale(v[3], 0.36));
        block(p215, p216 + 2, v219, UDim2.fromScale(v[1], v[2]), UDim2.fromScale(v[3] * 0.4, 0.04));
        block(p215, p216 + 2, v219, UDim2.fromScale(v[1] + v[3] * 0.4, v[2] + 0.018), UDim2.fromScale(v[3] * 0.28, 0.03));
        local v221 = v;

        for i = 1, 3 do
            block(p215, p216 + 3, v219:Lerp(Color3_new_ret2, 0.3), UDim2.fromScale(v221[1] + v221[3] * (i * 0.25 - 0.03), v221[2] + 0.05), UDim2.fromScale(v221[3] * 0.07, 0.3));
            local _ = i;
        end;

        block(p215, p216 + 3, v219:Lerp(Color3_new_ret, 0.12), UDim2.fromScale(v221[1] - 0.02, 0.87), UDim2.fromScale(v221[3] + 0.04, 0.04));
    end;

    block(p215, p216 + 3, v220, UDim2.fromScale(0, 0.91), UDim2.fromScale(1, 0.09));
    disc(p215, p216 + 4, v219, 0.48, 0.87, 0.08);
    disc(p215, p216 + 4, v219:Lerp(Color3_new_ret2, 0.3), 0.48, 0.87, 0.04);

    for i, v in { 0.18, 0.26, 0.34 } do
        block(p215, p216 + 4, p218:Lerp(p217, 0.12 + i * 0.12), UDim2.fromScale(0.7 - v / 2, 0.7 + i * 0.06), UDim2.fromScale(v, 0.062));
    end;

    disc(p215, p216 + 5, v220, 0.7, 0.345, 0.085);

    for _, v in { { 0.648, 0.4, 0.104, 0.2 }, { 0.65, 0.5, 0.044, 0.265 }, { 0.706, 0.5, 0.044, 0.265 } } do
        block(p215, p216 + 5, v220, UDim2.fromScale(v[1], v[2]), UDim2.fromScale(v[3], v[4]), {
            Round = true
        });
    end;

    for _, v in { -1, 1 } do
        block(p215, p216 + 5, v220, UDim2.fromScale(0.7 + v * 0.092, 0.34), UDim2.fromScale(0.036, 0.23), {
            Round = true,
            Anchor = Vector2.new(0.5, 0.5),
            Rot = v * 32
        });
    end;
end;

function u156.Cradle(p222, p223, p224, p225) -- Line: 613
    -- upvalues: Color3_new_ret (copy), disc (copy), bite (copy), block (copy), Color3_new_ret2 (copy)
    local v226 = p225:Lerp(Color3_new_ret, 0.6);
    disc(p222, p223 + 1, v226, 0.67, 0.6, 0.6);
    bite(p222, p223 + 2, p224, p225, 0.67, 0.47, 0.54);
    block(p222, p223 + 3, p225:Lerp(p224, 0.3), UDim2.fromScale(0.55, 0.61), UDim2.fromScale(0.3, 0.13), {
        Round = true
    });
    block(p222, p223 + 3, p225:Lerp(p224, 0.55), UDim2.fromScale(0.62, 0.61), UDim2.fromScale(0.05, 0.13), {
        Round = true
    });
    disc(p222, p223 + 4, p225:Lerp(Color3_new_ret, 0.88), 0.57, 0.635, 0.16);

    for _, v in { 0.545, 0.592 } do
        block(p222, p223 + 5, p224:Lerp(Color3_new_ret2, 0.45), UDim2.fromScale(v - 0.014, 0.64), UDim2.fromScale(0.028, 0.012), {
            Round = true
        });
    end;

    block(p222, p223 + 1, v226, UDim2.fromScale(0.5, 0.1), UDim2.fromScale(0.42, 0.02), {
        Round = true
    });

    for _, v in { { 0.71, 0, 0.1 }, { 0.53, 0.1, 0.14 }, { 0.71, 0.1, 0.1 }, { 0.89, 0.1, 0.18 } } do
        block(p222, p223 + 1, v226, UDim2.fromScale(v[1], v[2]), UDim2.new(0, 2, v[3], 0), {
            T = 0.25
        });
    end;

    disc(p222, p223 + 3, v226, 0.713, 0.22, 0.07);

    for _, v in { { 0.533, 0.27 }, { 0.893, 0.31 } } do
        local v227 = v;

        for i = 0, 1 do
            block(p222, p223 + 3, v226, UDim2.fromScale(v227[1], v227[2]), UDim2.fromScale(0.062, 0.062), {
                Anchor = Vector2.new(0.5, 0.5),
                Rot = i * 45
            });
            local _ = i;
        end;
    end;

    for _, v in { { 0.15, 0.6, 1 }, { 0.22, 0.84, 1.35 } } do
        local v228 = v;

        for i = 0, 4 do
            local math_rad_ret = math.rad(i * 72 - 90);
            disc(p222, p223 + 1, p225:Lerp(Color3_new_ret, 0.35), v228[1] + math.cos(math_rad_ret) * 0.05 * v228[3], v228[2] + math.sin(math_rad_ret) * 0.05 * v228[3], 0.07 * v228[3]);
            local _ = i;
        end;

        disc(p222, p223 + 2, p224:Lerp(p225, 0.25), v228[1], v228[2], 0.045 * v228[3]);
    end;

    for _, v in { { 0.3, 0.52, 0.05 }, { 0.07, 0.74, 0.04 }, { 0.3, 0.68, 0.03 }, { 0.94, 0.52, 0.035 }, { 0.93, 0.88, 0.06 }, { 0.42, 0.94, 0.04 }, { 0.06, 0.5, 0.025 } } do
        disc(p222, p223 + 1, v226, v[1], v[2], v[3], {
            T = 0.45
        });
    end;
end;

function u156.Armchair(p229, p230, p231, p232) -- Line: 649
    -- upvalues: Color3_new_ret2 (copy), Color3_new_ret (copy), block (copy), pane (copy), disc (copy), new (copy)
    local v233 = p232:Lerp(p231, 0.3);
    local v234 = p231:Lerp(Color3_new_ret2, 0.65);
    local v235 = p232:Lerp(Color3_new_ret, 0.45);
    block(p229, p230, v233, UDim2.fromScale(0.56, 0.07), UDim2.fromScale(0.36, 0.4));
    local v236 = pane(p229, p230 + 1, 0.58, 0.09, 0.32, 0.36);
    block(v236, p230 + 1, v234, UDim2.fromScale(0, 0), UDim2.fromScale(1, 1));
    disc(v236, p230 + 2, v235:Lerp(Color3_new_ret, 0.4), 0.74, 0.3, 0.3);

    for i, v in { 0.22, 0.4, 0.28, 0.46, 0.24 } do
        block(v236, p230 + 2, p231:Lerp(Color3_new_ret2, 0.2), UDim2.fromScale((i - 1) * 0.2, 1 - v), UDim2.fromScale(0.17, v));
    end;

    block(p229, p230 + 2, v233, UDim2.fromScale(0.733, 0.08), UDim2.fromScale(0.014, 0.38));
    block(p229, p230 + 2, v233, UDim2.fromScale(0.57, 0.255), UDim2.fromScale(0.34, 0.014));
    block(p229, p230 + 2, p232:Lerp(Color3_new_ret, 0.15), UDim2.fromScale(0.53, 0.465), UDim2.fromScale(0.42, 0.025));
    block(p229, p230, p231:Lerp(Color3_new_ret2, 0.5), UDim2.fromScale(0, 0.86), UDim2.fromScale(1, 0.14));
    block(p229, p230 + 1, p232:Lerp(p231, 0.55), UDim2.fromScale(0.3, 0.9), UDim2.fromScale(0.64, 0.07), {
        Round = true
    });
    disc(p229, p230, v235, 0.21, 0.56, 0.62, {
        T = 0.85
    });
    disc(p229, p230, v235, 0.21, 0.56, 0.4, {
        T = 0.78
    });

    for i = 0, 3 do
        local v237 = i * 0.035 + 0.13;
        block(p229, p230 + 2, v235, UDim2.fromScale(0.21 - v237 / 2, i * 0.033 + 0.45), UDim2.fromScale(v237, 0.034));
        local _ = i;
    end;

    block(p229, p230 + 1, v233, UDim2.fromScale(0.202, 0.58), UDim2.fromScale(0.016, 0.32));
    block(p229, p230 + 1, v233, UDim2.fromScale(0.13, 0.89), UDim2.fromScale(0.16, 0.03), {
        Round = true
    });
    local v238 = p231:Lerp(p232, 0.6);
    local v239 = block(p229, p230 + 3, v238:Lerp(Color3_new_ret2, 0.16), UDim2.fromScale(0.45, 0.5), UDim2.fromScale(0.38, 0.4));
    new("UICorner", {
        CornerRadius = UDim.new(0.28, 0),
        Parent = v239
    });
    local v240 = block(p229, p230 + 4, v238:Lerp(Color3_new_ret2, 0.06), UDim2.fromScale(0.5, 0.54), UDim2.fromScale(0.28, 0.24));
    new("UICorner", {
        CornerRadius = UDim.new(0.28, 0),
        Parent = v240
    });
    block(p229, p230 + 4, v238:Lerp(Color3_new_ret2, 0.3), UDim2.fromScale(0.46, 0.77), UDim2.fromScale(0.36, 0.13));
    local v241 = block(p229, p230 + 5, v238:Lerp(Color3_new_ret, 0.25), UDim2.fromScale(0.5, 0.7), UDim2.fromScale(0.28, 0.09));
    new("UICorner", {
        CornerRadius = UDim.new(0.35, 0),
        Parent = v241
    });

    for _, v in { 0.41, 0.77 } do
        block(p229, p230 + 5, v238, UDim2.fromScale(v, 0.65), UDim2.fromScale(0.1, 0.14), {
            Round = true
        });
        block(p229, p230 + 5, v238, UDim2.fromScale(v + 0.005, 0.7), UDim2.fromScale(0.09, 0.2));
        block(p229, p230 + 3, v234, UDim2.fromScale(v + 0.03, 0.89), UDim2.fromScale(0.03, 0.045));
    end;
end;

function u156.Hearts(p242, p243, p244, p245) -- Line: 688
    -- upvalues: Color3_new_ret (copy), disc (copy), heart (copy)
    local v246 = p245:Lerp(Color3_new_ret, 0.3);
    disc(p242, p243, p245, 0.7, 0.3, 0.8, {
        T = 0.88
    });
    disc(p242, p243 + 2, p245:Lerp(Color3_new_ret, 0.65), 0.15, 0.82, 0.1);
    disc(p242, p243 + 2, v246, 0.15, 0.82, 0.17, {
        Ring = 2,
        T = 0.1
    });
    disc(p242, p243 + 2, v246, 0.15, 0.82, 0.25, {
        Ring = 2,
        T = 0.55
    });

    for i = 0, 35 do
        local v247 = i / 35;
        disc(p242, p243 + 1, p245:Lerp(Color3_new_ret, v247 * 0.35 + 0.1), v247 * 0.42 + 0.26 + math.sin(v247 * 3.141592653589793 * 2) * 0.05, 0.82 - v247 * 0.4 * v247 * (3 - v247 * 2), v247 * 0.03 + 0.024);
        local _ = i;
    end;

    heart(p242, p243 + 2, p245:Lerp(p244, 0.25), 0.86, 0.22, 0.26);
    heart(p242, p243 + 3, p245:Lerp(Color3_new_ret, 0.55), 0.69, 0.3, 0.38);
    disc(p242, p243 + 4, Color3_new_ret, 0.63, 0.255, 0.05, {
        T = 0.35
    });

    for _, v in { { 0.08, 0.5, 0.03 }, { 0.2, 0.58, 0.02 }, { 0.36, 0.48, 0.03 }, { 0.55, 0.92, 0.03 }, { 0.72, 0.86, 0.045 }, { 0.9, 0.76, 0.03 }, { 0.92, 0.5, 0.04 }, { 0.54, 0.1, 0.025 } } do
        disc(p242, p243, v246, v[1], v[2], v[3], {
            T = 0.5
        });
    end;
end;

function u156.Palms(p248, p249, p250, p251) -- Line: 712
    -- upvalues: disc (copy), Color3_new_ret (copy), square (copy), Color3_new_ret2 (copy), block (copy)
    disc(p248, p249, p251:Lerp(Color3_new_ret, 0.3), 0.72, 0.36, 0.56, {
        T = 0.35
    });
    local v252 = square(p248, p249 + 1, 0.5, 0.5, 1);
    local v253 = p250:Lerp(Color3_new_ret2, 0.35);
    local v254 = p251:Lerp(p250, 0.45);
    local v255 = p250:Lerp(Color3_new_ret2, 0.62);

    for i, v in { { 0.73, 0.3, 1, 0.05 }, { 0.17, 0.61, 0.58, -0.03 } } do
        local v256 = v[1];
        local v257 = v[2];
        local v258 = v[3];
        local v259 = (0.96 - v257) / 8;
        local v260 = i;
        local v261 = v;

        for i2 = 0, 7 do
            local v262 = (i2 * 0.003 + 0.046) * v258;
            block(v252, p249 + 1, v254:Lerp(Color3_new_ret2, i2 % 2 * 0.1), UDim2.fromScale(v256 + v261[4] * (i2 / 7) ^ 2 - v262 / 2, v257 + i2 * v259), UDim2.fromScale(v262, v259 + 0.002));
            local _ = i2;
        end;

        for _, v2 in { { -62, 0.1 }, { -118, 0.1 }, { -26, 0.14 }, { -154, 0.14 }, { 12, 0.13 }, { 168, 0.13 }, { 52, 0.1 }, { 128, 0.1 } } do
            local math_rad_ret = math.rad(v2[1]);
            local v263 = v2[2] * v258;
            local v264 = v256 + math.cos(math_rad_ret) * v263;
            local v265 = v257 + math.sin(math_rad_ret) * v263;
            block(v252, p249 + 2, v253, UDim2.fromScale((v256 + v264) / 2, (v257 + v265) / 2), UDim2.fromScale(v263 * 1.2, 0.05 * v258), {
                Round = true,
                Anchor = Vector2.new(0.5, 0.5),
                Rot = v2[1]
            });
            local v266 = v2[1] + (math.cos(math_rad_ret) > 0 and 34 or -34);
            local math_rad_ret2 = math.rad(v266);
            block(v252, p249 + 2, v253, UDim2.fromScale(v264 + math.cos(math_rad_ret2) * 0.045 * v258, v265 + math.sin(math_rad_ret2) * 0.045 * v258), UDim2.fromScale(0.13 * v258, 0.034 * v258), {
                Round = true,
                Anchor = Vector2.new(0.5, 0.5),
                Rot = v266
            });
        end;

        for _, v2 in { { -0.04, 0.04 }, { 0.04, 0.045 }, { 0, 0.075 } } do
            local v267;

            if v260 == 1 then
                v267 = p251:Lerp(p250, 0.22);
            else
                v267 = v255;
            end;

            disc(v252, p249 + 3, v267, v256 + v2[1] * v258, v257 + v2[2] * v258, 0.075 * v258);
        end;
    end;

    for i = 0, 6 do
        block(v252, p249 + 4, p250:Lerp(Color3_new_ret2, 0.15), UDim2.fromScale(i * 0.065 + 0.25, 0.9 - i * 0.055), UDim2.fromScale(0.067, i * 0.055 + 0.1));
        block(v252, p249 + 5, p251:Lerp(Color3_new_ret, 0.4), UDim2.fromScale(i * 0.065 + 0.25, 0.9 - i * 0.055), UDim2.fromScale(0.067, 0.02));
        block(v252, p249 + 5, p251, UDim2.fromScale(i * 0.065 + 0.25, 0.9 - i * 0.055), UDim2.fromScale(0.008, 0.057), {
            T = 0.35
        });
        local _ = i;
    end;

    block(v252, p249 + 5, v255, UDim2.fromScale(0.475, 0.645), UDim2.fromScale(0.56, 0.034), {
        Rot = -40.2,
        Round = true,
        Anchor = Vector2.new(0.5, 0.5)
    });
    block(p248, p249 + 6, p251:Lerp(Color3_new_ret, 0.2), UDim2.fromScale(0, 0.96), UDim2.fromScale(1, 0.04));
end;

function u156.Serenade(p268, p269, p270, p271) -- Line: 748
    -- upvalues: Color3_new_ret (copy), Color3_new_ret2 (copy), disc (copy), block (copy), pane (copy)
    local v272 = p271:Lerp(Color3_new_ret, 0.75);
    local v273 = p270:Lerp(Color3_new_ret2, 0.6);
    disc(p268, p269, v272, 0.7, 0.28, 0.66, {
        T = 0.92
    });
    disc(p268, p269, v272, 0.7, 0.28, 0.5, {
        T = 0.88
    });
    disc(p268, p269 + 1, v272, 0.7, 0.28, 0.34);
    disc(p268, p269 + 2, p271:Lerp(Color3_new_ret, 0.5), 0.65, 0.24, 0.07, {
        T = 0.45
    });
    disc(p268, p269 + 2, p271:Lerp(Color3_new_ret, 0.5), 0.75, 0.32, 0.05, {
        T = 0.45
    });
    block(p268, p269 + 1, p270:Lerp(Color3_new_ret2, 0.35), UDim2.fromScale(-0.2, 0.5), UDim2.fromScale(0.62, 0.2), {
        Round = true
    });
    block(p268, p269 + 1, p270:Lerp(Color3_new_ret2, 0.35), UDim2.fromScale(0.82, 0.48), UDim2.fromScale(0.5, 0.2), {
        Round = true
    });
    block(p268, p269 + 2, p270:Lerp(Color3_new_ret2, 0.3):Lerp(p271, 0.12), UDim2.fromScale(0, 0.565), UDim2.fromScale(1, 0.44));
    block(p268, p269 + 3, v272, UDim2.fromScale(0, 0.565), UDim2.new(1, 0, 0, 1), {
        T = 0.5
    });

    for i, v in { { 0.7, 0.585, 0.26 }, { 0.71, 0.62, 0.36 }, { 0.68, 0.655, 0.3 }, { 0.71, 0.69, 0.46 }, { 0.69, 0.725, 0.38 }, { 0.71, 0.76, 0.54 }, { 0.5, 0.925, 0.12 }, { 0.75, 0.925, 0.3 }, { 0.69, 0.96, 0.38 } } do
        block(p268, p269 + 3, v272, UDim2.fromScale(v[1] - v[3] / 2, v[2]), UDim2.fromScale(v[3], 0.018), {
            Round = true,
            T = 0.03 + i * 0.04
        });
    end;

    for _, v in { { 0.06, 0.64, 0.12 }, { 0.3, 0.7, 0.1 }, { 0.04, 0.93, 0.2 }, { 0.14, 0.82, 0.14 } } do
        block(p268, p269 + 3, v272, UDim2.fromScale(v[1], v[2]), UDim2.fromScale(v[3], 0.01), {
            T = 0.75
        });
    end;

    for _, v in { { 0.6, 0.685 }, { 0.695, 0.695 } } do
        disc(p268, p269 + 4, v273, v[1], v[2], 0.066);
        block(p268, p269 + 4, v273, UDim2.fromScale(v[1] - 0.046, v[2] + 0.037), UDim2.fromScale(0.092, 0.12), {
            Round = true
        });
    end;

    block(pane(p268, p269 + 5, 0.43, 0.79, 0.44, 0.085), p269 + 5, v273, UDim2.fromScale(0, -1), UDim2.fromScale(1, 2), {
        Round = true
    });
    block(p268, p269 + 5, p271:Lerp(Color3_new_ret, 0.2), UDim2.fromScale(0.41, 0.78), UDim2.fromScale(0.48, 0.02), {
        Round = true
    });
    block(p268, p269 + 4, v272, UDim2.fromScale(0.36, 0.885), UDim2.fromScale(0.56, 0.014), {
        Round = true,
        T = 0.25
    });
end;

function u156.Guitar(p274, p275, p276, p277) -- Line: 780
    -- upvalues: Color3_new_ret2 (copy), Color3_new_ret (copy), disc (copy), block (copy), new (copy)
    local v278 = p277:Lerp(p276, 0.12);
    local v279 = p276:Lerp(Color3_new_ret2, 0.6);
    local v280 = p277:Lerp(Color3_new_ret, 0.5);
    disc(p274, p275, p276:Lerp(p277, 0.5):Lerp(Color3_new_ret, 0.05), 0.7, 0.52, 0.94);
    disc(p274, p275, v280, 0.7, 0.52, 1.02, {
        Ring = 2,
        T = 0.6
    });
    block(p274, p275 + 1, p276:Lerp(Color3_new_ret2, 0.45), UDim2.fromScale(0, 0.5), UDim2.fromScale(1, 0.5));
    block(p274, p275 + 1, p277:Lerp(p276, 0.3), UDim2.fromScale(0, 0.48), UDim2.fromScale(1, 0.025));

    for i = 0, 4 do
        block(p274, p275 + 2, p276:Lerp(p277, 0.4), UDim2.fromScale(i * 0.2 + 0.02, 0.56), UDim2.fromScale(0.16, 0.6), {
            Round = true
        });
        block(p274, p275 + 2, p277:Lerp(Color3_new_ret, 0.05), UDim2.fromScale(i * 0.2 + 0.04, 0.585), UDim2.fromScale(0.12, 0.6), {
            Round = true,
            T = 0.25
        });
        local _ = i;
    end;

    for i = 0, 1 do
        local v281;

        if i == 0 then
            v281 = v279;
        else
            v281 = v278;
        end;

        local v282 = i == 0 and 0.03 or 0;
        disc(p274, p275 + 3 + i, v281, 0.7, 0.755, v282 + 0.42);
        disc(p274, p275 + 3 + i, v281, 0.7, 0.52, v282 + 0.32);
        local v283 = block(p274, p275 + 3 + i, v281, UDim2.fromScale(0.575 - v282 / 2, 0.53), UDim2.fromScale(v282 + 0.25, 0.2));
        new("UICorner", {
            CornerRadius = UDim.new(0.2, 0),
            Parent = v283
        });
        local _ = i;
    end;

    block(p274, p275 + 5, v279, UDim2.fromScale(0.665, 0.13), UDim2.fromScale(0.07, 0.4));
    local v284 = block(p274, p275 + 5, v279:Lerp(v278, 0.18), UDim2.fromScale(0.65, 0.035), UDim2.fromScale(0.1, 0.12));
    new("UICorner", {
        CornerRadius = UDim.new(0.2, 0),
        Parent = v284
    });

    for i = 0, 2 do
        local v285 = i;

        for _, v in { 0.625, 0.75 } do
            block(p274, p275 + 4, v280, UDim2.fromScale(v, v285 * 0.034 + 0.052), UDim2.fromScale(0.025, 0.016), {
                Round = true
            });
        end;

        block(p274, p275 + 6, v280, UDim2.fromScale(0.665, v285 * 0.085 + 0.2), UDim2.fromScale(0.07, 0.008), {
            T = 0.35
        });
    end;

    disc(p274, p275 + 5, v279, 0.7, 0.58, 0.14);
    disc(p274, p275 + 5, v279, 0.7, 0.58, 0.18, {
        Ring = 2,
        T = 0.35
    });
    block(p274, p275 + 5, v279, UDim2.fromScale(0.615, 0.79), UDim2.fromScale(0.17, 0.03), {
        Round = true
    });

    for i = 0, 3 do
        block(p274, p275 + 6, v280, UDim2.fromScale(i * 0.0155 + 0.675, 0.14), UDim2.new(0, 1, 0.66, 0), {
            T = 0.1
        });
        local _ = i;
    end;
end;

function u156.Road(p286, p287, p288, p289) -- Line: 816
    -- upvalues: Color3_new_ret2 (copy), Color3_new_ret (copy), disc (copy), block (copy), square (copy), new (copy)
    local v290 = p288:Lerp(Color3_new_ret2, 0.62);
    local v291 = p289:Lerp(Color3_new_ret, 0.55);
    disc(p286, p287, p289, 0.64, 0.46, 0.62, {
        T = 0.82
    });
    disc(p286, p287, p289:Lerp(Color3_new_ret, 0.3), 0.64, 0.46, 0.38);
    block(p286, p287 + 1, p288:Lerp(Color3_new_ret2, 0.25), UDim2.fromScale(-0.2, 0.44), UDim2.fromScale(0.6, 0.3), {
        Round = true
    });
    block(p286, p287 + 1, p288:Lerp(Color3_new_ret2, 0.32), UDim2.fromScale(0.78, 0.42), UDim2.fromScale(0.5, 0.3), {
        Round = true
    });
    block(p286, p287 + 2, p289:Lerp(p288, 0.5), UDim2.fromScale(0, 0.52), UDim2.fromScale(1, 0.48));
    local v292 = square(p286, p287 + 3, 0.5, 0.5, 1);

    local function middle(p293) -- Line: 828
        return 0.6 - 0.17 * p293;
    end;

    for i = 0, 23 do
        local v294 = (i + 0.5) / 24;
        local v295 = v294 * 0.6 + 0.015;
        block(v292, p287 + 3, v290, UDim2.fromScale(0.6 - 0.17 * v294 - v295 / 2, i * 0.02 + 0.52), UDim2.fromScale(v295, 0.021));
        local _ = i;
    end;

    for _, v in { { 0.367, 0.645, 134.4 }, { 0.67, 0.477, 74.8 } } do
        block(v292, p287 + 4, v291:Lerp(v290, 0.15), UDim2.fromScale(v[1], 0.75), UDim2.fromScale(v[2], 0.017), {
            Round = true,
            Anchor = Vector2.new(0.5, 0.5),
            Rot = v[3]
        });
    end;

    for _, v in { { 0.06, 0.12 }, { 0.18, 0.29 }, { 0.38, 0.55 }, { 0.68, 0.93 } } do
        local v296 = v;

        for i = 0, 3 do
            local v297 = v296[1] + (v296[2] - v296[1]) * i / 4;
            local v298 = 0.008 + 0.045 * v297;
            block(v292, p287 + 4, v291, UDim2.fromScale(0.6 - 0.17 * v297 - v298 / 2, 0.52 + 0.48 * v297), UDim2.fromScale(v298, 0.12 * (v296[2] - v296[1]) + 0.001));
            local _ = i;
        end;
    end;

    for _, v in { { 0.07, 0.43, 0.84, 0.13 }, { 0.3, 0.46, 0.66, 0.08 }, { 0.44, 0.475, 0.575, 0.045 } } do
        block(p286, p287 + 4, v290, UDim2.fromScale(v[1] - v[4] * 0.07, v[2]), UDim2.fromScale(v[4] * 0.14, v[3] - v[2]));
        block(p286, p287 + 4, v290, UDim2.fromScale(v[1] - v[4] / 2, v[2] + v[4] * 0.2), UDim2.fromScale(v[4], v[4] * 0.14));
    end;

    local v299 = block(p286, p287 + 5, v290, UDim2.fromScale(0.765, 0.645), UDim2.fromScale(0.12, 0.08));
    new("UICorner", {
        CornerRadius = UDim.new(0.4, 0),
        Parent = v299
    });
    local v300 = block(p286, p287 + 5, p289:Lerp(p288, 0.5), UDim2.fromScale(0.785, 0.667), UDim2.fromScale(0.08, 0.06));
    new("UICorner", {
        CornerRadius = UDim.new(0.3, 0),
        Parent = v300
    });
    local v301 = block(p286, p287 + 6, v290, UDim2.fromScale(0.67, 0.695), UDim2.fromScale(0.31, 0.235));
    new("UICorner", {
        CornerRadius = UDim.new(0.14, 0),
        Parent = v301
    });
    local v302 = block(p286, p287 + 6, p289:Lerp(Color3_new_ret, 0.12), UDim2.fromScale(0.683, 0.708), UDim2.fromScale(0.284, 0.209));
    new("UICorner", {
        CornerRadius = UDim.new(0.1, 0),
        Parent = v302
    });
    block(p286, p287 + 6, v290, UDim2.fromScale(0.683, 0.78), UDim2.fromScale(0.284, 0.012));

    for _, v in { 0.73, 0.885 } do
        block(p286, p287 + 6, p288:Lerp(Color3_new_ret2, 0.25), UDim2.fromScale(v, 0.708), UDim2.fromScale(0.036, 0.209));
        block(p286, p287 + 6, v291, UDim2.fromScale(v + 0.005, 0.765), UDim2.fromScale(0.026, 0.04));
    end;
end;

local function rod(p303, p304, p305, p306, p307, p308, p309, p310, p311) -- Line: 865
    -- upvalues: block (copy)
    local v312 = p311 or {};
    local v313 = p308 - p306;
    local v314 = p309 - p307;
    local Vector2_new_ret = Vector2.new(0.5, 0.5);
    local math_atan2_ret = math.atan2(v314, v313);
    local math_deg_ret = math.deg(math_atan2_ret);
    v312.Anchor = Vector2_new_ret;
    v312.Rot = math_deg_ret;

    return block(p303, p304, p305, UDim2.fromScale((p306 + p308) / 2, (p307 + p309) / 2), UDim2.fromScale(math.sqrt(v313 * v313 + v314 * v314) + (v312.Cap or 0), p310), v312);
end;

function u156.Five(p315, p316, p317, p318) -- Line: 872
    -- upvalues: Color3_new_ret (copy), disc (copy), Color3_new_ret2 (copy), block (copy), square (copy), rod (copy)
    local v319 = p318:Lerp(Color3_new_ret, 0.2);
    local v320 = p318:Lerp(Color3_new_ret, 0.55);
    local v321 = p317:Lerp(Color3_new_ret, 0.6);

    for _, v in { { 0.56, 0.08 }, { 0.66, 0.15 }, { 0.8, 0.07 }, { 0.93, 0.16 }, { 0.53, 0.2 }, { 0.97, 0.05 }, { 0.75, 0.2 } } do
        disc(p315, p316, v320, v[1], v[2], 0.014);
    end;

    local v322 = p317:Lerp(Color3_new_ret2, 0.5);

    for _, v in { { 0, 0.86, 0.14 }, { 0.12, 0.8, 0.1 }, { 0.21, 0.84, 0.12 }, { 0.32, 0.78, 0.08 }, { 0.4, 0.85, 0.15 }, { 0.54, 0.81, 0.09 }, { 0.62, 0.87, 0.12 }, { 0.73, 0.79, 0.1 }, { 0.82, 0.84, 0.18 } } do
        block(p315, p316 + 1, v322, UDim2.fromScale(v[1], v[2]), UDim2.fromScale(v[3], 1 - v[2]));
    end;

    for _, v in { { 0.14, 0.86 }, { 0.35, 0.82 }, { 0.35, 0.9 }, { 0.57, 0.88 }, { 0.76, 0.84 }, { 0.79, 0.9 }, { 0.9, 0.9 } } do
        block(p315, p316 + 2, p318:Lerp(Color3_new_ret, 0.3), UDim2.fromScale(v[1], v[2]), UDim2.fromScale(0.018, 0.03), {
            T = 0.25
        });
    end;

    for i = 0, 4 do
        block(p315, p316 + 2, v321, UDim2.fromScale(0, i * 0.1 + 0.295), UDim2.fromScale(1, 0.01), {
            T = 0.45
        });
        local _ = i;
    end;

    local v323 = square(p315, p316 + 3, 0.5, 0.5, 1);
    disc(v323, p316 + 3, p318, 0.745, 0.5, 0.6, {
        T = 0.86
    });
    disc(v323, p316 + 3, p318, 0.745, 0.5, 0.4, {
        T = 0.84
    });
    block(v323, p316 + 4, v319, UDim2.fromScale(0.661, 0.307), UDim2.fromScale(0.135, 0.042));
    block(v323, p316 + 4, v319, UDim2.fromScale(0.661, 0.307), UDim2.fromScale(0.042, 0.068));
    local v324 = 0.682;
    local v325 = 0.39161073738537633;

    for i = 1, 10 do
        local math_rad_ret = math.rad(i * 28.4 + -144);
        local v326 = math.cos(math_rad_ret) * 0.068 + 0.7370000000000001;
        local v327 = math.sin(math_rad_ret) * 0.05 + 0.421;
        rod(v323, p316 + 4, v319, v324, v325, v326, v327, 0.042, {
            Round = true,
            Cap = 0.042
        });
        v325 = v327;
        v324 = v326;
        local _ = i;
    end;

    for _, v in { { 0.79, 0.535, 0.682, 0.63 }, { 0.682, 0.63, 0.83, 0.63 }, { 0.79, 0.535, 0.79, 0.68 } } do
        rod(v323, p316 + 4, v319, v[1], v[2], v[3], v[4], 0.042, {
            Round = true,
            Cap = 0.042
        });
    end;

    local v328 = { { 0.14, 0.69 }, { 0.22, 0.645 }, { 0.3, 0.69 }, { 0.38, 0.6 }, { 0.46, 0.555 } };
    local v329 = v328[1][1] + 0.028;
    local v330 = v328[1][2] - 0.17;
    local v331 = v328[5][1] + 0.028;
    local v332 = v328[5][2] - 0.17;

    for _, v in v328 do
        block(v323, p316 + 5, v319, UDim2.fromScale(v[1], v[2]), UDim2.fromScale(0.068, 0.05), {
            Rot = -22,
            Round = true,
            Anchor = Vector2.new(0.5, 0.5)
        });
        local v333 = v[1] + 0.028;
        local v334 = v330 + (v332 - v330) * (v333 - v329) / (v331 - v329);
        block(v323, p316 + 5, v319, UDim2.fromScale(v333 - 0.005, v334), UDim2.fromScale(0.01, v[2] - v334));
    end;

    rod(v323, p316 + 5, v319, v329 - 0.005, v330 + 0.016, v331 + 0.005, v332 + 0.016, 0.034);
end;

local function paw(p335, p336, p337, p338, p339, p340, p341) -- Line: 923
    -- upvalues: block (copy)
    local math_rad_ret = math.rad(p341);
    local math_cos_ret = math.cos(math_rad_ret);
    local math_sin_ret = math.sin(math_rad_ret);
    local v342 = -math.sin(math_rad_ret);
    local math_cos_ret2 = math.cos(math_rad_ret);
    block(p335, p336, p337, UDim2.fromScale(p338, p339), UDim2.fromScale(p340 * 0.88, p340 * 0.72), {
        Round = true,
        Anchor = Vector2.new(0.5, 0.5),
        Rot = p341 + 90
    });

    for _, v in { { -0.62, 0.55 }, { -0.22, 0.9 }, { 0.22, 0.9 }, { 0.62, 0.55 } } do
        local v343 = p340 * 0.82;
        block(p335, p336, p337, UDim2.fromScale(p338 + (math_cos_ret * v[2] + v342 * v[1]) * v343, p339 + (math_sin_ret * v[2] + math_cos_ret2 * v[1]) * v343), UDim2.fromScale(p340 * 0.4, p340 * 0.48), {
            Round = true,
            Anchor = Vector2.new(0.5, 0.5),
            Rot = p341 + 90
        });
    end;
end;

function u156.Prowl(p344, p345, p346, p347) -- Line: 933
    -- upvalues: Color3_new_ret (copy), Color3_new_ret2 (copy), block (copy), new (copy), square (copy), disc (copy), paw (copy), rod (copy)
    if p346.R + p346.G + p346.B > p347.R + p347.G + p347.B then
        p347 = p346;
    end;

    local v348 = Color3.fromRGB(36, 36, 40):Lerp(p346, 0.12);
    local v349 = p347:Lerp(Color3_new_ret, 0.32);
    local v350 = p347:Lerp(Color3_new_ret2, 0.15);
    local v351 = block(p344, p345, Color3_new_ret, UDim2.new(), UDim2.fromScale(1, 1));
    new("UIGradient", {
        Rotation = 90,
        Color = ColorSequence.new(v348:Lerp(Color3_new_ret2, 0.2), v348:Lerp(p347, 0.12)),
        Parent = v351
    });
    new("UICorner", {
        CornerRadius = UDim.new(0, 8),
        Parent = v351
    });
    block(p344, p345 + 1, v348:Lerp(Color3_new_ret2, 0.35), UDim2.fromScale(0, 0.72), UDim2.fromScale(1, 0.28));
    block(p344, p345 + 2, v349, UDim2.fromScale(0, 0.71), UDim2.fromScale(1, 0.012), {
        T = 0.45
    });
    local v352 = square(p344, p345 + 3, 0.5, 0.5, 1);
    disc(v352, p345 + 3, v349, 0.72, 0.3, 0.62, {
        T = 0.9
    });

    for _, v in { { 0.08, 0.92, 0.085, -32 }, { 0.2, 0.8, 0.08, -28 }, { 0.33, 0.9, 0.075, -24 }, { 0.45, 0.79, 0.07, -20 } } do
        paw(v352, p345 + 3, v349, v[1], v[2], v[3], v[4]);
    end;

    rod(v352, p345 + 4, v350:Lerp(Color3_new_ret2, 0.35), 0.59, 0.45, 0.47, 0.6, 0.06, {
        Round = true,
        Cap = 0.06
    });
    rod(v352, p345 + 5, v349, 0.62, 0.42, 0.585, 0.465, 0.07, {
        Cap = 0.01
    });
    disc(v352, p345 + 5, v349, 0.72, 0.3, 0.38);
    disc(v352, p345 + 6, v348:Lerp(p347, 0.25):Lerp(Color3_new_ret, 0.08), 0.72, 0.3, 0.3);
    paw(v352, p345 + 7, v349, 0.725, 0.33, 0.13, -90);
    rod(v352, p345 + 7, Color3_new_ret, 0.62, 0.27, 0.65, 0.2, 0.025, {
        Round = true,
        T = 0.45
    });
    local v353 = new("Frame", {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.fromScale(1, 0.5),
        Size = UDim2.fromScale(1, 1),
        ZIndex = p345 + 3,
        Parent = p344
    }, { new("UIAspectRatioConstraint", {
            AspectRatio = 1,
            DominantAxis = Enum.DominantAxis.Height
        }) });
    block(v353, p345 + 3, v349, UDim2.fromScale(0.842, 0.93), UDim2.fromScale(0.036, 0.2));
    local v354 = { { 0.86, 1.02 }, { 0.86, 0.94 }, { 0.82, 0.84 }, { 0.8, 0.75 }, { 0.83, 0.67 }, { 0.89, 0.61 }, { 0.9, 0.545 }, { 0.865, 0.505 }, { 0.82, 0.52 } };
    local v355 = 0.94;
    local v356 = 0.86;

    for i = 2, #v354 - 2 do
        local v357 = i;

        for i2 = 1, 4 do
            local v358 = i2 / 4;
            local v359 = 0.5 * (2 * v354[v357][1] + (v354[v357 + 1][1] - v354[v357 - 1][1]) * v358 + (2 * v354[v357 - 1][1] - 5 * v354[v357][1] + 4 * v354[v357 + 1][1] - v354[v357 + 2][1]) * v358 * v358 + (3 * v354[v357][1] - v354[v357 - 1][1] - 3 * v354[v357 + 1][1] + v354[v357 + 2][1]) * v358 ^ 3);
            local v360 = 0.5 * (2 * v354[v357][2] + (v354[v357 + 1][2] - v354[v357 - 1][2]) * v358 + (2 * v354[v357 - 1][2] - 5 * v354[v357][2] + 4 * v354[v357 + 1][2] - v354[v357 + 2][2]) * v358 * v358 + (3 * v354[v357][2] - v354[v357 - 1][2] - 3 * v354[v357 + 1][2] + v354[v357 + 2][2]) * v358 ^ 3);
            local v361 = 0.04 - ((v357 - 2) * 4 + i2) * 0.017 / ((#v354 - 3) * 4);
            rod(v353, p345 + 3, v349, v356, v355, v359, v360, v361, {
                Round = true,
                Cap = v361
            });
            v356 = v359;
            v355 = v360;
            local _ = i2;
        end;
    end;

    rod(v353, p345 + 3, v349, v356, v355, 0.815, 0.545, 0.024, {
        Round = true,
        Cap = 0.024
    });
end;

function u156.Spike(p362, p363, p364, p365) -- Line: 981
    -- upvalues: Color3_new_ret (copy), Color3_new_ret2 (copy), square (copy), rod (copy), disc (copy), block (copy), new (copy)
    local v366 = p364:Lerp(Color3_new_ret, 0.62);
    local v367 = p364:Lerp(Color3_new_ret, 0.5);
    local v368 = p365:Lerp(Color3_new_ret2, 0.55);
    local v369 = p365:Lerp(Color3_new_ret2, 0.3);
    local v370 = square(p362, p363 + 1, 0.5, 0.5, 1);

    for i = 0, 15 do
        local math_rad_ret = math.rad(i * 22.5);
        local v371 = i % 2 == 0 and 0.25 or 0.2;
        rod(v370, p363 + 1, v366, math.cos(math_rad_ret) * 0.17 + 0.72, math.sin(math_rad_ret) * 0.17 + 0.28, math.cos(math_rad_ret) * v371 + 0.72, math.sin(math_rad_ret) * v371 + 0.28, 0.016, {
            T = 0.35
        });
        local _ = i;
    end;

    disc(v370, p363 + 1, v366, 0.72, 0.28, 0.3);
    block(p362, p363 + 2, p364:Lerp(p365, 0.5), UDim2.fromScale(-0.1, 0.5), UDim2.fromScale(0.55, 0.14), {
        Round = true
    });
    block(p362, p363 + 2, p364:Lerp(p365, 0.42), UDim2.fromScale(0.55, 0.52), UDim2.fromScale(0.6, 0.12), {
        Round = true
    });
    block(p362, p363 + 3, p365:Lerp(p364, 0.38), UDim2.fromScale(0, 0.57), UDim2.fromScale(1, 0.43));
    local v372 = square(p362, p363 + 4, 0.5, 0.5, 1);

    for i = 0, 8 do
        local v373 = (i / 8) ^ 1.7;
        local v374 = v373 * 0.62 + 0.07;
        block(v372, p363 + 4, v369, UDim2.fromScale(0.6 - v373 * 0.07 - v374 / 2, v373 * 0.39 + 0.575), UDim2.fromScale(v374, v373 * 0.03 + 0.008));
        local _ = i;
    end;

    for _, v in { { 0.585, 0.35 }, { 0.615, 0.71 } } do
        rod(v372, p363 + 5, v367, v[1], 0.575, v[2], 0.985, 0.016, {
            Round = true
        });
    end;

    block(v372, p363 + 6, v368, UDim2.fromScale(0.755, 0.87), UDim2.fromScale(0.024, 0.075));
    block(v372, p363 + 6, v368, UDim2.fromScale(0.742, 0.862), UDim2.fromScale(0.05, 0.02), {
        Round = true
    });

    for _, v in { { -60, 0.07 }, { -90, 0.08 }, { -120, 0.07 }, { -30, 0.05 }, { -150, 0.05 } } do
        local math_rad_ret = math.rad(v[1]);
        rod(v372, p363 + 6, v366, math.cos(math_rad_ret) * 0.04 + 0.767, math.sin(math_rad_ret) * 0.04 + 0.85, 0.767 + math.cos(math_rad_ret) * (0.04 + v[2]), 0.85 + math.sin(math_rad_ret) * (0.04 + v[2]), 0.012, {
            Round = true
        });
    end;

    rod(v372, p363 + 6, p365:Lerp(Color3_new_ret2, 0.25), 0.27, 0.97, 0.66, 0.33, 0.04, {
        Round = true
    });
    rod(v372, p363 + 7, p365:Lerp(Color3_new_ret2, 0.5), 0.27, 0.97, 0.36, 0.82, 0.05, {
        Round = true
    });
    rod(v372, p363 + 7, v368, 0.5740000000000001, 0.279, 0.746, 0.381, 0.09);
    local v375 = rod(v372, p363 + 7, v368:Lerp(v366, 0.25), 0.5482, 0.26370000000000005, 0.5740000000000001, 0.279, 0.1);
    new("UICorner", {
        CornerRadius = UDim.new(0.2, 0),
        Parent = v375
    });
    local v376 = rod(v372, p363 + 7, v368:Lerp(v366, 0.25), 0.746, 0.381, 0.7718, 0.3963, 0.1);
    new("UICorner", {
        CornerRadius = UDim.new(0.2, 0),
        Parent = v376
    });
end;

function u156.Gliss(p377, p378, p379, p380) -- Line: 1022
    -- upvalues: Color3_new_ret (copy), disc (copy), Color3_new_ret2 (copy), block (copy), square (copy), rod (copy)
    local v381 = p380:Lerp(Color3_new_ret, 0.62);

    for _, v in { { 0.6, 0.06 }, { 0.72, 0.18 }, { 0.84, 0.05 }, { 0.55, 0.22 }, { 0.95, 0.3 } } do
        disc(p377, p378, v381, v[1], v[2], 0.014, {
            T = 0.2
        });
    end;

    local v382 = p379:Lerp(p380, 0.42);
    local v383 = p379:Lerp(Color3_new_ret2, 0.45);

    for _, v in { { 0, 0.6, 0.11 }, { 0.1, 0.48, 0.08 }, { 0.19, 0.56, 0.1 }, { 0.31, 0.44, 0.07 }, { 0.4, 0.54, 0.1 }, { 0.53, 0.38, 0.08 }, { 0.63, 0.5, 0.1 }, { 0.75, 0.43, 0.07 }, { 0.84, 0.55, 0.16 } } do
        block(p377, p378 + 1, v382, UDim2.fromScale(v[1], v[2]), UDim2.fromScale(v[3], 1 - v[2]));
    end;

    for _, v in { { 0.535, 0.34, 0.05, 0.05 }, { 0.55, 0.26, 0.02, 0.09 }, { 0.315, 0.41, 0.04, 0.04 }, { 0.76, 0.395, 0.04, 0.04 }, { 0.775, 0.33, 0.01, 0.07 } } do
        block(p377, p378 + 1, v382, UDim2.fromScale(v[1], v[2]), UDim2.fromScale(v[3], v[4]));
    end;

    for _, v in { { 0, 0.74, 0.15 }, { 0.13, 0.67, 0.1 }, { 0.25, 0.77, 0.12 }, { 0.38, 0.69, 0.09 }, { 0.5, 0.64, 0.12 }, { 0.64, 0.73, 0.1 }, { 0.76, 0.68, 0.09 }, { 0.86, 0.76, 0.14 } } do
        block(p377, p378 + 2, v383, UDim2.fromScale(v[1], v[2]), UDim2.fromScale(v[3], 1 - v[2]));
    end;

    for _, v in { { 0.15, 0.71 }, { 0.18, 0.79 }, { 0.41, 0.73 }, { 0.43, 0.81 }, { 0.53, 0.68 }, { 0.57, 0.76 }, { 0.53, 0.84 }, { 0.79, 0.72 }, { 0.8, 0.8 }, { 0.04, 0.8 }, { 0.9, 0.82 }, { 0.68, 0.78 } } do
        block(p377, p378 + 3, p380:Lerp(Color3_new_ret, 0.45), UDim2.fromScale(v[1], v[2]), UDim2.fromScale(0.016, 0.026), {
            T = 0.15
        });
    end;

    local v384 = square(p377, p378 + 4, 0.5, 0.5, 1);
    rod(v384, p378 + 4, v381, 0.07, 0.95, 0.27, 0.69, 0.04, {
        Round = true
    });
    rod(v384, p378 + 4, v381, 0.25, 0.716, 0.29200000000000004, 0.6609999999999999, 0.075, {
        Round = true
    });
    rod(v384, p378 + 5, p379:Lerp(Color3_new_ret2, 0.3), 0.07, 0.95, 0.11000000000000001, 0.8979999999999999, 0.03, {
        Round = true
    });

    for i = 1, 4 do
        local v385 = i * 0.15 + 0.18;
        block(v384, p378 + 5, p379:Lerp(Color3_new_ret2, 0.3), UDim2.fromScale(v385 * 0.2 + 0.07, v385 * -0.26 + 0.95), UDim2.fromScale(0.05, 0.008), {
            Rot = 37.6,
            Anchor = Vector2.new(0.5, 0.5)
        });
        local _ = i;
    end;

    for i = 0, 3 do
        rod(v384, p378 + 5, v381, i * 0.03 + 0.3, i % 2 * 0.025 + 0.64, (i + 1) * 0.03 + 0.3, (i + 1) % 2 * 0.025 + 0.64, 0.012, {
            Round = true,
            Cap = 0.012
        });
        local _ = i;
    end;

    local v386 = 0.42;
    local v387 = 0.64;

    for i = 1, 22 do
        local v388 = i / 22;
        local v389 = v388 * 0.5 + 0.42;
        local v390 = 0.64 - v388 ^ 2.1 * 0.54;
        rod(v384, p378 + 5, v381, v386, v387, v389, v390, v388 * 0.02 + 0.012, {
            Round = true,
            Cap = v388 * 0.02 + 0.012
        });
        v387 = v390;
        v386 = v389;
        local _ = i;
    end;

    for _, v in { 0, 45, 90, 135 } do
        local math_rad_ret = math.rad(v);
        local math_cos_ret = math.cos(math_rad_ret);
        local math_rad_ret2 = math.rad(v);
        local math_sin_ret = math.sin(math_rad_ret2);
        rod(v384, p378 + 5, v381, 0.92 - math_cos_ret * 0.05, 0.1 - math_sin_ret * 0.05, math_cos_ret * 0.05 + 0.92, math_sin_ret * 0.05 + 0.1, 0.012, {
            Round = true
        });
    end;
end;

function u156.Riverboat(p391, p392, p393, p394) -- Line: 1072
    -- upvalues: Color3_new_ret (copy), Color3_new_ret2 (copy), disc (copy), block (copy), square (copy), rod (copy), new (copy)
    local v395 = p393:Lerp(Color3_new_ret, 0.6):Lerp(Color3.fromRGB(150, 190, 240), 0.5);
    local v396 = p393:Lerp(Color3_new_ret2, 0.62);
    local v397 = p394:Lerp(Color3_new_ret, 0.25);

    for _, v in { { 0.55, 0.08 }, { 0.7, 0.05 }, { 0.97, 0.38 }, { 0.62, 0.24 }, { 0.92, 0.05 } } do
        disc(p391, p392, v395, v[1], v[2], 0.014, {
            T = 0.2
        });
    end;

    block(p391, p392 + 1, p393:Lerp(Color3_new_ret2, 0.4), UDim2.fromScale(-0.1, 0.6), UDim2.fromScale(0.6, 0.12), {
        Round = true
    });
    block(p391, p392 + 1, p393:Lerp(Color3_new_ret2, 0.45), UDim2.fromScale(0.62, 0.62), UDim2.fromScale(0.5, 0.1), {
        Round = true
    });
    local v398 = square(p391, p392 + 2, 0.5, 0.5, 1);
    disc(v398, p392 + 2, v395, 0.84, 0.2, 0.42, {
        T = 0.88
    });
    disc(v398, p392 + 2, v395, 0.84, 0.2, 0.2);

    for i, v in { { 0.63, 0.11, 0.06 }, { 0.58, 0.07, 0.075 }, { 0.52, 0.045, 0.09 } } do
        disc(v398, p392 + 2, v395:Lerp(p393, 0.4), v[1], v[2], v[3], {
            T = 0.45 + i * 0.1
        });
    end;

    disc(v398, p392 + 2, v396, 0.2, 0.6, 0.24);
    disc(v398, p392 + 3, p394:Lerp(p393, 0.6), 0.2, 0.6, 0.19);

    for _, v in { 0, 45, 90, 135 } do
        local math_rad_ret = math.rad(v);
        local math_cos_ret = math.cos(math_rad_ret);
        local math_rad_ret2 = math.rad(v);
        local math_sin_ret = math.sin(math_rad_ret2);
        rod(v398, p392 + 4, v396, 0.2 - math_cos_ret * 0.095, 0.6 - math_sin_ret * 0.095, math_cos_ret * 0.095 + 0.2, math_sin_ret * 0.095 + 0.6, 0.018);
    end;

    disc(v398, p392 + 4, v397, 0.2, 0.6, 0.04);
    block(p391, p392 + 5, p393:Lerp(Color3_new_ret2, 0.3), UDim2.fromScale(0, 0.68), UDim2.fromScale(1, 0.32));
    local v399 = square(p391, p392 + 6, 0.5, 0.5, 1);
    local v400 = block(v399, p392 + 6, v396, UDim2.fromScale(0.15, 0.62), UDim2.fromScale(0.74, 0.07));
    new("UICorner", {
        CornerRadius = UDim.new(0.4, 0),
        Parent = v400
    });

    for _, v in { { 0.25, 0.54, 0.6, 0.08, 9 }, { 0.32, 0.46, 0.44, 0.08, 7 }, { 0.47, 0.39, 0.13, 0.07, 2 } } do
        block(v399, p392 + 6, v396, UDim2.fromScale(v[1], v[2]), UDim2.fromScale(v[3], v[4]));
        block(v399, p392 + 7, v397, UDim2.fromScale(v[1] - 0.01, v[2]), UDim2.fromScale(v[3] + 0.02, 0.008), {
            T = 0.25
        });
        local v401 = v;

        for i = 0, v[5] - 1 do
            block(v399, p392 + 7, v397, UDim2.fromScale(v401[1] + 0.02 + i * (v401[3] - 0.03) / v401[5], v401[2] + 0.025), UDim2.fromScale((v401[3] - 0.03) / v401[5] * 0.55, 0.035));
            local _ = i;
        end;
    end;

    for _, v in { 0.64, 0.71 } do
        block(v399, p392 + 6, v396, UDim2.fromScale(v, 0.18), UDim2.fromScale(0.034, 0.36));
        block(v399, p392 + 6, v396, UDim2.fromScale(v - 0.012, 0.165), UDim2.fromScale(0.058, 0.025));
        local v402 = v;

        for i = 0, 2 do
            block(v399, p392 + 6, v396, UDim2.fromScale(v402 - 0.01 + i * 0.021, 0.145), UDim2.fromScale(0.012, 0.025));
            local _ = i;
        end;

        block(v399, p392 + 7, v397, UDim2.fromScale(v402 - 0.012, 0.19), UDim2.fromScale(0.058, 0.006), {
            T = 0.4
        });
    end;

    for i, v in { { 0.5, 0.72, 0.5 }, { 0.48, 0.76, 0.4 }, { 0.52, 0.8, 0.3 }, { 0.47, 0.85, 0.22 } } do
        block(v399, p392 + 6, v397, UDim2.fromScale(v[1] - v[3] / 2, v[2]), UDim2.fromScale(v[3], 0.012), {
            Round = true,
            T = 0.35 + i * 0.12
        });
    end;

    for i, v in { { 0.84, 0.71, 0.1 }, { 0.85, 0.75, 0.16 }, { 0.83, 0.8, 0.12 }, { 0.85, 0.86, 0.2 }, { 0.84, 0.93, 0.14 } } do
        block(v399, p392 + 6, v395, UDim2.fromScale(v[1] - v[3] / 2, v[2]), UDim2.fromScale(v[3], 0.012), {
            Round = true,
            T = 0.2 + i * 0.1
        });
    end;
end;

local function initials(p403) -- Line: 1127
    local v404 = {};

    for i in string.gmatch(p403 or "", "%a+") do
        local string_lower_ret = string.lower(i);

        if string_lower_ret ~= "the" and (string_lower_ret ~= "on" and (string_lower_ret ~= "in" and (string_lower_ret ~= "of" and #v404 < 2))) then
            local string_upper = string.upper;
            local string_sub_ret = string.sub(i, 1, 1);
            table.insert(v404, string_upper(string_sub_ret));
        end;
    end;

    return table.concat(v404);
end;

function v1.Draw(p405, p406, p407) -- Line: 1138
    -- upvalues: Songs (copy), u5 (copy), new (copy), Color3_new_ret (copy), Color3_new_ret2 (copy), u2 (copy), u3 (copy), u156 (copy), Kit (copy), initials (copy)
    local v408 = p407 or {};
    local v409;

    if type(p406) == "table" then
        v409 = p406;
    else
        v409 = Songs.ById[p406];
    end;

    local v410;

    if v409 then
        v410 = v409.Id;
    else
        v410 = p406;
    end;

    local v411 = u5[v410];
    local v412 = not v409 and v411 and {
        Id = p406,
        Title = v411[1],
        Seed = v411[2]
    } or v409;
    local v413 = v408.Z or 1;
    local v414 = v411 and (v412.Art == nil or v412.Data and (v412.Data.Meta and v412.Data.Meta.Art == nil)) and { v411[3], v411[4] } or (v412 and (v412.Art or {}) or {});
    local v415 = v414[1] or Color3.fromRGB(24, 34, 64);
    local v416 = v414[2] or Color3.fromRGB(201, 164, 92);
    local v417 = new("Frame", {
        Name = "Cover",
        BorderSizePixel = 0,
        ClipsDescendants = true,
        BackgroundColor3 = Color3_new_ret,
        Size = v408.Size or UDim2.fromScale(1, 1),
        Position = v408.Pos or UDim2.new(),
        AnchorPoint = v408.Anchor or Vector2.zero,
        ZIndex = v413,
        Parent = p405
    }, { new("UICorner", {
            CornerRadius = v408.Radius or UDim.new(0, 10)
        }), new("UIGradient", {
            Rotation = 90,
            Color = ColorSequence.new(v415:Lerp(Color3_new_ret2, 0.15), v415:Lerp(v416, 0.28))
        }) });
    v417:SetAttribute("SongId", v412 and (v412.Id or "") or "");
    v417:SetAttribute("ClipIntended", true);
    local v418;

    if v412 then
        v418 = u2[v412.Id] or u3[(math.floor(v412.Seed or 0) + #v412.Title) % #u3 + 1];
    else
        v418 = v412;
    end;

    local v419;

    if v418 then
        v419 = u156[v418[1]];
    else
        v419 = v418;
    end;

    if v419 then
        local success, result = pcall(v419, v417, v413 + 1, v415, v416, v418[2], Random.new(v412.Seed or 1));

        if not success then
            warn("[JBS UI] cover " .. tostring(v412.Id) .. ": " .. tostring(result));
        end;
    end;

    if not v408.NoFrame then
        new("Frame", {
            Name = "Frame",
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(4, 4),
            Size = UDim2.new(1, -8, 1, -8),
            ZIndex = v413 + 8,
            Parent = v417
        }, { new("UICorner", {
                CornerRadius = v408.Radius or UDim.new(0, 8)
            }), new("UIStroke", {
                Thickness = 1,
                Transparency = 0.45,
                Color = v416:Lerp(Color3_new_ret, 0.35)
            }) });
    end;

    if v408.Monogram and v412 then
        Kit.text({
            Name = "Monogram",
            Font = "Display",
            Size = 48,
            Color = "Text",
            Scaled = true,
            MinSize = 12,
            Wrap = false,
            Text = initials(v412.Title),
            Dim = UDim2.fromScale(0.42, 0.34),
            Pos = UDim2.fromScale(0.06, 0.06),
            Parent = v417,
            Z = v413 + 9
        });
    end;

    return v417;
end;

return v1;