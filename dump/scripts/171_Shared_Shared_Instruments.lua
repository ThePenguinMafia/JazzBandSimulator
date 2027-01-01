-- Decompiled with Potassium's decompiler.

local Config = require(script.Parent.Config);
local u1 = {};

local function pitched(p2: string, p3: string, p4: string, p5: number, p6: number, p7: number, p8: boolean, p9: number, p10: string, p11: string, p12) -- Line: 27
    -- upvalues: u1 (copy)
    u1[p2] = {
        Kit = false,
        Id = p2,
        Name = p3,
        Sample = p4,
        Range = { p5, p6 },
        Written = p7,
        Mono = p8,
        ImprovCenter = p9,
        Family = p10,
        Model = p11,
        Color = p12
    };
end;

local function kit(p13: string, p14: string, p15: string, p16: string, p17: string, p18: table, p19) -- Line: 35
    -- upvalues: u1 (copy)
    u1[p13] = {
        Kit = true,
        Written = 0,
        Mono = false,
        ImprovCenter = 0,
        Id = p13,
        Name = p14,
        Sample = p15,
        Range = { 0, 0 },
        Family = p16,
        Model = p17,
        Lanes8 = p18,
        Color = p19
    };
end;

local Color3_fromRGB_ret = Color3.fromRGB(201, 164, 92);
local Color3_fromRGB_ret2 = Color3.fromRGB(196, 200, 206);
local Color3_fromRGB_ret3 = Color3.fromRGB(122, 74, 44);
local Color3_fromRGB_ret4 = Color3.fromRGB(26, 24, 26);
pitched("AltoSax", "Alto Saxophone", "AltoSax", 49, 80, 9, true, 61, "Alto Saxophone", "AltoSax", Color3_fromRGB_ret);
pitched("TenorSax", "Tenor Saxophone", "TenorSax", 44, 75, 14, true, 54, "Tenor Saxophone", "TenorSax", Color3_fromRGB_ret);
pitched("BariSax", "Baritone Saxophone", "BariSax", 36, 68, 21, true, 45, "Baritone Saxophone", "BariSax", Color3_fromRGB_ret);
pitched("Trumpet", "Trumpet", "Trumpet", 52, 84, 2, true, 63, "Trumpet", "Trumpet", Color3_fromRGB_ret);
pitched("Trombone", "Trombone", "Trombone", 40, 74, 0, true, 51, "Trombone", "Trombone", Color3_fromRGB_ret);
pitched("BassTrombone", "Bass Trombone", "BassTrombone", 34, 67, 0, true, 44, "Trombone", "BassTrombone", Color3_fromRGB_ret);
pitched("Piano", "Grand Piano", "Piano", 33, 96, 0, false, 62, "Piano", "GrandPiano", Color3_fromRGB_ret4);
pitched("EPiano", "Electric Piano", "EPiano", 33, 96, 0, false, 62, "Piano", "GrandPiano", Color3.fromRGB(150, 40, 44));
pitched("Organ", "Jazz Organ", "Organ", 36, 96, 0, false, 62, "Piano", "GrandPiano", Color3.fromRGB(122, 74, 44));
pitched("Accordion", "Accordion", "Accordion", 48, 92, 0, false, 62, "Piano", "GrandPiano", Color3.fromRGB(150, 40, 44));
pitched("UprightBass", "Upright Bass", "UprightBass", 28, 60, 12, true, 38, "Bass", "UprightBass", Color3_fromRGB_ret3);
pitched("ElectricBass", "Electric Bass", "ElectricBass", 28, 60, 12, true, 40, "Bass", "ElectricBass", Color3.fromRGB(150, 40, 44));
pitched("JazzGuitar", "Jazz Guitar", "JazzGuitar", 40, 76, 12, false, 55, "Guitar", "JazzGuitar", Color3.fromRGB(176, 104, 52));
pitched("Vibraphone", "Vibraphone", "Vibraphone", 53, 89, 0, false, 66, "Accessory", "Vibraphone", Color3_fromRGB_ret2);
pitched("Clarinet", "Clarinet", "Clarinet", 50, 86, 2, true, 63, "Accessory", "Clarinet", Color3_fromRGB_ret4);
pitched("Flute", "Flute", "Flute", 60, 96, 0, true, 72, "Accessory", "Flute", Color3_fromRGB_ret2);
kit("Drums", "Drum Kit", "Drums", "Drums", "DrumKit", { {
        Hit = "Kick"
    }, {
        Hit = "Snare"
    }, {
        Hit = "HatClosed"
    }, {
        Hit = "HatOpen"
    }, {
        Hit = "Ride"
    }, {
        Hit = "TomHigh"
    }, {
        Hit = "TomFloor"
    }, {
        Hit = "Crash"
    } }, Color3.fromRGB(150, 30, 40));
