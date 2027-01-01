-- Decompiled with Potassium's decompiler.

local MarketplaceService = game:GetService("MarketplaceService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local GuiService = game:GetService("GuiService");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local Config = require(Shared.Config);
local Products = require(Shared.Products);
local Songs = require(Shared.Songs);
local Timing = require(Shared.Timing);
local Instruments = require(Shared.Instruments);
local DuetRules = require(Shared.DuetRules);
local FireWord = require(script.Parent:WaitForChild("FireWord"));
local DiffLock = require(script.Parent:WaitForChild("DiffLock"));
local SongPreview = require(script.Parent:WaitForChild("SongPreview"));
local u1 = {
    KEY = "FeaturedDuet",
    BUSY_ATTR = "JBS_StageBusy"
};

local function duetsModule() -- Line: 43
    -- upvalues: Shared (copy)
    local Duets = Shared:FindFirstChild("Duets");

    if not Duets then
        return nil;
    end;

    local success, result = pcall(require, Duets);

    if success and type(result) == "table" then
        return result;
    end;

    return nil;
end;

function u1.InstrumentName(p2) -- Line: 53
    -- upvalues: Instruments (copy)
    if type(p2) ~= "string" then
        return "";
    end;

    local success, result = pcall(Instruments.Get, p2);

    if success and (type(result) == "table" and type(result.Name) == "string") then
        return result.Name;
    end;

    return p2;
end;

function u1.Normalize(p3) -- Line: 65
    -- upvalues: Instruments (copy)
    if type(p3) ~= "table" or (type(p3.SongId) ~= "string" or type(p3.Chairs) ~= "table") then
        return nil;
    end;

    local v4 = {};

    for i = 1, 2 do
        local v5 = p3.Chairs[i];

        if type(v5) ~= "string" then
            return nil;
        end;

        local v6;

        if type(p3.Instruments) == "table" then
            v6 = p3.Instruments[v5] or nil;
        else
            v6 = nil;
        end;

        local v7;

        if type(p3.Names) == "table" then
            v7 = p3.Names[v5] or nil;
        else
            v7 = nil;
        end;

        local v8 = {
            Chair = v5,
            Instrument = v6
        };

        if type(v7) == "string" and v7 ~= "" then
            v6 = v7;
        elseif type(v6) == "string" then
            local success, result = pcall(Instruments.Get, v6);

            if success and (type(result) == "table" and type(result.Name) == "string") then
                v6 = result.Name;
            end;
        else
            v6 = "";
        end;

        v8.Name = v6;
        v4[i] = v8;
        local _ = i;
    end;

    local v9 = {
        SongId = p3.SongId
    };
    local v10;

    if type(p3.Title) == "string" then
        v10 = p3.Title;
    else
        v10 = p3.SongId;
    end;

    v9.Title = v10;
    v9.Parts = v4;
    v9.Entry = p3;

    return v9;
end;

function u1.Offers() -- Line: 83
    -- upvalues: u1 (copy), Shared (copy)
    local MockOffers = u1.MockOffers;

    if MockOffers == nil then
        local Duets = Shared:FindFirstChild("Duets");
        local u11;

        if Duets then
            local v12;
            v12, u11 = pcall(require, Duets);

            if not v12 or type(u11) ~= "table" then
                u11 = nil;
            end;
        else
            u11 = nil;
        end;

        local success, result = pcall(function() -- Line: 87
            -- upvalues: u11 (copy)
            return not (u11 and u11.Offer) and {} or u11.Offer();
        end);
        MockOffers = (not success or type(result) ~= "table") and {} or result;
    end;

    local v13 = {};

    for _, v in MockOffers do
        local v14 = u1.Normalize(v);

        if v14 then
            table.insert(v13, v14);
        end;
    end;

    return v13;
end;

local function product() -- Line: 102
    -- upvalues: Products (copy), u1 (copy)
    return Products.ByKey[u1.KEY];
end;

function u1.Soon(p15) -- Line: 112
    -- upvalues: Products (copy), u1 (copy)
    local v16 = Products.ByKey[u1.KEY];

    return (v16 == nil or not (p15 or v16.Soon ~= true and v16.Id ~= 0)) and true or #u1.Offers() == 0;
end;

function u1.FreeOf(p17, p18) -- Line: 124
    if type(p18) == "table" and type(p18.Free) == "number" then
        local math_floor_ret = math.floor(p18.Free);

        return math.max(0, math_floor_ret);
    end;

    local v19 = tonumber(p17) or 0;
    local math_floor_ret = math.floor(v19);
    local math_max_ret = math.max(0, math_floor_ret);

    if type(p18) == "table" then
        if p18.Awaiting ~= nil or p18.State == "Awaiting" then
            math_max_ret = math_max_ret - 1;
        end;

        if not (p18.State ~= "Queued" and p18.State ~= "Scheduled" or p18.AsPartner) then
            math_max_ret = math_max_ret - 1;
        end;
    end;

    return math.max(0, math_max_ret);
end;

local u20 = {
    Stage = "Has a stage moment coming up",
    Invite = "Answering another invite",
    Loading = "Still loading",
    Featured = "On stage now"
};

function u1.BusyText(p21) -- Line: 147
    -- upvalues: u20 (copy)
    if type(p21) == "string" and p21 ~= "" then
        return u20[p21] or p21;
    end;

    return nil;
end;

function u1.ShortName(p22, p23) -- Line: 155
    local v24 = tostring(p22 or "");

    if #v24 <= p23 then
        return v24;
    end;

    while p23 > 0 do
        local string_byte_ret = string.byte(v24, p23 + 1);

        if string_byte_ret == nil or (string_byte_ret < 128 or string_byte_ret >= 192) then
            break;
        end;

        p23 = p23 - 1;
    end;

    return string.sub(v24, 1, p23);
end;

function u1.Parts(p25, p26) -- Line: 172
    if type(p25) ~= "table" or type(p25.Parts) ~= "table" then
        return nil, nil;
    end;

    if p26 then
        return p25.Parts[2], p25.Parts[1];
    end;

    return p25.Parts[1], p25.Parts[2];
end;

function u1.Summary(p27, p28, p29, p30, p31) -- Line: 183
    -- upvalues: u1 (copy), Timing (copy)
    if type(p27) ~= "table" then
        return "";
    end;

    local v32, v33 = u1.Parts(p27, p28);

    if not v32 then
        return p27.Title or "";
    end;

    local function side(p34, p35, p36) -- Line: 191
        -- upvalues: Timing (ref)
        local v37 = Timing.DifficultyName(p36);

        return p34 .. ": " .. p35.Name .. (v37 == "" and "" or ", " .. v37);
    end;

    local string_format = string.format;
    local Title = p27.Title;
    local v38 = Timing.DifficultyName(p29);
    local v39 = "You" .. ": " .. v32.Name .. (v38 == "" and "" or ", " .. v38);
    local v40 = u1.ShortName(p30 or "Partner", 20);
    local v41 = Timing.DifficultyName(p31);

    return string_format("%s · %s · %s", Title, v39, v40 .. ": " .. v33.Name .. (v41 == "" and "" or ", " .. v41));
end;

function u1.SecondsLeft(p42, p43) -- Line: 199
    local v44 = tonumber(p42);

    if not v44 then
        return nil;
    end;

    if v44 < 1000000 then
        return math.max(0, v44);
    end;

    local v45 = v44 - (tonumber(p43) or 0);

    return math.max(0, v45);
end;

function u1.SendText(p46) -- Line: 213
    -- upvalues: u1 (copy)
    if p46.Out then
        local string_format = string.format;
        local v47 = u1.ShortName(p46.Out.Name or "your partner", 14);
        local v48 = tonumber(p46.Out.Left) or 0;

        return string_format("Waiting for %s... %d s", v47, (math.ceil(v48))), false;
    end;

    if p46.Waiting then
        return p46.Waiting, false;
    end;

    if p46.Step == 1 then
        return "Choose a partner", false;
    end;

    if p46.Step == 2 then
        return p46.Picked and "Next" or "Pick a song", p46.Picked ~= nil;
    end;

    if not p46.Picked then
        return "Pick a song", false;
    end;

    if (tonumber(p46.Free) or 0) > 0 then
        return "Send Duet", true;
    end;

    return "Send Duet · " .. tostring(p46.Price or "R$ 89"), true;
end;

function u1.CardButton(p49, p50, p51) -- Line: 233
    -- upvalues: u1 (copy)
    if p51 then
        return "Coming soon", false, "Ghost";
    end;

    if type(p50) == "table" then
        if p50.State == "Scheduled" then
            return "Playing", false, "Gold";
        end;

        if p50.State == "Queued" then
            return "Queued", false, "Gold";
        end;

        if p50.Awaiting ~= nil or p50.State == "Awaiting" then
            return "Waiting...", true, "Gold";
        end;
    end;

    return u1.FreeOf(p49, p50) > 0 and "Use saved Duet" or "Start a Duet", true, "Gold";
end;

local function songTitle(p52) -- Line: 249
    -- upvalues: Songs (copy)
    local v53;

    if type(p52) == "string" then
        v53 = Songs.ById[p52];
    else
        v53 = false;
    end;

    return v53 and v53.Title or nil;
end;

function u1.StatusLine(p54, p55, p56) -- Line: 255
    -- upvalues: u1 (copy)
    if type(p55) == "table" and p55.AsPartner then
        local v57 = type(p55.With) ~= "string" and "" or " with " .. u1.ShortName(p55.With, 16);

        if p55.State == "Scheduled" then
            return "Playing now" .. v57;
        end;

        if p55.State == "Queued" then
            return ((tonumber(p55.Place) or 1) <= 1 and "Up next" or string.format("Number %d in line", p55.Place)) .. v57;
        end;
    end;

    local v58 = tonumber(p54) or 0;
    local math_floor_ret = math.floor(v58);

    return p56(math.max(0, math_floor_ret), p55);
end;

function u1.CreditDetail(p59) -- Line: 268
    -- upvalues: Songs (copy)
    if type(p59) ~= "table" then
        return nil;
    end;

    local v60 = (type(p59.With) ~= "string" or p59.With == "") and "" or " with " .. p59.With;
    local SongId = p59.SongId;
    local v61;

    if type(SongId) == "string" then
        v61 = Songs.ById[SongId];
    else
        v61 = false;
    end;

    local v62 = v61 and v61.Title or nil;

    if p59.State == "Scheduled" then
        return "Playing now.";
    end;

    if p59.State == "Queued" then
        return ((tonumber(p59.Place) or 1) <= 1 and "Up next" or string.format("Number %d in line", p59.Place)) .. v60 .. (not v62 and "." or ": " .. v62 .. ".");
    end;

    if p59.Awaiting == nil and p59.State ~= "Awaiting" then
        return p59.State == "Available" and "Start a Duet in the shop: choose a partner and a song." or nil;
    end;

    return "Waiting for " .. tostring(p59.Awaiting or "your partner") .. " to answer.";
end;

function u1.AnswerText(p63) -- Line: 287
    -- upvalues: u1 (copy)
    if type(p63) ~= "table" then
        return "";
    end;

    if type(p63.Text) == "string" and p63.Text ~= "" then
        return p63.Text;
    end;

    local v64 = u1.ShortName((type(p63.Name) ~= "string" or p63.Name == "") and "Your partner" or p63.Name, 20);
    local Result = p63.Result;

    if Result == "Accepted" then
        return v64 .. " said yes! Your Duet is coming up.";
    end;

    if Result == "Declined" then
        return v64 .. " said no this time. Your Duet is saved: invite someone else in the shop.";
    end;

    if Result == "Expired" then
        return v64 .. " didn\'t answer. Your Duet is saved.";
    end;

    if Result == "Left" then
        return v64 .. " left the server. Your Duet is saved.";
    end;

    return Result ~= "Busy" and (Result == "Cancelled" and "The Duet invite was taken back." or "Your Duet is saved.") or v64 .. " has a stage moment coming up. Your Duet is saved.";
end;

local function esc(p65) -- Line: 312
    return string.gsub(tostring(p65), "[&<>]", {
        ["&"] = "&amp;",
        ["<"] = "&lt;",
        [">"] = "&gt;"
    });
end;

local function partName(p66) -- Line: 317
    -- upvalues: Instruments (copy)
    if type(p66) ~= "string" or p66 == "" then
        return nil;
    end;

    local success, result = pcall(Instruments.Get, p66);

    if success and (type(result) == "table" and type(result.Name) == "string") then
        return result.Name;
    end;

    return p66;
end;

function u1.InviteText(p67) -- Line: 331
    -- upvalues: u1 (copy), Timing (copy), DuetRules (copy), Songs (copy), Instruments (copy)
    if type(p67) ~= "table" then
        return "";
    end;

    local function bold(p68) -- Line: 335
        return "<b>" .. string.gsub(tostring(p68), "[&<>]", {
            ["&"] = "&amp;",
            ["<"] = "&lt;",
            [">"] = "&gt;"
        }) .. "</b>";
    end;

    local v69 = u1.ShortName((type(p67.From) ~= "string" or p67.From == "") and "A player" or p67.From, 20);
    local v70 = Timing.DifficultyName(p67.Difficulty);
    local InviteText = DuetRules.InviteText;
    local v71 = "<b>" .. string.gsub(tostring(v69), "[&<>]", {
        ["&"] = "&amp;",
        ["<"] = "&lt;",
        [">"] = "&gt;"
    }) .. "</b>";
    local Title = p67.Title;

    if not Title then
        local SongId = p67.SongId;
        local v72;

        if type(SongId) == "string" then
            v72 = Songs.ById[SongId];
        else
            v72 = false;
        end;

        Title = v72 and v72.Title or nil or "a song";
    end;

    local v73 = "<b>" .. string.gsub(tostring(Title), "[&<>]", {
        ["&"] = "&amp;",
        ["<"] = "&lt;",
        [">"] = "&gt;"
    }) .. "</b>";
    local Part = p67.Part;

    if type(Part) == "string" and Part ~= "" then
        local success, result = pcall(Instruments.Get, Part);

        if success and (type(result) == "table" and type(result.Name) == "string") then
            Part = result.Name;
        end;
    else
        Part = nil;
    end;

    local v74 = "<b>" .. string.gsub(tostring(Part or "your part"), "[&<>]", {
        ["&"] = "&amp;",
        ["<"] = "&lt;",
        [">"] = "&gt;"
    }) .. "</b>";
    local v75 = "<b>" .. string.gsub(tostring(v70 == "" and "your level" or v70), "[&<>]", {
        ["&"] = "&amp;",
        ["<"] = "&lt;",
        [">"] = "&gt;"
    }) .. "</b>";
    local FromPart = p67.FromPart;

    if type(FromPart) == "string" and FromPart ~= "" then
        local success, result = pcall(Instruments.Get, FromPart);

        if success and (type(result) == "table" and type(result.Name) == "string") then
            FromPart = result.Name;
        end;
    else
        FromPart = nil;
    end;

    return InviteText(v71, v73, v74, v75, string.gsub(tostring(FromPart or "the other part"), "[&<>]", {
        ["&"] = "&amp;",
        ["<"] = "&lt;",
        [">"] = "&gt;"
    }), p67.PartInstrument, p67.FromInstrument);
end;

function u1.Card(p76, p77) -- Line: 346
    -- upvalues: u1 (copy), Products (copy), RunService (copy)
    local Kit = p76.Kit;
    p77.DuetCard = true;
    p77.DuetSoon = u1.Soon(Products.TestHere(RunService:IsStudio()));
    local Label = p77.Buy.Label;
    local Label2 = p77.Buy.Label;
    local UDim2_new_ret = UDim2.new(1, -8, 1, 0);
    local UDim2_fromOffset_ret = UDim2.fromOffset(4, 0);
    Label.Size = UDim2_new_ret;
    Label2.Position = UDim2_fromOffset_ret;
    Kit.scaleDown(p77.Buy.Label, 13);
    p77.Price = Kit.new("Frame", {
        Name = "Price",
        BorderSizePixel = 0,
        BackgroundTransparency = 0.25,
        ZIndex = 12,
        AnchorPoint = Vector2.new(0, 1),
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 34),
        BackgroundColor3 = Color3.fromRGB(16, 10, 6),
        Parent = p77.Face
    }, { Kit.corner(Kit.Theme.Radius.Pill), Kit.stroke("AccentBright", 1.5, 0.35), Kit.pad(0, 14, 0, 14) });
    p77.PriceText = Kit.text({
        Name = "Number",
        Text = "",
        Font = "Display",
        Size = 22,
        Color = "AccentBright",
        Z = 13,
        Wrap = false,
        Dim = UDim2.new(0, 0, 1, 0),
        Auto = Enum.AutomaticSize.X,
        Parent = p77.Price
    });
