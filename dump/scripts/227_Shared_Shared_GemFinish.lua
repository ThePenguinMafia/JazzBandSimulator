-- Decompiled with Potassium's decompiler.

local u1 = {
    Surfaces = {
        gem = {
            Material = "SmoothPlastic",
            Reflectance = 0,
            Color = { 150, 150, 150 }
        },
        dark = {
            Material = "SmoothPlastic",
            Reflectance = 0.08,
            Color = { 22, 15, 26 }
        },
        silver = {
            Material = "Metal",
            Reflectance = 0.25,
            Color = { 158, 154, 168 }
        },
        lit = {
            Material = "Neon",
            Reflectance = 0,
            Color = { 220, 10, 52 }
        },
        pale = {
            Material = "SmoothPlastic",
            Reflectance = 0.04,
            Color = { 239, 228, 236 }
        }
    },
    Auras = {
        Instrument = {
            Light = {
                Brightness = 3.375,
                Range = 13,
                Color = { 255, 28, 52 }
            },
            Halo = {
                Size = 2.4,
                Rate = 7,
                Peak = 0.27,
                Back = 0.6,
                Color = { 255, 36, 84 }
            },
            Spark = {
                Rate = 8.25,
                Life = 1.1,
                Size = 0.23,
                Rise = 0.5,
                Color = { 255, 150, 190 }
            }
        },
        Outfit = {
            Light = {
                Brightness = 2.25,
                Range = 12,
                Color = { 255, 28, 52 }
            },
            Halo = {
                Size = 3,
                Rate = 6,
                Peak = 0.27,
                Back = 1.6,
                Color = { 255, 30, 76 }
            },
            Spark = {
                Rate = 6,
                Life = 1.3,
                Size = 0.2,
                Rise = 0.7,
                Color = { 255, 150, 190 }
            }
        },
        Stand = {
            Light = {
                Brightness = 1.65,
                Range = 10,
                Color = { 255, 28, 52 }
            },
            Halo = {
                Size = 2.6,
                Rate = 5,
                Peak = 0.195,
                Back = 0.8,
                Color = { 255, 30, 76 }
            }
        },
        Chair = {
            Halo = {
                Size = 2.2,
                Rate = 5,
                Peak = 0.18,
                Back = 0.8,
                Color = { 255, 30, 76 }
            }
        }
    },
    Stones = {
        Sapphire = {
            Light = { 28, 92, 255 },
            Halo = { 36, 110, 255 },
            Spark = { 150, 210, 255 },
            Lit = { 10, 90, 230 }
        },
        Emerald = {
            Light = { 20, 230, 110 },
            Halo = { 24, 225, 120 },
            Spark = { 160, 255, 205 },
            Lit = { 8, 190, 90 }
        },
        Amethyst = {
            Light = { 150, 40, 255 },
            Halo = { 160, 50, 255 },
            Spark = { 225, 180, 255 },
            Lit = { 130, 30, 230 }
        }
    }
};

function u1.AuraOf(p2: string, p3: string?) -- Line: 73
    -- upvalues: u1 (copy)
    local v4 = u1.Auras[p2];
    local v5;

    if p3 then
        v5 = u1.Stones[p3];
    else
        v5 = nil;
    end;

    if not (v4 and v5) then
        return v4;
    end;

    local v6 = {};

    for i, v in v4 do
        v6[i] = table.clone(v);
        v6[i].Color = v5[i];
    end;

    return v6;
end;

function u1.SurfaceIn(p7: string, p8: string?) -- Line: 88
    -- upvalues: u1 (copy)
    local v9 = u1.Surfaces[p7];
    local v10;

    if p8 then
        v10 = u1.Stones[p8];
    else
        v10 = nil;
    end;

    return v9 and (v10 and p7 == "lit") and {
        Material = v9.Material,
        Color = v10.Lit,
        Reflectance = v9.Reflectance
    } or v9;
end;

