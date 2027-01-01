-- Decompiled with Potassium's decompiler.

local TempoMap = require(script.Parent.MusicTheory.TempoMap);
local RunService = game:GetService("RunService");
local Config = require(script.Parent.Config);
local u1 = {};

local function add(p2) -- Line: 82
    -- upvalues: u1 (copy)
    table.insert(u1, p2);
end;

local u3 = {
    GOLD = Color3.fromRGB(201, 164, 92),
    BURG = Color3.fromRGB(88, 28, 43),
    EMER = Color3.fromRGB(36, 70, 61),
    NAVY = Color3.fromRGB(24, 34, 64),
    PLUM = Color3.fromRGB(70, 32, 80),
    AMBER = Color3.fromRGB(242, 182, 109),
    TEAL = Color3.fromRGB(30, 92, 100),
    ROSE = Color3.fromRGB(176, 84, 96)
};

local function featuredOf(p4) -- Line: 96
    local DuetFor = p4.DuetFor;

    return p4.EncoreFor == nil and (type(DuetFor) == "table" and type(DuetFor.Chairs) == "table") and {
        Chair = DuetFor.Chairs[1],
        Partner = DuetFor.Chairs[2],
        Band = DuetFor.Band,
        Entry = DuetFor.Entry
    } or p4.EncoreFor;
end;

local function imported(p5: any, p6: string) -- Line: 104
    -- upvalues: featuredOf (copy), u3 (copy), u1 (copy)
    local Meta = p5.Meta;
    local table_clone_ret = table.clone(p5.Rights);
    table_clone_ret.Title = Meta.Title;
    local v7 = {
        Source = "Midi",
        Id = p5.Id,
        Title = Meta.Title,
        Genre = Meta.Genre,
        Feel = Meta.Feel,
        BPM = p5.BPM,
        Meter = p5.Meter,
        Key = p5.Key,
        Data = p5,
        Swing = Meta.Swing,
        Status = p6,
        Sections = {},
        Form = Meta.Form or {},
        TempoMap = p5.TempoMap,
        EncoreFor = featuredOf(p5),
        ChartPulse = p5.ChartPulse,
        ScaleByKind = Meta.ScaleByKind,
        Variants = Meta.Variants or {},
        Featured = Meta.Featured,
        Difficulty = Meta.Difficulty,
        Character = Meta.Character,
        Seed = Meta.Seed,
        Blurb = Meta.Blurb,
        Mix = Meta.Mix,
        Season = Meta.Season
    };
    local v8 = {};
    v8[1], v8[2] = u3[Meta.Art and Meta.Art[1]] or u3.NAVY, u3[Meta.Art and Meta.Art[2]] or u3.GOLD;
    v7.Art = v8;
    v7.Rights = table_clone_ret;
    table.insert(u1, v7);
end;