end;

function u1.PlaceCard(p78, p79, p80, p81, p82, p83) -- Line: 361
    local v84 = p80 == "Row";
    p79.Price.Size = UDim2.fromOffset(0, v84 and 28 or 34);
    p79.Price.Position = UDim2.fromOffset(p81 + 6, p82 + p83 - 6);
    p78.minText(p79.PriceText, v84 and 17 or 22);
    p78.minText(p79.Buy.Label, p80 == "Wide" and 22 or (v84 and 17 or 19));
end;

function u1.RefreshCard(p85, p86, p87, p88, p89) -- Line: 369
    -- upvalues: u1 (copy)
    local v90, v91, v92 = u1.CardButton(p87, p88, p86.DuetSoon);
    p85.setButtonText(p86.Buy, v90);
    p85.setStyle(p86.Buy, v92);
    p85.setEnabled(p86.Buy, v91);
    local Price = p86.Price;
    local v93 = not p86.DuetSoon;

    if v93 then
        if v91 then
            if u1.FreeOf(p87, p88) == 0 then
                v91 = v90 == "Start a Duet";
            else
                v91 = false;
            end;
        end;
    else
        v91 = v93;
    end;

    Price.Visible = v91;
    p86.PriceText.Text = p89;
end;

function u1.SongGrid(p94, p95) -- Line: 389
    local v96 = tonumber(p95) or 0;
    local v97 = math.ceil(v96) + 102 + 4;
    local math_floor_ret = math.floor((p94 + 8) / (v97 + 8));
    local math_clamp_ret = math.clamp(math_floor_ret, 1, 3);

    return math_clamp_ret, math.floor((p94 - (math_clamp_ret - 1) * 8) / math_clamp_ret);
end;

function u1.DiffPlaces(u98, p99, p100) -- Line: 397
    -- upvalues: Config (copy)
    local v101 = p100 or #Config.Difficulties;

    local function widthOf(p102) -- Line: 399
        -- upvalues: u98 (copy)
        return (u98 - (p102 - 1) * 6) / p102;
    end;

    local v103 = 1;

    while v103 < v101 do
        local math_ceil_ret = math.ceil(v101 / v103);

        if (u98 - (math_ceil_ret - 1) * 6) / math_ceil_ret >= 100 then
            break;
        end;

        v103 = v103 + 1;
    end;

    local math_ceil_ret = math.ceil(v101 / v103);
    local v104 = 0;
    local v105 = {};

    for i = 1, v103 do
        local v106 = v101 // v103 + (i <= v101 % v103 and 1 or 0);
        local v107 = (u98 - (v106 - 1) * 6) / v106;
        local v108 = i;

        for i2 = 1, v106 do
            v104 = v104 + 1;
            local math_floor_ret = math.floor((i2 - 1) * (v107 + 6) + 0.5);
            local math_floor_ret2 = math.floor((i2 - 1) * (v107 + 6) + v107 + 0.5);
            v105[v104] = { math_floor_ret, (v108 - 1) * (p99 + 6), math_floor_ret2 - math_floor_ret };
            local _ = i2;
        end;
    end;

    return v105, v103 * (p99 + 6) - 6, (u98 - (math_ceil_ret - 1) * 6) / math_ceil_ret < 118;
end;

