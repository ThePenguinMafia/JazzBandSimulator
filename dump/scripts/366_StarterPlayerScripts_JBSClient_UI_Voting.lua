-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local Songs = require(Shared.Songs);
local Chairs = require(Shared.Chairs);
local Instruments = require(Shared.Instruments);
local Config = require(Shared.Config);
local Timing = require(Shared.Timing);
local Countdown = require(Shared.Countdown);
local SoloTakeover = require(Shared.SoloTakeover);
local SoloCast = require(Shared.SoloCast);
local FireWord = require(script.Parent:WaitForChild("FireWord"));
local Festive = require(script.Parent:WaitForChild("Festive"));
local Season = require(Shared.Season);
local u1 = {};

function u1.Start(u2, u3) -- Line: 26
    -- upvalues: Season (copy), Config (copy), Festive (copy), Songs (copy), u1 (copy), SoloCast (copy), Chairs (copy), Instruments (copy), SoloTakeover (copy), FireWord (copy), Timing (copy), Countdown (copy), RunService (copy), Shared (copy)
    local Kit = u2.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local State = u3.State;
    local Overlay = u2.Layers.Overlay;
    local u4 = {};
    local TextService = game:GetService("TextService");
    u4.ROW_MAX = 320;
    u4.COL_MAX = 560;
    u4.CARD = { {
            Min = 190,
            Pad = 14,
            Gap = 8,
            Label = 16,
            Star = 20,
            One = { 26, 24, 22, 20 },
            Wrap = { 22, 20, 18, 17, 16 }
        }, {
            Min = 150,
            Pad = 10,
            Gap = 6,
            Label = 15,
            Star = 17,
            One = { 20, 19, 18 },
            Wrap = { 18, 17, 16 }
        }, {
            Min = 112,
            Pad = 8,
            Gap = 4,
            Label = 14,
            Star = 15,
            One = { 17, 16, 15 },
            Wrap = { 17, 16, 15 }
        } };
    u4.STARS = 5;
    u4.MINE = "✓ Your vote";
    local u5 = Kit.panel({
        Name = "Vote",
        Deco = true,
        Z = 20,
        Transparency = 0.04,
        Anchor = Vector2.new(0.5, 1),
        Pos = UDim2.new(0.5, 0, 1, -14),
        Size = UDim2.fromOffset(1160, 300),
        Parent = Overlay
    });
    u5.Active = true;
    u5.Visible = false;
    u5.SelectionGroup = true;
    local u6 = new("UIScale", {
        Parent = u5
    });
    local u7 = new("Frame", {
        Name = "Head",
        BackgroundTransparency = 1,
        ZIndex = 21,
        Position = UDim2.fromOffset(34, 12),
        Size = UDim2.new(1, -68, 0, 52),
        Parent = u5
    });
    u4.voteTitle = Kit.text({
        Name = "Title",
        Text = "VOTE FOR THE NEXT SONG",
        Font = "Display",
        Size = 24,
        Color = "Accent",
        Z = 21,
        Scaled = true,
        MinSize = 14,
        Dim = UDim2.new(1, -198, 0, 28),
        Parent = u7
    });
    u4.voteInfo = Kit.text({
        Name = "Info",
        Text = "",
        Size = 15,
        Color = "TextDim",
        Z = 21,
        Dim = UDim2.new(1, -198, 0, 20),
        Pos = UDim2.fromOffset(0, 31),
        Parent = u7
    });
    u4.voteInfo.TextYAlignment = Enum.TextYAlignment.Top;
    local u8 = new("Frame", {
        Name = "Right",
        BackgroundTransparency = 1,
        ZIndex = 21,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        Size = UDim2.new(0, 190, 1, 0),
        Parent = u7
    }, { Kit.list(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center) });
    u4.timer = Kit.chip("0:00", "PanelHi", {
        Height = 40,
        TextSize = 18,
        TextToken = "AccentBright",
        Order = 1,
        Z = 21,
        Parent = u8
    });
    local v9 = Kit.button({
        Text = "Hide",
        Style = "Ghost",
        Order = 2,
        TextSize = 16,
        Z = 21,
        Size = UDim2.fromOffset(84, 48),
        Parent = u8
    });
    local u10 = new("Frame", {
        Name = "Cards",
        BackgroundTransparency = 1,
        ZIndex = 21,
        Position = UDim2.fromOffset(32, 74),
        Size = UDim2.new(1, -64, 0, 200),
        Parent = u5
    });
    u4.cardsScroll = Kit.scroll({
        Name = "CardsScroll",
        Kind = "List",
        AutoCanvas = Enum.AutomaticSize.None,
        Parent = u5
    });
    u4.cardsScroll.ZIndex = 21;
    u4.cardsScroll.ScrollBarThickness = 4;
    u4.cardsScroll.Visible = false;
    local u11 = Kit.button({
        Name = "VotePill",
        Text = "Vote",
        Glyph = "ballot",
        Style = "Gold",
        Z = 20,
        Anchor = Vector2.new(0.5, 1),
        Pos = UDim2.new(0.5, 0, 1, -14),
        Size = UDim2.fromOffset(220, 56),
        Parent = Overlay
    });
    u11.Visible = false;
    u4.hidden = false;
    u4.cards = {};
    u4.list = {};
    local u12 = {};

    function u4.measure(u13, u14, u15, u16) -- Line: 100
        -- upvalues: Kit (copy), u12 (copy), Theme (copy), TextService (copy)
        local math_max_ret = math.max(Kit.Scale or 1, 0.01);
        local v17 = u13 .. "|" .. u14 .. "|" .. u15 .. "|" .. (u16 or 0) .. "|" .. math_max_ret;
        local v18 = u12[v17];

        if v18 then
            return v18;
        end;

        local success, result = pcall(function() -- Line: 107
            -- upvalues: u13 (copy), Theme (ref), u14 (copy), u15 (copy), math_max_ret (copy), u16 (copy), TextService (ref)
            local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
            GetTextBoundsParams.Text = u13;
            GetTextBoundsParams.Font = Theme.Font[u14];
            GetTextBoundsParams.Size = u15 * math_max_ret;
            GetTextBoundsParams.Width = not u16 and 100000 or u16 * math_max_ret;

            return TextService:GetTextBoundsAsync(GetTextBoundsParams) / math_max_ret;
        end);

        if not success or typeof(result) ~= "Vector2" then
            local v19 = #u13 * u15 * 0.62;

            if u16 then
                local Vector2_new = Vector2.new;
                local math_min_ret = math.min(v19, u16);
                local v20 = v19 / math.max(u16, 1);
                result = Vector2_new(math_min_ret, u15 * math.ceil(v20));
            else
                result = Vector2.new(v19, u15);
            end;
        end;

        u12[v17] = result;

        return result;
    end;

    function u4.eff(p21, p22) -- Line: 127
        -- upvalues: Kit (copy)
        local MinText = Kit.MinText;

        if p22 and Kit.BODY_FROM <= p21 then
            MinText = math.max(MinText, Kit.MinBody);
        end;

        local math_max_ret = math.max(p21, MinText);

        return math.min(100, math_max_ret);
    end;

    function u4.addStars(p23, p24) -- Line: 137
        -- upvalues: u4 (copy), new (copy), Kit (copy)
        local v25 = (tonumber(p23.Song.Difficulty) or 3) + 0.5;
        local math_floor_ret = math.floor(v25);
        local math_clamp_ret = math.clamp(math_floor_ret, 1, u4.STARS);
        p23.Diff = new("Frame", {
            Name = "Difficulty",
            BackgroundTransparency = 1,
            ZIndex = 23,
            AnchorPoint = Vector2.new(0, 1),
            Parent = p24
        });
        p23.DiffList = Kit.list(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center);
        p23.DiffList.Parent = p23.Diff;
        p23.DiffLabel = Kit.text({
            Name = "Label",
            Text = "Difficulty:",
            Size = 15,
            Color = "TextDim",
            Order = 1,
            Z = 23,
            Wrap = false,
            Dim = UDim2.fromOffset(0, 20),
            Auto = Enum.AutomaticSize.X,
            Parent = p23.Diff
        });
        p23.Stars = new("Frame", {
            Name = "Stars",
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            ZIndex = 23,
            Size = UDim2.fromOffset(0, 20),
            AutomaticSize = Enum.AutomaticSize.X,
            Parent = p23.Diff
        }, { Kit.list(Enum.FillDirection.Horizontal, 0, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center) });
        p23.Filled = Kit.text({
            Name = "Filled",
            Font = "BodyBold",
            Size = 17,
            Color = "AccentBright",
            Order = 1,
            Z = 23,
            Wrap = false,
            Text = string.rep("★", math_clamp_ret),
            Dim = UDim2.new(0, 0, 1, 0),
            Auto = Enum.AutomaticSize.X,
            Parent = p23.Stars
        });
        p23.Grey = Kit.text({
            Name = "Grey",
            Font = "BodyBold",
            Size = 17,
            Color = "TextDim",
            Order = 2,
            Z = 23,
            Wrap = false,
            Text = string.rep("★", u4.STARS - math_clamp_ret),
            Dim = UDim2.new(0, 0, 1, 0),
            Auto = Enum.AutomaticSize.X,
            Parent = p23.Stars
        });
        p23.Grey.TextTransparency = 0.65;
        p23.Grey.Visible = math_clamp_ret < u4.STARS;
    end;

    u4.XMAS_INSET = 2;

    function u4.addXmas(p26, p27) -- Line: 162
        -- upvalues: Season (ref), Config (ref), Kit (copy), Theme (copy), new (copy), u4 (copy), Festive (ref)
        if not Season.XmasSong(p26.Song) then
            return;
        end;

        local v28 = tonumber(Config.Rewards.XmasBonus) or 0;

        if v28 > 0 then
            local math_floor_ret = math.floor(v28 * 100 + 0.5);
            local string_format_ret = string.format("+%d%% Jazz Cash", math_floor_ret);
            local string_format_ret2 = string.format("♪ +%d%%", math_floor_ret);
            p26.TagLong = string_format_ret;
            p26.TagShort = string_format_ret2;
            p26.Tag = Kit.text({
                Name = "XmasBonus",
                Font = "BodyBold",
                Size = 14,
                Color = "AccentBright",
                Z = 23,
                Wrap = false,
                Text = p26.TagLong,
                Anchor = Vector2.new(0.5, 1),
                X = Enum.TextXAlignment.Center,
                Parent = p27
            });
            p26.Tag.AutoLocalize = false;
        end;

        local Medium = Theme.Radius.Medium;
        p26.XmasBorder = new("Frame", {
            Name = "XmasBorder",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Active = false,
            ZIndex = 23,
            Position = UDim2.fromOffset(u4.XMAS_INSET, u4.XMAS_INSET),
            Size = UDim2.new(1, -2 * u4.XMAS_INSET, 1, -2 * u4.XMAS_INSET),
            Parent = p27
        }, { Kit.corner(UDim.new(Medium.Scale, (math.max(0, Medium.Offset - u4.XMAS_INSET)))), new("UIStroke", {
                Thickness = 2,
                Color = Festive.IceBlue,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            }) });
        p26.Flake = Festive.snowflake(p27, 16, 25);
    end;

    local function buildCards(p29) -- Line: 183
        -- upvalues: u4 (copy), u10 (copy), Songs (ref), new (copy), Kit (copy), Theme (copy), State (copy), u3 (copy), u2 (copy)
        for _, v in u4.cards do
            v.Root:Destroy();
        end;

        u4.cards = {};
        u4.list = {};
        u4.ballotKey = nil;

        if not p29 then
            return;
        end;

        u10.Visible = false;
        local v30 = {};

        for i, v in p29.Options do
            local v31 = Songs.ById[v.SongId];

            if v31 then
                table.insert(v30, v.SongId);
                local v32 = new("TextButton", {
                    Text = "",
                    AutoButtonColor = false,
                    BorderSizePixel = 0,
                    ZIndex = 22,
                    Selectable = true,
                    Name = "Option" .. i,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.fromOffset(260, 200),
                    LayoutOrder = i,
                    SelectionImageObject = Kit.SelectionRing,
                    Paint = {
                        BackgroundColor3 = "PanelLift"
                    },
                    Parent = u10
                }, { Kit.corner(Theme.Radius.Medium), Kit.stroke("StrokeSoft", 1.5, 0.3) });
                local u33 = new("UIScale", {
                    Parent = v32
                });
                local v34 = {
                    Root = v32,
                    Scale = u33,
                    Song = v31,
                    Title = Kit.text({
                        Name = "SongTitle",
                        Font = "Display",
                        Size = 22,
                        Z = 23,
                        Wrap = false,
                        Text = v31.Title,
                        X = Enum.TextXAlignment.Center,
                        Parent = v32
                    })
                };
                v34.Title.AutoLocalize = false;
                u4.addStars(v34, v32);
                u4.addXmas(v34, v32);
                v34.Bar = new("Frame", {
                    Name = "Bar",
                    BorderSizePixel = 0,
                    ZIndex = 23,
                    AnchorPoint = Vector2.new(0, 1),
                    Paint = {
                        BackgroundColor3 = "PanelHi"
                    },
                    Parent = v32
                }, { Kit.corner(Theme.Radius.Pill) });
                v34.Fill = new("Frame", {
                    BorderSizePixel = 0,
                    ZIndex = 24,
                    Size = UDim2.fromScale(0, 1),
                    Paint = {
                        BackgroundColor3 = "Accent"
                    },
                    Parent = v34.Bar
                }, { Kit.corner(Theme.Radius.Pill) });
                v34.Count = Kit.text({
                    Name = "Count",
                    Text = "0 votes",
                    Font = "MonoBold",
                    Size = 14,
                    Color = "Accent",
                    Z = 23,
                    Wrap = false,
                    Anchor = Vector2.new(1, 1),
                    X = Enum.TextXAlignment.Right,
                    Parent = v32
                });
                v34.Mine = Kit.text({
                    Name = "Mine",
                    Font = "BodyBold",
                    Size = 14,
                    Color = "AccentBright",
                    Z = 23,
                    Wrap = false,
                    Text = u4.MINE,
                    Anchor = Vector2.new(0, 1),
                    Parent = v32
                });
                v34.Mine.Visible = false;
                v32.MouseEnter:Connect(function() -- Line: 218
                    -- upvalues: Kit (ref), u33 (copy), Theme (ref)
                    Kit.tween(u33, Theme.Motion.Hover, {
                        Scale = 1.03
                    });
                end);
                v32.MouseLeave:Connect(function() -- Line: 221
                    -- upvalues: Kit (ref), u33 (copy), Theme (ref)
                    Kit.tween(u33, Theme.Motion.Hover, {
                        Scale = 1
                    });
                end);
                v32.SelectionGained:Connect(function() -- Line: 224
                    -- upvalues: Kit (ref), u33 (copy), Theme (ref)
                    Kit.tween(u33, Theme.Motion.Hover, {
                        Scale = 1.03
                    });
                end);
                v32.SelectionLost:Connect(function() -- Line: 227
                    -- upvalues: Kit (ref), u33 (copy), Theme (ref)
                    Kit.tween(u33, Theme.Motion.Hover, {
                        Scale = 1
                    });
                end);
                v32.Activated:Connect(function() -- Line: 230
                    -- upvalues: State (ref), i (copy), Kit (ref), u33 (copy), Theme (ref), u3 (ref), u2 (ref)
                    if State.MyVote() == i then
                        return;
                    end;

                    Kit.sound("Vote");
                    u33.Scale = 0.95;
                    Kit.tween(u33, Theme.Motion.Short, {
                        Scale = 1.03
                    }, Theme.Motion.EaseBack);
                    local v35 = u3.Actions.Call("Vote", {
                        index = i
                    });

                    if not v35.ok and v35.err then
                        u2.Toast(v35.err, "Error");
                    end;
                end);
                u4.cards[i] = v34;
                table.insert(u4.list, v34);

                if not Kit.Reduced() then
                    u33.Scale = 0.8;
                    v34.Pop = true;
                end;
            end;
        end;

        u4.ballotKey = table.concat(v30, ",");
    end;

    function u4.lineH(p36, p37) -- Line: 258
        -- upvalues: u4 (copy)
        local Y = u4.measure("Hg", p36, p37).Y;

        return math.ceil(Y);
    end;

    function u4.titleLines(p38, p39, p40) -- Line: 264
        -- upvalues: u4 (copy)
        local v41 = u4.eff(p39);
        local v42 = u4.measure(p38, "Display", v41);

        if v42.X <= p40 - 2 then
            return 1, v42.Y;
        end;

        local v43 = u4.measure(p38, "Display", v41, p40 - 2);
        local v44 = v43.Y / u4.lineH("Display", v41) - 0.05;
        local math_ceil_ret = math.ceil(v44);
        local math_max_ret = math.max(2, math_ceil_ret);

        for i in string.gmatch(p38, "%S+") do
            if u4.measure(i, "Display", v41).X > p40 - 2 then
                math_max_ret = math.max(math_max_ret, 3);
            end;
        end;

        return math_max_ret, v43.Y;
    end;

    function u4.planCard(p45, p46) -- Line: 279
        -- upvalues: u4 (copy), Kit (copy)
        local v47 = u4.CARD[p46.Size];
        local v48 = {
            S = v47,
            TW = p46.W - 2 * v47.Pad
        };
        local Title = p45.Song.Title;
        local v49 = p46.TitleCap or v47.One[1];

        for i, v in { v47.One, v47.Wrap } do
            local v50 = i;

            for _, v2 in v do
                if not (v48.TitleDesign or (v2 > v49 or u4.titleLines(Title, v2, v48.TW) > v50)) then
                    v48.TitleDesign = v2;
                end;
            end;
        end;

        v48.TitleDesign = v48.TitleDesign or math.min(v47.Wrap[#v47.Wrap], v49);
        local v51, v52 = u4.titleLines(Title, v48.TitleDesign, v48.TW);
        v48.TitleLines = v51;
        local v53 = v51 * u4.eff(v48.TitleDesign);
        local math_ceil_ret = math.ceil(v52);
        v48.TitleH = math.max(v53, math_ceil_ret) + 5;
        local v54 = u4.measure("Difficulty:", "Body", u4.eff(v47.Label, true));
        local v55 = u4.measure(string.rep("★", u4.STARS), "BodyBold", u4.eff(v47.Star, true));
        v48.Inline = v54.X + 6 + v55.X + 4 <= v48.TW;
        v48.LabelH = math.ceil(v54.Y) + 2;
        v48.StarH = math.ceil(v55.Y) + 2;
        local v56;

        if v48.Inline then
            v56 = math.max(v48.LabelH, v48.StarH);
        else
            v56 = v48.LabelH + v48.StarH;
        end;

        v48.DiffH = v56;
        local v57 = u4.eff(14);
        local v58 = u4.lineH("MonoBold", v57) + 2;
        v48.CountH = math.max(18, v58);
        local TW = v48.TW;
        local X = u4.measure("20 votes", "MonoBold", v57).X;
        local v59 = math.ceil(X) + 6;
        v48.CountW = math.min(TW, v59);
        v48.MineShort = u4.measure(u4.MINE, "BodyBold", v57).X + 8 + v48.CountW > v48.TW;
        v48.CountY = v47.Pad + 6 + 4;
        v48.DiffY = v48.CountY + v48.CountH + v47.Gap;

        if p45.Tag then
            local v60 = u4.eff(14);
            local v61;

            if u4.measure(p45.TagLong, "BodyBold", v60).X <= v48.TW - 2 then
                v61 = p45.TagLong;
            else
                v61 = p45.TagShort;
            end;

            v48.TagText = v61;
            local v62 = u4.lineH("BodyBold", v60) + 2;
            v48.TagH = math.max(18, v62);
            v48.TagY = v48.DiffY + v48.DiffH + v47.Gap;
            v48.BelowH = v48.TagY + v48.TagH + 2;
        else
            v48.BelowH = v48.DiffY + v48.DiffH + 2;
        end;

        v48.H = math.max(v47.Pad + v48.TitleH + v48.BelowH, Kit.MinTouch or 0);

        return v48;
    end;

    function u4.applyCard(p63, p64, p65, p66) -- Line: 330
        -- upvalues: Kit (copy), u4 (copy)
        local S = p64.S;
        p63.Root.Size = UDim2.fromOffset(p65.W, p66);
        p63.Title.Position = UDim2.fromOffset(S.Pad, S.Pad);
        p63.Title.Size = UDim2.fromOffset(p64.TW, p66 - S.Pad - p64.BelowH);
        p63.Title.TextWrapped = p64.TitleLines > 1;
        Kit.minText(p63.Title, p64.TitleDesign);
        p63.Diff.Position = UDim2.new(0, S.Pad, 1, -p64.DiffY);
        p63.Diff.Size = UDim2.fromOffset(p64.TW, p64.DiffH);
        local v67;

        if p64.Inline then
            v67 = Enum.FillDirection.Horizontal;
        else
            v67 = Enum.FillDirection.Vertical;
        end;

        p63.DiffList.FillDirection = v67;
        p63.DiffList.Padding = UDim.new(0, p64.Inline and 6 or 0);
        p63.DiffLabel.Size = UDim2.fromOffset(0, p64.LabelH);
        p63.Stars.Size = UDim2.fromOffset(0, p64.StarH);
        Kit.minText(p63.DiffLabel, S.Label);
        Kit.minText(p63.Filled, S.Star);
        Kit.minText(p63.Grey, S.Star);
        p63.Bar.Position = UDim2.new(0, S.Pad, 1, -S.Pad);
        p63.Bar.Size = UDim2.fromOffset(p64.TW, 6);
        p63.Count.Position = UDim2.new(1, -S.Pad, 1, -p64.CountY);
        p63.Count.Size = UDim2.fromOffset(p64.CountW, p64.CountH);
        p63.Mine.Text = p64.MineShort and "✓" or u4.MINE;
        p63.Mine.Position = UDim2.new(0, S.Pad, 1, -p64.CountY);
        p63.Mine.Size = UDim2.fromOffset(math.max(0, p64.TW - p64.CountW - 4), p64.CountH);

        if p63.Tag then
            p63.Tag.Text = p64.TagText;
            p63.Tag.Position = UDim2.new(0.5, 0, 1, -p64.TagY);
            p63.Tag.Size = UDim2.fromOffset(p64.TW, p64.TagH);
            Kit.minText(p63.Tag, 14);
        end;

        if p63.Flake then
            local math_max_ret = math.max(16, 2 * S.Pad - 2);
            p63.Flake.Size = UDim2.fromOffset(math_max_ret, math_max_ret);
            p63.Flake.Visible = not u4.scrollCards;
        end;
    end;

    function u4.btnH() -- Line: 377
        -- upvalues: Kit (copy)
        return math.max(48, Kit.MinTouch or 0);
    end;

    function u4.headSpec(p68) -- Line: 380
        -- upvalues: u4 (copy)
        local v69 = u4.btnH();

        if p68 == "Narrow" then
            return math.max(60, v69) + 46 + 12;
        end;

        if p68 == "Slim" or p68 == "Tiny" then
            return 8 + v69 + 12;
        end;

        return math.max(52, v69) + 12 + 12;
    end;

    function u4.layoutHead(p70) -- Line: 389
        -- upvalues: u4 (copy), u5 (copy), Kit (copy), u7 (copy), u8 (copy)
        local v71 = u4.btnH();
        local v72 = u5.Size.X.Offset - 68 - (p70 == "Narrow" and 0 or 198);
        local v73;

        if p70 == "Tiny" then
            v73 = false;
        else
            v73 = u4.measure("VOTE FOR THE NEXT SONG", "Display", (math.max(14, Kit.MinText or 12))).X <= v72 - 2;
        end;

        u4.voteTitle.Text = v73 and "VOTE FOR THE NEXT SONG" or "VOTE NOW";

        if p70 == "Narrow" then
            local math_max_ret = math.max(60, v71);
            u7.Position = UDim2.fromOffset(34, 12);
            u7.Size = UDim2.new(1, -68, 0, math_max_ret + 34);
            u4.voteTitle.Size = UDim2.new(1, 0, 0, 28);
            u4.voteTitle.Position = UDim2.fromOffset(0, 0);
            u4.voteInfo.Visible = true;
            u4.voteInfo.Position = UDim2.fromOffset(0, 36);
            u4.voteInfo.Size = UDim2.new(1, -198, 0, math_max_ret - 2);
            u4.voteInfo.TextWrapped = true;
            u8.Position = UDim2.new(1, 0, 0, 34);
            u8.Size = UDim2.new(0, 190, 0, math_max_ret);

            return u4.headSpec(p70);
        end;

        local v74 = p70 == "Slim" and true or p70 == "Tiny";

        if not v74 then
            v71 = math.max(52, v71);
        end;

        u7.Position = UDim2.fromOffset(34, v74 and 8 or 12);
        u7.Size = UDim2.new(1, -68, 0, v71);
        u4.voteTitle.Size = UDim2.new(1, -198, 0, 28);
        u4.voteTitle.Position = UDim2.fromOffset(0, not v74 and 0 or math.floor((v71 - 28) / 2));
        u4.voteInfo.Visible = not v74;
        u4.voteInfo.Position = UDim2.fromOffset(0, 31);
        u4.voteInfo.Size = UDim2.new(1, -198, 0, (math.max(20, v71 - 31)));
        u4.voteInfo.TextWrapped = true;
        u8.Position = UDim2.fromScale(1, 0);
        u8.Size = UDim2.new(0, 190, 1, 0);

        return u4.headSpec(p70);
    end;

    function u4.candidates(p75, u76, u77) -- Line: 429
        -- upvalues: u4 (copy)
        local u78 = {};

        local function add(p79, p80) -- Line: 431
            -- upvalues: u76 (copy), u4 (ref), u77 (copy), u78 (copy)
            local math_floor_ret = math.floor((u76 - (p79 - 1) * 12) / p79);

            if p79 == 1 or u4.CARD[u77].Min <= math_floor_ret then
                local v81 = {
                    Cols = p79,
                    W = math.min(math_floor_ret, p80),
                    Size = u77
                };
                table.insert(u78, v81);
            end;
        end;

        if p75 > 1 then
            add(p75, u4.ROW_MAX);
        end;

        if p75 > 2 and p75 % 2 == 0 then
            local COL_MAX = u4.COL_MAX;
            local math_floor_ret = math.floor((u76 - 12) / 2);

            if u4.CARD[u77].Min <= math_floor_ret then
                local v82 = {
                    Cols = 2,
                    W = math.min(math_floor_ret, COL_MAX),
                    Size = u77
                };
                table.insert(u78, v82);
            end;
        end;

        local v83;

        if p75 == 1 then
            v83 = u4.ROW_MAX;
        else
            v83 = u4.COL_MAX;
        end;

        local math_floor_ret = math.floor((u76 - 0) / 1);
        local v84 = {
            Cols = 1,
            W = math.min(math_floor_ret, v83),
            Size = u77
        };
        table.insert(u78, v84);

        if p75 > 2 and p75 % 2 == 1 then
            local COL_MAX = u4.COL_MAX;
            local math_floor_ret2 = math.floor((u76 - 12) / 2);

            if u4.CARD[u77].Min <= math_floor_ret2 then
                local v85 = {
                    Cols = 2,
                    W = math.min(math_floor_ret2, COL_MAX),
                    Size = u77
                };
                table.insert(u78, v85);
            end;
        end;

        return u78;
    end;

    function u4.rank(p86) -- Line: 451
        -- upvalues: u4 (copy)
        return p86.W < u4.CARD[2].Min and 2 or 1;
    end;

    local function layoutVote(p87, p88) -- Line: 455
        -- upvalues: u4 (copy), Kit (copy), Overlay (copy), u2 (copy), State (copy), u3 (copy), u5 (copy), u11 (copy), Theme (copy), u6 (copy), u10 (copy)
        local list = u4.list;
        local v89 = #list;

        if v89 == 0 then
            return;
        end;

        local Base = Kit.Base;
        local v90 = Kit.touchZone(Overlay);
        local v91 = Kit.touchSpan(v90);
        local v92 = {};
        local v93 = Kit.DockSpace or 0;

        if v90 and 64 + 2 * u4.CARD[2].Min + 12 <= v91 then
            local v94 = {
                Bottom = 14 + v93,
                FullW = math.min(1160, Base.X - 24, v91)
            };
            table.insert(v92, v94);
        end;

        local v95 = {};
        local v96 = not v90 and 0 or math.ceil(v90.Top);
        v95.Bottom = math.max(14 + v93, v96);
        v95.FullW = math.min(1160, Base.X - 24);
        table.insert(v92, v95);

        for _, v in v92 do
            v.CapH = Base.Y - v.Bottom - Kit.TopInset - 6;
        end;

        local v97;

        if u2.Ftue == nil then
            v97 = true;
        else
            v97 = u2.Ftue.Saved("Vote");

            if not v97 then
                if State.MyVote() == nil then
                    if u3.Settings == nil then
                        v97 = false;
                    else
                        v97 = u3.Settings.Get().Hints == false;
                    end;
                else
                    v97 = true;
                end;
            end;
        end;

        local v98 = v97 and 0 or (Base.Y < 520 and 44 or 52) + 12;
        local v99 = v97 and 0 or 30;
        local v100 = Kit.Narrow and { "Narrow" } or { "Full", "Slim" };
        local v101 = Kit.Narrow and { "Narrow", "Tiny" } or { "Slim", "Tiny" };
        local v102 = {};
        local v103 = nil;
        local v104 = nil;

        for i = 1, v98 > 0 and 3 or 1 do
            local v105 = i;

            for i2 = 1, #u4.CARD do
                local v106;

                if i2 == #u4.CARD then
                    v106 = v101;
                else
                    v106 = v100;
                end;

                local v107 = i2;

                for _, v in v106 do
                    table.insert(v102, {
                        Pass = v105,
                        Size = v107,
                        Head = v
                    });
                end;
            end;
        end;

        for _, v in v102 do
            local Head = v.Head;
            local v108 = u4.headSpec(Head);
            local v109 = v;

            for _, v2 in v92 do
                local v110;

                if v109.Pass == 1 then
                    v110 = v2.CapH - v98;
                elseif v109.Pass == 2 then
                    v110 = v2.CapH - v99;
                else
                    v110 = v2.CapH;
                end;

                local v111 = v2;

                for _, v3 in u4.candidates(v89, v2.FullW - 64, v109.Size) do
                    local v112 = u4.CARD[v3.Size].One[1];
                    local v113 = v3;
                    local v114 = v113;
                    local v115 = v113;
                    v113 = v114;
                    v115 = v114;
                    local v116 = {};
                    local v117 = 0;

                    for i, v4 in list do
                        v116[i] = u4.planCard(v4, v114);
                        v112 = math.min(v112, v116[i].TitleDesign);
                    end;

                    local v118 = false;

                    for _, v4 in v116 do
                        v118 = v118 or v4.TitleDesign ~= v112;
                    end;

                    if v118 then
                        v114 = table.clone(v113);
                        v114.TitleCap = v112;

                        for i, v4 in list do
                            if v116[i].TitleDesign ~= v112 then
                                v116[i] = u4.planCard(v4, v114);
                            end;
                        end;
                    end;

                    for _, v4 in v116 do
                        v117 = math.max(v117, v4.H);
                    end;

                    if p87 ~= u4.layoutToken then
                        return;
                    end;

                    local math_ceil_ret = math.ceil(v89 / v114.Cols);
                    local v119 = v108 + math_ceil_ret * v117 + (math_ceil_ret - 1) * 12 + 16;
                    local v120 = {
                        C = v114,
                        Plans = v116,
                        CH = v117,
                        Head = Head,
                        HeadH = v108,
                        Rows = math_ceil_ret,
                        H = v119,
                        Place = v111,
                        Rank = u4.rank(v114)
                    };

                    if v119 <= v110 then
                        if not v103 or v120.Rank < v103.Rank then
                            v103 = v120;
                        end;

                        break;
                    end;

                    if not v104 or v119 / v111.CapH < v104.H / v104.Place.CapH then
                        v104 = v120;
                    end;
                end;
            end;

            if v103 then
                break;
            end;
        end;

        local v121 = v103 or v104;

        if p88 and (u4.voteLayout and (v121.C.Size ~= u4.voteLayout.Size or v121.C.Cols ~= u4.voteLayout.Cols)) then
            return;
        end;

        local H = v121.H;
        u4.voteBottom = v121.Place.Bottom;
        local CapH = v121.Place.CapH;
        local FullW = v121.Place.FullW;
        local v122 = CapH >= H and 1 or CapH / H;
        local v123 = u4.eff(14);
        local v124 = 12 / (math.max(v123, 1) * math.max(Kit.Scale or 1, 0.01));
        local v125;

        if v122 < 1 then
            v125 = v122 < v124;
        else
            v125 = false;
        end;

        u4.scrollCards = v125;
        u4.fitScale = u4.scrollCards and 1 or v122;
        local C = v121.C;
        local Cols = C.Cols;
        local v126 = Cols * C.W + (Cols - 1) * 12;
        local math_min_ret = math.min(FullW, 560);
        local math_max_ret = math.max(math_min_ret, v126 + 64);
        local math_min_ret2 = math.min(math_max_ret, FullW);
        local v127;

        if u4.scrollCards then
            v127 = CapH;
        else
            v127 = H;
        end;

        u5.Size = UDim2.fromOffset(math_min_ret2, v127);
        local UDim2_new = UDim2.new;
        local v128;

        if v90 and v91 < 236 then
            local math_ceil_ret = math.ceil(v90.Top);
            v128 = math.max(14 + v93, math_ceil_ret);
        else
            v128 = 14 + v93;
        end;

        u11.Position = UDim2_new(0.5, 0, 1, -v128);

        if u5.Visible then
            Kit.tween(u5, Theme.Motion.Short, {
                Position = UDim2.new(0.5, 0, 1, -u4.voteBottom)
            });
            Kit.tween(u6, Theme.Motion.Short, {
                Scale = u4.fitScale
            });
        else
            u5.Position = UDim2.new(0.5, 0, 1, -u4.voteBottom);
        end;

        u4.layoutHead(v121.Head);
        local v129 = v121.Rows * v121.CH + (v121.Rows - 1) * 12;
        u10.Size = UDim2.fromOffset(v126, v129);

        if u4.scrollCards then
            local cardsScroll = u4.cardsScroll;
            local math_max_ret2 = math.max(v121.CH, CapH - v121.HeadH - 16);
            cardsScroll.Position = UDim2.fromOffset(math.floor((math_min_ret2 - v126) / 2) - 6, v121.HeadH);
            cardsScroll.Size = UDim2.fromOffset(v126 + 12 + 8, math_max_ret2);
            cardsScroll.CanvasSize = UDim2.fromOffset(0, v129 + 12);
            cardsScroll.Visible = true;
            u10.Parent = cardsScroll;
            u10.Position = UDim2.fromOffset(6, 6);
        else
            u4.cardsScroll.Visible = false;
            u4.cardsScroll.CanvasPosition = Vector2.zero;
            u10.Parent = u5;
            u10.Position = UDim2.fromOffset(math.floor((math_min_ret2 - v126) / 2), v121.HeadH);
        end;

        for i, v in list do
            local v130 = i - 1;
            local v131 = v130 // Cols;
            local v132 = (Cols - math.min(Cols, v89 - v131 * Cols)) * (C.W + 12) / 2;
            v.Root.Position = UDim2.fromOffset(v132 + v130 % Cols * (C.W + 12) + C.W / 2, v131 * (v121.CH + 12) + v121.CH / 2);
            u4.applyCard(v, v121.Plans[i], C, v121.CH);
        end;

        u10.Visible = true;

        for i, v in list do
            if v.Pop then
                v.Pop = nil;
                task.delay(i * 0.06, function() -- Line: 617
                    -- upvalues: Kit (ref), v (copy), Theme (ref)
                    Kit.tween(v.Scale, Theme.Motion.Medium, {
                        Scale = 1
                    }, Theme.Motion.EaseOut);
                end);
            end;
        end;

        if u4.selectOnLayout then
            u4.selectOnLayout = nil;
            u4.selectCard();
        end;

        u4.voteLayout = {
            Size = C.Size,
            Rank = v121.Rank,
            Cols = Cols,
            CardW = C.W,
            CardH = v121.CH,
            Head = v121.Head,
            H = H,
            W = math_min_ret2,
            Bottom = u4.voteBottom,
            Span = v91,
            Fit = u4.fitScale,
            Scroll = u4.scrollCards,
            CapH = CapH,
            CoachRoom = v98
        };
    end;

    u4.layoutToken = 0;

    function u4.requestLayout(u133) -- Line: 630
        -- upvalues: u4 (copy), layoutVote (copy), u10 (copy)
        local v134 = u4;
        v134.layoutToken = v134.layoutToken + 1;
        local layoutToken = u4.layoutToken;
        task.spawn(function() -- Line: 633
            -- upvalues: layoutVote (ref), layoutToken (copy), u133 (copy), u10 (ref), u4 (ref)
            local success, result = pcall(layoutVote, layoutToken, u133 == true);

            if not success then
                warn("[JBS UI] vote layout: " .. tostring(result));
                u10.Visible = true;

                for _, v in u4.list do
                    v.Scale.Scale = 1;
                end;
            end;
        end);
    end;

    Kit.Resized:Connect(function() -- Line: 644
        -- upvalues: u4 (copy)
        u4.requestLayout();
    end);
    Kit.DockChanged:Connect(function() -- Line: 647
        -- upvalues: u4 (copy)
        u4.requestLayout();
    end);

    function u4.relayoutAll(p135) -- Line: 653
        -- upvalues: u12 (copy), u4 (copy)
        if p135 then
            table.clear(u12);
        end;

        u4.requestLayout();
    end;

    Kit.TouchZoneChanged:Connect(function() -- Line: 659
        -- upvalues: u4 (copy)
        u4.relayoutAll(false);
    end);
    pcall(function() -- Line: 662
        -- upvalues: u4 (copy)
        game:GetService("GuiService"):GetPropertyChangedSignal("PreferredTextSize"):Connect(function() -- Line: 663
            -- upvalues: u4 (ref)
            u4.relayoutAll(true);
        end);
    end);

    local function refreshVotes() -- Line: 668
        -- upvalues: State (copy), u4 (copy), buildCards (copy), Kit (copy), Theme (copy)
        local v136 = State.Current and State.Current.Ballot;

        if not v136 then
            return;
        end;

        local v137 = {};

        for _, v in v136.Options do
            table.insert(v137, v.SongId);
        end;

        if table.concat(v137, ",") ~= u4.ballotKey then
            buildCards(v136);
            u4.requestLayout();
        end;

        local v138 = 0;

        for _, v in v136.Options do
            v138 = v138 + (v.Votes or 0);
        end;

        local v139 = State.MyVote();

        if v139 and (u4.voteLayout and u4.voteLayout.CoachRoom > 0) then
            u4.voteLayout.CoachRoom = 0;
            u4.requestLayout(true);
        end;

        for i, v in u4.cards do
            local v140 = v136.Options[i];
            local v141 = v140 and v140.Votes or 0;
            Kit.tween(v.Fill, Theme.Motion.Open, {
                Size = UDim2.fromScale(v138 <= 0 and 0 or v141 / v138, 1)
            });
            v.Count.Text = string.format("%d vote%s", v141, v141 == 1 and "" or "s");
            v.Mine.Visible = v139 == i;
            local v142 = v.Root:FindFirstChildOfClass("UIStroke");

            if v142 then
                Kit.paint(v142, "Color", v139 == i and "AccentBright" or "StrokeSoft");
                v142.Thickness = v139 == i and 3 or 1.5;
                v142.Transparency = v139 == i and 0 or 0.3;
            end;
        end;

        u4.voteInfo.Text = v139 and "Vote counted. You can change it." or string.format("%d vote%s so far. Most votes wins.", v138, v138 == 1 and "" or "s");
    end;

    function u4.syncBottom() -- Line: 709
        -- upvalues: u5 (copy), Kit (copy)
        local Visible = u5.Visible;

        if Kit.BottomPanelUp ~= Visible then
            Kit.BottomPanelUp = Visible;
            Kit.BottomPanelChanged:Fire(Visible);
        end;
    end;

    local function showVote(p143) -- Line: 717
        -- upvalues: u2 (copy), u4 (copy), u5 (copy), u11 (copy), Kit (copy), u6 (copy), Theme (copy), refreshVotes (copy)
        if p143 and (not u2.Playing and #u2.Stack == 0) then
            if u4.hidden then
                u5.Visible = false;
                u11.Visible = true;
            else
                u11.Visible = false;

                if not u5.Visible then
                    u5.Visible = true;
                    u5.Size = UDim2.fromOffset(math.min(u5.Size.X.Offset, Kit.Base.X - 24), u5.Size.Y.Offset);
                    local v144 = u4.fitScale or 1;
                    u6.Scale = 0.92 * v144;
                    u5.Position = UDim2.new(0.5, 0, 1, 30);
                    Kit.tween(u6, Theme.Motion.Open, {
                        Scale = v144
                    }, Theme.Motion.EaseBack);
                    Kit.tween(u5, Theme.Motion.Open, {
                        Position = UDim2.new(0.5, 0, 1, -(u4.voteBottom or 14))
                    });
                    Kit.sound("Open");
                    u4.selectOnLayout = u4.gamepad();
                    u4.requestLayout();
                end;
            end;

            refreshVotes();
        else
            u5.Visible = false;
            u11.Visible = false;
        end;

        u4.syncBottom();
    end;

    function u4.gamepad() -- Line: 747
        -- upvalues: u4 (copy), u3 (copy)
        if u4.padTest then
            return true;
        end;

        local success, result = pcall(function() -- Line: 751
            -- upvalues: u3 (ref)
            local v145 = u3.Input and u3.Input:DeviceKind();

            return v145;
        end);

        if success then
            success = result == "Gamepad";
        end;

        return success;
    end;

    function u4.selectCard() -- Line: 756
        -- upvalues: u5 (copy), u11 (copy), u4 (copy), State (copy)
        local GuiService = game:GetService("GuiService");
        local SelectedObject = GuiService.SelectedObject;

        if SelectedObject and (SelectedObject.Parent and (not SelectedObject:IsDescendantOf(u5) and SelectedObject ~= u11)) then
            return;
        end;

        local v146 = u4.cards[State.MyVote() or 1] or u4.list[1];

        if v146 and v146.Root.Parent then
            GuiService.SelectedObject = v146.Root;
        end;
    end;

    v9.Activated:Connect(function() -- Line: 768
        -- upvalues: u4 (copy), showVote (copy), State (copy), u11 (copy)
        u4.hidden = true;
        showVote(State.Phase() == "Voting");

        if u4.gamepad() and u11.Visible then
            game:GetService("GuiService").SelectedObject = u11;
        end;
    end);
    u11.Activated:Connect(function() -- Line: 775
        -- upvalues: u4 (copy), showVote (copy), State (copy), u11 (copy)
        u4.hidden = false;
        showVote(State.Phase() == "Voting");

        if u4.gamepad() then
            u4.selectOnLayout = nil;
            local GuiService = game:GetService("GuiService");

            if GuiService.SelectedObject == u11 then
                GuiService.SelectedObject = nil;
            end;

            u4.selectCard();
        end;
    end);
    local u147 = new("Frame", {
        Name = "Banners",
        BackgroundTransparency = 1,
        ZIndex = 25,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 80),
        Size = UDim2.fromOffset(760, 420),
        Parent = Overlay
    }, { Kit.list(Enum.FillDirection.Vertical, 10, Enum.HorizontalAlignment.Center) });

    local function fitBanners() -- Line: 792
        -- upvalues: Kit (copy), u147 (copy)
        local v148 = Kit.laneColumns();
        local v149 = Kit.noticeBand();

        if v149 then
            u147.Size = UDim2.fromOffset(math.floor(v149.W), (math.floor(v149.H)));
            u147.Position = UDim2.fromOffset(math.floor(v149.X + v149.W / 2), (math.floor(v149.Y)));
        elseif v148 then
            local Left = v148.Left;
            u147.Size = UDim2.fromOffset(Left.W, Left.H);
            u147.Position = UDim2.fromOffset(Left.X + Left.W / 2, Left.Y);
        else
            local v150 = Kit.Base.X - 24;

            if Kit.lanesShown() and not Kit.Narrow then
                v150 = Kit.Base.X - 2 * (128 + (Kit.TopbarRight or 0));
            end;

            u147.Size = UDim2.fromOffset(math.min(760, v150), 420);
            local v151 = Kit.TopInset + 8;
            local v152 = Kit.bandStacks() and Kit.roomBottom("Throw");

            if v152 and u147.Parent then
                local v153 = (v152 - u147.Parent.AbsolutePosition.Y) / math.max(Kit.Scale or 1, 0.01);
                local v154 = math.ceil(v153) + 6;
                v151 = math.max(v151, v154);
            end;

            if u147.Position ~= UDim2.new(0.5, 0, 0, v151) then
                u147.Position = UDim2.new(0.5, 0, 0, v151);
            end;
        end;

        for _, child in u147:GetChildren() do
            if child:IsA("GuiObject") and child:GetAttribute("Small") then
                local v155 = (v148 or Kit.Narrow) and 420 or Kit.Base.X - 2 * (12 + Kit.throwBarWidth() + 8);
                child.Size = UDim2.new(0, math.min(420, u147.Size.X.Offset, v155), 0, 0);
            end;
        end;
    end;

    u4.bannerNo = 0;

    local function inPracticeRoom() -- Line: 836
        local LocalPlayer = game:GetService("Players").LocalPlayer;
        local v156;

        if LocalPlayer == nil then
            v156 = false;
        else
            v156 = type(LocalPlayer:GetAttribute("JBS_PracticeRoom")) == "number";
        end;

        return v156;
    end;

    function u4.dress() -- Line: 840
        -- upvalues: Kit (copy), u147 (copy)
        local v157 = Kit.noticeBand() ~= nil;
        local LocalPlayer = game:GetService("Players").LocalPlayer;
        local v158;

        if LocalPlayer == nil then
            v158 = false;
        else
            v158 = type(LocalPlayer:GetAttribute("JBS_PracticeRoom")) == "number";
        end;

        local v159 = {};
        local v160 = {};
        local v161 = nil;

        for _, child in u147:GetChildren() do
            if child:IsA("GuiObject") then
                table.insert(v159, child);
                local v162 = {
                    Order = child:GetAttribute("No") or 0,
                    Timed = child:GetAttribute("Timed") == true
                };
                table.insert(v160, v162);
            end;
        end;

        if v157 and Kit.noticeTurn("Banners") then
            v161 = v159[Kit.NoticeBand.Pick(v160)];
        end;

        for _, v in v159 do
            local v163;

            if v157 and v ~= v161 then
                v163 = false;
            else
                v163 = not v158;
            end;

            v.Visible = v163;
            local Body = v:FindFirstChild("Body");

            if Body and v:GetAttribute("Thin") == true ~= v157 then
                v:SetAttribute("Thin", v157);
                v.BackgroundTransparency = not v157 and 0.04 or Kit.NoticeBand.PANEL;
                local v164 = v;

                for _, child in v:GetChildren() do
                    if child.Name == "Lights" or string.sub(child.Name, 1, 4) == "Deco" then
                        child.Visible = not v157;
                    end;
                end;

                local v165 = Body:FindFirstChildOfClass("UIPadding");

                if v165 then
                    local v166 = v157 and 6 or (v164:GetAttribute("PadY") or 14);
                    local v167 = v157 and 12 or (v164:GetAttribute("Small") and 16 or 24);
                    local UDim_new_ret = UDim.new(0, v166);
                    local UDim_new_ret2 = UDim.new(0, v166);
                    local UDim_new_ret3 = UDim.new(0, v167);
                    local UDim_new_ret4 = UDim.new(0, v167);
                    v165.PaddingTop = UDim_new_ret;
                    v165.PaddingBottom = UDim_new_ret2;
                    v165.PaddingLeft = UDim_new_ret3;
                    v165.PaddingRight = UDim_new_ret4;
                end;

                for _, child in Body:GetChildren() do
                    if child:IsA("TextLabel") then
                        Kit.outlined(child, v157);

                        if child.Name == "Sub" then
                            child.Visible = not v157 and child.Text ~= "";
                        end;
                    end;
                end;
            end;
        end;
    end;

    local function liftBanners() -- Line: 882
        -- upvalues: Kit (copy), u147 (copy), u4 (copy)
        local v168 = Kit.laneColumns();
        local v169;

        if u147:FindFirstChildWhichIsA("GuiObject") == nil then
            v169 = false;
        else
            local LocalPlayer = game:GetService("Players").LocalPlayer;
            local v170;

            if LocalPlayer == nil then
                v170 = false;
            else
                v170 = type(LocalPlayer:GetAttribute("JBS_PracticeRoom")) == "number";
            end;

            v169 = not v170;
        end;

        local v171;

        if v168 == nil then
            v171 = false;
        elseif v168.Split then
            v171 = v169;
        else
            v171 = v168.Low and v169;
        end;

        Kit.overLanes("Banners", v171);
        local v172 = u147:FindFirstChildOfClass("UIListLayout");
        local v173;

        if v172 then
            v173 = u147.AbsolutePosition.Y + v172.AbsoluteContentSize.Y;
        else
            v173 = nil;
        end;

        Kit.room("Banners", v169, v173);
        u4.dress();
    end;

    u147.ChildAdded:Connect(liftBanners);
    u147.ChildRemoved:Connect(function() -- Line: 892
        -- upvalues: liftBanners (copy)
        task.defer(liftBanners);
    end);
    local v174 = u147:FindFirstChildOfClass("UIListLayout");

    if v174 then
        v174:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(liftBanners);
    end;

    u147:GetPropertyChangedSignal("AbsolutePosition"):Connect(liftBanners);
    Kit.Resized:Connect(fitBanners);
    Kit.LanesChanged:Connect(function() -- Line: 903
        -- upvalues: fitBanners (copy), liftBanners (copy)
        fitBanners();
        liftBanners();
    end);
    Kit.RoomChanged:Connect(function() -- Line: 907
        -- upvalues: fitBanners (copy), u4 (copy)
        fitBanners();
        u4.dress();
    end);
    local LocalPlayer = game:GetService("Players").LocalPlayer;

    if LocalPlayer then
        LocalPlayer:GetAttributeChangedSignal("JBS_PracticeRoom"):Connect(liftBanners);
    end;

    fitBanners();

    local function marqueeLights(p175, p176) -- Line: 919
        -- upvalues: new (copy), Kit (copy), Theme (copy)
        local u177 = new("Frame", {
            Name = "Lights",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, -40, 0, 8),
            Position = UDim2.fromOffset(20, 6),
            ZIndex = p176,
            Parent = p175
        }, { Kit.list(Enum.FillDirection.Horizontal, 0, Enum.HorizontalAlignment.Center) });
        local u178 = {};

        for i = 1, 24 do
            local v179 = new("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.new(0.041666666666666664, 0, 1, 0),
                LayoutOrder = i,
                ZIndex = p176,
                Parent = u177
            });
            u178[i] = new("Frame", {
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(6, 6),
                ZIndex = p176,
                Paint = {
                    BackgroundColor3 = "AccentBright"
                },
                Parent = v179
            }, { Kit.corner(Theme.Radius.Pill) });
            local _ = i;
        end;

        task.spawn(function() -- Line: 928
            -- upvalues: u177 (copy), Kit (ref), u178 (copy)
            local v180 = 0;

            while u177.Parent do
                v180 = v180 + 1;

                if not Kit.Reduced() then
                    for i, v in u178 do
                        v.BackgroundTransparency = (i + v180) % 3 == 0 and 0.75 or 0;
                    end;
                end;

                task.wait(0.3);
            end;
        end);
    end;

    local u181 = {};

    function u1.Banner(u182) -- Line: 944
        -- upvalues: u181 (copy), Kit (copy), u147 (copy), marqueeLights (copy), new (copy), Theme (copy), u4 (copy)
        if u182.Key and u181[u182.Key] then
            return u181[u182.Key];
        end;

        local v183 = u182.Small == true;
        local panel = Kit.panel;
        local v184 = {
            Name = "Banner",
            Z = 26,
            Transparency = 0.04
        };
        local v185;

        if v183 then
            v185 = UDim2.new(0, math.min(420, u147.Size.X.Offset), 0, 0);
        else
            v185 = UDim2.new(1, 0, 0, 0);
        end;

        v184.Size = v185;
        v184.Auto = Enum.AutomaticSize.Y;
        v184.Color = u182.Token or "Panel";
        v184.Order = u182.Order or 5;
        v184.Parent = u147;
        v184.Deco = not v183;
        local u186 = panel(v184);
        local v187 = Kit.body(u186, 26);
        u186:SetAttribute("Small", v183);

        if v183 then
            Kit.pad(8, 16, 8, 16).Parent = v187;
        else
            Kit.pad(u182.Lights and 20 or 14, 24, 14, 24).Parent = v187;
        end;

        Kit.list(Enum.FillDirection.Vertical, 4, Enum.HorizontalAlignment.Center).Parent = v187;

        if u182.Lights then
            marqueeLights(u186, 27);
        end;

        Kit.text({
            Font = "Display",
            Size = 17,
            Color = "Accent",
            Order = 1,
            Z = 27,
            Text = u182.Kicker or "",
            Dim = UDim2.new(1, 0, 0, 22),
            X = Enum.TextXAlignment.Center,
            Parent = v187
        }).Visible = (u182.Kicker or "") ~= "";
        local v188 = Kit.text({
            Name = "Main",
            Order = 3,
            Z = 27,
            Rich = true,
            Text = u182.Text or "",
            Font = v183 and "Display" or "BodyBold",
            Size = v183 and 19 or 21,
            Dim = UDim2.new(1, 0, 0, 0),
            Auto = Enum.AutomaticSize.Y,
            X = Enum.TextXAlignment.Center,
            Parent = v187,
            Color = v183 and "Accent" or nil
        });
        v188.Visible = (u182.Text or "") ~= "";
        local v189 = Kit.text({
            Name = "Sub",
            Size = 16,
            Color = "TextDim",
            Order = 4,
            Z = 27,
            Rich = true,
            Text = u182.Sub or "",
            Dim = UDim2.new(1, 0, 0, 0),
            Auto = Enum.AutomaticSize.Y,
            X = Enum.TextXAlignment.Center,
            Parent = v187
        });
        v189.Visible = (u182.Sub or "") ~= "";
        local u190 = new("UIScale", {
            Scale = 0.85,
            Parent = u186
        });
        Kit.tween(u190, Theme.Motion.Medium, {
            Scale = 1
        }, Theme.Motion.EaseBack);

        if u182.Key then
            u181[u182.Key] = u186;
        end;

        local function close() -- Line: 978
            -- upvalues: u181 (ref), u182 (copy), u186 (copy), Kit (ref), u190 (copy), Theme (ref)
            if u181[u182.Key or ""] == u186 then
                u181[u182.Key] = nil;
            end;

            if u186.Parent then
                Kit.tween(u190, Theme.Motion.Short, {
                    Scale = 0.9
                });
                Kit.tween(u186, Theme.Motion.Short, {
                    BackgroundTransparency = 1
                });
                task.delay(0.2, function() -- Line: 985
                    -- upvalues: u186 (ref)
                    u186:Destroy();
                end);
            end;
        end;

        if u182.Duration then
            task.delay(u182.Duration, close);
        end;

        u186:SetAttribute("Banner", u182.Key or "");
        local v191 = u4;
        v191.bannerNo = v191.bannerNo + 1;
        u186:SetAttribute("No", u4.bannerNo);
        u186:SetAttribute("Timed", u182.Duration ~= nil);
        u186:SetAttribute("PadY", v183 and 8 or (u182.Lights and 20 or 14));
        u4.dress();

        return u186, close, v188, v189;
    end;

    function u1.BannerUp(p192) -- Line: 1003
        -- upvalues: u181 (copy)
        return u181[p192] ~= nil;
    end;

    function u1.CloseBanner(p193) -- Line: 1006
        -- upvalues: u181 (copy)
        local v194 = u181[p193];

        if v194 then
            u181[p193] = nil;
            v194:Destroy();
        end;
    end;

    local u195 = {};

    function u1.ShowSpotlight(p196) -- Line: 1015
        -- upvalues: State (copy), u195 (copy), Kit (copy), u1 (ref)
        if type(p196) ~= "table" then
            return;
        end;

        local v197 = State.Session();
        local v198 = v197 and v197.Id or "?";

        if p196.Kind == "Dedication" then
            local v199 = "Ded" .. v198 .. tostring(p196.Text);

            if u195[v199] then
                return;
            end;

            u195[v199] = true;
            Kit.sound("Fanfare");
            local Banner = u1.Banner;
            local v200 = {
                Kicker = "♥  DEDICATION  ♥",
                Token = "Primary",
                Duration = 9,
                Order = 2,
                Lights = true,
                Text = p196.Text or ""
            };
            local v201;

            if p196.From then
                v201 = "Requested by " .. p196.From;
            else
                v201 = nil;
            end;

            v200.Sub = v201;
            Banner(v200);

            return;
        end;

        if p196.Kind == "Spotlight" then
            local v202 = "Spot" .. v198;

            if u195[v202] then
                return;
            end;

            u195[v202] = true;
            Kit.sound("Fanfare");
            local Banner = u1.Banner;
            local v203 = {
                Kicker = "★  SECTION SPOTLIGHT  ★",
                Token = "Secondary",
                Duration = 8,
                Order = 3,
                Lights = true,
                Text = string.format("The %s take the spotlight in the shout chorus!", p196.Section or "band")
            };
            local v204;

            if p196.Name then
                v204 = "Courtesy of " .. p196.Name;
            else
                v204 = nil;
            end;

            v203.Sub = v204;
            Banner(v203);

            return;
        end;

        if p196.Kind == "Ovation" then
            Kit.sound("Fanfare");
            u1.Banner({
                Kicker = "★  THE CROWD IS ON ITS FEET  ★",
                Token = "Primary",
                Duration = 6,
                Order = 3,
                Lights = true,
                Text = p196.Text or "The band brings the house down!"
            });

            return;
        end;

        if p196.Kind == "Battle" then
            Kit.sound("SoloAlert");
            u1.Banner({
                Kicker = "JAZZ BATTLE",
                Token = "Secondary",
                Duration = 7,
                Order = 3,
                Lights = true,
                Key = "Battle" .. v198,
                Text = p196.Text or string.format("<b>%s</b> vs <b>%s</b>", p196.AName or "?", p196.BName or "?")
            });

            return;
        end;

        if p196.Kind ~= "BattleResult" then
            if p196.Text then
                u1.Banner({
                    Token = "PanelLift",
                    Duration = 5,
                    Order = 4,
                    Kicker = string.upper(p196.Kind or "On stage"),
                    Text = p196.Text
                });
            end;

            return;
        end;

        Kit.sound("Fanfare");
        local v205 = p196.Battle or {};
        local v206 = {};

        if v205.SharpestTiming then
            local v207 = "Sharpest timing: " .. tostring(v205.SharpestTiming);
            table.insert(v206, v207);
        end;

        if v205.CrowdsPick then
            local v208 = "Crowd\'s pick: " .. tostring(v205.CrowdsPick);
            table.insert(v206, v208);
        end;

        local Banner = u1.Banner;
        local v209 = {
            Kicker = "BATTLE RESULT",
            Token = "Primary",
            Duration = 7,
            Order = 3,
            Lights = true,
            Text = p196.Text or "What a battle!"
        };
        local v210;

        if #v206 > 0 then
            v210 = table.concat(v206, " · ");
        else
            v210 = nil;
        end;

        v209.Sub = v210;
        Banner(v209);
    end;

    u4.soloKeys = {};
    u4.soloSeen = {};

    local function closeSoloBanners() -- Line: 1070
        -- upvalues: u4 (copy), u1 (ref)
        u4.soloToken = nil;

        for _, v in u4.soloKeys do
            u1.CloseBanner(v);
        end;

        table.clear(u4.soloKeys);
        table.clear(u4.soloSeen);
    end;

    local function soloCast(p211) -- Line: 1079
        -- upvalues: SoloCast (ref)
        if SoloCast.IsSealed(p211) then
            return nil;
        end;

        return table.concat({ tostring(p211.Chair), tostring(p211.Partner or ""), (tostring(p211.Format or "")) }, "|");
    end;

    local function soloBanner(p212, p213, p214, p215) -- Line: 1085
        -- upvalues: Chairs (ref), State (copy), Instruments (ref), u4 (copy), u1 (ref)
        local _ = p212.Slots[p214];
        local v216 = Chairs.ById[p215.Chair];
        local v217 = v216 and v216.Short or tostring(p215.Chair);
        local u218 = State.Current and (State.Current.Band and State.Current.Band.Roster) or {};

        local function nameOf(p219) -- Line: 1090
            -- upvalues: u218 (copy), Chairs (ref)
            local v220 = u218[p219];
            local v221 = Chairs.ById[p219];

            return v220 and v220.Name or (v221 and v221.Short or tostring(p219));
        end;

        local v222;

        if p215.Partner then
            local string_format = string.format;
            local Chair = p215.Chair;
            local v223 = u218[Chair];
            local v224 = Chairs.ById[Chair];
            local v225 = v223 and v223.Name or (v224 and v224.Short or tostring(Chair));
            local Partner = p215.Partner;
            local v226 = u218[Partner];
            local v227 = Chairs.ById[Partner];
            v222 = string_format("%s & %s %s", v225, v226 and v226.Name or (v227 and v227.Short or tostring(Partner)), p215.Format == "TradeTwos" and "trade twos" or "duet");
        elseif u218[p215.Chair] then
            local Chair = p215.Chair;
            local v228 = u218[Chair];
            local v229 = Chairs.ById[Chair];
            v222 = (v228 and v228.Name or (v229 and v229.Short or tostring(Chair))) .. "\'s solo";
        else
            local success, result = pcall(Instruments.Get, p215.Instrument or (v216 and v216.Default or ""));

            if success and (result and result.Name) then
                v217 = result.Name;
            end;

            v222 = v217 .. " solo";
        end;

        local v230 = "Solo" .. tostring(p213.Id) .. "_" .. tostring(p214);
        table.insert(u4.soloKeys, v230);
        local string_gsub_ret = string.gsub(v222, "[<>&]", {
            ["<"] = "&lt;",
            [">"] = "&gt;",
            ["&"] = "&amp;"
        });
        u1.Banner({
            Small = true,
            Token = "Secondary",
            Duration = 4,
            Order = 3,
            Key = v230,
            Text = "★  " .. string_gsub_ret .. "  ★"
        });
    end;

    local function scheduleSoloBanners(p231, p232) -- Line: 1116
        -- upvalues: u4 (copy), Kit (copy), soloCast (copy), u1 (ref), u3 (copy), soloBanner (copy)
        u4.soloToken = nil;
        local u233;

        if p231 then
            u233 = p231.Plan;
        else
            u233 = p231;
        end;

        local u234;

        if p231 then
            u234 = p231.Session;
        else
            u234 = p231;
        end;

        if type(u233) ~= "table" or (type(u234) ~= "table" or not (u234.StartTime and (u233.Slots and not u234.Featured))) then
            return;
        end;

        u4.soloToken = {};
        local soloToken = u4.soloToken;
        local v235 = Kit.LocalUserId();
        local Chair = p231.Chair;
        local SecPerBeat = u233.SecPerBeat;
        local v236 = u233.Meter or 4;
        local ServerTimeNow = workspace:GetServerTimeNow();

        if type(p232) ~= "table" then
            p232 = u233.Assignments;
        end;

        for i, v in p232 or {} do
            local u237 = tonumber(i) or i;
            local v238 = u233.Slots[u237];
            local u239 = "Solo" .. tostring(u234.Id) .. "_" .. tostring(u237);
            local u240 = soloCast(v);

            if u4.soloSeen[u239] ~= nil and u4.soloSeen[u239] ~= u240 then
                u1.CloseBanner(u239);
                u4.soloSeen[u239] = nil;
            end;

            if v238 and (u240 ~= nil and (u4.soloSeen[u239] ~= u240 and (v.UserId ~= v235 and (v.PartnerUserId == nil or v.PartnerUserId ~= v235)))) and (not (Chair and (v.Chair == Chair or v.Partner == Chair)) and u234.StartTime + v238.StartBeat * SecPerBeat >= ServerTimeNow + 1) then
                local v241 = Kit.clockBeat(u233, Kit.musicalBeat(u233, v238.StartBeat) - 2 * v236);
                task.delay(math.max(0, u234.StartTime + v241 * SecPerBeat - ServerTimeNow), function() -- Line: 1155
                    -- upvalues: u4 (ref), soloToken (copy), u3 (ref), u239 (copy), u240 (copy), soloBanner (ref), u233 (copy), u234 (copy), u237 (copy), v (copy)
                    if u4.soloToken ~= soloToken then
                        return;
                    end;

                    local Gameplay = u3.Gameplay;

                    if Gameplay and Gameplay.Mode == "Practice" then
                        return;
                    end;

                    u4.soloSeen[u239] = u240;
                    soloBanner(u233, u234, u237, v);
                end);
            end;
        end;
    end;

    function u4.startSoloBanners(p242) -- Line: 1170
        -- upvalues: u4 (copy), u1 (ref), State (copy), SoloTakeover (ref), scheduleSoloBanners (copy)
        u4.soloToken = nil;

        for _, v in u4.soloKeys do
            u1.CloseBanner(v);
        end;

        table.clear(u4.soloKeys);
        table.clear(u4.soloSeen);
        u4.soloInfo = p242;
        local v243;

        if p242 then
            v243 = p242.Plan;
        else
            v243 = p242;
        end;

        local v244;

        if p242 then
            v244 = p242.Session;
        else
            v244 = p242;
        end;

        local v245 = State.Session();
        local v246;

        if type(v245) == "table" and (type(v244) == "table" and (v245.Id == v244.Id and type(v245.Assignments) == "table")) then
            v246 = v245.Assignments;
        elseif type(v243) == "table" then
            v246 = v243.Assignments;
        else
            v246 = nil;
        end;

        u4.soloCastKey = SoloTakeover.Key(v246);
        scheduleSoloBanners(p242, v246);
    end;

    if u3.Gameplay and u3.Gameplay.LiveStarted then
        u3.Gameplay.LiveStarted:Connect(u4.startSoloBanners);
        u3.Gameplay.LiveEnded:Connect(function() -- Line: 1182
            -- upvalues: u4 (copy), u1 (ref)
            u4.soloInfo = nil;
            u4.soloToken = nil;

            for _, v in u4.soloKeys do
                u1.CloseBanner(v);
            end;

            table.clear(u4.soloKeys);
            table.clear(u4.soloSeen);
        end);
        local Live = u3.Gameplay.Live;

        if Live and (Live.Plan and Live.Session) then
            u4.startSoloBanners({
                Plan = Live.Plan,
                Session = Live.Session,
                Chair = Live.Chair
            });
        end;

        State.Changed:Connect(function(p247) -- Line: 1191
            -- upvalues: u4 (copy), SoloTakeover (ref), scheduleSoloBanners (copy)
            local soloInfo = u4.soloInfo;
            local v248;

            if type(p247) == "table" then
                v248 = p247.Session or nil;
            else
                v248 = nil;
            end;

            if not (soloInfo and (type(v248) == "table" and (type(soloInfo.Session) == "table" and (v248.Id == soloInfo.Session.Id and type(v248.Assignments) == "table")))) then
                return;
            end;

            local v249 = SoloTakeover.Key(v248.Assignments);

            if v249 ~= u4.soloCastKey then
                u4.soloCastKey = v249;
                scheduleSoloBanners(soloInfo, v248.Assignments);
            end;
        end);
    end;

    local function prepareText(p250) -- Line: 1209
        -- upvalues: State (copy), Config (ref), Instruments (ref), Chairs (ref), u3 (copy), Kit (copy), FireWord (ref), Timing (ref)
        local v251 = State.MyState();
        local v252 = State.MyChair();
        local Featured = p250.Featured;
        local v253;

        if type(Featured) == "table" and type(Featured.Partner) == "table" then
            v253 = Featured.Partner or nil;
        else
            v253 = nil;
        end;

        local function bold(p254) -- Line: 1215
            return "<b>" .. string.gsub(tostring(p254 or "A player"), "[<>&]", {
                ["<"] = "&lt;",
                [">"] = "&gt;",
                ["&"] = "&amp;"
            }) .. "</b>";
        end;

        if not (v252 and (v251 == "Active" or v251 == "Returning")) then
            if v253 then
                local v255 = Config.Encore.AtChair[Featured.Instrument] or Config.Encore.AtChair[v253.Instrument];

                return ("<b>" .. string.gsub(tostring(Featured.Name or "A player"), "[<>&]", {
                    ["<"] = "&lt;",
                    [">"] = "&gt;",
                    ["&"] = "&amp;"
                }) .. "</b>") .. " & " .. ("<b>" .. string.gsub(tostring(v253.Name or "A player"), "[<>&]", {
                    ["<"] = "&lt;",
                    [">"] = "&gt;",
                    ["&"] = "&amp;"
                }) .. "</b>") .. (v255 and " take the stage." or " take the microphone."), "Throw a rose, a tomato or a snowball!";
            end;

            if not Featured then
                return "Find a good spot and enjoy the show.", "Cheer for the band with the reaction bar, or tip your favourite musician.";
            end;

            local v256 = "<b>" .. string.gsub(tostring(Featured.Name or "A player"), "[<>&]", {
                ["<"] = "&lt;",
                [">"] = "&gt;",
                ["&"] = "&amp;"
            }) .. "</b>";
            local v257 = Featured.Instrument and Config.Encore.AtChair[Featured.Instrument] and Instruments.Get(Featured.Instrument);

            if v257 then
                return v256 .. " takes the spotlight at the " .. string.lower(v257.Name) .. ".", "Throw a rose, a tomato or a snowball!";
            end;

            return v256 .. " takes the microphone.", "Throw a rose, a tomato or a snowball!";
        end;

        local v258 = Chairs.ById[v252];
        local v259 = p250.Variants and p250.Variants[v252] or v258.Default;
        local v260 = State.Current.Band.Roster[v252];
        local v261 = v260 and v260.Difficulty or (u3.Settings.Get().Difficulty or Config.DefaultDifficulty);

        if v260 then
            v260 = v260.Late;
        end;

        local v262 = type(v260) == "table" and (v260.Session == p250.Id and type(v260.T) == "number") and "Watch the lanes: they count you in." or "Watch the lanes: the count-in starts in a moment.";

        if v253 then
            local v263;

            if Featured.UserId == Kit.LocalUserId() then
                v263 = v253.Name;
            else
                v263 = Featured.Name;
            end;

            return string.format("It\'s <b>your</b> Duet with %s! · %s · %s", "<b>" .. string.gsub(tostring(v263 or "A player"), "[<>&]", {
                ["<"] = "&lt;",
                [">"] = "&gt;",
                ["&"] = "&amp;"
            }) .. "</b>", Instruments.Get(v259).Name, FireWord.Text(Timing.DifficultyName(v261))), v262, v261;
        end;

        if Featured then
            return string.format("It\'s <b>your</b> Featured Encore! · %s · %s", Instruments.Get(v259).Name, FireWord.Text(Timing.DifficultyName(v261))), v262, v261;
        end;

        return string.format("You\'re on <b>%s</b> · %s · %s", v258.Short, Instruments.Get(v259).Name, FireWord.Text(Timing.DifficultyName(v261))), v262, v261;
    end;

    function u4.fireBanner(u264, u265, u266) -- Line: 1260
        -- upvalues: FireWord (ref), Kit (copy), u147 (copy)
        local u267 = FireWord.Plain(u265);
        local u268 = " · " .. u266;
        local u269 = nil;
        local u270 = 0;

        local function place() -- Line: 1263
            -- upvalues: u270 (ref), Kit (ref), u267 (copy), u264 (copy), u147 (ref), u269 (ref), FireWord (ref), u266 (copy), u265 (copy), u268 (copy)
            u270 = u270 + 1;
            local X = Kit.measure(u267, "BodyBold", u264.TextSize).X;

            if not u264.Parent or u270 ~= u270 then
                return;
            end;

            if X > u147.Size.X.Offset - 48 - 2 then
                if not u269 and string.sub(u265, -#u268) == u268 then
                    FireWord.Clear(u264);
                    u264.LayoutOrder = 2;
                    u264.Text = string.sub(u265, 1, #u265 - #u268);
                    u269 = Kit.text({
                        Name = "Difficulty",
                        Font = "BodyBold",
                        Size = 21,
                        Order = 3,
                        Z = 27,
                        Wrap = false,
                        Text = u266,
                        X = Enum.TextXAlignment.Center,
                        Parent = u264.Parent
                    });
                    FireWord.AttachLabel(u269, {
                        Tier = "Inline"
                    });
                end;

                return;
            end;

            if u269 then
                u269:Destroy();
                u269 = nil;
            end;

            FireWord.Inline(u264, u267, u266, {
                Tier = "Inline",
                Rich = u265
            });
        end;

        local u271 = u147:GetPropertyChangedSignal("Size"):Connect(place);
        u264.Destroying:Connect(function() -- Line: 1285
            -- upvalues: u271 (copy)
            u271:Disconnect();
        end);
        place();
    end;

    function u1.ShowPrepare() -- Line: 1291
        -- upvalues: State (copy), Songs (ref), u4 (copy), prepareText (copy), u1 (ref), FireWord (ref), Timing (ref)
        local v272 = State.Session();

        if not v272 then
            return;
        end;

        local v273 = Songs.ById[v272.SongId];
        u4.prepareChair = State.MyChair();
        local v274, v275, v276 = prepareText(v272);
        u1.CloseBanner("Prepare");
        local _, _, v277 = u1.Banner({
            Key = "Prepare",
            Token = "Panel",
            Order = 1,
            Kicker = (v272.Featured and "FEATURED ENCORE · " or "GET READY · ") .. string.upper(v273 and v273.Title or ""),
            Text = v274,
            Sub = v275
        });

        if v276 and (FireWord.Burns(v276) and v277) then
            task.spawn(u4.fireBanner, v277, v274, FireWord.Text(Timing.DifficultyName(v276)));
        end;

        if v272.Dedication then
            u1.ShowSpotlight({
                Kind = "Dedication",
                Text = v272.Dedication.Text,
                From = v272.Dedication.From
            });
        end;

        if v272.Spotlight then
            u1.ShowSpotlight({
                Kind = "Spotlight",
                Section = v272.Spotlight.Section,
                Name = v272.Spotlight.Name
            });
        end;
    end;

    State.Changed:Connect(function() -- Line: 1314
        -- upvalues: u181 (copy), State (copy), u4 (copy), u1 (ref)
        if u181.Prepare and (State.Phase() == "Prepare" and State.MyChair() ~= u4.prepareChair) then
            u1.ShowPrepare();
        end;
    end);
    local u278 = Kit.text({
        Name = "CountIn",
        Text = "",
        Font = "Display",
        Size = 100,
        Color = "AccentBright",
        Z = 40,
        Dim = UDim2.fromOffset(240, 130),
        Anchor = Vector2.new(0.5, 0.5),
        Pos = UDim2.fromScale(0.5, 0.36),
        X = Enum.TextXAlignment.Center,
        Parent = Overlay
    });
    u278.Visible = false;
    local v279 = new("UIStroke", {
        Thickness = 3,
        Transparency = 0.2,
        Parent = u278
    });
    Kit.paint(v279, "Color", "Panel");
    local u280 = new("UIScale", {
        Parent = u278
    });

    function u4.stopCountIn() -- Line: 1333
        -- upvalues: u4 (copy), u278 (copy), Kit (copy)
        u4.countToken = nil;
        u4.countId = nil;

        if u4.countConn then
            u4.countConn:Disconnect();
            u4.countConn = nil;
        end;

        u278.Visible = false;
        Kit.overLanes("CountIn", false);
    end;

    function u1.RunCountIn(u281) -- Line: 1342
        -- upvalues: u3 (copy), u4 (copy), Countdown (ref), RunService (ref), u278 (copy), Kit (copy), u280 (copy), Theme (copy)
        local v282;

        if u281 then
            v282 = u281.Plan;
        else
            v282 = u281;
        end;

        if u281 then
            u281 = u281.Session;
        end;

        local Clock = u3.Clock;

        if type(v282) ~= "table" or (type(u281) ~= "table" or (type(u281.StartTime) ~= "number" or not (Clock and Clock.HeardTime))) then
            u4.stopCountIn();

            return;
        end;

        if u4.countId == u281.Id and u4.countToken then
            return;
        end;

        u4.stopCountIn();
        local u283 = Countdown.Clicks(v282);
        local u284 = v282.SecPerBeat or 0.5;
        local v285 = Clock.HeardTime(u281);

        if v285 >= -0.05 then
            return;
        end;

        local u286 = {};
        local Id = u281.Id;
        u4.countToken = u286;
        u4.countId = Id;
        u4.countLog = {};
        local u287 = 0;
        task.delay(math.max(0, u283[1] - v285 - 0.3), function() -- Line: 1363
            -- upvalues: u4 (ref), u286 (copy), RunService (ref), Clock (copy), u281 (copy), Countdown (ref), u283 (copy), u287 (ref), u3 (ref), u278 (ref), Kit (ref), u280 (ref), u284 (copy), Theme (ref)
            if u4.countToken ~= u286 then
                return;
            end;

            u4.countConn = RunService.RenderStepped:Connect(function() -- Line: 1367
                -- upvalues: Clock (ref), u281 (ref), Countdown (ref), u283 (ref), u4 (ref), u287 (ref), u3 (ref), u278 (ref), Kit (ref), u280 (ref), u284 (ref), Theme (ref)
                local v288 = Clock.HeardTime(u281);
                local v289 = Countdown.Count(u283, v288);

                if v289 == nil then
                    u4.stopCountIn();

                    return;
                end;

                if v289 == u287 then
                    return;
                end;

                u287 = v289;
                local Gameplay = u3.Gameplay;
                local v290;

                if Gameplay then
                    v290 = Gameplay.Live;
                else
                    v290 = Gameplay;
                end;

                local v291;

                if v290 == nil or (v290.Run == nil or (type(v290.FromT) ~= "number" or (v290.FromT <= 0 or v290.Session == nil))) then
                    v291 = false;
                else
                    v291 = v290.Session.Id == u281.Id;
                end;

                if v289 < 1 or Gameplay and Gameplay.Mode == "Practice" or v291 then
                    u278.Visible = false;
                    Kit.overLanes("CountIn", false);

                    return;
                end;

                u4.countLog[v289] = math.floor((v288 - u283[v289]) * 1000 + 0.5);
                u278.Text = tostring(v289);
                u278.Visible = true;
                Kit.overLanes("CountIn", Kit.laneColumns() ~= nil and true or Kit.Narrow == true);
                u278.TextTransparency = 0;
                u280.Scale = Kit.Reduced() and 1 or 1.35;
                Kit.tween(u280, u284 * 0.8, {
                    Scale = 1
                }, Theme.Motion.EaseOut);
                Kit.tween(u278, u284 * 0.9, {
                    TextTransparency = 0.6
                });
            end);
        end);
    end;

    if u3.Gameplay and u3.Gameplay.LiveStarted then
        u3.Gameplay.LiveStarted:Connect(u1.RunCountIn);
        u3.Gameplay.LiveEnded:Connect(function() -- Line: 1405
            -- upvalues: u3 (copy), u4 (copy)
            task.defer(function() -- Line: 1407
                -- upvalues: u3 (ref), u4 (ref)
                local Live = u3.Gameplay.Live;

                if not (Live and (Live.Session and Live.Session.Id == u4.countId)) then
                    u4.stopCountIn();
                end;
            end);
        end);
        local Live = u3.Gameplay.Live;

        if Live and (Live.Plan and Live.Session) then
            u1.RunCountIn(Live);
        end;
    end;

    local function onPhase(p292) -- Line: 1423
        -- upvalues: u4 (copy), showVote (copy), u1 (ref)
        u4.updateTimer();
        showVote(p292 == "Voting");

        if p292 ~= "Voting" then
            u4.hidden = false;
        end;

        if p292 == "Prepare" then
            u1.ShowPrepare();

            return;
        end;

        if p292 == "Performing" then
            task.delay(1.5, function() -- Line: 1432
                -- upvalues: u1 (ref)
                u1.CloseBanner("Prepare");
            end);

            return;
        end;

        u1.CloseBanner("Prepare");
        u4.stopCountIn();
    end;

    u4.ticks = {};
    u4.tickHandles = {};

    function u4.dropTicks() -- Line: 1448
        -- upvalues: u4 (copy), u3 (copy)
        local ServerTimeNow = workspace:GetServerTimeNow();

        for i, v in u4.ticks do
            if ServerTimeNow < v then
                if u4.tickHandles[i] and (u3.Audio and u3.Audio.CancelUI) then
                    u3.Audio:CancelUI(u4.tickHandles[i]);
                end;

                local tickHandles = u4.tickHandles;
                u4.ticks[i] = nil;
                tickHandles[i] = nil;
            end;
        end;
    end;

    function u4.updateTimer() -- Line: 1459
        -- upvalues: State (copy), u4 (copy), Countdown (ref), u5 (copy), u11 (copy), Kit (copy), new (copy), Theme (copy), u3 (copy)
        if State.Phase() == "Voting" then
            local v293 = State.TimeLeft();
            local v294 = Countdown.Shown(v293);
            local v295 = u5.Visible or u11.Visible;

            if v294 ~= u4.shownSec then
                local v296 = u4.shownSec == nil;
                u4.shownSec = v294;
                local v297 = Kit.Format.Time(v294);
                Kit.setChip(u4.timer, v297, v294 <= 5 and "Primary" or "PanelHi");
                Kit.setButtonText(u11, "Vote · " .. v297);

                if v295 and not (v296 or (v294 < 1 or (v294 > 5 or Kit.Reduced()))) then
                    local v298;

                    if u5.Visible then
                        v298 = u4.timer;
                    else
                        v298 = u11;
                    end;

                    local v299 = v298:FindFirstChildOfClass("UIScale") or new("UIScale", {
                        Name = "Pulse",
                        Parent = v298
                    });
                    v299.Scale = 1.22;
                    Kit.tween(v299, Theme.Motion.Medium, {
                        Scale = 1
                    }, Theme.Motion.EaseBack);
                end;
            end;

            local Audio = u3.Audio;

            if v295 then
                if Audio and (Audio.PlayUIAt and (State.Current and type(State.Current.EndsAt) == "number")) then
                    local ServerTimeNow = workspace:GetServerTimeNow();
                    local v300 = Audio.UILead and (Audio:UILead() or 0.35) or 0.35;

                    for _, v in Countdown.Ticks(u4.ticks, State.Current.EndsAt, ServerTimeNow, v300 + 0.3, 5) do
                        if v.Replace and (u4.tickHandles[v.N] and Audio.CancelUI) then
                            Audio:CancelUI(u4.tickHandles[v.N]);
                        end;

                        u4.ticks[v.N] = v.At;
                        u4.tickHandles[v.N] = Audio:PlayUIAt("Tick", v.At);
                    end;
                end;
            else
                u4.dropTicks();
            end;

            return Countdown.Wait(v293, 0.25);
        end;

        u4.dropTicks();
        u4.ticks = {};
        u4.tickHandles = {};
        u4.shownSec = nil;

        return 0.25;
    end;

    State.PhaseChanged:Connect(onPhase);
    State.Changed:Connect(function() -- Line: 1501
        -- upvalues: State (copy), u5 (copy), u11 (copy), refreshVotes (copy)
        if State.Phase() == "Voting" and (u5.Visible or u11.Visible) then
            refreshVotes();
        end;
    end);
    task.spawn(function() -- Line: 1506
        -- upvalues: u5 (copy), u4 (copy)
        while u5.Parent do
            local success, result = pcall(u4.updateTimer);

            if not success then
                warn("[JBS] vote timer:", result);
            end;

            task.wait(not success and 0.5 or result);
        end;
    end);

    if not u3.Mock then
        task.spawn(function() -- Line: 1516
            -- upvalues: Shared (ref), u1 (ref)
            require(Shared.Net).Event("Spotlight").OnClientEvent:Connect(u1.ShowSpotlight);
        end);
    end;

    function u1.OnGameplay(p301) -- Line: 1522
        -- upvalues: u5 (copy), u11 (copy), u4 (copy), showVote (copy), State (copy)
        if not p301 then
            showVote(State.Phase() == "Voting");

            return;
        end;

        u5.Visible = false;
        u11.Visible = false;
        u4.syncBottom();
    end;

    table.insert(u2.StackListeners, function() -- Line: 1531
        -- upvalues: showVote (copy), State (copy)
        showVote(State.Phase() == "Voting");
    end);

    function u1.DevState() -- Line: 1536
        -- upvalues: State (copy), u4 (copy)
        local v302 = State.Current and State.Current.EndsAt or 0;
        local v303 = {};

        for i, v in u4.ticks do
            v303[tostring(i)] = math.floor((v302 - v) * 1000 + 0.5) / 1000;
        end;

        local v304 = {};

        for i, v in u4.countLog or {} do
            v304[tostring(i)] = v;
        end;

        return {
            Timer = u4.shownSec,
            Ticks = v303,
            CountInMs = v304,
            Counting = u4.countToken ~= nil
        };
    end;

    u1.VotePanel = u5;
    u1.Screen = u4;
    local LocalPlayer2 = game:GetService("Players").LocalPlayer;

    if game:GetService("RunService"):IsStudio() and (LocalPlayer2 and not u3.Mock) then
        local BindableFunction = Instance.new("BindableFunction");
        BindableFunction.Name = "JBS_DevVoting";

        function BindableFunction.OnInvoke(p305, p306) -- Line: 1557
            -- upvalues: u4 (copy), Kit (copy), u5 (copy), showVote (copy), State (copy)
            if p305 == "layout" then
                return {
                    Vote = u4.voteLayout,
                    TopInset = Kit.TopInset,
                    Base = { Kit.Base.X, Kit.Base.Y }
                };
            end;

            if p305 ~= "padTest" then
                return nil;
            end;

            local GuiService = game:GetService("GuiService");
            u4.padTest = p306 ~= false;
            GuiService.SelectedObject = nil;
            u5.Visible = false;
            showVote(State.Phase() == "Voting");
            task.wait(1);
            local SelectedObject = GuiService.SelectedObject;
            u4.padTest = nil;

            return not SelectedObject and "nothing selected" or SelectedObject:GetFullName();
        end;

        BindableFunction.Parent = LocalPlayer2;
    end;

    onPhase(State.Phase());
end;

return u1;