imported(require(script.Parent.SongData.InTheMood), "Active");
imported(require(script.Parent.SongData.FlyMeToTheMoon), "Active");
imported(require(script.Parent.SongData.LullabyOfBirdland), "Active");
imported(require(script.Parent.SongData.BeyondTheSea), "Active");
imported(require(script.Parent.SongData.FavoriteThings), "Active");
imported(require(script.Parent.SongData.Caravan), "Active");
imported(require(script.Parent.SongData.SunnySide), "Active");
imported(require(script.Parent.SongData.JumpUpSuperStar), "Active");
imported(require(script.Parent.SongData.Rush), "Active");
imported(require(script.Parent.SongData.SaudadeVemCorrendo), "Active");
imported(require(script.Parent.SongData.Misty), "Active");
imported(require(script.Parent.SongData.NightInTunisia), "Active");
imported(require(script.Parent.SongData.NewYorkNewYork), "Active");
imported(require(script.Parent.SongData.NicasDream), "Active");
imported(require(script.Parent.SongData.ImStillStanding), "Active");
imported(require(script.Parent.SongData.IsntSheLovely), "Active");
imported(require(script.Parent.SongData.DontGetAroundMuchAnymore), "Active");
imported(require(script.Parent.SongData.FromTheStart), "Active");
imported(require(script.Parent.SongData.CoconutMall), "Active");
imported(require(script.Parent.SongData.MoonlightSerenade), "Active");
imported(require(script.Parent.SongData.Malaguena), "Active");
imported(require(script.Parent.SongData.HitTheRoadJack), "Active");
imported(require(script.Parent.SongData.FeelinGood), "Active");
imported(require(script.Parent.SongData.SmoothOperator), "Active");
imported(require(script.Parent.SongData.Copacabana), "Active");
imported(require(script.Parent.SongData.Tank), "Active");
imported(require(script.Parent.SongData.GiantSteps), "Active");
imported(require(script.Parent.SongData.Whiplash), "Active");
imported(require(script.Parent.SongData.GirlFromIpanema), "Active");
imported(require(script.Parent.SongData.September), "Active");
imported(require(script.Parent.SongData.TakeTheATrain), "Active");
imported(require(script.Parent.SongData.Spain), "Active");
imported(require(script.Parent.SongData.FunkyChaCha), "Active");
imported(require(script.Parent.SongData.KJazz), "Active");
imported(require(script.Parent.SongData.Wave), "Active");
imported(require(script.Parent.SongData.ChicksPain), "Active");
imported(require(script.Parent.SongData.DealWithTheDevil), "Active");
imported(require(script.Parent.SongData.OneNoteSamba), "Active");
imported(require(script.Parent.SongData.CarnivalKerfuffle), "Active");
imported(require(script.Parent.SongData.FallingBehind), "Active");
imported(require(script.Parent.SongData.BlackOrpheus), "Active");
imported(require(script.Parent.SongData.BloodyStream), "Active");
imported(require(script.Parent.SongData.JerseyBounce), "Active");
imported(require(script.Parent.SongData.FlydayChinatown), "Active");
imported(require(script.Parent.SongData.BlackSuedeShoes), "Active");
imported(require(script.Parent.SongData.LuigisMansion), "Active");
imported(require(script.Parent.SongData.DelfinoPlaza), "Active");
imported(require(script.Parent.SongData.BoogieBumper), "Active");
imported(require(script.Parent.SongData.Suavemente), "Active");
imported(require(script.Parent.SongData.DirtyBullet), "Active");
imported(require(script.Parent.SongData.SingSingSing), "Active");
imported(require(script.Parent.SongData.OyeComoVa), "Active");
imported(require(script.Parent.SongData.EverybodyWantsToBeACat), "Active");
imported(require(script.Parent.SongData.IlVentoDoro), "Active");
imported(require(script.Parent.SongData.TheJazzPolice), "Active");
imported(require(script.Parent.SongData.BluesAndTheAbscessedTooth), "Active");
imported(require(script.Parent.SongData.SuppaDuppa), "Active");
imported(require(script.Parent.SongData.RecordaMe), "Active");
imported(require(script.Parent.SongData.StrasbourgStDenis), "Active");
imported(require(script.Parent.SongData.CountBubba), "Active");
imported(require(script.Parent.SongData.LaMurga), "Active");
imported(require(script.Parent.SongData.ItCouldHappenToYou), "Active");
imported(require(script.Parent.SongData.WateryGraves), "Active");
imported(require(script.Parent.SongData.DeathByGlamour), "Active");
imported(require(script.Parent.SongData.SongOfStorms), "Active");
imported(require(script.Parent.SongData.FiveNights), "Active");
imported(require(script.Parent.SongData.SambaTemperado), "Active");
imported(require(script.Parent.SongData.LaFiesta), "Active");
imported(require(script.Parent.SongData.ToadsFactory), "Active");
imported(require(script.Parent.SongData.TrofeoDeBolos), "Active");
imported(require(script.Parent.SongData.Chameleon), "Active");
imported(require(script.Parent.SongData.VirtualInsanity), "Active");
imported(require(script.Parent.SongData.SirDuke), "Active");
imported(require(script.Parent.SongData.Dazzling), "Active");
imported(require(script.Parent.SongData.HaveYourselfAMerryLittleChristmas), "Active");
imported(require(script.Parent.SongData.ChristmasTimeIsHere), "Active");
imported(require(script.Parent.SongData.TheChristmasSong), "Active");
imported(require(script.Parent.SongData.OTannenbaum), "Active");
imported(require(script.Parent.SongData.Skating), "Active");
imported(require(script.Parent.SongData.ElMatador), "Active");
imported(require(script.Parent.SongData.YoureAMeanOne), "Active");
imported(require(script.Parent.SongData.BloxyTheSnowman), "Active");
imported(require(script.Parent.SongData.RubloxTheRedNosedReindeer), "Active");
imported(require(script.Parent.SongData.WildSide), "Active");
imported(require(script.Parent.SongData.SenorBurns), "Active");
imported(require(script.Parent.SongData.Studiopolis), "Active");
imported(require(script.Parent.SongData.RudeBuster), "Active");
imported(require(script.Parent.SongData.StompinAtTheSavoy), "Active");
imported(require(script.Parent.SongData.Sandu), "Active");
imported(require(script.Parent.SongData.Dummy), "Active");
imported(require(script.Parent.SongData.Megalovania), "Active");
imported(require(script.Parent.SongData.LifesIncredibleAgain), "Active");
imported(require(script.Parent.SongData.WiiShop), "Active");
imported(require(script.Parent.SongData.SambaDeLaNoche), "Active");
imported(require(script.Parent.SongData.DuenaDelSwing), "Active");
imported(require(script.Parent.SongData.AllTheThingsYouAre), "Active");
imported(require(script.Parent.SongData.EasyLover), "Active");
imported(require(script.Parent.SongData.NewDonkCity), "Active");
imported(require(script.Parent.SongData.Birdland), "Active");
imported(require(script.Parent.SongData.BigJohnsSpecial), "Active");
imported(require(script.Parent.SongData.MuevaLosHuesos), "Active");
imported(require(script.Parent.SongData.MariosSalsa), "Active");
imported(require(script.Parent.SongData.OhQueSera), "Active");
imported(require(script.Parent.SongData.MapleLeafRag), "Active");
imported(require(script.Parent.SongData.KassTheme), "Active");
imported(require(script.Parent.SongData.GrandCentral), "Active");
imported(require(script.Parent.SongData.BobOmbBattlefield), "Active");
imported(require(script.Parent.SongData.CryMeARiver), "Active");
imported(require(script.Parent.SongData.Daahoud), "Active");
imported(require(script.Parent.SongData.StayWithMe), "Active");
imported(require(script.Parent.SongData.ItsBeenALongLongTime), "Active");
imported(require(script.Parent.SongData.DatDere), "Active");
imported(require(script.Parent.SongData.TakeFive), "Encore");
imported(require(script.Parent.SongData.WorkSong), "Encore");
imported(require(script.Parent.SongData.StLouisBlues), "Encore");
imported(require(script.Parent.SongData.PinkPanther), "Encore");
imported(require(script.Parent.SongData.RhapsodyInBlue), "Encore");
imported(require(script.Parent.SongData.HermansHabit), "Encore");
imported(require(script.Parent.SongData.MyWay), "Encore");
imported(require(script.Parent.SongData.EarlySummer), "Encore");
imported(require(script.Parent.SongData.Moanin), "Encore");
imported(require(script.Parent.SongData.CarelessWhisper), "Encore");
imported(require(script.Parent.SongData.JustTheTwoOfUs), "Encore");
imported(require(script.Parent.SongData.FukashigiNoCarte), "Encore");
imported(require(script.Parent.SongData.CantTakeMyEyesOffYou), "Encore");
imported(require(script.Parent.SongData.Archimedes), "Encore");
imported(require(script.Parent.SongData.FromTheStartEncore), "Encore");
imported(require(script.Parent.SongData.GerudoValley), "Encore");
imported(require(script.Parent.SongData.BakaMitai), "Encore");
imported(require(script.Parent.SongData.Madwoman), "Encore");
imported(require(script.Parent.SongData.Valentine), "Encore");
imported(require(script.Parent.SongData.MerryGoRoundOfLife), "Duet");
imported(require(script.Parent.SongData.TillThereWasYou), "Duet");
imported(require(script.Parent.SongData.InASentimentalMood), "Duet");
imported(require(script.Parent.SongData.ChicksPainDuet), "Duet");
imported(require(script.Parent.SongData.WindmillIsle), "Duet");
imported(require(script.Parent.SongData.MasQueNada), "Duet");
imported(require(script.Parent.SongData.BloodyStreamDuet), "Duet");
imported(require(script.Parent.SongData.SomethinStupid), "Duet");
local Color3_fromRGB_ret = Color3.fromRGB(201, 164, 92);
local Color3_fromRGB_ret2 = Color3.fromRGB(88, 28, 43);
local Color3_fromRGB_ret3 = Color3.fromRGB(36, 70, 61);
local Color3_fromRGB_ret4 = Color3.fromRGB(24, 34, 64);
local Color3_fromRGB_ret5 = Color3.fromRGB(70, 32, 80);
local Color3_fromRGB_ret6 = Color3.fromRGB(242, 182, 109);
local Color3_fromRGB_ret7 = Color3.fromRGB(30, 92, 100);
local Color3_fromRGB_ret8 = Color3.fromRGB(176, 84, 96);
table.insert(u1, {
    Id = "MidnightOnFifth",
    Title = "Midnight on Fifth",
    Genre = "Big Band Swing",
    Feel = "Swing",
    BPM = 145,
    Meter = 4,
    Key = "Bb",
    Difficulty = 3,
    Seed = 1101,
    Blurb = "A midtempo swinger built on a riff the saxes pass to the brass.",
    Sections = {
        A = "Bb6 G7 | Cm7 F7 | Dm7 G7 | Cm7 F7 | Fm7 Bb7 | Ebmaj7 Ab7 | Dm7 G7 | Cm7 F7",
        A2 = "Bb6 G7 | Cm7 F7 | Dm7 G7 | Cm7 F7 | Fm7 Bb7 | Ebmaj7 Ab7 | Cm7 F7 | Bb6",
        B = "Fm7 | Bb7 | Ebmaj7 | Eb6 | Am7b5 | D7alt | Gm7 C7 | Cm7 F7"
    },
    Form = { "A", "A2", "B", "A2" },
    Variants = {
        TROMBONE_4 = "BassTrombone",
        BASS = "UprightBass",
        GUITAR = "JazzGuitar",
        DRUMS = "Drums"
    },
    Featured = { "TENOR_1", "TRUMPET_2", "ALTO_LEAD" },
    Character = {
        Riff = 0.7,
        Density = 0.55,
        Sync = 0.6
    },
    Art = { Color3_fromRGB_ret4, Color3_fromRGB_ret }
});
table.insert(u1, {
    Id = "BrassAfterDark",
    Title = "Brass After Dark",
    Genre = "Big Band",
    Feel = "Swing",
    BPM = 170,
    Meter = 4,
    Key = "Fm",
    Difficulty = 4,
    Seed = 1202,
    Blurb = "A dark minor stomper where the trombones growl and the trumpets scream.",
    Sections = {
        A = "Fm7 | Fm7 | Bbm7 | Bbm7 | Gm7b5 | C7alt | Fm7 | Gm7b5 C7alt",
        A2 = "Fm7 | Fm7 | Bbm7 | Bbm7 | Gm7b5 | C7alt | Fm7 | Fm7",
        B = "Abmaj7 | Abmaj7 | Dbmaj7 | Dbmaj7 | Bbm7 | Eb7 | Abmaj7 | Gm7b5 C7alt"
    },
    Form = { "A", "A2", "B", "A2" },
    Variants = {
        TROMBONE_4 = "BassTrombone",
        BASS = "UprightBass",
        ACCESSORY = "Bongos",
        DRUMS = "Drums"
    },
    Featured = { "TRUMPET_1", "TROMBONE_1", "BARI_1" },
    Character = {
        Riff = 0.8,
        Density = 0.6,
        Sync = 0.75
    },
    Art = { Color3_fromRGB_ret2, Color3_fromRGB_ret6 }
});
table.insert(u1, {
    Id = "BlueStreetShuffle",
    Title = "Blue Street Shuffle",
    Genre = "Blues",
    Feel = "Shuffle",
    BPM = 110,
    Meter = 4,
    Key = "F",
    Difficulty = 2,
    Seed = 1303,
    Blurb = "A greasy twelve-bar shuffle. Perfect for your first solo.",
    Sections = {
        A = "F7 | Bb7 | F7 | Cm7 F7 | Bb7 | Bdim7 | F7 | D7 | Gm7 | C7 | F7 D7 | Gm7 C7"
    },
    Form = { "A" },
    ScaleByKind = {
        dom = "Blues"
    },
    Lanes = { {
            Section = "A",
            Bar = 6,
            Lanes = { "B", "D", "F", "Ab", "B", "D", "F", "Ab" }
        }, {
            Chord = "D7",
            Lanes = { "D", "E", "F#", "A", "B", "C", "D", "F#" }
        } },
    Variants = {
        TROMBONE_4 = "Trombone",
        BASS = "UprightBass",
        GUITAR = "JazzGuitar",
        DRUMS = "Drums"
    },
    Featured = { "TENOR_2", "TROMBONE_2", "PIANO" },
    Character = {
        Riff = 0.9,
        Density = 0.4,
        Sync = 0.5
    },
    Art = { Color3_fromRGB_ret7, Color3_fromRGB_ret6 }
});
table.insert(u1, {
    Id = "BrooklynBounce",
    Title = "Brooklyn Bounce",
    Genre = "Bebop",
    Feel = "Bebop",
    BPM = 200,
    Meter = 4,
    Key = "Bb",
    Difficulty = 5,
    Seed = 1404,
    Blurb = "Fast rhythm changes. Bring your fingers.",
    Sections = {
        A = "Bb6 G7 | Cm7 F7 | Dm7 Db7 | Cm7 F7 | Fm7 Bb7 | Eb7 Edim7 | Dm7 G7 | Cm7 F7",
        A2 = "Bb6 G7 | Cm7 F7 | Dm7 Db7 | Cm7 F7 | Fm7 Bb7 | Eb7 Edim7 | Cm7 F7 | Bb6",
        B = "D7 | D7 | G7 | G7 | C7 | C7 | F7 | F7"
    },
    Form = { "A", "A2", "B", "A2" },
    ScaleByKind = {
        dom = "BebopDominant"
    },
    Variants = {
        TROMBONE_4 = "Trombone",
        BASS = "UprightBass",
        GUITAR = "JazzGuitar",
        DRUMS = "Drums"
    },
    Featured = { "ALTO_2", "TRUMPET_2", "DRUMS" },
    Character = {
        Riff = 0.35,
        Density = 0.85,
        Sync = 0.6
    },
    Art = { Color3_fromRGB_ret5, Color3_fromRGB_ret }
});
table.insert(u1, {
    Id = "VelvetRain",
    Title = "Velvet Rain",
    Genre = "Smooth Jazz",
    Feel = "Smooth",
    BPM = 82,
    Meter = 4,
    Key = "Eb",
    Difficulty = 2,
    Seed = 1505,
    Blurb = "A late-night groove for long notes and soft light.",
    Sections = {
        A = "Ebmaj9 | Abmaj7 | Gm7 | Cm7 | Fm9 | Bb7sus | Ebmaj9 | Bb7sus",
        B = "Abmaj7 | Gm7 | Fm9 | Bb7sus | Gm7 | C7#9 | Fm9 | Bb7sus",
        C = "Abmaj7 | Gm7 C7 | Fm7 | Bb7sus | Ebmaj9 | Abmaj7#11 | Ebmaj9 | Ebmaj9"
    },
    Form = { "A", "B", "A", "C" },
    Variants = {
        TROMBONE_4 = "Trombone",
        BASS = "ElectricBass",
        ACCESSORY = "Vibraphone",
        DRUMS = "Drums"
    },
    Featured = { "ALTO_LEAD", "ACCESSORY", "TENOR_1" },
    Character = {
        Riff = 0.5,
        Density = 0.35,
        Sync = 0.55
    },
    Art = { Color3_fromRGB_ret4, Color3_fromRGB_ret8 }
});
table.insert(u1, {
    Id = "BourbonStreetStomp",
    Title = "Bourbon Street Stomp",
    Genre = "New Orleans",
    Feel = "TwoBeat",
    BPM = 130,
    Meter = 4,
    Key = "Bb",
    Difficulty = 2,
    Seed = 1606,
    Blurb = "Two-beat parade jazz with a clarinet up top.",
    Sections = {
        A = "Bb | Bb | F7 | F7 | F7 | F7 | Bb | Bb | Bb7 | Bb7 | Eb | Ebm6 | Bb F7 | Bb G7 | C7 F7 | Bb"
    },
    Form = { "A" },
    Variants = {
        TROMBONE_4 = "Trombone",
        BASS = "UprightBass",
        ACCESSORY = "Clarinet",
        DRUMS = "Drums"
    },
    Featured = { "ACCESSORY", "TROMBONE_1", "TRUMPET_1" },
    Character = {
        Riff = 0.6,
        Density = 0.5,
        Sync = 0.45
    },
    Art = { Color3_fromRGB_ret6, Color3_fromRGB_ret2 }
});
table.insert(u1, {
    Id = "GoldenHourGroove",
    Title = "Golden Hour Groove",
    Genre = "Jazz Fusion",
    Feel = "Fusion",
    BPM = 115,
    Meter = 4,
    Key = "Dm",
    Difficulty = 3,
    Seed = 1707,
    Blurb = "Sixteenth-note fusion with an electric bass that will not sit still.",
    Sections = {
        A = "Dm9 | Dm9 | Gm9 | Gm9 | Bbmaj7#11 | A7alt | Dm9 | Dm9",
        B = "Bbmaj7 | C7sus | Am7 | Dm9 | Gm9 | C7sus | Fmaj7 | A7alt"
    },
    Form = { "A", "A", "B", "A" },
    Variants = {
        TROMBONE_4 = "BassTrombone",
        BASS = "ElectricBass",
        ACCESSORY = "Shaker",
        DRUMS = "Drums"
    },
    Featured = { "BASS", "TENOR_1", "TRUMPET_3" },
    Character = {
        Riff = 0.75,
        Density = 0.6,
        Sync = 0.8
    },
    Art = { Color3_fromRGB_ret6, Color3_fromRGB_ret7 }
});
table.insert(u1, {
    Id = "SaxInTheCity",
    Title = "Sax in the City",
    Genre = "Hard Bop",
    Feel = "Swing",
    BPM = 160,
    Meter = 4,
    Key = "Cm",
    Difficulty = 3,
    Seed = 1808,
    Blurb = "A hard-bop minor blues for the whole sax section.",
    Sections = {
        A = "Cm7 | Fm7 | Cm7 | Cm7 | Fm7 | Fm7 | Cm7 | Cm7 | Abmaj7 | G7alt | Cm7 | Dm7b5 G7alt"
    },
    Form = { "A" },
    ScaleByKind = {
        min = "Dorian"
    },
    Variants = {
        TROMBONE_4 = "Trombone",
        BASS = "UprightBass",
        ACCESSORY = "Vibraphone",
        DRUMS = "Drums"
    },
    Featured = { "TENOR_1", "ALTO_3", "BARI_2" },
    Character = {
        Riff = 0.85,
        Density = 0.55,
        Sync = 0.7
    },
    Art = { Color3_fromRGB_ret2, Color3_fromRGB_ret }
});
table.insert(u1, {
    Id = "HavanaMoonlight",
    Title = "Havana Moonlight",
    Genre = "Latin Jazz",
    Feel = "Latin",
    BPM = 145,
    Meter = 4,
    Key = "Gm",
    Difficulty = 3,
    Seed = 1909,
    Blurb = "Montuno, clave and a trumpet line for the balcony.",
    Sections = {
        A = "Gm7 | C9 | Gm7 | C9 | Cm7 | F7 | Bbmaj7 | Am7b5 D7alt",
        A2 = "Gm7 | C9 | Gm7 | C9 | Cm7 | F7 | Bbmaj7 | Gm7",
        B = "Cm7 | F7 | Bbmaj7 | Ebmaj7 | Am7b5 | D7alt | Gm7 | Am7b5 D7alt"
    },
    Form = { "A", "A2", "B", "A2" },
    Variants = {
        TROMBONE_4 = "BassTrombone",
        BASS = "UprightBass",
        ACCESSORY = "Congas",
        DRUMS = "Drums"
    },
    Featured = { "ACCESSORY", "TRUMPET_1", "TROMBONE_3" },
    Character = {
        Riff = 0.7,
        Density = 0.55,
        Sync = 0.85
    },
    Art = { Color3_fromRGB_ret3, Color3_fromRGB_ret6 }
});
table.insert(u1, {
    Id = "OneMoreChorus",
    Title = "One More Chorus",
    Genre = "Swing",
    Feel = "Swing",
    BPM = 150,
    Meter = 4,
    Key = "G",
    Difficulty = 2,
    Seed = 2010,
    Blurb = "A happy swing tune that always wants another chorus. The band speeds up for the shout and slows into the last chord.",
    Sections = {
        A = "Gmaj7 Em7 | Am7 D7 | Bm7 E7 | Am7 D7 | Gmaj7 | G7 | Cmaj7 Cm6 | Am7 D7",
        A2 = "Gmaj7 Em7 | Am7 D7 | Bm7 E7 | Am7 D7 | Gmaj7 | G7 | Cmaj7 Cm6 | G6",
        B = "Am7 | D7 | Gmaj7 | Gmaj7 | Bm7b5 | E7b9 | Am7 | Am7 D7"
    },
    Form = { "A", "A2", "B", "A2" },
    Variants = {
        TROMBONE_4 = "Trombone",
        BASS = "UprightBass",
        GUITAR = "JazzGuitar",
        DRUMS = "Drums"
    },
    Featured = { "TRUMPET_4", "ALTO_LEAD", "TROMBONE_1" },
    Character = {
        Riff = 0.55,
        Density = 0.5,
        Sync = 0.5
    },
    TempoMap = { {
            At = "Shout",
            BPM = 162
        }, {
            At = "Ending",
            Beat = 4,
            BPM = 124,
            Ramp = 4
        } },
    Art = { Color3_fromRGB_ret7, Color3_fromRGB_ret }
});
table.insert(u1, {
    Id = "ThreeInTheMorning",
    Title = "Three in the Morning",
    Genre = "Cool Jazz",
    Feel = "Waltz",
    BPM = 85,
    Meter = 3,
    Key = "Dm",
    Difficulty = 2,
    Seed = 2111,
    Blurb = "A cool waltz in three, for brushes and flute.",
    Sections = {
        A = "Dm7 | Dm7 | Ebmaj7#11 | Ebmaj7#11 | Dm7 | Dm7 | Bbmaj7 | A7alt",
        B = "Gm7 | C7 | Fmaj7 | Bbmaj7 | Em7b5 | A7b9 | Dm7 | A7alt"
    },
    Form = { "A", "A", "B", "A" },
    Variants = {
        TROMBONE_4 = "Trombone",
        BASS = "UprightBass",
        ACCESSORY = "Flute",
        DRUMS = "Brushes"
    },
    Featured = { "ACCESSORY", "TENOR_2", "PIANO" },
    Character = {
        Riff = 0.45,
        Density = 0.35,
        Sync = 0.35
    },
    Art = { Color3_fromRGB_ret4, Color3_fromRGB_ret7 }
});
table.insert(u1, {
    Id = "TheWalkingCat",
    Title = "The Walking Cat",
    Genre = "Bebop",
    Feel = "Bebop",
    BPM = 185,
    Meter = 4,
    Key = "F",
    Difficulty = 4,
    Seed = 2212,
    Blurb = "A bebop blues that walks on its tiptoes.",
    Sections = {
        A = "Fmaj7 | Em7b5 A7b9 | Dm7 G7 | Cm7 F7 | Bb7 | Bbm7 Eb7 | Am7 D7 | Abm7 Db7 | Gm7 | C7 | F6 D7alt | Gm7 C7"
    },
    Form = { "A" },
    ScaleByKind = {
        dom = "BebopDominant"
    },
    Variants = {
        TROMBONE_4 = "Trombone",
        BASS = "UprightBass",
        ACCESSORY = "Vibraphone",
        DRUMS = "Drums"
    },
    Featured = { "ALTO_LEAD", "BASS", "TRUMPET_3" },
    Character = {
        Riff = 0.3,
        Density = 0.8,
        Sync = 0.55
    },
    Art = { Color3_fromRGB_ret5, Color3_fromRGB_ret7 }
});
table.insert(u1, {
    Id = "PocketChange",
    Title = "Pocket Change",
    Genre = "Funk Jazz",
    Feel = "Funk",
    BPM = 105,
    Meter = 5,
    Key = "E",
    Difficulty = 3,
    Seed = 2313,
    Blurb = "A funk blues in five. Tight horns, fat bari, loose change, and one extra beat in every bar.",
    Sections = {
        A = "E7#9 | E7#9 | E7#9 | E7#9 | A9 | A9 | E7#9 | E7#9 | B7#9 | A9 | E7#9 | B7#9"
    },
    Form = { "A" },
    ScaleByKind = {
        dom = "Blues"
    },
    Variants = {
        TROMBONE_4 = "BassTrombone",
        BASS = "ElectricBass",
        ACCESSORY = "Tambourine",
        DRUMS = "Drums"
    },
    Featured = { "BARI_1", "TRUMPET_2", "BASS" },
    Character = {
        Riff = 0.95,
        Density = 0.65,
        Sync = 0.9
    },
    Art = { Color3_fromRGB_ret6, Color3_fromRGB_ret5 }
});
table.insert(u1, {
    Id = "DowntownHeat",
    Title = "Downtown Heat",
    Genre = "Big Band",
    Feel = "Swing",
    BPM = 180,
    Meter = 4,
    Key = "Eb",
    Difficulty = 4,
    Seed = 2414,
    Blurb = "Fast, loud and built for the shout chorus.",
    Sections = {
        A = "Ebmaj7 | Ab7 | Gm7 | C7alt | Fm7 | Bb7 | Ebmaj7 Cm7 | Fm7 Bb7",
        A2 = "Ebmaj7 | Ab7 | Gm7 | C7alt | Fm7 | Bb7 | Fm7 Bb7 | Eb6",
        B = "Bbm7 | Eb7 | Abmaj7 | Abmaj7 | Am7 | D7 | Gm7 C7 | Fm7 Bb7"
    },
    Form = { "A", "A2", "B", "A2" },
    Variants = {
        TROMBONE_4 = "BassTrombone",
        BASS = "UprightBass",
        GUITAR = "JazzGuitar",
        DRUMS = "Drums"
    },
    Featured = { "TRUMPET_1", "TENOR_1", "DRUMS" },
    Character = {
        Riff = 0.75,
        Density = 0.65,
        Sync = 0.75
    },
    Art = { Color3_fromRGB_ret2, Color3_fromRGB_ret6 }
});
table.insert(u1, {
    Id = "LastCallBlues",
    Title = "Last Call Blues",
    Genre = "Blues",
    Feel = "Shuffle",
    BPM = 95,
    Meter = 4,
    Key = "Bb",
    Difficulty = 1,
    Seed = 2515,
    Blurb = "A slow closing-time blues. Lean back and lay it down.",
    Sections = {
        A = "Bb7 | Eb7 | Bb7 | Bb7 | Eb7 | Edim7 | Bb7 | G7alt | Cm7 | F7 | Bb7 G7 | Cm7 F7"
    },
    Form = { "A" },
    ScaleByKind = {
        dom = "Blues"
    },
    Variants = {
        TROMBONE_4 = "Trombone",
        BASS = "UprightBass",
        ACCESSORY = "Tambourine",
        DRUMS = "Drums"
    },
    Featured = { "TROMBONE_1", "ALTO_LEAD", "PIANO" },
    Character = {
        Riff = 0.85,
        Density = 0.35,
        Sync = 0.45
    },
    Art = { Color3_fromRGB_ret4, Color3_fromRGB_ret6 }
});
table.insert(u1, {
    Id = "TheBrassDistrict",
    Title = "The Brass District",
    Genre = "Swing",
    Feel = "Swing",
    BPM = 155,
    Meter = 4,
    Key = "C",
    Difficulty = 3,
    Seed = 2616,
    Blurb = "A brass-section showpiece with a bass trombone feature.",
    Sections = {
        A = "C6 A7 | Dm7 G7 | Em7 A7 | Dm7 G7 | C7 | F7 | Em7 A7 | Dm7 G7",
        A2 = "C6 A7 | Dm7 G7 | Em7 A7 | Dm7 G7 | C7 | F7 | Dm7 G7 | C6",
        B = "Gm7 C7 | Fmaj7 | Fm7 Bb7 | Ebmaj7 | Em7 A7 | Dm7 | Dm7 G7 | Dm7 G7"
    },
    Form = { "A", "A2", "B", "A2" },
    Variants = {
        TROMBONE_4 = "BassTrombone",
        BASS = "UprightBass",
        ACCESSORY = "Vibraphone",
        DRUMS = "Drums"
    },
    Featured = { "TROMBONE_4", "TRUMPET_1", "ALTO_2" },
    Character = {
        Riff = 0.65,
        Density = 0.55,
        Sync = 0.6
    },
    Art = { Color3_fromRGB_ret, Color3_fromRGB_ret2 }
});
table.insert(u1, {
    Id = "HarlemAfterHours",
    Title = "Harlem After Hours",
    Genre = "Swing",
    Feel = "Swing",
    BPM = 165,
    Meter = 4,
    Key = "Ab",
    Difficulty = 3,
    Seed = 2717,
    Blurb = "Uptown swing for the after-hours crowd.",
    Sections = {
        A = "Abmaj7 | Bbm7 Eb7 | Abmaj7 | Ebm7 Ab7 | Dbmaj7 | Gb7 | Cm7 F7 | Bbm7 Eb7",
        A2 = "Abmaj7 | Bbm7 Eb7 | Abmaj7 | Ebm7 Ab7 | Dbmaj7 | Gb7 | Bbm7 Eb7 | Ab6",
        B = "Cm7b5 F7b9 | Bbm7 | Ebm7 | Ab7 | Dbmaj7 | Dbm6 | Cm7 F7 | Bbm7 Eb7"
    },
    Form = { "A", "A2", "B", "A2" },
    Variants = {
        TROMBONE_4 = "Trombone",
        BASS = "UprightBass",
        GUITAR = "JazzGuitar",
        DRUMS = "Drums"
    },
    Featured = { "TENOR_2", "TRUMPET_2", "TROMBONE_2" },
    Character = {
        Riff = 0.6,
        Density = 0.6,
        Sync = 0.65
    },
    Art = { Color3_fromRGB_ret5, Color3_fromRGB_ret6 }
});
table.insert(u1, {
    Id = "FourBarsOfTrouble",
    Title = "Four Bars of Trouble",
    Genre = "Bebop",
    Feel = "Bebop",
    BPM = 190,
    Meter = 4,
    Key = "C",
    Difficulty = 5,
    Seed = 2818,
    Blurb = "Key changes every four bars. That is the trouble.",
    Sections = {
        A = "Cmaj7 | Ebm7 Ab7 | Dbmaj7 | Em7 A7 | Dm7 | Fm7 Bb7 | Ebmaj7 | Dm7 G7",
        A2 = "Cmaj7 | Ebm7 Ab7 | Dbmaj7 | Em7 A7 | Dm7 | Fm7 Bb7 | Dm7 G7 | C6",
        B = "Gm7 C7 | Fmaj7 | Bbm7 Eb7 | Abmaj7 | Am7 D7 | Gmaj7 | Abm7 Db7 | Dm7 G7"
    },
    Form = { "A", "A2", "B", "A2" },
    ScaleByKind = {
        dom = "BebopDominant"
    },
    Variants = {
        TROMBONE_4 = "Trombone",
        BASS = "UprightBass",
        GUITAR = "JazzGuitar",
        DRUMS = "Drums"
    },
    Featured = { "TRUMPET_2", "ALTO_LEAD", "PIANO" },
    Character = {
        Riff = 0.3,
        Density = 0.8,
        Sync = 0.6
    },
    Art = { Color3_fromRGB_ret7, Color3_fromRGB_ret8 }
});
table.insert(u1, {
    Id = "SeventhStreetSerenade",
    Title = "Seventh Street Serenade",
    Genre = "Ballad",
    Feel = "Ballad",
    BPM = 72,
    Meter = 4,
    Key = "Db",
    Difficulty = 1,
    Seed = 2919,
    Blurb = "A slow ballad for one beautiful, exposed lead alto.",
    Sections = {
        A = "Dbmaj7 Bbm7 | Ebm7 Ab7 | Fm7 Bb7 | Ebm7 Ab7 | Gbmaj7 | Gbm6 | Fm7 Bb7b9 | Ebm7 Ab7",
        A2 = "Dbmaj7 Bbm7 | Ebm7 Ab7 | Fm7 Bb7 | Ebm7 Ab7 | Gbmaj7 | Gbm6 | Ebm7 Ab7 | Dbmaj7",
        B = "Bbm7 | Eb7 | Ebm7 | Ab7 | Am7 D7 | Gbmaj7 | Fm7 Bb7alt | Ebm7 Ab7"
    },
    Form = { "A", "A2", "B", "A2" },
    Variants = {
        TROMBONE_4 = "Trombone",
        BASS = "UprightBass",
        ACCESSORY = "Vibraphone",
        DRUMS = "Brushes"
    },
    Featured = { "ALTO_LEAD", "TROMBONE_1", "TENOR_1" },
    Character = {
        Riff = 0.4,
        Density = 0.3,
        Sync = 0.3
    },
    Art = { Color3_fromRGB_ret8, Color3_fromRGB_ret4 }
});
table.insert(u1, {
    Id = "TheFinalDownbeat",
    Title = "The Final Downbeat",
    Genre = "Big Band",
    Feel = "Swing",
    BPM = 175,
    Meter = 4,
    Key = "Bb",
    Difficulty = 4,
    Seed = 3020,
    Blurb = "The closer. Every section gets a moment before the last hit.",
    Sections = {
        A = "Bb6 | Bb6 | Cm7 F7 | Bb6 | Eb7 | Edim7 | Bb6 Gm7 | Cm7 F7",
        A2 = "Bb6 | Bb6 | Cm7 F7 | Bb6 | Eb7 | Edim7 | Cm7 F7 | Bb6",
        B = "Dm7 | G7 | Cm7 | F7 | Fm7 | Bb7 | Eb6 | Cm7 F7"
    },
    Form = { "A", "A2", "B", "A2" },
    Variants = {
        TROMBONE_4 = "BassTrombone",
        BASS = "UprightBass",
        GUITAR = "JazzGuitar",
        DRUMS = "Drums"
    },
    Featured = { "TRUMPET_1", "BARI_2", "DRUMS" },
    Character = {
        Riff = 0.8,
        Density = 0.6,
        Sync = 0.7
    },
    Art = { Color3_fromRGB_ret, Color3_fromRGB_ret4 }
});
local u9 = {};
local u10 = {};
local v11 = {
    Composition = "Original lead sheet (Songs.luau)",
    Arrangement = "Generated by Arranger.luau from the lead sheet (original)",
    Recording = "None: rendered live on each client",
    Samples = "Synthesised sample banks (tools/synth_banks.py)",
    Licence = "Original work of this project",
    Distribution = "The project owner",
    AssetReference = "None: songs are code and data, not uploaded audio",
    Cleared = true
};
local v12 = {
    Active = true,
    Encore = true,
    Duet = true,
    Retired = true
};
local u13 = {};