function u1.Start(u109, u110) -- Line: 420
    -- upvalues: Products (copy), u1 (copy), RunService (copy), Players (copy), GuiService (copy), Config (copy), FireWord (copy), DiffLock (copy), SongPreview (copy), Songs (copy), Timing (copy), MarketplaceService (copy)
    local Kit = u109.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local State = u110.State;
    local u111 = Products.ByKey[u1.KEY];
    local u112 = Products.TestHere(RunService:IsStudio());
    local u113 = {
        Step = 1,
        Token = 0,
        OutToken = 0,
        SongWords = 160,
        SongToken = 0,
        Cells = {},
        Cards = {},
        Diffs = { {}, {} },
        Locks = {},
        Links = {},
        Invites = {},
        Done = {},
        Received = {}
    };
    u1.State = u113;
    local u115 = u109.Window({
        Name = "Duet",
        Title = "Duet",
        NarrowMaxH = 900,
        Modal = true,
        MaxSize = Vector2.new(900, 620),

        Selection = function() -- Line: 437, Name: Selection
            -- upvalues: u113 (copy)
            return u113.PadTarget();
        end,

        OnOpen = function(p114) -- Line: 440, Name: OnOpen
            -- upvalues: u113 (copy)
            u113.Open(p114);
        end,

        OnClose = function() -- Line: 443, Name: OnClose
            -- upvalues: u113 (copy)
            u113.Closed();
        end
    });
    local Body = u115.Body;
    u1.Window = u115;

    local function profile() -- Line: 450
        -- upvalues: State (copy)
        return State.Profile or {};
    end;

    local function credit() -- Line: 453
        -- upvalues: State (copy), u1 (ref)
        return ((State.Profile or {}).Credits or {})[u1.KEY];
    end;

    local function free() -- Line: 456
        -- upvalues: u1 (ref), State (copy)
        return u1.FreeOf(((State.Profile or {}).Entitlements or {})[u1.KEY] or 0, ((State.Profile or {}).Credits or {})[u1.KEY]);
    end;

    local function pressable(p116, u117) -- Line: 464
        -- upvalues: Kit (copy), Theme (copy)
        p116.MouseEnter:Connect(function() -- Line: 465
            -- upvalues: Kit (ref), u117 (copy), Theme (ref)
            Kit.tween(u117, Theme.Motion.Hover, {
                Scale = 1.02
            });
            Kit.sound("Hover");
        end);
        p116.MouseLeave:Connect(function() -- Line: 469
            -- upvalues: Kit (ref), u117 (copy), Theme (ref)
            Kit.tween(u117, Theme.Motion.Hover, {
                Scale = 1
            });
        end);
        p116.MouseButton1Down:Connect(function() -- Line: 472
            -- upvalues: Kit (ref), u117 (copy), Theme (ref)
            Kit.tween(u117, Theme.Motion.Press, {
                Scale = 0.97
            });
        end);
        p116.MouseButton1Up:Connect(function() -- Line: 475
            -- upvalues: Kit (ref), u117 (copy), Theme (ref)
            Kit.tween(u117, Theme.Motion.Hover, {
                Scale = 1
            }, Theme.Motion.EaseBack);
        end);
    end;

    local function cellList(p118, p119) -- Line: 479
        -- upvalues: Kit (copy)
        local v120 = Kit.scroll({
            Kind = "List",
            Name = p118,
            Parent = p119
        });
        v120.ZIndex = 7;
        Kit.pad(4, 10, 6, 4).Parent = v120;
        local v121 = Kit.grid(UDim2.fromOffset(220, 64), 8);
        v121.HorizontalAlignment = Enum.HorizontalAlignment.Left;
        v121.Parent = v120;
        Kit.ownCanvasY(v120, v121);

        return v120, v121;
    end;

    local function cell(p122, p123, p124) -- Line: 489
        -- upvalues: new (copy), Kit (copy), Theme (copy), pressable (copy)
        local v125 = new("TextButton", {
            Text = "",
            AutoButtonColor = false,
            BorderSizePixel = 0,
            ZIndex = 8,
            Selectable = true,
            Name = p122,
            LayoutOrder = p124,
            SelectionImageObject = Kit.SelectionRing,
            Paint = {
                BackgroundColor3 = "PanelLift"
            },
            Parent = p123
        }, { Kit.corner(Theme.Radius.Medium), Kit.stroke("StrokeSoft", 1.5, 0.4) });
        pressable(v125, new("UIScale", {
            Scale = 1,
            Parent = v125
        }));

        return v125;
    end;

    u113.For = new("Frame", {
        Name = "With",
        BackgroundTransparency = 1,
        ZIndex = 8,
        Parent = Body
    });
    u113.ForPic = Kit.portrait({
        Size = 36,
        Z = 9,
        Parent = u113.For
    });
    u113.ForName = Kit.text({
        Name = "Name",
        Text = "",
        Font = "BodyBold",
        Size = 18,
        Z = 9,
        Truncate = true,
        Wrap = false,
        Parent = u113.For
    });
    Kit.scaleDown(u113.ForName, 13);
    u113.Change = Kit.button({
        Name = "Change",
        Text = "Change",
        Style = "Ghost",
        TextSize = 16,
        Z = 9,
        Parent = u113.For,

        OnClick = function() -- Line: 503, Name: OnClick
            -- upvalues: u113 (copy)
            u113.Go(1);
        end
    });
    local v126, v127 = cellList("Players", Body);
    u113.People = v126;
    u113.PeopleGrid = v127;
    u113.Nobody = Kit.text({
        Name = "Nobody",
        Text = "Nobody else is here yet. Invite a friend to the server first.",
        Size = 17,
        Color = "TextDim",
        Z = 8,
        Dim = UDim2.new(1, 0, 0, 60),
        X = Enum.TextXAlignment.Center,
        Parent = Body
    });

    local function busyOf(p128) -- Line: 512
        -- upvalues: Players (ref), u1 (ref)
        local PlayerByUserId = Players:GetPlayerByUserId(p128);
        local BusyText = u1.BusyText;

        if PlayerByUserId then
            PlayerByUserId = PlayerByUserId:GetAttribute(u1.BUSY_ATTR);
        end;

        return BusyText(PlayerByUserId);
    end;

    function u113.RefreshPlayers() -- Line: 518
        -- upvalues: Kit (copy), u113 (copy), cell (copy), Players (ref), u1 (ref), u109 (copy), GuiService (ref), u115 (copy)
        local v129 = Kit.OtherPlayers();
        table.sort(v129, function(p130, p131) -- Line: 520
            return string.lower(p130.Name) < string.lower(p131.Name);
        end);
        local v132 = {};

        for i, v in v129 do
            v132[v.UserId] = true;
            local u133 = u113.Cells[v.UserId];

            if not u133 then
                u133 = {
                    Button = cell("Player", u113.People, i),
                    UserId = v.UserId,
                    Name = v.Name
                };
                u133.Pic = Kit.portrait({
                    Size = 40,
                    Z = 9,
                    UserId = v.UserId,
                    Pos = UDim2.new(0, 10, 0.5, 0),
                    Anchor = Vector2.new(0, 0.5),
                    Parent = u133.Button
                });
                u133.NameLbl = Kit.text({
                    Name = "PlayerName",
                    Font = "BodyBold",
                    Size = 17,
                    Z = 9,
                    Truncate = true,
                    Wrap = false,
                    Text = v.Name,
                    Dim = UDim2.new(1, -70, 0, 22),
                    Pos = UDim2.new(0, 60, 0.5, -21),
                    Parent = u133.Button
                });
                Kit.scaleDown(u133.NameLbl, 13);
                local PlayerByUserId = Players:GetPlayerByUserId(v.UserId);
                local v134;

                if PlayerByUserId then
                    v134 = PlayerByUserId.Name;
                else
                    v134 = v.Name;
                end;

                u133.Handle = "@" .. v134;
                u133.Line = Kit.text({
                    Name = "User",
                    Size = 13,
                    Color = "TextDim",
                    Z = 9,
                    Truncate = true,
                    Wrap = false,
                    Text = u133.Handle,
                    Dim = UDim2.new(1, -70, 0, 18),
                    Pos = UDim2.new(0, 60, 0.5, 2),
                    Parent = u133.Button
                });
                u133.Button.Activated:Connect(function() -- Line: 535
                    -- upvalues: u133 (ref), Players (ref), u1 (ref), u109 (ref), Kit (ref), u113 (ref)
                    local PlayerByUserId2 = Players:GetPlayerByUserId(u133.UserId);
                    local BusyText = u1.BusyText;

                    if PlayerByUserId2 then
                        PlayerByUserId2 = PlayerByUserId2:GetAttribute(u1.BUSY_ATTR);
                    end;

                    local v135 = BusyText(PlayerByUserId2);

                    if v135 then
                        u109.Toast(u133.Name .. ": " .. string.lower((string.sub(v135, 1, 1))) .. string.sub(v135, 2) .. ".", "Info");

                        return;
                    end;

                    Kit.sound("Click");
                    u113.Partner = {
                        UserId = u133.UserId,
                        Name = u133.Name
                    };
                    u113.Go(u113.Picked and 3 or 2);
                end);
                u113.Cells[v.UserId] = u133;
            end;

            u133.Button.LayoutOrder = i;
            local PlayerByUserId = Players:GetPlayerByUserId(v.UserId);
            local BusyText = u1.BusyText;

            if PlayerByUserId then
                PlayerByUserId = PlayerByUserId:GetAttribute(u1.BUSY_ATTR);
            end;

            local v136 = BusyText(PlayerByUserId);
            u133.Line.Text = v136 or u133.Handle;
            Kit.paint(u133.Line, "TextColor3", v136 and "Accent" or "TextDim");
            u133.NameLbl.TextTransparency = v136 and 0.45 or 0;
            u133.Pic.BackgroundTransparency = v136 and 0.5 or 0;
            u133.Button.BackgroundTransparency = v136 and 0.45 or 0;
        end;

        local SelectedObject = GuiService.SelectedObject;
        local v137 = false;

        for i, v in table.clone(u113.Cells) do
            if not v132[i] then
                v137 = v137 or v.Button == SelectedObject;
                v.Button:Destroy();
                u113.Cells[i] = nil;
            end;
        end;

        local v138;

        if u113.Step == 1 then
            v138 = not u113.Out and #v129 == 0;
        else
            v138 = false;
        end;

        u113.Nobody.Visible = v138;

        if v137 then
            u109.FocusWindow(u115);
        end;
    end;

    local v139, v140 = cellList("Songs", Body);
    u113.Songs = v139;
    u113.SongsGrid = v140;

    function u113.BuildSongs() -- Line: 572
        -- upvalues: u113 (copy), u1 (ref), cell (copy), new (copy), Kit (copy)
        for _, v in u113.Cards do
            v.Button:Destroy();
        end;

        table.clear(u113.Cards);

        for i, v in u1.Offers() do
            local v141 = cell(v.SongId, u113.Songs, i);
            local v142 = new("Frame", {
                Name = "Icons",
                BackgroundTransparency = 1,
                ZIndex = 9,
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 8, 0.5, 0),
                Size = UDim2.fromOffset(76, 46),
                Parent = v141
            });
            local u143 = v;

            for i2, v2 in v.Parts do
                local v144 = new("Frame", {
                    BackgroundTransparency = 1,
                    Name = "Part" .. i2,
                    Position = UDim2.fromOffset((i2 - 1) * 30, 0),
                    Size = UDim2.fromOffset(46, 46),
                    ZIndex = 9 + i2,
                    Parent = v142
                });

                if v2.Instrument then
                    local Disc = Kit.instrumentBadge(v2.Instrument, v144, 9 + i2).Disc;
                    Disc.Size = UDim2.fromScale(1, 1);
                    local Monogram = Disc:FindFirstChild("Monogram");

                    if Monogram then
                        local v145 = Monogram:FindFirstChildOfClass("UITextSizeConstraint");

                        if v145 then
                            v145:Destroy();
                        end;

                        Monogram.Size = UDim2.fromScale(1.08, 0.36);
                        Monogram.TextScaled = false;
                        Kit.minText(Monogram, 16);
                        Kit.scaleDown(Monogram, 10);
                    end;
                end;
            end;

            local v146 = Kit.text({
                Name = "Song",
                Font = "BodyBold",
                Size = 19,
                Z = 9,
                Wrap = false,
                Truncate = true,
                Text = u143.Title,
                Parent = v141
            });
            Kit.scaleDown(v146, 14);
            local v147 = Kit.text({
                Name = "Instruments",
                Size = 15,
                Color = "TextDim",
                Z = 9,
                Wrap = false,
                Truncate = true,
                Text = u143.Parts[1].Name .. " & " .. u143.Parts[2].Name,
                Parent = v141
            });
            Kit.scaleDown(v147, 12);
            v141.Activated:Connect(function() -- Line: 602
                -- upvalues: Kit (ref), u113 (ref), u143 (copy)
                Kit.sound("Click");

                if u113.Picked == nil or u113.Picked.SongId ~= u143.SongId then
                    u113.Swapped = false;
                end;

                u113.Picked = u143;
                u113.Refresh();
            end);
            local Cards = u113.Cards;
            local v148 = {
                Button = v141,
                Song = v146,
                Instruments = v147,
                Offer = u143,
                Stroke = v141:FindFirstChildOfClass("UIStroke")
            };
            table.insert(Cards, v148);
        end;

        local v149;

        if u113.Step == 2 then
            v149 = #u113.Cards == 0;
        else
            v149 = false;
        end;

        u113.Empty.Visible = v149;
    end;

    u113.Empty = Kit.text({
        Name = "NoSongs",
        Text = "Duet songs are coming soon.",
        Size = 17,
        Color = "TextDim",
        Z = 8,
        Dim = UDim2.new(1, 0, 0, 40),
        X = Enum.TextXAlignment.Center,
        Parent = Body
    });
    u113.Parts = Kit.scroll({
        Name = "Parts",
        Kind = "List",
        Parent = Body
    });
    u113.Parts.ZIndex = 7;
    u113.Parts.AutomaticCanvasSize = Enum.AutomaticSize.None;
    u113.Labels = {};
    u113.Boxes = {};

    local function now() -- Line: 459
        return workspace:GetServerTimeNow();
    end;

    for i = 1, 2 do
        u113.Labels[i] = Kit.text({
            Text = "",
            Font = "Display",
            Size = 18,
            Color = "Accent",
            Z = 8,
            Wrap = false,
            Truncate = true,
            Name = "PartLabel" .. i,
            Parent = u113.Parts
        });
        Kit.scaleDown(u113.Labels[i], 13);
        u113.Boxes[i] = new("Frame", {
            BackgroundTransparency = 1,
            ZIndex = 8,
            Name = "Difficulties" .. i,
            Parent = u113.Parts
        });
        local u150 = i;

        for _, v in Config.Difficulties do
            local v151 = Kit.button({
                Style = "Ghost",
                TextSize = 17,
                Z = 9,
                Name = v.Id,
                Text = v.Name,
                Parent = u113.Boxes[u150],

                OnClick = function() -- Line: 628, Name: OnClick
                    -- upvalues: u113 (copy), u150 (copy), v (copy)
                    u113.PickDifficulty(u150, v.Id);
                end
            });
            local Label = v151.Label;
            local Label2 = v151.Label;
            local UDim2_new_ret = UDim2.new(1, -24, 1, 0);
            local UDim2_fromOffset_ret = UDim2.fromOffset(18, 0);
            Label.Size = UDim2_new_ret;
            Label2.Position = UDim2_fromOffset_ret;
            Kit.scaleDown(v151.Label, 12);
            new("Frame", {
                Name = "Dot",
                BorderSizePixel = 0,
                Rotation = 45,
                ZIndex = 11,
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 9, 0.5, 0),
                Size = UDim2.fromOffset(8, 8),
                BackgroundColor3 = v.Color,
                Parent = v151
            });

            if FireWord.Burns(v.Id) then
                FireWord.AttachLabel(v151.Label, {
                    Button = v151
                });
            end;

            u113.Diffs[u150][v.Id] = v151;

            if u150 == 1 then
                u113.Locks[v.Id] = DiffLock.Dress(v151, v.Id);
            end;
        end;
    end;

    u113.Swap = Kit.button({
        Name = "SwapParts",
        Text = "Swap parts",
        Style = "Secondary",
        TextSize = 16,
        Z = 9,
        Parent = u113.Parts,

        OnClick = function() -- Line: 643, Name: OnClick
            -- upvalues: u113 (copy)
            u113.Swapped = not u113.Swapped;
            u113.Refresh();
        end
    });
    Kit.scaleDown(u113.Swap.Label, 12);

    function u113.PickDifficulty(p152, p153) -- Line: 649
        -- upvalues: DiffLock (ref), u109 (copy), u113 (copy)
        if p152 == 1 then
            local v154 = DiffLock.Message(p153);

            if v154 then
                u109.Toast(v154, "Error");

                return;
            end;

            u113.Mine = p153;
        else
            u113.Theirs = p153;
        end;

        u113.Refresh();
    end;

    u113.WaitPanel = new("Frame", {
        Name = "Waiting",
        BackgroundTransparency = 1,
        ZIndex = 7,
        Parent = Body
    });
    u113.WaitPic = Kit.portrait({
        Size = 72,
        Z = 9,
        Parent = u113.WaitPanel,
        Anchor = Vector2.new(0.5, 0),
        Pos = UDim2.new(0.5, 0, 0, 8)
    });
    u113.WaitTitle = Kit.text({
        Name = "Title",
        Text = "",
        Font = "Display",
        Size = 24,
        Color = "Accent",
        Z = 9,
        Wrap = false,
        Truncate = true,
        Dim = UDim2.new(1, 0, 0, 32),
        Pos = UDim2.fromOffset(0, 90),
        X = Enum.TextXAlignment.Center,
        Parent = u113.WaitPanel
    });
    Kit.scaleDown(u113.WaitTitle, 15);
    u113.WaitLine = Kit.text({
        Name = "Line",
        Text = "",
        Size = 16,
        Color = "TextDim",
        Z = 9,
        Dim = UDim2.new(1, 0, 0, 84),
        Pos = UDim2.fromOffset(0, 126),
        X = Enum.TextXAlignment.Center,
        Y = Enum.TextYAlignment.Top,
        Parent = u113.WaitPanel
    });
    u113.Summary = Kit.text({
        Name = "Summary",
        Text = "",
        Font = "BodyMedium",
        Size = 16,
        Color = "Text",
        Z = 8,
        Truncate = true,
        Parent = Body
    });
    Kit.scaleDown(u113.Summary, 12);
    u113.Back = Kit.button({
        Name = "Back",
        Text = "Back",
        Style = "Ghost",
        TextSize = 17,
        Z = 9,
        Parent = Body,

        OnClick = function() -- Line: 673, Name: OnClick
            -- upvalues: u113 (copy)
            u113.Go((math.max(1, u113.Step - 1)));
        end
    });
    u113.PreviewBtn = Kit.button({
        Name = "Preview",
        Text = "Preview",
        Style = "Secondary",
        TextSize = 17,
        Z = 9,
        Parent = Body
    });
    Kit.scaleDown(u113.PreviewBtn.Label, 13);
    u113.Preview = SongPreview.new(u109, u110, u113.PreviewBtn, {
        Song = function() -- Line: 678, Name: Song
            -- upvalues: u113 (copy)
            if u113.Step == 2 and u113.Picked then
                return u113.Picked.SongId;
            end;

            return nil;
        end
    });
    u113.CancelBtn = Kit.button({
        Name = "CancelInvite",
        Text = "Cancel invite",
        Style = "Ghost",
        TextSize = 17,
        Z = 9,
        Parent = Body,

        OnClick = function() -- Line: 681, Name: OnClick
            -- upvalues: u113 (copy)
            u113.CancelInvite();
        end
    });
    Kit.scaleDown(u113.CancelBtn.Label, 13);
    u113.Main = Kit.button({
        Name = "Confirm",
        Text = "Next",
        Style = "Gold",
        TextSize = 19,
        Z = 9,
        Sound = "Confirm",
        Parent = Body,

        OnClick = function() -- Line: 685, Name: OnClick
            -- upvalues: u113 (copy)
            u113.Press();
        end
    });
    local Label = u113.Main.Label;
    local Label2 = u113.Main.Label;
    local UDim2_new_ret = UDim2.new(1, -8, 1, 0);
    local UDim2_fromOffset_ret = UDim2.fromOffset(4, 0);
    Label.Size = UDim2_new_ret;
    Label2.Position = UDim2_fromOffset_ret;
    Kit.scaleDown(u113.Main.Label, 13);

    local function leastSize(p155, p156) -- Line: 692
        -- upvalues: Kit (copy)
        local v157 = p155:GetAttribute("DesignTextSize") or p155.TextSize;
        local v158;

        if p155:GetAttribute("BodyText") and Kit.BODY_FROM <= v157 then
            v158 = math.max(Kit.MinText, Kit.MinBody);
        else
            v158 = Kit.MinText;
        end;

        local math_min_ret = math.min(p156, v157);

        return math.max(v158, math_min_ret);
    end;

    local function fitSongs() -- Line: 698
        -- upvalues: u113 (copy), Kit (copy), u115 (copy)
        local v159 = u113;
        v159.SongToken = v159.SongToken + 1;
        local SongToken = u113.SongToken;
        task.spawn(function() -- Line: 701
            -- upvalues: u113 (ref), Kit (ref), SongToken (copy), u115 (ref)
            local v160 = 0;

            for _, v in u113.Cards do
                local measure = Kit.measure;
                local Text = v.Song.Text;
                local FontFace = v.Song.FontFace;
                local Song = v.Song;
                local v161 = Song:GetAttribute("DesignTextSize") or Song.TextSize;
                local v162;

                if Song:GetAttribute("BodyText") and Kit.BODY_FROM <= v161 then
                    v162 = math.max(Kit.MinText, Kit.MinBody);
                else
                    v162 = Kit.MinText;
                end;

                local math_min_ret = math.min(14, v161);
                local X = measure(Text, FontFace, (math.max(v162, math_min_ret))).X;
                local measure2 = Kit.measure;
                local Text2 = v.Instruments.Text;
                local FontFace2 = v.Instruments.FontFace;
                local Instruments2 = v.Instruments;
                local v163 = Instruments2:GetAttribute("DesignTextSize") or Instruments2.TextSize;
                local v164;

                if Instruments2:GetAttribute("BodyText") and Kit.BODY_FROM <= v163 then
                    v164 = math.max(Kit.MinText, Kit.MinBody);
                else
                    v164 = Kit.MinText;
                end;

                local math_min_ret2 = math.min(12, v163);
                local X2 = measure2(Text2, FontFace2, (math.max(v164, math_min_ret2))).X;
                v160 = math.max(v160, X, X2);
            end;

            local math_ceil_ret = math.ceil(v160);

            if SongToken == u113.SongToken and (math_ceil_ret > 0 and math_ceil_ret ~= u113.SongWords) then
                u113.SongWords = math_ceil_ret;
                u115.Relayout();
            end;
        end);
    end;

    function u113.Layout(p165, p166) -- Line: 715
        -- upvalues: Kit (copy), u113 (copy), u1 (ref), Config (ref), u115 (copy)
        local function at(p167, p168, p169, p170, p171) -- Line: 716
            local UDim2_fromOffset_ret2 = UDim2.fromOffset(p168, p169);
            local UDim2_fromOffset_ret3 = UDim2.fromOffset(math.max(0, p170), (math.max(0, p171)));
            p167.Position = UDim2_fromOffset_ret2;
            p167.Size = UDim2_fromOffset_ret3;
        end;

        local math_max_ret = math.max(40, Kit.MinTouch or 0);
        local math_max_ret2 = math.max(54, Kit.MinTouch or 0);
        local v172 = p166 < 360;
        local v173;

        if v172 then
            if u113.Step == 3 then
                local math_floor_ret = math.floor(p165 * 0.24);
                v173 = math.clamp(math_floor_ret, 170, 220);
            else
                local math_floor_ret = math.floor(p165 * 0.34);
                v173 = math.clamp(math_floor_ret, 180, 260);
            end;
        else
            v173 = 0;
        end;

        local v174;

        if v172 then
            v174 = p165 - v173 - 12;
        else
            v174 = p165;
        end;

        local v175;

        if u113.Step >= 2 then
            v175 = not u113.Out;
        else
            v175 = false;
        end;

        u113.ForRoom = v175;
        local v176;

        if v175 and not v172 then
            local For = u113.For;
            local UDim2_fromOffset_ret2 = UDim2.fromOffset(0, 0);
            local UDim2_fromOffset_ret3 = UDim2.fromOffset(math.max(0, p165), (math.max(0, math_max_ret)));
            For.Position = UDim2_fromOffset_ret2;
            For.Size = UDim2_fromOffset_ret3;
            local ForPic = u113.ForPic;
            local math_floor_ret = math.floor((math_max_ret - 36) / 2);
            local UDim2_fromOffset_ret4 = UDim2.fromOffset(0, math_floor_ret);
            local UDim2_fromOffset_ret5 = UDim2.fromOffset(36, 36);
            ForPic.Position = UDim2_fromOffset_ret4;
            ForPic.Size = UDim2_fromOffset_ret5;
            local ForName = u113.ForName;
            local UDim2_fromOffset_ret6 = UDim2.fromOffset(46, 0);
            local UDim2_fromOffset_ret7 = UDim2.fromOffset(math.max(0, p165 - 46 - 124), (math.max(0, math_max_ret)));
            ForName.Position = UDim2_fromOffset_ret6;
            ForName.Size = UDim2_fromOffset_ret7;
            local Change = u113.Change;
            local UDim2_fromOffset_ret8 = UDim2.fromOffset(p165 - 116, 0);
            local UDim2_fromOffset_ret9 = UDim2.fromOffset(116, (math.max(0, math_max_ret)));
            Change.Position = UDim2_fromOffset_ret8;
            Change.Size = UDim2_fromOffset_ret9;
            u113.ForPic.Visible = true;
            v176 = math_max_ret + 10;
        else
            v176 = 0;
        end;

        local v177;

        if v172 then
            v177 = p166;
        else
            v177 = p166 - math_max_ret2 - 10;
        end;

        local People = u113.People;
        local UDim2_fromOffset_ret2 = UDim2.fromOffset(0, 0);
        local UDim2_fromOffset_ret3 = UDim2.fromOffset(math.max(0, v174), (math.max(0, v177)));
        People.Position = UDim2_fromOffset_ret2;
        People.Size = UDim2_fromOffset_ret3;
        local v178 = v174 - 14;
        local math_floor_ret = math.floor((v178 + 8) / 178);
        local math_clamp_ret = math.clamp(math_floor_ret, 1, 3);
        u113.PeopleGrid.CellSize = UDim2.fromOffset(math.floor((v178 - (math_clamp_ret - 1) * 8) / math_clamp_ret), 64);
        local Nobody = u113.Nobody;
        local UDim2_fromOffset_ret4 = UDim2.fromOffset(0, 20);
        local UDim2_fromOffset_ret5 = UDim2.fromOffset(math.max(0, v174), 60);
        Nobody.Position = UDim2_fromOffset_ret4;
        Nobody.Size = UDim2_fromOffset_ret5;
        local Songs2 = u113.Songs;
        local math_max_ret3 = math.max(60, v177 - v176);
        local UDim2_fromOffset_ret6 = UDim2.fromOffset(0, v176);
        local UDim2_fromOffset_ret7 = UDim2.fromOffset(math.max(0, v174), (math.max(0, math_max_ret3)));
        Songs2.Position = UDim2_fromOffset_ret6;
        Songs2.Size = UDim2_fromOffset_ret7;
        local Empty = u113.Empty;
        local UDim2_fromOffset_ret8 = UDim2.fromOffset(0, v176 + 20);
        local UDim2_fromOffset_ret9 = UDim2.fromOffset(math.max(0, v174), 40);
        Empty.Position = UDim2_fromOffset_ret8;
        Empty.Size = UDim2_fromOffset_ret9;
        local v179, v180 = u1.SongGrid(v174 - 14, u113.SongWords);
        local math_ceil_ret = math.ceil(#u113.Cards / v179);
        local math_max_ret4 = math.max(1, math_ceil_ret);
        local math_max_ret5 = math.max(60, v177 - v176);
        local v181 = (math_max_ret5 - 12 - (math_max_ret4 - 1) * 8) / math_max_ret4;

        if v181 < 70 then
            local math_floor_ret2 = math.floor((math_max_ret5 - 4) / 78 - 0.12);
            local math_max_ret6 = math.max(1, math_floor_ret2);
            v181 = (math_max_ret5 - 4) / (math_max_ret6 + 0.5) - 8;
        end;

        local math_floor_ret2 = math.floor(v181);
        local math_clamp_ret2 = math.clamp(math_floor_ret2, 70, 84);
        u113.SongsGrid.CellSize = UDim2.fromOffset(v180, math_clamp_ret2);

        for _, v in u113.Cards do
            local math_floor_ret3 = math.floor((math_clamp_ret2 - 44) / 2);
            local Song = v.Song;
            local Song2 = v.Song;
            local UDim2_fromOffset_ret10 = UDim2.fromOffset(94, math_floor_ret3);
            local UDim2_new_ret2 = UDim2.new(1, -102, 0, 24);
            Song.Position = UDim2_fromOffset_ret10;
            Song2.Size = UDim2_new_ret2;
            local Instruments2 = v.Instruments;
            local Instruments3 = v.Instruments;
            local UDim2_fromOffset_ret11 = UDim2.fromOffset(94, math_floor_ret3 + 24);
            local UDim2_new_ret3 = UDim2.new(1, -102, 0, 20);
            Instruments2.Position = UDim2_fromOffset_ret11;
            Instruments3.Size = UDim2_new_ret3;
        end;

        local Parts = u113.Parts;
        local math_max_ret6 = math.max(60, v177 - v176);
        local UDim2_fromOffset_ret10 = UDim2.fromOffset(0, v176);
        local UDim2_fromOffset_ret11 = UDim2.fromOffset(math.max(0, v174), (math.max(0, math_max_ret6)));
        Parts.Position = UDim2_fromOffset_ret10;
        Parts.Size = UDim2_fromOffset_ret11;
        local v182 = v174 - 10;
        local v183 = 4;

        for i = 1, 2 do
            local v184 = u113.Labels[i];
            local UDim2_fromOffset_ret12 = UDim2.fromOffset(0, v183);
            local UDim2_fromOffset_ret13 = UDim2.fromOffset(math.max(0, v182), 24);
            v184.Position = UDim2_fromOffset_ret12;
            v184.Size = UDim2_fromOffset_ret13;
            local v185 = v183 + 28;
            local v186, v187, v188 = u1.DiffPlaces(v182, math_max_ret);
            local v189 = i;

            for i2, v in Config.Difficulties do
                local v190 = u113.Diffs[v189][v.Id];
                local v191 = v186[i2];
                local UDim2_fromOffset_ret14 = UDim2.fromOffset(v191[1], v191[2]);
                local UDim2_fromOffset_ret15 = UDim2.fromOffset(v191[3], math_max_ret);
                v190.Position = UDim2_fromOffset_ret14;
                v190.Size = UDim2_fromOffset_ret15;
                v190.Dot.Visible = not v188;
                local Label3 = v190.Label;
                local Label4 = v190.Label;
                local UDim2_new_ret2 = UDim2.new(1, v188 and -6 or -24, 1, 0);
                local UDim2_fromOffset_ret16 = UDim2.fromOffset(v188 and 3 or 18, 0);
                Label3.Size = UDim2_new_ret2;
                Label4.Position = UDim2_fromOffset_ret16;
            end;

            local v192 = u113.Boxes[v189];
            local UDim2_fromOffset_ret14 = UDim2.fromOffset(0, v185);
            local UDim2_fromOffset_ret15 = UDim2.fromOffset(math.max(0, v182), (math.max(0, v187)));
            v192.Position = UDim2_fromOffset_ret14;
            v192.Size = UDim2_fromOffset_ret15;
            v183 = v185 + (v187 + 10);

            if v189 == 1 then
                local math_min_ret = math.min(v182, 200);
                local Swap = u113.Swap;
                local math_floor_ret3 = math.floor((v182 - math_min_ret) / 2);
                local UDim2_fromOffset_ret16 = UDim2.fromOffset(math_floor_ret3, v183);
                local UDim2_fromOffset_ret17 = UDim2.fromOffset(math.max(0, math_min_ret), (math.max(0, math_max_ret)));
                Swap.Position = UDim2_fromOffset_ret16;
                Swap.Size = UDim2_fromOffset_ret17;
                v183 = v183 + (math_max_ret + 10);
            end;
        end;

        u113.Parts.CanvasSize = UDim2.fromOffset(0, v183);
        local WaitPanel = u113.WaitPanel;
        local UDim2_fromOffset_ret12 = UDim2.fromOffset(0, 0);
        local UDim2_fromOffset_ret13 = UDim2.fromOffset(math.max(0, v174), (math.max(0, v177)));
        WaitPanel.Position = UDim2_fromOffset_ret12;
        WaitPanel.Size = UDim2_fromOffset_ret13;
        local v193;

        if u113.Out then
            v193 = u113.CancelBtn;
        elseif u113.Step == 2 then
            v193 = u113.PreviewBtn;
        else
            v193 = nil;
        end;

        local v194;

        if u113.Step >= 2 then
            v194 = not u113.Out;
        else
            v194 = false;
        end;

        if v172 then
            local v195 = v174 + 12;
            local v196 = p166 - math_max_ret2;
            local Main = u113.Main;
            local UDim2_fromOffset_ret14 = UDim2.fromOffset(v195, v196);
            local UDim2_fromOffset_ret15 = UDim2.fromOffset(math.max(0, v173), (math.max(0, math_max_ret2)));
            Main.Position = UDim2_fromOffset_ret14;
            Main.Size = UDim2_fromOffset_ret15;

            if v193 then
                v196 = v196 - (math_max_ret2 + 6);
                local UDim2_fromOffset_ret16 = UDim2.fromOffset(v195, v196);
                local UDim2_fromOffset_ret17 = UDim2.fromOffset(math.max(0, v173), (math.max(0, math_max_ret2)));
                v193.Position = UDim2_fromOffset_ret16;
                v193.Size = UDim2_fromOffset_ret17;
            end;

            if v194 then
                v196 = v196 - (math_max_ret2 + 6);
                local Back = u113.Back;
                local UDim2_fromOffset_ret16 = UDim2.fromOffset(v195, v196);
                local UDim2_fromOffset_ret17 = UDim2.fromOffset(math.max(0, v173), (math.max(0, math_max_ret2)));
                Back.Position = UDim2_fromOffset_ret16;
                Back.Size = UDim2_fromOffset_ret17;
            end;

            local v197 = 0;
            u113.ForPic.Visible = false;

            if v175 then
                v175 = math_max_ret <= v196 - 6;
            end;

            u113.ForRoom = v175;

            if u113.ForRoom then
                local For = u113.For;
                local UDim2_fromOffset_ret16 = UDim2.fromOffset(v195, 0);
                local UDim2_fromOffset_ret17 = UDim2.fromOffset(math.max(0, v173), (math.max(0, math_max_ret)));
                For.Position = UDim2_fromOffset_ret16;
                For.Size = UDim2_fromOffset_ret17;
                local ForName = u113.ForName;
                local UDim2_fromOffset_ret18 = UDim2.fromOffset(0, 0);
                local UDim2_fromOffset_ret19 = UDim2.fromOffset(math.max(0, v173 - 92), (math.max(0, math_max_ret)));
                ForName.Position = UDim2_fromOffset_ret18;
                ForName.Size = UDim2_fromOffset_ret19;
                local Change = u113.Change;
                local UDim2_fromOffset_ret20 = UDim2.fromOffset(v173 - 86, 0);
                local UDim2_fromOffset_ret21 = UDim2.fromOffset(86, (math.max(0, math_max_ret)));
                Change.Position = UDim2_fromOffset_ret20;
                Change.Size = UDim2_fromOffset_ret21;
                v197 = math_max_ret + 6;
            end;

            local Summary = u113.Summary;
            local math_max_ret7 = math.max(0, v196 - 6 - v197);
            local UDim2_fromOffset_ret16 = UDim2.fromOffset(v195, v197);
            local UDim2_fromOffset_ret17 = UDim2.fromOffset(math.max(0, v173), (math.max(0, math_max_ret7)));
            Summary.Position = UDim2_fromOffset_ret16;
            Summary.Size = UDim2_fromOffset_ret17;
            u113.Summary.Visible = v196 - 6 - v197 >= 20;
        else
            local v198 = p165 < 560;
            local v199 = v194 and (v198 and 96 or 120) or 0;
            local v200 = p165 - (not v194 and 0 or v199 + 8);
            local v201, v202;

            if v198 then
                v201 = not v193 and 0 or math.floor((v200 - 8) * 0.42);
                v202 = v200 - (not v193 and 0 or v201 + 8);
            else
                v202 = math.min(270, v200);

                if v193 then
                    v201 = math.min(160, v200 - v202 - 8);
                else
                    v201 = 0;
                end;
            end;

            local v203 = p166 - math_max_ret2;

            if v194 then
                local Back = u113.Back;
                local UDim2_fromOffset_ret14 = UDim2.fromOffset(0, v203);
                local UDim2_fromOffset_ret15 = UDim2.fromOffset(math.max(0, v199), (math.max(0, math_max_ret2)));
                Back.Position = UDim2_fromOffset_ret14;
                Back.Size = UDim2_fromOffset_ret15;
            end;

            local Main = u113.Main;
            local UDim2_fromOffset_ret14 = UDim2.fromOffset(p165 - v202, v203);
            local UDim2_fromOffset_ret15 = UDim2.fromOffset(math.max(0, v202), (math.max(0, math_max_ret2)));
            Main.Position = UDim2_fromOffset_ret14;
            Main.Size = UDim2_fromOffset_ret15;

            if v193 then
                local UDim2_fromOffset_ret16 = UDim2.fromOffset(p165 - v202 - 8 - v201, v203);
                local UDim2_fromOffset_ret17 = UDim2.fromOffset(math.max(0, v201), (math.max(0, math_max_ret2)));
                v193.Position = UDim2_fromOffset_ret16;
                v193.Size = UDim2_fromOffset_ret17;
            end;

            local v204 = not v194 and 0 or v199 + 12;
            local v205 = p165 - v202 - (not v193 and 0 or v201 + 8) - 12 - v204;
            local Summary = u113.Summary;
            local UDim2_fromOffset_ret16 = UDim2.fromOffset(v204, v203);
            local UDim2_fromOffset_ret17 = UDim2.fromOffset(math.max(0, v205), (math.max(0, math_max_ret2)));
            Summary.Position = UDim2_fromOffset_ret16;
            Summary.Size = UDim2_fromOffset_ret17;
            u113.Summary.Visible = not v198 and v205 >= 160;
        end;

        u113.For.Visible = u113.ForRoom == true;
        local v206 = u113;
        v206.SongToken = v206.SongToken + 1;
        local SongToken = u113.SongToken;
        task.spawn(function() -- Line: 701
            -- upvalues: u113 (ref), Kit (ref), SongToken (copy), u115 (ref)
            local v207 = 0;

            for _, v in u113.Cards do
                local measure = Kit.measure;
                local Text = v.Song.Text;
                local FontFace = v.Song.FontFace;
                local Song = v.Song;
                local v208 = Song:GetAttribute("DesignTextSize") or Song.TextSize;
                local v209;

                if Song:GetAttribute("BodyText") and Kit.BODY_FROM <= v208 then
                    v209 = math.max(Kit.MinText, Kit.MinBody);
                else
                    v209 = Kit.MinText;
                end;

                local math_min_ret = math.min(14, v208);
                local X = measure(Text, FontFace, (math.max(v209, math_min_ret))).X;
                local measure2 = Kit.measure;
                local Text2 = v.Instruments.Text;
                local FontFace2 = v.Instruments.FontFace;
                local Instruments2 = v.Instruments;
                local v210 = Instruments2:GetAttribute("DesignTextSize") or Instruments2.TextSize;
                local v211;

                if Instruments2:GetAttribute("BodyText") and Kit.BODY_FROM <= v210 then
                    v211 = math.max(Kit.MinText, Kit.MinBody);
                else
                    v211 = Kit.MinText;
                end;

                local math_min_ret2 = math.min(12, v210);
                local X2 = measure2(Text2, FontFace2, (math.max(v211, math_min_ret2))).X;
                v207 = math.max(v207, X, X2);
            end;

            local math_ceil_ret2 = math.ceil(v207);

            if SongToken == u113.SongToken and (math_ceil_ret2 > 0 and math_ceil_ret2 ~= u113.SongWords) then
                u113.SongWords = math_ceil_ret2;
                u115.Relayout();
            end;
        end);
    end;

    u115.OnLayout = u113.Layout;

    local function priceText() -- Line: 846
        -- upvalues: Kit (copy), u113 (copy), u111 (copy)
        return "R$ " .. Kit.Format.Number(u113.Price or (u111 and u111.Price or 89));
    end;

    function u113.Refresh() -- Line: 850
        -- upvalues: u113 (copy), u115 (copy), Kit (copy), u1 (ref), Songs (ref), State (copy), u111 (copy), now (copy), u112 (copy)
        local Out = u113.Out;
        local Step = u113.Step;
        local v212;

        if Step == 1 then
            v212 = not Out;
        else
            v212 = false;
        end;

        u113.People.Visible = v212;
        local v213;

        if Step == 2 then
            v213 = not Out;
        else
            v213 = false;
        end;

        u113.Songs.Visible = v213;
        local v214;

        if Step == 3 then
            v214 = not Out;
        else
            v214 = false;
        end;

        u113.Parts.Visible = v214;
        u113.WaitPanel.Visible = Out ~= nil;
        local v215;

        if Step >= 2 then
            v215 = not Out and u113.ForRoom ~= false;
        else
            v215 = false;
        end;

        u113.For.Visible = v215;
        local Nobody = u113.Nobody;
        local v216;

        if Step == 1 then
            v216 = not Out and next(u113.Cells) == nil;
        else
            v216 = false;
        end;

        Nobody.Visible = v216;
        local v217;

        if Step == 2 then
            v217 = not Out and #u113.Cards == 0;
        else
            v217 = false;
        end;

        u113.Empty.Visible = v217;
        local v218;

        if Step >= 2 then
            v218 = not Out;
        else
            v218 = false;
        end;

        u113.Back.Visible = v218;
        local v219;

        if Step == 2 then
            v219 = not Out;
        else
            v219 = false;
        end;

        u113.PreviewBtn.Visible = v219;
        u113.CancelBtn.Visible = Out ~= nil;
        u115.Subtitle.Text = Out and "Your Duet invite is out." or (Step == 1 and "Choose a partner." or (Step == 2 and "Pick a song." or "Choose your parts and difficulties."));

        if u113.Partner then
            u113.ForName.Text = "With " .. u113.Partner.Name;
            Kit.setPortrait(u113.ForPic, u113.Partner.UserId);
        end;

        for _, v in u113.Cards do
            local v220;

            if u113.Picked == nil then
                v220 = false;
            else
                v220 = v.Offer.SongId == u113.Picked.SongId;
            end;

            Kit.paint(v.Button, "BackgroundColor3", v220 and "PanelHi" or "PanelLift");

            if v.Stroke then
                Kit.paint(v.Stroke, "Color", v220 and "AccentBright" or "StrokeSoft");
                local Stroke = v.Stroke;
                v.Stroke.Thickness = v220 and 3 or 1.5;
                Stroke.Transparency = v220 and 0 or 0.4;
            end;
        end;

        local v221, v222 = u1.Parts(u113.Picked, u113.Swapped);
        local v223 = not u113.Partner and "Partner" or u1.ShortName(u113.Partner.Name, 20);
        u113.Labels[1].Text = "YOU · " .. string.upper(not v221 and "" or v221.Name);
        u113.Labels[2].Text = string.upper(v223) .. " · " .. string.upper(not v222 and "" or v222.Name);

        for i = 1, 2 do
            local v224;

            if i == 1 then
                v224 = u113.Mine;
            else
                v224 = u113.Theirs;
            end;

            local _ = i;

            for i2, v in u113.Diffs[i] do
                Kit.setStyle(v, i2 == v224 and "Gold" or "Ghost");
            end;
        end;

        for _, v in u113.Locks do
            v();
        end;

        u113.Summary.Text = (Step < 2 or not u113.Picked) and "" or u1.Summary(u113.Picked, u113.Swapped, u113.Mine, v223, u113.Theirs);

        if Out then
            u113.WaitTitle.Text = "Waiting for " .. u1.ShortName(Out.Name or "your partner", 20) .. "...";
            local SongId = Out.SongId;
            local v225;

            if type(SongId) == "string" then
                v225 = Songs.ById[SongId];
            else
                v225 = false;
            end;

            local v226 = v225 and v225.Title or nil;
            u113.WaitLine.Text = (not v226 and "" or v226 .. "\n") .. "They answer with Accept or Decline. If it\'s a no, your Duet stays saved.";

            if type(Out.UserId) == "number" then
                Kit.setPortrait(u113.WaitPic, Out.UserId);
            end;
        end;

        local v227, v228 = u1.SendText({
            Step = Step,
            Picked = u113.Picked,
            Waiting = u113.Waiting,
            Free = u1.FreeOf(((State.Profile or {}).Entitlements or {})[u1.KEY] or 0, ((State.Profile or {}).Credits or {})[u1.KEY]),
            Price = "R$ " .. Kit.Format.Number(u113.Price or (u111 and u111.Price or 89)),
            Out = Out and {
                Name = Out.Name,
                Left = u1.SecondsLeft(Out.Expires, now()) or 0
            }
        });

        if Step == 3 and not (Out or u113.Waiting) then
            if u1.FreeOf(((State.Profile or {}).Entitlements or {})[u1.KEY] or 0, ((State.Profile or {}).Credits or {})[u1.KEY]) == 0 and u1.Soon(u112) then
                v227 = "Coming soon";
                v228 = false;
            end;
        end;

        Kit.setButtonText(u113.Main, v227);

        if v228 then
            v228 = Step ~= 3 and true or u113.Partner ~= nil;
        end;

        Kit.setEnabled(u113.Main, v228);
        Kit.setEnabled(u113.CancelBtn, u113.Waiting == nil);
        Kit.setEnabled(u113.Swap, u113.Picked ~= nil);
        u113.Preview.Refresh();
    end;

    function u113.Go(p229) -- Line: 913
        -- upvalues: u113 (copy), u115 (copy), u109 (copy)
        if p229 ~= 2 then
            u113.Preview.Stop();
        end;

        local v230 = p229 >= 2 and not u113.Partner and 1 or p229;
        local v231 = v230 == 3 and not u113.Picked and 2 or v230;
        u113.Step = v231;

        if v231 == 1 then
            u113.RefreshPlayers();
        end;

        u113.Refresh();
        u115.Relayout();
        u109.FocusWindow(u115);
    end;

    function u113.PadTarget() -- Line: 932
        -- upvalues: u113 (copy)
        if u113.Out then
            return u113.CancelBtn;
        end;

        if u113.Step == 1 then
            local v232 = nil;

            for _, v in u113.Cells do
                if not v232 or v.Button.LayoutOrder < v232.Button.LayoutOrder then
                    v232 = v;
                end;
            end;

            return v232 and v232.Button or nil;
        end;

        if u113.Main:GetAttribute("Disabled") ~= true then
            return u113.Main;
        end;

        if u113.Step == 2 then
            return u113.Cards[1] and u113.Cards[1].Button or u113.Back;
        end;

        return u113.Diffs[1][u113.Mine] or u113.Back;
    end;

    local function wait(p233, p234) -- Line: 956
        -- upvalues: u113 (copy)
        local v235 = u113;
        v235.Token = v235.Token + 1;
        local Token = u113.Token;
        u113.Waiting = p233;
        u113.Refresh();

        if p233 then
            task.delay(p234, function() -- Line: 962
                -- upvalues: u113 (ref), Token (copy)
                if u113.Token == Token then
                    u113.Waiting = nil;
                    u113.Refresh();
                end;
            end);
        end;
    end;

    function u113.SetOut(u236) -- Line: 973
        -- upvalues: u113 (copy), Config (ref), u1 (ref), now (copy), u115 (copy)
        if u113.Out and (u113.Out ~= u236 and (u236 == nil or u236.InviteId ~= u113.Out.InviteId)) then
            u113.Done[u113.Out.InviteId or "?"] = true;
            u113.ClearedAt = os.clock();
        end;

        if u236 then
            local v237 = tonumber(u236.Expires);

            if v237 == nil then
                v237 = workspace:GetServerTimeNow() + (Config.Duet and Config.Duet.InviteSeconds or 45);
            elseif v237 < 1000000 then
                v237 = workspace:GetServerTimeNow() + v237;
            end;

            u236.Expires = v237;
        end;

        u113.Out = u236;
        local v238 = u113;
        v238.OutToken = v238.OutToken + 1;
        local OutToken = u113.OutToken;

        if u236 then
            u113.Preview.Stop();
            task.spawn(function() -- Line: 987
                -- upvalues: u113 (ref), OutToken (copy), u236 (copy), u1 (ref), now (ref), u115 (ref)
                while u113.OutToken == OutToken and (u113.Out == u236 and (u1.SecondsLeft(u236.Expires, now()) or 0) > 0) do
                    if u115.IsOpen() then
                        u113.Refresh();
                    end;

                    task.wait(0.25);
                end;

                task.wait(3);

                if u113.OutToken == OutToken and u113.Out == u236 then
                    u113.SetOut(nil);

                    if u115.IsOpen() then
                        u113.Go(1);
                    end;
                end;
            end);
        end;

        if u115.IsOpen() then
            u113.Refresh();
            u115.Relayout();
        end;
    end;

    function u113.FromCredit() -- Line: 1010
        -- upvalues: State (copy), u1 (ref), u113 (copy), now (copy)
        local v239 = ((State.Profile or {}).Credits or {})[u1.KEY];

        if type(v239) ~= "table" or v239.Awaiting == nil and v239.State ~= "Awaiting" then
            return;
        end;

        local InviteId = v239.InviteId;

        if u113.Out or (u113.Done[InviteId or "?"] or InviteId == nil and (u113.ClearedAt and os.clock() - u113.ClearedAt < 5)) then
            return;
        end;

        local v240 = tonumber(v239.Expires);

        if v240 and (u1.SecondsLeft(v240, now()) or 0) <= 0 then
            return;
        end;

        u113.SetOut({
            InviteId = InviteId,
            Expires = v240,
            Name = v239.Awaiting or "your partner",
            UserId = v239.AwaitingUserId,
            SongId = v239.SongId
        });
    end;

    function u113.Press() -- Line: 1026
        -- upvalues: u113 (copy), u1 (ref), u110 (copy), State (copy), u109 (copy), Players (ref), Timing (ref)
        if u113.Waiting or u113.Out then
            return;
        end;

        if u113.Step == 2 then
            if u113.Picked then
                u113.Go(3);
            end;

            return;
        end;

        if u113.Step ~= 3 or not (u113.Picked and u113.Partner) then
            return;
        end;

        local v241 = u1.Parts(u113.Picked, u113.Swapped);
        local v242 = u113;
        v242.Token = v242.Token + 1;
        local Token = u113.Token;
        u113.Waiting = "One moment...";
        u113.Refresh();
        task.delay(30, function() -- Line: 962
            -- upvalues: u113 (ref), Token (copy)
            if u113.Token == Token then
                u113.Waiting = nil;
                u113.Refresh();
            end;
        end);
        local v243 = u110.Actions.Call("DuetSend", {
            partner = u113.Partner.UserId,
            songId = u113.Picked.SongId,
            part = v241.Chair,
            difficulty = u113.Mine,
            partnerDifficulty = u113.Theirs,
            use = u1.FreeOf(((State.Profile or {}).Entitlements or {})[u1.KEY] or 0, ((State.Profile or {}).Credits or {})[u1.KEY]) > 0 and true or nil
        });
        local v244 = type(v243) == "table" and type(v243.data) == "table" and (v243.data or {}) or {};

        if type(v243) == "table" and v243.ok then
            if v244.Prompted then
                local v245 = u113;
                v245.Token = v245.Token + 1;
                local Token2 = u113.Token;
                u113.Waiting = "Finish the purchase...";
                u113.Refresh();
                task.delay(45, function() -- Line: 962
                    -- upvalues: u113 (ref), Token2 (copy)
                    if u113.Token == Token2 then
                        u113.Waiting = nil;
                        u113.Refresh();
                    end;
                end);

                return;
            end;

            local v246 = u113;
            v246.Token = v246.Token + 1;
            local _ = u113.Token;
            u113.Waiting = nil;
            u113.Refresh();

            if Timing.IsDifficulty(v244.PartnerDifficulty) and v244.PartnerDifficulty ~= u113.Theirs then
                u109.Toast(string.format("%s plays %s: their rank opens %s later.", u113.Partner.Name, Timing.DifficultyName(v244.PartnerDifficulty), Timing.DifficultyName(u113.Theirs)), "Info");
            end;

            u113.SetOut({
                InviteId = v244.InviteId,
                Expires = v244.Expires,
                Name = u113.Partner.Name,
                UserId = u113.Partner.UserId,
                SongId = u113.Picked.SongId
            });

            return;
        end;

        local v247 = u113;
        v247.Token = v247.Token + 1;
        local _ = u113.Token;
        u113.Waiting = nil;
        u113.Refresh();
        local v248 = type(v243) == "table" and v243.err or nil;
        u109.Toast(v248 or "Something went wrong. Please try again.", "Error");

        if v248 == "They left." or u113.Partner and not Players:GetPlayerByUserId(u113.Partner.UserId) then
            u113.Partner = nil;
            u113.Go(1);
        end;
    end;

    function u113.CancelInvite() -- Line: 1066
        -- upvalues: u113 (copy), u110 (copy), u109 (copy)
        local Out = u113.Out;

        if not Out or u113.Waiting then
            return;
        end;

        local v249 = u113;
        v249.Token = v249.Token + 1;
        local Token = u113.Token;
        u113.Waiting = "One moment...";
        u113.Refresh();
        task.delay(15, function() -- Line: 962
            -- upvalues: u113 (ref), Token (copy)
            if u113.Token == Token then
                u113.Waiting = nil;
                u113.Refresh();
            end;
        end);
        local v250 = u110.Actions.Call("DuetCancel", {
            inviteId = Out.InviteId
        });
        local v251 = u113;
        v251.Token = v251.Token + 1;
        local _ = u113.Token;
        u113.Waiting = nil;
        u113.Refresh();

        if type(v250) == "table" and v250.ok then
            if u113.Out == Out then
                u113.SetOut(nil);
                u113.Go(1);
            end;

            return;
        end;

        u109.Toast(type(v250) == "table" and (v250.err or "Something went wrong. Please try again.") or "Something went wrong. Please try again.", "Error");
    end;

    local function consent(p252, p253) -- Line: 1085
        -- upvalues: u109 (copy)
        local Toasts = u109.Screens.Toasts;

        if Toasts and Toasts.Consent then
            return Toasts.Consent(p252, p253);
        end;

        u109.Confirm({
            Title = p252.Title,
            Text = p252.Text,
            Ok = p252.Ok,
            Cancel = p252.Cancel
        }, p253);

        return nil;
    end;

    function u113.Invited(p254) -- Line: 1093
        -- upvalues: u113 (copy), Kit (copy), u1 (ref), now (copy), consent (copy), u110 (copy), u109 (copy)
        local InviteId = p254.InviteId;

        if InviteId == nil or (u113.Invites[InviteId] or u113.Received[InviteId]) then
            return;
        end;

        u113.Received[InviteId] = true;
        Kit.sound("SoloAlert");
        local v255 = u1.SecondsLeft(p254.Expires, now()) or 45;
        local u256 = u1.ShortName((type(p254.From) ~= "string" or p254.From == "") and "A player" or p254.From, 20);
        local u259 = consent({
            Title = "Duet invite",
            Ok = "Accept",
            Cancel = "Decline",
            DeclineOnTimeout = false,
            Text = u1.InviteText(p254),
            Timeout = math.max(1, v255)
        }, function(p257) -- Line: 1103
            -- upvalues: u113 (ref), InviteId (copy), u110 (ref), u109 (ref), u256 (copy)
            u113.Invites[InviteId] = nil;
            local v258 = u110.Actions.Call("DuetRespond", {
                inviteId = InviteId,
                accept = p257 == true
            });

            if type(v258) == "table" and v258.ok then
                if not p257 then
                    u109.Toast("You said no to " .. u256 .. "\'s Duet.", "Info");
                end;

                return;
            end;

            u109.Toast(type(v258) == "table" and (v258.err or "Something went wrong. Please try again.") or "Something went wrong. Please try again.", "Error");
        end) or true;
        u113.Invites[InviteId] = u259;
        task.delay(v255 + 2, function() -- Line: 1114
            -- upvalues: u113 (ref), InviteId (copy), u259 (copy)
            if u113.Invites[InviteId] == u259 then
                u113.Invites[InviteId] = nil;
            end;
        end);
    end;

    local function withdraw(p260) -- Line: 1121
        -- upvalues: u113 (copy)
        local v261 = u113.Invites[p260];
        u113.Invites[p260] = nil;

        if type(v261) == "table" and type(v261.Expire) == "function" then
            v261.Expire();
        end;

        return v261 ~= nil;
    end;

    State.Notified:Connect(function(p262) -- Line: 1131
        -- upvalues: u113 (copy), u109 (copy), u1 (ref), u115 (copy)
        if type(p262) ~= "table" then
            return;
        end;

        if p262.Kind == "DuetInvite" then
            u113.Invited(p262);

            return;
        end;

        if p262.Kind == "DuetAnswer" then
            if p262.InviteId ~= nil and (u113.Received[p262.InviteId] or (p262.Why ~= nil or u113.Invites[p262.InviteId] ~= nil)) then
                local InviteId = p262.InviteId;
                local v263 = u113.Invites[InviteId];
                u113.Invites[InviteId] = nil;

                if type(v263) == "table" and type(v263.Expire) == "function" then
                    v263.Expire();
                end;

                local _ = v263 == nil;
                local Toast = u109.Toast;
                local v264;

                if type(p262.Text) == "string" and p262.Text ~= "" then
                    v264 = p262.Text;
                else
                    v264 = u1.ShortName(p262.Name or "The player", 20) .. " took the Duet invite back.";
                end;

                Toast(v264, "Info");

                return;
            end;

            if p262.Result == "Accepted" and (u113.SaidYesAt and os.clock() - u113.SaidYesAt < 5) then
                return;
            end;

            local v265 = u113;
            v265.Token = v265.Token + 1;
            local _ = u113.Token;
            u113.Waiting = nil;
            u113.Refresh();
            u113.SetOut(nil);
            u109.Toast(u1.AnswerText(p262), p262.Result == "Accepted" and "Success" or "Info");

            if p262.Result ~= "Accepted" and u115.IsOpen() then
                if p262.Result == "Left" then
                    u113.Partner = nil;
                end;

                u113.Go(1);
            end;
        elseif p262.Kind == "DuetSent" then
            local v266 = u113;
            v266.Token = v266.Token + 1;
            local _ = u113.Token;
            u113.Waiting = nil;
            u113.Refresh();
            local SetOut = u113.SetOut;
            local v267 = {
                InviteId = p262.InviteId,
                Expires = p262.Expires
            };
            v267.Name = p262.ToName or u113.Partner and u113.Partner.Name;
            v267.UserId = p262.To or u113.Partner and u113.Partner.UserId;
            v267.SongId = p262.SongId or u113.Picked and u113.Picked.SongId;
            SetOut(v267);

            if type(p262.Text) == "string" and p262.Text ~= "" then
                u109.Toast(p262.Text, "Success");
            end;
        elseif p262.Kind == "DuetBooked" then
            local v268 = u113.Out and u113.Out.Name;
            local v269 = u113;
            v269.Token = v269.Token + 1;
            local _ = u113.Token;
            u113.Waiting = nil;
            u113.Refresh();
            u113.SetOut(nil);

            if v268 then
                u113.SaidYesAt = os.clock();
            end;

            if type(p262.Text) == "string" and p262.Text ~= "" then
                u109.Toast((not v268 and "" or u1.ShortName(v268, 20) .. " said yes! ") .. p262.Text, p262.Style or "Success");
            end;

            if p262.Now then
                u109.CloseAll();

                return;
            end;

            if u115.IsOpen() then
                u115.Close(true);
            end;
        end;
    end);
    State.ProfileChanged:Connect(function() -- Line: 1181
        -- upvalues: u113 (copy), u115 (copy)
        u113.FromCredit();

        if u115.IsOpen() then
            u113.Refresh();
        end;
    end);

    if not u110.Mock then
        MarketplaceService.PromptProductPurchaseFinished:Connect(function(p270, p271, p272) -- Line: 1189
            -- upvalues: u111 (copy), Kit (copy), u113 (copy)
            if u111 and (p271 == u111.Id and (u111.Id ~= 0 and (p270 == Kit.LocalUserId() and u113.Waiting))) then
                if p272 then
                    local v273 = u113;
                    v273.Token = v273.Token + 1;
                    local Token = u113.Token;
                    u113.Waiting = "Sending...";
                    u113.Refresh();
                    task.delay(20, function() -- Line: 962
                        -- upvalues: u113 (ref), Token (copy)
                        if u113.Token == Token then
                            u113.Waiting = nil;
                            u113.Refresh();
                        end;
                    end);

                    return;
                end;

                local v274 = u113;
                v274.Token = v274.Token + 1;
                local _ = u113.Token;
                u113.Waiting = nil;
                u113.Refresh();
            end;
        end);
    end;

    local function fetchPrice() -- Line: 1201
        -- upvalues: u113 (copy), u111 (copy), u110 (copy), MarketplaceService (ref), u115 (copy)
        if u113.Price or not (u111 and (u111.Id ~= 0 and not u110.Mock)) then
            return;
        end;

        task.spawn(function() -- Line: 1205
            -- upvalues: MarketplaceService (ref), u111 (ref), u113 (ref), u115 (ref)
            local success, result = pcall(function() -- Line: 1206
                -- upvalues: MarketplaceService (ref), u111 (ref)
                return MarketplaceService:GetProductInfoAsync(u111.Id, Enum.InfoType.Product);
            end);

            if success and (type(result) == "table" and type(result.PriceInRobux) == "number") then
                u113.Price = result.PriceInRobux;

                if u115.IsOpen() then
                    u113.Refresh();
                end;
            end;
        end);
    end;

    local function watchBusy(p275) -- Line: 1219
        -- upvalues: u113 (copy), u1 (ref)
        local Links = u113.Links;
        local AttributeChangedSignal = p275:GetAttributeChangedSignal(u1.BUSY_ATTR);
        table.insert(Links, AttributeChangedSignal:Connect(function() -- Line: 1220
            -- upvalues: u113 (ref)
            if u113.Step == 1 then
                u113.RefreshPlayers();
            end;
        end));
    end;

    function u113.Open(p276) -- Line: 1227
        -- upvalues: u113 (copy), u110 (copy), Timing (ref), DiffLock (ref), Config (ref), Kit (copy), Players (ref), u1 (ref), u109 (copy), u111 (copy), MarketplaceService (ref), u115 (copy)
        u113.Waiting = nil;
        local v277 = u113;
        v277.Token = v277.Token + 1;
        local v278 = u110.Settings and u110.Settings.Get().Difficulty;
        u113.Mine = (not Timing.IsDifficulty(v278) or DiffLock.Needs(v278)) and (Config.DefaultDifficulty or "Easy") or v278;
        u113.Theirs = Config.DefaultDifficulty or "Easy";
        u113.Partner = nil;
        u113.Picked = nil;
        u113.Swapped = false;
        u113.Step = 1;

        if p276 then
            p276 = tonumber(p276.Partner);
        end;

        if p276 then
            for _, v in Kit.OtherPlayers() do
                if v.UserId == p276 then
                    u113.Partner = {
                        UserId = v.UserId,
                        Name = v.Name
                    };
                    u113.Step = 2;
                end;
            end;
        end;

        u113.BuildSongs();

        if #u113.Links == 0 then
            for _, v in Players:GetPlayers() do
                local Links = u113.Links;
                local AttributeChangedSignal = v:GetAttributeChangedSignal(u1.BUSY_ATTR);
                table.insert(Links, AttributeChangedSignal:Connect(function() -- Line: 1220
                    -- upvalues: u113 (ref)
                    if u113.Step == 1 then
                        u113.RefreshPlayers();
                    end;
                end));
            end;

            table.insert(u113.Links, Players.PlayerAdded:Connect(function(p279) -- Line: 1251
                -- upvalues: u113 (ref), u1 (ref)
                local Links = u113.Links;
                local AttributeChangedSignal = p279:GetAttributeChangedSignal(u1.BUSY_ATTR);
                table.insert(Links, AttributeChangedSignal:Connect(function() -- Line: 1220
                    -- upvalues: u113 (ref)
                    if u113.Step == 1 then
                        u113.RefreshPlayers();
                    end;
                end));

                if u113.Step == 1 then
                    u113.RefreshPlayers();
                end;
            end));
            table.insert(u113.Links, Players.PlayerRemoving:Connect(function(u280) -- Line: 1257
                -- upvalues: u113 (ref), u109 (ref)
                task.delay(0.2, function() -- Line: 1258
                    -- upvalues: u113 (ref), u280 (copy), u109 (ref)
                    u113.RefreshPlayers();

                    if u113.Partner and (u113.Partner.UserId == u280.UserId and (u113.Step >= 2 and not (u113.Out or u113.Waiting))) then
                        u109.Toast("They left.", "Info");
                        u113.Partner = nil;
                        u113.Go(1);
                    end;
                end);
            end));
        end;

        if not u113.Price and (u111 and (u111.Id ~= 0 and not u110.Mock)) then
            task.spawn(function() -- Line: 1205
                -- upvalues: MarketplaceService (ref), u111 (ref), u113 (ref), u115 (ref)
                local success, result = pcall(function() -- Line: 1206
                    -- upvalues: MarketplaceService (ref), u111 (ref)
                    return MarketplaceService:GetProductInfoAsync(u111.Id, Enum.InfoType.Product);
                end);

                if success and (type(result) == "table" and type(result.PriceInRobux) == "number") then
                    u113.Price = result.PriceInRobux;

                    if u115.IsOpen() then
                        u113.Refresh();
                    end;
                end;
            end);
        end;

        u113.FromCredit();
        u113.RefreshPlayers();
        u113.Refresh();
        u115.Relayout();
    end;

    function u113.Closed() -- Line: 1275
        -- upvalues: u113 (copy)
        u113.Preview.Stop();

        for _, v in u113.Links do
            v:Disconnect();
        end;

        table.clear(u113.Links);
    end;

    u115.Relayout();

    function u1.DevState() -- Line: 1286
        -- upvalues: u113 (copy), Players (ref), u1 (ref), u115 (copy), State (copy), u112 (copy)
        local v281 = {};

        for i, _ in u113.Cells do
            local v282 = {
                UserId = i
            };
            local PlayerByUserId = Players:GetPlayerByUserId(i);
            local BusyText = u1.BusyText;

            if PlayerByUserId then
                PlayerByUserId = PlayerByUserId:GetAttribute(u1.BUSY_ATTR);
            end;

            v282.Busy = BusyText(PlayerByUserId);
            table.insert(v281, v282);
        end;

        local v283 = {};

        for i in u113.Invites do
            table.insert(v283, i);
        end;

        local v284 = {
            Open = u115.IsOpen(),
            Step = u113.Step
        };
        v284.Partner = u113.Partner and u113.Partner.UserId;
        v284.SongId = u113.Picked and u113.Picked.SongId;
        v284.Swapped = u113.Swapped == true;
        v284.Mine = u113.Mine;
        v284.Theirs = u113.Theirs;
        v284.Waiting = u113.Waiting;
        v284.Out = u113.Out and {
            InviteId = u113.Out.InviteId,
            Name = u113.Out.Name
        } or nil;
        v284.Free = u1.FreeOf(((State.Profile or {}).Entitlements or {})[u1.KEY] or 0, ((State.Profile or {}).Credits or {})[u1.KEY]);
        v284.Button = u113.Main.Label.Text;
        v284.Players = v281;
        v284.Offers = #u113.Cards;
        v284.Invites = v283;
        v284.Preview = u113.Preview.State;
        v284.Soon = u1.Soon(u112);

        return v284;
    end;
end;

return u1;