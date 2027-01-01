-- Decompiled with Potassium's decompiler.

local Season = require(script.Parent.Season);
local u1 = {};
local u2 = {
    {
        Key = "VIP",
        Kind = "GamePass",
        Id = 2105548287,
        Price = 99,
        Icon = "rbxassetid://96014369614391",
        Name = "VIP",
        PassCash = 1750,
        Description = "1,750 Jazz Cash, 2 Featured Encores, the VIP Lounge, +50% Jazz Cash from songs, a gold name tag and the Gold Swirl instrument finish.",
        PassCredits = {
            FeaturedEncore = 2
        }
    },
    {
        Key = "ImprovPass",
        Kind = "GamePass",
        Id = 2104912292,
        Price = 89,
        Icon = "rbxassetid://124818077218714",
        Name = "Improvised Solos",
        Description = "Improvise your own solos on stage and in practice."
    },
    {
        Key = "Throwables",
        Kind = "GamePass",
        Id = 2116586831,
        Price = 119,
        Icon = "rbxassetid://121749918293110",
        Name = "Throwables",
        Description = "8 exclusive animated throwables in place of your rose and tomato."
    },
    {
        Key = "GiftVIP",
        Kind = "DevProduct",
        Id = 3749034504,
        Price = 99,
        Icon = "rbxassetid://0",
        GiftOf = "VIP",
        Name = "Gift: VIP",
        Description = "VIP for another player in your server."
    },
    {
        Key = "GiftImprovPass",
        Kind = "DevProduct",
        Id = 3749034613,
        Price = 89,
        Icon = "rbxassetid://0",
        GiftOf = "ImprovPass",
        Name = "Gift: Improvised Solos",
        Description = "Improvised Solos for another player in your server."
    },
    {
        Key = "GiftThrowables",
        Kind = "DevProduct",
        Id = 3749034616,
        Price = 119,
        Icon = "rbxassetid://0",
        GiftOf = "Throwables",
        Name = "Gift: Throwables",
        Description = "The Throwables pass for another player in your server."
    },
    {
        Key = "LookOutfitRainbow",
        Kind = "DevProduct",
        Id = 3738800945,
        Price = 149,
        Icon = "rbxassetid://95383610501410",
        Name = "Rainbow Set",
        Limited = true,
        Description = "The Rainbow suit and dress, instrument finish, stand and chair, and 2,500 Jazz Cash.",
        Bundle = {
            JazzCash = 2500,
            Looks = { "Outfit_Rainbow", "Finish_Rainbow", "Stand_Rainbow" }
        }
    },
    {
        Key = "LookOutfitLava",
        Kind = "DevProduct",
        Id = 3738800958,
        Price = 29,
        Icon = "rbxassetid://110813793249712",
        Look = "Outfit_Lava",
        OldPass = "SkinOutfitLava",
        Name = "Stardust Suit",
        Description = "A night-sky suit with twinkling stars and a crescent moon."
    },
    {
        Key = "LookFinishRainbow",
        Kind = "DevProduct",
        Id = 3738800972,
        Price = 29,
        Icon = "rbxassetid://106752881155690",
        Look = "Finish_Rainbow",
        OldPass = "SkinFinishRainbow",
        Retired = true,
        Name = "Rainbow Instrument",
        Description = "A chromatic finish that cycles through every color."
    },
    {
        Key = "LookFinishLava",
        Kind = "DevProduct",
        Id = 3738800977,
        Price = 29,
        Icon = "rbxassetid://73976599341828",
        Look = "Finish_Lava",
        OldPass = "SkinFinishLava",
        Name = "Stardust Instrument",
        Description = "A night-sky finish with twinkling stars for every instrument."
    },
    {
        Key = "LookStandRainbow",
        Kind = "DevProduct",
        Id = 3738800987,
        Price = 29,
        Icon = "rbxassetid://132016048250282",
        Look = "Stand_Rainbow",
        OldPass = "SkinStandRainbow",
        Retired = true,
        Name = "Rainbow Stand and Chair",
        Description = "A chromatic stand and chair that cycle through every color."
    },
    {
        Key = "KitFleur",
        Kind = "DevProduct",
        Id = 3747836828,
        Price = 99,
        Icon = "rbxassetid://74659622578375",
        Name = "Fleur Set",
        Limited = true,
        Description = "The Fleur suit and dress, instrument finish, stand and chair.",
        Bundle = {
            Looks = { "Outfit_Fleur", "Stand_Fleur", "Finish_Fleur" }
        }
    },
    {
        Key = "KitSombre",
        Kind = "DevProduct",
        Id = 3747836905,
        Price = 99,
        Icon = "rbxassetid://124929486674781",
        Name = "Sombre Set",
        Limited = true,
        Description = "The Sombre suit and dress, instrument finish, stand and chair.",
        Bundle = {
            Looks = { "Outfit_Sombre", "Stand_Sombre", "Finish_Sombre" }
        }
    },
    {
        Key = "KitShattered",
        Kind = "DevProduct",
        Id = 3750993268,
        Price = 999,
        Icon = "rbxassetid://84937669490970",
        Name = "Shattered Set",
        Supply = 1000,
        New = true,
        Description = "The Shattered suit and dress, instrument finish, stand and chair, all in 4 colors. Only 1,000 will ever be sold.",
        Bundle = {
            Looks = { "Outfit_Shattered", "Stand_Shattered", "Finish_Shattered" }
        }
    },
    {
        Key = "LookStandLava",
        Kind = "DevProduct",
        Id = 3738801000,
        Price = 29,
        Icon = "rbxassetid://135471413187323",
        Look = "Stand_Lava",
        OldPass = "SkinStandLava",
        Name = "Lava Stand and Chair",
        Description = "A lava music stand and chair on stage."
    },
    {
        Key = "StarterBundle",
        Kind = "DevProduct",
        Id = 3739085209,
        Price = 35,
        Icon = "rbxassetid://88963008124478",
        Retired = true,
        Name = "Starter Bundle",
        Description = "The Diamond suit, instrument, stand and chair, and 2,500 Jazz Cash.",
        Bundle = {
            JazzCash = 2500,
            Looks = { "Outfit_Diamond", "Stand_Diamond", "Finish_Diamond" }
        }
    },
    {
        Key = "KitRudolph",
        Kind = "DevProduct",
        Id = 3743355232,
        Price = 39,
        Icon = "rbxassetid://127627454663796",
        Season = "Xmas",
        Name = "Rudolph Starter Bundle",
        Description = "The Rudolph suit, instrument finish, stand and chair, and 2,500 Jazz Cash.",
        Bundle = {
            JazzCash = 2500,
            Looks = { "Outfit_Rudolph", "Stand_Rudolph", "Finish_Rudolph" }
        }
    },
    {
        Key = "KitSanta",
        Kind = "DevProduct",
        Id = 3743355282,
        Price = 59,
        Icon = "rbxassetid://81574356359332",
        Season = "Xmas",
        Name = "Santa Bundle",
        Description = "The Santa suit, instrument finish, stand and chair, the North Pole Maestro name title and 1,000 Jazz Cash.",
        Bundle = {
            JazzCash = 1000,
            Looks = { "Outfit_Santa", "Stand_Santa", "Finish_Santa", "Title_Santa" }
        }
    },
    {
        Key = "KitElf",
        Kind = "DevProduct",
        Id = 3743355333,
        Price = 59,
        Icon = "rbxassetid://93263491796396",
        Season = "Xmas",
        Name = "Elf Bundle",
        Description = "The Elf suit, instrument finish, stand and chair, the Jingle Swing name title and 1,000 Jazz Cash.",
        Bundle = {
            JazzCash = 1000,
            Looks = { "Outfit_Elf", "Stand_Elf", "Finish_Elf", "Title_Elf" }
        }
    },
    {
        Key = "KitGrinch",
        Kind = "DevProduct",
        Id = 3743355368,
        Price = 59,
        Icon = "rbxassetid://124284273864536",
        Season = "Xmas",
        Name = "Grinch Bundle",
        Description = "The Grinch suit, instrument finish, stand and chair, and 1,000 Jazz Cash.",
        Bundle = {
            JazzCash = 1000,
            Looks = { "Outfit_Grinch", "Stand_Grinch", "Finish_Grinch" }
        }
    },
    {
        Key = "KitIce",
        Kind = "JazzCash",
        Id = 0,
        Price = 0,
        Cash = 10000,
        Icon = "rbxassetid://0",
        Season = "Xmas",
        Name = "Ice Bundle",
        Description = "The Ice suit, instrument finish, stand and chair.",
        Bundle = {
            Looks = { "Outfit_Ice", "Stand_Ice", "Finish_Ice" }
        }
    },
    {
        Key = "KitSnow",
        Kind = "JazzCash",
        Id = 0,
        Price = 0,
        Cash = 10000,
        Icon = "rbxassetid://0",
        Season = "Xmas",
        Name = "Snow Bundle",
        Description = "The Snow suit, instrument finish, stand and chair.",
        Bundle = {
            Looks = { "Outfit_Snow", "Stand_Snow", "Finish_Snow" }
        }
    },
    {
        Key = "KitCandyCane",
        Kind = "DevProduct",
        Id = 3747836923,
        Price = 59,
        Icon = "rbxassetid://98643458014303",
        Season = "Xmas",
        Name = "Candy Cane Set",
        Description = "The Candy Cane suit and dress, instrument finish, stand and chair.",
        Bundle = {
            Looks = { "Outfit_CandyCane", "Stand_CandyCane", "Finish_CandyCane" }
        }
    },
    {
        Key = "KitFestive",
        Kind = "DevProduct",
        Id = 3747836938,
        Price = 59,
        Icon = "rbxassetid://86935823001526",
        Season = "Xmas",
        Name = "Festive Set",
        Description = "The Festive suit and dress, instrument finish, stand and chair.",
        Bundle = {
            Looks = { "Outfit_Festive", "Stand_Festive", "Finish_Festive" }
        }
    },
    {
        Key = "SkinOutfitRainbow",
        Kind = "GamePass",
        Id = 2107823379,
        Price = 29,
        Icon = "rbxassetid://118963206698075",
        Look = "Outfit_Rainbow",
        Retired = true,
        Name = "Rainbow Outfit",
        Description = "A chromatic tuxedo that cycles through every color."
    },
    {
        Key = "SkinOutfitLava",
        Kind = "GamePass",
        Id = 2109262462,
        Price = 29,
        Icon = "rbxassetid://81751108135925",
        Look = "Outfit_Lava",
        Retired = true,
        Name = "Lava Suit",
        Description = "A suit of black rock and glowing lava."
    },
    {
        Key = "SkinFinishRainbow",
        Kind = "GamePass",
        Id = 2108747292,
        Price = 29,
        Icon = "rbxassetid://86927716946429",
        Look = "Finish_Rainbow",
        Retired = true,
        Name = "Rainbow Instrument",
        Description = "A chromatic finish that cycles through every color."
    },
    {
        Key = "SkinFinishLava",
        Kind = "GamePass",
        Id = 2109322451,
        Price = 29,
        Icon = "rbxassetid://135082950648052",
        Look = "Finish_Lava",
        Retired = true,
        Name = "Lava Instrument",
        Description = "A lava finish for every instrument."
    },
    {
        Key = "SkinStandRainbow",
        Kind = "GamePass",
        Id = 2105147875,
        Price = 29,
        Icon = "rbxassetid://135243135488519",
        Look = "Stand_Rainbow",
        Retired = true,
        Name = "Rainbow Stand and Chair",
        Description = "A chromatic stand and chair that cycle through every color."
    },
    {
        Key = "SkinStandLava",
        Kind = "GamePass",
        Id = 2108291400,
        Price = 29,
        Icon = "rbxassetid://106071556408549",
        Look = "Stand_Lava",
        Retired = true,
        Name = "Lava Stand and Chair",
        Description = "A lava music stand and chair on stage."
    },
    {
        Key = "GuaranteedSolo",
        Kind = "DevProduct",
        Id = 3737927161,
        Price = 34,
        Icon = "rbxassetid://73147372895398",
        Persistent = true,
        Name = "Guaranteed Solo",
        Description = "A solo of your own in a coming song. Saved until you play it."
    },
    {
        Key = "ImprovDuet",
        Kind = "DevProduct",
        Id = 3737927186,
        Price = 49,
        Icon = "rbxassetid://85413334564070",
        Retired = true,
        Name = "Improv Duet",
        Description = "2,500 Jazz Cash for looks and dances.",
        Grant = {
            JazzCash = 2500
        }
    },
    {
        Key = "FeaturedEncore",
        Kind = "DevProduct",
        Id = 3737927188,
        Price = 89,
        Icon = "rbxassetid://136177667623265",
        Persistent = true,
        Name = "Featured Encore",
        Description = "Everyone watches you feature in a full song. Saved until it plays."
    },
    {
        Key = "FeaturedDuet",
        Kind = "DevProduct",
        Id = 3747475995,
        Price = 89,
        Icon = "rbxassetid://0",
        Persistent = true,
        Name = "Duet",
        Description = "You and a friend feature in a full song together. Saved until it plays."
    },
    {
        Key = "SectionSpotlight",
        Kind = "DevProduct",
        Id = 0,
        Price = 39,
        Icon = "rbxassetid://0",
        Persistent = true,
        Retired = true,
        Name = "Section Spotlight",
        Description = "Spotlights and a stage banner for your whole section."
    },
    {
        Key = "TradingFours",
        Kind = "DevProduct",
        Id = 3737927192,
        Price = 19,
        Icon = "rbxassetid://104617073547033",
        Retired = true,
        Name = "Trading Fours",
        Description = "1,000 Jazz Cash for looks and dances.",
        Grant = {
            JazzCash = 1000
        }
    },
    {
        Key = "PrioritySongRequest",
        Kind = "DevProduct",
        Id = 3737927224,
        Price = 29,
        Icon = "rbxassetid://94962821743247",
        Persistent = true,
        Name = "Priority Song Request",
        Description = "Your song plays next. No vote needed."
    },
    {
        Key = "PerformanceDedication",
        Kind = "DevProduct",
        Id = 0,
        Price = 19,
        Icon = "rbxassetid://0",
        Persistent = true,
        Retired = true,
        Name = "Performance Dedication",
        Description = "The bandleader dedicates a song to a player who accepts."
    },
    {
        Key = "TomatoSingle",
        Kind = "DevProduct",
        Id = 0,
        Price = 5,
        Icon = "rbxassetid://0",
        Persistent = true,
        Retired = true,
        Entitlement = "TomatoBasket",
        Credits = 1,
        MaxSaved = 30,
        Name = "Tomato",
        Description = "1 tomato to throw at a soloist. Just for fun."
    },
    {
        Key = "TomatoBasket",
        Kind = "DevProduct",
        Id = 0,
        Price = 20,
        Icon = "rbxassetid://0",
        Persistent = true,
        Retired = true,
        Credits = 5,
        MaxSaved = 30,
        Name = "Tomato Basket",
        Description = "5 tomatoes to throw at a soloist. Just for fun."
    },
    {
        Key = "JazzCashPack",
        Kind = "DevProduct",
        Id = 3737927227,
        Price = 24,
        Icon = "rbxassetid://88305389614779",
        Name = "Small Jazz Cash Pack",
        Description = "1,000 Jazz Cash for looks and dances.",
        Grant = {
            JazzCash = 1000
        }
    },
    {
        Key = "JazzCashPackMedium",
        Kind = "DevProduct",
        Id = 3737927232,
        Price = 49,
        Icon = "rbxassetid://120890280525913",
        Name = "Medium Jazz Cash Pack",
        Description = "2,500 Jazz Cash for looks and dances.",
        Grant = {
            JazzCash = 2500
        }
    },
    {
        Key = "JazzCashPackLarge",
        Kind = "DevProduct",
        Id = 3737927279,
        Price = 149,
        Icon = "rbxassetid://136428002217471",
        Name = "Large Jazz Cash Pack",
        Description = "10,000 Jazz Cash for looks and dances. The best value.",
        Grant = {
            JazzCash = 10000
        }
    }
};
u1.List = u2;
u1.ByKey = {};

