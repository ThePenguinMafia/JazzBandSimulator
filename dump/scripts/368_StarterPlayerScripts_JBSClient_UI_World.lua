-- Decompiled with Potassium's decompiler.

local ProximityPromptService = game:GetService("ProximityPromptService");
local MarketplaceService = game:GetService("MarketplaceService");
local RunService = game:GetService("RunService");
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Songs = require(Shared.Songs);
local SongGroups = require(Shared.SongGroups);
local Products = require(Shared.Products);
local Chairs = require(Shared.Chairs);
local Timing = require(Shared.Timing);
local FireWord = require(script.Parent:WaitForChild("FireWord"));
local u1 = {};
local u2 = { {
        Id = "Classic",
        Text = "Classic"
    }, {
        Id = "Noir",
        Text = "Noir"
    }, {
        Id = "Sepia",
        Text = "Sepia"
    }, {
        Id = "Technicolor",
        Text = "Technicolor"
    } };
local u3 = {
    Noir = {
        Saturation = -1,
        Contrast = 0.25,
        Brightness = -0.02,
        TintColor = Color3.new(1, 1, 1)
    },
    Sepia = {
        Saturation = -0.6,
        Contrast = 0.1,
        Brightness = 0,
        TintColor = Color3.fromRGB(255, 226, 190)
    },
    Technicolor = {
        Saturation = 0.45,
        Contrast = 0.15,
        Brightness = 0.01,
        TintColor = Color3.fromRGB(255, 246, 236)
    }
};