for _, v in u1 do
    assert(u9[v.Id] == nil, "Songs." .. v.Id .. ": duplicate id");
    u9[v.Id] = v;
    v.Status = v.Status or "Retired";
    assert(v12[v.Status], "Songs." .. v.Id .. ": Status must be Active, Encore, Duet or Retired");
    assert((v.Status == "Encore" and true or v.Status == "Duet") == (v.EncoreFor ~= nil), "Songs." .. v.Id .. ": an encore or duet song has Status Encore or Duet and EncoreFor (song.json)");
    local v14;

    if v.EncoreFor == nil then
        v14 = false;
    else
        v14 = v.EncoreFor.Partner ~= nil;
    end;

    assert(v.Status == "Duet" == v14, "Songs." .. v.Id .. ": a duet song has Status Duet and both parts (EncoreFor.Partner, or song.json\'s DuetFor.Chairs)");
    v.TempoBase = v.BPM;
    local v15 = TempoMap.Validate(v.TempoMap, v.BPM);
    local v16 = "Songs." .. v.Id .. " TempoMap: " .. tostring(v15);
    assert(v15 == nil, v16);
    assert((v.Meter == 3 or v.Meter == 4) and true or v.Meter == 5, "Songs." .. v.Id .. ": Meter must be 3, 4 or 5");
    local v17 = v;

    for i, v2 in v.Lanes or {} do
        local v18;

        if type(v2.Lanes) == "table" and #v2.Lanes == 8 then
            v18 = v2.Chord ~= nil and true or v2.Section ~= nil;
        else
            v18 = false;
        end;

        assert(v18, "Songs." .. v17.Id .. " Lanes[" .. i .. "]: 8 lanes and a Chord or a Section");
    end;

    if v17.Source == "Midi" then
        local Data = v17.Data;
        local v19;

        if type(Data) == "table" and Data.Id == v17.Id then
            v19 = type(Data.Parts) == "table";
        else
            v19 = false;
        end;

        assert(v19, "Songs." .. v17.Id .. ": Data must be its generated module");
        local v20;

        if Data.BPM == v17.BPM then
            v20 = Data.Meter == v17.Meter;
        else
            v20 = false;
        end;

        assert(v20, "Songs." .. v17.Id .. ": BPM and Meter must match the data module");
        local v21 = type(v17.Rights) == "table";
        assert(v21, "Songs." .. v17.Id .. ": an imported song needs its own Rights record");
        v17.Rights = table.freeze(v17.Rights);
    else
        assert(v17.Source == nil, "Songs." .. v17.Id .. ": Source must be nil (a lead sheet) or Midi");
        local table_clone_ret = table.clone(v11);
        table_clone_ret.Title = v17.Title;
        v17.Rights = table.freeze(table_clone_ret);
    end;

    if v17.Status == "Active" then
        table.insert(u13, v17);
        u10[v17.Id] = v17;
    end;
