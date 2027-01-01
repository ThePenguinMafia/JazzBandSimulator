-- Decompiled with Potassium's decompiler.

local Config = require(script.Parent.Config);
local u1 = {
    Ranks = { {
            Name = "Street Musician",
            Min = 0
        }, {
            Name = "Rookie Performer",
            Min = 150
        }, {
            Name = "Club Regular",
            Min = 500
        }, {
            Name = "Session Musician",
            Min = 1200
        }, {
            Name = "Jazz Artist",
            Min = 2500
        }, {
            Name = "Featured Soloist",
            Min = 4500
        }, {
            Name = "Professional Musician",
            Min = 7500
        }, {
            Name = "Virtuoso",
            Min = 12000
        }, {
            Name = "Jazz Maestro",
            Min = 18000
        }, {
            Name = "Jazz Legend",
            Min = 26000
        } }
};

function u1.Rank(p2: number) -- Line: 25
    -- upvalues: u1 (copy)
    local v3 = u1.Ranks[1];
    local v4 = nil;

    for i, v in u1.Ranks do
        if v.Min <= p2 then
            v4 = u1.Ranks[i + 1];
            v3 = v;
        end;
    end;

    return v3, v4;
end;

function u1.DifficultyLock(p5, p6) -- Line: 39
    -- upvalues: Config (copy), u1 (copy)
    for _, v in Config.Difficulties do
        if v.Id == p5 and type(v.Rank) == "string" then
            local v7 = v;

            for _, v2 in u1.Ranks do
                if v2.Name == v7.Rank then
                    if (tonumber(p6) or 0) >= v2.Min then
                        return nil, nil;
                    end;

                    return v2.Name, v2.Min;
                end;
            end;
        end;
    end;

    return nil, nil;
end;

u1.MaxLevel = 100;

function u1.LevelBase(p8: number) -- Line: 58
    local v9 = p8 - 1;

    return v9 * 100 + v9 * 15 * (v9 - 1) / 2;
end;

function u1.Level(p10: number) -- Line: 63
    -- upvalues: u1 (copy)
    local v11 = 1;

    while v11 < u1.MaxLevel do
        local v12 = v11 + 1 - 1;

        if v12 * 100 + v12 * 15 * (v12 - 1) / 2 > p10 then
            break;
        end;

        v11 = v11 + 1;
    end;

    local v13 = v11 - 1;
    local v14 = v13 * 100 + v13 * 15 * (v13 - 1) / 2;
    local v15 = v11 + 1 - 1;

    return v11, p10 - v14, v15 * 100 + v15 * 15 * (v15 - 1) / 2 - v14;
end;

u1.MasteryMilestones = { 5, 10, 25, 50, 75, 100 };

function u1.LevelCash(p16: number) -- Line: 77
    -- upvalues: Config (copy)
    local Rewards = Config.Rewards;

    return Rewards.MasteryMilestone[p16] or Rewards.MasteryLevel;
end;

function u1.LevelUpCash(p17: number, p18: number) -- Line: 83
    -- upvalues: u1 (copy)
    local v19 = 0;

    for i = math.max(1, p17) + 1, math.min(p18, u1.MaxLevel) do
        v19 = v19 + u1.LevelCash(i);
        local _ = i;
    end;

    return v19;
end;

function u1.BestKey(p20: string, p21: string, p22: string) -- Line: 93
    return p20 .. ":" .. p21 .. ":" .. p22;
end;

function u1.ParseBestKey(p23) -- Line: 98
    if type(p23) ~= "string" then
        return nil, nil, nil;
    end;

    local string_match_ret, v24, v25 = string.match(p23, "^([^:]+):([^:]+):([^:]+)$");

    if string_match_ret then
        return string_match_ret, v24, v25;
    end;

    local string_match_ret2, v26 = string.match(p23, "^([^:]+):([^:]+)$");

    return string_match_ret2, v26, nil;
end;

u1.FamilyOrder = { "Alto Saxophone", "Tenor Saxophone", "Baritone Saxophone", "Trumpet", "Trombone", "Drums", "Bass", "Piano", "Guitar", "Accessory" };
u1.Families = {
    AltoSax = "Alto Saxophone",
    TenorSax = "Tenor Saxophone",
    BariSax = "Baritone Saxophone",
    Clarinet = "Accessory",
    Flute = "Accessory",
    Trumpet = "Trumpet",
    Trombone = "Trombone",
    BassTrombone = "Trombone",
    Drums = "Drums",
    Brushes = "Drums",
    UprightBass = "Bass",
    ElectricBass = "Bass",
    Piano = "Piano",
    EPiano = "Piano",
    Organ = "Piano",
    Accordion = "Piano",
    JazzGuitar = "Guitar",
    Vibraphone = "Accessory",
    Congas = "Accessory",
    Bongos = "Accessory",
    Tambourine = "Accessory",
    Shaker = "Accessory",
    Cowbell = "Accessory",
    Claves = "Accessory",
    Cabasa = "Accessory",
    Maracas = "Accessory",
    Triangle = "Accessory",
    Woodblock = "Accessory"
};

function u1.FamilyOf(p27: string?) -- Line: 134
    -- upvalues: u1 (copy)
    return p27 and u1.Families[p27] or "Other";
end;

u1.FamilyInstrument = {
    ["Alto Saxophone"] = "AltoSax",
    ["Tenor Saxophone"] = "TenorSax",
    ["Baritone Saxophone"] = "BariSax",
    Trumpet = "Trumpet",
    Trombone = "Trombone",
    Drums = "Drums",
    Bass = "UprightBass",
    Piano = "Piano",
    Guitar = "JazzGuitar",
    Accessory = "Vibraphone"
};
u1.FamilyChair = {
    ["Alto Saxophone"] = "ALTO_LEAD",
    ["Tenor Saxophone"] = "TENOR_1",
    ["Baritone Saxophone"] = "BARI_1",
    Trumpet = "TRUMPET_1",
    Trombone = "TROMBONE_1",
    Drums = "DRUMS",
    Bass = "BASS",
    Piano = "PIANO",
    Guitar = "GUITAR",
    Accessory = "ACCESSORY"
};
u1.ChallengePool = {
    {
        Id = "Play3",
        Text = "Play 3 songs in the band",
        Goal = 3,
        Stat = "Songs",
        Reward = Config.Earn(60)
    },
    {
        Id = "GradeA",
        Text = "Finish a song with an A or better",
        Goal = 1,
        Stat = "GradeA",
        Reward = Config.Earn(80)
    },
    {
        Id = "Solo1",
        Text = "Play a solo (written or improvised)",
        Goal = 1,
        Stat = "Solos",
        Reward = Config.Earn(70)
    },
    {
        Id = "Brass",
        Text = "Play 2 songs in the trumpet or trombone section",
        Goal = 2,
        Stat = "BrassSongs",
        Reward = Config.Earn(70)
    },
    {
        Id = "Sax",
        Text = "Play 2 songs in the saxophone section",
        Goal = 2,
        Stat = "SaxSongs",
        Reward = Config.Earn(70)
    },
    {
        Id = "Rhythm",
        Text = "Play a song in the rhythm section",
        Goal = 1,
        Stat = "RhythmSongs",
        Reward = Config.Earn(60)
    },
    {
        Id = "Hard90",
        Text = "Score 90% or more on Hard or above",
        Goal = 1,
        Stat = "Hard90",
        Reward = Config.Earn(120)
    },
    {
        Id = "Vote",
        Text = "Vote in 3 song ballots",
        Goal = 3,
        Stat = "Votes",
        Reward = Config.Earn(40)
    },
    {
        Id = "Combo100",
        Text = "Reach a 100-note combo",
        Goal = 1,
        Stat = "Combo100",
        Reward = Config.Earn(90)
    },
    {
        Id = "Practice",
        Text = "Practice in a practice room for 2 minutes",
        Goal = 120,
        Stat = "PracticeSeconds",
        Reward = Config.Earn(40)
    },
    {
        Id = "SaxChairs",
        Text = "Play 2 different saxophone chairs",
        Goal = 2,
        Stat = "SaxChairs",
        Reward = Config.Earn(70)
    },
    {
        Id = "Trumpet4",
        Text = "Perform as fourth trumpet",
        Goal = 1,
        Stat = "Chair_TRUMPET_4",
        Reward = Config.Earn(60)
    },
    {
        Id = "WrittenSolo",
        Text = "Complete a written solo",
        Goal = 1,
        Stat = "WrittenSolos",
        Reward = Config.Earn(70)
    },
    {
        Id = "Trombone90",
        Text = "Score 90% or more on trombone",
        Goal = 1,
        Stat = "Trombone90",
        Reward = Config.Earn(90)
    },
    {
        Id = "WalkingBass",
        Text = "Play a walking bass line (bass chair, swing, bebop or waltz)",
        Goal = 1,
        Stat = "WalkingBass",
        Reward = Config.Earn(70)
    },
    {
        Id = "Families2",
        Text = "Play in 2 different instrument families",
        Goal = 2,
        Stat = "Families",
        Reward = Config.Earn(70)
    }
};
u1.SkillStats = {
    GradeA = true,
    Hard90 = true,
    Combo100 = true,
    Trombone90 = true,
    WrittenSolos = true,
    DrumFeatures = true
};