function u1.Start(u4, u5) -- Line: 40
    -- upvalues: SongGroups (copy), Songs (copy), u1 (copy), Products (copy), RunService (copy), MarketplaceService (copy), Chairs (copy), Timing (copy), FireWord (copy), u2 (copy), u3 (copy), ProximityPromptService (copy)
    local Kit = u4.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local State = u5.State;
    local u6 = {
        previewing = nil,
        look = "Classic"
    };
    local Gameplay = u5.Gameplay;

    local function callGameplay(p7, ...) -- Line: 49
        -- upvalues: Gameplay (copy)
        if not (Gameplay and Gameplay[p7]) then
            return false, nil;
        end;

        local v8, v9, v10 = pcall(Gameplay[p7], Gameplay, ...);

        if v8 then
            return v9 ~= false, v10;
        end;

        warn("[JBS UI] Gameplay." .. p7 .. " failed: " .. tostring(v9));

        return false, nil;
    end;

    local function songBusy() -- Line: 60
        -- upvalues: State (copy)
        local v11 = State.Phase();

        return v11 == "Prepare" and true or (v11 == "Performing" and true or State.EncoreOn());
    end;

    local function songList(p12, u13, p14, p15) -- Line: 68
        -- upvalues: Kit (copy), SongGroups (ref), Songs (ref), new (copy), Theme (copy)
        local v16 = Kit.grid(p14 or UDim2.new(1, -8, 0, 64), 8);
        v16.HorizontalAlignment = Enum.HorizontalAlignment.Left;
        v16.Parent = p12;
        local v17 = {};

        for i, v in SongGroups.ByTitle(p15 or Songs.List) do
            local v18 = new("TextButton", {
                Text = "",
                AutoButtonColor = false,
                BorderSizePixel = 0,
                ZIndex = 9,
                Selectable = true,
                Name = v.Id,
                LayoutOrder = i,
                SelectionImageObject = Kit.SelectionRing,
                Paint = {
                    BackgroundColor3 = "PanelLift"
                },
                Parent = p12
            }, { Kit.corner(Theme.Radius.Medium), Kit.stroke("StrokeSoft", 1.5, 0.4) });
            new("Frame", {
                BorderSizePixel = 0,
                ZIndex = 10,
                Size = UDim2.new(0, 8, 1, -16),
                Position = UDim2.fromOffset(8, 8),
                BackgroundColor3 = Color3.new(1, 1, 1),
                Parent = v18
            }, { Kit.corner(Theme.Radius.Pill), Kit.gradient(v.Art[1], v.Art[2] or v.Art[1], 90) });
            Kit.text({
                Font = "BodyBold",
                Size = 15,
                Z = 10,
                Truncate = true,
                Wrap = false,
                Text = v.Title,
                Dim = UDim2.new(1, -56, 0, 22),
                Pos = UDim2.fromOffset(24, 8),
                Parent = v18
            });
            Kit.text({
                Size = 13,
                Color = "TextDim",
                Z = 10,
                Truncate = true,
                Wrap = false,
                Text = string.format("%s · %d BPM · %s", v.Genre, v.BPM, v.Key),
                Dim = UDim2.new(1, -30, 0, 20),
                Pos = UDim2.fromOffset(24, 32),
                Parent = v18
            });
            local v19 = Kit.text({
                Text = "★",
                Font = "BodyBold",
                Size = 18,
                Color = "AccentBright",
                Z = 10,
                Dim = UDim2.fromOffset(24, 24),
                Anchor = Vector2.new(1, 0),
                Pos = UDim2.new(1, -8, 0, 6),
                X = Enum.TextXAlignment.Center,
                Parent = v18
            });
            v19.Name = "Fav";
            v19.Visible = false;
            v18.Activated:Connect(function() -- Line: 84
                -- upvalues: Kit (ref), u13 (copy), v (copy)
                Kit.sound("Click");
                u13(v.Id);
            end);
            v17[v.Id] = v18;
        end;

        return v17, v16;
    end;

    local function favorites() -- Line: 92
        -- upvalues: State (copy)
        local Profile = State.Profile;

        return Profile and (type(Profile.Favorites) == "table" and Profile.Favorites) or {};
    end;

    local function showStars(p20) -- Line: 96
        -- upvalues: State (copy)
        local Profile = State.Profile;
        local v21 = Profile and type(Profile.Favorites) == "table" and (Profile.Favorites or {}) or {};

        for i, v in p20 or {} do
            local Fav = v:FindFirstChild("Fav");

            if Fav then
                Fav.Visible = v21[i] == true;
            end;
        end;
    end;

    local function highlight(p22, p23) -- Line: 105
        -- upvalues: Kit (copy)
        for i, v in p22 do
            local v24 = i == p23;
            Kit.paint(v, "BackgroundColor3", v24 and "Primary" or "PanelLift");
            local v25 = v:FindFirstChildOfClass("UIStroke");

            if v25 then
                Kit.paint(v25, "Color", v24 and "AccentBright" or "StrokeSoft");
                v25.Transparency = v24 and 0 or 0.4;
            end;
        end;
    end;

    local u26 = u4.Window({
        Name = "Jukebox",
        Title = "The Jukebox",
        Subtitle = "Preview any song in the club\'s book, or nominate one to play next.",
        MaxSize = Vector2.new(980, 640),

        OnOpen = function() -- Line: 119, Name: OnOpen
            -- upvalues: u1 (ref)
            u1.RefreshJukebox();
        end,

        OnClose = function() -- Line: 122, Name: OnClose
            -- upvalues: u1 (ref)
            u1.StopPreview();
        end
    });
    local v27 = new("Frame", {
        Name = "Filter",
        BackgroundTransparency = 1,
        ZIndex = 7,
        Size = UDim2.new(1, 0, 0, 56),
        Parent = u26.Body
    });
    u6.jukeFilter = "All";
    local u29, v30 = Kit.segmented({
        Name = "FilterTabs",
        Value = "All",
        Options = { {
                Id = "All",
                Text = "All songs"
            }, {
                Id = "Favorites",
                Text = "★ Favourites"
            } },

        OnChanged = function(p28) -- Line: 128, Name: OnChanged
            -- upvalues: u6 (copy), u1 (ref)
            u6.jukeFilter = p28;
            u1.RefreshJukebox();
        end
    });
    u29.Size = UDim2.new(0.44, -6, 0, 56);
    u29.Parent = v27;
    u6.setJukeFilter = v30;
    u6.jukeFav = Kit.button({
        Name = "Favourite",
        Text = "☆ Favourite",
        Style = "Ghost",
        TextSize = 15,
        Z = 8,
        Sound = false,
        Pos = UDim2.new(0.44, 6, 0, 0),
        Size = UDim2.new(0.28, -12, 1, 0),
        Parent = v27,

        OnClick = function() -- Line: 135, Name: OnClick
            -- upvalues: u1 (ref), u6 (copy)
            u1.ToggleFavorite(u6.jukeSel);
        end
    });
    local u31 = Kit.scroll({
        Name = "Songs",
        Kind = "List",
        Pos = UDim2.fromOffset(0, 64),
        Size = UDim2.new(1, 0, 1, -134),
        Parent = u26.Body
    });
    u31.ZIndex = 7;
    Kit.pad(2, 10, 8, 2).Parent = u31;
    u6.jukeSel = (SongGroups.ByTitle(Songs.List)[1] or Songs.List[1]).Id;
    local v33, v34 = songList(u31, function(p32) -- Line: 143
        -- upvalues: u6 (copy), u1 (ref)
        u6.jukeSel = p32;
        u1.RefreshJukebox();
    end, UDim2.new(0.5, -6, 0, 64));
    u6.jukeButtons = v33;
    u6.jukeGrid = v34;
    local u35 = new("Frame", {
        BackgroundTransparency = 1,
        ZIndex = 7,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        Size = UDim2.new(1, 0, 0, 60),
        Parent = u26.Body
    });
    local PrioritySongRequest = Products.ByKey.PrioritySongRequest;
    local u36 = RunService:IsStudio();

    if PrioritySongRequest.Id ~= 0 and not u5.Mock then
        task.spawn(function() -- Line: 151
            -- upvalues: MarketplaceService (ref), PrioritySongRequest (copy), u6 (copy), u1 (ref)
            local success, result = pcall(function() -- Line: 152
                -- upvalues: MarketplaceService (ref), PrioritySongRequest (ref)
                return MarketplaceService:GetProductInfoAsync(PrioritySongRequest.Id, Enum.InfoType.Product);
            end);

            if success and (type(result) == "table" and type(result.PriceInRobux) == "number") then
                u6.nomPrice = result.PriceInRobux;
                u1.RefreshJukebox();
            end;
        end);
    end;

    u6.jukeNow = Kit.text({
        Text = "",
        Font = "BodyMedium",
        Size = 15,
        Color = "TextDim",
        Z = 8,
        Dim = UDim2.new(1, -530, 1, 0),
        Parent = u35
    });
    u6.jukeNom = Kit.button({
        Name = "Nominate",
        Text = "Nominate",
        Style = "Gold",
        TextSize = 16,
        Z = 8,
        Sound = false,
        Anchor = Vector2.new(1, 0.5),
        Pos = UDim2.new(1, -350, 0.5, 0),
        Size = UDim2.fromOffset(170, 56),
        Parent = u35,

        OnClick = function() -- Line: 165, Name: OnClick
            -- upvalues: u1 (ref), u6 (copy)
            u1.Nominate(u6.jukeSel);
        end
    });
    u6.jukePlay = Kit.button({
        Text = "Preview",
        Style = "Secondary",
        Z = 8,
        Anchor = Vector2.new(1, 0.5),
        Pos = UDim2.new(1, -170, 0.5, 0),
        Size = UDim2.fromOffset(170, 56),
        Parent = u35,

        OnClick = function() -- Line: 168, Name: OnClick
            -- upvalues: u1 (ref), u6 (copy)
            u1.Preview(u6.jukeSel);
        end
    });
    u6.jukeStop = Kit.button({
        Text = "Stop",
        Style = "Ghost",
        Z = 8,
        Anchor = Vector2.new(1, 0.5),
        Pos = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.fromOffset(160, 56),
        Parent = u35,

        OnClick = function() -- Line: 171, Name: OnClick
            -- upvalues: u1 (ref)
            u1.StopPreview();
            u1.RefreshJukebox();
        end
    });

    function u26.OnLayout(p37) -- Line: 178
        -- upvalues: u6 (copy), u35 (copy), u31 (copy), u29 (copy), Kit (copy)
        local v38 = p37 < 640;
        local jukeGrid = u6.jukeGrid;
        local v39;

        if v38 then
            v39 = UDim2.new(1, -8, 0, 64);
        else
            v39 = UDim2.new(0.5, -6, 0, 64);
        end;

        jukeGrid.CellSize = v39;
        local v40 = v38 and 120 or 60;
        u35.Size = UDim2.new(1, 0, 0, v40);
        u31.Size = UDim2.new(1, 0, 1, -(v40 + 64 + 10));
        local jukeNow = u6.jukeNow;
        local v41;

        if v38 then
            v41 = UDim2.new(1, 0, 0, 58);
        else
            v41 = UDim2.new(1, -530, 1, 0);
        end;

        jukeNow.Size = v41;
        local v42;

        if v38 then
            v42 = Enum.TextYAlignment.Top;
        else
            v42 = Enum.TextYAlignment.Center;
        end;

        u6.jukeNow.TextYAlignment = v42;
        local Opt_Favorites = u29:FindFirstChild("Opt_Favorites", true);

        if Opt_Favorites then
            Kit.setButtonText(Opt_Favorites, v38 and "Favourites" or "★ Favourites");
        end;

        for i, v in { u6.jukeNom, u6.jukePlay, u6.jukeStop } do
            if v38 then
                v.AnchorPoint = Vector2.new(0, 1);
                v.Position = UDim2.new((i - 1) / 3, 8 * (i - 1) / 3, 1, 0);
                v.Size = UDim2.new(0.3333333333333333, -5.333333333333333, 0, 56);
            else
                v.AnchorPoint = Vector2.new(1, 0.5);
                v.Position = UDim2.new(1, ({ -350, -170, 0 })[i], 0.5, 0);
                v.Size = UDim2.fromOffset(i == 3 and 160 or 170, 56);
            end;
        end;
    end;

    u26.Relayout();

    function u1.Preview(p43) -- Line: 206
        -- upvalues: State (copy), u4 (copy), callGameplay (copy), u6 (copy), u1 (ref)
        local v44 = State.Phase();

        if (v44 == "Prepare" or v44 == "Performing") and true or State.EncoreOn() then
            u4.Toast("Previews pause while the band is playing.", "Info");

            return;
        end;

        local v45, v46 = callGameplay("PreviewSong", p43);

        if v45 then
            u6.previewing = p43;
        else
            u4.Toast(type(v46) ~= "string" and "Previews are not available right now." or v46, "Error");
        end;

        u1.RefreshJukebox();
        u1.RefreshMuseum();
    end;

    function u1.StopPreview() -- Line: 220
        -- upvalues: u6 (copy), callGameplay (copy)
        if u6.previewing then
            callGameplay("StopPreview");
            u6.previewing = nil;
        end;
    end;

    function u1.RefreshJukebox() -- Line: 226
        -- upvalues: highlight (copy), u6 (copy), showStars (copy), State (copy), Songs (ref), Kit (copy), PrioritySongRequest (copy), u36 (copy)
        highlight(u6.jukeButtons, u6.jukeSel);
        showStars(u6.jukeButtons);
        local Profile = State.Profile;
        local v47 = Profile and (type(Profile.Favorites) == "table" and Profile.Favorites) or {};
        local v48 = u6.jukeFilter == "Favorites";
        local v49 = 0;

        for i, v in u6.jukeButtons do
            v.Visible = not v48 or v47[i] == true;

            if v.Visible then
                v49 = v49 + 1;
            end;
        end;

        u6.setJukeFilter(u6.jukeFilter);
        local v50 = Songs.ById[u6.jukeSel];
        local v51 = u6.previewing and Songs.ById[u6.previewing];
        local v52 = v47[u6.jukeSel] == true;
        Kit.setButtonText(u6.jukeFav, v52 and "★ Favourite" or "☆ Favourite");
        Kit.setStyle(u6.jukeFav, v52 and "Gold" or "Ghost");
        local jukeNow = u6.jukeNow;
        local v53;

        if v51 then
            v53 = "Now previewing: " .. v51.Title;
        else
            local v54 = State.Phase();
            v53 = (v54 == "Prepare" or v54 == "Performing" or State.EncoreOn()) and "The band is on: previews pause until the song ends." or (v48 and v49 == 0 and "No favourites yet. Pick a song under All songs and press ☆ Favourite." or (v50 and v50.Blurb or ""));
        end;

        jukeNow.Text = v53;
        local setEnabled = Kit.setEnabled;
        local jukePlay = u6.jukePlay;
        local v55 = State.Phase();
        setEnabled(jukePlay, not ((v55 == "Prepare" or v55 == "Performing") and true or State.EncoreOn()));
        Kit.setEnabled(u6.jukeStop, u6.previewing ~= nil);
        local Profile2 = State.Profile;
        local v56 = Profile2 and Profile2.Entitlements and (tonumber(Profile2.Entitlements.PrioritySongRequest) or 0) or 0;
        local v57 = Profile2 and Profile2.Credits and Profile2.Credits.PrioritySongRequest;
        local v58;

        if v56 > 0 and (v57 and v57.State == "Queued") then
            if type(v57.SongIds) == "table" then
                v58 = v57.SongIds;
            else
                v58 = { v57.SongId };
            end;
        else
            v58 = {};
        end;

        local table_find_ret = table.find(v58, u6.jukeSel);
        local v59 = table_find_ret ~= nil;
        local v60;

        if v57 and type(v57.Free) == "number" then
            v60 = math.min(v57.Free, v56);
        else
            v60 = v56 - #v58;
        end;

        local math_max_ret = math.max(0, v60);
        local v61 = Songs.Public(u6.jukeSel);
        Kit.setButtonText(u6.jukeNom, v59 and table_find_ret == 1 and "✓ Plays next" or (v59 and "✓ In line" or (math_max_ret > 0 and "Nominate (saved)" or (PrioritySongRequest.Id == 0 and not u36 and "Coming soon" or "Nominate · R$ " .. Kit.Format.Number(u6.nomPrice or PrioritySongRequest.Price)))));
        Kit.setStyle(u6.jukeNom, v59 and "Ghost" or "Gold");
        Kit.setEnabled(u6.jukeNom, v61 and not (v59 or u6.nomBusy) and ((math_max_ret > 0 or PrioritySongRequest.Id ~= 0) and true or u36));
    end;

    function u1.Nominate(p62) -- Line: 269
        -- upvalues: Songs (ref), u6 (copy), Kit (copy), State (copy), u5 (copy), u4 (copy), u1 (ref)
        local v63 = Songs.ById[p62];

        if not v63 or u6.nomBusy then
            return;
        end;

        u6.nomBusy = true;
        Kit.setEnabled(u6.jukeNom, false);
        local Profile = State.Profile;
        local v64 = Profile and Profile.Credits and Profile.Credits.PrioritySongRequest;
        local v65 = v64 and v64.State == "Queued" and (type(v64.SongIds) == "table" and #v64.SongIds or 1 or 0) or 0;
        local v66 = u5.Actions.Call("RequestSong", {
            songId = p62
        });
        u6.nomBusy = false;

        if v66 and v66.ok then
            Kit.sound("Confirm");
            local v67 = v65 > 0 and " plays after your other requests" or " plays next";

            if v66.data and v66.data.NeedsPurchase then
                u4.Toast("Complete the purchase and " .. v63.Title .. v67 .. ".", "Info");
            else
                u4.Toast(v63.Title .. v67 .. "!", "Success");
            end;
        else
            u4.Toast(v66 and v66.err or "Nominations are not available right now.", "Error");
        end;

        u1.RefreshJukebox();
    end;

    function u1.ToggleFavorite(p68) -- Line: 296
        -- upvalues: Songs (ref), u6 (copy), State (copy), u5 (copy), u4 (copy), Kit (copy), u1 (ref)
        if not Songs.ById[p68] or u6.favBusy then
            return;
        end;

        local Profile = State.Profile;
        local v69 = (Profile and type(Profile.Favorites) == "table" and (Profile.Favorites or {}) or {})[p68] ~= true;
        u6.favBusy = true;
        local v70 = u5.Actions.Call("Favorite", {
            songId = p68,
            on = v69
        });
        u6.favBusy = false;

        if not (v70 and v70.ok) then
            u4.Toast(v70 and v70.err or "Favourites are not available right now.", "Error");

            return;
        end;

        Kit.sound(v69 and "Coin" or "Click");
        local Profile2 = State.Profile;

        if Profile2 then
            Profile2.Favorites = type(Profile2.Favorites) ~= "table" and {} or Profile2.Favorites;
            Profile2.Favorites[p68] = v69 and true or nil;
        end;

        u1.RefreshJukebox();
    end;

    local u72 = u4.Window({
        Name = "Museum",
        Title = "Hall of Records",
        Subtitle = "The stories behind the songs in the voting pool.",
        MaxSize = Vector2.new(1100, 660),

        OnOpen = function(p71) -- Line: 320, Name: OnOpen
            -- upvalues: Songs (ref), u6 (copy), u1 (ref)
            if p71 and (p71.SongId and Songs.ById[p71.SongId]) then
                u6.museumSel = p71.SongId;
            end;

            u1.RefreshMuseum();
        end,

        OnClose = function() -- Line: 326, Name: OnClose
            -- upvalues: u1 (ref)
            u1.StopPreview();
        end
    });
    u6.museumSel = (SongGroups.ByTitle(Songs.PublicList())[1] or Songs.List[1]).Id;
    local u73 = Kit.scroll({
        Name = "Songs",
        Kind = "List",
        Size = UDim2.new(0.36, -8, 1, 0),
        Parent = u72.Body
    });
    u73.ZIndex = 7;
    Kit.pad(2, 10, 8, 2).Parent = u73;
    u6.museumButtons = songList(u73, function(p74) -- Line: 334
        -- upvalues: u6 (copy), u1 (ref)
        u6.museumSel = p74;
        u1.RefreshMuseum();
    end, nil, Songs.PublicList());
    local u75 = Kit.panel({
        Name = "Exhibit",
        Color = "PanelLift",
        Z = 7,
        Clip = true,
        Deco = true,
        Pos = UDim2.new(0.36, 8, 0, 0),
        Size = UDim2.new(0.64, -8, 1, 0),
        Parent = u72.Body,
        Radius = Theme.Radius.Medium
    });
    u6.exArt = new("Frame", {
        Name = "Art",
        BorderSizePixel = 0,
        ZIndex = 8,
        Size = UDim2.new(1, 0, 0, 120),
        BackgroundColor3 = Color3.new(1, 1, 1),
        Parent = u75
    });
    u6.exGrad = Kit.gradient(Color3.new(0, 0, 0), Color3.new(0, 0, 0), 25);
    u6.exGrad.Parent = u6.exArt;
    local v76 = Kit.sunburst(u6.exArt, 19, "AccentBright", 0.78, 8);
    v76.Size = UDim2.fromScale(1, 2);
    v76.AnchorPoint = Vector2.new(0.5, 1);
    v76.Position = UDim2.fromScale(0.5, 1.4);
    Kit.button({
        Name = "InstrumentHall",
        Text = "Instrument hall",
        Glyph = "notes",
        Style = "Ghost",
        TextSize = 15,
        Z = 10,
        Anchor = Vector2.new(1, 0),
        Pos = UDim2.new(1, -14, 0, 14),
        Size = UDim2.fromOffset(210, 48),
        Parent = u6.exArt,

        OnClick = function() -- Line: 347, Name: OnClick
            -- upvalues: u4 (copy)
            u4.Open("Instruments");
        end
    });
    local u77 = Kit.scroll({
        Name = "Info",
        Kind = "List",
        Pos = UDim2.fromOffset(0, 120),
        Size = UDim2.new(1, 0, 1, -190),
        Parent = u75
    });
    u77.ZIndex = 8;
    Kit.pad(14, 20, 10, 20).Parent = u77;
    Kit.list(Enum.FillDirection.Vertical, 8).Parent = u77;
    u6.exTitle = Kit.text({
        Text = "",
        Font = "Display",
        Size = 30,
        Color = "Accent",
        Order = 1,
        Z = 9,
        Truncate = true,
        Wrap = false,
        Dim = UDim2.new(1, 0, 0, 38),
        Parent = u77
    });
    u6.exMeta = Kit.text({
        Text = "",
        Font = "BodyMedium",
        Size = 15,
        Color = "TextDim",
        Order = 2,
        Z = 9,
        Dim = UDim2.new(1, 0, 0, 0),
        Auto = Enum.AutomaticSize.Y,
        Parent = u77
    });
    u6.exBlurb = Kit.text({
        Text = "",
        Size = 17,
        Order = 3,
        Z = 9,
        Dim = UDim2.new(1, 0, 0, 0),
        Auto = Enum.AutomaticSize.Y,
        Parent = u77
    });
    Kit.divider(4).Parent = u77;
    u6.exFeat = Kit.text({
        Text = "",
        Size = 15,
        Order = 5,
        Z = 9,
        Rich = true,
        Dim = UDim2.new(1, 0, 0, 0),
        Auto = Enum.AutomaticSize.Y,
        Parent = u77
    });
    u6.exBest = Kit.text({
        Text = "",
        Size = 15,
        Order = 6,
        Z = 9,
        Rich = true,
        Dim = UDim2.new(1, 0, 0, 0),
        Auto = Enum.AutomaticSize.Y,
        Parent = u77
    });
    u6.exRecs = new("Frame", {
        Name = "Records",
        BackgroundTransparency = 1,
        LayoutOrder = 7,
        ZIndex = 9,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = u77
    }, { Kit.list(Enum.FillDirection.Vertical, 2) });
    u6.exPlay = Kit.button({
        Text = "Preview this song",
        Style = "Gold",
        Z = 9,
        Anchor = Vector2.new(0, 1),
        Pos = UDim2.new(0, 20, 1, -12),
        Size = UDim2.new(0.5, -26, 0, 56),
        Parent = u75,

        OnClick = function() -- Line: 365, Name: OnClick
            -- upvalues: u6 (copy), u1 (ref)
            if u6.previewing ~= u6.museumSel then
                u1.Preview(u6.museumSel);

                return;
            end;

            u1.StopPreview();
            u1.RefreshMuseum();
        end
    });
    u6.exVote = Kit.button({
        Text = "Request it",
        Glyph = "ticket",
        Style = "Ghost",
        Z = 9,
        Anchor = Vector2.new(1, 1),
        Pos = UDim2.new(1, -20, 1, -12),
        Size = UDim2.new(0.5, -26, 0, 56),
        Parent = u75,

        OnClick = function() -- Line: 373, Name: OnClick
            -- upvalues: u4 (copy), u6 (copy)
            u4.Open("Shop", {
                Tab = "Requests",
                From = "Jukebox",
                Song = u6.museumSel
            });
        end
    });
    Kit.scaleDown(u6.exTitle, 20);

    function u72.OnLayout(p78, p79) -- Line: 381
        -- upvalues: u73 (copy), u75 (copy), u6 (copy), u77 (copy)
        local v80 = p78 < 640;
        local math_clamp_ret = math.clamp(p79 * 0.34, 150, 220);
        local math_floor_ret = math.floor(math_clamp_ret);
        u73.Position = UDim2.new();
        local v81;

        if v80 then
            v81 = UDim2.new(1, 0, 0, math_floor_ret);
        else
            v81 = UDim2.new(0.36, -8, 1, 0);
        end;

        u73.Size = v81;
        local v82;

        if v80 then
            v82 = UDim2.fromOffset(0, math_floor_ret + 8);
        else
            v82 = UDim2.new(0.36, 8, 0, 0);
        end;

        u75.Position = v82;
        local v83;

        if v80 then
            v83 = UDim2.new(1, 0, 1, -(math_floor_ret + 8));
        else
            v83 = UDim2.new(0.64, -8, 1, 0);
        end;

        u75.Size = v83;
        local v84 = v80 and 84 or 120;
        u6.exArt.Size = UDim2.new(1, 0, 0, v84);
        u77.Position = UDim2.fromOffset(0, v84);
        u77.Size = UDim2.new(1, 0, 1, -(v84 + 70));
    end;

    u72.Relayout();

    function u1.RefreshMuseum() -- Line: 394
        -- upvalues: u72 (copy), highlight (copy), u6 (copy), Songs (ref), Chairs (ref), State (copy), Kit (copy), Timing (ref), FireWord (ref)
        if not u72.IsOpen() then
            return;
        end;

        highlight(u6.museumButtons, u6.museumSel);
        local v85 = Songs.ById[u6.museumSel];

        if not v85 then
            return;
        end;

        u6.exGrad.Color = ColorSequence.new(v85.Art[1], v85.Art[2] or v85.Art[1]);
        u6.exTitle.Text = v85.Title;
        u6.exMeta.Text = string.format("%s · %s feel · %d BPM · %d/4 · Key of %s · Form %s · Difficulty %d of 5", v85.Genre, v85.Feel, v85.BPM, v85.Meter or 4, v85.Key, table.concat(v85.Form or {}, " "), v85.Difficulty or 3);
        u6.exBlurb.Text = v85.Blurb or "";
        local v86 = {};

        for _, v in v85.Featured or {} do
            local v87 = Chairs.ById[v];

            if v87 then
                table.insert(v86, v87.Short);
            end;
        end;

        u6.exFeat.Text = "<b>Featured chairs:</b> " .. (#v86 <= 0 and "the whole band" or table.concat(v86, ", "));
        local v88 = {};
        local v89 = State.Profile and State.Profile.Stats;

        for i, v in v89 and v89.Best or {} do
            local v90, v91, v92 = Kit.parseBestKey(i);

            if v90 == v85.Id and type(v) == "table" then
                local v93 = Chairs.ById[v91];
                local v94 = v92 or v.Difficulty;
                local v95 = {
                    Chair = v93 and v93.Short or tostring(v91),
                    Diff = v94,
                    Grade = v.Grade or "-",
                    Acc = tonumber(v.Accuracy) or 0
                };
                table.insert(v88, v95);
            end;
        end;

        table.sort(v88, function(p96, p97) -- Line: 426
            if p96.Acc == p97.Acc then
                return p96.Chair < p97.Chair;
            end;

            return p96.Acc > p97.Acc;
        end);
        u6.exBest.Text = "<b>Your records:</b>" .. (#v88 > 0 and "" or " none yet. Vote for it next time!");

        for _, child in u6.exRecs:GetChildren() do
            if child:IsA("GuiObject") then
                child:Destroy();
            end;
        end;

        for i, v in v88 do
            local v98 = not v.Diff and "" or Timing.DifficultyName(v.Diff);
            local string_format_ret = string.format("%s%s · %s · %.2f%%", v.Chair, v98 == "" and "" or " · " .. v98, v.Grade, v.Acc);
            local v99 = Kit.text({
                Name = "Record",
                Size = 15,
                Z = 9,
                Truncate = true,
                Wrap = false,
                Text = string_format_ret,
                Order = i,
                Parent = u6.exRecs
            });

            if v98 ~= "" and FireWord.Burns(v.Diff) then
                FireWord.Inline(v99, string_format_ret, v98, {
                    Tier = "Row"
                });
            end;
        end;

        u6.exRecs.Visible = #v88 > 0;
        local v100 = u6.previewing == v85.Id;
        Kit.setButtonText(u6.exPlay, v100 and "Stop preview" or "Preview this song");
        local setEnabled = Kit.setEnabled;
        local exPlay = u6.exPlay;

        if not v100 then
            local v101 = State.Phase();
            local v102 = (v101 == "Prepare" or v101 == "Performing") and true or State.EncoreOn();
            v100 = not v102;
        end;

        setEnabled(exPlay, v100);
    end;

    function u1.PracticeTaken() -- Line: 457
        -- upvalues: u4 (copy)
        local Practice = u4.Screens.Practice;

        if Practice and Practice.Taken then
            Practice.Taken();
        end;
    end;

    local u103 = u4.Window({
        Name = "PhotoBooth",
        Title = "Photo Booth",
        Subtitle = "Strike a pose under the marquee.",
        MaxSize = Vector2.new(720, 470),

        OnOpen = function() -- Line: 466, Name: OnOpen
            -- upvalues: u1 (ref)
            u1.RefreshBooth();
        end,

        OnClose = function() -- Line: 469, Name: OnClose
            -- upvalues: u6 (copy), u1 (ref)
            if not u6.shooting then
                u1.SetLook(nil);
            end;
        end
    });
    local Body = u103.Body;
    Kit.list(Enum.FillDirection.Vertical, 12).Parent = Body;
    local v105, v106, v107 = Kit.segmented({
        Label = "Film look",
        Value = "Classic",
        Options = u2,

        OnChanged = function(p104) -- Line: 476, Name: OnChanged
            -- upvalues: u6 (copy), u1 (ref)
            u6.look = p104;
            u1.SetLook(p104);
        end
    });
    v105.LayoutOrder = 1;
    v105.Parent = Body;
    u6.setLook = v106;
    u6.lookButtons = v107;
    u6.boothNote = Kit.text({
        Text = "",
        Size = 15,
        Color = "TextDim",
        Order = 2,
        Z = 8,
        Rich = true,
        Dim = UDim2.new(1, 0, 0, 0),
        Auto = Enum.AutomaticSize.Y,
        Parent = Body
    });
    local v108 = new("Frame", {
        Name = "Actions",
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        ZIndex = 9,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = Body
    });
    local u109 = Kit.list(Enum.FillDirection.Vertical, 12);
    u109.Parent = v108;
    local u110 = Kit.button({
        Text = "Take photo",
        Glyph = "camera",
        Style = "Gold",
        Order = 1,
        TextSize = 18,
        Z = 9,
        Size = UDim2.new(1, 0, 0, 60),
        Parent = v108,

        OnClick = function() -- Line: 494, Name: OnClick
            -- upvalues: u1 (ref)
            u1.TakePhoto();
        end
    });
    u6.boothPass = Kit.button({
        Text = "Get Cinematic Cameras",
        Style = "Ghost",
        Order = 2,
        Z = 9,
        Size = UDim2.new(1, 0, 0, 52),
        Parent = v108,

        OnClick = function() -- Line: 497, Name: OnClick
            -- upvalues: u4 (copy)
            u4.Open("Shop", {
                Tab = "Passes"
            });
        end
    });

    local function boothLayout() -- Line: 500
        -- upvalues: Kit (copy), u6 (copy), u109 (copy), u110 (copy)
        local v111 = Kit.Base.Y < 520;
        local v112;

        if v111 then
            v112 = u6.boothPass.Visible;
        else
            v112 = v111;
        end;

        local v113;

        if v111 then
            v113 = Enum.FillDirection.Horizontal;
        else
            v113 = Enum.FillDirection.Vertical;
        end;

        u109.FillDirection = v113;
        u109.Padding = UDim.new(0, v111 and 10 or 12);
        local v114;

        if v112 then
            v114 = UDim2.new(0.5, -5, 0, 56);
        elseif v111 then
            v114 = UDim2.new(1, 0, 0, 56);
        else
            v114 = UDim2.new(1, 0, 0, 60);
        end;

        u110.Size = v114;
        local boothPass = u6.boothPass;
        local v115;

        if v112 then
            v115 = UDim2.new(0.5, -5, 0, 56);
        else
            v115 = UDim2.new(1, 0, 0, 52);
        end;

        boothPass.Size = v115;
    end;

    Kit.Resized:Connect(boothLayout);
    u6.boothPass:GetPropertyChangedSignal("Visible"):Connect(boothLayout);
    boothLayout();

    function u1.SetLook(p116) -- Line: 513
        -- upvalues: u3 (ref)
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v117;

        if workspace_CurrentCamera then
            v117 = workspace_CurrentCamera:FindFirstChild("JBS_PhotoLook");
        else
            v117 = workspace_CurrentCamera;
        end;

        if p116 then
            p116 = u3[p116];
        end;

        if not p116 then
            if v117 then
                v117:Destroy();
            end;

            return;
        end;

        if not v117 and workspace_CurrentCamera then
            v117 = Instance.new("ColorCorrectionEffect");
            v117.Name = "JBS_PhotoLook";
            v117.Parent = workspace_CurrentCamera;
        end;

        if v117 then
            for i, v in p116 do
                v117[i] = v;
            end;
        end;
    end;

    function u1.RefreshBooth() -- Line: 534
        -- upvalues: u6 (copy), Kit (copy), u1 (ref)
        for i, v in u6.lookButtons do
            Kit.setButtonText(v, i);
            local v118 = v:GetAttribute("Glyph") == "lock";
            local _ = i == "Classic";

            if v118 ~= not true then
                local _ = i == "Classic";
                Kit.setButtonIcon(v, nil);
            end;
        end;

        u6.boothPass.Visible = false;
        u6.boothNote.Text = "Pick a film look, press the button and hold your pose for the count of three.";
        u1.SetLook(u6.look);
    end;

    local u119 = new("ScreenGui", {
        Name = "JBS_Photo",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 30,
        Enabled = false,
        ScreenInsets = Enum.ScreenInsets.None,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        Parent = u4.Gui.Parent
    });
    local v120 = new("Frame", {
        Name = "Frame",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Parent = u119
    });

    for _, v in {
        { UDim2.new(1, 0, 0, 18), UDim2.new(), Vector2.zero },
        { UDim2.new(1, 0, 0, 18), UDim2.fromScale(0, 1), Vector2.new(0, 1) },
        { UDim2.new(0, 18, 1, 0), UDim2.new(), Vector2.zero },
        { UDim2.new(0, 18, 1, 0), UDim2.fromScale(1, 0), Vector2.new(1, 0) }
    } do
        new("Frame", {
            BorderSizePixel = 0,
            Size = v[1],
            Position = v[2],
            AnchorPoint = v[3],
            Paint = {
                BackgroundColor3 = "Accent"
            },
            Parent = v120
        }, { Kit.gradient(Color3.new(1, 1, 1), Color3.fromRGB(170, 140, 90), 90) });
    end;

    local v121 = new("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(26, 26),
        Size = UDim2.new(1, -52, 1, -52),
        Parent = v120
    }, { Kit.stroke("AccentBright", 2, 0.2) });
    Kit.decoCorners(v121, 10, "AccentBright", 2);
    local v122 = Kit.panel({
        Name = "Caption",
        Z = 3,
        Anchor = Vector2.new(0.5, 1),
        Pos = UDim2.new(0.5, 0, 1, -40),
        Size = UDim2.fromOffset(460, 56),
        Parent = v120
    });
    u6.caption = Kit.text({
        Text = "THE JAZZ CLUB",
        Font = "Display",
        Size = 22,
        Color = "AccentBright",
        Z = 4,
        Dim = UDim2.fromScale(1, 1),
        X = Enum.TextXAlignment.Center,
        Parent = v122
    });
    u6.count = Kit.text({
        Text = "",
        Font = "Display",
        Size = 100,
        Color = "AccentBright",
        Z = 5,
        Dim = UDim2.fromOffset(200, 140),
        Anchor = Vector2.new(0.5, 0.5),
        Pos = UDim2.fromScale(0.5, 0.45),
        X = Enum.TextXAlignment.Center,
        Parent = v120
    });
    local v123 = new("UIStroke", {
        Thickness = 3,
        Transparency = 0.2,
        Parent = u6.count
    });
    Kit.paint(v123, "Color", "Panel");
    local u124 = new("Frame", {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        ZIndex = 10,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.new(1, 1, 1),
        Parent = u119
    });
    local u125 = new("ScreenGui", {
        Name = "JBS_PhotoMouse",
        ResetOnSpawn = false,
        DisplayOrder = 31,
        Enabled = false,
        Parent = u4.Gui.Parent
    });
    new("TextButton", {
        Name = "MouseFree",
        Text = "",
        BackgroundTransparency = 1,
        Selectable = false,
        Active = false,
        AutoButtonColor = false,
        Modal = true,
        Size = UDim2.fromOffset(1, 1),
        Parent = u125
    });
    local u126 = 0;

    local function holdMouse() -- Line: 572
        -- upvalues: u126 (ref), u125 (copy)
        u126 = u126 + 1;
        u125.Enabled = true;

        return u126;
    end;

    local function freeMouse(p127, p128) -- Line: 579
        -- upvalues: u126 (ref), u125 (copy), u4 (copy)
        if p127 == u126 and u125.Enabled then
            u125.Enabled = false;
            p128 = true;
        end;

        if not p128 then
            return;
        end;

        local CursorFree = u4.CursorFree;

        if CursorFree and CursorFree.Visible then
            CursorFree.Visible = false;
            task.defer(function() -- Line: 590
                -- upvalues: u4 (ref), CursorFree (copy)
                if u4.CursorFree == CursorFree then
                    CursorFree.Visible = #u4.Stack > 0;
                end;
            end);
        end;
    end;

    function u1.PhotoMouseHeld() -- Line: 597
        -- upvalues: u125 (copy)
        return u125.Enabled;
    end;

    function u1.TakePhoto() -- Line: 601
        -- upvalues: u6 (copy), u126 (ref), u125 (copy), u103 (copy), u1 (ref), u4 (copy), u119 (copy), Kit (copy), new (copy), Theme (copy), u5 (copy), freeMouse (copy), u124 (copy)
        if u6.shooting then
            return;
        end;

        u6.shooting = true;
        u126 = u126 + 1;
        u125.Enabled = true;
        local u129 = u126;
        u103.Close(true);
        u1.SetLook(u6.look);
        local v130 = {};

        for _, v in { u4.Gui, u4.Backdrop } do
            if v then
                v130[v] = v.Enabled;
                v.Enabled = false;
            end;
        end;

        u6.caption.Text = "THE JAZZ CLUB · " .. os.date("!%d %b %Y");
        u119.Enabled = true;

        for i = 3, 1, -1 do
            u6.count.Text = tostring(i);
            u6.count.TextTransparency = 0;
            Kit.sound("Tick");
            local v131 = u6.count:FindFirstChildOfClass("UIScale") or new("UIScale", {
                Parent = u6.count
            });
            v131.Scale = 1.4;
            Kit.tween(v131, Theme.Motion.Slow, {
                Scale = 1
            });
            task.wait(1);
            local _ = i;
        end;

        u6.count.Text = "";
        Kit.sound("Shutter");
        local u132 = false;
        local u133 = false;

        if not (u5.Mock or pcall(function() -- Line: 632
            -- upvalues: u132 (ref), u133 (ref), freeMouse (ref), u129 (copy)
            local CaptureService = game:GetService("CaptureService");
            CaptureService:CaptureScreenshot(function(u134) -- Line: 634
                -- upvalues: u132 (ref), u133 (ref), CaptureService (copy), freeMouse (ref), u129 (ref)
                u132 = true;
                u133 = pcall(function() -- Line: 636
                    -- upvalues: CaptureService (ref), u134 (copy), freeMouse (ref), u129 (ref)
                    CaptureService:PromptSaveCapturesToGallery({ u134 }, function() -- Line: 637
                        -- upvalues: freeMouse (ref), u129 (ref)
                        freeMouse(u129, true);
                    end);
                end);

                if not u133 then
                    freeMouse(u129);
                end;
            end);
        end)) then
            u132 = false;
        end;

        task.wait(0.15);
        u124.BackgroundTransparency = 0;
        Kit.tween(u124, Theme.Motion.Reveal, {
            BackgroundTransparency = 1
        });
        task.wait(2.2);
        u119.Enabled = false;

        for i, v in v130 do
            i.Enabled = v;
        end;

        u1.SetLook(nil);
        u6.shooting = false;

        if not u4.Playing then
            u103.Open();
        end;

        if not u132 then
            u4.Toast("Say cheese! Use your device\'s screenshot button to keep the photo.", "Info");
        end;

        if u133 then
            task.delay(120, freeMouse, u129);
        else
            freeMouse(u129);
        end;
    end;

    function u1.Trigger(p135) -- Line: 678
        -- upvalues: u4 (copy)
        local string_lower_ret = string.lower(p135.Name);
        local Attribute = p135:GetAttribute("OpenUI");

        if Attribute then
            u4.Open(Attribute, {
                SongId = p135:GetAttribute("SongId"),
                Room = p135:GetAttribute("Room"),
                InstrumentId = p135:GetAttribute("InstrumentId"),
                Kind = p135:GetAttribute("Kind")
            });

            return;
        end;

        if string.find(string_lower_ret, "joinband", 1, true) then
            u4.Open("Band");

            return;
        end;

        if string.find(string_lower_ret, "jukebox", 1, true) then
            u4.Open("Jukebox");

            return;
        end;

        if not string.find(string_lower_ret, "instrumenthall", 1, true) then
            if string.find(string_lower_ret, "museum", 1, true) then
                local Attribute2 = p135:GetAttribute("InstrumentId");

                if type(Attribute2) == "string" and Attribute2 ~= "" then
                    u4.Open("Instruments", {
                        InstrumentId = Attribute2
                    });

                    return;
                end;

                u4.Open("Museum", {
                    SongId = p135:GetAttribute("SongId")
                });

                return;
            end;

            if string.find(string_lower_ret, "photo", 1, true) then
                u4.Open("PhotoBooth");

                return;
            end;

            if string.find(string_lower_ret, "diner", 1, true) then
                u4.Open("Diner");

                return;
            end;

            if string.find(string_lower_ret, "dance", 1, true) then
                u4.Open("Dance");

                return;
            end;

            if string.find(string_lower_ret, "practice", 1, true) then
                u4.Open("Practice", {
                    Room = tonumber(p135:GetAttribute("Room")) or 1
                });
            end;

            return;
        end;

        local Attribute2 = p135:GetAttribute("InstrumentId");
        local Open = u4.Open;
        local v136 = {};

        if type(Attribute2) ~= "string" then
            Attribute2 = nil;
        end;

        v136.InstrumentId = Attribute2;
        Open("Instruments", v136);
    end;

    ProximityPromptService.PromptTriggered:Connect(function(p137) -- Line: 707
        -- upvalues: u4 (copy), u1 (ref)
        if u4.Playing then
            return;
        end;

        u1.Trigger(p137);
    end);
    local u138 = {};
    local u139 = {};

    local function dancingOrEating() -- Line: 727
        local LocalPlayer = game:GetService("Players").LocalPlayer;
        local v140;

        if LocalPlayer == nil then
            v140 = false;
        else
            v140 = (LocalPlayer:GetAttribute("JBS_Dance") or "") ~= "" and true or (LocalPlayer:GetAttribute("JBS_Food") or "") ~= "";
        end;

        return v140;
    end;

    local u141 = nil;

    local function shouldHide(p142) -- Line: 732
        -- upvalues: u4 (copy), u141 (ref)
        if #u4.Stack > 0 then
            return true;
        end;

        if string.find(string.lower(p142.Name), "dance", 1, true) == nil then
            return false;
        end;

        local LocalPlayer = game:GetService("Players").LocalPlayer;
        local v143;

        if LocalPlayer == nil then
            v143 = false;
        else
            v143 = (LocalPlayer:GetAttribute("JBS_Dance") or "") ~= "" and true or (LocalPlayer:GetAttribute("JBS_Food") or "") ~= "";
        end;

        if v143 then
            return true;
        end;

        u141 = u141 or require(script.Parent:WaitForChild("Lobby"));
        local v144;

        if u141.OnFloor == nil then
            v144 = false;
        else
            v144 = not u141.OnFloor();
        end;

        return v144;
    end;

    local function refreshPrompts() -- Line: 745
        -- upvalues: u138 (copy), shouldHide (copy), u139 (copy)
        for i in u138 do
            if i.Parent then
                if i.Enabled and shouldHide(i) then
                    i.Enabled = false;
                    u139[i] = true;
                    u138[i] = nil;
                end;
            else
                u138[i] = nil;
            end;
        end;

        for i in u139 do
            if i.Parent then
                if not shouldHide(i) then
                    u139[i] = nil;
                    i.Enabled = true;
                end;
            else
                u139[i] = nil;
            end;
        end;
    end;

    u1.RefreshPrompts = refreshPrompts;
    ProximityPromptService.PromptShown:Connect(function(p145) -- Line: 765
        -- upvalues: u138 (copy), shouldHide (copy), u139 (copy)
        u138[p145] = true;

        if shouldHide(p145) then
            p145.Enabled = false;
            u139[p145] = true;
            u138[p145] = nil;
        end;
    end);
    ProximityPromptService.PromptHidden:Connect(function(p146) -- Line: 773
        -- upvalues: u138 (copy)
        u138[p146] = nil;
    end);
    local LocalPlayer = game:GetService("Players").LocalPlayer;

    if LocalPlayer then
        LocalPlayer:GetAttributeChangedSignal("JBS_Dance"):Connect(refreshPrompts);
        LocalPlayer:GetAttributeChangedSignal("JBS_Food"):Connect(refreshPrompts);
    end;

    task.spawn(function() -- Line: 783
        -- upvalues: refreshPrompts (copy)
        while true do
            task.wait(0.2);
            pcall(refreshPrompts);
        end;
    end);
    State.PhaseChanged:Connect(function(p147) -- Line: 790
        -- upvalues: u1 (ref), u26 (copy)
        if p147 == "Prepare" or p147 == "EncoreIntro" then
            u1.StopPreview();
        end;

        if u26.IsOpen() then
            u1.RefreshJukebox();
        end;

        u1.RefreshMuseum();
    end);
    State.ProfileChanged:Connect(function() -- Line: 799
        -- upvalues: showStars (copy), u6 (copy), u26 (copy), u1 (ref)
        showStars(u6.museumButtons);

        if u26.IsOpen() then
            u1.RefreshJukebox();

            return;
        end;

        showStars(u6.jukeButtons);
    end);
    local script_Parent = script.Parent;

    for _, v in {
        { "Lobby", function() -- Line: 811
                -- upvalues: script_Parent (copy), u4 (copy), u5 (copy)
                require(script_Parent.Lobby).Start(u4, u5);
            end },
        { "Instruments", function() -- Line: 814
                -- upvalues: script_Parent (copy), u4 (copy), u5 (copy)
                require(script_Parent.Instruments).Start(u4, u5);
            end },
        { "LookProps", function() -- Line: 817
                -- upvalues: u5 (copy), script_Parent (copy)
                if not u5.Mock then
                    require(script_Parent.Parent.Gameplay.LookProps).Start();
                    require(script_Parent.Parent.Gameplay.StandSkins).Start();
                end;
            end }
    } do
        local success, result = pcall(v[2]);

        if not success then
            warn("[JBS UI] " .. v[1] .. " failed to start: " .. tostring(result));
        end;
    end;
end;

return u1;