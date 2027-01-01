-- Decompiled with Potassium's decompiler.

local u1 = {};
local Color3_fromHex = Color3.fromHex;
u1.Color = {
    Brass = Color3_fromHex("#C9A45C"),
    BrassBright = Color3_fromHex("#E6C47E"),
    BrassDeep = Color3_fromHex("#8E7038"),
    Burgundy = Color3_fromHex("#581C2B"),
    BurgundyDeep = Color3_fromHex("#3A111C"),
    Charcoal = Color3_fromHex("#171719"),
    CharcoalSoft = Color3_fromHex("#232326"),
    CharcoalLift = Color3_fromHex("#2E2E33"),
    Cream = Color3_fromHex("#F1E3CB"),
    CreamDim = Color3_fromHex("#BFB29C"),
    Walnut = Color3_fromHex("#38251D"),
    Emerald = Color3_fromHex("#24463D"),
    EmeraldBright = Color3_fromHex("#3E7A69"),
    Amber = Color3_fromHex("#F2B66D"),
    Danger = Color3_fromHex("#C4475A"),
    Success = Color3_fromHex("#5FB98F"),
    Black = Color3_fromHex("#0B0B0C")
};
u1.Lanes = {
    Color3_fromHex("#F2B66D"),
    Color3_fromHex("#E06A7B"),
    Color3_fromHex("#5FB9C9"),
    Color3_fromHex("#B7A0F0")
};
u1.LaneShapes = { "Circle", "Diamond", "Square", "Hexagon" };
u1.ImprovLanes = {
    Color3_fromHex("#F2B66D"),
    Color3_fromHex("#F29A6D"),
    Color3_fromHex("#E06A7B"),
    Color3_fromHex("#C77BC9"),
    Color3_fromHex("#8F8FF0"),
    Color3_fromHex("#5FB9C9"),
    Color3_fromHex("#5FC99A"),
    Color3_fromHex("#E6C47E")
};
u1.Judgement = {
    Perfect = Color3_fromHex("#F7DC8E"),
    Great = Color3_fromHex("#7FD6B4"),
    Good = Color3_fromHex("#7FB4E6"),
    Bad = Color3_fromHex("#C9A0E6"),
    Early = Color3_fromHex("#C9A0E6"),
    Late = Color3_fromHex("#C9A0E6"),
    Miss = Color3_fromHex("#B05A64")
};
u1.ColorBlindModes = { "Off", "Deuteranopia", "Protanopia", "Tritanopia" };
local u2 = {
    Deuteranopia = {
        Color3_fromHex("#E69F00"),
        Color3_fromHex("#56B4E9"),
        Color3_fromHex("#F0E442"),
        Color3_fromHex("#CC79A7")
    },
    Protanopia = {
        Color3_fromHex("#E6A100"),
        Color3_fromHex("#56B4E9"),
        Color3_fromHex("#F0E442"),
        Color3_fromHex("#D99CC6")
    },
    Tritanopia = {
        Color3_fromHex("#F06470"),
        Color3_fromHex("#2CB5A0"),
        Color3_fromHex("#F4F1EA"),
        Color3_fromHex("#E6A0C8")
    }
};
local u3 = {
    Deuteranopia = {
        Color3_fromHex("#F0D264"),
        Color3_fromHex("#56B4E9"),
        Color3_fromHex("#E69F00"),
        Color3_fromHex("#3D8FD6"),
        Color3_fromHex("#F5E9A0"),
        Color3_fromHex("#A6D8F5"),
        Color3_fromHex("#CC79A7"),
        Color3_fromHex("#F0D264")
    },
    Protanopia = {
        Color3_fromHex("#F0D264"),
        Color3_fromHex("#56B4E9"),
        Color3_fromHex("#E6A100"),
        Color3_fromHex("#3D8FD6"),
        Color3_fromHex("#F5E9A0"),
        Color3_fromHex("#A6D8F5"),
        Color3_fromHex("#D99CC6"),
        Color3_fromHex("#F0D264")
    },
    Tritanopia = {
        Color3_fromHex("#F4F1EA"),
        Color3_fromHex("#2CB5A0"),
        Color3_fromHex("#F06470"),
        Color3_fromHex("#8FDDE6"),
        Color3_fromHex("#E6A0C8"),
        Color3_fromHex("#1F9A8C"),
        Color3_fromHex("#FF9AA2"),
        Color3_fromHex("#F4F1EA")
    }
};
local u4 = {
    Deuteranopia = {
        Perfect = Color3_fromHex("#F0E442"),
        Great = Color3_fromHex("#56B4E9"),
        Good = Color3_fromHex("#E6E6E6"),
        Bad = Color3_fromHex("#CC79A7"),
        Early = Color3_fromHex("#CC79A7"),
        Late = Color3_fromHex("#CC79A7"),
        Miss = Color3_fromHex("#D55E00")
    },
    Protanopia = {
        Perfect = Color3_fromHex("#F0E442"),
        Great = Color3_fromHex("#56B4E9"),
        Good = Color3_fromHex("#E6E6E6"),
        Bad = Color3_fromHex("#D99CC6"),
        Early = Color3_fromHex("#D99CC6"),
        Late = Color3_fromHex("#D99CC6"),
        Miss = Color3_fromHex("#E0803A")
    },
    Tritanopia = {
        Perfect = Color3_fromHex("#F4F1EA"),
        Great = Color3_fromHex("#2CB5A0"),
        Good = Color3_fromHex("#8FDDE6"),
        Bad = Color3_fromHex("#E6A0C8"),
        Early = Color3_fromHex("#E6A0C8"),
        Late = Color3_fromHex("#E6A0C8"),
        Miss = Color3_fromHex("#F06470")
    }
};
u1.RoleColors = {
    Off = {
        Root = Color3_fromHex("#E6C47E"),
        Chord = Color3_fromHex("#F08A5D"),
        Tension = Color3_fromHex("#6FB6E8")
    },
    Deuteranopia = {
        Root = Color3_fromHex("#F0E442"),
        Chord = Color3_fromHex("#E69F00"),
        Tension = Color3_fromHex("#56B4E9")
    },
    Protanopia = {
        Root = Color3_fromHex("#F0E442"),
        Chord = Color3_fromHex("#E6A100"),
        Tension = Color3_fromHex("#56B4E9")
    },
    Tritanopia = {
        Root = Color3_fromHex("#F4F1EA"),
        Chord = Color3_fromHex("#F06470"),
        Tension = Color3_fromHex("#2CB5A0")
    }
};