for _, v in u2 do
    u1.ByKey[v.Key] = v;
end;

u1.Starter = "KitRudolph";
u1.Kits = { "KitShattered", "LookOutfitRainbow", "KitFleur", "KitSombre", "KitCandyCane", "KitFestive", "KitSanta", "KitElf", "KitGrinch", "KitIce" };
u1.TEST_PLACE = 104144081829376;

function u1.TestHere(p3: boolean?, p4: number?) -- Line: 274
    -- upvalues: u1 (copy)
    if p3 == true then
        return true;
    end;

    if p4 == nil then
        local v5;
        v5, p4 = pcall(function() -- Line: 280
            return game.PlaceId;
        end);

        if not v5 then
            p4 = nil;
        end;
    end;

    return p4 == u1.TEST_PLACE;
end;

function u1.FreeTest(p6: any, p7: boolean?, p8: number?) -- Line: 292
    -- upvalues: u1 (copy)
    if p7 == true then
        return true;
    end;

    local v9;

    if type(p6) == "string" then
        v9 = u1.ByKey[p6];
    else
        v9 = false;
    end;

    if not (v9 and u1.TestHere(false, p8)) then
        return false;
    end;

    local v10;

    if v9.Kind == "DevProduct" then
        v10 = not v9.Retired and ((v9.Id == 0 or (v9.Soon == true or (v9.Key == "FeaturedDuet" or v9.GiftOf ~= nil))) and true or table.find(u1.Kits, v9.Key) ~= nil);
    else
        v10 = false;
    end;

    return v10;
