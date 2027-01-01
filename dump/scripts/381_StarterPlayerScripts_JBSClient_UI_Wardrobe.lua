-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local MarketplaceService = game:GetService("MarketplaceService");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local Products = require(Shared.Products);
local Progression = require(Shared.Progression);
local LimitedLooks = require(Shared.LimitedLooks);
local Season = require(Shared.Season);
local StockView = require(Shared:WaitForChild("StockView"));
local Chairs = require(Shared.Chairs);
local Instruments = require(Shared.Instruments);
local TitleStyles = require(Shared.TitleStyles);
local TitleChoice = require(Shared:WaitForChild("TitleChoice"));
local DressCut = require(Shared:WaitForChild("DressCut"));
local LaneLooks = require(Shared:WaitForChild("LaneLooks"));
local AvatarPreview = require(script.Parent:WaitForChild("AvatarPreview"));
local LanePreview = require(script.Parent:WaitForChild("LanePreview"));
local ShatterColors = require(script.Parent:WaitForChild("ShatterColors"));
local Shop = require(script.Parent:WaitForChild("Shop"));
local TitlePlate = require(script.Parent.Parent:WaitForChild("Gameplay"):WaitForChild("TitlePlate"));
local u1 = { {
        Id = "Outfit",
        Text = "Outfits",
        Kinds = { "Outfit" }
    }, {
        Id = "Title",
        Text = "Name Titles",
        Kinds = { "Title" }
    }, {
        Id = "Finish",
        Text = "Instrument Finish",
        Kinds = { "Finish" }
    }, {
        Id = "Animations",
        Text = "Animations",
        Kinds = { "Personality", "Dance" }
    }, {
        Id = "Stand",
        Text = "Stand/Chair",
        Kinds = { "Stand" }
    }, {
        Id = "Lane",
        Text = "Lanes",
        Kinds = { "Lane" }
    } };
local u2 = {};
local u3 = {};
local u4 = {};

for _, v in u1 do
    u2[v.Id] = v;
    local v5 = v;

    for _, v2 in v.Kinds do
        u3[v2] = v5.Id;
    end;
end;

local u6 = {};
local u7 = {};
local u8 = {
    Personality = "Personalities",
    Dance = "Dances",
    Lane = "Lane skins"
};

for _, v in { { 1, 1 }, { 2, 2 }, { 3, 3 }, { 4, 10 } } do
    local v9 = {
        Kind = "Title",
        Price = 0,
        Id = "Board_" .. v[1],
        Board = v
    };
    local v10;

    if v[1] == v[2] then
        v10 = TitleStyles.Global[v[1]].Name;
    else
        v10 = TitleStyles.GlobalAny.Name;
    end;

    v9.Name = v10;
    local v11;

    if v[1] == v[2] then
        v11 = "#" .. v[1];
    else
        v11 = string.format("#%d to #%d", v[1], v[2]);
    end;

    v9.Range = v11;
    u6[v9.Id] = v9;
    local v12;

    if v[1] == v[2] then
        v12 = TitleStyles.Global[v[1]].Id;
    else
        v12 = TitleStyles.GlobalAny.Id;
    end;

    u7[v12] = v9;
end;

local function boardPlace() -- Line: 83
    -- upvalues: Players (copy), TitleStyles (copy)
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:GetAttribute("JBS_GlobalRank");
    end;

    if type(LocalPlayer) == "number" and TitleStyles.Global[LocalPlayer] then
        return LocalPlayer;
    end;

    return nil;
end;

local function boardWornName(p13) -- Line: 89
    -- upvalues: Players (copy), TitleStyles (copy)
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:GetAttribute("JBS_GlobalRank");
    end;

    if type(LocalPlayer) ~= "number" or not TitleStyles.Global[LocalPlayer] then
        LocalPlayer = nil;
    end;

    if LocalPlayer == nil or (p13.Board[1] > LocalPlayer or LocalPlayer > p13.Board[2]) then
        return p13.Name;
    end;

    return TitleStyles.Global[LocalPlayer].Name;
end;

local u14 = {
    Kind = "Title",
    Price = 0,
    OwnerOnly = true,
    Blurb = "Only you can wear it.",
    Id = TitleStyles.Owner.Id,
    Name = TitleStyles.Owner.Name
};

local function isOwner() -- Line: 103
    -- upvalues: Players (copy)
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:FindFirstChildOfClass("PlayerGui");
    end;

    local v15;

    if LocalPlayer == nil then
        v15 = false;
    else
        v15 = LocalPlayer:FindFirstChild("JBS_Owner") ~= nil;
    end;

    return v15;
end;

local function ownerTitle(p16) -- Line: 109
    -- upvalues: u14 (copy), Players (copy)
    if p16 == u14.Id then
        local LocalPlayer = Players.LocalPlayer;

        if LocalPlayer then
            LocalPlayer = LocalPlayer:FindFirstChildOfClass("PlayerGui");
        end;

        local v17;

        if LocalPlayer == nil then
            v17 = false;
        else
            v17 = LocalPlayer:FindFirstChild("JBS_Owner") ~= nil;
        end;

        if v17 then
            return u14;
        end;
    end;

    return nil;
end;

local function titleRows() -- Line: 115
    -- upvalues: Progression (copy), TitleStyles (copy), Players (copy), u7 (copy), u14 (copy)
    local v18 = {};

    for _, v in Progression.Cosmetics do
        if v.Kind == "Title" then
            table.insert(v18, v.Id);
        end;
    end;

    local v19 = {};
    local WardrobeRows = TitleStyles.WardrobeRows;
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:FindFirstChildOfClass("PlayerGui");
    end;

    local v20;

    if LocalPlayer == nil then
        v20 = false;
    else
        v20 = LocalPlayer:FindFirstChild("JBS_Owner") ~= nil;
    end;

    for _, v in WardrobeRows(v20, v18) do
        local v21 = Progression.CosmeticById[v] or u7[v];

        if not v21 then
            if v == u14.Id then
                local LocalPlayer2 = Players.LocalPlayer;

                if LocalPlayer2 then
                    LocalPlayer2 = LocalPlayer2:FindFirstChildOfClass("PlayerGui");
                end;

                local v22;

                if LocalPlayer2 == nil then
                    v22 = false;
                else
                    v22 = LocalPlayer2:FindFirstChild("JBS_Owner") ~= nil;
                end;

                if v22 then
                    v21 = u14;
                else
                    v21 = nil;
                end;
            else
                v21 = nil;
            end;
        end;

        if v21 and v21.Kind == "Title" then
            table.insert(v19, v21);
        end;
    end;

    return v19;
end;

local function wornTitle(p23) -- Line: 134
    -- upvalues: Players (copy), TitleChoice (copy), Progression (copy), u7 (copy), u14 (copy)
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:GetAttribute("JBS_Title");
    end;

    local v24;

    if type(LocalPlayer) == "string" then
        v24 = TitleChoice.WornId(LocalPlayer);
    else
        v24 = ((p23 or {}).Equipped or {}).Title;
    end;

    local v25;

    if v24 then
        v25 = Progression.CosmeticById[v24] or u7[v24];

        if not v25 then
            if v24 == u14.Id then
                local LocalPlayer2 = Players.LocalPlayer;

                if LocalPlayer2 then
                    LocalPlayer2 = LocalPlayer2:FindFirstChildOfClass("PlayerGui");
                end;

                local v26;

                if LocalPlayer2 == nil then
                    v26 = false;
                else
                    v26 = LocalPlayer2:FindFirstChild("JBS_Owner") ~= nil;
                end;

                if v26 then
                    return u14;
                end;
            end;

            return nil;
        end;
    else
        v25 = nil;
    end;

    return v25;
end;

function u4.LivePrice(p27) -- Line: 145
    local v28;

    if type(p27) == "table" and (p27.Look ~= nil or p27.Bundle ~= nil) and (type(p27.Id) == "number" and p27.Id ~= 0) then
        v28 = not p27.Retired and (p27.Kind == nil and true or p27.Kind == "DevProduct");
    else
        v28 = false;
    end;

    return v28;
end;

function u4.KitState(p29, p30, p31) -- Line: 156
    -- upvalues: Products (copy), Season (copy)
    if type(p29) ~= "table" or (type(p29.Bundle) ~= "string" or p30 == true) then
        return nil;
    end;

    local v32 = Products.ByKey[p29.Bundle];

    if v32 then
        return (v32.Retired or v32.Season == "Xmas" and Season.Xmas ~= true) and "Gone" or (Products.Unpriced(p29.Bundle) and p31 ~= true and "Hidden" or nil);
    end;

    return nil;
end;

function u4.BuyWords(p33, p34) -- Line: 173
    if type(p33) ~= "table" or p33.Bundle == nil then
        return "Buy · " .. p34;
    end;

    local v35 = type(p33.Name) == "string" and (p33.Name or "") or "";

    if v35 == "" or #v35 > 16 then
        return "Buy the set · " .. p34;
    end;

    return "Buy " .. v35 .. " · " .. p34;
end;

