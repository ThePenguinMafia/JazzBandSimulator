-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local HttpService = game:GetService("HttpService");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local Songs = require(Shared.Songs);
local Chairs = require(Shared.Chairs);
local Arranger = require(Shared.Arranger);
local Countdown = require(Shared.Countdown);
local Covers = require(script.Parent.Covers);
local u1 = {};
local u2 = { "🥇", "🥈", "🥉" };
local u3 = {
    Saxophones = "SAX",
    Trombones = "TBN",
    Trumpets = "TPT",
    Rhythm = "RHY"
};
local u4 = {
    Voting = "The audience is voting",
    Reveal = "Next song chosen",
    Prepare = "Get ready",
    Performing = "On stage now",
    Applause = "Applause!",
    Results = "Between songs",
    EncoreIntro = "Featured Encore",
    EncoreOutro = "Featured Encore"
};

function u1.Start(p5, p6) -- Line: 42
    -- upvalues: Players (copy), Arranger (copy), Songs (copy), Covers (copy), u4 (copy), Countdown (copy), Chairs (copy), u3 (copy), ReplicatedStorage (copy), HttpService (copy), u2 (copy), u1 (copy)
    local Kit = p5.Kit;
    local new = Kit.new;
    local State = p6.State;
    local LocalPlayer = Players.LocalPlayer;
    local u7 = {
        boards = {},
        lengths = {}
    };

    local function songLength(p8) -- Line: 49
        -- upvalues: u7 (copy), Arranger (ref)
        local v9 = u7.lengths[p8.Id];

        if v9 == nil then
            local success, result = pcall(Arranger.Plan, p8);

            if success and (type(result) == "table" and result.EndBeat) then
                v9 = result.EndBeat * result.SecPerBeat;
            else
                v9 = false;
            end;

            u7.lengths[p8.Id] = v9;
        end;

        return v9 or nil;
    end;

    local function surface(p10, p11) -- Line: 59
        -- upvalues: LocalPlayer (copy), new (copy), Kit (copy)
        local v12 = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui");
        local v13 = tonumber(p10:GetAttribute("PPS"));
        local v14 = not (v13 and (v13 >= 10 and v13 <= 100)) and 100 or v13;
        local v15 = new("SurfaceGui", {
            LightInfluence = 0,
            Brightness = 1.15,
            ClipsDescendants = true,
            ResetOnSpawn = false,
            Name = p11,
            Adornee = p10,
            Face = Enum.NormalId.Front,
            SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud,
            PixelsPerStud = v14,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
            MaxDistance = 14000 / v14,
            Parent = v12
        });

        return v15, Kit.panel({
            Name = "Board",
            Color = "Panel",
            Z = 1,
            Deco = true,
            StrokeTransparency = 0.2,
            Size = UDim2.fromScale(1, 1),
            Radius = UDim.new(0, 6),
            Parent = v15
        });
    end;

    local function hideIdle(p16) -- Line: 72
        local Idle = p16:FindFirstChild("Idle");

        if Idle and Idle:IsA("SurfaceGui") then
            Idle.Enabled = false;
        end;
    end;

    local function buildNowPlaying(p17) -- Line: 80
        -- upvalues: surface (copy), new (copy), Kit (copy)
        local v18, v19 = surface(p17, "JBS_NowPlaying");
        local v20 = {
            Gui = v18,
            Part = p17,
            coverHolder = new("Frame", {
                Name = "CoverHolder",
                BackgroundTransparency = 1,
                ZIndex = 2,
                Position = UDim2.fromOffset(18, 18),
                Size = UDim2.fromOffset(150, 150),
                Parent = v19
            }),
            kicker = Kit.text({
                Text = "TONIGHT",
                Font = "Display",
                Size = 20,
                Color = "Accent",
                Z = 3,
                Wrap = false,
                Truncate = true,
                Dim = UDim2.fromOffset(356, 24),
                Pos = UDim2.fromOffset(186, 16),
                Parent = v19
            }),
            title = Kit.text({
                Text = "",
                Font = "Display",
                Size = 40,
                Color = "Text",
                Z = 3,
                Scaled = true,
                MinSize = 20,
                Wrap = false,
                Dim = UDim2.fromOffset(356, 48),
                Pos = UDim2.fromOffset(186, 40),
                Parent = v19
            }),
            meta = Kit.text({
                Text = "",
                Font = "BodyMedium",
                Size = 20,
                Color = "TextDim",
                Z = 3,
                Wrap = false,
                Truncate = true,
                Dim = UDim2.fromOffset(356, 26),
                Pos = UDim2.fromOffset(186, 90),
                Parent = v19
            }),
            status = Kit.text({
                Text = "",
                Font = "BodyBold",
                Size = 24,
                Color = "AccentBright",
                Z = 3,
                Wrap = false,
                Truncate = true,
                Dim = UDim2.fromOffset(356, 34),
                Pos = UDim2.fromOffset(186, 124),
                Parent = v19
            })
        };
        new("Frame", {
            Name = "Rule",
            BorderSizePixel = 0,
            ZIndex = 2,
            Position = UDim2.fromOffset(18, 184),
            Size = UDim2.new(1, -36, 0, 2),
            Paint = {
                BackgroundColor3 = "StrokeSoft"
            },
            Parent = v19
        });
        Kit.text({
            Text = "UP NEXT",
            Font = "Display",
            Size = 18,
            Color = "Accent",
            Z = 3,
            Wrap = false,
            Dim = UDim2.fromOffset(280, 22),
            Pos = UDim2.fromOffset(18, 196),
            Parent = v19
        });
        v20.nextTitle = Kit.text({
            Text = "",
            Font = "BodyBold",
            Size = 28,
            Color = "Text",
            Z = 3,
            Wrap = false,
            Truncate = true,
            Dim = UDim2.fromOffset(290, 36),
            Pos = UDim2.fromOffset(18, 220),
            Parent = v19
        });
        v20.nextSub = Kit.text({
            Text = "",
            Size = 18,
            Color = "TextDim",
            Z = 3,
            Dim = UDim2.fromOffset(290, 48),
            Pos = UDim2.fromOffset(18, 258),
            Parent = v19,
            Y = Enum.TextYAlignment.Top
        });
        Kit.text({
            Text = "ON STAGE",
            Font = "Display",
            Size = 18,
            Color = "Accent",
            Z = 3,
            Wrap = false,
            Dim = UDim2.fromOffset(220, 22),
            Pos = UDim2.fromOffset(322, 196),
            Parent = v19
        });
        v20.players = Kit.text({
            Text = "",
            Font = "BodyBold",
            Size = 28,
            Color = "Text",
            Z = 3,
            Wrap = false,
            Truncate = true,
            Dim = UDim2.fromOffset(220, 36),
            Pos = UDim2.fromOffset(322, 220),
            Parent = v19
        });
        v20.house = Kit.text({
            Text = "",
            Size = 18,
            Color = "TextDim",
            Z = 3,
            Wrap = false,
            Truncate = true,
            Dim = UDim2.fromOffset(220, 24),
            Pos = UDim2.fromOffset(322, 256),
            Parent = v19
        });
        v20.sections = Kit.text({
            Text = "",
            Font = "MonoBold",
            Size = 16,
            Color = "AccentBright",
            Z = 3,
            Wrap = false,
            Truncate = true,
            Dim = UDim2.fromOffset(220, 24),
            Pos = UDim2.fromOffset(322, 284),
            Parent = v19
        });

        return v20;
    end;

    local function refreshNowPlaying(p21) -- Line: 99
        -- upvalues: State (copy), Songs (ref), Covers (ref), u7 (copy), Arranger (ref), Kit (copy), u4 (ref), Countdown (ref), Chairs (ref), u3 (ref)
        local Current = State.Current;
        local v22 = State.Phase();
        local v23;

        if Current then
            v23 = Current.Session;
        else
            v23 = Current;
        end;

        local v24;

        if Current then
            v24 = Current.Played or Current.History;
        else
            v24 = Current;
        end;

        local v25;

        if Current then
            v25 = Current.Ballot;
        else
            v25 = Current;
        end;

        local v26;

        if Current then
            v26 = Current.Encore;
        else
            v26 = Current;
        end;

        local v27;

        if v22 == "EncoreIntro" and type(v26) == "table" then
            v27 = v26.SongId;
        else
            v27 = false;
        end;

        local v28;

        if v27 then
            v28 = v27;
        else
            v28 = v23 and v23.SongId and ((v22 == "Prepare" or v22 == "Performing") and true or v22 == "Applause");
        end;

        local v29;

        if v27 then
            v29 = v26.SongId;
        elseif v28 then
            v29 = v23.SongId;
        elseif type(v24) == "table" then
            v29 = v24[#v24];
        else
            v29 = nil;
        end;

        if v29 then
            v29 = Songs.ById[v29];
        end;

        if (v29 and (v29.Id or "") or "") ~= p21.coverId then
            p21.coverId = v29 and (v29.Id or "") or "";

            for _, child in p21.coverHolder:GetChildren() do
                child:Destroy();
            end;

            if v29 then
                Covers.Draw(p21.coverHolder, v29, {
                    Z = 2,
                    Monogram = true,
                    Radius = UDim.new(0, 8)
                });
            end;
        end;

        p21.kicker.Text = v28 and State.EncoreOn() and "FEATURED ENCORE" or (v28 and "NOW PLAYING" or (v29 and "LAST SONG" or "TONIGHT"));
        p21.title.Text = not v29 and "The Jazz Club" or v29.Title;
        local v30;

        if v29 then
            local v31 = u7.lengths[v29.Id];

            if v31 == nil then
                local success, result = pcall(Arranger.Plan, v29);

                if success and (type(result) == "table" and result.EndBeat) then
                    v31 = result.EndBeat * result.SecPerBeat;
                else
                    v31 = false;
                end;

                u7.lengths[v29.Id] = v31;
            end;

            v30 = v31 or nil;
        else
            v30 = v29;
        end;

        p21.meta.Text = not v29 and "A live big band, all night" or string.format("%s · %d BPM%s", v29.Genre, v29.BPM, not v30 and "" or " · " .. Kit.Format.Time(v30));
        local v32 = State.TimeLeft();
        local v33 = (v22 == "EncoreIntro" or v22 == "EncoreOutro") and (State.DuetOn and State.DuetOn()) and "Duet" or (u4[v22] or "The club is open");
        local status = p21.status;

        if v32 > 0.5 and (v22 == "Voting" or v22 == "Performing") then
            local string_format = string.format;
            local Time = Kit.Format.Time;

            if v22 == "Voting" then
                v32 = Countdown.Shown(v32);
            end;

            v33 = string_format("%s · %s", v33, Time(v32));
        end;

        status.Text = v33;
        local v34 = v25 and (v25.Winner and v25.Options) and v25.Options[v25.Winner];
        local v35;

        if v34 then
            v35 = Songs.ById[v34.SongId];
        else
            v35 = v34;
        end;

        if v35 and not v28 then
            p21.nextTitle.Text = v35.Title;
            p21.nextSub.Text = not v34.Requested and "Chosen by the audience" or "Requested by " .. tostring(v34.Requested);
        elseif v22 == "Voting" and (v25 and v25.Options) then
            local v36 = -1;
            local v37 = nil;

            for _, v in v25.Options do
                if v36 < (v.Votes or 0) then
                    v36 = v.Votes or 0;
                    v37 = v;
                end;
            end;

            if v37 then
                v37 = Songs.ById[v37.SongId];
            end;

            p21.nextTitle.Text = "Vote now";
            local v38 = #v25.Options;
            local nextSub = p21.nextSub;
            local v39;

            if v37 and v36 > 0 then
                v39 = "Leading: " .. v37.Title;
            else
                v39 = v38 == 1 and "Vote on your screen to start the song" or string.format("Pick from %d songs on your screen", v38);
            end;

            nextSub.Text = v39;
        else
            p21.nextTitle.Text = "Your vote decides";
            p21.nextSub.Text = "Voting opens after this song";
        end;

        if v28 and State.EncoreOn() then
            if v23 then
                v26 = v23.Featured or v26;
            end;
        else
            v26 = nil;
        end;

        if v26 and v26.Name then
            p21.status.Text = "Featured: " .. tostring(v26.Name);
        end;

        local v40, v41 = State.SectionCounts("Now");
        p21.players.Text = string.format("%d player%s", v41, v41 == 1 and "" or "s");
        local v42 = #Chairs.List - v41;
        local v43 = Current and (Current.Band and Current.Band.Encore) and Current.Band.Encore.Keep;

        if type(v43) == "table" then
            v42 = 0;

            for i in v43 do
                if i ~= Current.Band.Encore.Chair then
                    v42 = v42 + 1;
                end;
            end;
        end;

        p21.house.Text = string.format("+ %d house band musicians", v42);
        local v44 = {};

        for _, v in Chairs.Sections do
            local v45 = v;
            local v46 = 0;

            for _, v2 in Chairs.List do
                if v2.Section == v45.Id then
                    v46 = v46 + 1;
                end;
            end;

            local string_format = string.format;
            local v47 = u3[v45.Id] or string.upper((string.sub(v45.Id, 1, 3)));
            table.insert(v44, string_format("%s %d/%d", v47, v40[v45.Id] or 0, v46));
        end;

        p21.sections.Text = table.concat(v44, "  ");
    end;

    local function readTop() -- Line: 184
        -- upvalues: ReplicatedStorage (ref), HttpService (ref)
        local JBS = ReplicatedStorage:FindFirstChild("JBS");

        if JBS then
            JBS = JBS:GetAttribute("TopMusicians");
        end;

        if type(JBS) ~= "string" or JBS == "" then
            return nil;
        end;

        local success, result = pcall(HttpService.JSONDecode, HttpService, JBS);

        if success and (type(result) == "table" and #result ~= 0) then
            return result;
        end;

        return nil;
    end;

    local function buildTop(p48) -- Line: 197
        -- upvalues: surface (copy), Kit (copy), new (copy)
        local v49, v50 = surface(p48, "JBS_TopMusicians");
        Kit.text({
            Text = "REPUTATION",
            Font = "Display",
            Size = 16,
            Color = "Accent",
            Z = 3,
            Wrap = false,
            Dim = UDim2.fromOffset(150, 20),
            Anchor = Vector2.new(1, 0),
            Pos = UDim2.new(1, -18, 0, 12),
            X = Enum.TextXAlignment.Right,
            Parent = v50
        });
        Kit.text({
            Text = "MUSICIAN",
            Font = "Display",
            Size = 16,
            Color = "Accent",
            Z = 3,
            Wrap = false,
            Dim = UDim2.fromOffset(200, 20),
            Pos = UDim2.fromOffset(60, 12),
            Parent = v50
        });
        local v51 = {
            Gui = v49,
            Part = p48,
            rows = {}
        };

        for i = 1, 10 do
            local v52 = new("Frame", {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                ZIndex = 2,
                Name = "Row" .. i,
                Position = UDim2.fromOffset(10, (i - 1) * 28.6 + 38),
                Size = UDim2.new(1, -20, 0, 27),
                Paint = {
                    BackgroundColor3 = "Primary"
                },
                Parent = v50
            }, { Kit.corner(UDim.new(0, 5)) });
            local v53 = {
                Frame = v52,
                Rank = Kit.text({
                    Text = "",
                    Font = "MonoBold",
                    Size = 20,
                    Color = "AccentBright",
                    Z = 3,
                    Wrap = false,
                    Dim = UDim2.fromOffset(40, 27),
                    Pos = UDim2.fromOffset(4, 0),
                    X = Enum.TextXAlignment.Right,
                    Parent = v52
                }),
                Name = Kit.text({
                    Text = "",
                    Font = "BodyBold",
                    Size = 20,
                    Color = "Text",
                    Z = 3,
                    Wrap = false,
                    Truncate = true,
                    Dim = UDim2.new(1, -230, 1, 0),
                    Pos = UDim2.fromOffset(50, 0),
                    Parent = v52
                }),
                RankName = Kit.text({
                    Text = "",
                    Size = 14,
                    Color = "TextDim",
                    Z = 3,
                    Wrap = false,
                    Truncate = true,
                    Dim = UDim2.fromOffset(84, 27),
                    Anchor = Vector2.new(1, 0),
                    Pos = UDim2.new(1, -92, 0, 0),
                    X = Enum.TextXAlignment.Right,
                    Parent = v52
                }),
                Rep = Kit.text({
                    Text = "",
                    Font = "MonoBold",
                    Size = 18,
                    Color = "Text",
                    Z = 3,
                    Wrap = false,
                    Dim = UDim2.fromOffset(84, 27),
                    Anchor = Vector2.new(1, 0),
                    Pos = UDim2.new(1, -6, 0, 0),
                    X = Enum.TextXAlignment.Right,
                    Parent = v52
                })
            };
            v51.rows[i] = v53;
            local _ = i;
        end;

        return v51;
    end;

    local function refreshTop(p54, p55) -- Line: 219
        -- upvalues: LocalPlayer (copy), u2 (ref), Kit (copy)
        for i, v in p54.rows do
            local v56 = p55[i];
            v.Frame.Visible = v56 ~= nil;

            if v56 then
                local v57 = LocalPlayer and tonumber(v56.UserId) == LocalPlayer.UserId;
                local Rank = v.Rank;
                local v58 = u2[tonumber(v56.Rank) or i];

                if not v58 then
                    local v59 = tonumber(v56.Rank) or i;
                    v58 = tostring(v59);
                end;

                Rank.Text = v58;
                Kit.paint(v.Rank, "TextColor3", (tonumber(v56.Rank) or i) <= 3 and "AccentBright" or "TextDim");
                v.Name.Text = tostring(v56.Name or "?");
                v.RankName.Text = tostring(v56.RankName or "");
                v.Rep.Text = Kit.Format.Number(tonumber(v56.Reputation) or 0);
                v.Frame.BackgroundTransparency = v57 and 0.35 or (i % 2 == 0 and 1 or 0.92);
                Kit.paint(v.Frame, "BackgroundColor3", v57 and "Primary" or "PanelHi");
            end;
        end;
    end;

    local function attach(u60) -- Line: 237
        -- upvalues: u7 (copy), buildNowPlaying (copy), refreshNowPlaying (copy), buildTop (copy), readTop (copy), refreshTop (copy)
        if not u60:IsA("BasePart") or u7.boards[u60] then
            return;
        end;

        local Attribute = u60:GetAttribute("Board");

        if Attribute == "NowPlaying" then
            local v61 = buildNowPlaying(u60);
            u7.boards[u60] = {
                Kind = Attribute,
                View = v61
            };
            local success, result = pcall(refreshNowPlaying, v61);

            if success then
                local Idle = u60:FindFirstChild("Idle");

                if Idle and Idle:IsA("SurfaceGui") then
                    Idle.Enabled = false;
                end;
            else
                warn("[JBS UI] now playing board: " .. tostring(result));
            end;
        elseif Attribute == "TopMusicians" then
            local v62 = buildTop(u60);
            u7.boards[u60] = {
                Kind = Attribute,
                View = v62
            };
            local v63 = readTop();
            v62.Gui.Enabled = v63 ~= nil;

            if v63 then
                refreshTop(v62, v63);
                local Idle = u60:FindFirstChild("Idle");

                if Idle and Idle:IsA("SurfaceGui") then
                    Idle.Enabled = false;
                end;
            end;
        end;

        u60.Destroying:Connect(function() -- Line: 261
            -- upvalues: u7 (ref), u60 (copy)
            local v64 = u7.boards[u60];
            u7.boards[u60] = nil;

            if v64 and v64.View.Gui then
                v64.View.Gui:Destroy();
            end;
        end);
    end;

    local function watch(p65) -- Line: 270
        -- upvalues: attach (copy)
        for _, descendant in p65:GetDescendants() do
            if descendant:GetAttribute("Board") ~= nil then
                attach(descendant);
            end;
        end;

        p65.DescendantAdded:Connect(function(u66) -- Line: 276
            -- upvalues: attach (ref)
            task.defer(function() -- Line: 277
                -- upvalues: u66 (copy), attach (ref)
                if u66.Parent and u66:GetAttribute("Board") ~= nil then
                    attach(u66);
                end;
            end);
        end);
    end;

    task.spawn(function() -- Line: 285
        -- upvalues: watch (copy)
        local JazzClub = workspace:WaitForChild("JazzClub", 60);
        local v67;

        if JazzClub then
            v67 = JazzClub:FindFirstChild("Boards") or JazzClub:WaitForChild("Boards", 30);
        else
            v67 = JazzClub;
        end;

        if v67 then
            watch(v67);

            return;
        end;

        if JazzClub then
            watch(JazzClub);
        end;
    end);

    local function refreshAll(p68) -- Line: 295
        -- upvalues: u7 (copy), refreshNowPlaying (copy), readTop (copy), refreshTop (copy)
        for _, v in u7.boards do
            if v.Kind == "NowPlaying" and (p68 == nil or p68 == "NowPlaying") then
                local success, result = pcall(refreshNowPlaying, v.View);

                if not success then
                    warn("[JBS UI] now playing board: " .. tostring(result));
                end;
            elseif v.Kind == "TopMusicians" and p68 == "TopMusicians" then
                local v69 = readTop();
                v.View.Gui.Enabled = v69 ~= nil;
                local Idle = v.View.Part:FindFirstChild("Idle");

                if Idle and Idle:IsA("SurfaceGui") then
                    Idle.Enabled = v69 == nil;
                end;

                if v69 then
                    refreshTop(v.View, v69);
                end;
            end;
        end;
    end;

    State.Changed:Connect(function() -- Line: 315
        -- upvalues: refreshAll (copy)
        refreshAll("NowPlaying");
    end);
    local JBS = ReplicatedStorage:FindFirstChild("JBS");

    if JBS then
        JBS:GetAttributeChangedSignal("TopMusicians"):Connect(function() -- Line: 320
            -- upvalues: refreshAll (copy)
            refreshAll("TopMusicians");
        end);
    end;

    task.spawn(function() -- Line: 325
        -- upvalues: u7 (copy), refreshAll (copy)
        while true do
            repeat
                task.wait(1);
            until next(u7.boards) ~= nil;

            refreshAll("NowPlaying");
        end;
    end);
    u1.Refresh = refreshAll;
    u1.List = u7.boards;
    p5.Boards = u1;
end;

return u1;