end;

function u1.Unpriced(p11) -- Line: 305
    -- upvalues: u1 (copy)
    local v12;

    if type(p11) == "string" then
        v12 = u1.ByKey[p11];
    else
        v12 = false;
    end;

    if not v12 then
        return false;
    end;

    local v13;

    if v12.Kind == "DevProduct" then
        v13 = v12.Id == 0;
    else
        v13 = false;
    end;

    return v13;
end;

function u1.KitShown(p14: any, p15: boolean?) -- Line: 317
    -- upvalues: u1 (copy), Season (copy)
    local v16;

    if type(p14) == "string" then
        v16 = u1.ByKey[p14];
    else
        v16 = false;
    end;

    if not (v16 and (v16.Bundle ~= nil and (not v16.Retired and table.find(u1.Kits, v16.Key) ~= nil))) then
        return false;
    end;

    if v16.Season == "Xmas" and Season.Xmas ~= true then
        return false;
    end;

    if v16.Kind == "JazzCash" then
        return u1.CashKitSold(v16.Key);
    end;

    local v17;

    if v16.Kind == "DevProduct" then
        v17 = v16.Id ~= 0 and true or p15 == true;
    else
        v17 = false;
    end;

    return v17;
end;

function u1.GiftProduct(p18) -- Line: 335
    -- upvalues: u1 (copy), u2 (copy), Season (copy)
    local v19;

    if type(p18) == "string" then
        v19 = u1.ByKey[p18];
    else
        v19 = false;
    end;

    if not v19 or (v19.Retired or (v19.Soon or v19.Supply ~= nil)) then
        return nil;
    end;

    if v19.Kind == "GamePass" then
        for _, v in u2 do
            if v.GiftOf == v19.Key and not v.Retired then
                return v;
            end;
        end;

        return nil;
    end;

    if v19.Kind ~= "DevProduct" or (v19.Bundle == nil or v19.Season == "Xmas" and Season.Xmas ~= true) then
        return nil;
    end;

    if v19.Key == u1.Starter or table.find(u1.Kits, v19.Key) ~= nil then
        return v19;
    end;

    return nil;
