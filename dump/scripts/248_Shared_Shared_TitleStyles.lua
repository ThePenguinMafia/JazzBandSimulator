-- Decompiled with Potassium's decompiler.

local TitleSheet = require(script.Parent.TitleSheet);
local u1 = {
    Height = 22,
    HDSheets = { "rbxassetid://109799350579822", "rbxassetid://136776677234124", "rbxassetid://98049482196068", "rbxassetid://84755319461279" },
    OldSheets = { "rbxassetid://120268236015556", "rbxassetid://74662227693275", "rbxassetid://118237276718014" }
};
local v2 = #u1.HDSheets == TitleSheet.Sheets;

for _, v in u1.HDSheets do
    if not string.match(v, "^rbxassetid://%d+$") then
        v2 = false;
    end;
end;

u1.HD = v2;
local v3;

if v2 then
    v3 = u1.HDSheets;
else
    v3 = u1.OldSheets;
end;

u1.Sheets = v3;
local v4;

if v2 then
    v4 = TitleSheet.Ref;
else
    v4 = TitleSheet.Old.Ref;
end;

u1.Ref = v4;
local v5;

if v2 then
    v5 = TitleSheet.Plates;
else
    v5 = TitleSheet.Old.Plates;
end;

local v6 = {
    {
        Id = "Global_1",
        Name = "🥇 Global #1",
        Font = "JosefinSans",
        Weight = "Bold",
        Text = "#FFD766",
        Lit = "#FFFFFF",
        Stroke = "#3A2400",
        Anim = "Sheen",
        Period = 3.2,
        Shine = "#FFE9A8",
        Plate = v5.Global_1
    },
    {
        Id = "Global_2",
        Name = "🥈 Global #2",
        Font = "Garamond",
        Weight = "Bold",
        Text = "#DCE6F4",
        Lit = "#FFFFFF",
        Stroke = "#081230",
        Anim = "Sheen",
        Period = 3.8,
        Shine = "#CFE0FF",
        Plate = v5.Global_2
    },
    {
        Id = "Global_3",
        Name = "🥉 Global #3",
        Font = "Fondamento",
        Text = "#FFDC8A",
        Lit = "#FFFFFF",
        Stroke = "#3A0508",
        Anim = "Sheen",
        Period = 4.4,
        Shine = "#FFD9A0",
        Plate = v5.Global_3
    }
};

for i = 4, 10 do
    local v7 = {
        Font = "Oswald",
        Weight = "Medium",
        Text = "#F3E6B4",
        Lit = "#FFFFFF",
        Stroke = "#04240F",
        Anim = "Sheen",
        Period = 5,
        Shine = "#D8FFE4",
        Id = "Global_" .. i,
        Name = "Global #" .. i,
        Plate = v5.Global_4
    };

    if v2 then
        v7.Font = "SourceSans";
        v7.Weight = "Bold";
        v7.Italic = true;
        v7.Text = "#FCE4B4";
        v7.Stroke = "#04240F";
        v7.StrokeAlpha = 0.8;
        v7.StrokeSize = 1;
        v7.Shadow = 0.5;
        v7.Anim = nil;
    end;

    table.insert(v6, v7);
    local _ = i;
end;