function u4.Start(u36, u37) -- Line: 181
    -- upvalues: u1 (copy), Progression (copy), u3 (copy), u2 (copy), LimitedLooks (copy), u4 (copy), Shop (copy), TitleChoice (copy), Products (copy), MarketplaceService (copy), Players (copy), TitleStyles (copy), wornTitle (copy), RunService (copy), StockView (copy), Chairs (copy), Instruments (copy), ShatterColors (copy)
    local Kit = u36.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local State = u37.State;
    local u38 = {};
    local u39 = nil;
    u39 = u36.Window({
        Name = "Wardrobe",
        Title = "Wardrobe",
        NarrowMaxH = 760,
        MaxSize = Vector2.new(1180, 680),
        Tabs = u1,

        Selection = function() -- Line: 193, Name: Selection
            -- upvalues: u38 (copy)
            return u38.room and u38.room.btn;
        end,

        OnTab = function(p40) -- Line: 196, Name: OnTab
            -- upvalues: u38 (copy)
            if u38.room then
                u38.room.SetTab(p40);
            end;
        end,

        OnOpen = function(p41) -- Line: 201, Name: OnOpen
            -- upvalues: Progression (ref), u3 (ref), u2 (ref), u39 (ref), u1 (ref), u38 (copy)
            local v42 = p41 and p41.Item and Progression.CosmeticById[p41.Item];
            local v43 = v42 and u3[v42.Kind] or p41 and (u2[p41.Tab] and p41.Tab or u3[p41.Tab]) or (u39.Tab or u1[1].Id);

            if v42 then
                u38.room.Sel[v43] = Progression.BaseOf(v42.Id);
                u38.room.Color[v42.Kind] = v42.Of and v42.Color or nil;
            end;

            u38.fetchPrices();
            u38.room.SetActive(true);
            u39.SetTab(v43);
            u38.atSaleEnd();
        end,

        OnClose = function() -- Line: 214, Name: OnClose
            -- upvalues: u38 (copy)
            u38.room.SetActive(false);
            table.clear(u38.room.Color);
        end
    });

    function u38.atSaleEnd() -- Line: 224
        -- upvalues: u38 (copy), LimitedLooks (ref), u36 (copy), u39 (ref), u4 (ref)
        if u38.saleEndWait then
            task.cancel(u38.saleEndWait);
            u38.saleEndWait = nil;
        end;

        local v44 = LimitedLooks.Ends - LimitedLooks.Now();

        if v44 > 0 then
            u38.saleEndWait = task.delay(v44 + 0.1, function() -- Line: 231
                -- upvalues: u38 (ref), u36 (ref), u39 (ref), u4 (ref)
                u38.saleEndWait = nil;
                local FittingRoom = u36.Windows.FittingRoom;

                if u39.IsOpen() or FittingRoom and FittingRoom.IsOpen() then
                    u4.Refresh();
                end;
            end);
        end;
    end;

    local u45 = new("Frame", {
        Name = "Purse",
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ZIndex = 7,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -72, 0, 5),
        Size = UDim2.fromOffset(0, 42),
        AutomaticSize = Enum.AutomaticSize.X,
        Paint = {
            BackgroundColor3 = "PanelHi"
        },
        Parent = u39.Header
    }, {
        Kit.corner(Theme.Radius.Pill),
        Kit.stroke("Stroke", 1.5, 0.2),
        Kit.pad(0, 7, 0, 13),
        Kit.list(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)
    });
    local u46 = Kit.icon("bag", u45, 22, 8, "AccentBright");
    u46.LayoutOrder = 1;
    Kit.cashPlus({
        Order = 3,
        Z = 8,
        Parent = u45,

        OnClick = function() -- Line: 251, Name: OnClick
            -- upvalues: u36 (copy)
            u36.Open("Shop", {
                Tab = "Passes",
                Focus = "Cash",
                From = "Wardrobe"
            });
        end
    });
    local u47 = Kit.text({
        Name = "Cash",
        Text = "0",
        Font = "BodyBold",
        Size = 19,
        Color = "AccentBright",
        Order = 2,
        Z = 8,
        Wrap = false,
        Dim = UDim2.fromOffset(0, 42),
        Auto = Enum.AutomaticSize.X,
        Parent = u45
    });
    local u48 = true;

    function u38.showCash() -- Line: 256
        -- upvalues: Kit (copy), State (copy), u47 (copy), u48 (ref)
        local v49 = Kit.Format.Number((State.Profile or {}).JazzCash or 0);

        if u48 then
            v49 = v49 .. " Jazz Cash";
        end;

        u47.Text = v49;
    end;

    local function pursePlace() -- Line: 260
        -- upvalues: u39 (ref), u45 (copy), Kit (copy)
        local SetHeadRight = u39.SetHeadRight;
        local v50 = u45.AbsoluteSize.X / math.max(0.01, Kit.Scale or 1);
        SetHeadRight(math.ceil(v50) + 8);
    end;

    u45:GetPropertyChangedSignal("AbsoluteSize"):Connect(pursePlace);

    function u39.OnLayout(p51) -- Line: 264
        -- upvalues: u48 (ref), u46 (copy), u38 (copy)
        u48 = p51 >= 520;
        u46.Visible = p51 >= 360;
        u38.showCash();
    end;

    u39.Relayout();
    local SetHeadRight = u39.SetHeadRight;
    local v52 = u45.AbsoluteSize.X / math.max(0.01, Kit.Scale or 1);
    SetHeadRight(math.ceil(v52) + 8);

    local function pending(p53, p54) -- Line: 275
        -- upvalues: Shop (ref), u36 (copy), u4 (ref)
        return Shop.Pending(u36, p53, p54, u4.Refresh);
    end;

    local function rankIndex(p55) -- Line: 278
        -- upvalues: Progression (ref)
        for i, v in Progression.Ranks do
            if v.Name == p55 then
                return i;
            end;
        end;

        return 1;
    end;

    local function cosmeticAct(u56, u57) -- Line: 288
        -- upvalues: Kit (copy), u36 (copy), u37 (copy), Shop (ref), u4 (ref), TitleChoice (ref), u38 (copy), u3 (ref), Products (ref)
        if u57:GetAttribute("Disabled") then
            return;
        end;

        Kit.sound("Click");
        local Attribute = u57:GetAttribute("Act");

        if Attribute == "Buy" then
            u36.Confirm({
                Ok = "Buy",
                Title = "Buy " .. u56.Name .. "?",
                Text = string.format("This costs ♪ %s Jazz Cash.", Kit.Format.Number(u56.Price))
            }, function(p58) -- Line: 295
                -- upvalues: u57 (copy), u37 (ref), u56 (copy), Shop (ref), u36 (ref), u4 (ref), Kit (ref)
                if p58 then
                    local v59 = Shop.Pending(u36, u57, function() -- Line: 297
                        -- upvalues: u37 (ref), u56 (ref)
                        return u37.Actions.Call("BuyCosmetic", {
                            id = u56.Id
                        });
                    end, u4.Refresh);

                    if v59 and v59.ok then
                        Kit.sound("Purchase");
                        u36.Toast("You bought " .. u56.Name .. ", and it\'s on!", "Reward");
                    end;
                end;
            end);

            return;
        end;

        if Attribute == "Equip" then
            Shop.Pending(u36, u57, function() -- Line: 307
                -- upvalues: u37 (ref), u56 (copy), TitleChoice (ref)
                local Call = u37.Actions.Call;
                local v60 = {};
                local v61;

                if u56.Board then
                    v61 = TitleChoice.GlobalId;
                else
                    v61 = u56.Id;
                end;

                v60.id = v61;

                return Call("Equip", v60);
            end, u4.Refresh);

            return;
        end;

        if Attribute == "Unequip" then
            u38.room.Sel[u3[u56.Kind]] = u56.Id;
            Shop.Pending(u36, u57, function() -- Line: 313
                -- upvalues: u37 (ref)
                return u37.Actions.Call("Equip", {
                    id = ""
                });
            end, u4.Refresh);

            return;
        end;

        if Attribute == "Pass" then
            local FittingRoom = u36.Windows.FittingRoom;

            if FittingRoom and FittingRoom.IsOpen() then
                FittingRoom.Close(true);
            end;

            u36.Open("Shop", {
                Tab = "Passes",
                From = "Wardrobe"
            });

            return;
        end;

        if Attribute ~= "Bundle" then
            if Attribute == "BuyLook" then
                Shop.Pending(u36, u57, function() -- Line: 331
                    -- upvalues: u37 (ref), u56 (copy)
                    return u37.Actions.Call("Buy", {
                        key = u56.Product
                    });
                end, u4.Refresh);

                return;
            end;

            if Attribute == "TestLook" then
                Shop.Pending(u36, u57, function() -- Line: 335
                    -- upvalues: u37 (ref), u56 (copy)
                    return u37.Actions.Call("TestGrant", {
                        key = u56.Product
                    });
                end, u4.Refresh);
            end;

            return;
        end;

        local FittingRoom = u36.Windows.FittingRoom;

        if FittingRoom and FittingRoom.IsOpen() then
            FittingRoom.Close(true);
        end;

        u36.Open("Shop", table.find(Products.Kits, u56.Bundle) and {
            Tab = "Looks",
            From = "Wardrobe",
            Kit = u56.Bundle,
            Color = u56.Color
        } or {
            Top = true,
            From = "Wardrobe"
        });
    end;

    u38.prices = {};

    function u38.fetchPrices() -- Line: 342
        -- upvalues: u38 (copy), u37 (copy), Products (ref), u4 (ref), MarketplaceService (ref)
        if u38.asked or u37.Mock then
            return;
        end;

        u38.asked = true;

        for _, v in Products.List do
            if u4.LivePrice(v) then
                task.spawn(function() -- Line: 349
                    -- upvalues: MarketplaceService (ref), v (copy), u38 (ref), u4 (ref)
                    local success, result = pcall(function() -- Line: 350
                        -- upvalues: MarketplaceService (ref), v (ref)
                        return MarketplaceService:GetProductInfoAsync(v.Id, Enum.InfoType.Product);
                    end);

                    if success and (type(result) == "table" and type(result.PriceInRobux) == "number") then
                        u38.prices[v.Key] = result.PriceInRobux;
                        u4.Refresh();
                    end;
                end);
            end;
        end;
    end;

    u38.cosmeticAct = cosmeticAct;

    function u38.profile() -- Line: 272
        -- upvalues: State (copy)
        return State.Profile or {};
    end;

    function u38.inWorn(p62) -- Line: 364
        -- upvalues: Progression (ref), State (copy)
        local v63;

        if p62 and p62.Color then
            v63 = Progression.CosmeticById[((State.Profile or {}).Equipped or {})[p62.Kind] or ""];
        else
            v63 = nil;
        end;

        if v63 and Progression.BaseOf(v63.Id) == Progression.BaseOf(p62.Id) then
            return v63;
        end;

        return p62;
    end;

    function u38.cosmeticState(p64, p65, p66) -- Line: 370
        -- upvalues: Players (ref), TitleStyles (ref), wornTitle (ref), State (copy), Progression (ref), Products (ref), u4 (ref), RunService (ref), Kit (copy), StockView (ref), LimitedLooks (ref), u38 (copy)
        if p64.Board then
            local LocalPlayer = Players.LocalPlayer;

            if LocalPlayer then
                LocalPlayer = LocalPlayer:GetAttribute("JBS_GlobalRank");
            end;

            if type(LocalPlayer) ~= "number" or not TitleStyles.Global[LocalPlayer] then
                LocalPlayer = nil;
            end;

            return LocalPlayer and (p64.Board[1] <= LocalPlayer and LocalPlayer <= p64.Board[2]) and (wornTitle(p65 or (State.Profile or {})) == p64 and {
                Equipped = true,
                Gate = "Yours while you hold your place on the leaderboard",
                Act = "Unequip",
                Text = "Unequip",
                Style = "Secondary",
                Enabled = true
            } or {
                Gate = "Yours while you hold your place on the leaderboard",
                Act = "Equip",
                Text = "Equip",
                Word = "Yours now",
                Style = "Gold",
                Enabled = true
            }) or {
                Act = "None",
                Lock = true,
                Style = "Ghost",
                Enabled = false,
                Gate = "Yours to wear while you hold " .. p64.Range .. " on the leaderboard",
                Text = p64.Range
            };
        end;

        local v67 = p65 or (State.Profile or {});

        if not p66 then
            local Name = Progression.Rank(v67.Reputation or 0).Name;
            p66 = 1;

            for i, v in Progression.Ranks do
                if v.Name == Name then
                    p66 = i;
                    break;
                end;
            end;
        end;

        local v68 = v67.JazzCash or 0;
        local v69 = v67.Owned or {};
        local v70 = v67.Equipped or {};
        local v71 = Progression.OwnedIn(v69, p64.Id) or p64.OldPass ~= nil and State.HasPass(p64.OldPass);

        if not v71 then
            if p64.Price == 0 then
                v71 = not (p64.Pass or (p64.Product or p64.Bundle)) and not p64.Rank;
            else
                v71 = false;
            end;
        end;

        local v72;

        if p64.Kind == "Title" then
            v72 = wornTitle(v67) == p64;
        elseif v70[p64.Kind] == p64.Id then
            v72 = p64.Of == nil and true or v71;
        else
            v72 = false;
        end;

        local v73 = not p64.Pass or State.HasPass(p64.Pass);
        local v74;

        if v69[p64.Id] == true then
            v74 = true;
        else
            v74 = not p64.Rank;

            if not v74 then
                local Rank = p64.Rank;
                local v75 = 1;

                for i, v in Progression.Ranks do
                    if v.Name == Rank then
                        v75 = i;
                        break;
                    end;
                end;

                if v75 <= p66 then
                    v74 = true;
                else
                    v74 = false;
                end;
            end;
        end;

        local v76;

        if type(p64.Mastery) == "number" and v69[p64.Id] ~= true then
            if Progression.MasteryGateMet == nil then
                v76 = false;
            else
                v76 = Progression.MasteryGateMet(p64, v67.Mastery) == true;
            end;
        else
            v76 = true;
        end;

        if v72 then
            return {
                Equipped = true,
                Gate = "Equipped",
                Style = "Secondary",
                Act = p64.Kind == "Title" and "Unequip" or "None",
                Text = p64.Kind == "Title" and "Unequip" or "✓ Equipped",
                Enabled = p64.Kind == "Title"
            };
        end;

        if not p64.Bundle or v71 then
            if not (v71 or LimitedLooks.OnSale(p64.Id, LimitedLooks.Now())) then
                return {
                    Gate = "",
                    Act = "None",
                    Text = "No longer sold",
                    Style = "Ghost",
                    Enabled = false
                };
            end;

            if p64.Product and not v71 then
                local v77 = Products.ByKey[p64.Product];
                local v78 = "R$ " .. Kit.Format.Number(u38.prices[p64.Product] or (v77 and (v77.Price or 0) or 0));

                return v77 and v77.Id ~= 0 and {
                    Gate = "",
                    Act = "BuyLook",
                    Style = "Gold",
                    Enabled = true,
                    Text = v78,
                    Button = u4.BuyWords(v77, v78)
                } or (v77 and RunService:IsStudio() and {
                    Gate = "Not on sale yet",
                    Act = "TestLook",
                    Button = "Test grant (Studio only)",
                    Style = "Ghost",
                    Enabled = true,
                    Text = v78
                } or {
                    Gate = "",
                    Act = "None",
                    Text = "Coming soon",
                    Style = "Ghost",
                    Enabled = false
                });
            end;

            if v73 then
                return not v74 and {
                    Act = "None",
                    Lock = true,
                    Style = "Ghost",
                    Enabled = false,
                    Gate = "Reach the " .. p64.Rank .. " rank to unlock",
                    Text = p64.Rank
                } or (not v76 and {
                    Act = "None",
                    Lock = true,
                    Style = "Ghost",
                    Enabled = false,
                    Gate = string.format("Reach mastery level %d on any instrument to unlock", p64.Mastery),
                    Text = "Mastery " .. p64.Mastery
                } or ((v71 or p64.Price == 0) and {
                    Act = "Equip",
                    Text = "Equip",
                    Style = "Gold",
                    Enabled = true,
                    Gate = p64.Pass and "Pass item" or (p64.Mastery and "Mastery unlock" or "Owned")
                } or {
                    Act = "Buy",
                    Style = "Gold",
                    Gate = p64.Price <= v68 and "" or string.format("Need ♪ %s more", Kit.Format.Number(p64.Price - v68)),
                    Text = "♪ " .. Kit.Format.Number(p64.Price),
                    Enabled = p64.Price <= v68
                }));
            end;

            local v79 = Products.ByKey[p64.Pass];

            return {
                Act = "Pass",
                Text = "See pass",
                Lock = true,
                Style = "Ghost",
                Enabled = true,
                Gate = "Included with " .. (v79 and v79.Name or p64.Pass)
            };
        end;

        local v80 = Products.ByKey[p64.Bundle];
        local v81 = u4.KitState(p64, false, Products.TestHere(RunService:IsStudio()));

        if v81 == "Gone" then
            return {
                Act = "None",
                Text = "No longer sold",
                Style = "Ghost",
                Enabled = false,
                Gate = not v80 and "" or "From the " .. v80.Name
            };
        end;

        if v81 == "Hidden" then
            return {
                Gate = "",
                Act = "None",
                Text = "Coming soon",
                Style = "Ghost",
                Enabled = false
            };
        end;

        if v80 and v80.Kind == "JazzCash" then
            return Products.CashKitSold(p64.Bundle) and {
                Act = "Bundle",
                Word = "See bundle",
                Style = "Gold",
                Enabled = true,
                Gate = "Comes with the " .. v80.Name,
                Text = "See bundle · ♪ " .. Kit.Format.Number(v80.Cash)
            } or {
                Act = "None",
                Text = "No longer sold",
                Style = "Ghost",
                Enabled = false,
                Gate = "From the " .. v80.Name
            };
        end;

        return v80 and (v80.Supply and StockView.Read(v80) == "Out") and {
            Act = "None",
            Text = "Sold out",
            Style = "Ghost",
            Enabled = false,
            Gate = "From the " .. v80.Name
        } or (v80 and (v80.Id ~= 0 or Products.TestHere(RunService:IsStudio())) and not (v80.Bundle and (v80.Bundle.Until and workspace:GetServerTimeNow() >= v80.Bundle.Until)) and {
            Act = "Bundle",
            Text = "See bundle",
            Style = "Gold",
            Enabled = true,
            Gate = "Comes with the " .. v80.Name
        } or {
            Act = "None",
            Style = "Ghost",
            Enabled = false,
            Gate = (not v80 or v80.Id == 0) and "" or "From the " .. v80.Name,
            Text = v80 and v80.Id ~= 0 and "No longer sold" or "Coming soon"
        });
    end;

    function u38.applyLook(p82, p83) -- Line: 459
        -- upvalues: Kit (copy)
        p82:SetAttribute("Act", p83.Act);
        local Button = p83.Button;

        if not Button then
            if p83.Act == "BuyLook" then
                Button = "Buy · " .. p83.Text;
            else
                Button = p83.Text;
            end;
        end;

        Kit.setButtonText(p82, Button);
        Kit.setStyle(p82, p83.Style);

        if p82:GetAttribute("Glyph") == "lock" ~= (p83.Lock == true) then
            Kit.setButtonIcon(p82, p83.Lock and "lock" or nil);
        end;

        Kit.setEnabled(p82, p83.Enabled);
    end;

    u38.room = u4.Room(u36, u37, u38, u39.Body);
    local v84 = Products.TestHere(RunService:IsStudio());
    local u85 = {};

    for _, v in Progression.Cosmetics do
        if v.Kind == "Finish" and u4.KitState(v, false, v84) ~= "Hidden" then
            table.insert(u85, v);
        end;
    end;

    local u86 = {};

    for _, v in Chairs.List do
        if v.Default and not table.find(u86, v.Default) then
            table.insert(u86, v.Default);
        end;
    end;

    for _, v in { "Clarinet", "Flute" } do
        if not table.find(u86, v) then
            table.insert(u86, v);
        end;
    end;

    local u87 = {
        Finish = 1,
        Inst = 1
    };

    local function myInstrument() -- Line: 502
        -- upvalues: State (copy), Progression (ref), Chairs (ref)
        local v88 = State.MyChair() or State.MyNext();

        if not v88 then
            local Mastery = (State.Profile or {}).Mastery;
            local v89 = 0;

            for i, v in Mastery and Mastery.Families or {} do
                local v90 = Progression.FamilyChair[i];

                if type(v) == "number" and (v89 < v and (v90 and Chairs.ById[v90])) then
                    v88 = v90;
                    v89 = v;
                end;
            end;
        end;

        local v91;

        if v88 then
            v91 = Chairs.ById[v88];
        else
            v91 = v88;
        end;

        local Current = State.Current;
        local v92 = Current and Current.Session and Current.Session.Variants;

        return v92 and (v88 and v92[v88]) or (v91 and v91.Default or "AltoSax");
    end;

    local u94 = u36.Window({
        Name = "FittingRoom",
        Title = "Fitting Room",
        Subtitle = "Try a finish on your instrument. Nothing is bought until you choose.",
        Modal = true,
        NarrowMaxH = 680,
        MaxSize = Vector2.new(780, 470),

        Selection = function() -- Line: 523, Name: Selection
            -- upvalues: u87 (copy)
            return u87.Action;
        end,

        OnOpen = function(p93) -- Line: 526, Name: OnOpen
            -- upvalues: u87 (copy), u38 (copy)
            u87.Open(p93);
            u38.atSaleEnd();
        end,

        OnClose = function() -- Line: 530, Name: OnClose
            -- upvalues: u87 (copy)
            if u87.Preview then
                u87.Preview:Release();
            end;
        end
    });
    local Body = u94.Body;
    u87.Stage = Kit.panel({
        Name = "Stage",
        Color = "PanelHi",
        Z = 8,
        StrokeTransparency = 0.3,
        Clip = true,
        Parent = Body,
        Radius = Theme.Radius.Medium
    });
    local u95 = new("Frame", {
        Name = "Model",
        BackgroundTransparency = 1,
        ZIndex = 9,
        Position = UDim2.fromOffset(8, 8),
        Size = UDim2.new(1, -16, 1, -76),
        Parent = u87.Stage
    });
    Kit.stageLight(u95, 8, {
        FloorY = 0.94,
        ShadowW = 0.5
    }).Parent = u87.Stage;
    u87.Preview = Kit.instrumentPreview("AltoSax", u95, 9);
    Kit.iconButton({
        Name = "PrevInstrument",
        Text = "‹",
        TextSize = 30,
        Z = 10,
        Anchor = Vector2.new(0, 1),
        Pos = UDim2.new(0, 8, 1, -8),
        Parent = u87.Stage,

        OnClick = function() -- Line: 544, Name: OnClick
            -- upvalues: u87 (copy)
            u87.StepInst(-1);
        end
    });
    Kit.iconButton({
        Name = "NextInstrument",
        Text = "›",
        TextSize = 30,
        Z = 10,
        Anchor = Vector2.new(1, 1),
        Pos = UDim2.new(1, -8, 1, -8),
        Parent = u87.Stage,

        OnClick = function() -- Line: 547, Name: OnClick
            -- upvalues: u87 (copy)
            u87.StepInst(1);
        end
    });
    u87.instName = Kit.text({
        Text = "",
        Font = "BodyBold",
        Size = 15,
        Z = 10,
        Truncate = true,
        Dim = UDim2.new(1, -144, 0, 56),
        Anchor = Vector2.new(0.5, 1),
        Pos = UDim2.new(0.5, 0, 1, -8),
        X = Enum.TextXAlignment.Center,
        Parent = u87.Stage
    });
    u87.Info = Kit.scroll({
        Name = "Info",
        Kind = "List",
        Parent = Body
    });
    u87.Info.ZIndex = 8;
    Kit.list(Enum.FillDirection.Vertical, 12).Parent = u87.Info;
    Kit.pad(2, 8, 8, 2).Parent = u87.Info;
    Kit.text({
        Text = "INSTRUMENT FINISH",
        Font = "Display",
        Size = 15,
        Color = "Accent",
        Order = 1,
        Z = 9,
        Dim = UDim2.new(1, 0, 0, 20),
        Parent = u87.Info
    });
    u87.name = Kit.text({
        Text = "",
        Font = "Display",
        Size = 28,
        Color = "AccentBright",
        Order = 2,
        Z = 9,
        Truncate = true,
        Wrap = false,
        Dim = UDim2.new(1, 0, 0, 36),
        Parent = u87.Info
    });
    u87.swatch = new("Frame", {
        Name = "Swatch",
        BorderSizePixel = 0,
        LayoutOrder = 3,
        ZIndex = 9,
        Size = UDim2.new(1, 0, 0, 14),
        BackgroundColor3 = Color3.new(1, 1, 1),
        Parent = u87.Info
    }, { Kit.corner(Theme.Radius.Pill), Kit.stroke("StrokeSoft", 1, 0.4) });
    u87.swatchGrad = new("UIGradient", {
        Parent = u87.swatch
    });
    u87.gate = Kit.text({
        Text = "",
        Size = 15,
        Color = "TextDim",
        Order = 4,
        Z = 9,
        Dim = UDim2.new(1, 0, 0, 0),
        Auto = Enum.AutomaticSize.Y,
        Parent = u87.Info
    });
    local v96 = new("Frame", {
        Name = "Steps",
        BackgroundTransparency = 1,
        LayoutOrder = 5,
        ZIndex = 9,
        Size = UDim2.new(1, 0, 0, 56),
        Parent = u87.Info
    }, { Kit.list(Enum.FillDirection.Horizontal, 8) });
    Kit.button({
        Name = "PrevFinish",
        Text = "‹  Previous",
        Style = "Ghost",
        Order = 1,
        TextSize = 16,
        Z = 10,
        Size = UDim2.new(0.5, -4, 1, 0),
        Parent = v96,

        OnClick = function() -- Line: 566, Name: OnClick
            -- upvalues: u87 (copy)
            u87.StepFinish(-1);
        end
    });
    Kit.button({
        Name = "NextFinish",
        Text = "Next  ›",
        Style = "Ghost",
        Order = 2,
        TextSize = 16,
        Z = 10,
        Size = UDim2.new(0.5, -4, 1, 0),
        Parent = v96,

        OnClick = function() -- Line: 569, Name: OnClick
            -- upvalues: u87 (copy)
            u87.StepFinish(1);
        end
    });
    u87.Action = Kit.button({
        Name = "Action",
        Text = "",
        Style = "Gold",
        Order = 6,
        TextSize = 17,
        Z = 10,
        Sound = false,
        Size = UDim2.new(1, 0, 0, 56),
        Parent = u87.Info
    });
    u87.Action.Activated:Connect(function() -- Line: 573
        -- upvalues: u38 (copy), u85 (copy), u87 (copy)
        local v97 = u38.inWorn(u85[u87.Finish]);

        if v97 then
            u38.cosmeticAct(v97, u87.Action);
        end;
    end);
    Kit.text({
        Text = "Finishes change only how your instrument looks, never how it sounds. Everyone in the club sees yours on stage.",
        Size = 14,
        Color = "TextDim",
        Order = 7,
        Z = 9,
        Dim = UDim2.new(1, 0, 0, 0),
        Auto = Enum.AutomaticSize.Y,
        Parent = u87.Info
    });
    Kit.scaleDown(u87.name, 20);
    Kit.scaleDown(u87.instName, 13);

    local function placeName(p98) -- Line: 589
        -- upvalues: u87 (copy), u95 (copy)
        if p98 - 144 < 110 then
            u87.instName.Size = UDim2.new(1, -16, 0, 24);
            u87.instName.Position = UDim2.new(0.5, 0, 1, -68);
            u95.Size = UDim2.new(1, -16, 1, -104);

            return;
        end;

        u87.instName.Size = UDim2.new(1, -144, 0, 56);
        u87.instName.Position = UDim2.new(0.5, 0, 1, -8);
        u95.Size = UDim2.new(1, -16, 1, -76);
    end;

    local function fitLayout() -- Line: 600
        -- upvalues: Kit (copy), Body (copy), u87 (copy), placeName (copy)
        local math_max_ret = math.max(0.01, Kit.Scale);
        local v99 = Body.AbsoluteSize.X / math_max_ret;
        local v100 = Body.AbsoluteSize.Y / math_max_ret;

        if v99 < 560 then
            local math_clamp_ret = math.clamp(v100 * 0.45, 150, 260);
            local math_floor_ret = math.floor(math_clamp_ret);
            u87.Stage.Size = UDim2.new(1, 0, 0, math_floor_ret);
            u87.Info.Position = UDim2.fromOffset(0, math_floor_ret + 12);
            u87.Info.Size = UDim2.new(1, 0, 1, -(math_floor_ret + 12));
            placeName(v99);

            return;
        end;

        local math_min_ret = math.min(v100, v99 * 0.46);
        local math_clamp_ret = math.clamp(math_min_ret, 150, 340);
        local math_floor_ret = math.floor(math_clamp_ret);
        local Stage = u87.Stage;
        local UDim2_fromOffset = UDim2.fromOffset;
        local math_min_ret2 = math.min(math_floor_ret, v100);
        Stage.Size = UDim2_fromOffset(math_floor_ret, (math.max(150, math_min_ret2)));
        u87.Info.Position = UDim2.fromOffset(math_floor_ret + 16, 0);
        u87.Info.Size = UDim2.new(1, -(math_floor_ret + 16), 1, 0);
        placeName(math_floor_ret);
    end;

    Body:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitLayout);
    fitLayout();

    function u38.fitRefresh() -- Line: 620
        -- upvalues: u38 (copy), u85 (copy), u87 (copy), u94 (copy)
        local v101 = u38.inWorn(u85[u87.Finish]);

        if not (v101 and u94.IsOpen()) then
            return;
        end;

        local v102 = u38.cosmeticState(v101);
        local string_format_ret = string.format("Finish %d of %d", u87.Finish, #u85);

        if v102.Gate ~= "" then
            string_format_ret = v102.Gate .. " · " .. string_format_ret;
        end;

        u87.gate.Text = string_format_ret;

        if not u87.Action:GetAttribute("Pending") then
            u38.applyLook(u87.Action, v102);
        end;
    end;

    function u87.Show() -- Line: 632
        -- upvalues: u38 (copy), u85 (copy), u87 (copy), u86 (copy), u94 (copy), Instruments (ref), ShatterColors (ref)
        local v103 = u38.inWorn(u85[u87.Finish]);
        local v104 = u86[u87.Inst] or "AltoSax";
        u87.Preview:SetInstrument(v104);
        u87.Preview:SetFinish(v103);

        if u94.IsOpen() then
            u87.Preview:SetLive(true, true);
            u87.Preview:SetSpin(true);
        end;

        local success, result = pcall(Instruments.Get, v104);
        local instName = u87.instName;
        local v105;

        if success and result then
            v105 = result.Name;
        else
            v105 = tostring(v104);
        end;

        instName.Text = v105;
        u87.name.Text = not v103 and "Finish" or ShatterColors.NameOf(v103);

        if v103 and v103.Colors then
            local Color3_fromHex_ret = Color3.fromHex(v103.Colors[1]);
            local Color3_fromHex_ret2 = Color3.fromHex(v103.Colors[2] or v103.Colors[1]);
            u87.swatchGrad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3_fromHex_ret),
                ColorSequenceKeypoint.new(0.62, Color3_fromHex_ret),
                ColorSequenceKeypoint.new(0.63, Color3_fromHex_ret2),
                ColorSequenceKeypoint.new(1, Color3_fromHex_ret2)
            });
        end;

        u38.fitRefresh();
    end;

    function u87.StepFinish(p106) -- Line: 651
        -- upvalues: u87 (copy), u85 (copy)
        u87.Finish = (u87.Finish - 1 + p106) % #u85 + 1;
        u87.Show();
    end;

    function u87.StepInst(p107) -- Line: 655
        -- upvalues: u87 (copy), u86 (copy)
        u87.Inst = (u87.Inst - 1 + p107) % #u86 + 1;
        u87.Show();
    end;

    function u87.Open(p108) -- Line: 660
        -- upvalues: Progression (ref), State (copy), u85 (copy), u87 (copy), myInstrument (copy), u86 (copy)
        local v109 = p108 or {};
        local v110 = Progression.BaseOf(v109.Finish or ((State.Profile or {}).Equipped or {}).Finish);

        for i, v in u85 do
            if v.Id == v110 then
                u87.Finish = i;
            end;
        end;

        local v111 = v109.Instrument or myInstrument();
        local table_find_ret = table.find(u86, v111);

        if not table_find_ret then
            table.insert(u86, v111);
            table_find_ret = #u86;
        end;

        u87.Inst = table_find_ret;
        u87.Show();
    end;

    u38.Fitting = u87;

    function u4.Refresh() -- Line: 680
        -- upvalues: u38 (copy)
        u38.room.Update();
        u38.room.ShowPreview();

        if u38.fitRefresh then
            u38.fitRefresh();
        end;
    end;

    local function changed() -- Line: 687
        -- upvalues: u36 (copy), u39 (ref), u4 (ref)
        local FittingRoom = u36.Windows.FittingRoom;

        if u39.IsOpen() or FittingRoom and FittingRoom.IsOpen() then
            u4.Refresh();
        end;
    end;

    State.PassesChanged:Connect(changed);
    State.ProfileChanged:Connect(changed);
    u4.Window = u39;
    u4.DevState = u38.room.DevState;
    u39.MarkTab(u1[1].Id);