u1.Big = {
    Piano = true,
    Drums = true,
    UprightBass = true,
    Congas = true,
    Vibraphone = true,
    Brushes = true
};
u1.Small = {
    Flute = true,
    Clarinet = true,
    Claves = true,
    Triangle = true,
    Shaker = true,
    Cowbell = true
};
u1.Any = {
    Bell = "gem",
    BellTube = "gem",
    Body = "gem",
    Bow = "gem",
    Neck = "gem",
    Loop = "gem",
    BodyBand = "lit",
    NeckTenon = "lit",
    NeckRing = "lit",
    BellCollar = "lit",
    NeckCollar = "lit",
    BellRim = "lit",
    MouthRim = "lit",
    Ferrule = "lit",
    Inlay = "lit",
    FHole = "lit",
    RimTrim = "lit",
    Band = "silver",
    BassHoop = "silver",
    SnareHoop = "silver",
    RackTomHoop = "silver",
    FloorTomHoop = "silver",
    QuintoRim = "silver",
    TumbaRim = "silver",
    Rim = "silver",
    Pearl = "silver",
    PalmPearl = "silver",
    Mouthpiece = "dark",
    Reed = "dark",
    Pad = "dark",
    Bore = "dark",
    Logo = "skip"
};
u1.Own = {
    Trumpet = {
        BellBow = "gem",
        BellPipe = "gem",
        Leadpipe = "gem",
        TuningSlide = "gem",
        SlideReturn = "gem",
        ThirdSlide = "gem",
        FirstSlide = "gem",
        SecondSlide = "gem",
        ValveCasing = "silver",
        Mouthpiece = "silver",
        ValveButton = "silver"
    },
    Trombone = {
        BackTube = "gem",
        Gooseneck = "gem",
        OuterSlide = "gem",
        SlideCrook = "gem",
        TuningSlide = "gem",
        Mouthpiece = "silver",
        Counterweight = "silver"
    },
    BassTrombone = {
        BackTube = "gem",
        Gooseneck = "gem",
        OuterSlide = "gem",
        SlideCrook = "gem",
        TuningSlide = "gem",
        FLoop = "gem",
        RotorCase = "lit",
        Mouthpiece = "silver",
        Counterweight = "silver"
    },
    Flute = {
        Crown = "gem",
        HeadJoint = "gem",
        Foot = "gem",
        Ring = "lit",
        LipPlate = "silver"
    },
    Clarinet = {
        Barrel = "gem",
        UpperJoint = "gem",
        LowerJoint = "gem",
        Ring = "lit"
    },
    Piano = {
        CaseFront = "gem",
        CaseMid = "gem",
        CaseTail = "gem",
        Bentside = "gem",
        Cheek = "gem",
        Leg = "gem",
        LidFront = "dark",
        LidMid = "dark",
        LidTail = "dark",
        KeyBed = "dark",
        Fallboard = "dark",
        BlackKey = "dark",
        PedalBox = "dark",
        WhiteKeys = "pale",
        LidStick = "silver",
        Lyre = "silver",
        Plate = "silver",
        StringBand = "lit"
    },
    Drums = {
        BassDrum = "gem",
        RackTom = "gem",
        FloorTom = "gem",
        Snare = "gem",
        Crash = "gem",
        Ride = "gem",
        HiHatTop = "gem",
        HiHatBottom = "gem",
        Stick = "silver",
        ThroneSeat = "dark"
    },
    UprightBass = {
        TopLower = "gem",
        TopUpper = "gem",
        TopWaist = "gem",
        Shoulder = "gem",
        Pegbox = "gem",
        Scroll = "gem",
        LowerBout = "dark",
        UpperBout = "dark",
        Waist = "dark",
        Neck = "dark",
        Fingerboard = "dark",
        Bridge = "dark",
        Tailpiece = "silver",
        String = "silver"
    },
    JazzGuitar = {
        TopLower = "gem",
        TopUpper = "gem",
        TopWaist = "gem",
        BodyLower = "gem",
        BodyUpper = "gem",
        BodyWaist = "gem",
        Headstock = "gem",
        Neck = "dark",
        Fretboard = "dark",
        Pickguard = "dark",
        Pickup = "dark",
        Bridge = "dark",
        String = "silver"
    },
    ElectricBass = {
        BodyLower = "gem",
        BodyUpper = "gem",
        Horn = "gem",
        Headstock = "gem",
        Neck = "dark",
        Fretboard = "dark",
        Pickguard = "dark",
        Pickup = "silver",
        String = "silver"
    },
    Vibraphone = {
        Bar = "gem",
        Resonator = "gem",
        MalletHead = "gem",
        Accidental = "silver",
        Badge = "silver",
        RailFront = "silver",
        Mallet = "silver",
        FrameTrim = "dark",
        BarCord = "dark",
        EndFrame = "dark",
        DamperFrame = "dark",
        Foot = "dark",
        Motor = "dark",
        RailBack = "dark",
        RailMid = "dark",
        ResonatorRail = "dark",
        Stretcher = "dark"
    },
    Congas = {
        Quinto = "gem",
        Tumba = "gem"
    },
    Bongos = {
        Shell = "gem",
        Bridge = "dark"
    },
    Tambourine = {
        Hoop = "gem",
        Jingle = "silver"
    },
    Shaker = {
        End = "dark"
    },
    Cowbell = {
        Beater = "silver",
        HandleGrip = "dark"
    },
    Claves = {
        Clave = "gem"
    },
    Cabasa = {
        Core = "gem",
        HandleWood = "gem",
        Beads = "silver"
    },
    Maracas = {
        Gourd = "gem",
        HandleWood = "dark"
    },
    Triangle = {
        Rod = "gem",
        Holder = "silver",
        Beater = "silver",
        BeaterGrip = "dark",
        Cord = "dark"
    },
    Woodblock = {
        Block = "gem",
        Slot = "dark",
        MalletHead = "dark",
        Mallet = "silver"
    }
};
u1.Own.Brushes = table.clone(u1.Own.Drums);
local Brushes = u1.Own.Brushes;
u1.Own.Brushes.BrushHandle = "gem";
Brushes.BrushWires = "silver";
u1.Soft = { "Rubber", "Grip", "Cord", "Belt", "Wheel", "Strap", "Bumper", "Knob" };

function u1.SurfaceOf(p11: string?, p12: string) -- Line: 140
    -- upvalues: u1 (copy)
    if p11 then
        p11 = u1.Own[p11];
    end;

    local v13 = p11 and p11[p12] or u1.Any[p12];

    if v13 then
        return v13;
    end;

    for _, v in u1.Soft do
        if string.find(p12, v, 1, true) then
            return "dark";
        end;
    end;

    return string.sub(p12, -4) == "Head" and "dark" or "silver";
end;

function u1.VariantOf(p14: string, p15: string?) -- Line: 158
    -- upvalues: u1 (copy)
    if p15 and u1.Big[p15] then
        return p14 .. "Big";
    end;

    if p15 and u1.Small[p15] then
        return p14 .. "Small";
    end;

    return p14;
end;

function u1.Ready(p16: any, p17: function) -- Line: 168
    if type(p16) ~= "string" or p16 == "" then
        return false;
    end;

    local v18;

    if p17(p16) == nil or p17(p16 .. "Big") == nil then
        v18 = false;
    else
        v18 = p17(p16 .. "Small") ~= nil;
    end;

    return v18;
end;

return u1;