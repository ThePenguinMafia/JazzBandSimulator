-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Players = game:GetService("Players");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local Progression = require(Shared.Progression);
local Chairs = require(Shared.Chairs);
local Songs = require(Shared.Songs);
local Instruments = require(Shared.Instruments);
local Config = require(Shared.Config);
local Timing = require(Shared.Timing);
local AlertBadge = require(script.Parent.AlertBadge);
local ImprovLock = require(script.Parent.ImprovLock);
local FireWord = require(script.Parent:WaitForChild("FireWord"));
local u1 = {};
local FamilyOrder = Progression.FamilyOrder;

local function bestRows(p2) -- Line: 25
    return p2.Stats and p2.Stats.Best or {};
end;

local function chairsPlayed(p3) -- Line: 30
    -- upvalues: Progression (copy), Chairs (copy)
    local v4 = {};

    for i in p3.Stats and (p3.Stats.Best or {}) or {} do
        local v5 = select(2, Progression.ParseBestKey(i));

        if v5 then
            v4[v5] = true;
        end;
    end;

    for i, v in p3.Mastery and p3.Mastery.Chairs or {} do
        if (tonumber(v) or 0) > 0 then
            v4[i] = true;
        end;
    end;

    local v6 = 0;
    local v7 = {};

    for i in v4 do
        if Chairs.ById[i] then
            v6 = v6 + 1;
            v7[Chairs.ById[i].Section] = true;
        end;
    end;

    local v8 = 0;

    for _ in v7 do
        v8 = v8 + 1;
    end;

    return v6, v8;
end;