kit("Brushes", "Drum Kit (Brushes)", "Drums", "Drums", "DrumKit", { {
        Hit = "Kick"
    }, {
        Hit = "BrushTap"
    }, {
        Hit = "BrushSweep"
    }, {
        Hit = "HatPedal"
    }, {
        Hit = "Ride",
        Vol = 0.7
    }, {
        Hit = "TomHigh",
        Vol = 0.7
    }, {
        Hit = "TomFloor",
        Vol = 0.7
    }, {
        Hit = "Crash",
        Vol = 0.6
    } }, Color3.fromRGB(150, 30, 40));
kit("Congas", "Congas", "LatinPerc", "Accessory", "Congas", { {
        Hit = "CongaLow"
    }, {
        Hit = "CongaHigh"
    }, {
        Hit = "CongaSlap"
    }, {
        Hit = "BongoLow"
    }, {
        Hit = "BongoHigh"
    }, {
        Hit = "Cowbell"
    }, {
        Hit = "Claves"
    }, {
        Hit = "Shaker"
    } }, Color3_fromRGB_ret3);
kit("Bongos", "Bongos", "LatinPerc", "Accessory", "Bongos", { {
        Hit = "BongoLow"
    }, {
        Hit = "BongoHigh"
    }, {
        Hit = "BongoLow",
        Speed = 0.94
    }, {
        Hit = "BongoHigh",
        Speed = 1.06
    }, {
        Hit = "CongaHigh"
    }, {
        Hit = "Cowbell"
    }, {
        Hit = "Claves"
    }, {
        Hit = "Woodblock"
    } }, Color3_fromRGB_ret3);
kit("Tambourine", "Tambourine", "LatinPerc", "Accessory", "Tambourine", { {
        Hit = "Tambourine",
        Vol = 0.55
    }, {
        Hit = "Tambourine"
    }, {
        Hit = "Tambourine",
        Speed = 1.08
    }, {
        Hit = "Shaker"
    }, {
        Hit = "Tambourine",
        Speed = 0.92
    }, {
        Hit = "Cabasa"
    }, {
        Hit = "Triangle",
        Vol = 0.6
    }, {
        Hit = "Claves"
    } }, Color3_fromRGB_ret);
kit("Shaker", "Shaker", "LatinPerc", "Accessory", "Shaker", { {
        Hit = "Shaker",
        Vol = 0.5
    }, {
        Hit = "Shaker"
    }, {
        Hit = "Maracas"
    }, {
        Hit = "Cabasa"
    }, {
        Hit = "Shaker",
        Speed = 1.15
    }, {
        Hit = "Tambourine",
        Vol = 0.6
    }, {
        Hit = "Claves"
    }, {
        Hit = "Triangle",
        Vol = 0.5
    } }, Color3_fromRGB_ret3);
kit("Cowbell", "Cowbell", "LatinPerc", "Accessory", "Cowbell", { {
        Hit = "Cowbell",
        Vol = 0.6
    }, {
        Hit = "Cowbell"
    }, {
        Hit = "Cowbell",
        Speed = 1.12
    }, {
        Hit = "Cowbell",
        Speed = 0.9
    }, {
        Hit = "Claves"
    }, {
        Hit = "Woodblock"
    }, {
        Hit = "CongaHigh"
    }, {
        Hit = "CongaLow"
    } }, Color3_fromRGB_ret2);
kit("Claves", "Claves", "LatinPerc", "Accessory", "Claves", { {
        Hit = "Claves",
        Vol = 0.6
    }, {
        Hit = "Claves"
    }, {
        Hit = "Claves",
        Speed = 1.1
    }, {
        Hit = "Woodblock"
    }, {
        Hit = "Woodblock",
        Speed = 1.2
    }, {
        Hit = "Cowbell"
    }, {
        Hit = "Shaker"
    }, {
        Hit = "CongaSlap"
    } }, Color3_fromRGB_ret3);