u1.Global = v6;
local table_clone_ret = table.clone(v6[4]);
table_clone_ret.Id = "Global_Any";
table_clone_ret.Name = "Global #";
u1.GlobalAny = table_clone_ret;
local v8 = {
    {
        Id = "Title_Legend",
        Name = "Jazz Legend",
        Font = "Kalam",
        Weight = "Bold",
        Text = "#FFE3FF",
        Lit = "#FF8CFF",
        Stroke = "#E84CFF",
        StrokeAlpha = 0.35,
        StrokeSize = 1.6,
        Anim = "Neon",
        Period = 2.4,
        Plate = v5.Title_Legend
    },
    {
        Id = "Title_VIP",
        Name = "VIP of the Jazz Club",
        Font = "Bodoni",
        Weight = "Bold",
        Text = "#FFDC7A",
        Lit = "#FFFFFF",
        Stroke = "#2B1B00",
        Anim = "Sheen",
        Period = 4.2,
        Shine = "#FFE7A0",
        Plate = v5.Title_VIP
    },
    {
        Id = "Title_Masterclass",
        Name = "Masterclass",
        Font = "Merriweather",
        Weight = "Bold",
        Italic = true,
        Text = "#F4E6C2",
        Lit = "#FFFFFF",
        Stroke = "#000000",
        Anim = "Sheen",
        Period = 4.8,
        Shine = "#FFFFFF",
        Plate = v5.Title_Masterclass
    },
    {
        Id = "Title_Maestro",
        Name = "Maestro",
        Font = "SpecialElite",
        Text = "#F6DDB6",
        Lit = "#FFB868",
        Stroke = "#2A0F08",
        Anim = "Pulse",
        Period = 3,
        Plate = v5.Title_Maestro
    },
    {
        Id = "Title_Virtuoso",
        Name = "Virtuoso",
        Font = "Michroma",
        Text = "#E3E9F1",
        Lit = "#FFFFFF",
        Stroke = "#0C0E11",
        Anim = "Sheen",
        Period = 5.2,
        Plate = v5.Title_Virtuoso
    },
    {
        Id = "Title_FirstChair",
        Name = "First Chair",
        Font = "Bangers",
        Text = "#FFD98A",
        Lit = "#FFFFFF",
        Stroke = "#4A0A0A",
        Anim = "Marquee",
        Period = 0.9,
        Plate = v5.Title_FirstChair
    },
    {
        Id = "Title_Chops",
        Name = "Monster Chops",
        Font = "FredokaOne",
        Text = "#E4EFFF",
        Lit = "#7CC6FF",
        Stroke = "#041230",
        Anim = "Pulse",
        Period = 2.2,
        Plate = v5.Title_Chops
    },
    {
        Id = "Title_Session",
        Name = "Session Ace",
        Font = "DenkOne",
        Text = "#FFE3B0",
        Lit = "#FFFFFF",
        Stroke = "#3B0407",
        Anim = "Sheen",
        Period = 5.6,
        Plate = v5.Title_Session
    },
    {
        Id = "Title_Swing",
        Name = "Swing Royalty",
        Font = "PermanentMarker",
        Text = "#FFD27A",
        Lit = "#FFF8E0",
        Stroke = "#070F2A",
        Anim = "Sheen",
        Period = 6,
        Plate = v5.Title_Swing
    },
    {
        Id = "Title_Bandstand",
        Name = "Bandstand Veteran",
        Font = "Oswald",
        Weight = "Bold",
        Text = "#F2FFF7",
        Lit = "#FFE9A0",
        Stroke = "#04251C",
        Anim = "Sheen",
        Period = 6.4,
        Plate = v5.Title_Bandstand
    },
    {
        Id = "Title_Night",
        Name = "Night Owl",
        Font = "LuckiestGuy",
        Text = "#FFF4E8",
        Lit = "#FFD2A8",
        Stroke = "#3A0A0A",
        StrokeSize = 1.4,
        Anim = "Beat",
        Period = 1.2,
        Plate = v5.Title_Night
    },
    {
        Id = "Title_SectionRegular",
        Name = "Section Regular",
        Font = "PatrickHand",
        Text = "#F3E7CE",
        Lit = "#FFD9A0",
        Stroke = "#1E0A16",
        Anim = "Pulse",
        Period = 4,
        Plate = v5.Title_SectionRegular
    },
    {
        Id = "Title_Cat",
        Name = "Cool Cat",
        Font = "Nunito",
        Weight = "ExtraBold",
        Text = "#FFD98A",
        Lit = "#FFFFFF",
        Stroke = "#1A1204",
        Anim = "Sheen",
        Period = 7,
        Plate = v5.Title_Cat
    }
};
u1.Neutral = {
    Id = "",
    Name = "",
    Font = "GothamMedium",
    Text = "#F4F5F8",
    Stroke = "#24262B"
};
u1.NeutralFill = { "#3A3D45", "#24262B" };
u1.NeutralBorder = "#B8BEC8";
u1.List = v8;
u1.Order = { "Global_1", "Global_2", "Global_3", "Global_4" };
u1.ById = {};
u1.ByName = {};

for _, v in v6 do
    u1.ById[v.Id] = v;
    u1.ByName[v.Name] = v;
end;

for _, v in v8 do
    u1.ById[v.Id] = v;
    u1.ByName[v.Name] = v;
    table.insert(u1.Order, v.Id);
end;

u1.ById[table_clone_ret.Id] = table_clone_ret;
u1.ByName[table_clone_ret.Name] = table_clone_ret;
local u9 = {
    Id = "Title_Owner",
    Name = "Owner",
    Font = "GrenzeGotisch",
    Weight = "ExtraBold",
    Text = "#4A1410",
    Lit = "#C9862A",
    Stroke = "#FFF6E6",
    StrokeAlpha = 0.3,
    Anim = "Sheen",
    Period = 3.6,
    Shine = "#FFFFFF",
    Plate = v5.Title_Owner
};
u1.Owner = u9;
local v10 = {
    {
        Id = "Title_Santa",
        Name = "North Pole Maestro",
        NoText = true,
        Font = "GothamMedium",
        Text = "#FFF1C9",
        Stroke = "#3A0508",
        Period = 3.4,
        Shine = "#FFE9A8",
        Plate = v5.Title_Santa
    },
    {
        Id = "Title_Elf",
        Name = "Jingle Swing",
        NoText = true,
        Font = "GothamMedium",
        Text = "#FFF1C9",
        Stroke = "#0B2A12",
        Period = 3.9,
        Shine = "#FFF3C4",
        Plate = v5.Title_Elf
    }
};
u1.Season = v10;