function u1.LaneColors(p5: string?, p6: number?) -- Line: 102
    -- upvalues: u3 (copy), u1 (copy), u2 (copy)
    local math_floor_ret = math.floor(p6 or 4);
    local math_max_ret = math.max(1, math_floor_ret);
    local v7;

    if math_max_ret > 4 then
        local v8;

        if p5 then
            v8 = u3[p5];
        else
            v8 = nil;
        end;

        v7 = v8 or u1.ImprovLanes;
    else
        local v9;

        if p5 then
            v9 = u2[p5];
        else
            v9 = nil;
        end;

        v7 = v9 or u1.Lanes;
    end;

    local v10 = {};

    for i = 1, math_max_ret do
        v10[i] = v7[(i - 1) % #v7 + 1];
        local _ = i;
    end;

    return v10;
end;

function u1.JudgeColors(p11: string?) -- Line: 119
    -- upvalues: u4 (copy), u1 (copy)
    local v12;

    if p11 then
        v12 = u4[p11];
    else
        v12 = nil;
    end;

    return table.clone(v12 or u1.Judgement);
end;

u1.Section = {
    Saxophones = Color3_fromHex("#C9A45C"),
    Trombones = Color3_fromHex("#C76B4F"),
    Trumpets = Color3_fromHex("#E6C47E"),
    Rhythm = Color3_fromHex("#3E7A69")
};
u1.Font = {
    Display = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Bold),
    DisplayLight = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Regular),
    Body = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Regular),
    BodyBold = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold),
    BodyMedium = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium),
    Mono = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular),
    MonoBold = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Bold)
};
u1.Text = {
    Hero = 56,
    Title = 34,
    Heading = 24,
    Body = 18,
    Small = 16,
    Tiny = 15
};
u1.Small = 0.7;
u1.Radius = {
    Small = UDim.new(0, 6),
    Medium = UDim.new(0, 10),
    Large = UDim.new(0, 16),
    Pill = UDim.new(1, 0)
};
u1.Motion = {
    Hover = 0.12,
    Press = 0.08,
    Open = 0.32,
    Close = 0.22,
    Page = 0.38,
    Stagger = 0.035,
    Toast = 0.28,
    CardFlip = 0.45,
    Reveal = 0.6,
    Quick = 0.15,
    Short = 0.25,
    Medium = 0.35,
    Long = 0.5,
    Slow = 0.8,
    Shine = 1.1,
    Ambient = 3.5,
    EaseOut = Enum.EasingStyle.Quint,
    EaseSoft = Enum.EasingStyle.Sine,
    EaseBack = Enum.EasingStyle.Back
};
u1.ZIndex = {
    World = 1,
    HUD = 10,
    Rhythm = 20,
    Menu = 40,
    Modal = 60,
    Toast = 80,
    Overlay = 100
};

return u1;