end;

function u1.Giftable(p20: any, p21: boolean?) -- Line: 355
    -- upvalues: u1 (copy)
    local v22 = u1.GiftProduct(p20);
    local v23;

    if v22 == nil then
        v23 = false;
    else
        v23 = v22.Id ~= 0 and true or p21 == true;
    end;

    return v23;
end;

function u1.CashKitSold(p24) -- Line: 363
    -- upvalues: u1 (copy), Season (copy)
    local v25;

    if type(p24) == "string" then
        v25 = u1.ByKey[p24];
    else
        v25 = false;
    end;

    if v25 and (v25.Kind == "JazzCash" and (not v25.Retired and table.find(u1.Kits, v25.Key) ~= nil)) then
        return v25.Season ~= "Xmas" and true or Season.Xmas == true;
    end;

    return false;
end;

function u1.ById(p26: string, p27: number) -- Line: 371
    -- upvalues: u2 (copy)
    if p27 == 0 then
        return nil;
    end;

    for _, v in u2 do
        if v.Kind == p26 and v.Id == p27 then
            return v;
        end;
    end;

    return nil;
end;

u1.Dedications = { "This one is for %s. Thanks for listening!", "Happy birthday, %s!", "%s, this one swings just for you.", "For %s, the best seat in the house.", "Dedicated to %s. Welcome to the Jazz Club!", "%s requested it. Let\'s make it count!" };

return u1;