end;

function u4.Room(u112, u113, u114, p115) -- Line: 703
    -- upvalues: u1 (copy), AvatarPreview (copy), LanePreview (copy), DressCut (copy), Players (copy), LaneLooks (copy), TitlePlate (copy), ShatterColors (copy), wornTitle (copy), Progression (copy), u6 (copy), u14 (copy), u2 (copy), u8 (copy), titleRows (copy), Products (copy), RunService (copy), u4 (copy), TitleStyles (copy)
    local Kit = u112.Kit;
    local Theme = Kit.Theme;
    local new = Kit.new;
    local State = u113.State;
    local u116 = {
        Active = false,
        Tab = u1[1].Id,
        Sel = {},
        Color = {},
        Rows = {},
        Heads = {}
    };
    local u117 = new("Frame", {
        Name = "Room",
        BackgroundTransparency = 1,
        ZIndex = 7,
        Size = UDim2.fromScale(1, 1),
        Parent = p115
    });
    Kit.pad(4, 6, 10, 4).Parent = u117;
    local u118 = Kit.panel({
        Name = "Stage",
        Color = "PanelHi",
        Z = 8,
        StrokeTransparency = 0.3,
        Clip = true,
        Parent = u117,
        Radius = Theme.Radius.Medium
    });
    local u119 = new("Frame", {
        Name = "View",
        BackgroundTransparency = 1,
        ZIndex = 9,
        Size = UDim2.fromScale(1, 1),
        Parent = u118
    });
    u116.Preview = AvatarPreview.new(Kit, u119, {
        Z = 9
    });

    local function lanes() -- Line: 717
        -- upvalues: u116 (copy), LanePreview (ref), Kit (copy), u118 (copy)
        if not u116.Lanes then
            local Input = require(script.Parent.Parent.Gameplay.Input);
            u116.Lanes = LanePreview.new(Kit, u118, {
                Z = 9,

                Labels = function(p120) -- Line: 720, Name: Labels
                    -- upvalues: Input (copy)
                    return Input.KeyLabel("Rhythm", p120);
                end
            });
            u116.Lanes.Frame.Visible = false;
        end;

        return u116.Lanes;
    end;

    local u121 = new("Frame", {
        Name = "Side",
        BackgroundTransparency = 1,
        ZIndex = 8,
        Parent = u117
    });
    u116.list = Kit.scroll({
        Name = "Items",
        Kind = "List",
        Parent = u121
    });
    u116.list.ZIndex = 8;
    local v122 = Kit.list(Enum.FillDirection.Vertical, 6);
    v122.Parent = u116.list;
    Kit.ownCanvasY(u116.list, v122);
    Kit.pad(2, 8, 4, 2).Parent = u116.list;

    local function savedCut() -- Line: 742
        -- upvalues: u116 (copy), AvatarPreview (ref)
        return u116.CutSaved or AvatarPreview.MyCut();
    end;

    function u116.Cut() -- Line: 745
        -- upvalues: u116 (copy), AvatarPreview (ref)
        return u116.CutPick or (u116.CutSaved or AvatarPreview.MyCut());
    end;

    local v123 = {};

    for _, v in DressCut.List do
        table.insert(v123, {
            Id = v,
            Text = v
        });
    end;

    local v125, u126 = Kit.segmented({
        Name = "CutSwitch",
        Order = 0,
        Options = v123,
        Value = u116.Cut(),

        OnChanged = function(p124) -- Line: 752, Name: OnChanged
            -- upvalues: u116 (copy)
            u116.SetCut(p124);
        end
    });
    v125.Size = UDim2.new(1, -4, 0, 46);
    local Row = v125:FindFirstChild("Row");

    if Row then
        Row.Size = UDim2.fromScale(1, 1);
    end;

    u116.CutRow = v125;

    function u116.SetCut(p127) -- Line: 761
        -- upvalues: DressCut (ref), u116 (copy), u126 (copy), AvatarPreview (ref), u113 (copy), u112 (copy)
        if not DressCut.Valid(p127) then
            return;
        end;

        u116.CutPick = p127;
        u126(p127);
        u116.ShowPreview();

        if u116.CutBusy then
            return;
        end;

        u116.CutBusy = true;
        task.spawn(function() -- Line: 772
            -- upvalues: u116 (ref), AvatarPreview (ref), u113 (ref), u112 (ref), u126 (ref)
            while u116.CutPick ~= nil and u116.CutPick ~= (u116.CutSaved or AvatarPreview.MyCut()) do
                local CutPick = u116.CutPick;
                local v128 = u113.Actions.Call("SetCut", {
                    cut = CutPick
                });

                if v128 and v128.ok then
                    u116.CutSaved = CutPick;

                    if u116.CutPick == CutPick then
                        break;
                    end;
                elseif u116.CutPick == CutPick then
                    u116.CutPick = nil;
                    u112.Toast(v128 and v128.err or "Something went wrong. Please try again.", "Error");
                    break;
                end;
            end;

            u116.CutBusy = false;

            if u116.CutPick == (u116.CutSaved or AvatarPreview.MyCut()) then
                u116.CutPick = nil;
            end;

            u126(u116.Cut());
            u116.ShowPreview();
        end);
    end;

    if Players.LocalPlayer then
        Players.LocalPlayer:GetAttributeChangedSignal("JBS_Cut"):Connect(function() -- Line: 800
            -- upvalues: u116 (copy), AvatarPreview (ref), u126 (copy)
            if u116.CutSaved == AvatarPreview.MyCut() then
                u116.CutSaved = nil;
            end;

            if u116.CutPick == (u116.CutSaved or AvatarPreview.MyCut()) then
                u116.CutPick = nil;
            end;

            u126(u116.Cut());
            u116.ShowPreview();
        end);
    end;

    local Settings = u113.Settings;

    local function styleNow() -- Line: 816
        -- upvalues: LaneLooks (ref), Settings (copy)
        return LaneLooks.StyleOf((Settings.Get() or {}).ButtonStyle);
    end;

    local u130, u131 = Kit.segmented({
        Name = "ButtonStyle",
        Order = 2,
        Options = LaneLooks.StyleOptions(),
        Value = LaneLooks.StyleOf((Settings.Get() or {}).ButtonStyle),

        OnChanged = function(p129) -- Line: 819, Name: OnChanged
            -- upvalues: Settings (copy), u116 (copy)
            Settings.Set({
                ButtonStyle = p129
            });
            u116.ShowPreview();
        end
    });
    u130.Size = UDim2.new(1, -4, 0, 46);
    local Row2 = u130:FindFirstChild("Row");

    if Row2 then
        Row2.Size = UDim2.fromScale(1, 1);
    end;

    u116.StyleRow = u130;
    local u132 = false;

    local function fitStyles() -- Line: 832
        -- upvalues: Row2 (copy), Kit (copy), u130 (copy), u132 (ref)
        local v133 = Row2 and Row2:FindFirstChildOfClass("UIListLayout");

        if not v133 then
            return;
        end;

        local v134 = {};
        local v135 = 0;

        for _, child in Row2:GetChildren() do
            if child:IsA("TextButton") then
                table.insert(v134, child);
                local v136 = Kit.measure(child.Label.Text, child.Label.FontFace, child.Label.TextSize).X + 18;
                v135 = math.max(v135, v136);
            end;
        end;

        local v137 = u130;
        local v138 = 1;

        while v137 and not v137:IsA("LayerCollector") do
            local v139 = v137:FindFirstChildOfClass("UIScale");
            v138 = v138 * (not v139 and 1 or v139.Scale);
            v137 = v137.Parent;
        end;

        local v140 = u130.AbsoluteSize.X / math.max(0.01, v138);

        if not (v137 and (v140 >= 10 and #v134 ~= 0)) then
            return;
        end;

        local v141 = (v140 + 6) / #v134 - 6 < v135;

        if v141 == u132 then
            return;
        end;

        u132 = v141;
        local math_ceil_ret = math.ceil(Kit.MinTouch or 0);
        local math_max_ret = math.max(46, math_ceil_ret);
        v133.Wraps = v141;
        u130.Size = UDim2.new(1, -4, 0, not v141 and 46 or math_max_ret * math.ceil(#v134 / 2) + (math.ceil(#v134 / 2) - 1) * 6);

        for _, v in v134 do
            local v142;

            if v141 then
                v142 = UDim2.new(0.5, -4, 0, math_max_ret);
            else
                v142 = UDim2.new(1 / #v134, 6 / #v134 + -6, 1, 0);
            end;

            v.Size = v142;
        end;
    end;

    u130:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitStyles);
    Settings.Changed:Connect(function() -- Line: 868
        -- upvalues: u116 (copy), u131 (copy), styleNow (copy)
        if u116.Active and u116.Tab == "Lane" then
            u131(styleNow());
            u116.ShowPreview();
        end;
    end);
    local u143 = Kit.panel({
        Name = "Detail",
        Color = "PanelLift",
        Z = 8,
        StrokeTransparency = 0.4,
        Parent = u121,
        Radius = Theme.Radius.Medium
    });
    u116.dName = Kit.text({
        Name = "ItemName",
        Text = "",
        Font = "Display",
        Size = 19,
        Color = "Accent",
        Z = 9,
        Truncate = true,
        Wrap = false,
        Dim = UDim2.new(1, -24, 0, 24),
        Pos = UDim2.fromOffset(12, 10),
        Parent = u143
    });
    Kit.scaleDown(u116.dName, 15);

    local function titleSize() -- Line: 880
        -- upvalues: Kit (copy), TitlePlate (ref)
        local math_max_ret = math.max(16, Kit.MinText);

        return TitlePlate.HeightFor(math_max_ret), math_max_ret;
    end;

    local Build = TitlePlate.Build;
    local v144 = {
        Name = "ItemPlate",
        Align = "Left",
        ZIndex = 9,
        Even = true
    };
    local math_max_ret = math.max(16, Kit.MinText);
    v144.Height = TitlePlate.HeightFor(math_max_ret);
    v144.TextSize = select(2, titleSize());
    v144.Position = UDim2.fromOffset(12, 21);
    u116.dPlate = Build(u143, "", v144);
    u116.dColors = ShatterColors.Swatches(Kit, u143, 10, function(p145) -- Line: 887
        -- upvalues: u116 (copy)
        local v146 = u116.Selected();

        if v146 and v146.Color then
            u116.Color[v146.Kind] = p145;
            u116.Update();
            u116.ShowPreview();
        end;
    end);
    u116.dColors.Frame.Visible = false;

    function u116.dColors.OnFit() -- Line: 896
        -- upvalues: u116 (copy)
        u116.Update();
    end;

    u116.DetailExtra = 0;
    local u147 = {};

    local function wordsHeight(u148, u149) -- Line: 905
        -- upvalues: u116 (copy), Kit (copy), u147 (copy), u143 (copy)
        local TextSize = u116.dInfo.TextSize;
        local table_concat_ret = table.concat({
            u148,
            u149,
            TextSize,
            Kit.Scale or 1
        }, "|");

        if not u147[table_concat_ret] then
            local u150 = true;
            task.spawn(function() -- Line: 910
                -- upvalues: u148 (copy), Kit (ref), TextSize (copy), u149 (copy), u147 (ref), table_concat_ret (copy), u150 (ref), u143 (ref), u116 (ref)
                local v151 = 0;

                for _, v in string.split(u148, "\n") do
                    local v152, v153 = Kit.lines(v, "Body", TextSize, u149);
                    v151 = v151 + v152 * v153;
                end;

                u147[table_concat_ret] = v151;

                if not u150 and u143.Parent then
                    u116.Update();
                end;
            end);
            u150 = false;
        end;

        return u147[table_concat_ret] or math.ceil(TextSize * 2.6);
    end;

    local function placeColors() -- Line: 928
        -- upvalues: u116 (copy), TitlePlate (ref), u143 (copy), Kit (copy), wordsHeight (copy)
        local v154 = u116.Beside == true;
        local v155 = v154 and 8 or 12;
        local v156 = TitlePlate.Chain(u143);
        local v157 = math.floor(u143.AbsoluteSize.X / v156 + 0.5) - v155 * 2;
        local v158 = u143.AbsoluteSize.Y / v156;

        if v157 < 100 then
            return;
        end;

        local math_max_ret2 = math.max(50, Kit.MinTouch or 0);
        local v159 = wordsHeight(u116.dInfo.Text, (math.floor(u143.AbsoluteSize.X / v156 - 24)));
        local v160 = 10;
        local v161 = 10;
        local v162;

        if v154 then
            local v163 = v158 - 24 - math_max_ret2 - u116.dColors.Layout(v157, 44, v158 - math_max_ret2 - 8);
            local dInfo = u116.dInfo;
            u116.dName.Visible = v163 >= 13;
            dInfo.Visible = 15 + v159 <= v163;
            local v164 = v163 - (not u116.dInfo.Visible and 0 or v159);
            local math_clamp_ret = math.clamp(v164 * 0.35, 3, 10);
            v160 = math.floor(math_clamp_ret);
            local math_clamp_ret2 = math.clamp(v164 * 0.3, 4, 10);
            v161 = math.floor(math_clamp_ret2);
            local v165;

            if u116.dInfo.Visible then
                v165 = v160 + 24 + v159;
            else
                v165 = not u116.dName.Visible and 0 or v160 + 24;
            end;

            v162 = v165 + math.floor((v158 - v161 - math_max_ret2 - v165 - u116.dColors.Frame.Size.Y.Offset) / 2);
        else
            u116.dName.Visible = true;
            v162 = v160 + 26 + v159 + 8;
            local v166 = v162 + u116.dColors.Layout(v157, 44) + 10 + math_max_ret2 + v161 - 140;
            local math_max_ret3 = math.max(0, v166);

            if math_max_ret3 ~= u116.DetailExtra then
                u116.DetailExtra = math_max_ret3;

                if u116.Layout then
                    u116.Layout();
                end;
            end;
        end;

        u116.dName.Position = UDim2.fromOffset(12, v160);
        local dInfo = u116.dInfo;
        local dInfo2 = u116.dInfo;
        local UDim2_fromOffset_ret = UDim2.fromOffset(12, v160 + (v154 and 24 or 26));
        local UDim2_new_ret = UDim2.new(1, -24, 0, v159 + 2);
        dInfo.Position = UDim2_fromOffset_ret;
        dInfo2.Size = UDim2_new_ret;
        u116.dColors.Frame.Position = UDim2.fromOffset(v155, v162);
        u116.btn.Position = UDim2.new(0.5, 0, 1, -v161);
    end;

    local function placeDetail() -- Line: 963
        -- upvalues: u116 (copy), placeColors (copy)
        u116.dInfo.Visible = true;

        if u116.dColors.Frame.Visible then
            u116.dPlate.Frame.Position = UDim2.fromOffset(12, 21);
            placeColors();

            return;
        end;

        local dName = u116.dName;
        local btn = u116.btn;
        local UDim2_fromOffset_ret = UDim2.fromOffset(12, 10);
        local UDim2_new_ret = UDim2.new(0.5, 0, 1, -10);
        dName.Position = UDim2_fromOffset_ret;
        btn.Position = UDim2_new_ret;
        local v167 = u116.dPlate.Title ~= "";
        local v168 = u116.dPlate.Drawn or u116.dPlate.Height;
        local v169 = 6 + u116.dPlate.Above();
        u116.dPlate.Frame.Position = UDim2.fromOffset(12, (math.floor(v169 + v168 / 2)));
        local v170;

        if v167 then
            local v171 = v169 + v168 + u116.dPlate.Below() + 6;
            v170 = math.ceil(v171);
        else
            v170 = 36;
        end;

        u116.dInfo.Position = UDim2.fromOffset(12, v170);
        u116.dInfo.Size = UDim2.new(1, -24, 1, -(v170 + (v167 and 64 or 68)));
        local v172 = not v167 and 0 or math.max(0, 34 - (140 - v170 - 64));

        if v172 ~= u116.DetailExtra then
            u116.DetailExtra = v172;

            if u116.Layout then
                u116.Layout();
            end;
        end;
    end;

    function u116.dPlate.OnFit() -- Line: 988
        -- upvalues: u116 (copy), placeDetail (copy)
        if u116.btn then
            placeDetail();
        end;
    end;

    local function fitDetail() -- Line: 993
        -- upvalues: u143 (copy), TitlePlate (ref), u116 (copy), placeDetail (copy)
        local v173 = u143.AbsoluteSize.X / TitlePlate.Chain(u143);

        if v173 > 60 then
            u116.dPlate.SetMaxWidth(v173 - 24);

            if u116.btn then
                local btn = u116.btn;
                local UDim2_new = UDim2.new;
                local math_ceil_ret = math.ceil((0.04 * v173 + 4) / 1.04);
                btn.Size = UDim2_new(1, -math.max(24, math_ceil_ret), 0, 50);
            end;

            if u116.dColors.Frame.Visible then
                placeDetail();
            end;
        end;
    end;

    u143:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitDetail);
    u116.dInfo = Kit.text({
        Name = "Info",
        Text = "",
        Size = 14,
        Color = "TextDim",
        Z = 9,
        Dim = UDim2.new(1, -24, 1, -104),
        Pos = UDim2.fromOffset(12, 36),
        Parent = u143,
        Y = Enum.TextYAlignment.Top
    });
    u116.btn = Kit.button({
        Name = "Action",
        Text = "",
        Style = "Gold",
        TextSize = 16,
        Z = 10,
        Sound = false,
        Anchor = Vector2.new(0.5, 1),
        Pos = UDim2.new(0.5, 0, 1, -10),
        Size = UDim2.new(1, -24, 0, 50),
        Parent = u143
    });

    local function equipped(p174) -- Line: 1018
        -- upvalues: wornTitle (ref), u114 (copy), Progression (ref)
        if p174 == "Title" then
            return wornTitle(u114.profile());
        end;

        local v175 = ((u114.profile() or {}).Equipped or {})[p174];

        if v175 then
            v175 = Progression.CosmeticById[v175];
        end;

        if v175 and v175.Kind == p174 then
            return v175;
        end;

        return nil;
    end;

    function u116.Selected() -- Line: 1028
        -- upvalues: u116 (copy), Progression (ref), u6 (ref), u14 (ref), Players (ref), u114 (copy), u2 (ref), equipped (copy)
        local v176 = u116.Sel[u116.Tab];
        local v177;

        if v176 then
            v177 = Progression.CosmeticById[v176] or u6[v176];

            if not v177 then
                if v176 == u14.Id then
                    local LocalPlayer = Players.LocalPlayer;

                    if LocalPlayer then
                        LocalPlayer = LocalPlayer:FindFirstChildOfClass("PlayerGui");
                    end;

                    local v178;

                    if LocalPlayer == nil then
                        v178 = false;
                    else
                        v178 = LocalPlayer:FindFirstChild("JBS_Owner") ~= nil;
                    end;

                    if v178 then
                        v177 = u14;
                    else
                        v177 = nil;
                    end;
                else
                    v177 = nil;
                end;
            end;
        else
            v177 = v176;
        end;

        if v177 then
            if v177.Color and u116.Color[v177.Kind] then
                return Progression.InColor(v177, u116.Color[v177.Kind]);
            end;

            return u114.inWorn(v177);
        end;

        for _, v in u2[u116.Tab].Kinds do
            local v179 = equipped(v);

            if v179 then
                return Progression.InColor(v179, u116.Color[v]);
            end;
        end;

        for _, v in Progression.Cosmetics do
            if v.Kind == u2[u116.Tab].Kinds[1] then
                return v;
            end;
        end;

        return nil;
    end;

    u116.btn.Activated:Connect(function() -- Line: 1047
        -- upvalues: u116 (copy), u114 (copy)
        local v180 = u116.Selected();

        if v180 then
            u114.cosmeticAct(v180, u116.btn);
        end;
    end);

    function u116.Build() -- Line: 1054
        -- upvalues: u116 (copy), u2 (ref), u131 (copy), styleNow (copy), Kit (copy), new (copy), Theme (copy), LaneLooks (ref), TitlePlate (ref), ShatterColors (ref), u8 (ref), titleRows (ref), u114 (copy), Products (ref), RunService (ref), Progression (ref), u4 (ref)
        for _, v in u116.Rows do
            v.Row:Destroy();
        end;

        for _, v in u116.Heads do
            v:Destroy();
        end;

        table.clear(u116.Rows);
        table.clear(u116.Heads);
        local v181 = u2[u116.Tab];
        local v182;

        if v181.Id == "Outfit" then
            v182 = u116.list;
        else
            v182 = nil;
        end;

        u116.CutRow.Parent = v182;
        local v183;

        if v181.Id == "Lane" then
            v183 = u116.list;
        else
            v183 = nil;
        end;

        u116.StyleRow.Parent = v183;
        u131(styleNow());
        local u184 = 0;

        local function head(p185, p186) -- Line: 1068
            -- upvalues: u184 (ref), u116 (ref), Kit (ref)
            u184 = u184 + 1;
            local Heads = u116.Heads;
            local text = Kit.text;
            local v187 = {
                Font = "Display",
                Size = 15,
                Color = "Accent",
                Z = 9,
                Wrap = false,
                Name = "Head_" .. p185,
                Text = string.upper(p186),
                Dim = UDim2.new(1, -4, 0, 28),
                Order = u184,
                Y = Enum.TextYAlignment.Bottom,
                Parent = u116.list
            };
            table.insert(Heads, text(v187));
        end;

        if v181.Id == "Lane" then
            head("ButtonStyle", "Button Style");
            u184 = u184 + 1;
        end;

        local function build(u188) -- Line: 1076
            -- upvalues: u184 (ref), new (ref), Kit (ref), u116 (ref), Theme (ref), LaneLooks (ref), TitlePlate (ref), ShatterColors (ref)
            u184 = u184 + 1;
            local v189 = new("TextButton", {
                Text = "",
                AutoButtonColor = false,
                BorderSizePixel = 0,
                ZIndex = 9,
                Selectable = true,
                Name = u188.Id,
                Size = UDim2.new(1, -4, 0, 46),
                LayoutOrder = u184,
                SelectionImageObject = Kit.SelectionRing,
                Paint = {
                    BackgroundColor3 = "PanelLift"
                },
                Parent = u116.list
            }, { Kit.corner(Theme.Radius.Small), Kit.stroke("StrokeSoft", 1.5, 0.45) });
            local v190 = 14;

            if u188.Colors and (u188.Kind == "Outfit" or (u188.Kind == "Finish" or u188.Kind == "Stand")) then
                local v191 = new("Frame", {
                    Name = "Dot",
                    BorderSizePixel = 0,
                    ZIndex = 10,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 14, 0.5, 0),
                    Size = UDim2.fromOffset(18, 18),
                    BackgroundColor3 = Color3.fromHex(u188.Colors[1]),
                    Parent = v189
                }, { Kit.corner(Theme.Radius.Pill), new("UIStroke", {
                        Thickness = 2,
                        Color = Color3.fromHex(u188.Colors[2] or u188.Colors[1])
                    }) });

                if u188.Effect == "Rainbow" then
                    local v192 = {};

                    for i = 0, 6 do
                        v192[i + 1] = ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6, 1, 1));
                        local _ = i;
                    end;

                    v191.BackgroundColor3 = Color3.new(1, 1, 1);
                    new("UIGradient", {
                        Rotation = 45,
                        Color = ColorSequence.new(v192),
                        Parent = v191
                    });
                elseif u188.Effect == "Neon" then
                    v191.BackgroundColor3 = Color3.new(1, 1, 1);
                    new("UIGradient", {
                        Rotation = 45,
                        Color = ColorSequence.new(Color3.fromRGB(240, 249, 255), Color3.fromRGB(28, 95, 204)),
                        Parent = v191
                    });
                elseif u188.Effect == "Stardust" then
                    v191.BackgroundColor3 = Color3.new(1, 1, 1);
                    new("UIGradient", {
                        Rotation = 45,
                        Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(44, 28, 128)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(132, 56, 210)), ColorSequenceKeypoint.new(1, Color3.fromRGB(44, 104, 210)) }),
                        Parent = v191
                    });
                end;

                v190 = 42;
            elseif u188.Kind == "Lane" then
                local v193 = LaneLooks.Skin(u188.Id);
                local v194 = LaneLooks.Colors(u188.Id);

                for i = 1, LaneLooks.LANES do
                    local v195 = {
                        BorderSizePixel = 0,
                        ZIndex = 10,
                        Name = "Dot" .. i,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.new(0, (i - 1) * 15 + 14, 0.5, 0),
                        Size = UDim2.fromOffset(11, 11)
                    };
                    local v196;

                    if v193 then
                        v196 = v193.Notes[i];
                    else
                        v196 = v194[i];
                    end;

                    v195.BackgroundColor3 = v196;
                    v195.Parent = v189;
                    new("Frame", v195, { Kit.corner(Theme.Radius.Pill), new("UIStroke", {
                            Thickness = 1.5,
                            Color = v194[i]
                        }) });
                    local _ = i;
                end;

                v190 = 84;
            end;

            local v197 = nil;
            local v198 = nil;

            if u188.Kind == "Title" then
                local math_max_ret2 = math.max(16, Kit.MinText);
                local v199 = TitlePlate.HeightFor(math_max_ret2);
                v198 = TitlePlate.Build(v189, u188.Name, {
                    Name = "ItemPlate",
                    Align = "Left",
                    ZIndex = 10,
                    Height = v199,
                    TextSize = math_max_ret2,
                    Position = UDim2.new(0, v190, 0.5, 0)
                });
            else
                v197 = Kit.text({
                    Name = "ItemName",
                    Font = "BodyBold",
                    Size = 15,
                    Z = 10,
                    Truncate = true,
                    Wrap = false,
                    Text = u188.Name,
                    Dim = UDim2.new(1, -(v190 + 140), 1, 0),
                    Pos = UDim2.fromOffset(v190, 0),
                    Parent = v189
                });
            end;

            local v200;

            if u188.Color then
                v200 = new("Frame", {
                    Name = "Colors",
                    BackgroundTransparency = 1,
                    ZIndex = 10,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Size = UDim2.fromOffset(#ShatterColors.List * 20 - 6, 14),
                    Parent = v189
                });

                for i, v in ShatterColors.List do
                    ShatterColors.Gem(Kit, v200, v, 14, 10).Position = UDim2.new(0, (i - 1) * 20 + 7, 0.5, 0);
                end;
            else
                v200 = nil;
            end;

            local v201 = Kit.text({
                Name = "State",
                Text = "",
                Font = "BodyMedium",
                Size = 14,
                Color = "TextDim",
                Z = 10,
                Truncate = true,
                Wrap = false,
                Dim = UDim2.new(0, 126, 1, 0),
                Anchor = Vector2.new(1, 0),
                Pos = UDim2.new(1, -12, 0, 0),
                X = Enum.TextXAlignment.Right,
                Parent = v189
            });
            local v202 = Kit.lockIcon(v189, 16, 11, "TextDim");
            v202.AnchorPoint = Vector2.new(1, 0.5);
            v202.Position = UDim2.new(1, -12, 0.5, 0);
            v202.Visible = false;
            v189.Activated:Connect(function() -- Line: 1135
                -- upvalues: Kit (ref), u116 (ref), u188 (copy)
                Kit.sound("Click");
                u116.Sel[u116.Tab] = u188.Id;
                u116.Update();
                u116.ShowPreview();
            end);
            u116.Rows[u188.Id] = {
                Row = v189,
                State = v201,
                Lock = v202,
                Item = u188,
                NameLbl = v197,
                Plate = v198,
                Gems = v200,
                X = v190
            };

            if v200 then
                for _, v in { v197, v201 } do
                    v:GetPropertyChangedSignal("TextBounds"):Connect(function() -- Line: 1145
                        -- upvalues: u116 (ref), u188 (copy)
                        u116.PlaceGems(u116.Rows[u188.Id]);
                    end);
                end;
            end;

            if v198 then
                v201:GetPropertyChangedSignal("TextBounds"):Connect(function() -- Line: 1152
                    -- upvalues: u116 (ref), u188 (copy)
                    u116.PlaceTitle(u116.Rows[u188.Id]);
                end);
            end;
        end;

        for _, v in v181.Kinds do
            if #v181.Kinds > 1 or v == "Lane" then
                head(v, u8[v] or v);
            end;

            if v == "Title" then
                for _, v2 in titleRows() do
                    build(v2);
                end;
            else
                local v203 = (u114.profile() or {}).Owned or {};
                local v204 = Products.TestHere(RunService:IsStudio());
                local v205 = v;

                for _, v2 in Progression.Cosmetics do
                    if v2.Kind == v205 and u4.KitState(v2, v203[v2.Id] == true, v204) ~= "Hidden" then
                        build(v2);
                    end;
                end;
            end;
        end;

        u116.list.CanvasPosition = Vector2.zero;
    end;

    function u116.SetTab(p206) -- Line: 1181
        -- upvalues: u116 (copy), Theme (copy)
        if p206 ~= u116.Tab then
            u116.Tab = p206;
            u116.Build();
        end;

        u116.Update();
        u116.ShowPreview();
        local u207 = u116.Sel[p206] and u116.Rows[u116.Sel[p206]];

        if u207 then
            task.delay(Theme.Motion.Open + 0.05, function() -- Line: 1191
                -- upvalues: u207 (copy), u116 (ref)
                local v208 = u207.Row.Parent and u207.Row.AbsolutePosition.Y - u116.list.AbsolutePosition.Y;

                if v208 and (u116.Active and (v208 < 0 or v208 + u207.Row.AbsoluteSize.Y > u116.list.AbsoluteSize.Y)) then
                    u116.list.CanvasPosition = Vector2.new(0, (math.max(0, u116.list.CanvasPosition.Y + v208 - 8)));
                end;
            end);
        end;
    end;

    function u116.PlaceTitle(p209) -- Line: 1202
        -- upvalues: TitlePlate (ref), u116 (copy)
        if not (p209 and p209.Plate) then
            return;
        end;

        local v210 = TitlePlate.Chain(p209.Row);
        local v211 = u116.list.AbsoluteSize.X / TitlePlate.Chain(u116.list);

        if v211 < 40 then
            return;
        end;

        local v212 = v211 < 400;
        local v213 = p209.Lock.Visible and 34 or 12;
        local v214 = p209.Plate.Drawn or p209.Plate.Height;
        local v215 = p209.Plate.Above();
        local v216 = p209.Plate.Below();
        local math_ceil_ret = math.ceil(p209.Plate.Height * TitlePlate.Tallest);
        local math_ceil_ret2 = math.ceil(v215 + v214 + v216);
        local math_max_ret2 = math.max(math_ceil_ret, math_ceil_ret2);
        local v217;

        if v212 then
            v217 = math_max_ret2 + 26;
        else
            v217 = math.max(46, math_max_ret2 + 4);
        end;

        local v218;

        if v212 then
            v218 = math_max_ret2;
        else
            v218 = v217 - 4;
        end;

        local math_max_ret3 = math.max(v218 / 2, v215 + v214 / 2);
        local math_min_ret = math.min(math_max_ret3, v218 - v216 - v214 / 2);
        local math_max_ret4 = math.max(v214 / 2, math_min_ret);
        p209.Row.Size = UDim2.new(1, -4, 0, v217);
        p209.Plate.Frame.Position = UDim2.fromOffset(p209.X, math.floor(math_max_ret4 + 0.5) + 2);
        local State2 = p209.State;
        local v219;

        if v212 then
            v219 = UDim2.new(1, -24 - v213, 0, 22);
        else
            v219 = UDim2.new(0, 126, 1, 0);
        end;

        State2.Size = v219;
        local State3 = p209.State;
        local v220;

        if v212 then
            v220 = UDim2.new(1, -v213, 0, math_max_ret2 + 2);
        else
            v220 = UDim2.new(1, -v213, 0, 0);
        end;

        State3.Position = v220;
        local Lock = p209.Lock;
        local v221;

        if v212 then
            v221 = UDim2.new(1, -12, 0, math_max_ret2 + 13);
        else
            v221 = UDim2.new(1, -12, 0.5, 0);
        end;

        Lock.Position = v221;
        p209.Plate.SetMaxWidth(v211 - 12 - p209.X - (v212 and 12 or v213 + 12 + math.ceil(p209.State.TextBounds.X * 1.1 / v210)));
    end;

    function u116.PlaceGems(p222) -- Line: 1233
        -- upvalues: TitlePlate (ref)
        if not (p222 and p222.Gems) then
            return;
        end;

        local math_max_ret2 = math.max(0.01, TitlePlate.Chain(p222.Row));
        local v223 = p222.X + math.ceil(p222.NameLbl.TextBounds.X / math_max_ret2) + 14;
        p222.Gems.Position = UDim2.new(0, v223, 0.5, 0);
        p222.Gems.Visible = v223 + p222.Gems.Size.X.Offset + 10 + math.ceil(p222.State.TextBounds.X / math_max_ret2) + 12 <= p222.Row.AbsoluteSize.X / math_max_ret2;
    end;

    u116.list:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 1242
        -- upvalues: u116 (copy)
        for _, v in u116.Rows do
            u116.PlaceTitle(v);
            u116.PlaceGems(v);
        end;
    end);

    function u116.Update() -- Line: 1249
        -- upvalues: u114 (copy), u116 (copy), Progression (ref), Kit (copy), ShatterColors (ref), Products (ref), fitDetail (copy), placeDetail (copy)
        u114.profile();
        u114.showCash();
        local v224 = u116.Selected();

        for i, v in u116.Rows do
            local v225 = u114.inWorn(v.Item);
            local v226 = u114.cosmeticState(v225);
            local v227;

            if v224 == nil then
                v227 = false;
            else
                v227 = Progression.BaseOf(v224.Id) == i;
            end;

            local v228, v229;

            if v226.Equipped then
                v228 = "✓ Equipped";
                v229 = "Success";
            elseif v226.Act == "Equip" then
                v228 = v226.Word or "Owned";
                v229 = "Text";
            elseif v226.Act == "Buy" or (v226.Act == "BuyLook" or v226.Act == "TestLook") then
                v228 = v226.Text;
                v229 = "AccentBright";
            else
                v228 = v226.Word or v226.Text;
                v229 = "TextDim";
            end;

            v.State.Text = v228;
            Kit.paint(v.State, "TextColor3", v229);
            v.Lock.Visible = v226.Lock == true;

            if v.Plate then
                u116.PlaceTitle(v);
            else
                v.State.Position = UDim2.new(1, v226.Lock and -34 or -12, 0, 0);
                local NameLbl = v.NameLbl;
                local UDim2_new = UDim2.new;
                local v230 = v.X + 12;
                local v231 = v.State.TextBounds.X * 1.1 / math.max(0.01, Kit.Scale);
                NameLbl.Size = UDim2_new(1, -(v230 + math.ceil(v231) + (v226.Lock and 34 or 12)), 1, 0);

                if v.Gems then
                    v.Row.Dot.BackgroundColor3 = Color3.fromHex(v225.Colors[1]);
                    u116.PlaceGems(v);
                end;
            end;

            Kit.paint(v.Row, "BackgroundColor3", v227 and "Primary" or "PanelLift");
            local v232 = v.Row:FindFirstChildOfClass("UIStroke");

            if v232 then
                Kit.paint(v232, "Color", v227 and "AccentBright" or "StrokeSoft");
                v232.Transparency = v227 and 0 or 0.45;
            end;
        end;

        if v224 then
            local v233 = u114.cosmeticState(v224);
            local v234 = v224.Kind == "Title";
            u116.dName.Text = ShatterColors.NameOf(v224);
            u116.dName.Visible = not v234;
            u116.dPlate.SetTitle(not v234 and "" or v224.Name);
            local v235 = v224.Blurb or "";
            local v236 = v224.Bundle and Products.ByKey[v224.Bundle];

            if v236 and v236.Supply then
                v235 = string.format("Limited to %d Copies\n", v236.Supply) .. v235;
            end;

            if v233.Gate ~= "" and (v233.Gate ~= "Owned" and v233.Gate ~= "Equipped") then
                if v235 == "" then
                    v235 = v233.Gate .. ".";
                else
                    v235 = v235 .. " " .. v233.Gate .. ".";
                end;
            end;

            u116.dColors.Frame.Visible = v224.Color ~= nil;

            if v224.Color then
                u116.dColors.Set(v224.Color);

                if ShatterColors.Small(Kit) then
                    v235 = string.split(v235, "\n")[1];
                end;
            end;

            u116.dInfo.Text = v235;
            fitDetail();
            placeDetail();

            if not u116.btn:GetAttribute("Pending") then
                u114.applyLook(u116.btn, v233);
            end;
        end;
    end;

    function u116.ShowPreview() -- Line: 1320
        -- upvalues: u116 (copy), u119 (copy), lanes (copy), Settings (copy), LaneLooks (ref), AvatarPreview (ref), u114 (copy), State (copy), equipped (copy), wornTitle (ref), Players (ref), TitleStyles (ref)
        if not u116.Active then
            return;
        end;

        local u237 = u116.Selected();
        local v238 = u116.Tab == "Lane";
        u119.Visible = not v238;
        u116.Preview.SetActive(not v238);

        if u116.Lanes or v238 then
            lanes().Frame.Visible = v238;
            u116.Lanes.SetActive(v238);
        end;

        if v238 then
            local v239 = Settings.Get() or {};
            local u240 = v239.ReducedMotion == true;
            pcall(function() -- Line: 1336
                -- upvalues: u240 (ref)
                u240 = u240 or game:GetService("GuiService").ReducedMotionEnabled == true;
            end);
            local Show = u116.Lanes.Show;
            local v241 = {
                Style = LaneLooks.StyleOf((Settings.Get() or {}).ButtonStyle)
            };

            if u237 then
                u237 = u237.Id;
            end;

            v241.Skin = u237;
            v241.Mode = v239.ColorBlind;
            v241.Still = u240;
            Show(v241);

            return;
        end;

        local v242, v243 = AvatarPreview.Favourite(u114.profile(), State);

        local function pick(p244) -- Line: 1343
            -- upvalues: u237 (copy), equipped (ref)
            if u237 and u237.Kind == p244 then
                return u237;
            end;

            return equipped(p244);
        end;

        local v245;

        if u237 and u237.Kind == "Title" then
            v245 = u237;
        else
            v245 = wornTitle(u114.profile());
        end;

        local v246 = {
            Chair = v242,
            Instrument = v243
        };
        local v247;

        if u237 and u237.Kind == "Outfit" then
            v247 = u237;
        else
            v247 = equipped("Outfit");
        end;

        v246.Outfit = v247;
        local v248;

        if u237 and u237.Kind == "Finish" then
            v248 = u237;
        else
            v248 = equipped("Finish");
        end;

        v246.Finish = v248;
        v246.Name = Players.LocalPlayer and Players.LocalPlayer.DisplayName or "";
        local v249;

        if v245 then
            if v245.Board then
                local LocalPlayer = Players.LocalPlayer;

                if LocalPlayer then
                    LocalPlayer = LocalPlayer:GetAttribute("JBS_GlobalRank");
                end;

                if type(LocalPlayer) ~= "number" or not TitleStyles.Global[LocalPlayer] then
                    LocalPlayer = nil;
                end;

                if LocalPlayer == nil or (v245.Board[1] > LocalPlayer or LocalPlayer > v245.Board[2]) then
                    v249 = v245.Name;
                else
                    v249 = TitleStyles.Global[LocalPlayer].Name;
                end;
            else
                v249 = v245.Name;
            end;
        else
            v249 = "";
        end;

        v246.Title = v249;
        v246.VIP = State.HasPass("VIP");
        local v250;

        if u237 and u237.Kind == "Stand" then
            v250 = u237;
        else
            v250 = equipped("Stand");
        end;

        v246.Stand = v250;
        local v251;

        if u237 == nil then
            v251 = false;
        else
            v251 = u237.Kind == "Stand";
        end;

        v246.ShowStand = v251;
        v246.Cut = u116.Cut();

        if u237 and u237.Kind == "Dance" then
            v246.Mode = "Dance";
            v246.Dance = u237;
        elseif u237 and u237.Kind == "Personality" then
            v246.Mode = "Seated";
            v246.Play = true;

            if not u237 or u237.Kind ~= "Personality" then
                u237 = equipped("Personality");
            end;

            if u237 then
                u237 = u237.Anim;
            end;

            v246.Anim = u237;
        else
            v246.Mode = "Seated";
            v246.Play = false;
            local v252 = equipped("Personality");
            v246.Anim = v252 and v252.Anim;
        end;

        u116.Preview.Show(v246);
    end;

    function u116.SetActive(p253) -- Line: 1372
        -- upvalues: u116 (copy)
        local v254 = p253 == true;

        if v254 == u116.Active then
            return;
        end;

        u116.Active = v254;
        local v255;

        if v254 then
            v255 = u116.Tab ~= "Lane";
        else
            v255 = v254;
        end;

        u116.Preview.SetActive(v255);

        if u116.Lanes and not v254 then
            u116.Lanes.SetActive(false);
        end;

        if v254 then
            u116.Update();
            u116.ShowPreview();
        end;
    end;

    if Players.LocalPlayer then
        for _, v in { "JBS_GlobalRank", "JBS_Title" } do
            Players.LocalPlayer:GetAttributeChangedSignal(v):Connect(function() -- Line: 1391
                -- upvalues: u116 (copy)
                if u116.Active then
                    u116.Update();
                    u116.ShowPreview();
                end;
            end);
        end;

        local v256 = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");

        if v256 then
            v256.ChildAdded:Connect(function(p257) -- Line: 1401
                -- upvalues: u116 (copy)
                if p257.Name == "JBS_Owner" and u116.Tab == "Title" then
                    u116.Build();
                    u116.Update();
                end;
            end);
        end;
    end;

    function u116.Layout() -- Line: 1410
        -- upvalues: Kit (copy), u117 (copy), u116 (copy), u118 (copy), u121 (copy), u143 (copy)
        local math_max_ret2 = math.max(0.01, Kit.Scale);
        local v258 = u117.AbsoluteSize.X / math_max_ret2;
        local v259 = u117.AbsoluteSize.Y / math_max_ret2;

        if v258 < 10 then
            return;
        end;

        local v260 = 140 + u116.DetailExtra;
        local v261;

        if v258 >= 600 then
            v261 = v259 < 330;
        else
            v261 = false;
        end;

        u116.Beside = v261;

        if not u116.Beside then
            if v258 < 600 then
                local math_clamp_ret = math.clamp(v259 * 0.4, 170, 300);
                local math_floor_ret = math.floor(math_clamp_ret);

                if u116.dColors.Frame.Visible then
                    math_floor_ret = math.max(120, math_floor_ret - u116.DetailExtra);
                end;

                u118.Position = UDim2.new();
                u118.Size = UDim2.new(1, 0, 0, math_floor_ret);
                u121.Position = UDim2.fromOffset(0, math_floor_ret + 10);
                u121.Size = UDim2.new(1, 0, 1, -(math_floor_ret + 10));
            else
                local math_clamp_ret = math.clamp(v258 * 0.4, 260, 440);
                local math_floor_ret = math.floor(math_clamp_ret);
                u118.Position = UDim2.new();
                u118.Size = UDim2.new(0, math_floor_ret, 1, 0);
                u121.Position = UDim2.fromOffset(math_floor_ret + 14, 0);
                u121.Size = UDim2.new(1, -(math_floor_ret + 14), 1, 0);
            end;

            u116.list.Position = UDim2.new();
            u116.list.Size = UDim2.new(1, 0, 1, -(v260 + 10));
            u143.Position = UDim2.new(0, 0, 1, -v260);
            u143.Size = UDim2.new(1, 0, 0, v260);

            return;
        end;

        local math_clamp_ret = math.clamp(v258 * 0.22, 140, 260);
        local math_floor_ret = math.floor(math_clamp_ret);
        local math_clamp_ret2 = math.clamp(v258 * 0.28, 180, 280);
        local math_floor_ret2 = math.floor(math_clamp_ret2);
        local v262 = math.ceil(Kit.MinTouch or 0) * 4 + 36;
        local math_max_ret3 = math.max(math_floor_ret2, v262);
        local math_max_ret4 = math.max(112, math_floor_ret - (math_max_ret3 - math_floor_ret2));
        u118.Position = UDim2.new();
        u118.Size = UDim2.new(0, math_max_ret4, 1, 0);
        u121.Position = UDim2.fromOffset(math_max_ret4 + 14, 0);
        u121.Size = UDim2.new(1, -(math_max_ret4 + 14), 1, 0);
        u116.list.Position = UDim2.new();
        u116.list.Size = UDim2.new(1, -(math_max_ret3 + 12), 1, 0);
        u143.Position = UDim2.new(1, -math_max_ret3, 0, 0);
        u143.Size = UDim2.new(0, math_max_ret3, 1, 0);
    end;

    u117:GetPropertyChangedSignal("AbsoluteSize"):Connect(u116.Layout);
    u116.Build();
    u116.Layout();

    function u116.DevState() -- Line: 1463
        -- upvalues: u116 (copy), LaneLooks (ref), Settings (copy)
        local v263 = {};

        for i, v in u116.Rows do
            v263[i] = v.State.Text;
        end;

        local v264 = {
            Tab = u116.Tab
        };
        local v265 = u116.Selected() and u116.Selected().Id;
        v264.Selected = v265;
        v264.Colors = u116.dColors.Frame.Visible and {
            Picked = u116.dColors.Color,
            As = u116.dColors.Mode
        } or nil;
        v264.Rows = v263;
        v264.Button = u116.btn.Label.Text;
        v264.Preview = u116.Preview.DevState();
        v264.Cut = u116.Cut();
        v264.CutShown = u116.CutRow.Parent ~= nil;
        v264.Style = LaneLooks.StyleOf((Settings.Get() or {}).ButtonStyle);
        local v266 = u116.Lanes and u116.Lanes.DevState();
        v264.Lanes = v266;

        return v264;
    end;

    return u116;
end;

return u4;