for _, v in { u9, v10[1], v10[2] } do
    u1.ById[v.Id] = v;
    u1.ByName[v.Name] = v;
end;

u1.WardrobeOrder = { "Title_Cat", "Title_Night", "Title_Swing", "Title_Chops", "Title_Session", "Title_Virtuoso", "Title_Maestro", "Title_Legend", "Title_SectionRegular", "Title_Bandstand", "Title_FirstChair", "Title_Masterclass", "Title_VIP", "Title_Santa", "Title_Elf", "Title_Owner", "Global_Any", "Global_3", "Global_2", "Global_1" };

function u1.WardrobeRows(p11: boolean, p12: table?) -- Line: 230
    -- upvalues: u1 (copy), u9 (copy)
    local v13 = {};

    for _, v in u1.WardrobeOrder do
        v13[v] = true;
    end;

    local v14 = {};

    for _, v in u1.WardrobeOrder do
        if v == u9.Id then
            local v15 = v;

            for _, v7 in p12 or {} do
                if not v13[v7] then
                    table.insert(v14, v7);
                end;
            end;

            if p11 then
                table.insert(v14, v15);
            end;
        else
            table.insert(v14, v);
        end;
    end;

    return v14;
end;

local v16 = {
    Title_Legend = "#FFE9C2",
    Title_Maestro = "#FFE0B8",
    Title_Virtuoso = "#FFFFFF",
    Title_FirstChair = "#F1FFE6",
    Title_Chops = "#FFE3D6",
    Title_Session = "#E9FFE6",
    Title_Swing = "#FFE7C8",
    Title_Bandstand = "#FFE7C8",
    Title_Night = "#ECE6FF",
    Title_SectionRegular = "#FFF1D6",
    Title_Cat = "#FFF1D6"
};
u1.FaintShine = 0.82;

if v2 then
    for _, v in {
        v6[1],
        v6[2],
        v6[3],
        u9,
        v10[1],
        v10[2],
        table.unpack(v8)
    } do
        v.NoText = true;
        v.Anim = nil;

        if not v.Shine then
            local FaintShine = u1.FaintShine;
            v.Shine = v16[v.Id] or "#FFF1D6";
            v.ShineAlpha = FaintShine;
        end;
    end;
end;

function u1.Get(p17: string?) -- Line: 272
    -- upvalues: u1 (copy)
    if p17 == nil then
        return u1.Neutral;
    end;

    return u1.ByName[p17] or (u1.ById[p17] or u1.Neutral);
end;

local u18 = {};

function u1.Color(p19: string) -- Line: 280
    -- upvalues: u18 (copy)
    local v20 = u18[p19];

    if not v20 then
        v20 = Color3.fromHex(p19);
        u18[p19] = v20;
    end;

    return v20;
end;

local v21;

if v2 then
    local v22 = 0;

    for _, v in v5 do
        v22 = math.max(v22, v.Rect[4] / (v.Ref or u1.Ref));
    end;

    v21 = math.ceil(v22 * 100 - 1e-6) / 100;
else
    v21 = 1.75;
end;

u1.Tallest = v21;
local u23 = 0;

for _, v in u1.ById do
    local Plate = v.Plate;

    if Plate then
        u23 = math.max(u23, Plate.Rect[3] / (Plate.Ref or u1.Ref));
    end;
end;

u1.Widest = u23;

function u1.FitHeight(p24: number, p25: number?, p26: number?, p27: boolean?, p28: number?) -- Line: 318
    -- upvalues: u23 (ref)
    if p27 and u23 > 0 then
        p25 = math.max(p25 or 0, u23 * p24);
    end;

    if not (p26 and (p25 and p26 + 1 < p25)) then
        return p24;
    end;

    local math_floor_ret = math.floor(p24 * p26 / p25);
    local math_min_ret = math.min(p28 or 0, p24);

    return math.clamp(math_floor_ret, math_min_ret, p24);
end;

function u1.Layout(p29: table, p30: number) -- Line: 333
    -- upvalues: u1 (copy)
    local Plate = p29.Plate;

    if not Plate then
        return nil;
    end;

    local v31 = p30 / (Plate.Ref or u1.Ref);
    local v32 = (Plate.Body[1] + Plate.Body[2]) / 2;

    return {
        K = v31,
        Width = Plate.Rect[3] * v31,
        Above = math.max(0, v32 * v31 - p30 / 2),
        Below = math.max(0, (Plate.Rect[4] - v32) * v31 - p30 / 2),
        Text = {
            Plate.Text[1] * v31,
            Plate.Text[2] * v31 - (v32 * v31 - p30 / 2),
            (Plate.Text[3] - Plate.Text[1]) * v31,
            (Plate.Text[4] - Plate.Text[2]) * v31
        },
        TextSize = Plate.Size * v31
    };
end;

return u1;