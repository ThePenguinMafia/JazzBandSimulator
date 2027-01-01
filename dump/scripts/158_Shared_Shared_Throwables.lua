-- Decompiled with Potassium's decompiler.

local u1 = {
    Pass = "Throwables",
    SideOf = {
        Flower = "Positive",
        Tomato = "Negative"
    },
    KindOf = {
        Positive = "Flower",
        Negative = "Tomato"
    },
    Default = {
        Positive = "DefaultRose",
        Negative = "DefaultTomato"
    },
    MAX_ID = 24,
    List = {
        {
            Id = "DefaultRose",
            Side = "Positive",
            Name = "Rose",
            Short = "Rose",
            Free = true,
            Icon = "rbxassetid://139272925442608"
        },
        {
            Id = "GoldenRose",
            Side = "Positive",
            Name = "Golden Rose",
            Short = "Gold",
            Icon = "rbxassetid://105002216638242",
            Model = "GoldenRose",
            Act = "Rose",
            Target = "Seat",
            Scale = 1,
            Impact = 5,
            Fade = 0.8,
            Word = "Your golden rose landed!"
        },
        {
            Id = "CashStack",
            Side = "Positive",
            Name = "Stack of Cash",
            Short = "Cash",
            Icon = "rbxassetid://105831061149727",
            Model = "CashStack",
            Act = "Cash",
            Target = "Chest",
            Scale = 1,
            Flight = 0.45,
            Impact = 1.2,
            Fade = 0.35,
            Bits = 7,
            Word = "It\'s raining cash!"
        },
        {
            Id = "GoldenStar",
            Side = "Positive",
            Name = "Golden Star",
            Short = "Star",
            Icon = "rbxassetid://126903847511614",
            Model = "GoldenStar",
            Act = "Star",
            Target = "Head",
            Scale = 1,
            Flight = 0.45,
            Impact = 1,
            Fade = 0.6,
            Bits = 4,
            Word = "You gave them a star!"
        },
        {
            Id = "ConfettiBomb",
            Side = "Positive",
            Name = "Confetti Bomb",
            Short = "Confetti",
            Icon = "rbxassetid://107383900959532",
            Model = "ConfettiBomb",
            Act = "Confetti",
            Target = "Head",
            Scale = 1,
            Flight = 0.4,
            Impact = 1.3,
            Fade = 0.4,
            Bits = 16,
            Word = "Pop! Confetti!"
        },
        {
            Id = "DefaultTomato",
            Side = "Negative",
            Name = "Tomato",
            Short = "Tomato",
            Free = true,
            Icon = "rbxassetid://95762237585602"
        },
        {
            Id = "BananaPeel",
            Side = "Negative",
            Name = "Banana Peel",
            Short = "Banana",
            Icon = "rbxassetid://106175329424681",
            Model = "BananaPeel",
            Act = "Banana",
            Target = "Chest",
            Scale = 1,
            Flight = 0.45,
            Impact = 1.2,
            Fade = 0.35,
            Word = "Slip!"
        },
        {
            Id = "FoldingChair",
            Side = "Negative",
            Name = "Foldable Chair",
            Short = "Chair",
            Icon = "rbxassetid://79137318964702",
            Model = "FoldingChair",
            Act = "Chair",
            Target = "Chest",
            Scale = 1.19,
            Flight = 0.5,
            Impact = 1.2,
            Fade = 0.35,
            Word = "Clang!"
        },
        {
            Id = "FlipFlop",
            Side = "Negative",
            Name = "Flip-Flop",
            Short = "Flip-Flop",
            Icon = "rbxassetid://73102402067042",
            Model = "FlipFlop",
            Act = "FlipFlop",
            Target = "Chest",
            Scale = 1,
            Flight = 0.4,
            Impact = 1.1,
            Fade = 0.35,
            Word = "Slap!"
        },
        {
            Id = "Brick",
            Side = "Negative",
            Name = "Brick",
            Short = "Brick",
            Icon = "rbxassetid://79708527386950",
            Model = "Brick",
            Act = "Brick",
            Target = "Head",
            Scale = 0.9,
            Flight = 0.5,
            Impact = 1.4,
            Fade = 0.35,
            Bits = 3,
            Word = "Thud!"
        }
    },
    ById = {}
};

for _, v in u1.List do
    u1.ById[v.Id] = v;
end;

function u1.Defaults() -- Line: 73
    -- upvalues: u1 (copy)
    return table.clone(u1.Default);
end;

function u1.Equipped(p2: any, p3: string) -- Line: 78
    -- upvalues: u1 (copy)
    local v4;

    if type(p2) == "table" then
        v4 = p2[p3];
    else
        v4 = nil;
    end;

    local v5;

    if type(v4) == "string" then
        v5 = u1.ById[v4];
    else
        v5 = nil;
    end;

    if v5 == nil or v5.Side ~= p3 then
        return u1.Default[p3];
    end;

    return v5.Id;
end;

function u1.NeedsPass(p6) -- Line: 85
    -- upvalues: u1 (copy)
    for i, v in u1.Default do
        if u1.Equipped(p6, i) ~= v then
            return true;
        end;
    end;

    return false;
end;

function u1.Shown(p7: any, p8: string, p9: boolean?) -- Line: 95
    -- upvalues: u1 (copy)
    local v10 = u1.SideOf[p8];

    if v10 == nil or p9 ~= true then
        return nil;
    end;

    local v11 = u1.Equipped(p7, v10);

    if v11 == u1.Default[v10] then
        return nil;
    end;

    return v11;
end;

function u1.Price(p12: number?, p13: string?) -- Line: 106
    if p13 == nil then
        return p12;
    end;

    return nil;
end;

function u1.Repair(p14) -- Line: 112
    -- upvalues: u1 (copy)
    local Throwables = p14.Throwables;

    if type(Throwables) ~= "table" then
        p14.Throwables = u1.Defaults();

        return Throwables == nil and 0 or 1;
    end;

    local v15 = 0;

    for i, v in u1.Default do
        local v16 = Throwables[i];
        local v17;

        if type(v16) == "string" then
            v17 = u1.ById[v16];
        else
            v17 = nil;
        end;

        if type(v16) ~= "string" or (#v16 == 0 or (#v16 > u1.MAX_ID or v17 ~= nil and v17.Side ~= i)) then
            Throwables[i] = v;
            v15 = v15 + 1;
        end;
    end;

    return v15;
end;

return u1;