local u29 = {
    {
        Name = "Opening Night",
        Text = "Play your first song in the band",
        Goal = 1,

        Value = function(p9) -- Line: 57, Name: Value
            return (p9.Stats or {}).Songs or 0;
        end
    },
    {
        Name = "Club Regular",
        Text = "Play 25 songs",
        Goal = 25,

        Value = function(p10) -- Line: 58, Name: Value
            return (p10.Stats or {}).Songs or 0;
        end
    },
    {
        Name = "House Band",
        Text = "Play 100 songs",
        Goal = 100,

        Value = function(p11) -- Line: 59, Name: Value
            return (p11.Stats or {}).Songs or 0;
        end
    },
    {
        Name = "First Solo",
        Text = "Take your first solo",
        Goal = 1,

        Value = function(p12) -- Line: 60, Name: Value
            return (p12.Stats or {}).Solos or 0;
        end
    },
    {
        Name = "Featured Voice",
        Text = "Play 25 solos",
        Goal = 25,

        Value = function(p13) -- Line: 61, Name: Value
            return (p13.Stats or {}).Solos or 0;
        end
    },
    {
        Name = "In the Pocket",
        Text = "Reach a 100-note combo",
        Goal = 100,

        Value = function(p14) -- Line: 62, Name: Value
            return (p14.Stats or {}).BestCombo or 0;
        end
    },
    {
        Name = "Unbroken",
        Text = "Reach a 250-note combo",
        Goal = 250,

        Value = function(p15) -- Line: 63, Name: Value
            return (p15.Stats or {}).BestCombo or 0;
        end
    },
    {
        Name = "Precision",
        Text = "Hit 1,000 Perfect notes",
        Goal = 1000,

        Value = function(p16) -- Line: 64, Name: Value
            return (p16.Stats or {}).Perfects or 0;
        end
    },
    {
        Name = "Flawless",
        Text = "Earn an S+ grade",
        Goal = 1,

        Value = function(p17) -- Line: 65, Name: Value
            for _, v in p17.Stats and p17.Stats.Best or {} do
                if v.Grade == "S+" then
                    return 1;
                end;
            end;

            return 0;
        end
    },
    {
        Name = "Repertoire",
        Text = "Set a record on 10 different songs",
        Goal = 10,

        Value = function(p18) -- Line: 73, Name: Value
            local v19 = {};
            local v20 = 0;

            for i in p18.Stats and p18.Stats.Best or {} do
                local string_match_ret = string.match(i, "^(.-):");

                if string_match_ret and not v19[string_match_ret] then
                    v19[string_match_ret] = true;
                    v20 = v20 + 1;
                end;
            end;

            return v20;
        end
    },
    {
        Name = "Utility Player",
        Text = "Play in all four sections",
        Goal = 4,

        Value = function(p21) -- Line: 84, Name: Value
            -- upvalues: chairsPlayed (copy)
            local _, v22 = chairsPlayed(p21);

            return v22;
        end
    },
    {
        Name = "Every Chair",
        Text = string.format("Play all %d chairs", #Chairs.List),
        Goal = #Chairs.List,

        Value = function(p23) -- Line: 89, Name: Value
            -- upvalues: chairsPlayed (copy)
            return chairsPlayed(p23);
        end
    },
    {
        Name = "Dedicated",
        Text = "Reach mastery level 25 on any instrument",
        Goal = 25,

        Value = function(p24) -- Line: 93, Name: Value
            -- upvalues: Progression (copy)
            local v25, v26 = Progression.TopFamily(p24.Mastery);

            return not v26 and 0 or v25;
        end
    },
    {
        Name = "Jazz Artist",
        Text = "Reach the Jazz Artist rank",
        Goal = 2500,

        Value = function(p27) -- Line: 97, Name: Value
            return p27.Reputation or 0;
        end
    },
    {
        Name = "Generous Crowd",
        Text = "Receive 500 Jazz Cash in tips",
        Goal = 500,

        Value = function(p28) -- Line: 98, Name: Value
            return (p28.Stats or {}).TipsReceived or 0;
        end
    }
};

function u1.Start(u30, u31) -- Line: 101
    -- upvalues: u1 (copy), AlertBadge (copy), Players (copy), ImprovLock (copy), Progression (copy), Chairs (copy), FamilyOrder (copy), u29 (copy), Songs (copy), Config (copy), Instruments (copy), Shared (copy), Timing (copy), FireWord (copy)
    local Kit = u30.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local State = u31.State;
    local u32 = {
        Pages = {}
    };
    local u33 = nil;
    u33 = u30.Window({
        Name = "Profile",
        Title = "Profile",
        Subtitle = "Your rank, mastery and challenges.",
        MaxSize = Vector2.new(1080, 680),

        Selection = function() -- Line: 113, Name: Selection
            -- upvalues: u32 (copy)
            return u32.tryFinishes;
        end,

        Tabs = { {
                Id = "Overview",
                Text = "Overview"
            }, {
                Id = "Mastery",
                Text = "Mastery"
            }, {
                Id = "Awards",
                Text = "Achievements"
            }, {
                Id = "Records",
                Text = "Best scores"
            }, {
                Id = "Replays",
                Text = "Replays"
            }, {
                Id = "Daily",
                Text = "Challenges"
            } },

        OnTab = function(p34) -- Line: 117, Name: OnTab
            -- upvalues: u32 (copy), u33 (ref)
            for i, v in u32.Pages do
                v.Visible = i == p34;
            end;

            if u32.setFavLive then
                local setFavLive = u32.setFavLive;
                local v35;

                if p34 == "Overview" and u33 ~= nil then
                    v35 = u33.IsOpen();
                else
                    v35 = false;
                end;

                setFavLive(v35);
            end;

            u32.shownTab = p34;
            u32.showNews();
        end,

        OnOpen = function(p36) -- Line: 128, Name: OnOpen
            -- upvalues: u32 (copy), u1 (ref), u33 (ref), AlertBadge (ref), u31 (copy)
            u32.open = true;
            u1.Refresh();
            local v37 = p36 and p36.Tab or (u33.Tab or "Overview");
            local v38 = AlertBadge.News(u31);

            if not (p36 and p36.Tab) then
                v37 = v38 and (v38.Any and u33.Tabs.Daily.Parent.ScrollingEnabled) and "Daily" or v37;
            end;

            u33.SetTab(v37);
        end,

        OnClose = function() -- Line: 140, Name: OnClose
            -- upvalues: u32 (copy)
            u32.open = false;
            u32.shownTab = nil;

            if u32.setFavLive then
                u32.setFavLive(false);
            end;

            if u32.stopReplay then
                u32.stopReplay();
            end;
        end
    });

    for _, v in { "Overview", "Mastery", "Awards", "Records", "Replays", "Daily" } do
        local v39 = Kit.scroll({
            Kind = "List",
            Name = v,
            Parent = u33.Body
        });
        v39.ZIndex = 7;
        v39.Visible = false;
        Kit.pad(4, 12, 16, 4).Parent = v39;
        Kit.list(Enum.FillDirection.Vertical, 10).Parent = v39;
        u32.Pages[v] = v39;
    end;

    u32.tabAlert = AlertBadge.New(Kit, u33.Tabs.Daily, {
        Size = 16,
        Z = 9,
        Pos = UDim2.new(1, -10, 0, 10)
    });

    function u32.showNews() -- Line: 163
        -- upvalues: u33 (ref), u32 (copy), AlertBadge (ref), u31 (copy)
        if u33.IsOpen() and u32.shownTab == "Daily" then
            AlertBadge.Looked(u31);
        end;

        local v40 = AlertBadge.News(u31);
        local v41;

        if v40 == nil then
            v41 = false;
        else
            v41 = v40.Any;
        end;

        u32.tabAlert.Set(v41);
    end;

    local function bar(p42, p43, p44, p45) -- Line: 171
        -- upvalues: new (copy), Kit (copy), Theme (copy)
        local v46 = new("Frame", {
            Name = "Bar",
            BorderSizePixel = 0,
            ZIndex = 8,
            Size = UDim2.new(1, 0, 0, p44 or 10),
            LayoutOrder = p43 or 0,
            Paint = {
                BackgroundColor3 = "PanelHi"
            },
            Parent = p42
        }, { Kit.corner(Theme.Radius.Pill) });

        return v46, new("Frame", {
            BorderSizePixel = 0,
            ZIndex = 9,
            Size = UDim2.fromScale(0, 1),
            Paint = {
                BackgroundColor3 = p45 or "Accent"
            },
            Parent = v46
        }, { Kit.corner(Theme.Radius.Pill), Kit.gradient(Color3.new(1, 1, 1), Color3.fromRGB(200, 200, 200), 90) });
    end;

    local function setBar(p47, p48) -- Line: 179
        -- upvalues: Kit (copy), Theme (copy)
        Kit.tween(p47, Theme.Motion.Long, {
            Size = UDim2.fromScale(math.clamp(p48, 0, 1), 1)
        });
    end;

    local Overview = u32.Pages.Overview;
    local u49 = Kit.panel({
        Name = "Hero",
        Color = "Primary",
        Order = 1,
        Z = 8,
        Deco = true,
        Clip = true,
        Size = UDim2.new(1, 0, 0, 170),
        Parent = Overview
    });
    local v50 = Kit.sunburst(u49, 15, "AccentBright", 0.85, 8);
    v50.Size = UDim2.new(0, 360, 1.6, 0);
    v50.AnchorPoint = Vector2.new(1, 1);
    v50.Position = UDim2.new(1, 40, 1, 30);
    local LocalPlayer = Players.LocalPlayer;
    local portrait = Kit.portrait;
    local v51 = {
        Name = "Avatar",
        Size = 112,
        Z = 10
    };

    if LocalPlayer then
        LocalPlayer = LocalPlayer.UserId;
    end;

    v51.UserId = LocalPlayer;
    v51.Anchor = Vector2.new(0, 0.5);
    v51.Pos = UDim2.new(0, 24, 0.5, 0);
    v51.Parent = u49;
    local u52 = portrait(v51);
    local v53 = u52:FindFirstChildOfClass("UIStroke");

    if v53 then
        Kit.paint(v53, "Color", "AccentBright");
        v53.Thickness = 3;
        v53.Transparency = 0;
    end;

    u32.rankName = Kit.text({
        Text = "",
        Font = "Display",
        Size = 34,
        Color = "AccentBright",
        Z = 9,
        Truncate = true,
        Wrap = false,
        Dim = UDim2.new(1, -366, 0, 44),
        Pos = UDim2.fromOffset(156, 20),
        Parent = u49
    });
    u32.rankSub = Kit.text({
        Text = "",
        Size = 16,
        Font = "BodyMedium",
        Z = 9,
        Truncate = true,
        Wrap = false,
        Rich = true,
        Dim = UDim2.new(1, -180, 0, 22),
        Pos = UDim2.fromOffset(156, 66),
        Parent = u49
    });
    local u54 = new("Frame", {
        BackgroundTransparency = 1,
        ZIndex = 9,
        Position = UDim2.fromOffset(156, 100),
        Size = UDim2.new(0.6, -94, 0, 14),
        Parent = u49
    });
    local _, v55 = bar(u54, 0, 14, "AccentBright");
    u32.rankFill = v55;
    u32.rankNext = Kit.text({
        Text = "",
        Size = 14,
        Color = "Text",
        Z = 9,
        Dim = UDim2.new(1, -180, 0, 20),
        Pos = UDim2.fromOffset(156, 122),
        Parent = u49
    });
    u32.cash = Kit.chip("♪ 0", "Panel", {
        Height = 40,
        TextSize = 20,
        TextToken = "AccentBright",
        Z = 10,
        Anchor = Vector2.new(1, 0),
        Pos = UDim2.new(1, -24, 0, 22),
        Parent = u49
    });
    u32.cash:FindFirstChildOfClass("UIPadding").PaddingRight = UDim.new(0, 5);
    Kit.list(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center).Parent = u32.cash;
    u32.cash.Label.LayoutOrder = 1;
    Kit.cashPlus({
        Order = 2,
        Z = 11,
        Parent = u32.cash,

        OnClick = function() -- Line: 212, Name: OnClick
            -- upvalues: u30 (copy)
            u30.Open("Shop", {
                Tab = "Passes",
                Focus = "Cash",
                From = "Profile"
            });
        end
    });
    local u56 = Kit.panel({
        Name = "Favourite",
        Color = "PanelLift",
        Order = 2,
        Z = 8,
        StrokeTransparency = 0.4,
        Deco = true,
        Size = UDim2.new(1, 0, 0, 200),
        Parent = Overview,
        Radius = Theme.Radius.Medium
    });
    local u57 = Kit.panel({
        Name = "Stage",
        Color = "PanelHi",
        Z = 9,
        StrokeTransparency = 0.5,
        Clip = true,
        Sheen = false,
        Size = UDim2.fromOffset(176, 176),
        Pos = UDim2.fromOffset(12, 12),
        Parent = u56,
        Radius = Theme.Radius.Medium
    });
    Kit.stageLight(u57, 9, {
        FloorY = 0.88,
        ShadowW = 0.6
    });
    u32.favPreview = Kit.instrumentPreview("AltoSax", u57, 10);
    u32.favHead = Kit.text({
        Text = "YOUR FAVOURITE INSTRUMENT",
        Font = "Display",
        Size = 15,
        Color = "Accent",
        Z = 9,
        Truncate = true,
        Wrap = false,
        Dim = UDim2.new(1, -220, 0, 20),
        Pos = UDim2.fromOffset(204, 16),
        Parent = u56
    });
    u32.favName = Kit.text({
        Text = "",
        Font = "Display",
        Size = 26,
        Color = "AccentBright",
        Z = 9,
        Truncate = true,
        Wrap = false,
        Dim = UDim2.new(1, -220, 0, 34),
        Pos = UDim2.fromOffset(204, 38),
        Parent = u56
    });
    u32.favChair = Kit.text({
        Text = "",
        Size = 15,
        Color = "TextDim",
        Z = 9,
        Truncate = true,
        Wrap = false,
        Dim = UDim2.new(1, -220, 0, 22),
        Pos = UDim2.fromOffset(204, 74),
        Parent = u56
    });
    local v58 = new("Frame", {
        BackgroundTransparency = 1,
        ZIndex = 9,
        Position = UDim2.fromOffset(204, 104),
        Size = UDim2.new(1, -220, 0, 10),
        Parent = u56
    });
    local _, v59 = bar(v58, 0, 10, "AccentBright");
    u32.favFill = v59;
    u32.favBar = v58;
    u32.favXP = Kit.text({
        Text = "",
        Font = "Mono",
        Size = 13,
        Color = "TextDim",
        Z = 9,
        Truncate = true,
        Wrap = false,
        Dim = UDim2.new(1, -220, 0, 18),
        Pos = UDim2.fromOffset(204, 118),
        Parent = u56
    });
    u32.favFinish = Kit.text({
        Text = "",
        Size = 15,
        Color = "Text",
        Z = 9,
        Truncate = true,
        Wrap = false,
        Rich = true,
        Dim = UDim2.new(1, -436, 0, 22),
        Pos = UDim2.fromOffset(204, 150),
        Parent = u56
    });
    u32.tryFinishes = Kit.button({
        Name = "TryFinishes",
        Text = "Try finishes",
        Style = "Secondary",
        TextSize = 16,
        Z = 10,
        Anchor = Vector2.new(1, 1),
        Pos = UDim2.new(1, -32, 1, -14),
        Size = UDim2.fromOffset(186, 52),
        Parent = u56,

        OnClick = function() -- Line: 234, Name: OnClick
            -- upvalues: u30 (copy), u32 (copy)
            u30.Open("FittingRoom", {
                Instrument = u32.favInst
            });
        end
    });

    function u32.setFavLive(p60) -- Line: 237
        -- upvalues: u32 (copy)
        if not p60 then
            u32.favPreview:Release();

            return;
        end;

        u32.favPreview:SetLive(true, true);
        u32.favPreview:SetSpin(true);
    end;

    Kit.text({
        Text = "LIFETIME",
        Font = "Display",
        Size = 17,
        Color = "Accent",
        Order = 5,
        Z = 8,
        Dim = UDim2.new(1, 0, 0, 24),
        Parent = Overview
    });
    local v61 = new("Frame", {
        Name = "Stats",
        BackgroundTransparency = 1,
        LayoutOrder = 6,
        ZIndex = 8,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = Overview
    });
    u32.statsLayout = Kit.grid(UDim2.fromOffset(190, 96), 12);
    u32.statsLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left;
    u32.statsLayout.Parent = v61;
    u32.stats = {};

    for i, v in { { "Songs", "Songs played" }, { "Solos", "Solos played" }, { "BestCombo", "Best combo" }, { "Perfects", "Perfect notes" }, { "TipsReceived", "Tips received" } } do
        local v62 = Kit.panel({
            Color = "PanelLift",
            Z = 9,
            StrokeTransparency = 0.5,
            Name = v[1],
            Order = i,
            Parent = v61,
            Radius = Theme.Radius.Medium
        });
        u32.stats[v[1]] = Kit.text({
            Text = "0",
            Font = "MonoBold",
            Size = 30,
            Color = "AccentBright",
            Z = 10,
            Dim = UDim2.new(1, -24, 0, 40),
            Pos = UDim2.fromOffset(12, 12),
            Parent = v62
        });
        Kit.text({
            Size = 14,
            Color = "TextDim",
            Z = 10,
            Text = v[2],
            Dim = UDim2.new(1, -24, 0, 20),
            Pos = UDim2.fromOffset(12, 58),
            Parent = v62
        });
    end;

    Kit.text({
        Text = "IMPROVISATION",
        Font = "Display",
        Size = 17,
        Color = "Accent",
        Order = 7,
        Z = 8,
        Dim = UDim2.new(1, 0, 0, 24),
        Parent = Overview
    });
    u32.impWrap = new("Frame", {
        Name = "ImprovWrap",
        BackgroundTransparency = 1,
        LayoutOrder = 8,
        ZIndex = 8,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = Overview
    });
    local u63 = Kit.panel({
        Name = "Improv",
        Color = "PanelLift",
        Z = 8,
        StrokeTransparency = 0.4,
        Sheen = false,
        Size = UDim2.new(1, 0, 0, 0),
        Parent = u32.impWrap,
        Radius = Theme.Radius.Medium
    });
    u63.AutomaticSize = Enum.AutomaticSize.Y;
    Kit.pad(14, 16, 14, 16).Parent = u63;
    Kit.list(Enum.FillDirection.Vertical, 10).Parent = u63;

    function u32.lockImprov(p64) -- Line: 270
        -- upvalues: u32 (copy), new (copy), Kit (copy), Theme (copy), ImprovLock (ref), u30 (copy), u31 (copy), u63 (copy)
        if u32.impHit then
            u32.impHit.Visible = p64;

            return;
        end;

        if p64 then
            local u65 = new("TextButton", {
                Name = "Locked",
                Text = "",
                AutoButtonColor = false,
                BorderSizePixel = 0,
                BackgroundTransparency = 0.3,
                ZIndex = 20,
                Selectable = true,
                Size = UDim2.new(1, 0, 0, 120),
                SelectionImageObject = Kit.SelectionRing,
                Paint = {
                    BackgroundColor3 = "Panel"
                },
                Parent = u32.impWrap
            }, { Kit.corner(Theme.Radius.Medium) });
            Kit.text({
                Name = "Label",
                Text = "Unlock Improvised Solos",
                Font = "BodyBold",
                Size = 17,
                Z = 21,
                Dim = UDim2.new(1, -40, 1, 0),
                Pos = UDim2.fromOffset(20, 0),
                X = Enum.TextXAlignment.Center,
                Y = Enum.TextYAlignment.Top,
                Parent = u65
            });
            u32.impHit = u65;
            u32.impLock = ImprovLock.New(u30, u31, u65, {
                LockY = 92,
                LockSize = 46,
                NameY = 126
            });
            u65.Activated:Connect(function() -- Line: 280
                -- upvalues: Kit (ref), u32 (ref)
                Kit.sound("Click");
                u32.impLock.Press();
            end);

            local function follow() -- Line: 284
                -- upvalues: u65 (copy), u63 (ref), Kit (ref)
                local UDim2_new = UDim2.new;
                local v66 = u63.AbsoluteSize.Y / math.max(0.01, Kit.Scale) + 0.5;
                u65.Size = UDim2_new(1, 0, 0, (math.floor(v66)));
            end;

            u63:GetPropertyChangedSignal("AbsoluteSize"):Connect(follow);
            local UDim2_new = UDim2.new;
            local v67 = u63.AbsoluteSize.Y / math.max(0.01, Kit.Scale) + 0.5;
            u65.Size = UDim2_new(1, 0, 0, (math.floor(v67)));
        end;
    end;

    u32.impNote = Kit.text({
        Name = "Note",
        Text = "",
        Size = 15,
        Color = "TextDim",
        Order = 1,
        Z = 9,
        Dim = UDim2.new(1, 0, 0, 0),
        Auto = Enum.AutomaticSize.Y,
        Parent = u63
    });
    u32.impTotals = new("Frame", {
        Name = "Totals",
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        ZIndex = 9,
        Size = UDim2.new(1, 0, 0, 56),
        Parent = u63
    }, { Kit.list(Enum.FillDirection.Horizontal, 12) });
    u32.impTotal = {};

    for i, v in { { "Solos", "Improvised solos" }, { "Notes", "Notes improvised" }, { "Score", "Average score" } } do
        local v68 = new("Frame", {
            BackgroundTransparency = 1,
            ZIndex = 9,
            Name = v[1],
            Size = UDim2.new(0.3333333333333333, -8, 1, 0),
            LayoutOrder = i,
            Parent = u32.impTotals
        });
        u32.impTotal[v[1]] = Kit.text({
            Text = "0",
            Font = "MonoBold",
            Size = 26,
            Color = "AccentBright",
            Z = 10,
            Truncate = true,
            Wrap = false,
            Dim = UDim2.new(1, 0, 0, 32),
            Parent = v68
        });
        Kit.text({
            Size = 13,
            Color = "TextDim",
            Z = 10,
            Truncate = true,
            Wrap = false,
            Text = v[2],
            Dim = UDim2.new(1, 0, 0, 18),
            Pos = UDim2.fromOffset(0, 34),
            Parent = v68
        });
    end;

    u32.impMetrics = new("Frame", {
        Name = "Metrics",
        BackgroundTransparency = 1,
        LayoutOrder = 4,
        ZIndex = 9,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = u63
    });
    u32.impLayout = Kit.grid(UDim2.new(0.5, -6, 0, 40), 8);
    u32.impLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left;
    u32.impLayout.Parent = u32.impMetrics;
    u32.impBars = {};

    for i, v in { { "Pocket", "Pocket (time feel)" }, { "Variety", "Variety" }, { "Phrases", "Phrases" }, { "Rests", "Rests and space" }, { "Endings", "Endings" } } do
        local v69 = new("Frame", {
            BackgroundTransparency = 1,
            ZIndex = 9,
            Name = v[1],
            LayoutOrder = i,
            Parent = u32.impMetrics
        });
        Kit.text({
            Size = 14,
            Z = 10,
            Truncate = true,
            Wrap = false,
            Text = v[2],
            Dim = UDim2.new(1, -50, 0, 20),
            Parent = v69
        });
        local v70 = Kit.text({
            Text = "0",
            Font = "MonoBold",
            Size = 14,
            Color = "AccentBright",
            Z = 10,
            Dim = UDim2.fromOffset(46, 20),
            Anchor = Vector2.new(1, 0),
            Pos = UDim2.new(1, 0, 0, 0),
            X = Enum.TextXAlignment.Right,
            Parent = v69
        });
        local _, v71 = bar(new("Frame", {
            BackgroundTransparency = 1,
            ZIndex = 10,
            Position = UDim2.fromOffset(0, 26),
            Size = UDim2.new(1, 0, 0, 8),
            Parent = v69
        }), 0, 8, "Secondary");
        u32.impBars[v[1]] = {
            Value = v70,
            Fill = v71
        };
    end;

    u32.impBestHead = Kit.text({
        Text = "BEST BY INSTRUMENT",
        Font = "Display",
        Size = 15,
        Color = "Accent",
        Order = 5,
        Z = 9,
        Dim = UDim2.new(1, 0, 0, 20),
        Parent = u63
    });
    u32.impBest = {};

    for i = 1, 4 do
        local v72 = new("Frame", {
            BackgroundTransparency = 1,
            ZIndex = 9,
            Name = "Best" .. i,
            Size = UDim2.new(1, 0, 0, 24),
            LayoutOrder = i + 5,
            Parent = u63
        });
        local v73 = Kit.text({
            Text = "",
            Font = "BodyBold",
            Size = 15,
            Z = 10,
            Truncate = true,
            Wrap = false,
            Dim = UDim2.new(0.4, 0, 1, 0),
            Parent = v72
        });
        local v74 = Kit.text({
            Text = "",
            Size = 14,
            Color = "TextDim",
            Z = 10,
            Truncate = true,
            Wrap = false,
            Dim = UDim2.new(0.6, -60, 1, 0),
            Pos = UDim2.fromScale(0.4, 0),
            Parent = v72
        });
        local v75 = Kit.text({
            Text = "",
            Font = "MonoBold",
            Size = 16,
            Color = "AccentBright",
            Z = 10,
            Dim = UDim2.new(0, 54, 1, 0),
            Anchor = Vector2.new(1, 0),
            Pos = UDim2.new(1, 0, 0, 0),
            X = Enum.TextXAlignment.Right,
            Parent = v72
        });
        u32.impBest[i] = {
            Row = v72,
            Name = v73,
            Song = v74,
            Score = v75
        };
        local _ = i;
    end;

    u32.equipped = Kit.text({
        Text = "",
        Size = 15,
        Color = "TextDim",
        Order = 9,
        Z = 8,
        Rich = true,
        Dim = UDim2.new(1, 0, 0, 0),
        Auto = Enum.AutomaticSize.Y,
        Parent = Overview
    });
    local Mastery = u32.Pages.Mastery;
    u32.maHead = Kit.text({
        Size = 14,
        Color = "TextDim",
        Order = 0,
        Z = 8,
        Text = string.format("Play an instrument to level it up. Every chair that plays it counts. Max Lv %d.", Progression.MaxLevel),
        Dim = UDim2.new(1, 0, 0, 0),
        Auto = Enum.AutomaticSize.Y,
        Parent = Mastery
    });
    local u76 = {};

    for _, v in Chairs.List do
        local v77 = {};

        for _, v2 in { v.Default, table.unpack(v.Variants or {}) } do
            local v78 = Progression.FamilyOf(v2);

            if not v77[v78] then
                v77[v78] = true;
                u76[v78] = (u76[v78] or 0) + 1;
            end;
        end;
    end;

    u32.famRows = {};
    u32.masteryLayouts = {};
    local v79 = new("Frame", {
        Name = "Instruments",
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        ZIndex = 8,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = Mastery
    });
    local v80 = Kit.grid(UDim2.new(0.5, -6, 0, 88), 8);
    v80.HorizontalAlignment = Enum.HorizontalAlignment.Left;
    v80.Parent = v79;
    table.insert(u32.masteryLayouts, v80);

    local function instrumentCard(p81, p82, p83) -- Line: 346
        -- upvalues: Kit (copy), Theme (copy), u76 (copy), new (copy), bar (copy)
        local v84 = Kit.panel({
            Color = "PanelLift",
            Z = 9,
            StrokeTransparency = 0.6,
            Sheen = false,
            Name = p83,
            Order = p82,
            Parent = p81,
            Radius = Theme.Radius.Small
        });
        Kit.text({
            Name = "Title",
            Font = "BodyBold",
            Size = 16,
            Z = 10,
            Truncate = true,
            Wrap = false,
            Text = p83,
            Dim = UDim2.new(1, -96, 0, 22),
            Pos = UDim2.fromOffset(14, 8),
            Parent = v84
        });
        local v85 = u76[p83] or 0;
        Kit.text({
            Name = "Chairs",
            Size = 13,
            Color = "TextDim",
            Z = 10,
            Truncate = true,
            Wrap = false,
            Text = v85 <= 1 and "1 chair plays it" or string.format("%d chairs play it", v85),
            Dim = UDim2.new(1, -96, 0, 18),
            Pos = UDim2.fromOffset(14, 30),
            Parent = v84
        });
        local v86 = Kit.chip("Lv 1", "PanelHi", {
            Name = "Level",
            Height = 28,
            TextSize = 15,
            TextToken = "AccentBright",
            Z = 10,
            Anchor = Vector2.new(1, 0),
            Pos = UDim2.new(1, -12, 0, 10),
            Parent = v84
        });
        local _, v87 = bar(new("Frame", {
            BackgroundTransparency = 1,
            ZIndex = 10,
            Position = UDim2.fromOffset(14, 54),
            Size = UDim2.new(1, -28, 0, 8),
            Parent = v84
        }), 0, 8, "Accent");

        return {
            Row = v84,
            Level = v86,
            Fill = v87,
            XP = Kit.text({
                Name = "XP",
                Text = "",
                Font = "Mono",
                Size = 12,
                Color = "TextDim",
                Z = 10,
                Truncate = true,
                Wrap = false,
                Dim = UDim2.new(1, -28, 0, 16),
                Pos = UDim2.fromOffset(14, 64),
                Parent = v84
            })
        };
    end;

    for i, v in FamilyOrder do
        u32.famRows[v] = instrumentCard(v79, i, v);
    end;

    local Awards = u32.Pages.Awards;
    u32.awCount = Kit.text({
        Text = "",
        Font = "Display",
        Size = 17,
        Color = "Accent",
        Order = 1,
        Z = 8,
        Dim = UDim2.new(1, 0, 0, 24),
        Parent = Awards
    });
    local v88 = new("Frame", {
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        ZIndex = 8,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = Awards
    });
    u32.awLayout = Kit.grid(UDim2.new(0.5, -6, 0, 76), 8);
    u32.awLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left;
    u32.awLayout.Parent = v88;
    u32.awRows = {};

    for i, v in u29 do
        local v89 = Kit.panel({
            Color = "PanelLift",
            Z = 9,
            StrokeTransparency = 0.6,
            Sheen = false,
            Order = i,
            Parent = v88,
            Radius = Theme.Radius.Small
        });
        local v90 = new("Frame", {
            Name = "Diamond",
            BorderSizePixel = 0,
            Rotation = 45,
            ZIndex = 10,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0, 32, 0.5, 0),
            Size = UDim2.fromOffset(26, 26),
            Paint = {
                BackgroundColor3 = "PanelHi"
            },
            Parent = v89
        }, { Kit.stroke("Accent", 2, 0.4) });
        local v91 = Kit.text({
            Font = "BodyBold",
            Size = 15,
            Z = 10,
            Truncate = true,
            Wrap = false,
            Text = v.Name,
            Dim = UDim2.new(1, -80, 0, 20),
            Pos = UDim2.fromOffset(68, 8),
            Parent = v89
        });
        local v92 = Kit.text({
            Size = 13,
            Color = "TextDim",
            Z = 10,
            Truncate = true,
            Wrap = false,
            Text = v.Text,
            Dim = UDim2.new(1, -80, 0, 18),
            Pos = UDim2.fromOffset(68, 30),
            Parent = v89
        });
        local v93 = new("Frame", {
            BackgroundTransparency = 1,
            ZIndex = 10,
            Position = UDim2.fromOffset(68, 54),
            Size = UDim2.new(1, -202, 0, 8),
            Parent = v89
        });
        local _, v94 = bar(v93, 0, 8, "Success");
        local v95 = Kit.text({
            Text = "",
            Font = "Mono",
            Size = 12,
            Color = "TextDim",
            Z = 10,
            Wrap = false,
            Dim = UDim2.fromOffset(112, 18),
            Anchor = Vector2.new(1, 0),
            Pos = UDim2.new(1, -12, 0, 49),
            X = Enum.TextXAlignment.Right,
            Parent = v89
        });
        u32.awRows[i] = {
            Badge = v90,
            Name = v91,
            Text = v92,
            Holder = v93,
            Fill = v94,
            Prog = v95
        };
    end;

    local Records = u32.Pages.Records;
    u32.recList = new("Frame", {
        Name = "List",
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        ZIndex = 8,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = Records
    }, { Kit.list(Enum.FillDirection.Vertical, 6) });
    local Replays = u32.Pages.Replays;
    Kit.text({
        Text = "Your saved solos. The band on stage is muted for you while one plays.",
        Size = 14,
        Color = "TextDim",
        Order = 0,
        Z = 8,
        Dim = UDim2.new(1, 0, 0, 0),
        Auto = Enum.AutomaticSize.Y,
        Parent = Replays
    });
    u32.repList = new("Frame", {
        Name = "List",
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        ZIndex = 8,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = Replays
    }, { Kit.list(Enum.FillDirection.Vertical, 6) });
    u32.repButtons = {};

    local function playingId() -- Line: 409
        -- upvalues: u31 (copy)
        local Gameplay = u31.Gameplay;

        if not (Gameplay and Gameplay.ReplayProgress) then
            return nil;
        end;

        local v96, _, v97 = pcall(Gameplay.ReplayProgress);

        if v96 and type(v97) == "table" then
            return v97.Id;
        end;

        return nil;
    end;

    local function showPlaying() -- Line: 417
        -- upvalues: u31 (copy), u32 (copy), Kit (copy)
        local Gameplay = u31.Gameplay;
        local v98;

        if Gameplay and Gameplay.ReplayProgress then
            local v99, _, v100 = pcall(Gameplay.ReplayProgress);

            if v99 and type(v100) == "table" then
                v98 = v100.Id;
            else
                v98 = nil;
            end;
        else
            v98 = nil;
        end;

        for i, v in u32.repButtons do
            if v.Parent then
                Kit.setButtonText(v, v98 == i and "Stop" or "Play");
                Kit.setStyle(v, v98 == i and "Secondary" or "Gold");
            end;
        end;
    end;

    function u32.stopReplay() -- Line: 426
        -- upvalues: u31 (copy)
        local Gameplay = u31.Gameplay;

        if Gameplay and Gameplay.StopReplay then
            pcall(Gameplay.StopReplay, Gameplay);
        end;
    end;

    if u31.Gameplay and u31.Gameplay.ReplayEnded then
        u31.Gameplay.ReplayEnded:Connect(showPlaying);
    end;

    local u101 = false;

    function u1.PlayReplay(p102) -- Line: 437
        -- upvalues: u31 (copy), showPlaying (copy), u30 (copy), u101 (ref), u32 (copy), u33 (ref)
        local Gameplay = u31.Gameplay;
        local Gameplay2 = u31.Gameplay;
        local v103;

        if Gameplay2 and Gameplay2.ReplayProgress then
            local v104, _, v105 = pcall(Gameplay2.ReplayProgress);

            if v104 and type(v105) == "table" then
                v103 = v105.Id;
            else
                v103 = nil;
            end;
        else
            v103 = nil;
        end;

        if v103 ~= nil and v103 == p102 then
            local Gameplay3 = u31.Gameplay;

            if Gameplay3 and Gameplay3.StopReplay then
                pcall(Gameplay3.StopReplay, Gameplay3);
            end;

            showPlaying();

            return;
        end;

        if not (Gameplay and Gameplay.PlayReplay) then
            u30.Toast("Replays are not available yet.", "Info");

            return;
        end;

        if u101 then
            return;
        end;

        if Gameplay.CanPlayReplay then
            local v106, v107, v108 = pcall(Gameplay.CanPlayReplay, Gameplay);

            if v106 and v107 == false then
                u30.Toast(type(v108) ~= "string" and "That replay can\'t be played right now." or v108, "Info");

                return;
            end;
        end;

        u101 = true;
        local success, result = pcall(u31.Actions.Call, "GetReplay", {
            id = p102
        });
        u101 = false;

        if not (success and (type(result) == "table" and (result.ok and result.data))) then
            u30.Toast(success and type(result) == "table" and (result.err or "That replay could not be loaded.") or "That replay could not be loaded.", "Error");

            return;
        end;

        if not (u32.open and u33.IsOpen()) then
            return;
        end;

        local v109, v110, v111 = pcall(Gameplay.PlayReplay, Gameplay, result.data);

        if v109 then
            if v110 ~= true then
                u30.Toast((type(v111) ~= "string" or v111 == "") and "That replay could not be played." or v111, "Info");
            end;
        else
            warn("[JBS] replay:", v110);
            u30.Toast("That replay could not be played.", "Error");
        end;

        showPlaying();
    end;

    function u1.RefreshReplays() -- Line: 481
        -- upvalues: u32 (copy), u31 (copy), State (copy), Kit (copy), Songs (ref), Chairs (ref), Theme (copy), u1 (ref), u30 (copy)
        for _, child in u32.repList:GetChildren() do
            if child:IsA("GuiObject") then
                child:Destroy();
            end;
        end;

        table.clear(u32.repButtons);
        local Gameplay = u31.Gameplay;
        local v112;

        if Gameplay and Gameplay.ReplayProgress then
            local v113, _, v114 = pcall(Gameplay.ReplayProgress);

            if v113 and type(v114) == "table" then
                v112 = v114.Id;
            else
                v112 = nil;
            end;
        else
            v112 = nil;
        end;

        local v115 = State.Profile and State.Profile.Replays or {};

        if #v115 == 0 then
            Kit.text({
                Text = "Your improvised solos (Improv Pass) are saved here.",
                Size = 15,
                Color = "TextDim",
                Z = 9,
                Dim = UDim2.new(1, 0, 0, 0),
                Auto = Enum.AutomaticSize.Y,
                Parent = u32.repList
            });
        end;

        for i, v in v115 do
            local v116 = Songs.ById[v.SongId];
            local v117 = Chairs.ById[v.Chair];
            local v118 = Kit.panel({
                Color = "PanelLift",
                Z = 9,
                StrokeTransparency = 0.6,
                Sheen = false,
                Size = UDim2.new(1, 0, 0, 64),
                Order = i,
                Parent = u32.repList,
                Radius = Theme.Radius.Small
            });
            Kit.text({
                Font = "BodyBold",
                Size = 15,
                Z = 10,
                Truncate = true,
                Wrap = false,
                Text = (v116 and v116.Title or "Song") .. " · " .. (v.Section or "Solo"),
                Dim = UDim2.new(1, -270, 0, 22),
                Pos = UDim2.fromOffset(14, 8),
                Parent = v118
            });
            local v119 = type(v.Time) ~= "number" and "" or os.date("%d %b, %H:%M", v.Time);
            Kit.text({
                Size = 13,
                Color = "TextDim",
                Z = 10,
                Truncate = true,
                Wrap = false,
                Text = string.format("%s · %s · %d notes · %s", v117 and v117.Short or "?", v.Instrument or "", v.Notes or 0, v119),
                Dim = UDim2.new(1, -270, 0, 20),
                Pos = UDim2.fromOffset(14, 32),
                Parent = v118
            });
            local v120 = Kit.button({
                TextSize = 15,
                Z = 11,
                Text = v112 == v.Id and "Stop" or "Play",
                Style = v112 == v.Id and "Secondary" or "Gold",
                Anchor = Vector2.new(1, 0.5),
                Pos = UDim2.new(1, -132, 0.5, 0),
                Size = UDim2.fromOffset(110, 48),
                Parent = v118,

                OnClick = function() -- Line: 501, Name: OnClick
                    -- upvalues: u1 (ref), v (copy)
                    u1.PlayReplay(v.Id);
                end
            });

            if v.Id ~= nil then
                u32.repButtons[v.Id] = v120;
            end;

            Kit.button({
                Text = "Delete",
                Style = "Ghost",
                TextSize = 15,
                Z = 11,
                Anchor = Vector2.new(1, 0.5),
                Pos = UDim2.new(1, -12, 0.5, 0),
                Size = UDim2.fromOffset(110, 48),
                Parent = v118,

                OnClick = function() -- Line: 507, Name: OnClick
                    -- upvalues: u30 (ref), u31 (ref), v (copy)
                    u30.Confirm({
                        Title = "Delete replay?",
                        Text = "This replay is removed from your profile for good.",
                        Ok = "Delete",
                        Danger = true
                    }, function(p121) -- Line: 508
                        -- upvalues: u31 (ref), v (ref), u30 (ref)
                        if p121 then
                            local Gameplay2 = u31.Gameplay;
                            local v122;

                            if Gameplay2 and Gameplay2.ReplayProgress then
                                local v123, _, v124 = pcall(Gameplay2.ReplayProgress);

                                if v123 and type(v124) == "table" then
                                    v122 = v124.Id;
                                else
                                    v122 = nil;
                                end;
                            else
                                v122 = nil;
                            end;

                            if v122 == v.Id then
                                local Gameplay3 = u31.Gameplay;

                                if Gameplay3 and Gameplay3.StopReplay then
                                    pcall(Gameplay3.StopReplay, Gameplay3);
                                end;
                            end;

                            local v125 = u31.Actions.Call("DeleteReplay", {
                                id = v.Id
                            });

                            if not v125.ok and v125.err then
                                u30.Toast(v125.err, "Error");
                            end;
                        end;
                    end);
                end
            });
        end;
    end;

    local Daily = u32.Pages.Daily;
    u32.dayLbl = Kit.text({
        Text = "",
        Font = "Display",
        Size = 17,
        Color = "Accent",
        Order = 1,
        Z = 8,
        Dim = UDim2.new(1, 0, 0, 24),
        Auto = Enum.AutomaticSize.Y,
        Parent = Daily
    });
    u32.daily = {};

    for i = 1, 3 do
        local v126 = Kit.panel({
            Color = "PanelLift",
            Z = 8,
            StrokeTransparency = 0.4,
            Name = "Challenge" .. i,
            Size = UDim2.new(1, 0, 0, 96),
            Order = i + 1,
            Parent = Daily,
            Radius = Theme.Radius.Medium
        });
        local v127 = new("Frame", {
            BorderSizePixel = 0,
            Rotation = 45,
            ZIndex = 9,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0, 40, 0.5, 0),
            Size = UDim2.fromOffset(38, 38),
            Paint = {
                BackgroundColor3 = "Primary"
            },
            Parent = v126
        }, { Kit.stroke("Accent", 2, 0) });
        Kit.text({
            Font = "Display",
            Size = 18,
            Color = "AccentBright",
            Z = 10,
            Text = tostring(i),
            Dim = UDim2.fromScale(1, 1),
            X = Enum.TextXAlignment.Center,
            Parent = v127
        }).Rotation = -45;
        local v128 = Kit.text({
            Text = "",
            Font = "BodyBold",
            Size = 17,
            Z = 9,
            Truncate = true,
            Wrap = false,
            Dim = UDim2.new(1, -230, 0, 24),
            Pos = UDim2.fromOffset(84, 16),
            Parent = v126
        });
        local v129 = new("Frame", {
            BackgroundTransparency = 1,
            ZIndex = 9,
            Position = UDim2.fromOffset(84, 50),
            Size = UDim2.new(1, -230, 0, 10),
            Parent = v126
        });
        local _, v130 = bar(v129, 0, 10, "Success");
        local v131 = Kit.text({
            Text = "",
            Font = "Mono",
            Size = 13,
            Color = "TextDim",
            Z = 9,
            Dim = UDim2.new(1, -230, 0, 18),
            Pos = UDim2.fromOffset(84, 64),
            Parent = v126
        });
        local v132 = Kit.chip("♪ 0", "Gold", {
            Height = 36,
            TextSize = 16,
            TextToken = "OnGold",
            Z = 10,
            Anchor = Vector2.new(1, 0.5),
            Pos = UDim2.new(1, -18, 0.5, 0),
            Parent = v126
        });
        u32.daily[i] = {
            Title = v128,
            Fill = v130,
            Prog = v131,
            Reward = v132,
            Medal = v127,
            Card = v126,
            Holder = v129
        };
        local _ = i;
    end;

    Kit.text({
        Text = "New every day. Rewards pay out when you finish.",
        Size = 14,
        Color = "TextDim",
        Order = 9,
        Z = 8,
        Dim = UDim2.new(1, 0, 0, 0),
        Auto = Enum.AutomaticSize.Y,
        Parent = Daily
    });
    Kit.divider(10).Parent = Daily;
    u32.weekLbl = Kit.text({
        Text = "",
        Font = "Display",
        Size = 17,
        Color = "Accent",
        Order = 11,
        Z = 8,
        Dim = UDim2.new(1, 0, 0, 24),
        Auto = Enum.AutomaticSize.Y,
        Parent = Daily
    });
    u32.weekly = {};

    for i = 1, Progression.WeeklyCount do
        local v133 = Kit.panel({
            Color = "PanelLift",
            Z = 8,
            StrokeTransparency = 0.4,
            Name = "Weekly" .. i,
            Size = UDim2.new(1, 0, 0, 96),
            Order = i + 11,
            Parent = Daily,
            Radius = Theme.Radius.Medium
        });
        local v134 = new("Frame", {
            BorderSizePixel = 0,
            Rotation = 45,
            ZIndex = 9,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0, 40, 0.5, 0),
            Size = UDim2.fromOffset(38, 38),
            Paint = {
                BackgroundColor3 = "Primary"
            },
            Parent = v133
        }, { Kit.stroke("AccentBright", 2, 0) });
        Kit.text({
            Font = "Display",
            Size = 15,
            Color = "AccentBright",
            Z = 10,
            Text = "W" .. i,
            Dim = UDim2.fromScale(1, 1),
            X = Enum.TextXAlignment.Center,
            Parent = v134
        }).Rotation = -45;
        local v135 = Kit.text({
            Text = "",
            Font = "BodyBold",
            Size = 17,
            Z = 9,
            Truncate = true,
            Wrap = false,
            Dim = UDim2.new(1, -290, 0, 24),
            Pos = UDim2.fromOffset(84, 16),
            Parent = v133
        });
        local v136 = new("Frame", {
            BackgroundTransparency = 1,
            ZIndex = 9,
            Position = UDim2.fromOffset(84, 50),
            Size = UDim2.new(1, -290, 0, 10),
            Parent = v133
        });
        local _, v137 = bar(v136, 0, 10, "Accent");
        local v138 = Kit.text({
            Text = "",
            Font = "Mono",
            Size = 13,
            Color = "TextDim",
            Z = 9,
            Dim = UDim2.new(1, -290, 0, 18),
            Pos = UDim2.fromOffset(84, 64),
            Parent = v133
        });
        local u139 = nil;
        u139 = Kit.button({
            Name = "Claim",
            Text = "♪ 0",
            Style = "Gold",
            TextSize = 16,
            Z = 10,
            Sound = false,
            Anchor = Vector2.new(1, 0.5),
            Pos = UDim2.new(1, -16, 0.5, 0),
            Size = UDim2.fromOffset(180, 52),
            Parent = v133,

            OnClick = function() -- Line: 557, Name: OnClick
                -- upvalues: u139 (ref), Kit (copy), u31 (copy), u30 (copy), u1 (ref)
                local Attribute = u139:GetAttribute("Challenge");

                if not Attribute or (u139:GetAttribute("Disabled") or u139:GetAttribute("Pending")) then
                    return;
                end;

                u139:SetAttribute("Pending", true);
                Kit.setEnabled(u139, false);
                local v140 = u31.Actions.Call("ClaimWeekly", {
                    id = Attribute
                });
                u139:SetAttribute("Pending", nil);

                if v140 and v140.ok then
                    Kit.sound("Purchase");
                else
                    Kit.setEnabled(u139, true);
                    u30.Toast(v140 and v140.err or "Could not claim that right now.", "Error");
                end;

                u1.Refresh();
            end
        });
        local v141 = AlertBadge.New(Kit, u139, {
            Size = 18,
            Z = 12,
            Pos = UDim2.new(1, -4, 0, 3)
        });
        u32.weekly[i] = {
            Title = v135,
            Fill = v137,
            Prog = v138,
            Claim = u139,
            Alert = v141,
            Medal = v134,
            Card = v133,
            Holder = v136
        };
        local _ = i;
    end;

    Kit.text({
        Text = "New every Monday. Claim rewards before the week ends.",
        Size = 14,
        Color = "TextDim",
        Order = 30,
        Z = 8,
        Dim = UDim2.new(1, 0, 0, 0),
        Auto = Enum.AutomaticSize.Y,
        Parent = Daily
    });

    function u32.refreshFavourite(p142) -- Line: 581
        -- upvalues: Progression (ref), u32 (copy), Kit (copy), Theme (copy)
        local v143 = 0;
        local v144 = nil;

        for i, v in p142.Mastery and (p142.Mastery.Families or {}) or {} do
            if type(v) == "number" and (v143 < v and Progression.FamilyInstrument[i]) then
                v144 = i;
                v143 = v;
            end;
        end;

        local v145 = v144 and (Progression.FamilyInstrument[v144] or "AltoSax") or "AltoSax";
        u32.favInst = v145;
        local v146 = p142.Equipped or {};
        u32.favPreview:SetInstrument(v145);
        u32.favPreview:SetFinish(v146.Finish);
        local v147 = v146.Finish and Progression.CosmeticById[v146.Finish];
        u32.favFinish.Text = "<b>Finish:</b> " .. (not v147 and "Classic Polished Brass" or v147.Name);

        if not v144 then
            u32.favName.Text = "Your first instrument";
            u32.favChair.Text = "Your most-played instrument shows here.";
            u32.favBar.Visible = false;
            u32.favXP.Text = "";

            return;
        end;

        u32.favName.Text = v144;
        local v148, v149, v150 = Progression.Level(v143);
        u32.favChair.Text = string.format("Most played · Mastery Lv %d", v148);
        u32.favBar.Visible = true;

        if Progression.MaxLevel <= v148 then
            Kit.tween(u32.favFill, Theme.Motion.Long, {
                Size = UDim2.fromScale(1, 1)
            });
            u32.favXP.Text = "Mastered";

            return;
        end;

        local favFill = u32.favFill;
        local v151 = v149 / math.max(1, v150);
        Kit.tween(favFill, Theme.Motion.Long, {
            Size = UDim2.fromScale(math.clamp(v151, 0, 1), 1)
        });
        u32.favXP.Text = string.format("%s / %s XP to Lv %d", Kit.Format.Number(v149), Kit.Format.Number(v150), v148 + 1);
    end;

    function u32.refreshImprov(p152) -- Line: 616
        -- upvalues: State (copy), Config (ref), u32 (copy), Kit (copy), Theme (copy), Instruments (ref), Songs (ref)
        local v153;

        if State.HasPass == nil then
            v153 = false;
        else
            v153 = State.HasPass("ImprovPass");
        end;

        local v154;

        if v153 and (type(p152.Stats) == "table" and type(p152.Stats.Improv) == "table") then
            v154 = p152.Stats.Improv or nil;
        else
            v154 = nil;
        end;

        local v155;

        if v154 and type(v154.Avg) == "table" then
            v155 = v154.Avg or nil;
        else
            v155 = nil;
        end;

        local v156 = Config.Improv and Config.Improv.StatsMinNotes or 8;
        local v157 = v155 ~= nil and true or not v153;
        u32.lockImprov(not v153);
        u32.impTotals.Visible = v157;
        u32.impMetrics.Visible = v157;

        if v157 then
            local v158 = v155 or {};
            u32.impNote.Text = string.format("Your averages (solos of %d+ notes).", v156);
            u32.impTotal.Solos.Text = Kit.Format.Number(v154 and (tonumber(v154.Solos) or 0) or 0);
            u32.impTotal.Notes.Text = Kit.Format.Number(v154 and (tonumber(v154.Notes) or 0) or 0);
            local Score = u32.impTotal.Score;
            local string_format = string.format;
            local v159 = (tonumber(v158.Score) or 0) + 0.5;
            Score.Text = string_format("%d%%", (math.floor(v159)));
            local v160 = v153 and "AccentBright" or "TextDim";

            for _, v in u32.impTotal do
                Kit.paint(v, "TextColor3", v160);
            end;

            for i, v in u32.impBars do
                local v161 = tonumber(v158[i]) or 0;
                local math_clamp_ret = math.clamp(v161, 0, 100);
                v.Value.Text = string.format("%d%%", (math.floor(math_clamp_ret + 0.5)));
                Kit.paint(v.Value, "TextColor3", v160);
                Kit.tween(v.Fill, Theme.Motion.Long, {
                    Size = UDim2.fromScale(math.clamp(math_clamp_ret / 100, 0, 1), 1)
                });
            end;
        else
            u32.impNote.Text = string.format("No improvised solos yet (%d notes or more counts).", v156);
        end;

        local v162 = {};

        if v155 and type(v154.Best) == "table" then
            for i, v in v154.Best do
                if type(v) == "table" and type(v.Score) == "number" then
                    table.insert(v162, {
                        Inst = i,
                        Best = v
                    });
                end;
            end;
        end;

        table.sort(v162, function(p163, p164) -- Line: 653
            return p163.Best.Score > p164.Best.Score;
        end);
        u32.impBestHead.Visible = #v162 > 0;

        for i, v in u32.impBest do
            local v165 = v162[i];
            v.Row.Visible = v165 ~= nil;

            if v165 then
                local success, result = pcall(Instruments.Get, v165.Inst);
                local v166 = v165.Best.SongId and Songs.ById[v165.Best.SongId];
                local v167;

                if type(v165.Best.Time) == "number" then
                    v167 = os.date("%d %b", v165.Best.Time);
                else
                    v167 = nil;
                end;

                local Name = v.Name;
                local v168;

                if success and result then
                    v168 = result.Name;
                else
                    v168 = tostring(v165.Inst);
                end;

                Name.Text = v168;
                v.Song.Text = (not v166 and "" or v166.Title) .. (not v167 and "" or (v166 and " · " or "") .. v167);
                v.Score.Text = string.format("%d%%", (math.floor(v165.Best.Score + 0.5)));
            end;
        end;
    end;

    function u1.Refresh() -- Line: 671
        -- upvalues: State (copy), u32 (copy), Progression (ref), Players (ref), Shared (ref), Kit (copy), Theme (copy), u29 (ref), Songs (ref), Chairs (ref), new (copy), Timing (ref), FireWord (ref), u1 (ref)
        local Profile = State.Profile;

        if not Profile then
            u32.rankName.Text = "Loading your profile…";

            return;
        end;

        local v169 = Profile.Reputation or 0;
        local v170, v171 = Progression.Rank(v169);
        u32.rankName.Text = string.upper(v170.Name);
        local LocalPlayer2 = Players.LocalPlayer;
        local v172 = Profile.Equipped and Profile.Equipped.Title;

        if v172 then
            if v172 == "" then
                v172 = false;
            else
                v172 = Progression.CosmeticById[v172] or require(Shared.TitleStyles).ById[v172];
            end;
        end;

        local v173;

        if LocalPlayer2 then
            v173 = LocalPlayer2:GetAttribute("JBS_Title");
        else
            v173 = LocalPlayer2;
        end;

        if type(v173) == "string" then
            v172 = v173 ~= "" and {
                Name = v173
            } or nil;
        end;

        local function _(p174) -- Line: 689
            return tostring(p174):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
        end;

        u32.rankSub.Text = string.format("<b>%s</b>%s · %s reputation", tostring(LocalPlayer2 and LocalPlayer2.DisplayName or "You"):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"), not v172 and "" or " “" .. tostring(v172.Name):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;") .. "”", Kit.Format.Number(v169));
        u32.refreshFavourite(Profile);
        u32.refreshImprov(Profile);
        u32.showNews();

        if v171 then
            local rankFill = u32.rankFill;
            local v175 = (v169 - v170.Min) / math.max(1, v171.Min - v170.Min);
            Kit.tween(rankFill, Theme.Motion.Long, {
                Size = UDim2.fromScale(math.clamp(v175, 0, 1), 1)
            });
            u32.rankNext.Text = string.format("%s more to %s", Kit.Format.Number(v171.Min - v169), v171.Name);
        else
            Kit.tween(u32.rankFill, Theme.Motion.Long, {
                Size = UDim2.fromScale(1, 1)
            });
            u32.rankNext.Text = "Top rank reached.";
        end;

        Kit.setChip(u32.cash, "♪ " .. Kit.Format.Number(Profile.JazzCash or 0));
        local v176 = Profile.Stats or {};

        for i, v in u32.stats do
            v.Text = Kit.Format.Number(v176[i] or 0);
        end;

        local v177 = Profile.Equipped or {};

        local function nameOf(p178) -- Line: 709
            -- upvalues: Progression (ref)
            if p178 then
                p178 = Progression.CosmeticById[p178];
            end;

            return p178 and p178.Name or "None";
        end;

        local Outfit = v177.Outfit;

        if Outfit then
            Outfit = Progression.CosmeticById[Outfit];
        end;

        local Finish = v177.Finish;

        if Finish then
            Finish = Progression.CosmeticById[Finish];
        end;

        u32.equipped.Text = string.format("<b>Wearing:</b> %s · <b>Finish:</b> %s · <b>Title:</b> %s", Outfit and Outfit.Name or "None", Finish and Finish.Name or "None", not v172 and "None" or v172.Name);
        local v179 = Profile.Mastery or {};

        for i, v in u32.famRows do
            local v180 = tonumber(v179.Families and v179.Families[i]) or 0;
            local v181, v182, v183 = Progression.Level(v180);
            Kit.setChip(v.Level, "Lv " .. v181);

            if v180 <= 0 then
                Kit.tween(v.Fill, Theme.Motion.Long, {
                    Size = UDim2.fromScale(0, 1)
                });
                v.XP.Text = "Not played yet";
            elseif Progression.MaxLevel <= v181 then
                Kit.tween(v.Fill, Theme.Motion.Long, {
                    Size = UDim2.fromScale(1, 1)
                });
                v.XP.Text = "Mastered";
            else
                local Fill = v.Fill;
                local v184 = v182 / math.max(1, v183);
                Kit.tween(Fill, Theme.Motion.Long, {
                    Size = UDim2.fromScale(math.clamp(v184, 0, 1), 1)
                });
                v.XP.Text = string.format("%s / %s XP to Lv %d", Kit.Format.Number(v182), Kit.Format.Number(v183), v181 + 1);
            end;

            Kit.paint(v.Fill, "BackgroundColor3", v180 > 0 and "Accent" or "PanelHi");
        end;

        local v185 = 0;

        for i, v in u29 do
            local success, result = pcall(v.Value, Profile);
            local v186 = (not success or type(result) ~= "number") and 0 or result;
            local v187 = v.Goal <= v186;

            if v187 then
                v185 = v185 + 1;
            end;

            local v188 = u32.awRows[i];
            Kit.tween(v188.Fill, Theme.Motion.Long, {
                Size = UDim2.fromScale(math.clamp(v186 / v.Goal, 0, 1), 1)
            });
            v188.Prog.Text = v187 and "Unlocked" or string.format("%s / %s", Kit.Format.Number((math.min(v186, v.Goal))), Kit.Format.Number(v.Goal));
            Kit.paint(v188.Badge, "BackgroundColor3", v187 and "AccentBright" or "PanelHi");
        end;

        u32.awCount.Text = string.format("ACHIEVEMENTS · %d OF %d UNLOCKED", v185, #u29);

        for _, child in u32.recList:GetChildren() do
            if child:IsA("GuiObject") then
                child:Destroy();
            end;
        end;

        local v189 = {};

        for i, v in v176.Best or {} do
            local v190, v191, v192 = Kit.parseBestKey(i);

            if v190 then
                v190 = Songs.ById[v190];
            end;

            if v190 and type(v) == "table" then
                table.insert(v189, {
                    Song = v190,
                    Chair = Chairs.ById[v191],
                    Best = v,
                    Difficulty = v192 or v.Difficulty,
                    Key = i
                });
            end;
        end;

        table.sort(v189, function(p193, p194) -- Line: 762
            local v195 = tonumber(p193.Best.Accuracy) or 0;
            local v196 = tonumber(p194.Best.Accuracy) or 0;

            if v195 == v196 then
                return p193.Key < p194.Key;
            end;

            return v196 < v195;
        end);

        if #v189 == 0 then
            Kit.text({
                Text = "No records yet. Play a song to set one.",
                Size = 15,
                Color = "TextDim",
                Z = 9,
                Dim = UDim2.new(1, 0, 0, 0),
                Auto = Enum.AutomaticSize.Y,
                Parent = u32.recList
            });
        end;

        for i, v in v189 do
            local v197 = Kit.panel({
                Color = "PanelLift",
                Z = 9,
                StrokeTransparency = 0.6,
                Sheen = false,
                Size = UDim2.new(1, 0, 0, 56),
                Order = i,
                Parent = u32.recList,
                Radius = Theme.Radius.Small
            });
            new("Frame", {
                BorderSizePixel = 0,
                ZIndex = 10,
                Size = UDim2.new(0, 6, 1, -14),
                Position = UDim2.fromOffset(8, 7),
                BackgroundColor3 = Color3.new(1, 1, 1),
                Parent = v197
            }, { Kit.corner(Theme.Radius.Pill), Kit.gradient(v.Song.Art[1], v.Song.Art[2] or v.Song.Art[1], 90) });
            Kit.text({
                Font = "BodyBold",
                Size = 15,
                Z = 10,
                Truncate = true,
                Wrap = false,
                Text = v.Song.Title,
                Dim = UDim2.new(1, -190, 0, 22),
                Pos = UDim2.fromOffset(24, 6),
                Parent = v197
            });
            local v198 = Timing.DifficultyName(v.Difficulty);
            local v199 = (v.Chair and (v.Chair.Short or "?") or "?") .. (v198 == "" and "" or " · " .. v198);
            local v200 = Kit.text({
                Size = 13,
                Color = "TextDim",
                Z = 10,
                Truncate = true,
                Wrap = false,
                Text = v199,
                Dim = UDim2.new(1, -190, 0, 20),
                Pos = UDim2.fromOffset(24, 28),
                Parent = v197
            });

            if v198 ~= "" and FireWord.Burns(v.Difficulty) then
                FireWord.Inline(v200, v199, v198, {
                    Tier = "Row"
                });
            end;

            Kit.text({
                Font = "Display",
                Size = 22,
                Color = "AccentBright",
                Z = 10,
                Text = v.Best.Grade or "-",
                Dim = UDim2.fromOffset(50, 56),
                Anchor = Vector2.new(1, 0),
                Pos = UDim2.new(1, -110, 0, 0),
                X = Enum.TextXAlignment.Center,
                Parent = v197
            });
            Kit.text({
                Font = "MonoBold",
                Size = 16,
                Color = "Accent",
                Z = 10,
                Text = string.format("%.2f%%", tonumber(v.Best.Accuracy) or 0),
                Dim = UDim2.fromOffset(90, 56),
                Anchor = Vector2.new(1, 0),
                Pos = UDim2.new(1, -14, 0, 0),
                X = Enum.TextXAlignment.Right,
                Parent = v197
            });
        end;

        u1.RefreshReplays();
        local v201 = Profile.Challenges or {};
        local v202 = Progression.DayKey();

        if v201.Day == v202 or v201.Day == v202 + 1 then
            v202 = v201.Day;
        end;

        local v203 = v201.Day ~= v202;
        local v204 = Progression.DailyChallenges(v202);
        local v205 = (v202 + 1) * 86400 - os.time();
        u32.dayLbl.Text = string.format("TODAY\'S CHALLENGES · NEW ONES IN %dH %02dM", math.max(0, v205) // 3600, math.max(0, v205) % 3600 // 60);

        for i, v in v204 do
            local v206 = u32.daily[i];

            if not v206 then
                break;
            end;

            local v207 = (v203 or not v201.Progress) and 0 or (v201.Progress[v.Stat] or 0);
            local v208 = not v203 and v201.Claimed and v201.Claimed[v.Id];
            v206.Title.Text = v.Text;
            Kit.tween(v206.Fill, Theme.Motion.Long, {
                Size = UDim2.fromScale(math.clamp(v207 / v.Goal, 0, 1), 1)
            });
            v206.Prog.Text = v208 and "Done! Reward paid." or string.format("%s / %s", Kit.Format.Number((math.min(v207, v.Goal))), Kit.Format.Number(v.Goal));
            Kit.setChip(v206.Reward, (v208 and "✓ " or "") .. "♪ " .. v.Reward, v208 and "Secondary" or "Gold", v208 and "Text" or "OnGold");
            Kit.paint(v206.Medal, "BackgroundColor3", v208 and "Secondary" or "Primary");
        end;

        local v209 = Profile.Weekly or {};
        local v210 = Progression.WeekKey();

        if v209.Week == v210 or v209.Week == v210 + 1 then
            v210 = v209.Week;
        end;

        local v211 = v209.Week ~= v210;
        local v212 = Progression.WeekEnds(v210) - os.time();
        local math_max_ret = math.max(0, v212);
        u32.weekLbl.Text = string.format("THIS WEEK\'S CHALLENGES · NEW ONES IN %dD %dH", math_max_ret // 86400, math_max_ret % 86400 // 3600);

        for i, v in Progression.WeeklyChallenges(v210) do
            local v213 = u32.weekly[i];

            if not v213 then
                break;
            end;

            local v214 = (v211 or not v209.Progress) and 0 or (v209.Progress[v.Stat] or 0);
            local v215 = not v211 and v209.Claimed and v209.Claimed[v.Id] == true;
            local v216 = not v215 and v.Goal <= v214;
            v213.Title.Text = v.Text;
            Kit.tween(v213.Fill, Theme.Motion.Long, {
                Size = UDim2.fromScale(math.clamp(v214 / v.Goal, 0, 1), 1)
            });
            v213.Prog.Text = v215 and "Claimed." or (v216 and "Done! Claim it." or string.format("%s / %s", Kit.Format.Number((math.min(v214, v.Goal))), Kit.Format.Number(v.Goal)));
            v213.Claim:SetAttribute("Challenge", v.Id);

            if not v213.Claim:GetAttribute("Pending") then
                local v217;

                if v215 then
                    v217 = "✓ Claimed";
                elseif v216 then
                    v217 = "Claim ♪ " .. v.Reward;
                else
                    v217 = "♪ " .. v.Reward;
                end;

                Kit.setButtonText(v213.Claim, v217);
                Kit.setStyle(v213.Claim, v216 and "Gold" or "Ghost");
                Kit.setEnabled(v213.Claim, v216);
            end;

            v213.Alert.Set(v216);
            Kit.paint(v213.Medal, "BackgroundColor3", v215 and "Secondary" or (v216 and "Gold" or "Primary"));
        end;
    end;

    local function layout() -- Line: 840
        -- upvalues: u33 (ref), Kit (copy), u32 (copy), u49 (copy), u52 (copy), u54 (copy), u56 (copy), u57 (copy)
        local v218 = u33.Body.AbsoluteSize.X / math.max(0.01, Kit.Scale) - 24;
        local math_floor_ret = math.floor((v218 + 12) / 192);
        local math_max_ret = math.max(2, math_floor_ret);
        u32.statsLayout.CellSize = UDim2.fromOffset(math.floor((v218 - (math_max_ret - 1) * 12) / math_max_ret), 96);

        for _, v in u32.masteryLayouts do
            local v219;

            if v218 < 560 then
                v219 = UDim2.new(1, -4, 0, 88);
            elseif v218 < 820 then
                v219 = UDim2.new(0.5, -6, 0, 88);
            else
                v219 = UDim2.new(0.3333333333333333, -8, 0, 88);
            end;

            v.CellSize = v219;
        end;

        local v220 = v218 < 336;
        local awLayout = u32.awLayout;
        local v221;

        if v218 < 700 then
            v221 = UDim2.new(1, -4, 0, v220 and 96 or 76);
        else
            v221 = UDim2.new(0.5, -6, 0, 76);
        end;

        awLayout.CellSize = v221;

        for _, v in u32.awRows do
            v.Text.Size = UDim2.new(1, -80, 0, v220 and 38 or 18);
            v.Text.TextWrapped = v220;
            local v222;

            if v220 then
                v222 = Enum.TextYAlignment.Top;
            else
                v222 = Enum.TextYAlignment.Center;
            end;

            v.Text.TextYAlignment = v222;
            v.Holder.Position = UDim2.fromOffset(68, v220 and 74 or 54);
            v.Prog.Position = UDim2.new(1, -12, 0, v220 and 69 or 49);
        end;

        local impLayout = u32.impLayout;
        local v223;

        if v218 < 620 then
            v223 = UDim2.new(1, -4, 0, 40);
        else
            v223 = UDim2.new(0.5, -6, 0, 40);
        end;

        impLayout.CellSize = v223;
        local v224 = v218 < 560;
        local v225 = v224 and 108 or 156;
        u49.Size = UDim2.new(1, 0, 0, v224 and 228 or 170);
        local v226;

        if v224 then
            v226 = UDim2.fromOffset(76, 76);
        else
            v226 = UDim2.fromOffset(112, 112);
        end;

        u52.Size = v226;
        local v227;

        if v224 then
            v227 = Vector2.zero;
        else
            v227 = Vector2.new(0, 0.5);
        end;

        u52.AnchorPoint = v227;
        local v228;

        if v224 then
            v228 = UDim2.fromOffset(16, 18);
        else
            v228 = UDim2.new(0, 24, 0.5, 0);
        end;

        u52.Position = v228;
        u32.rankName.Position = UDim2.fromOffset(v225, v224 and 16 or 20);
        local v229;

        if v224 then
            v229 = -v225 - 16;
        else
            v229 = -v225 - 210;
        end;

        u32.rankName.Size = UDim2.new(1, v229, 0, v224 and 40 or 44);
        u32.rankSub.Position = UDim2.fromOffset(v225, v224 and 58 or 66);
        u32.rankSub.Size = UDim2.new(1, -v225 - (v224 and 16 or 24), 0, v224 and 44 or 22);
        u32.rankSub.TextWrapped = v224;
        u54.Position = UDim2.fromOffset(v225, v224 and 108 or 100);
        local v230;

        if v224 then
            v230 = UDim2.new(1, -v225 - 16, 0, 14);
        else
            v230 = UDim2.new(0.6, -94, 0, 14);
        end;

        u54.Size = v230;
        u32.rankNext.Position = UDim2.fromOffset(v225, v224 and 128 or 122);
        u32.rankNext.Size = UDim2.new(1, -v225 - (v224 and 16 or 24), 0, v224 and 40 or 20);
        local cash = u32.cash;
        local v231;

        if v224 then
            v231 = Vector2.zero;
        else
            v231 = Vector2.new(1, 0);
        end;

        cash.AnchorPoint = v231;
        local cash2 = u32.cash;
        local v232;

        if v224 then
            v232 = UDim2.fromOffset(v225, 174);
        else
            v232 = UDim2.new(1, -24, 0, 22);
        end;

        cash2.Position = v232;
        local v233 = v224 and 136 or 204;
        u56.Size = UDim2.new(1, 0, 0, v224 and 250 or 200);
        local v234;

        if v224 then
            v234 = UDim2.fromOffset(112, 112);
        else
            v234 = UDim2.fromOffset(176, 176);
        end;

        u57.Size = v234;
        u32.favHead.Text = v224 and "FAVOURITE INSTRUMENT" or "YOUR FAVOURITE INSTRUMENT";
        u32.favHead.Position = UDim2.fromOffset(v233, 16);
        u32.favHead.Size = UDim2.new(1, -v233 - 16, 0, 20);
        u32.favName.Position = UDim2.fromOffset(v233, 38);
        u32.favName.Size = UDim2.new(1, -v233 - 16, 0, 34);
        u32.favChair.Position = UDim2.fromOffset(v233, 74);
        u32.favChair.Size = UDim2.new(1, -v233 - 16, 0, v224 and 40 or 22);
        u32.favChair.TextWrapped = v224;
        local v235 = v224 and 120 or 104;
        u32.favBar.Position = UDim2.fromOffset(v233, v235);
        u32.favBar.Size = UDim2.new(1, -v233 - 16, 0, 10);
        u32.favXP.Position = UDim2.fromOffset(v233, v235 + 14);
        u32.favXP.Size = UDim2.new(1, -v233 - 16, 0, 18);
        local favFinish = u32.favFinish;
        local v236;

        if v224 then
            v236 = UDim2.fromOffset(12, 160);
        else
            v236 = UDim2.fromOffset(v233, 150);
        end;

        favFinish.Position = v236;
        local favFinish2 = u32.favFinish;
        local v237;

        if v224 then
            v237 = UDim2.new(1, -24, 0, 22);
        else
            v237 = UDim2.new(1, -v233 - 232, 0, 22);
        end;

        favFinish2.Size = v237;

        for _, v in { u32.daily, u32.weekly } do
            for _, v2 in v do
                local v238 = v2.Claim ~= nil;
                local v239 = v224 and -100 or -(v238 and 290 or 230);
                v2.Card.Size = UDim2.new(1, 0, 0, v224 and (v238 and 172 or 152) or 96);
                local Medal = v2.Medal;
                local v240;

                if v224 then
                    v240 = UDim2.fromOffset(40, 44);
                else
                    v240 = UDim2.new(0, 40, 0.5, 0);
                end;

                Medal.Position = v240;
                v2.Title.Size = UDim2.new(1, v239, 0, v224 and 48 or 24);
                v2.Title.TextWrapped = v224;
                v2.Holder.Position = UDim2.fromOffset(84, v224 and 70 or 50);
                v2.Holder.Size = UDim2.new(1, v239, 0, 10);
                v2.Prog.Position = UDim2.fromOffset(84, v224 and 84 or 64);
                v2.Prog.Size = UDim2.new(1, v239, 0, 18);
                local v241 = v2.Claim or v2.Reward;
                local v242;

                if v224 then
                    v242 = Vector2.new(1, 1);
                else
                    v242 = Vector2.new(1, 0.5);
                end;

                v241.AnchorPoint = v242;
                local v243;

                if v224 then
                    v243 = UDim2.new(1, -16, 1, -12);
                else
                    v243 = UDim2.new(1, v238 and -16 or -18, 0.5, 0);
                end;

                v241.Position = v243;
            end;
        end;
    end;

    Kit.scaleDown(u32.rankName, 20);
    Kit.scaleDown(u32.favName, 18);
    u33.Body:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout);
    layout();
    State.ProfileChanged:Connect(function() -- Line: 924
        -- upvalues: u33 (ref), u1 (ref)
        if u33.IsOpen() then
            u1.Refresh();
        end;
    end);

    if State.PassesChanged then
        State.PassesChanged:Connect(function() -- Line: 930
            -- upvalues: u33 (ref), u1 (ref)
            if u33.IsOpen() then
                u1.Refresh();
            end;
        end);
    end;

    u1.Window = u33;
    u33.SetTab("Overview");
end;

return u1;