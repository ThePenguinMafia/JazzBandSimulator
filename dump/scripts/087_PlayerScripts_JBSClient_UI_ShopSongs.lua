-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local GuiService = game:GetService("GuiService");
local UserInputService = game:GetService("UserInputService");
local TextService = game:GetService("TextService");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local Songs = require(Shared.Songs);
local Products = require(Shared.Products);
local Season = require(Shared.Season);
local SongGroups = require(Shared.SongGroups);
local Covers = require(script.Parent:WaitForChild("Covers"));
local Festive = require(script.Parent:WaitForChild("Festive"));
local ShopArt = require(script.Parent:WaitForChild("ShopArt"));
local v1 = {};
local u2 = UserInputService.TouchEnabled and 3 or 8;

function v1.new(u3, u4, u5, u6) -- Line: 56
    -- upvalues: RunService (copy), Products (copy), Songs (copy), Season (copy), ShopArt (copy), Festive (copy), GuiService (copy), Covers (copy), u2 (copy), SongGroups (copy), TextService (copy)
    local Kit = u3.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local State = u4.State;
    local u7 = RunService:IsStudio();
    local PrioritySongRequest = Products.ByKey.PrioritySongRequest;
    local u8 = Songs.PublicList();
    local u9 = {
        Song = nil,
        Filter = "All",
        Query = "",
        W = 0,
        BarH = 72,
        CardW = 0,
        CardH = 72,
        Cols = 1,
        Open = false,
        Cards = {},
        Heads = {},
        Places = {},
        Order = {},
        Groups = {},
        Chips = {}
    };

    local function options() -- Line: 69
        -- upvalues: Season (ref), u9 (copy)
        return {
            Xmas = Season.Xmas == true,
            Now = workspace:GetServerTimeNow(),
            Filter = u9.Filter,
            Query = u9.Query
        };
    end;

    local u10 = ShopArt.header(u5, "Song requests", 1, "Requests", "Plays next. No vote needed.");
    u9.Saved = Kit.text({
        Name = "SavedRequests",
        Text = "",
        Font = "BodyMedium",
        Size = 15,
        Color = "Success",
        Order = 2,
        Z = 8,
        Dim = UDim2.new(1, 0, 0, 0),
        Auto = Enum.AutomaticSize.Y,
        Parent = u5
    });
    u9.Saved.Visible = false;
    local u11 = new("Frame", {
        Name = "Find",
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        ZIndex = 8,
        Size = UDim2.new(1, 0, 0, 44),
        Parent = u5
    });
    local u12 = new("TextBox", {
        Name = "Search",
        BorderSizePixel = 0,
        ClearTextOnFocus = false,
        Text = "",
        PlaceholderText = "Search songs",
        TextSize = 17,
        Selectable = true,
        ZIndex = 9,
        FontFace = Theme.Font.BodyBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        SelectionImageObject = Kit.SelectionRing,
        Paint = {
            BackgroundColor3 = "PanelHi",
            TextColor3 = "Text",
            PlaceholderColor3 = "TextDim"
        },
        Parent = u11
    }, { Kit.corner(Theme.Radius.Medium), Kit.stroke("Stroke", 1.5, 0.2) });
    local u13 = Kit.pad(0, 12, 0, 12);
    u13.Parent = u12;
    local u14 = Kit.button({
        Name = "Clear",
        Text = "Clear",
        Style = "Ghost",
        TextSize = 15,
        Z = 11,
        Size = UDim2.fromOffset(70, 36),
        Parent = u11,

        OnClick = function() -- Line: 85, Name: OnClick
            -- upvalues: u12 (copy)
            u12.Text = "";
        end
    });
    u14.Visible = false;
    local u15 = new("Frame", {
        Name = "Songs",
        BackgroundTransparency = 1,
        LayoutOrder = 4,
        ZIndex = 8,
        Size = UDim2.new(1, 0, 0, 100),
        Parent = u5
    });
    u9.List = u15;
    local u16 = Kit.text({
        Name = "NoSongs",
        Text = "No song found. Try another word.",
        Font = "BodyMedium",
        Size = 17,
        Color = "TextDim",
        Z = 9,
        Dim = UDim2.new(1, 0, 0, 60),
        X = Enum.TextXAlignment.Center,
        Parent = u15
    });
    u16.Visible = false;
    local u17 = Kit.panel({
        Name = "RequestBar",
        Color = "PanelLift",
        Z = 30,
        Stroke = "Stroke",
        StrokeThickness = 2,
        StrokeTransparency = 0.1,
        Anchor = Vector2.new(0, 1),
        Pos = UDim2.fromScale(0, 1),
        Size = UDim2.new(1, 0, 0, 72),
        Parent = u6.body,
        Radius = Theme.Radius.Medium
    });
    u17.Active = true;
    u17.Visible = false;
    local u18 = new("Frame", {
        Name = "RecordBox",
        BackgroundTransparency = 1,
        ZIndex = 31,
        Parent = u17
    });
    local u19 = ShopArt.record(u18, 31);
    local u20 = Kit.text({
        Name = "SongTitle",
        Text = "",
        Font = "Display",
        Size = 21,
        Color = "Accent",
        Z = 31,
        Wrap = false,
        Dim = UDim2.fromOffset(200, 28),
        Parent = u17
    });
    Kit.scaleDown(u20, 14);
    local u21 = Kit.text({
        Name = "SongInfo",
        Text = "",
        Size = 15,
        Color = "TextDim",
        Z = 31,
        Wrap = false,
        Dim = UDim2.fromOffset(200, 20),
        Parent = u17
    });
    Kit.scaleDown(u21, 12);
    local u22 = Kit.button({
        Name = "Request",
        Text = "",
        Style = "Gold",
        TextSize = 18,
        Z = 32,
        Sound = false,
        Size = UDim2.fromOffset(240, 52),
        Parent = u17
    });
    u9.Ask = u22;
    u22.Activated:Connect(function() -- Line: 107
        -- upvalues: u9 (copy), Songs (ref), u22 (copy), Theme (copy), u6 (copy), Kit (copy), u4 (copy), u3 (copy), State (copy)
        local u23 = u9.Song and Songs.ById[u9.Song];

        if not u23 or u22:GetAttribute("Disabled") then
            return;
        end;

        local v24 = u9.Cards[u23.Id];

        if os.clock() - (u9.WantedAt or -1) < Theme.Motion.Open + 0.2 or v24 and u6.going(v24.Button) then
            return;
        end;

        Kit.sound("Confirm");
        local v25 = u9.BookedList();
        local v26 = u6.pending(u22, function() -- Line: 120
            -- upvalues: u4 (ref), u23 (copy)
            return u4.Actions.Call("RequestSong", {
                songId = u23.Id
            });
        end);

        if v26 and v26.ok then
            local v27;

            if #v25 > 0 then
                v27 = not table.find(v25, u23.Id);
            else
                v27 = false;
            end;

            if v26.data and v26.data.NeedsPurchase then
                u3.Toast("Complete the purchase and " .. u23.Title .. (v27 and " plays after your other requests." or " plays next."), "Info");

                return;
            end;

            local v28;

            if v27 then
                v28 = u23.Title .. " is in line after your other requests!";
            else
                v28 = u23.Title .. " plays next!";
            end;

            u3.Toast(v28, "Success");

            if not u9.Booked or u9.Booked.Profile ~= State.Profile then
                u9.Booked = {
                    Songs = {},
                    Profile = State.Profile
                };
            end;

            if not table.find(u9.Booked.Songs, u23.Id) then
                table.insert(u9.Booked.Songs, u23.Id);
            end;

            u9.Refresh();
        end;
    end);

    if u7 then
        Kit.button({
            Name = "TestGrant",
            Text = "Test grant request (Studio)",
            Style = "Ghost",
            Order = 5,
            TextSize = 13,
            Z = 10,
            NoMinTouch = true,
            Size = UDim2.new(1, 0, 0, 36),
            Parent = u5,

            OnClick = function(p29) -- Line: 142, Name: OnClick
                -- upvalues: u6 (copy), u4 (copy)
                u6.pending(p29, function() -- Line: 143
                    -- upvalues: u4 (ref)
                    return u4.Actions.Call("TestGrant", {
                        key = "PrioritySongRequest"
                    });
                end);
            end
        });
    end;

    function u9.BookedList() -- Line: 151
        -- upvalues: u6 (copy), u9 (copy), State (copy)
        local v30 = {};
        local v31 = u6.credit("PrioritySongRequest");

        if v31 and v31.State == "Queued" then
            local v32;

            if type(v31.SongIds) == "table" then
                v32 = v31.SongIds;
            else
                v32 = { v31.SongId };
            end;

            for _, v in v32 do
                if type(v) == "string" and not table.find(v30, v) then
                    table.insert(v30, v);
                end;
            end;
        end;

        local Booked = u9.Booked;

        if Booked and Booked.Profile == State.Profile then
            for _, v in Booked.Songs do
                if not table.find(v30, v) then
                    table.insert(v30, v);
                end;
            end;
        end;

        return v30;
    end;

    local function infoOf(p33) -- Line: 225
        return string.format("%s · %d BPM", p33.Genre, p33.BPM);
    end;

    function u9.Clear(p34) -- Line: 230
        -- upvalues: u6 (copy), u17 (copy), u9 (copy), Kit (copy), Theme (copy)
        local v35 = p34.AbsolutePosition.Y + p34.AbsoluteSize.Y + 8 - (u6.body.AbsolutePosition.Y + u6.body.AbsoluteSize.Y - u17.AbsoluteSize.Y);

        if u9.BarOn and v35 > 0 then
            local v36 = u6.page.CanvasPosition + Vector2.new(0, v35);

            if Kit.Reduced() then
                u6.page.CanvasPosition = v36;

                return;
            end;

            Kit.tween(u6.page, Theme.Motion.Quick, {
                CanvasPosition = v36
            });
        end;
    end;

    local function paintCard(p37) -- Line: 243
        -- upvalues: u9 (copy), Kit (copy), Festive (ref)
        local v38 = u9.Song == p37.Song.Id;
        Kit.paint(p37.Button, "BackgroundColor3", v38 and "Primary" or "PanelLift");
        Kit.paint(p37.Edge, "Color", v38 and "AccentBright" or (not p37.Xmas and "StrokeSoft" or Festive.IceBlue));
        p37.Edge.Transparency = v38 and 0 or (p37.Xmas and 0.15 or 0.4);
        local v39 = u9.Standing and u9.Standing[p37.Song.Id];
        local Info = p37.Info;
        local v40;

        if v39 then
            v40 = v39.Text;
        else
            local Song = p37.Song;
            v40 = string.format("%s · %d BPM", Song.Genre, Song.BPM);
        end;

        Info.Text = v40;
        Kit.paint(p37.Info, "TextColor3", not v39 and "TextDim" or v39.Ink);
    end;

    local function sizeCard(p41) -- Line: 252
        -- upvalues: u9 (copy)
        local v42 = u9.Places[p41.Song.Id];
        p41.Button.Visible = v42 ~= nil;

        if not v42 then
            return;
        end;

        local Button = p41.Button;
        local Button2 = p41.Button;
        local UDim2_fromOffset_ret = UDim2.fromOffset(v42.X, v42.Y);
        local UDim2_fromOffset_ret2 = UDim2.fromOffset(u9.CardW, u9.CardH);
        Button.Position = UDim2_fromOffset_ret;
        Button2.Size = UDim2_fromOffset_ret2;
        local math_floor_ret = math.floor((u9.CardH - 52) / 2);
        p41.Cover.Position = UDim2.fromOffset(8, math_floor_ret);

        if p41.Flake then
            p41.Flake.Position = UDim2.fromOffset(10, math_floor_ret + 2);
        end;

        local math_ceil_ret = math.ceil(p41.Info.TextSize * 1.3);
        local Title = p41.Title;
        local Title2 = p41.Title;
        local UDim2_fromOffset_ret3 = UDim2.fromOffset(70, 5);
        local UDim2_new_ret = UDim2.new(1, -78, 0, u9.CardH - 5 - math_ceil_ret - 6);
        Title.Position = UDim2_fromOffset_ret3;
        Title2.Size = UDim2_new_ret;
        local Info = p41.Info;
        local Info2 = p41.Info;
        local UDim2_fromOffset_ret4 = UDim2.fromOffset(70, u9.CardH - math_ceil_ret - 6);
        local UDim2_new_ret2 = UDim2.new(1, -78, 0, math_ceil_ret);
        Info.Position = UDim2_fromOffset_ret4;
        Info2.Size = UDim2_new_ret2;
    end;

    local function makeCard(u43) -- Line: 269
        -- upvalues: new (copy), Kit (copy), Theme (copy), Festive (ref), u9 (copy), GuiService (ref), u22 (copy), sizeCard (copy), paintCard (copy), u15 (copy)
        local u44 = new("TextButton", {
            Text = "",
            AutoButtonColor = false,
            BorderSizePixel = 0,
            ZIndex = 9,
            Selectable = true,
            Name = u43.Id,
            SelectionImageObject = Kit.SelectionRing,
            Paint = {
                BackgroundColor3 = "PanelLift"
            }
        }, { Kit.corner(Theme.Radius.Medium) });
        local v45 = {
            Song = u43,
            Button = u44
        };
        local v46;

        if u43.Season == "Xmas" then
            v46 = Festive.On();
        else
            v46 = false;
        end;

        v45.Xmas = v46;
        v45.Edge = Kit.stroke("StrokeSoft", 1.5, 0.4);
        v45.Edge.Parent = u44;
        v45.Cover = new("CanvasGroup", {
            Name = "Cover",
            BorderSizePixel = 0,
            ZIndex = 10,
            Size = UDim2.fromOffset(52, 52),
            BackgroundColor3 = u43.Art[1],
            Parent = u44
        }, { Kit.corner(UDim.new(0, 6)) });
        v45.Title = Kit.text({
            Name = "Title",
            Font = "BodyBold",
            Size = 16,
            Z = 10,
            Text = u43.Title,
            Parent = u44
        });
        v45.Info = Kit.text({
            Name = "Info",
            Text = "",
            Size = 14,
            Z = 10,
            Wrap = false,
            Parent = u44
        });
        Kit.scaleDown(v45.Info, 12);
        u44.Activated:Connect(function() -- Line: 281
            -- upvalues: u9 (ref), u43 (copy), Kit (ref), GuiService (ref), u44 (copy), u22 (ref)
            local v47;

            if u9.Song == u43.Id then
                v47 = nil;
            else
                v47 = u43.Id;
            end;

            u9.Pick(v47);
            Kit.sound("Click");

            if u9.BarOn and GuiService.SelectedObject == u44 then
                GuiService.SelectedObject = u22;
            end;
        end);
        u44.SelectionGained:Connect(function() -- Line: 289
            -- upvalues: u9 (ref), u44 (copy)
            task.defer(u9.Clear, u44);
        end);
        u44.MouseEnter:Connect(function() -- Line: 292
            -- upvalues: u9 (ref), u43 (copy), Kit (ref), u44 (copy)
            if u9.Song ~= u43.Id then
                Kit.paint(u44, "BackgroundColor3", "PanelHi");
            end;
        end);
        u44.MouseLeave:Connect(function() -- Line: 297
            -- upvalues: Kit (ref), u44 (copy), u9 (ref), u43 (copy)
            Kit.paint(u44, "BackgroundColor3", u9.Song == u43.Id and "Primary" or "PanelLift");
        end);
        u9.Cards[u43.Id] = v45;
        sizeCard(v45);
        paintCard(v45);
        u44.Parent = u15;

        return v45;
    end;

    local function drawCover(p48) -- Line: 306
        -- upvalues: Covers (ref), Festive (ref), sizeCard (copy)
        p48.Drawn = true;
        Covers.Draw(p48.Cover, p48.Song, {
            Z = 1,
            NoFrame = true,
            Radius = UDim.new(0, 6)
        });

        if p48.Xmas then
            p48.Flake = Festive.snowflake(p48.Button, 16, 12);
            sizeCard(p48);
        end;
    end;

    local function near(p49) -- Line: 316
        -- upvalues: u15 (copy), u9 (copy), u6 (copy)
        local v50 = u15.AbsoluteSize.X / math.max(1, u9.W);

        if v50 <= 0 then
            return {};
        end;

        local v51 = u6.page.AbsoluteSize.Y / v50;
        local v52 = (u6.page.AbsolutePosition.Y - u15.AbsolutePosition.Y) / v50;
        local v53 = {};

        for _, v in u9.Order do
            local Y = u9.Places[v.Id].Y;

            if Y + u9.CardH >= v52 - p49 * v51 and Y <= v52 + (1 + p49) * v51 then
                table.insert(v53, v);
            end;
        end;

        return v53;
    end;

    local function missing() -- Line: 334
        -- upvalues: near (copy), u9 (copy), makeCard (copy), drawCover (copy)
        for _, v in { 0, 0.8 } do
            local v54 = {};
            local v55 = {};

            for _, v2 in near(v) do
                local v56 = u9.Cards[v2.Id];

                if v56 then
                    if not v56.Drawn then
                        table.insert(v54, v56);
                    end;
                else
                    table.insert(v55, v2);
                end;
            end;

            if #v55 > 0 then
                return v55, makeCard;
            end;

            if #v54 > 0 then
                return v54, drawCover;
            end;
        end;

        return nil;
    end;

    function u9.Watch() -- Line: 354
        -- upvalues: u9 (copy), missing (copy), u2 (ref)
        if not (u9.Open and (not u9.Making and u9.W >= 10)) then
            return;
        end;

        u9.Making = true;
        task.spawn(function() -- Line: 359
            -- upvalues: u9 (ref), missing (ref), u2 (ref)
            while u9.Open do
                local v57, v58 = missing();

                if not v57 then
                    break;
                end;

                for i = 1, math.min(u2, #v57) do
                    local success, result = pcall(v58, v57[i]);

                    if not success then
                        warn("[JBS UI] song card: " .. tostring(result));
                        u9.Making = false;

                        return;
                    end;

                    local _ = i;
                end;

                task.wait();
            end;

            u9.Making = false;
        end);
    end;

    local function barRoom() -- Line: 380
        -- upvalues: u9 (copy)
        return not u9.Song and 0 or u9.BarH + 12;
    end;

    local function place() -- Line: 383
        -- upvalues: u9 (copy), ShopArt (ref), u15 (copy), u16 (copy), u6 (copy), u5 (copy), sizeCard (copy)
        if u9.W < 10 then
            return;
        end;

        u9.Places = {};
        u9.Order = {};
        local v59 = {};
        local v60 = 0;

        for _, v in u9.Groups do
            local v61 = u9.Heads[v.Id];

            if not v61 then
                v61 = ShopArt.header(u15, v.Name, 0, v.Tone);
                v61.Name = "Group_" .. v.Id;
                u9.Heads[v.Id] = v61;
            end;

            v59[v.Id] = true;
            v61.Visible = true;
            v61.Position = UDim2.fromOffset(0, v60);
            v61.Title.Text = string.upper(string.format("%s (%d)", v.Name, #v.Songs));
            local v62 = v60 + 48;

            for i, v2 in v.Songs do
                u9.Places[v2.Id] = {
                    X = (i - 1) % u9.Cols * (u9.CardW + 8),
                    Y = v62 + (i - 1) // u9.Cols * (u9.CardH + 8)
                };
                table.insert(u9.Order, v2);
            end;

            v60 = v62 + (math.ceil(#v.Songs / u9.Cols) * (u9.CardH + 8) - 8 + 14);
        end;

        for i, v in u9.Heads do
            if not v59[i] then
                v.Visible = false;
            end;
        end;

        u16.Visible = #u9.Groups == 0;
        u9.ListH = u16.Visible and 60 or math.max(0, v60 - 14);
        local v63 = u15.AbsoluteSize.X / u9.W;

        if v63 > 0 then
            u9.ListH = math.max(u9.ListH, (u6.page.AbsoluteSize.Y - (u15.AbsolutePosition.Y - u5.AbsolutePosition.Y)) / v63 - (not u9.Song and 0 or u9.BarH + 12));
        end;

        u15.Size = UDim2.new(1, 0, 0, u9.ListH + (not u9.Song and 0 or u9.BarH + 12));

        for _, v in u9.Cards do
            sizeCard(v);
        end;

        task.defer(u9.Watch);
    end;

    local function rebuild() -- Line: 427
        -- upvalues: u9 (copy), SongGroups (ref), u8 (copy), Season (ref), Kit (copy), place (copy)
        u9.Groups = SongGroups.Groups(u8, {
            Xmas = Season.Xmas == true,
            Now = workspace:GetServerTimeNow(),
            Filter = u9.Filter,
            Query = u9.Query
        });
        local v64;

        if u9.Song == nil then
            v64 = false;
        else
            v64 = not SongGroups.Shows(u9.Groups, u9.Song);
        end;

        if v64 then
            u9.Song = nil;
        end;

        for i, v in u9.Chips do
            Kit.setStyle(v, i == (u9.Query ~= "" and "All" or u9.Filter) and "Gold" or "Ghost");
        end;

        place();

        if v64 then
            u9.Refresh();
            u9.ShowBar();
        end;
    end;

    function u9.Show(p65) -- Line: 445
        -- upvalues: u9 (copy), u12 (copy), rebuild (copy)
        u9.Filter = p65;
        u9.Query = "";

        if u12.Text ~= "" then
            u12.Text = "";
        end;

        rebuild();
    end;

    local function freeSaved() -- Line: 172
        -- upvalues: u6 (copy), u9 (copy), State (copy)
        local v66 = u6.entitlement("PrioritySongRequest");
        local v67 = u6.credit("PrioritySongRequest");
        local v68;

        if v67 and type(v67.Free) == "number" then
            v68 = v67.Free;
        else
            v68 = v66 - #u9.BookedList();
        end;

        local Booked = u9.Booked;

        if Booked and (Booked.Profile == State.Profile and (v67 and type(v67.Free) == "number")) then
            for _, v in Booked.Songs do
                if type(v67.SongIds) ~= "table" or not table.find(v67.SongIds, v) then
                    v68 = v68 - 1;
                end;
            end;
        end;

        local math_min_ret = math.min(v68, v66);

        return math.max(0, math_min_ret);
    end;

    local function standing() -- Line: 192
        -- upvalues: State (copy), u9 (copy)
        local v69 = {};
        local v70 = State.Current or {};
        local v71;

        if type(v70.Played) == "table" then
            v71 = v70.Played;
        else
            v71 = type(v70.History) ~= "table" and {} or v70.History;
        end;

        local Session = v70.Session;
        local v72;

        if type(Session) == "table" then
            v72 = Session.SongId or nil;
        else
            v72 = nil;
        end;

        local Ballot = v70.Ballot;
        local v73;

        if type(Ballot) == "table" and type(Ballot.Options) == "table" then
            v73 = Ballot.Options[Ballot.Winner or 0];

            if not v73 then
                if #Ballot.Options == 1 then
                    v73 = Ballot.Options[1] or nil;
                else
                    v73 = nil;
                end;
            end;
        else
            v73 = nil;
        end;

        local v74 = v73 and v73.SongId or nil;
        local v75 = 0;

        for i = #v71, 1, -1 do
            local v76 = v71[i];
            local v77;

            if i == #v71 and (v76 == v72 or v76 == v74) then
                v77 = i;
            else
                v75 = v75 + 1;

                if v69[v76] == nil then
                    v69[v76] = {
                        Ink = "AccentBright",
                        Text = v75 == 1 and "Just played" or string.format("Played %d songs ago", v75),
                        Bar = v75 == 1 and "Just played, plays after other requests" or nil
                    };
                    v77 = i;
                else
                    v77 = i;
                end;
            end;
        end;

        if v74 then
            v69[v74] = {
                Text = "Plays next",
                Ink = "Success"
            };
        end;

        if v72 then
            v69[v72] = {
                Text = "Playing now",
                Ink = "Success"
            };
        end;

        for i, v in u9.BookedList() do
            v69[v] = {
                Ink = "Success",
                Mine = true,
                Text = i == 1 and "Your request, plays next" or "Your request, in line",
                First = i == 1
            };
        end;

        return v69;
    end;

    for i, v in SongGroups.Chips(u8, {
        Xmas = Season.Xmas == true,
        Now = workspace:GetServerTimeNow(),
        Filter = u9.Filter,
        Query = u9.Query
    }) do
        u9.Chips[v.Id] = Kit.button({
            Style = "Ghost",
            TextSize = 16,
            Z = 9,
            Name = "Show_" .. v.Id,
            Text = v.Text,
            Size = UDim2.fromOffset(80, 40),
            Order = i,
            Parent = u11,

            OnClick = function() -- Line: 454, Name: OnClick
                -- upvalues: u9 (copy), v (copy)
                u9.Show(v.Id);
            end
        });
        u9.Chips[v.Id].Label.TextWrapped = false;
        u9.Chips[v.Id]:SetAttribute("Place", i);
    end;

    local u78 = 0;
    u12:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 461
        -- upvalues: u14 (copy), u12 (copy), u13 (copy), u78 (ref), u9 (copy), rebuild (copy)
        u14.Visible = u12.Text ~= "";
        u13.PaddingRight = UDim.new(0, not u14.Visible and 12 or u14.Size.X.Offset + 12);
        u78 = u78 + 1;
        local u79 = u78;
        task.delay(0.15, function() -- Line: 466
            -- upvalues: u79 (copy), u78 (ref), u9 (ref), u12 (ref), rebuild (ref)
            if u79 == u78 and u9.Query ~= u12.Text then
                u9.Query = u12.Text;

                if u9.Query ~= "" then
                    u9.Filter = "All";
                end;

                rebuild();
            end;
        end);
    end);
    u12.Focused:Connect(function() -- Line: 477
        -- upvalues: u6 (copy), u11 (copy)
        u6.jump(u11);
    end);

    local function barShows() -- Line: 482
        -- upvalues: u9 (copy), u6 (copy), u15 (copy), u17 (copy)
        if u9.Open and u9.Song then
            return u15.AbsolutePosition.Y < u6.page.AbsolutePosition.Y + u6.page.AbsoluteSize.Y - u17.AbsoluteSize.Y;
        end;

        return false;
    end;

    function u9.ShowBar() -- Line: 490
        -- upvalues: u9 (copy), u6 (copy), u15 (copy), u17 (copy), Kit (copy), Theme (copy)
        local v80;

        if u9.Open and u9.Song then
            v80 = u15.AbsolutePosition.Y < u6.page.AbsolutePosition.Y + u6.page.AbsoluteSize.Y - u17.AbsoluteSize.Y;
        else
            v80 = false;
        end;

        if v80 == u9.BarOn then
            return;
        end;

        u9.BarOn = v80;

        if not v80 then
            u17.Visible = false;

            return;
        end;

        u17.Visible = true;
        local v81;

        if Kit.Reduced() then
            v81 = UDim2.fromScale(0, 1);
        else
            v81 = UDim2.new(0, 0, 1, 24);
        end;

        u17.Position = v81;
        Kit.tween(u17, Theme.Motion.Quick, {
            Position = UDim2.fromScale(0, 1)
        });
    end;

    function u9.Pick(p82, p83) -- Line: 504
        -- upvalues: u9 (copy), u15 (copy)
        u9.Song = p82;
        u9.Refresh();
        u15.Size = UDim2.new(1, 0, 0, (u9.ListH or 0) + (not u9.Song and 0 or u9.BarH + 12));
        u9.ShowBar();

        if p82 then
            p82 = u9.Cards[p82];
        end;

        if p82 and (p82.Button.Visible and not p83) then
            task.delay(0.05, u9.Clear, p82.Button);
        end;
    end;

    function u9.Want(p84) -- Line: 518
        -- upvalues: Songs (ref), u9 (copy), u12 (copy), makeCard (copy)
        if not Songs.Public(p84) then
            u9.Pick(nil);

            return nil;
        end;

        if u9.Filter ~= "All" or (u9.Query ~= "" or u12.Text ~= "") then
            u9.Show("All");
        end;

        u9.Pick(p84, true);
        u9.WantedAt = os.clock();

        return (u9.Cards[p84] or makeCard(Songs.ById[p84])).Button;
    end;

    local function fillBar() -- Line: 530
        -- upvalues: u9 (copy), Songs (ref), u19 (copy), u6 (copy), u20 (copy), u21 (copy), Kit (copy), u22 (copy), freeSaved (copy), PrioritySongRequest (copy), u7 (copy)
        local v85 = u9.Song and Songs.ById[u9.Song];
        u19.Set(v85);
        local v86 = u6.entitlement("PrioritySongRequest");
        local v87;

        if v85 then
            v87 = u9.Standing[v85.Id];
        else
            v87 = v85;
        end;

        if v85 then
            u20.Text = v85.Title;
            local v88;

            if v87 then
                v88 = v87.Bar or v87.Text;
            else
                v88 = string.format("%s · %d BPM", v85.Genre, v85.BPM);
            end;

            u21.Text = v88;
            Kit.paint(u21, "TextColor3", not v87 and "TextDim" or v87.Ink);
        end;

        if not u22:GetAttribute("Pending") then
            local v89;

            if v87 == nil then
                v89 = false;
            else
                v89 = v87.Mine == true;
            end;

            local v90 = v86 <= 0 and 0 or freeSaved();
            Kit.setButtonText(u22, v89 and v87.First and "✓ Plays next" or (v89 and "✓ In line" or (v90 > 0 and "Use a saved request" or (PrioritySongRequest.Id == 0 and not u7 and "Coming soon" or "Request · " .. u6.price(PrioritySongRequest)))));
            Kit.setStyle(u22, v89 and "Ghost" or "Gold");
            Kit.setEnabled(u22, not v89 and ((v90 > 0 or PrioritySongRequest.Id ~= 0) and true or u7));
        end;
    end;

    function u9.Refresh() -- Line: 552
        -- upvalues: u9 (copy), standing (copy), paintCard (copy), fillBar (copy), u6 (copy), Songs (ref), freeSaved (copy)
        u9.Standing = standing();

        for _, v in u9.Cards do
            paintCard(v);
        end;

        fillBar();
        local v91 = u6.entitlement("PrioritySongRequest");
        local v92 = {};

        if v91 > 0 then
            for _, v in u9.BookedList() do
                local v93 = Songs.ById[v];

                if v93 then
                    table.insert(v92, v93.Title);
                end;
            end;
        end;

        local v94 = v91 <= 0 and 0 or freeSaved();
        local v95;

        if #v92 == 1 then
            v95 = v92[1] .. " plays next.";
        elseif #v92 == 2 then
            v95 = string.format("%s plays next, then %s.", v92[1], v92[2]);
        elseif #v92 > 2 then
            v95 = string.format("%s plays next, then %d more of yours.", v92[1], #v92 - 1);
        else
            v95 = nil;
        end;

        local Saved = u9.Saved;
        local v96;

        if v95 then
            v96 = v95 .. (v94 <= 0 and "" or string.format(" (%d more saved)", v94));
        else
            v96 = v91 <= 0 and "" or string.format("%d saved request%s. Pick a song to use %s.", v91, v91 == 1 and "" or "s", v91 == 1 and "it" or "one");
        end;

        Saved.Text = v96;
        u9.Saved.Visible = u9.Saved.Text ~= "";
    end;

    function u9.SetOpen(p97) -- Line: 579
        -- upvalues: u9 (copy), u12 (copy)
        u9.Open = p97;
        u9.ShowBar();

        if p97 then
            u9.Watch();

            return;
        end;

        if u12:IsFocused() then
            u12:ReleaseFocus();
        end;
    end;

    function u9.Target() -- Line: 590
        -- upvalues: near (copy), u9 (copy), u22 (copy), Songs (ref)
        local v98 = near(0);

        if u9.BarOn and (u9.Song and (not u22:GetAttribute("Disabled") and table.find(v98, Songs.ById[u9.Song]))) then
            return u22;
        end;

        local v99 = v98[1];

        if v99 then
            v99 = u9.Cards[v99.Id];
        end;

        if v99 then
            return v99.Button;
        end;

        return u9.Chips.All;
    end;

    State.Changed:Connect(function(p100, p101) -- Line: 599
        -- upvalues: u9 (copy)
        if u9.Open and (p101 == nil or (p100.History ~= p101.History or (p100.Played ~= p101.Played or (p100.Session ~= p101.Session or p100.Phase ~= p101.Phase)))) then
            u9.Refresh();
        end;
    end);

    local function wordW(u102, u103) -- Line: 606
        -- upvalues: TextService (ref)
        local success, result = pcall(function() -- Line: 607
            -- upvalues: TextService (ref), u102 (copy), u103 (copy)
            return TextService:GetTextSize(u102, u103, Enum.Font.BuilderSansBold, Vector2.new(100000, 100000)).X;
        end);

        if success and result > 0 then
            return result;
        end;

        return #u102 * u103 * 0.58;
    end;

    function u9.Layout(p104, p105) -- Line: 613
        -- upvalues: u9 (copy), u10 (copy), Kit (copy), u12 (copy), u14 (copy), TextService (ref), u11 (copy), u18 (copy), u20 (copy), u21 (copy), u22 (copy), u17 (copy), place (copy)
        u9.W = p104;
        u10.Visible = p105 >= 340;
        local v106 = Kit.MinTouch or 0;
        local math_max_ret = math.max(40, v106);
        local math_max_ret2 = math.max(16, Kit.MinText);
        u12.TextSize = math.max(17, Kit.MinBody);
        local v107;

        if p104 < 480 then
            v107 = p104;
        else
            local math_clamp_ret = math.clamp(p104 * 0.28, 200, 300);
            v107 = math.floor(math_clamp_ret);
        end;

        local UDim2_new_ret = UDim2.new();
        local UDim2_fromOffset_ret = UDim2.fromOffset(v107, math_max_ret);
        u12.Position = UDim2_new_ret;
        u12.Size = UDim2_fromOffset_ret;
        local math_max_ret3 = math.max(70, v106);
        local UDim2_fromOffset = UDim2.fromOffset;
        local v108 = (math_max_ret - math.max(36, v106)) / 2;
        local v109 = UDim2_fromOffset(v107 - math_max_ret3 - 4, (math.floor(v108)));
        local UDim2_fromOffset_ret2 = UDim2.fromOffset(math_max_ret3, 36);
        u14.Position = v109;
        u14.Size = UDim2_fromOffset_ret2;
        local v110 = {};

        for _, v in u9.Chips do
            table.insert(v110, v);
        end;

        table.sort(v110, function(p111, p112) -- Line: 630
            return p111:GetAttribute("Place") < p112:GetAttribute("Place");
        end);
        local v113 = v107 + 8;
        local v114 = 0;

        for _, v in v110 do
            local Text = v.Label.Text;
            local success, result = pcall(function() -- Line: 607
                -- upvalues: TextService (ref), Text (copy), math_max_ret2 (copy)
                return TextService:GetTextSize(Text, math_max_ret2, Enum.Font.BuilderSansBold, Vector2.new(100000, 100000)).X;
            end);

            if not success or result <= 0 then
                result = #Text * math_max_ret2 * 0.58;
            end;

            local v115 = math.ceil(result) + 26;
            local math_max_ret4 = math.max(v106, 48, v115);

            if v113 > 0 and p104 < v113 + math_max_ret4 then
                v114 = v114 + math_max_ret + 8;
                v113 = 0;
            end;

            local UDim2_fromOffset_ret3 = UDim2.fromOffset(v113, v114);
            local UDim2_fromOffset_ret4 = UDim2.fromOffset(math_max_ret4, math_max_ret);
            v.Position = UDim2_fromOffset_ret3;
            v.Size = UDim2_fromOffset_ret4;
            v113 = v113 + (math_max_ret4 + 8);
        end;

        u11.Size = UDim2.new(1, 0, 0, v114 + math_max_ret);
        u9.Cols = p104 < 520 and 1 or (p104 < 900 and 2 or 3);
        u9.CardW = math.floor((p104 - (u9.Cols - 1) * 8) / u9.Cols);
        local v116 = math.max(16, Kit.MinBody) * 2 * 1.22 + 5 + 2 + math.max(14, Kit.MinText) * 1.3 + 6;
        u9.CardH = math.ceil(v116);
        local math_max_ret4 = math.max(52, v106);

        if p104 < 560 then
            u9.BarH = math_max_ret4 + 74 + 8;
            local UDim2_fromOffset_ret3 = UDim2.fromOffset(8, 8);
            local UDim2_fromOffset_ret4 = UDim2.fromOffset(84, 60);
            u18.Position = UDim2_fromOffset_ret3;
            u18.Size = UDim2_fromOffset_ret4;
            local UDim2_fromOffset_ret5 = UDim2.fromOffset(102, 8);
            local UDim2_new_ret2 = UDim2.new(1, -112, 0, 40);
            u20.Position = UDim2_fromOffset_ret5;
            u20.Size = UDim2_new_ret2;
            local UDim2_fromOffset_ret6 = UDim2.fromOffset(102, 48);
            local UDim2_new_ret3 = UDim2.new(1, -112, 0, 20);
            u21.Position = UDim2_fromOffset_ret6;
            u21.Size = UDim2_new_ret3;
            local Vector2_new_ret = Vector2.new(0, 1);
            local UDim2_new_ret4 = UDim2.new(0, 8, 1, -8);
            local UDim2_new_ret5 = UDim2.new(1, -16, 0, math_max_ret4);
            u22.AnchorPoint = Vector2_new_ret;
            u22.Position = UDim2_new_ret4;
            u22.Size = UDim2_new_ret5;
        else
            u9.BarH = math.max(math_max_ret4, 60) + (p105 < 300 and 8 or 14);
            local math_clamp_ret = math.clamp(p104 * 0.3, 200, 280);
            local math_floor_ret = math.floor(math_clamp_ret);
            local UDim2_fromOffset_ret3 = UDim2.fromOffset(8, (math.floor((u9.BarH - 60) / 2)));
            local UDim2_fromOffset_ret4 = UDim2.fromOffset(90, 60);
            u18.Position = UDim2_fromOffset_ret3;
            u18.Size = UDim2_fromOffset_ret4;
            local math_floor_ret2 = math.floor((u9.BarH - 60) / 2);
            local UDim2_fromOffset_ret5 = UDim2.fromOffset(110, math_floor_ret2);
            local UDim2_new_ret2 = UDim2.new(1, -(math_floor_ret + 110 + 24), 0, 40);
            u20.Position = UDim2_fromOffset_ret5;
            u20.Size = UDim2_new_ret2;
            local UDim2_fromOffset_ret6 = UDim2.fromOffset(110, math_floor_ret2 + 40);
            local UDim2_new_ret3 = UDim2.new(1, -(math_floor_ret + 110 + 24), 0, 20);
            u21.Position = UDim2_fromOffset_ret6;
            u21.Size = UDim2_new_ret3;
            local Vector2_new_ret = Vector2.new(1, 0.5);
            local UDim2_new_ret4 = UDim2.new(1, -10, 0.5, 0);
            local UDim2_fromOffset_ret7 = UDim2.fromOffset(math_floor_ret, math_max_ret4);
            u22.AnchorPoint = Vector2_new_ret;
            u22.Position = UDim2_new_ret4;
            u22.Size = UDim2_fromOffset_ret7;
        end;

        u17.Size = UDim2.new(1, 0, 0, u9.BarH);
        place();
    end;

    rebuild();

    if u7 then
        u15:GetAttributeChangedSignal("DevPick"):Connect(function() -- Line: 678
            -- upvalues: u15 (copy), u9 (copy), Songs (ref)
            local Attribute = u15:GetAttribute("DevPick");

            if Attribute ~= nil then
                u15:SetAttribute("DevPick", nil);
                local Pick = u9.Pick;

                if not Songs.Public(Attribute) then
                    Attribute = nil;
                end;

                Pick(Attribute);
            end;
        end);
        u15:GetAttributeChangedSignal("DevFilter"):Connect(function() -- Line: 685
            -- upvalues: u15 (copy), u9 (copy)
            local Attribute = u15:GetAttribute("DevFilter");

            if Attribute ~= nil then
                u15:SetAttribute("DevFilter", nil);
                u9.Show(Attribute);
            end;
        end);
        u15:GetAttributeChangedSignal("DevSearch"):Connect(function() -- Line: 692
            -- upvalues: u15 (copy), u12 (copy)
            local Attribute = u15:GetAttribute("DevSearch");

            if Attribute ~= nil then
                u15:SetAttribute("DevSearch", nil);
                u12.Text = Attribute;
            end;
        end);
    end;

    function u9.DevState() -- Line: 702
        -- upvalues: u9 (copy), u8 (copy), u22 (copy), u21 (copy)
        local v117 = {};
        local v118 = 0;
        local v119 = 0;
        local v120 = {};

        for i, v in u9.Groups do
            v117[i] = v.Name .. " " .. #v.Songs;
        end;

        for i, v in u9.Cards do
            v118 = v118 + 1;
            v119 = v119 + (v.Drawn and 1 or 0);

            if v.Button.Visible and not v.Title.TextFits then
                table.insert(v120, i);
            end;
        end;

        return {
            Groups = v117,
            Book = #u8,
            Shown = #u9.Order,
            Made = v118,
            Covers = v119,
            Cut = v120,
            Making = u9.Making == true,
            Filter = u9.Filter,
            Query = u9.Query,
            Song = u9.Song,
            Bar = u9.BarOn == true,
            Button = u22.Label.Text,
            ButtonOff = u22:GetAttribute("Disabled") == true,
            Info = u21.Text,
            Saved = u9.Saved.Text,
            Cols = u9.Cols,
            Card = { u9.CardW, u9.CardH }
        };
    end;

    return u9;
end;

return v1;