end;

assert(#u13 > 0, "Songs: at least one song must be Active");
local u25 = {
    All = u1,
    ById = u9,
    List = u13,
    Active = u10,

    Get = function(p22: string) -- Line: 1933, Name: Get
        -- upvalues: u9 (copy)
        return u9[p22];
    end,

    IsActive = function(p23) -- Line: 1937, Name: IsActive
        -- upvalues: u10 (copy)
        local v24;

        if type(p23) == "string" then
            v24 = u10[p23] ~= nil;
        else
            v24 = false;
        end;

        return v24;
    end
};

local function rightsOpen(p26: table, p27: boolean?) -- Line: 1943
    -- upvalues: RunService (copy), Config (copy)
    if p27 == nil then
        p27 = not RunService:IsStudio();
    end;

    return not (p27 and (Config.Songs.LiveRightsGate and (not p26.Rights or p26.Rights.Cleared ~= true)));
end;

function u25.Public(p28: any, p29: boolean?) -- Line: 1953
    -- upvalues: u10 (copy), RunService (copy), Config (copy)
    local v30;

    if type(p28) == "string" then
        v30 = u10[p28];
    else
        v30 = false;
    end;

    if not v30 then
        return false;
    end;

    if p29 == nil then
        p29 = not RunService:IsStudio();
    end;

    return not (p29 and (Config.Songs.LiveRightsGate and (not v30.Rights or v30.Rights.Cleared ~= true)));
end;

function u25.EncorePublic(p31: any, p32: boolean?) -- Line: 1962
    -- upvalues: u9 (copy), RunService (copy), Config (copy)
    local v33;

    if type(p31) == "string" then
        v33 = u9[p31];
    else
        v33 = false;
    end;

    if not v33 or v33.Status ~= "Encore" then
        return false;
    end;

    if p32 == nil then
        p32 = not RunService:IsStudio();
    end;

    return not (p32 and (Config.Songs.LiveRightsGate and (not v33.Rights or v33.Rights.Cleared ~= true)));
end;

u25.FeaturedOf = featuredOf;

function u25.DuetPublic(p34: any, p35: boolean?) -- Line: 1975
    -- upvalues: u9 (copy), RunService (copy), Config (copy)
    local v36;

    if type(p34) == "string" then
        v36 = u9[p34];
    else
        v36 = false;
    end;

    if not v36 or v36.Status ~= "Duet" then
        return false;
    end;

    if p35 == nil then
        p35 = not RunService:IsStudio();
    end;

    return not (p35 and (Config.Songs.LiveRightsGate and (not v36.Rights or v36.Rights.Cleared ~= true)));
end;

function u25.PublicList(p37: boolean?) -- Line: 1984
    -- upvalues: u13 (copy), u25 (copy)
    local v38 = {};

    for _, v in u13 do
        if u25.Public(v.Id, p37) then
            table.insert(v38, v);
        end;
    end;

    return v38;
end;

return u25;