function u1.DayKey(p28: number?) -- Line: 178
    local v29 = p28 or os.time();

    return math.floor(v29 / 86400);
end;

function u1.WeekKey(p30: number?) -- Line: 184
    local v31 = p30 or os.time();
    local v32 = (math.floor(v31 / 86400) + 3) / 7;

    return math.floor(v32);
end;

function u1.WeekEnds(p33: number) -- Line: 189
    return (p33 * 7 + 4) * 86400;
end;

u1.WeeklyPool = {
    {
        Id = "W_Songs15",
        Text = "Complete 15 performances",
        Goal = 15,
        Stat = "Songs",
        Reward = Config.Earn(300)
    },
    {
        Id = "W_SaxChairs",
        Text = "Play 3 different saxophone chairs",
        Goal = 3,
        Stat = "SaxChairs",
        Reward = Config.Earn(250)
    },
    {
        Id = "W_Families",
        Text = "Play in 3 different instrument families",
        Goal = 3,
        Stat = "Families",
        Reward = Config.Earn(250)
    },
    {
        Id = "W_GradeA5",
        Text = "Finish 5 songs with an A or better",
        Goal = 5,
        Stat = "GradeA",
        Reward = Config.Earn(300)
    },
    {
        Id = "W_Solos3",
        Text = "Play 3 solos (written or improvised)",
        Goal = 3,
        Stat = "Solos",
        Reward = Config.Earn(250)
    },
    {
        Id = "W_DrumFeature",
        Text = "Play a drum solo",
        Goal = 1,
        Stat = "DrumFeatures",
        Reward = Config.Earn(250)
    },
    {
        Id = "W_Practice",
        Text = "Practice for 15 minutes in a practice room",
        Goal = 900,
        Stat = "PracticeSeconds",
        Reward = Config.Earn(200)
    },
    {
        Id = "W_Duet",
        Text = "Share a solo section with another player",
        Goal = 1,
        Stat = "Duets",
        Social = true,
        Retired = true,
        Reward = Config.Earn(250)
    },
    {
        Id = "W_Friend",
        Text = "Attend 3 performances with a friend in the club",
        Goal = 3,
        Stat = "FriendShows",
        Social = true,
        Reward = Config.Earn(200)
    }
};
u1.WeeklyById = {};

for _, v in u1.WeeklyPool do
    u1.WeeklyById[v.Id] = v;
end;

u1.WeeklyCount = 4;