kit("Cabasa", "Cabasa", "LatinPerc", "Accessory", "Shaker", { {
        Hit = "Cabasa",
        Vol = 0.5
    }, {
        Hit = "Cabasa"
    }, {
        Hit = "Shaker"
    }, {
        Hit = "Maracas"
    }, {
        Hit = "Cabasa",
        Speed = 1.15
    }, {
        Hit = "Claves"
    }, {
        Hit = "Tambourine",
        Vol = 0.6
    }, {
        Hit = "Triangle",
        Vol = 0.5
    } }, Color3_fromRGB_ret3);
kit("Maracas", "Maracas", "LatinPerc", "Accessory", "Shaker", { {
        Hit = "Maracas",
        Vol = 0.5
    }, {
        Hit = "Maracas"
    }, {
        Hit = "Shaker"
    }, {
        Hit = "Cabasa"
    }, {
        Hit = "Maracas",
        Speed = 1.15
    }, {
        Hit = "Claves"
    }, {
        Hit = "Cowbell"
    }, {
        Hit = "Woodblock"
    } }, Color3_fromRGB_ret3);
kit("Triangle", "Triangle", "LatinPerc", "Accessory", "Triangle", { {
        Hit = "Triangle",
        Vol = 0.4
    }, {
        Hit = "Triangle"
    }, {
        Hit = "Triangle",
        Speed = 1.06
    }, {
        Hit = "Triangle",
        Speed = 0.94
    }, {
        Hit = "Shaker"
    }, {
        Hit = "Claves"
    }, {
        Hit = "Tambourine",
        Vol = 0.5
    }, {
        Hit = "Cowbell",
        Vol = 0.6
    } }, Color3_fromRGB_ret2);
kit("Woodblock", "Woodblock", "LatinPerc", "Accessory", "Woodblock", { {
        Hit = "Woodblock",
        Vol = 0.6
    }, {
        Hit = "Woodblock"
    }, {
        Hit = "Woodblock",
        Speed = 1.2
    }, {
        Hit = "Woodblock",
        Speed = 0.85
    }, {
        Hit = "Claves"
    }, {
        Hit = "Cowbell"
    }, {
        Hit = "Sticks"
    }, {
        Hit = "CongaSlap"
    } }, Color3_fromRGB_ret3);
u1.Cowbell.SoloHits = { "Cowbell" };
u1.Congas.SoloHits = { "CongaLow", "CongaHigh" };
u1.Bongos.SoloHits = { "BongoLow", "BongoHigh" };
u1.Claves.SoloHits = { "Claves" };
u1.Woodblock.SoloHits = { "Woodblock" };
u1.Triangle.SoloHits = { "Triangle" };
u1.Cabasa.SoloHits = { "Cabasa" };
u1.Maracas.SoloHits = { "Maracas" };

return {
    All = u1,

    SoloStrayHit = function(p20: table, p21: number) -- Line: 141, Name: SoloStrayHit
        local SoloHits = p20.SoloHits;

        if SoloHits and #SoloHits ~= 0 then
            return SoloHits[(math.floor(p21) - 1) % #SoloHits + 1];
        end;

        return nil;
    end,

    Get = function(p22: string) -- Line: 149, Name: Get
        -- upvalues: u1 (copy)
        local v23 = u1[p22];
        local v24 = "Unknown instrument " .. tostring(p22);
        assert(v23, v24);

        return v23;
    end,

    Fit = function(p25: table, p26: number) -- Line: 156, Name: Fit
        local v27 = p25.Range[1];

        while p26 < v27 do
            p26 = p26 + 12;
        end;

        while p25.Range[2] < p26 do
            p26 = p26 - 12;
        end;

        if p26 >= v27 then
            v27 = p26;
        end;

        return v27;
    end,

    ImprovPoly = function(p28: table) -- Line: 175, Name: ImprovPoly
        local v29;

        if p28.Family == "Drums" then
            v29 = true;
        else
            v29 = not p28.Kit and not p28.Mono;
        end;

        return v29;
    end,

    OctaveFit = function(p30: table, p31: number, p32: number?) -- Line: 181, Name: OctaveFit
        -- upvalues: Config (copy)
        if p30.Kit or (not p32 or p32 == 0) then
            return p31;
        end;

        local v33 = Config.Improv.OctaveSlack or 2;
        local v34 = p31 + 12 * p32;

        if v34 < p30.Range[1] - v33 or p30.Range[2] + v33 < v34 then
            return p31;
        end;

        return v34;
    end
};