function u1.WeeklyChallenges(p34: number) -- Line: 217
    -- upvalues: u1 (copy)
    local Random_new_ret = Random.new(p34 * 104729 + 31);
    local table_clone_ret = table.clone(u1.WeeklyPool);
    local v35 = {};
    local v36 = false;

    while #v35 < u1.WeeklyCount and #table_clone_ret > 0 do
        local v37 = Random_new_ret:NextInteger(1, #table_clone_ret);
        local v38 = table_clone_ret[v37];
        table.remove(table_clone_ret, v37);

        if not (v38.Retired or v38.Social and v36) then
            v36 = v36 or v38.Social == true;
            table.insert(v35, v38);
        end;
    end;

    return v35;
end;

function u1.DailyChallenges(p39: number) -- Line: 233
    -- upvalues: u1 (copy)
    local Random_new_ret = Random.new(p39 * 7919 + 17);
    local table_clone_ret = table.clone(u1.ChallengePool);
    local v40 = {};

    for i = 1, 3 do
        local v41 = Random_new_ret:NextInteger(1, #table_clone_ret);
        table.insert(v40, table_clone_ret[v41]);
        table.remove(table_clone_ret, v41);
        local _ = i;
    end;

    return v40;
end;

u1.Cosmetics = {
    {
        Id = "Outfit_Charcoal",
        Kind = "Outfit",
        Name = "Charcoal Tuxedo",
        Price = 0,
        Colors = { "#232326", "#F1E3CB" }
    },
    {
        Id = "Outfit_Cream",
        Kind = "Outfit",
        Name = "Cream Tuxedo",
        Price = 500,
        Colors = { "#F1E3CB", "#171719" }
    },
    {
        Id = "Outfit_Burgundy",
        Kind = "Outfit",
        Name = "Burgundy Velvet",
        Price = 750,
        Colors = { "#581C2B", "#C9A45C" }
    },
    {
        Id = "Outfit_Emerald",
        Kind = "Outfit",
        Name = "Emerald Club Jacket",
        Price = 1000,
        Colors = { "#24463D", "#F1E3CB" }
    },
    {
        Id = "Outfit_Walnut",
        Kind = "Outfit",
        Name = "Walnut Tweed",
        Price = 1000,
        Colors = { "#38251D", "#F2B66D" }
    },
    {
        Id = "Outfit_SkyBlue",
        Kind = "Outfit",
        Name = "Sky Blue",
        Price = 1000,
        Stripes = "#FFFFFF",
        Colors = { "#5FA8DC", "#FFFFFF" }
    },
    {
        Id = "Outfit_Rainbow",
        Kind = "Outfit",
        Name = "Rainbow",
        Price = 0,
        Product = "LookOutfitRainbow",
        OldPass = "SkinOutfitRainbow",
        Effect = "Rainbow",
        Blurb = "A chromatic tuxedo or dress cycling through every color. Comes with the Rainbow Set.",
        Colors = { "#D8577A", "#4F8FD6" }
    },
    {
        Id = "Outfit_Lava",
        Kind = "Outfit",
        Name = "Stardust Suit",
        Price = 0,
        Product = "LookOutfitLava",
        OldPass = "SkinOutfitLava",
        Effect = "Stardust",
        Blurb = "Drifting night-sky cloth with twinkling stars and a crescent moon.",
        Colors = { "#2C1C80", "#FFE2A0" }
    },
    {
        Id = "Outfit_Diamond",
        Kind = "Outfit",
        Name = "Diamond",
        Price = 0,
        Bundle = "StarterBundle",
        Effect = "Neon",
        Blurb = "Blue satin and white ice, lit like a cut diamond.",
        Colors = { "#1C5FCC", "#BCD4FF" }
    },
    {
        Id = "Outfit_Fleur",
        Kind = "Outfit",
        Name = "Fleur",
        Price = 0,
        Bundle = "KitFleur",
        Mesh = true,
        Blurb = "Hot pink velvet with gilded lapels, gold vines and a raised rose.",
        Colors = { "#B5126A", "#E2B54A" },
        Wrap = {
            Image = "rbxassetid://82256424509010",
            Tile = 1.6,
            File = "Fleur_wrap.png"
        }
    },
    {
        Id = "Outfit_Sombre",
        Kind = "Outfit",
        Name = "Sombre",
        Price = 0,
        Bundle = "KitSombre",
        Mesh = true,
        Blurb = "Black velvet with silver thorn vines, rose brooches and purple silk.",
        Colors = { "#42465E", "#D2D7E0" },
        Wrap = {
            Image = "rbxassetid://86781554946564",
            Tile = 1.6,
            File = "Sombre_wrap.png"
        }
    },
    {
        Id = "Outfit_Shattered",
        Kind = "Outfit",
        Name = "Shattered",
        Price = 0,
        Bundle = "KitShattered",
        Mesh = true,
        Aura = true,
        Color = "Ruby",
        Blurb = "Near-black cloth split by glowing ruby cracks, edged in silver.",
        Colors = { "#B4001E", "#C9CBD6" },
        Wrap = {
            Image = "rbxassetid://106032278381511",
            Tile = 1.6,
            File = "Shattered_wrap.png"
        }
    },
    {
        Id = "Outfit_Santa",
        Kind = "Outfit",
        Name = "Santa",
        Price = 0,
        Bundle = "KitSanta",
        Season = "Xmas",
        Blurb = "Santa red velvet with fur lapels and cuffs, gold holly and a gold buckle.",
        Colors = { "#6C1222", "#D9B24C" },
        Wrap = {
            Image = "rbxassetid://121394404558116",
            Tile = 1.5
        }
    },
    {
        Id = "Outfit_Elf",
        Kind = "Outfit",
        Name = "Elf",
        Price = 0,
        Bundle = "KitElf",
        Season = "Xmas",
        Blurb = "Workshop green with gold piping, a harlequin waistcoat and a pocket bell.",
        Colors = { "#1E482C", "#D9B24C" },
        Wrap = {
            Image = "rbxassetid://120166038717397",
            Tile = 0.9
        }
    },
    {
        Id = "Outfit_Grinch",
        Kind = "Outfit",
        Name = "Grinch",
        Price = 0,
        Bundle = "KitGrinch",
        Season = "Xmas",
        Blurb = "Plum velvet with lime fur lapels, a striped waistcoat and one small heart.",
        Colors = { "#3A1638", "#9BD52A" },
        Wrap = {
            Image = "rbxassetid://139154399825799",
            Tile = 1.3
        }
    },
    {
        Id = "Outfit_Ice",
        Kind = "Outfit",
        Name = "Ice",
        Price = 0,
        Bundle = "KitIce",
        Season = "Xmas",
        Blurb = "Midnight blue with silver snowflakes and crystal ice cuffs.",
        Colors = { "#142252", "#A9C8EE" },
        Wrap = {
            Image = "rbxassetid://120072300810416",
            Tile = 1.5
        }
    },
    {
        Id = "Outfit_Snow",
        Kind = "Outfit",
        Name = "Snow",
        Price = 0,
        Bundle = "KitSnow",
        Season = "Xmas",
        Blurb = "Pine green with a snowy forest of fir trees across the front.",
        Colors = { "#0F4A46", "#F4F6F2" },
        Wrap = {
            Image = "rbxassetid://79816609785990",
            Tile = 1.9
        }
    },
    {
        Id = "Outfit_Rudolph",
        Kind = "Outfit",
        Name = "Rudolph",
        Price = 0,
        Bundle = "KitRudolph",
        Season = "Xmas",
        Blurb = "Chestnut velvet with cream antler lapels and a red nose.",
        Colors = { "#70301C", "#EEDEB8" },
        Wrap = {
            Image = "rbxassetid://137293100197046",
            Tile = 1.7
        }
    },
    {
        Id = "Outfit_CandyCane",
        Kind = "Outfit",
        Name = "Candy Cane",
        Price = 0,
        Bundle = "KitCandyCane",
        Season = "Xmas",
        Mesh = true,
        Blurb = "A red velvet bandleader coat, striped sleeves, gold frogging and epaulettes.",
        Colors = { "#8E0830", "#F4F1EA" },
        Wrap = {
            Image = "rbxassetid://91569996050256",
            Tile = 1.6,
            File = "CandyCane_wrap.png"
        }
    },
    {
        Id = "Outfit_Festive",
        Kind = "Outfit",
        Name = "Festive",
        Price = 0,
        Bundle = "KitFestive",
        Season = "Xmas",
        Mesh = true,
        Blurb = "Navy velvet with gold stars, star epaulettes and strings of lights.",
        Colors = { "#33489C", "#D9B24C" },
        Wrap = {
            Image = "rbxassetid://128849723685236",
            Tile = 1.6,
            File = "Festive_wrap.png"
        }
    },
    {
        Id = "Finish_Lacquer",
        Kind = "Finish",
        Name = "Classic Polished Brass",
        Price = 0,
        Material = "Foil",
        Colors = { "#C9A45C" }
    },
    {
        Id = "Finish_Silver",
        Kind = "Finish",
        Name = "Silver",
        Price = 1000,
        Material = "Foil",
        Colors = { "#C8CCD2" }
    },
    {
        Id = "Finish_Burgundy",
        Kind = "Finish",
        Name = "Burgundy Lacquer",
        Price = 1500,
        Colors = { "#7A2335" }
    },
    {
        Id = "Finish_RoseGold",
        Kind = "Finish",
        Name = "Rose Gold",
        Price = 1750,
        Material = "Foil",
        Colors = { "#D8A08A" }
    },
    {
        Id = "Finish_Emerald",
        Kind = "Finish",
        Name = "Emerald Lacquer",
        Price = 2000,
        Colors = { "#2F7A5A" }
    },
    {
        Id = "Finish_MidnightBlue",
        Kind = "Finish",
        Name = "Midnight Blue",
        Price = 2000,
        Colors = { "#1F2A55" }
    },
    {
        Id = "Finish_BlackGold",
        Kind = "Finish",
        Name = "Black and Gold",
        Price = 4000,
        Pattern = "Alternate",
        Colors = { "#151517", "#E8C25A" }
    },
    {
        Id = "Finish_Rainbow",
        Kind = "Finish",
        Name = "Rainbow",
        Price = 0,
        Product = "LookOutfitRainbow",
        OldPass = "SkinFinishRainbow",
        Effect = "Rainbow",
        Blurb = "Your instrument cycles through every color. Comes with the Rainbow Set.",
        Colors = { "#D8577A", "#4F8FD6" }
    },
    {
        Id = "Finish_Lava",
        Kind = "Finish",
        Name = "Stardust",
        Price = 0,
        Product = "LookFinishLava",
        OldPass = "SkinFinishLava",
        Effect = "Stardust",
        Blurb = "A drifting night sky with twinkling stars and moon gold.",
        Colors = { "#2C1C80", "#FFE2A0" }
    },
    {
        Id = "Finish_Diamond",
        Kind = "Finish",
        Name = "Diamond",
        Price = 0,
        Bundle = "StarterBundle",
        Effect = "Neon",
        Blurb = "Polished ice blue with white light running through it.",
        Colors = { "#1C5FCC", "#BCD4FF" }
    },
    {
        Id = "Finish_Fleur",
        Kind = "Finish",
        Name = "Fleur",
        Price = 0,
        Bundle = "KitFleur",
        Mesh = true,
        Pattern = "Trim",
        Material = "SmoothPlastic",
        TrimMaterial = "Metal",
        Reflectance = 0.04,
        TrimReflectance = 0.3,
        Blurb = "Hot pink lacquer, gold keys and a gilded rose on the bell.",
        Colors = { "#C0186E", "#E2B54A" },
        Wrap = {
            Image = "rbxassetid://82256424509010",
            Tile = 1.6,
            File = "Fleur_wrap.png"
        }
    },
    {
        Id = "Finish_Sombre",
        Kind = "Finish",
        Name = "Sombre",
        Price = 0,
        Bundle = "KitSombre",
        Mesh = true,
        Pattern = "Trim",
        Material = "SmoothPlastic",
        TrimMaterial = "Metal",
        Reflectance = 0.04,
        TrimReflectance = 0.35,
        Blurb = "Black lacquer, silver keys and a black rose with thorns on the bell.",
        Colors = { "#3A3548", "#D2D7E0" },
        Wrap = {
            Image = "rbxassetid://86781554946564",
            Tile = 1.6,
            File = "Sombre_wrap.png"
        }
    },
    {
        Id = "Finish_Shattered",
        Kind = "Finish",
        Name = "Shattered",
        Price = 0,
        Bundle = "KitShattered",
        Mesh = true,
        Gem = "Shattered",
        Color = "Ruby",
        Pattern = "Trim",
        Material = "SmoothPlastic",
        TrimMaterial = "Metal",
        Reflectance = 0.08,
        TrimReflectance = 0.35,
        Blurb = "Deep ruby crystal, cracked with light, and silver keys.",
        Colors = { "#B4001E", "#C9CBD6" },
        Wrap = {
            Image = "rbxassetid://106032278381511",
            Tile = 1.6,
            File = "Shattered_wrap.png"
        }
    },
    {
        Id = "Finish_Glow",
        Kind = "Finish",
        Name = "Glow",
        Price = 0,
        Rank = "Jazz Artist",
        Effect = "Glow",
        Blurb = "A bright white glow.",
        Colors = { "#F2F6FF" }
    },
    {
        Id = "Finish_BlackNickel",
        Kind = "Finish",
        Name = "Black Nickel",
        Price = 0,
        Rank = "Featured Soloist",
        Colors = { "#2A2A2E" }
    },
    {
        Id = "Finish_Ghost",
        Kind = "Finish",
        Name = "Ghost",
        Price = 0,
        Rank = "Virtuoso",
        Effect = "Ghost",
        Blurb = "See-through, but still there.",
        Colors = { "#CFE6FF" }
    },
    {
        Id = "Finish_Gold",
        Kind = "Finish",
        Name = "Gold Plated",
        Price = 0,
        Mastery = 50,
        Effect = "Gold",
        Blurb = "Mirror-bright gold with a warm glow.",
        Colors = { "#FFC83D" }
    },
    {
        Id = "Finish_GoldSwirl",
        Kind = "Finish",
        Name = "Gold Swirl",
        Price = 0,
        Pass = "VIP",
        Pattern = "Trim",
        Material = "SmoothPlastic",
        TrimMaterial = "Metal",
        Reflectance = 0.04,
        TrimReflectance = 0.3,
        Blurb = "Matte black with sweeping ribbons of brushed gold. Comes with the VIP Pass.",
        Colors = { "#161618", "#E8C25A" },
        Wrap = {
            Image = "rbxassetid://120581938078906",
            Tile = 1.6
        }
    },
    {
        Id = "Finish_Santa",
        Kind = "Finish",
        Name = "Santa",
        Price = 0,
        Bundle = "KitSanta",
        Season = "Xmas",
        Pattern = "Trim",
        Material = "SmoothPlastic",
        TrimMaterial = "Metal",
        Reflectance = 0.04,
        TrimReflectance = 0.3,
        Blurb = "Burgundy lacquer with gold holly and gold keys.",
        Colors = { "#6C1222", "#D9B24C" },
        Wrap = {
            Image = "rbxassetid://121394404558116",
            Tile = 1.6
        }
    },
    {
        Id = "Finish_Elf",
        Kind = "Finish",
        Name = "Elf",
        Price = 0,
        Bundle = "KitElf",
        Season = "Xmas",
        Pattern = "Trim",
        Material = "SmoothPlastic",
        TrimMaterial = "Metal",
        Reflectance = 0.04,
        TrimReflectance = 0.3,
        Blurb = "Red and green harlequin with gold keys.",
        Colors = { "#1E482C", "#D9B24C" },
        Wrap = {
            Image = "rbxassetid://120166038717397",
            Tile = 1.2
        }
    },
    {
        Id = "Finish_Grinch",
        Kind = "Finish",
        Name = "Grinch",
        Price = 0,
        Bundle = "KitGrinch",
        Season = "Xmas",
        Pattern = "Trim",
        Material = "SmoothPlastic",
        TrimMaterial = "Metal",
        Reflectance = 0.04,
        TrimReflectance = 0.3,
        Blurb = "Plum lacquer with lime flames, red hearts and gold keys.",
        Colors = { "#3A1638", "#D9B24C" },
        Wrap = {
            Image = "rbxassetid://139154399825799",
            Tile = 1.4
        }
    },
    {
        Id = "Finish_Ice",
        Kind = "Finish",
        Name = "Ice",
        Price = 0,
        Bundle = "KitIce",
        Season = "Xmas",
        Pattern = "Trim",
        Material = "SmoothPlastic",
        TrimMaterial = "Metal",
        Reflectance = 0.06,
        TrimReflectance = 0.35,
        Blurb = "Midnight blue with snowflakes and silver keys.",
        Colors = { "#142252", "#D5DEEA" },
        Wrap = {
            Image = "rbxassetid://120072300810416",
            Tile = 1.6
        }
    },
    {
        Id = "Finish_Snow",
        Kind = "Finish",
        Name = "Snow",
        Price = 0,
        Bundle = "KitSnow",
        Season = "Xmas",
        Pattern = "Trim",
        Material = "SmoothPlastic",
        TrimMaterial = "Metal",
        Reflectance = 0.04,
        TrimReflectance = 0.35,
        Blurb = "Pine green with snowy hills and silver keys.",
        Colors = { "#0F4A46", "#D5DEEA" },
        Wrap = {
            Image = "rbxassetid://79816609785990",
            Tile = 2
        }
    },
    {
        Id = "Finish_Rudolph",
        Kind = "Finish",
        Name = "Rudolph",
        Price = 0,
        Bundle = "KitRudolph",
        Season = "Xmas",
        Pattern = "Trim",
        Material = "SmoothPlastic",
        TrimMaterial = "Metal",
        Reflectance = 0.04,
        TrimReflectance = 0.3,
        Blurb = "Chestnut lacquer with cream antlers and silver keys.",
        Colors = { "#70301C", "#C9CDD2" },
        Wrap = {
            Image = "rbxassetid://137293100197046",
            Tile = 1.7
        }
    },
    {
        Id = "Finish_CandyCane",
        Kind = "Finish",
        Name = "Candy Cane",
        Price = 0,
        Bundle = "KitCandyCane",
        Season = "Xmas",
        Mesh = true,
        Pattern = "Trim",
        Material = "SmoothPlastic",
        TrimMaterial = "Metal",
        Reflectance = 0.04,
        TrimReflectance = 0.3,
        Blurb = "Red and white candy stripes, gold keys and peppermint canes on the bell.",
        Colors = { "#B0182C", "#D9B24C" },
        Wrap = {
            Image = "rbxassetid://91569996050256",
            Tile = 1.6,
            File = "CandyCane_wrap.png"
        }
    },
    {
        Id = "Finish_Festive",
        Kind = "Finish",
        Name = "Festive",
        Price = 0,
        Bundle = "KitFestive",
        Season = "Xmas",
        Mesh = true,
        Pattern = "Trim",
        Material = "SmoothPlastic",
        TrimMaterial = "Metal",
        Reflectance = 0.04,
        TrimReflectance = 0.3,
        Blurb = "Navy lacquer with gold stars and a string of lights round the bell.",
        Colors = { "#33489C", "#D9B24C" },
        Wrap = {
            Image = "rbxassetid://128849723685236",
            Tile = 1.6,
            File = "Festive_wrap.png"
        }
    },
    {
        Id = "Stand_Classic",
        Kind = "Stand",
        Name = "Classic Walnut and Brass",
        Price = 0
    },
    {
        Id = "Stand_Silver",
        Kind = "Stand",
        Name = "Silver",
        Price = 1000,
        Material = "Metal",
        Colors = { "#C8CCD2" }
    },
    {
        Id = "Stand_Burgundy",
        Kind = "Stand",
        Name = "Burgundy Lacquer",
        Price = 1500,
        Colors = { "#7A2335" }
    },
    {
        Id = "Stand_RoseGold",
        Kind = "Stand",
        Name = "Rose Gold",
        Price = 1750,
        Material = "Metal",
        Colors = { "#D8A08A" }
    },
    {
        Id = "Stand_Emerald",
        Kind = "Stand",
        Name = "Emerald Lacquer",
        Price = 2000,
        Colors = { "#2F7A5A" }
    },
    {
        Id = "Stand_MidnightBlue",
        Kind = "Stand",
        Name = "Midnight Blue",
        Price = 2000,
        Colors = { "#1F2A55" }
    },
    {
        Id = "Stand_BlackGold",
        Kind = "Stand",
        Name = "Stardust",
        Price = 4000,
        Effect = "Stardust",
        Blurb = "A drifting night sky with twinkling stars and a crescent moon.",
        Colors = { "#2C1C80", "#FFE2A0" }
    },
    {
        Id = "Stand_Rainbow",
        Kind = "Stand",
        Name = "Rainbow",
        Price = 0,
        Product = "LookOutfitRainbow",
        OldPass = "SkinStandRainbow",
        Effect = "Rainbow",
        Blurb = "Your chair and stand cycle through every color. Comes with the Rainbow Set.",
        Colors = { "#D8577A", "#4F8FD6" }
    },
    {
        Id = "Stand_Lava",
        Kind = "Stand",
        Name = "Lava",
        Price = 0,
        Product = "LookStandLava",
        OldPass = "SkinStandLava",
        Effect = "Lava",
        Blurb = "Black rock with slow, glowing lava.",
        Colors = { "#2A0B06", "#FF7A1E" }
    },
    {
        Id = "Stand_Diamond",
        Kind = "Stand",
        Name = "Diamond",
        Price = 0,
        Bundle = "StarterBundle",
        Effect = "Neon",
        Blurb = "A chair and stand of blue ice and lit crystals.",
        Colors = { "#1C5FCC", "#BCD4FF" }
    },
    {
        Id = "Stand_Fleur",
        Kind = "Stand",
        Name = "Fleur",
        Price = 0,
        Bundle = "KitFleur",
        Mesh = true,
        Frame = "#E2B54A",
        Seat = "#B5126A",
        FrameMaterial = "Metal",
        TrimMaterial = "Metal",
        Blurb = "A rose-backed chair and an arched stand with a gilded rose.",
        Colors = { "#B5126A", "#E2B54A" },
        Wrap = {
            Image = "rbxassetid://82256424509010",
            File = "Fleur_wrap.png"
        }
    },
    {
        Id = "Stand_Sombre",
        Kind = "Stand",
        Name = "Sombre",
        Price = 0,
        Bundle = "KitSombre",
        Mesh = true,
        Frame = "#252834",
        Seat = "#401A66",
        TrimMaterial = "Metal",
        Blurb = "A gothic chair with a thorned rose window and a stand under a silver thorn arch.",
        Colors = { "#3A3548", "#D2D7E0" },
        Wrap = {
            Image = "rbxassetid://86781554946564",
            File = "Sombre_wrap.png"
        }
    },
    {
        Id = "Stand_Shattered",
        Kind = "Stand",
        Name = "Shattered",
        Price = 0,
        Bundle = "KitShattered",
        Mesh = true,
        Aura = true,
        Color = "Ruby",
        Frame = "#241A22",
        Seat = "#7A0A1E",
        TrimMaterial = "Metal",
        Blurb = "A near-black chair and stand broken open by ruby light.",
        Colors = { "#B4001E", "#C9CBD6" },
        Wrap = {
            Image = "rbxassetid://106032278381511",
            File = "Shattered_wrap.png"
        }
    },
    {
        Id = "Stand_Santa",
        Kind = "Stand",
        Name = "Santa",
        Price = 0,
        Bundle = "KitSanta",
        Season = "Xmas",
        Frame = "#19191B",
        Seat = "#7E1424",
        TrimMaterial = "Metal",
        Blurb = "Burgundy velvet, black lacquer and gold holly.",
        Colors = { "#6C1222", "#D9B24C" },
        Wrap = {
            Image = "rbxassetid://121394404558116"
        }
    },
    {
        Id = "Stand_Elf",
        Kind = "Stand",
        Name = "Elf",
        Price = 0,
        Bundle = "KitElf",
        Season = "Xmas",
        Frame = "#8C1C24",
        Seat = "#8C1C24",
        TrimMaterial = "Metal",
        Blurb = "A workshop stand in red and green harlequin with gold trim.",
        Colors = { "#1E482C", "#D9B24C" },
        Wrap = {
            Image = "rbxassetid://120166038717397",
            Fit = 0.6
        }
    },
    {
        Id = "Stand_Grinch",
        Kind = "Stand",
        Name = "Grinch",
        Price = 0,
        Bundle = "KitGrinch",
        Season = "Xmas",
        Frame = "#2A102A",
        Seat = "#3E7A2E",
        TrimMaterial = "Metal",
        Blurb = "Plum lacquer, a green velvet seat and a heart on the front.",
        Colors = { "#3A1638", "#D9B24C" },
        Wrap = {
            Image = "rbxassetid://139154399825799"
        }
    },
    {
        Id = "Stand_Ice",
        Kind = "Stand",
        Name = "Ice",
        Price = 0,
        Bundle = "KitIce",
        Season = "Xmas",
        Frame = "#B8C2D0",
        Seat = "#16306E",
        FrameMaterial = "Metal",
        TrimMaterial = "Glass",
        Blurb = "Midnight blue and silver, with a snowflake on the front.",
        Colors = { "#142252", "#A9D4FF" },
        Wrap = {
            Image = "rbxassetid://120072300810416"
        }
    },
    {
        Id = "Stand_Snow",
        Kind = "Stand",
        Name = "Snow",
        Price = 0,
        Bundle = "KitSnow",
        Season = "Xmas",
        Frame = "#AEB6B4",
        Seat = "#0F5A54",
        Blurb = "Snowy hills and pines on the front, a pine green seat.",
        Colors = { "#0F4A46", "#F4F6F2" },
        Wrap = {
            Image = "rbxassetid://79816609785990"
        }
    },
    {
        Id = "Stand_Rudolph",
        Kind = "Stand",
        Name = "Rudolph",
        Price = 0,
        Bundle = "KitRudolph",
        Season = "Xmas",
        Frame = "#5E321E",
        Seat = "#1E482C",
        FrameMaterial = "Wood",
        Blurb = "Walnut, forest green velvet and cream antlers.",
        Colors = { "#70301C", "#EEDEB8" },
        Wrap = {
            Image = "rbxassetid://137293100197046"
        }
    },
    {
        Id = "Stand_CandyCane",
        Kind = "Stand",
        Name = "Candy Cane",
        Price = 0,
        Bundle = "KitCandyCane",
        Season = "Xmas",
        Mesh = true,
        Frame = "#A8162A",
        Seat = "#931220",
        TrimMaterial = "Metal",
        Blurb = "A candy-cane heart chair and a stand of crossed canes with a green bow.",
        Colors = { "#B0182C", "#D9B24C" },
        Wrap = {
            Image = "rbxassetid://91569996050256",
            File = "CandyCane_wrap.png"
        }
    },
    {
        Id = "Stand_Festive",
        Kind = "Stand",
        Name = "Festive",
        Price = 0,
        Bundle = "KitFestive",
        Season = "Xmas",
        Mesh = true,
        Frame = "#22357F",
        Seat = "#2B44A6",
        TrimMaterial = "Metal",
        Blurb = "A shell-backed chair rimmed with lights and a stand with a spiral tree of lights.",
        Colors = { "#33489C", "#D9B24C" },
        Wrap = {
            Image = "rbxassetid://128849723685236",
            File = "Festive_wrap.png"
        }
    },
    {
        Id = "Lane_Classic",
        Kind = "Lane",
        Name = "Classic",
        Price = 0,
        Blurb = "The club\'s own four colors.",
        Colors = { "#F2B66D", "#E06A7B", "#5FB9C9", "#B7A0F0" }
    },
    {
        Id = "Lane_Ruby",
        Kind = "Lane",
        Name = "Ruby",
        Price = 15000,
        Trim = "#E8405C",
        Strip = 0.88,
        Blurb = "Bright and deep red, lane by lane.",
        Colors = { "#FF8595", "#D62B49", "#FF8595", "#D62B49" }
    },
    {
        Id = "Lane_Sapphire",
        Kind = "Lane",
        Name = "Sapphire",
        Price = 15000,
        Trim = "#4A93FF",
        Strip = 0.88,
        Blurb = "Sky and royal blue, lane by lane.",
        Colors = { "#85CCFF", "#2F74F0", "#85CCFF", "#2F74F0" }
    },
    {
        Id = "Lane_Piano",
        Kind = "Lane",
        Name = "Piano Keys",
        Price = 15000,
        Accent = "#F0B23E",
        Trim = "#F7F0DF",
        Hit = "#C9354B",
        Blurb = "Ivory and ebony keys over a strip of red felt.",
        Colors = { "#F7F0DF", "#8D8A98", "#F7F0DF", "#8D8A98" },
        Notes = { "#F7F0DF", "#1B1A21", "#F7F0DF", "#1B1A21" },
        Lines = { false, "#F7F0DF", false, "#F7F0DF" },
        Strip = { 0.8, 0.98, 0.8, 0.98 }
    },
    {
        Id = "Lane_Gold",
        Kind = "Lane",
        Name = "Solid Gold",
        Price = 15000,
        Trim = "#F6C453",
        Strip = 0.89,
        Effect = "Shine",
        Blurb = "Polished gold, with a light that runs across the buttons.",
        Colors = { "#FFE39A", "#E5A52C", "#FFE39A", "#E5A52C" }
    },
    {
        Id = "Lane_Rainbow",
        Kind = "Lane",
        Name = "Rainbow",
        Price = 15000,
        Trim = "#FFFFFF",
        Strip = 0.88,
        Effect = "Rainbow",
        Blurb = "Every color, always moving through your lanes.",
        Colors = { "#FF7B7B", "#CBF26B", "#6BF2F2", "#C98BFF" }
    },
    {
        Id = "Title_Cat",
        Kind = "Title",
        Name = "Cool Cat",
        Price = 300
    },
    {
        Id = "Title_Night",
        Kind = "Title",
        Name = "Night Owl",
        Price = 500
    },
    {
        Id = "Title_Swing",
        Kind = "Title",
        Name = "Swing Royalty",
        Price = 1500
    },
    {
        Id = "Title_Chops",
        Kind = "Title",
        Name = "Monster Chops",
        Price = 1500,
        Rank = "Featured Soloist"
    },
    {
        Id = "Title_Session",
        Kind = "Title",
        Name = "Session Ace",
        Price = 0,
        Rank = "Session Musician"
    },
    {
        Id = "Title_Virtuoso",
        Kind = "Title",
        Name = "Virtuoso",
        Price = 0,
        Rank = "Virtuoso"
    },
    {
        Id = "Title_Maestro",
        Kind = "Title",
        Name = "Maestro",
        Price = 0,
        Rank = "Jazz Maestro"
    },
    {
        Id = "Title_Legend",
        Kind = "Title",
        Name = "Jazz Legend",
        Price = 0,
        Rank = "Jazz Legend"
    },
    {
        Id = "Title_SectionRegular",
        Kind = "Title",
        Name = "Section Regular",
        Price = 0,
        Mastery = 10
    },
    {
        Id = "Title_Bandstand",
        Kind = "Title",
        Name = "Bandstand Veteran",
        Price = 0,
        Mastery = 25
    },
    {
        Id = "Title_FirstChair",
        Kind = "Title",
        Name = "First Chair",
        Price = 0,
        Mastery = 50
    },
    {
        Id = "Title_Masterclass",
        Kind = "Title",
        Name = "Masterclass",
        Price = 0,
        Mastery = 100
    },
    {
        Id = "Title_VIP",
        Kind = "Title",
        Name = "VIP of the Jazz Club",
        Price = 0,
        Pass = "VIP"
    },
    {
        Id = "Title_Santa",
        Kind = "Title",
        Name = "North Pole Maestro",
        Price = 0,
        Bundle = "KitSanta",
        Season = "Xmas"
    },
    {
        Id = "Title_Elf",
        Kind = "Title",
        Name = "Jingle Swing",
        Price = 0,
        Bundle = "KitElf",
        Season = "Xmas"
    },
    {
        Id = "Hat_None",
        Kind = "Hat",
        Name = "No hat",
        Price = 0
    },
    {
        Id = "Hat_Fedora",
        Kind = "Hat",
        Name = "Charcoal Fedora",
        Price = 400,
        Shape = "Fedora",
        Colors = { "#2B2B30", "#7A2335" }
    },
    {
        Id = "Hat_FlatCap",
        Kind = "Hat",
        Name = "Tweed Flat Cap",
        Price = 300,
        Shape = "FlatCap",
        Colors = { "#6B5A45", "#3B2F25" }
    },
    {
        Id = "Hat_PorkPie",
        Kind = "Hat",
        Name = "Pork Pie Hat",
        Price = 450,
        Shape = "PorkPie",
        Colors = { "#3A2A20", "#C9A45C" }
    },
    {
        Id = "Hat_Boater",
        Kind = "Hat",
        Name = "Straw Boater",
        Price = 600,
        Shape = "Boater",
        Colors = { "#E3C98E", "#24345A" }
    },
    {
        Id = "Hat_WhiteFedora",
        Kind = "Hat",
        Name = "Ivory Fedora",
        Price = 1000,
        Rank = "Jazz Artist",
        Shape = "Fedora",
        Colors = { "#EDE6D6", "#151517" }
    },
    {
        Id = "Case_None",
        Kind = "Case",
        Name = "No case",
        Price = 0
    },
    {
        Id = "Case_GigBag",
        Kind = "Case",
        Name = "Soft Gig Bag",
        Price = 250,
        Shape = "Soft",
        Colors = { "#1E1E22", "#4A4A52" }
    },
    {
        Id = "Case_Tweed",
        Kind = "Case",
        Name = "Tweed Case",
        Price = 350,
        Shape = "Hard",
        Colors = { "#8A7656", "#3B2F25" }
    },
    {
        Id = "Case_Leather",
        Kind = "Case",
        Name = "Brown Leather Case",
        Price = 500,
        Shape = "Hard",
        Colors = { "#5A3420", "#C9A45C" }
    },
    {
        Id = "Case_Tour",
        Kind = "Case",
        Name = "Tour Case with Stickers",
        Price = 800,
        Shape = "Tour",
        Colors = { "#24345A", "#E8C25A" }
    },
    {
        Id = "Case_Deco",
        Kind = "Case",
        Name = "Art Deco Hard Case",
        Price = 1500,
        Rank = "Session Musician",
        Shape = "Hard",
        Material = "Foil",
        Colors = { "#121214", "#E8C25A" }
    },
    {
        Id = "Personality_OldSchool",
        Kind = "Personality",
        Name = "Old-School",
        Price = 0,
        Blurb = "Steady and tidy, eyes on the music.",
        Anim = {
            Bob = 1,
            Sway = 1,
            Head = 1,
            Lean = 0,
            Lift = 1,
            Flair = 0,
            Jitter = 0
        }
    },
    {
        Id = "Personality_Smooth",
        Kind = "Personality",
        Name = "Smooth",
        Price = 1000,
        Blurb = "A slow, rolling sway with the head tipped.",
        Anim = {
            Bob = 0.4,
            Sway = 3.4,
            Head = 0.6,
            Lean = -0.07,
            Lift = 0.8,
            Flair = 1.6,
            Jitter = 0,
            Twist = 5,
            Tilt = 8
        }
    },
    {
        Id = "Personality_Energetic",
        Kind = "Personality",
        Name = "Energetic",
        Price = 1000,
        Blurb = "Big bounces and pumping shoulders on every beat.",
        Anim = {
            Bob = 3.6,
            Sway = 1.6,
            Head = 2.8,
            Lean = 0.12,
            Lift = 1.9,
            Flair = 1.4,
            Jitter = 0,
            Twist = 3
        }
    },
    {
        Id = "Personality_Serious",
        Kind = "Personality",
        Name = "Serious Musician",
        Price = 1000,
        Blurb = "Hunched over the horn, barely moving. All focus.",
        Anim = {
            Bob = 0.1,
            Sway = 0.15,
            Head = 0.25,
            Lean = 0.2,
            Lift = 0.4,
            Flair = 0,
            Jitter = 0
        }
    },
    {
        Id = "Personality_Cool",
        Kind = "Personality",
        Name = "Cool",
        Price = 1000,
        Blurb = "Leans way back, head cocked, cool as ice.",
        Anim = {
            Bob = 0.35,
            Sway = 0.8,
            Head = 0.5,
            Lean = -0.22,
            Lift = 0.6,
            Flair = 0.2,
            Jitter = 0,
            Tilt = 10
        }
    },
    {
        Id = "Personality_Comedic",
        Kind = "Personality",
        Name = "Comedic Jazz",
        Price = 1000,
        Blurb = "Swings the bell high and turns to play to the whole room.",
        Anim = {
            Bob = 2,
            Sway = 3,
            Head = 1.6,
            Lean = -0.05,
            Lift = 3.4,
            Flair = 1.6,
            Jitter = 0,
            Twist = 14
        }
    },
    {
        Id = "Personality_Showman",
        Kind = "Personality",
        Name = "Dramatic Showman",
        Price = 0,
        Rank = "Session Musician",
        Blurb = "Double-time head bobs and a big shimmy.",
        Anim = {
            Bob = 1.8,
            Sway = 2.2,
            Head = 1.6,
            Lean = 0.03,
            Lift = 1.3,
            Flair = 2.8,
            Jitter = 2.4,
            Tilt = 6
        }
    },
    {
        Id = "Dance_Sway",
        Kind = "Dance",
        Name = "Easy Sway",
        Price = 0,
        Style = "Sway",
        Blurb = "A relaxed side-to-side groove."
    },
    {
        Id = "Dance_Swing",
        Kind = "Dance",
        Name = "Swing Step",
        Price = 0,
        Style = "Swing",
        Blurb = "A basic six-count swing step."
    },
    {
        Id = "Dance_Charleston",
        Kind = "Dance",
        Name = "Charleston",
        Price = 1000,
        Style = "Charleston",
        Blurb = "Swivelling feet and swinging arms, 1920s style."
    },
    {
        Id = "Dance_ShimSham",
        Kind = "Dance",
        Name = "Shim Sham",
        Price = 1000,
        Style = "ShimSham",
        Blurb = "The classic line-dance routine of the swing era."
    },
    {
        Id = "Dance_Lindy",
        Kind = "Dance",
        Name = "Lindy Hop",
        Price = 1000,
        Style = "Lindy",
        Blurb = "Bouncy kicks and a big swing-out."
    },
    {
        Id = "Entrance_None",
        Kind = "Entrance",
        Name = "No entrance",
        Price = 0
    },
    {
        Id = "Entrance_HatTip",
        Kind = "Entrance",
        Name = "Hat Tip",
        Price = 300,
        Anim = "HatTip"
    },
    {
        Id = "Entrance_Wave",
        Kind = "Entrance",
        Name = "Crowd Wave",
        Price = 300,
        Anim = "Wave"
    },
    {
        Id = "Entrance_Bow",
        Kind = "Entrance",
        Name = "Stage Bow",
        Price = 400,
        Anim = "Bow"
    },
    {
        Id = "Entrance_Point",
        Kind = "Entrance",
        Name = "Point to the Crowd",
        Price = 450,
        Anim = "Point"
    },
    {
        Id = "Entrance_Flourish",
        Kind = "Entrance",
        Name = "Instrument Flourish",
        Price = 500,
        Anim = "Flourish"
    },
    {
        Id = "Entrance_Showman",
        Kind = "Entrance",
        Name = "Showman Spin",
        Price = 700,
        Rank = "Jazz Artist",
        Anim = "Spin"
    },
    {
        Id = "Case_RoadWorn",
        Kind = "Case",
        Name = "Road-Worn Tour Case",
        Price = 0,
        Mastery = 75,
        Shape = "Tour",
        Colors = { "#3B2F25", "#C9A45C" }
    }
};
u1.RetiredLooks = {
    Outfit_Midnight = 0,
    Finish_Vintage = 1200,
    Finish_Engraved = 3000,
    Finish_ArtDeco = 5000,
    Finish_Pearl = 0,
    Finish_Satin = 0,
    Finish_Copper = 0
};
u1.DefaultLook = {
    Outfit = "Outfit_Charcoal",
    Finish = "Finish_Lacquer",
    Stand = "Stand_Classic",
    Hat = "Hat_None",
    Case = "Case_None",
    Personality = "Personality_OldSchool",
    Dance = "Dance_Sway",
    Entrance = "Entrance_None",
    Lane = "Lane_Classic"
};
u1.DinerMenu = { {
        Id = "Burger",
        Name = "Cheeseburger",
        Colors = { "#F4F0E8", "#4A2A1A" }
    }, {
        Id = "Fries",
        Name = "Fries",
        Colors = { "#7A2335", "#EBC05A" }
    }, {
        Id = "HotDog",
        Name = "Hot dog",
        Colors = { "#7A2335", "#B5532E" }
    }, {
        Id = "GrilledCheese",
        Name = "Grilled cheese",
        Colors = { "#F4F0E8", "#C98F4E" }
    }, {
        Id = "Pancakes",
        Name = "Pancakes",
        Colors = { "#F4F0E8", "#C98A45" }
    }, {
        Id = "Pie",
        Name = "Cherry pie",
        Colors = { "#F4F0E8", "#A3202E" }
    }, {
        Id = "Sundae",
        Name = "Sundae",
        Colors = { "#F4F0E8", "#4A2616" }
    }, {
        Id = "Cake",
        Name = "Slice of cake",
        Colors = { "#F4F0E8", "#C98A5A" }
    } };
u1.DinerById = {};

for _, v in u1.DinerMenu do
    u1.DinerById[v.Id] = v;
end;

u1.CosmeticById = {};

for _, v in u1.Cosmetics do
    u1.CosmeticById[v.Id] = v;
end;

u1.ShatterColors = { "Ruby", "Sapphire", "Emerald", "Amethyst" };
u1.ColorsOf = {};
local v42 = {
    Sapphire = {
        Main = "#0042C9",
        Frame = "#1D2124",
        Seat = "#002788",
        Vest = "#0039B2",
        Wrap = "rbxassetid://85507565266316"
    },
    Emerald = {
        Main = "#00984F",
        Frame = "#1F2421",
        Seat = "#006B38",
        Vest = "#008847",
        Wrap = "rbxassetid://93365425757565"
    },
    Amethyst = {
        Main = "#700EC3",
        Frame = "#231F24",
        Seat = "#490086",
        Vest = "#6308AE",
        Wrap = "rbxassetid://115178499701866"
    }
};

for _, v in u1.Cosmetics do
    if v.Color == u1.ShatterColors[1] then
        local v43 = {
            [v.Color] = v
        };
        local v44 = v;

        for i, v2 in v42 do
            local table_clone_ret = table.clone(v44);
            local Id = v44.Id;
            local v45 = v44.Name .. " " .. i;
            table_clone_ret.Id = v44.Id .. i;
            table_clone_ret.Of = Id;
            table_clone_ret.Color = i;
            table_clone_ret.Name = v45;
            table_clone_ret.Blurb = string.gsub(v44.Blurb, "ruby", string.lower(i));
            table_clone_ret.Colors = { v2.Main, v44.Colors[2] };
            table_clone_ret.Wrap = table.clone(v44.Wrap);
            local Wrap = table_clone_ret.Wrap;
            table_clone_ret.Wrap.Image = v2.Wrap;
            Wrap.File = "Shattered" .. i .. "_wrap.png";

            if v44.Gem then
                table_clone_ret.Gem = v44.Gem .. i;
            end;

            if v44.Kind == "Stand" then
                local Seat = v2.Seat;
                table_clone_ret.Frame = v2.Frame;
                table_clone_ret.Seat = Seat;
            elseif v44.Kind == "Outfit" then
                table_clone_ret.Vest = v2.Vest;
            end;

            v43[i] = table_clone_ret;
            u1.CosmeticById[table_clone_ret.Id] = table_clone_ret;
        end;

        u1.ColorsOf[v44.Id] = v43;
    end;
end;

function u1.BaseOf(p46) -- Line: 596
    -- upvalues: u1 (copy)
    local v47;

    if type(p46) == "string" then
        v47 = u1.CosmeticById[p46];
    else
        v47 = nil;
    end;

    if v47 and v47.Of then
        return v47.Of;
    end;

    return p46;
end;

function u1.OwnedIn(p48, p49) -- Line: 603
    -- upvalues: u1 (copy)
    local v50;

    if type(p48) == "table" and type(p49) == "string" then
        v50 = p48[u1.BaseOf(p49)] == true;
    else
        v50 = false;
    end;

    return v50;
end;

function u1.InColor(p51, p52) -- Line: 608
    -- upvalues: u1 (copy)
    local v53;

    if type(p51) == "table" then
        v53 = u1.ColorsOf[p51.Of or p51.Id];
    else
        v53 = nil;
    end;

    if v53 and (type(p52) == "string" and v53[p52]) then
        return v53[p52];
    end;

    return p51;
end;

u1.Reactions = { {
        Id = "Clap",
        Name = "Applause",
        Icon = "👏",
        Primary = true
    }, {
        Id = "Snap",
        Name = "Finger snaps",
        Icon = "🎶",
        Primary = true
    }, {
        Id = "Cheer",
        Name = "Cheer",
        Icon = "🎉",
        Primary = true
    }, {
        Id = "Whistle",
        Name = "Whistle",
        Icon = "😗",
        Primary = true
    }, {
        Id = "Bravo",
        Name = "Bravo!",
        Icon = "🌟",
        Primary = true
    }, {
        Id = "Ovation",
        Name = "Standing ovation",
        Icon = "🙌",
        Primary = true
    }, {
        Id = "Nod",
        Name = "Nod along",
        Icon = "😌"
    }, {
        Id = "Dance",
        Name = "Dance",
        Icon = "💃"
    }, {
        Id = "Surprise",
        Name = "Wow!",
        Icon = "😮"
    }, {
        Id = "Facepalm",
        Name = "Playful facepalm",
        Icon = "🙈"
    }, {
        Id = "Encore",
        Name = "Encore!",
        Icon = "🎺",
        Pass = "VIP"
    }, {
        Id = "Roses",
        Name = "Roses",
        Icon = "🌹",
        Pass = "VIP"
    } };
u1.ReactionById = {};

for _, v in u1.Reactions do
    u1.ReactionById[v.Id] = v;
end;

function u1.TopFamily(p54) -- Line: 636
    -- upvalues: u1 (copy)
    local v55 = 1;
    local v56 = nil;
    local v57;

    if type(p54) == "table" then
        v57 = p54.Families;
    else
        v57 = false;
    end;

    if type(v57) == "table" then
        for i, v in v57 do
            if type(v) == "number" then
                local v58 = u1.Level(v);

                if v55 < v58 or v58 == v55 and v56 == nil then
                    v56 = i;
                    v55 = v58;
                end;
            end;
        end;
    end;

    return v55, v56;
end;

u1.RetiredKinds = {
    Hat = true,
    Case = true
};

function u1.MasteryGateMet(p59, p60) -- Line: 657
    -- upvalues: u1 (copy)
    return (type(p59) ~= "table" or type(p59.Mastery) ~= "number") and true or u1.TopFamily(p60) >= p59.Mastery;
end;

function u1.UpcomingMilestones(p61: any, p62: number?) -- Line: 669
    -- upvalues: u1 (copy)
    local v63 = {};
    local v64;

    if type(p61) == "table" then
        v64 = p61.Families;
    else
        v64 = false;
    end;

    local function nextMilestone(p65: number) -- Line: 672
        -- upvalues: u1 (ref)
        for _, v in u1.MasteryMilestones do
            if p65 < v then
                return v;
            end;
        end;

        return nil;
    end;

    if type(v64) == "table" then
        for i, v in v64 do
            if type(i) == "string" and (type(v) == "number" and v > 0) then
                local v66 = u1.Level(v);
                local v67 = v;
                local v68 = i;
                local v69 = nil;

                for _, v2 in u1.MasteryMilestones do
                    if v66 < v2 then
                        v69 = v2;
                        break;
                    end;
                end;

                if v69 then
                    local v70 = {
                        Kind = "Instrument",
                        Id = v68,
                        Level = v69
                    };
                    local v71 = v69 - 1;
                    v70.XPToGo = math.max(0, v71 * 100 + v71 * 15 * (v71 - 1) / 2 - v67);
                    v70.Cash = u1.LevelCash(v69);
                    table.insert(v63, v70);
                end;
            end;
        end;
    end;

    if #v63 == 0 then
        local v72 = u1.MasteryMilestones[1];
        local v73 = {
            Kind = "Instrument",
            Id = nil,
            Level = v72
        };
        local v74 = v72 - 1;
        v73.XPToGo = v74 * 100 + v74 * 15 * (v74 - 1) / 2;
        v73.Cash = u1.LevelCash(v72);
        table.insert(v63, v73);
    end;

    local v75, v76 = u1.TopFamily(p61);
    local v77 = v76 and (type(p61) == "table" and type(p61.Families) == "table") and (p61.Families[v76] or 0) or 0;
    local v78 = nil;

    for _, v in u1.Cosmetics do
        local Mastery = v.Mastery;

        if type(Mastery) == "number" and not (u1.RetiredKinds[v.Kind] or (v75 >= Mastery or v78 ~= nil and Mastery >= v78.Mastery)) then
            v78 = v;
        end;
    end;

    if v78 then
        local v79 = {
            Kind = "Unlock",
            Id = v78.Id,
            Name = v78.Name,
            Level = v78.Mastery,
            Family = v76
        };
        local v80 = v78.Mastery - 1;
        v79.XPToGo = math.max(0, v80 * 100 + v80 * 15 * (v80 - 1) / 2 - v77);
        table.insert(v63, v79);
    end;

    table.sort(v63, function(p81, p82) -- Line: 709
        if p81.XPToGo == p82.XPToGo then
            return tostring(p81.Id) < tostring(p82.Id);
        end;

        return p81.XPToGo < p82.XPToGo;
    end);

    while (p62 or 4) < #v63 do
        table.remove(v63);
    end;

    return v63;
end;

function u1.WeekHour(p83: number) -- Line: 724
    return (math.floor(p83 / 86400) + 3) % 7 * 24 + math.floor(p83 % 86400 / 3600);
end;

function u1.InWeeklyWindow(p84: number, p85: number, p86: number, p87: number, p88: number) -- Line: 732
    -- upvalues: u1 (copy)
    local v89 = p85 * 24 + p86;
    local v90 = p87 * 24 + p88;

    if v90 == v89 then
        return false;
    end;

    if v90 < v89 then
        v90 = v90 + 168;
    end;

    local v91 = u1.WeekHour(p84);
    local v92;

    if v89 <= v91 and v91 < v90 then
        v92 = true;
    elseif v89 <= v91 + 168 then
        v92 = v91 + 168 < v90;
    else
        v92 = false;
    end;

    return v92;
end;

function u1.FeaturedSong(p93: number, u94: table) -- Line: 748
    local u95 = #u94;

    if u95 == 0 then
        return nil;
    end;

    if u95 <= 2 then
        return u94[p93 % u95 + 1];
    end;

    local function perm(p96: number) -- Line: 755
        -- upvalues: u94 (copy), u95 (copy)
        local table_clone_ret = table.clone(u94);
        local Random_new_ret = Random.new(p96 * 7907 + 3);

        for i = u95, 2, -1 do
            local v97 = Random_new_ret:NextInteger(1, i);
            local v98 = table_clone_ret[i];
            table_clone_ret[i] = table_clone_ret[v97];
            table_clone_ret[v97] = v98;
            local _ = i;
        end;

        return table_clone_ret;
    end;

    local v99 = p93 // u95;
    local v100 = perm(v99);

    if v100[1] == perm(v99 - 1)[u95] then
        local v101 = v100[1];
        v100[1] = v100[2];
        v100[2] = v101;
    end;

    return v100[p93 % u95 + 1];
end;

function u1.GoalsReached(p102: number, p103: table) -- Line: 775
    local v104 = 0;

    for _, v in p103 do
        if v <= p102 then
            v104 = v104 + 1;
        end;
    end;

    return v104;
end;

return u1;