-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local Songs = require(Shared.Songs);
local Chairs = require(Shared.Chairs);
local Progression = require(Shared.Progression);
local Arranger = require(Shared.Arranger);
local Instruments = require(Shared.Instruments);
local Config = require(Shared.Config);
local Countdown = require(Shared.Countdown);
local AlertBadge = require(script.Parent.AlertBadge);
local Festive = require(script.Parent.Festive);
local DuetSides = require(script.Parent.DuetSides);
local u1 = {};
local u2 = {
    Idle = "Waiting for players",
    Voting = "Vote for the next song",
    Reveal = "Song chosen",
    Prepare = "Get ready",
    Performing = "Now playing",
    Applause = "Applause!",
    Results = "Results",
    EncoreIntro = "Featured Encore",
    EncoreOutro = "Featured Encore"
};
local u3 = {
    Idle = "Waiting",
    Voting = "Vote now",
    Reveal = "Chosen",
    Prepare = "Get ready",
    Performing = "Playing",
    Applause = "Applause!",
    Results = "Results",
    EncoreIntro = "Encore",
    EncoreOutro = "Encore"
};
local u4 = {
    Idle = "Waiting",
    Voting = "Vote",
    Reveal = "Song",
    Prepare = "Ready",
    Performing = "Live",
    Applause = "Bravo!",
    Results = "Results",
    EncoreIntro = "Encore",
    EncoreOutro = "Encore"
};
local u5 = {
    Reveal = true,
    Prepare = true,
    Performing = true,
    Applause = true,
    EncoreIntro = true
};

function u1.Start(u6, u7) -- Line: 66
    -- upvalues: u1 (copy), Festive (copy), Chairs (copy), Config (copy), Songs (copy), DuetSides (copy), Arranger (copy), Instruments (copy), RunService (copy), u2 (copy), u5 (copy), u3 (copy), u4 (copy), Countdown (copy), Progression (copy), AlertBadge (copy)
    local Kit = u6.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local State = u7.State;
    local u8 = new("Frame", {
        Name = "TopBar",
        BackgroundTransparency = 0.08,
        BorderSizePixel = 0,
        ZIndex = 2,
        AnchorPoint = Vector2.new(1, 0),
        Size = UDim2.fromOffset(320, 50),
        Position = UDim2.new(1, -8, 0, 6),
        Paint = {
            BackgroundColor3 = "Panel"
        },
        Parent = u6.Layers.HUD
    }, { Kit.corner(Theme.Radius.Large), Kit.stroke("Stroke", 1.5, 0.35), Kit.gradient(Color3.fromRGB(255, 255, 255), Color3.fromRGB(175, 175, 175), 90) });
    local v9 = new("Frame", {
        Name = "Left",
        BackgroundTransparency = 1,
        ZIndex = 3,
        Size = UDim2.new(1, -22, 1, 0),
        Position = UDim2.fromOffset(10, 0),
        Parent = u8
    });
    local u10 = new("Frame", {
        Name = "Mark",
        BackgroundTransparency = 1,
        ZIndex = 3,
        Size = UDim2.fromOffset(36, 36),
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromScale(0, 0.5),
        Parent = v9
    });
    new("Frame", {
        BorderSizePixel = 0,
        Rotation = 45,
        ZIndex = 3,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(27, 27),
        Paint = {
            BackgroundColor3 = "Primary"
        },
        Parent = u10
    }, { Kit.stroke("Accent", 2, 0) });
    Kit.text({
        Text = "M",
        Font = "Display",
        Size = 20,
        Color = "AccentBright",
        Z = 4,
        Dim = UDim2.fromScale(1, 1),
        X = Enum.TextXAlignment.Center,
        Parent = u10
    });
    local u11 = new("Frame", {
        Name = "NowPlaying",
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 3,
        Size = UDim2.fromOffset(36, 36),
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromScale(0, 0.5),
        BackgroundColor3 = Color3.new(1, 1, 1),
        Parent = v9
    }, { Kit.corner(Theme.Radius.Small), Kit.stroke("Accent", 1.5, 0.2) });
    local u12 = new("UIGradient", {
        Rotation = 135,
        Parent = u11
    });
    local v13 = new("Frame", {
        Name = "Record",
        BorderSizePixel = 0,
        BackgroundTransparency = 0.12,
        ZIndex = 4,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(25, 25),
        BackgroundColor3 = Color3.fromRGB(12, 12, 14),
        Parent = u11
    }, { Kit.corner(Theme.Radius.Pill) });
    local u14 = new("Frame", {
        Name = "Label",
        BorderSizePixel = 0,
        ZIndex = 5,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(10, 10),
        Parent = v13
    }, { Kit.corner(Theme.Radius.Pill) });
    local v15 = new("Frame", {
        Name = "Beat",
        BackgroundTransparency = 1,
        ZIndex = 6,
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -3, 1, -3),
        Size = UDim2.fromOffset(13, 12),
        Parent = u11
    }, { Kit.list(Enum.FillDirection.Horizontal, 2, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Bottom) });
    local u16 = {};

    for i = 1, 3 do
        u16[i] = new("Frame", {
            BorderSizePixel = 0,
            ZIndex = 6,
            Size = UDim2.fromOffset(3, 4),
            LayoutOrder = i,
            Paint = {
                BackgroundColor3 = "Text"
            },
            Parent = v15
        });
        local _ = i;
    end;

    local u17 = Kit.text({
        Name = "Phase",
        Text = "",
        Font = "Display",
        Size = 15,
        Color = "Accent",
        Z = 3,
        Truncate = true,
        Wrap = false,
        Dim = UDim2.new(1, -46, 0, 20),
        Pos = UDim2.fromOffset(44, 6),
        Parent = v9
    });
    local u18 = Kit.text({
        Name = "Detail",
        Text = "",
        Size = 12,
        Color = "TextDim",
        Z = 3,
        Truncate = true,
        Wrap = false,
        Dim = UDim2.new(1, -46, 0, 16),
        Pos = UDim2.fromOffset(44, 26),
        Parent = v9
    });
    local u19 = new("Frame", {
        Name = "TimerBar",
        BorderSizePixel = 0,
        ZIndex = 3,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 12, 1, -3),
        Size = UDim2.new(0, 0, 0, 3),
        Paint = {
            BackgroundColor3 = "Accent"
        },
        Parent = u8
    }, { Kit.corner(Theme.Radius.Pill) });
    u1.TitleOnly = false;
    u1.TitleRight = 44;
    u1.PhaseNormal = {
        Position = u17.Position,
        Size = u17.Size,
        X = u17.TextXAlignment,
        Y = u17.TextYAlignment,
        Wrap = u17.TextWrapped,
        Trunc = u17.TextTruncate
    };

    function u1.SetTitleOnly(p20) -- Line: 117
        -- upvalues: u1 (ref), u18 (copy), u17 (copy)
        if u1.TitleOnly == p20 then
            return;
        end;

        u1.TitleOnly = p20;
        local PhaseNormal = u1.PhaseNormal;
        u18.Visible = not p20;

        if p20 then
            u17.Position = UDim2.fromOffset(44, 2);
            u17.Size = UDim2.new(1, -44 - u1.TitleRight, 1, -9);
            u17.TextXAlignment = Enum.TextXAlignment.Center;
            u17.TextYAlignment = Enum.TextYAlignment.Center;
            u17.TextWrapped = true;
            u17.TextTruncate = Enum.TextTruncate.None;

            return;
        end;

        local Size = PhaseNormal.Size;
        u17.Position = PhaseNormal.Position;
        u17.Size = Size;
        local Y = PhaseNormal.Y;
        u17.TextXAlignment = PhaseNormal.X;
        u17.TextYAlignment = Y;
        local Trunc = PhaseNormal.Trunc;
        u17.TextWrapped = PhaseNormal.Wrap;
        u17.TextTruncate = Trunc;
    end;

    local u21 = new("Frame", {
        Name = "Dock",
        BackgroundTransparency = 0.12,
        BorderSizePixel = 0,
        ZIndex = 2,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 1, -10),
        Size = UDim2.fromOffset(0, 58),
        AutomaticSize = Enum.AutomaticSize.X,
        Paint = {
            BackgroundColor3 = "Panel"
        },
        Parent = u6.Layers.HUD
    }, {
        Kit.corner(Theme.Radius.Large),
        Kit.stroke("Stroke", 1.5, 0.35),
        Kit.pad(6, 8, 6, 8),
        Kit.list(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)
    });
    Festive.sprig(u8, "TopRight", 26, 4, 7);
    local u22 = u21:FindFirstChildOfClass("UIListLayout");
    local u23 = Kit.chip("Rookie", "Primary", {
        Name = "Rank",
        Height = 40,
        Order = 2,
        TextSize = 15,
        Z = 3,
        Parent = u8
    });
    u23.Visible = false;
    local u24 = new("Frame", {
        Name = "Stack",
        BackgroundTransparency = 1,
        LayoutOrder = 20,
        ZIndex = 3,
        Size = UDim2.fromOffset(104, 46),
        Parent = u21
    }, { Kit.list(Enum.FillDirection.Vertical, 4, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center) });
    local u25 = new("Frame", {
        Name = "CoinBag",
        BackgroundTransparency = 0.08,
        BorderSizePixel = 0,
        ZIndex = 2,
        Position = UDim2.fromOffset(8, 8),
        Size = UDim2.fromOffset(0, 44),
        AutomaticSize = Enum.AutomaticSize.X,
        Paint = {
            BackgroundColor3 = "Panel"
        },
        Parent = u6.Layers.HUD
    }, {
        Kit.corner(Theme.Radius.Pill),
        Kit.stroke("Stroke", 1.5, 0.3),
        Kit.pad(0, 7, 0, 12),
        Kit.list(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)
    });
    Kit.icon("bag", u25, 22, 3, "AccentBright").LayoutOrder = 1;
    local u26 = Kit.text({
        Name = "Cash",
        Text = "0",
        Font = "BodyBold",
        Size = 18,
        Color = "AccentBright",
        Order = 2,
        Z = 3,
        Wrap = false,
        Dim = UDim2.fromOffset(0, 44),
        Auto = Enum.AutomaticSize.X,
        Parent = u25
    });
    Kit.cashPlus({
        Order = 3,
        Z = 3,
        Parent = u25,

        OnClick = function() -- Line: 176, Name: OnClick
            -- upvalues: u6 (copy)
            u6.Open("Shop", {
                Tab = "Passes",
                Focus = "Cash",
                From = "Plus"
            });
        end
    });
    u1.CoinBag = u25;
    local u27 = { {
            Id = "Band",
            Text = "Join Band",
            Icon = "note",
            Style = "Gold"
        }, {
            Id = "Wardrobe",
            Text = "Wardrobe",
            Icon = "hanger",
            Style = "Ghost"
        }, {
            Id = "Shop",
            Text = "Shop",
            Icon = "bag",
            Style = "Ghost"
        }, {
            Id = "Profile",
            Text = "Profile",
            Icon = "person",
            Style = "Ghost"
        }, {
            Id = "Settings",
            Text = "Settings",
            Icon = "gear",
            Style = "Ghost"
        } };
    local u28 = {};

    for i, v in u27 do
        local Id = v.Id;
        local button = Kit.button;
        local v29 = {
            Z = 3,
            Name = v.Id,
            Text = v.Text
        };
        local v30;

        if v.Id == "Band" then
            v30 = nil;
        else
            v30 = v.Icon;
        end;

        v29.Glyph = v30;
        v29.Style = v.Style;
        v29.Size = UDim2.fromOffset(104, 46);
        v29.Order = 10 + i;
        v29.TextSize = v.Id == "Settings" and 13 or 14;
        local v31;

        if v.Id == "Settings" then
            v31 = u24;
        else
            v31 = u21;
        end;

        v29.Parent = v31;

        function v29.OnClick() -- Line: 193
            -- upvalues: u28 (copy), v (copy), Kit (copy), u6 (copy), u1 (ref)
            local v32 = u28[v.Id];

            if v32 and v32:GetAttribute("Locked") then
                Kit.sound("Tick");
                u6.Toast(string.format("%s opens after your first song with the band.", v.Text), "Info");

                return;
            end;

            if v.Id == "Band" and (v32 and (v32:GetAttribute("LeaveBand") and u1.ConfirmLeaveBand)) then
                u1.ConfirmLeaveBand();

                return;
            end;

            u6.Toggle(v.Id, v.Id == "Shop" and {
                From = "Dock"
            } or nil);
        end;

        u28[Id] = button(v29);
    end;

    local u33 = {};

    for _, v in u27 do
        if v.Id ~= "Band" then
            u28[v.Id].Label.TextTruncate = Enum.TextTruncate.None;
            local v34 = Kit.text({
                Name = "Caption",
                Font = "BodyBold",
                Size = 12,
                Color = "Text",
                Z = 5,
                Wrap = false,
                Text = v.Text,
                Dim = UDim2.new(1, -4, 0, 17),
                Pos = UDim2.new(0, 2, 0.5, 3),
                X = Enum.TextXAlignment.Center,
                Parent = u28[v.Id]
            });
            v34.Visible = false;
            u33[v.Id] = {
                Caption = v34
            };
        end;
    end;

    local u35 = Kit.button({
        Name = "ChangeInstruments",
        Text = "Change Instruments",
        Style = "Ghost",
        Order = 11,
        TextSize = 14,
        Z = 3,
        Size = UDim2.fromOffset(176, 46),
        Parent = u21,

        OnClick = function() -- Line: 245, Name: OnClick
            -- upvalues: u6 (copy)
            u6.Toggle("Band");
        end
    });
    u35.Visible = false;
    u35.Label.TextTruncate = Enum.TextTruncate.None;
    local u37 = Kit.button({
        Name = "Practice",
        Text = "Practice",
        Glyph = "door",
        Style = "Ghost",
        Order = 1,
        TextSize = 13,
        Z = 3,
        Size = UDim2.fromOffset(104, 21),
        Parent = u24,

        OnClick = function() -- Line: 258, Name: OnClick
            -- upvalues: u6 (copy)
            local v36 = u6.Screens and u6.Screens.Practice;

            if v36 and v36.OpenFromDock then
                v36.OpenFromDock();
            end;
        end
    });
    u37.Label.TextTruncate = Enum.TextTruncate.None;

    local function setTabIcon(p38, p39, p40) -- Line: 224
        -- upvalues: u33 (copy), Kit (copy), u28 (copy)
        local v41 = u33[p38];

        if v41.Icon and (v41.IconName == p39 and v41.IconToken == p40) then
            return;
        end;

        if v41.Icon then
            v41.Icon:Destroy();
        end;

        local v42 = Kit.icon(p39, u28[p38], 22, 5, p40 or "Accent");
        v42.Name = "TabIcon";
        v42.AnchorPoint = Vector2.new(0.5, 1);
        v42.Position = UDim2.new(0.5, 0, 0.5, 2);
        v41.Icon = v42;
        v41.IconName = p39;
        v41.IconToken = p40;
    end;

    for _, v in { u37, u28.Settings } do
        local TouchMin = v:FindFirstChild("TouchMin");

        if TouchMin then
            TouchMin.Name = "StackTouchMin";
        end;

        local v43 = v:FindFirstChildOfClass("UICorner");

        if v43 and v == u37 then
            v43.CornerRadius = Theme.Radius.Small;
        end;
    end;

    u1.PracticeButton = u37;
    u21.Active = true;
    local Band = u28.Band;
    local u44 = new("Frame", {
        Name = "TabTop",
        BackgroundTransparency = 1,
        ZIndex = 4,
        Visible = false,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 0, 0.5, 2),
        Size = UDim2.new(1, 0, 0, 22),
        Parent = Band
    }, { Kit.list(Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center) });
    local u45 = Kit.icon("note", Band, 22, 5, "OnGold");
    u45.AnchorPoint = Vector2.new(0, 0.5);
    u45.Position = UDim2.new(0, 8, 0.5, 0);
    u45.LayoutOrder = 1;
    local u46 = Kit.icon("door", Band, 22, 5, "Text");
    u46.AnchorPoint = Vector2.new(0, 0.5);
    u46.Position = UDim2.new(0, 8, 0.5, 0);
    u46.LayoutOrder = 1;
    u46.Visible = false;
    local u47 = Kit.text({
        Name = "Status",
        Text = "",
        Font = "BodyMedium",
        Size = 12,
        Color = "OnGold",
        Order = 2,
        Z = 4,
        Truncate = true,
        Wrap = false,
        Dim = UDim2.new(1, -40, 0, 14),
        Pos = UDim2.fromOffset(32, 25),
        X = Enum.TextXAlignment.Center,
        Parent = Band
    });
    local u48 = new("Frame", {
        Name = "Shine",
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 3,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.new(1, 1, 1),
        Parent = Band
    }, { Kit.corner(Theme.Radius.Medium) });
    local u49 = new("UIGradient", {
        Rotation = 20,
        Offset = Vector2.new(-1, 0),
        Parent = u48
    });
    u49.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.4, 1),
        NumberSequenceKeypoint.new(0.5, 0.6),
        NumberSequenceKeypoint.new(0.6, 1),
        NumberSequenceKeypoint.new(1, 1)
    });
    local u53 = Kit.button({
        Name = "LeaveStage",
        Text = "Leave",
        Glyph = "door",
        GlyphToken = "Text",
        Style = "Danger",
        TextSize = 15,
        Z = 3,
        Size = UDim2.fromOffset(112, 44),
        Anchor = Vector2.new(1, 0),
        Pos = UDim2.new(1, -396, 0, 12),
        Parent = u6.Layers.HUD,

        OnClick = function() -- Line: 313, Name: OnClick
            -- upvalues: State (copy), u6 (copy), u7 (copy)
            local v50 = State.AmFeatured();
            u6.Confirm({
                Cancel = "Keep playing",
                Danger = true,
                Title = v50 and "Stop your encore?" or "Leave now?",
                Text = v50 and "The song ends here. Your encore is saved if it isn\'t half over." or "You won\'t earn rewards for this song.",
                Ok = v50 and "Stop" or "Leave now"
            }, function(p51) -- Line: 316
                -- upvalues: u7 (ref), u6 (ref)
                if p51 then
                    local v52 = u7.Actions.Call("LeaveNow", nil);

                    if not v52.ok and v52.err then
                        u6.Toast(v52.err, "Error");
                    end;
                end;
            end);
        end
    });
    u53.Visible = false;

    function u1.ConfirmLeaveBand() -- Line: 327
        -- upvalues: State (copy), u6 (copy), u7 (copy)
        local v54;

        if State.Phase() == "Performing" then
            v54 = State.MySavedChair() == nil;
        else
            v54 = false;
        end;

        u6.Confirm({
            Title = "Leave the band?",
            Ok = "Leave band",
            Cancel = "Stay",
            Danger = true,
            Text = v54 and "You won\'t earn rewards for this song." or (State.MySavedChair() and "You give up your chair. You can join again after the encore." or "You go back to the audience. You can join again with Join Band.")
        }, function(p55) -- Line: 332
            -- upvalues: u7 (ref), u6 (ref)
            if p55 then
                local v56 = u7.Actions.Call("LeaveNow", nil);

                if not v56.ok and v56.err then
                    u6.Toast(v56.err, "Error");
                end;
            end;
        end);
    end;

    u1.Buttons = u28;

    function u1.FirstButton() -- Line: 342
        -- upvalues: u28 (copy)
        return u28.Band;
    end;

    local u57 = false;
    local u58 = false;
    local u59 = false;
    local u60 = {
        Wardrobe = true,
        Shop = true,
        Profile = true
    };

    local function firstSongDone() -- Line: 356
        -- upvalues: State (copy)
        local Profile = State.Profile;

        if not Profile then
            return nil;
        end;

        if type(Profile.Ftue) == "table" and Profile.Ftue.FirstSongDone ~= nil then
            return Profile.Ftue.FirstSongDone == true;
        end;

        local v61;

        if Profile.Stats == nil then
            v61 = false;
        else
            v61 = (tonumber(Profile.Stats.Songs) or 0) > 0;
        end;

        return v61;
    end;

    local Profile = State.Profile;
    local v62;

    if Profile then
        if type(Profile.Ftue) == "table" and Profile.Ftue.FirstSongDone ~= nil then
            v62 = Profile.Ftue.FirstSongDone == true;
        elseif Profile.Stats == nil then
            v62 = false;
        else
            v62 = (tonumber(Profile.Stats.Songs) or 0) > 0;
        end;
    else
        v62 = nil;
    end;

    local u63 = v62 ~= true;
    local u64 = {};

    local function badgeOff(p65) -- Line: 368
        -- upvalues: u64 (copy)
        local v66 = u64[p65];

        if v66 then
            u64[p65] = nil;
            v66:Destroy();
        end;
    end;

    local function newBadge(u67) -- Line: 375
        -- upvalues: u28 (copy), u64 (copy), new (copy), Kit (copy), Theme (copy)
        local v68 = u28[u67];

        if not v68 or u64[u67] then
            return;
        end;

        local u69 = new("Frame", {
            Name = "NewBadge",
            BorderSizePixel = 0,
            ZIndex = 8,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, 0, 0, -8),
            Size = UDim2.fromOffset(44, 20),
            Paint = {
                BackgroundColor3 = "Danger"
            },
            Parent = v68
        }, { Kit.corner(Theme.Radius.Pill) });
        Kit.text({
            Text = "NEW!",
            Font = "BodyBold",
            Size = 13,
            Color = "Text",
            Z = 9,
            Wrap = false,
            Dim = UDim2.fromScale(1, 1),
            X = Enum.TextXAlignment.Center,
            Parent = u69
        });
        u64[u67] = u69;

        if not Kit.Reduced() then
            local u70 = new("UIScale", {
                Scale = 1,
                Parent = u69
            });
            task.spawn(function() -- Line: 387
                -- upvalues: u69 (copy), Kit (ref), u70 (copy), Theme (ref)
                local os_clock_ret = os.clock();

                while u69.Parent and os.clock() - os_clock_ret < 60 do
                    Kit.tween(u70, Theme.Motion.Medium, {
                        Scale = 1.2
                    });
                    task.wait(0.4);
                    Kit.tween(u70, Theme.Motion.Medium, {
                        Scale = 1
                    });
                    task.wait(1.1);
                end;
            end);
        end;

        v68.Activated:Connect(function() -- Line: 397
            -- upvalues: u67 (copy), u64 (ref)
            local v71 = u67;
            local v72 = u64[v71];

            if v72 then
                u64[v71] = nil;
                v72:Destroy();
            end;
        end);
    end;

    local function shortChair(p73) -- Line: 402
        -- upvalues: Chairs (ref)
        if p73 then
            p73 = Chairs.ById[p73];
        end;

        return p73 and p73.Short or "";
    end;

    function u1.SeatEta() -- Line: 413
        -- upvalues: State (copy), Config (ref)
        if State.MyState() ~= "Queued" then
            return nil;
        end;

        local Phase = Config.Phase;
        local v74 = State.Phase();
        local v75 = State.TimeLeft();
        local v76 = State.Session();
        local v77 = (v76 and v76.Featured or State.Phase() == "EncoreIntro") and 2 or (Phase.ResultsSeconds or 8);
        local v78 = (Phase.ApplauseSeconds or 3) + v77;
        local ServerTimeNow = workspace:GetServerTimeNow();
        local v79 = not ((v74 == "Reveal" or v74 == "Prepare") and (v76 and (tonumber(v76.StartTime) and (tonumber(v76.EndTime) and v76.StartTime >= ServerTimeNow - 2)))) and 150 or v76.EndTime - v76.StartTime;
        local v80 = (Phase.RevealSeconds or 3.5) + (Phase.PrepareSeconds or 2.5);

        if v74 == "Performing" then
            return v75 + v78, true;
        end;

        if v74 == "Applause" then
            return v75 + v77, true;
        end;

        if v74 == "Results" or v74 == "EncoreOutro" then
            return v75, true;
        end;

        if v74 == "EncoreIntro" then
            return v75 + (Phase.PrepareSeconds or 2.5) + 85 + v78, false;
        end;

        if v74 == "Voting" then
            return v75 + v80 + v79 + v78, false;
        end;

        if v74 == "Reveal" then
            return v75 + (Phase.PrepareSeconds or 2.5) + v79 + v78, v79 ~= 150;
        end;

        if v74 == "Prepare" then
            return v75 + v79 + v78, v79 ~= 150;
        end;

        return nil;
    end;

    function u1.Clock(p81) -- Line: 446
        local math_floor_ret = math.floor(p81 + 0.5);
        local math_max_ret = math.max(0, math_floor_ret);

        return string.format("%d:%02d", math_max_ret // 60, math_max_ret % 60);
    end;

    local u82 = {};

    local function fitText(p83, p84, p85) -- Line: 457
        -- upvalues: Kit (copy), u82 (copy)
        local v86 = table.concat(p84, "\n") .. "|" .. tostring(p83.AbsoluteSize) .. "|" .. Kit.MinText;

        if u82[p83] == v86 then
            return;
        end;

        u82[p83] = v86;

        for i, v in p84 do
            local v87 = i;
            local v88 = v;

            for i2, v2 in p85 do
                p83.Text = v88;
                Kit.minText(p83, v2);

                if p83.TextFits or v87 == #p84 and i2 == #p85 then
                    return;
                end;
            end;
        end;
    end;

    local function fitStack(p89) -- Line: 478
        -- upvalues: Kit (copy), u37 (copy), u28 (copy), u33 (copy), u57 (ref), setTabIcon (copy), u24 (copy), Theme (copy)
        local v90 = Kit.MinTouch or 0;
        local math_max_ret = math.max(46, v90);
        local math_floor_ret = math.floor((math_max_ret - 3) / 2);
        local Visible = u37.Visible;
        local Settings = u28.Settings;
        local Settings2 = u33.Settings;
        local Profile2 = u28.Profile;

        if u57 and not Visible then
            Kit.setButtonText(Settings, "");

            if Settings:GetAttribute("Glyph") ~= nil then
                Kit.setButtonIcon(Settings, nil);
            end;

            setTabIcon("Settings", "gear");
            local Caption = Settings2.Caption;
            Settings2.Icon.Visible = true;
            Caption.Visible = true;
        else
            if Settings2.Icon then
                Settings2.Icon.Visible = false;
            end;

            Settings2.Caption.Visible = false;
            Kit.setButtonText(Settings, "Settings");

            if Settings:GetAttribute("Glyph") ~= "gear" or Settings:GetAttribute("GlyphToken") ~= nil then
                Kit.setButtonIcon(Settings, "gear");
            end;
        end;

        local v91;

        if Visible then
            v91 = math_floor_ret;
        else
            v91 = math_max_ret;
        end;

        Settings.Size = UDim2.fromOffset(p89, v91);
        u37.Size = UDim2.fromOffset(p89, math_floor_ret);
        u24.Size = UDim2.fromOffset(p89, math_max_ret);
        local v92 = u24:FindFirstChildOfClass("UIListLayout");

        if v92 then
            v92.Padding = UDim.new(0, math_max_ret - math_floor_ret * 2);
        end;

        local v93 = Settings:FindFirstChildOfClass("UICorner");

        if v93 then
            local v94;

            if Visible then
                v94 = Theme.Radius.Small;
            else
                v94 = Theme.Radius.Medium;
            end;

            v93.CornerRadius = v94;
        end;

        for _, v in { u37, Settings } do
            local StackTouchMin = v:FindFirstChild("StackTouchMin");

            if StackTouchMin then
                StackTouchMin.MinSize = Vector2.new(v90, 0);
            end;
        end;

        local v95;

        if Visible then
            v95 = u37;
        else
            v95 = Settings;
        end;

        Profile2.NextSelectionRight = v95;
        u37.NextSelectionLeft = Profile2;
        Settings.NextSelectionLeft = Profile2;
        u37.NextSelectionDown = Settings;
        local v96;

        if Visible then
            v96 = u37;
        else
            v96 = nil;
        end;

        Settings.NextSelectionUp = v96;
    end;

    local function sizeDock() -- Line: 531
        -- upvalues: u57 (ref), u22 (copy), fitStack (copy), Kit (copy), u37 (copy), u27 (copy), u35 (copy), u28 (copy)
        if not u57 then
            u22.Padding = UDim.new(0, 6);
            fitStack(104);

            return;
        end;

        local u97 = Kit.MinTouch or 0;
        local v98 = Kit.Base.X - 8;
        local Visible = u37.Visible;

        local function width(p99, p100, p101, p102, p103) -- Line: 540
            -- upvalues: u27 (ref), Visible (copy), u35 (ref)
            local v104 = p99 + 16;
            local v105 = 5;

            for _, v in u27 do
                if v.Id ~= "Band" and v.Id ~= "Settings" then
                    v104 = v104 + p101(v.Id);
                end;
            end;

            if not Visible then
                p102 = p101("Settings");
            end;

            local v106 = v104 + p102;

            if u35.Visible then
                v106 = v106 + p100;
                v105 = v105 + 1;
            end;

            return v106 + (v105 - 1) * p103;
        end;

        local function wide(p107) -- Line: 555
            return p107 == "Wardrobe" and 68 or 62;
        end;

        local function slim(p108) -- Line: 558
            -- upvalues: u97 (copy)
            return math.max(u97, p108 == "Wardrobe" and 64 or 52);
        end;

        local v109 = width(76, 90, wide, 84, 6) <= v98;

        if not v109 then
            wide = slim;
        end;

        local v110 = (v109 or width(76, 84, slim, 78, 6) <= v98) and 6 or 4;

        for _, v in u27 do
            if v.Id ~= "Band" and v.Id ~= "Settings" then
                u28[v.Id].Size = UDim2.fromOffset(wide(v.Id), 46);
            end;
        end;

        u35.Size = UDim2.fromOffset(v109 and 90 or 84, 46);
        u22.Padding = UDim.new(0, v110);
        local v111;

        if Visible then
            v111 = v109 and 84 or 78;
        else
            v111 = wide("Settings");
        end;

        fitStack(v111);
    end;

    local u112 = nil;

    local function refreshBand() -- Line: 576
        -- upvalues: State (copy), Chairs (ref), Band (copy), u58 (ref), u1 (ref), u63 (ref), u57 (ref), u112 (ref), Kit (copy), u45 (copy), u46 (copy), u35 (copy), u37 (copy), sizeDock (copy), u47 (copy)
        local v113 = State.MyState();
        local _, v114 = State.SectionCounts("Next");
        local string_format_ret = string.format("%d/%d", v114, #Chairs.List);
        local v115 = State.MySavedChair();
        local v116;

        if v115 == nil and State.SavedSeats() ~= nil then
            v116 = State.AmFeatured();
        else
            v116 = false;
        end;

        if Band.Visible == v116 then
            Band.Visible = not v116;
        end;

        local v117, v118, v119, v120;

        if v115 and not u58 then
            v117 = "LEAVE BAND";

            if v115 then
                v115 = Chairs.ById[v115];
            end;

            v118 = v115 and v115.Short or "";
            string_format_ret = "";
            v119 = "Leave Band";
            v120 = "Danger";
        elseif v116 then
            v117 = "ON STAGE";
            v118 = "";
            string_format_ret = "";
            v119 = "On stage";
            v120 = "Primary";
        elseif v113 == "Queued" then
            local v121 = u1.SeatEta();
            local v122;

            if v121 then
                local math_floor_ret = math.floor(v121 + 0.5);
                local math_max_ret = math.max(0, math_floor_ret);
                v122 = string.format("%d:%02d", math_max_ret // 60, math_max_ret % 60);
            else
                v122 = nil;
            end;

            v117 = "UP NEXT";
            local v123 = State.MyNext();

            if v123 then
                v123 = Chairs.ById[v123];
            end;

            v118 = (v123 and v123.Short or "") .. (not v122 and "" or " · " .. v122);
            string_format_ret = v122 or "";
            v119 = "Up next";
            v120 = "Secondary";
        elseif v113 ~= "Active" and v113 ~= "Returning" or u58 then
            if v113 == "Active" then
                local v124 = State.MyChair();
                local v125 = State.MyNext();

                if v125 and v125 ~= v124 then
                    v117 = "SWITCHING";

                    if v125 then
                        v125 = Chairs.ById[v125];
                    end;

                    v118 = "to " .. (v125 and v125.Short or "");
                    string_format_ret = "";
                    v119 = "Switching";
                    v120 = "Primary";
                else
                    v117 = "ON STAGE";

                    if v124 then
                        v124 = Chairs.ById[v124];
                    end;

                    v118 = v124 and v124.Short or "";
                    string_format_ret = "";
                    v119 = "On stage";
                    v120 = "Primary";
                end;
            elseif v113 == "Returning" then
                v117 = "LEAVING";
                v118 = "after this song";
                string_format_ret = "";
                v119 = "Leaving";
                v120 = "Ghost";
            else
                v118 = string_format_ret .. " musicians";
                v117 = "JOIN BAND";
                v119 = "Join Band";
                v120 = "Gold";
            end;
        else
            v117 = "LEAVE BAND";
            local v126 = State.MyChair();

            if v126 then
                v126 = Chairs.ById[v126];
            end;

            v118 = v126 and v126.Short or "";
            string_format_ret = "";
            v119 = "Leave Band";
            v120 = "Danger";
        end;

        local v127 = v117 == "LEAVE BAND";
        local v128 = not (v127 or (v116 or u63));

        if v128 then
            if v113 == "Active" or v113 == "Returning" then
                v128 = false;
            else
                v128 = v113 ~= "Queued";
            end;
        end;

        local table_concat_ret = table.concat({
            v117,
            v118,
            string_format_ret,
            v119,
            v120,
            tostring(u57),
            (tostring(v128))
        }, "|");

        if table_concat_ret == u112 then
            return;
        end;

        u112 = table_concat_ret;

        if Band:GetAttribute("Style") ~= v120 then
            Kit.setStyle(Band, v120);
        end;

        Band:SetAttribute("LeaveBand", v127 and true or nil);
        u45.Visible = not v127;
        u46.Visible = v127;

        if u35.Visible ~= v127 or u37.Visible ~= v128 then
            u35.Visible = v127;
            u37.Visible = v128;
            sizeDock();
        end;

        Kit.paint(u47, "TextColor3", v120 == "Gold" and "OnGold" or "Text");

        if u57 then
            Kit.setButtonText(Band, v119);
            u47.Text = string_format_ret;
            u47.Visible = string_format_ret ~= "";

            return;
        end;

        Kit.setButtonText(Band, v117);
        u47.Text = v118;
        u47.Visible = true;
    end;

    local Players = game:GetService("Players");

    local function seatedInClub() -- Line: 647
        -- upvalues: Players (copy)
        local v129 = Players.LocalPlayer and Players.LocalPlayer.Character;

        if v129 then
            v129 = v129:FindFirstChildOfClass("Humanoid");
        end;

        local v130;

        if v129 == nil then
            v130 = false;
        else
            v130 = v129.SeatPart ~= nil;
        end;

        return v130;
    end;

    local function placeDock() -- Line: 656
        -- upvalues: Kit (copy), u22 (copy), u6 (copy), u21 (copy)
        local math_max_ret = math.max(0.01, Kit.Scale or 1);
        local v131 = (not u22 and 0 or u22.AbsoluteContentSize.X) / math_max_ret + 16;
        local v132 = Kit.touchZone(u6.Layers.HUD);
        local v133 = Kit.Base.X / 2;
        local v134 = 10;

        if v132 then
            if v131 <= v132.Right - v132.Left - 8 then
                v133 = (v132.Left + v132.Right) / 2;
            else
                local v135 = math.ceil(v132.Top) + 4;
                v134 = math.max(10, v135);
            end;
        end;

        u21.Position = UDim2.new(0, v133, 1, -v134);
        local v136 = not u21.Visible and 0 or v134 + 46 + 12 + 4;

        if v136 ~= Kit.DockSpace then
            Kit.DockSpace = v136;
            Kit.DockChanged:Fire(v136);
        end;
    end;

    u1.PlaceDock = placeDock;

    local function layout() -- Line: 677
        -- upvalues: u57 (ref), Kit (copy), u59 (ref), u28 (copy), u27 (copy), u63 (ref), u60 (copy), u33 (copy), setTabIcon (copy), u44 (copy), u45 (copy), u46 (copy), u47 (copy), Band (copy), u35 (copy), u112 (ref), refreshBand (copy), sizeDock (copy), State (copy), u21 (copy), u58 (ref), u6 (copy), u25 (copy), Players (copy), u53 (copy), u8 (copy), u1 (ref), u17 (copy), u19 (copy), placeDock (copy)
        u57 = Kit.Compact or Kit.Narrow;
        local v137 = Kit.TopbarLeft or 0;
        local v138 = Kit.TopbarRight or 0;
        u59 = false;

        for i, v in u28 do
            local v139 = v;
            local v140 = i;
            local v141 = nil;

            for _, v2 in u27 do
                if v2.Id == v140 then
                    v141 = v2;
                end;
            end;

            if v140 == "Band" then
                v139.Size = UDim2.fromOffset(u57 and 76 or 150, 46);
            elseif v140 ~= "Settings" then
                local v142 = u63 and u60[v140] == true;
                local v143 = v142 and "lock" or v141.Icon;
                local v144 = v142 and "TextDim" or nil;
                local v145 = u33[v140];

                if u57 then
                    Kit.setButtonText(v139, "");

                    if v139:GetAttribute("Glyph") ~= nil then
                        Kit.setButtonIcon(v139, nil);
                    end;

                    setTabIcon(v140, v143, v144);
                    v145.Icon.Visible = true;
                    v145.Caption.Visible = true;
                    Kit.paint(v145.Caption, "TextColor3", v142 and "TextDim" or "Text");
                    v139.Size = UDim2.fromOffset(62, 46);
                else
                    if v145.Icon then
                        v145.Icon.Visible = false;
                    end;

                    v145.Caption.Visible = false;
                    Kit.setButtonText(v139, v141.Text);

                    if v139:GetAttribute("Glyph") ~= v143 or v139:GetAttribute("GlyphToken") ~= v144 then
                        Kit.setButtonIcon(v139, v143, v144);
                    end;

                    v139.Size = UDim2.fromOffset(v140 == "Wardrobe" and 122 or 104, 46);
                end;

                if v139:FindFirstChild("Label") then
                    Kit.paint(v139.Label, "TextColor3", v142 and "TextDim" or "Text");
                end;

                v139:SetAttribute("Locked", v142 and true or nil);
            end;
        end;

        if u57 then
            u44.Visible = true;

            for _, v in { u45, u46 } do
                v.Parent = u44;
                v.AnchorPoint = Vector2.zero;
            end;

            u47.Parent = u44;
            u47.AutomaticSize = Enum.AutomaticSize.X;
            u47.Size = UDim2.fromOffset(0, 22);
            u47.TextXAlignment = Enum.TextXAlignment.Left;
            Band.Label.TextWrapped = false;
            Band.Label.Position = UDim2.new(0, 2, 0.5, 3);
            Band.Label.Size = UDim2.new(1, -4, 0, 17);
        else
            u44.Visible = false;

            for _, v in { u45, u46 } do
                v.Parent = Band;
                v.AnchorPoint = Vector2.new(0, 0.5);
                v.Position = UDim2.new(0, 8, 0.5, 0);
            end;

            u47.Parent = Band;
            u47.AutomaticSize = Enum.AutomaticSize.None;
            u47.TextXAlignment = Enum.TextXAlignment.Center;
            Band.Label.TextWrapped = true;
            Band.Label.Position = UDim2.fromOffset(32, 4);
            Band.Label.Size = UDim2.new(1, -40, 0, 20);
            u47.Position = UDim2.fromOffset(32, 25);
            u47.Size = UDim2.new(1, -40, 0, 14);
        end;

        if u57 then
            if u35:GetAttribute("Glyph") ~= nil then
                Kit.setButtonIcon(u35, nil);
            end;

            u35.Label.TextWrapped = true;
            u35.Label.Position = UDim2.fromOffset(3, 0);
            u35.Label.Size = UDim2.new(1, -6, 1, 0);
            u35.Size = UDim2.fromOffset(90, 46);
        else
            if u35:GetAttribute("Glyph") == nil then
                Kit.setButtonIcon(u35, "notes");
            end;

            u35.Size = UDim2.fromOffset(176, 46);
        end;

        u112 = nil;
        refreshBand();
        sizeDock();
        local v146 = State.MyState();
        u21.Visible = not u58 and #u6.Stack == 0;
        local v147 = not u58;

        if v147 then
            if v146 == "Active" or (v146 == "Returning" or v146 == "Practice") then
                v147 = false;
            else
                local v148 = Players.LocalPlayer and Players.LocalPlayer.Character;

                if v148 then
                    v148 = v148:FindFirstChildOfClass("Humanoid");
                end;

                local v149;

                if v148 == nil then
                    v149 = false;
                else
                    v149 = v148.SeatPart ~= nil;
                end;

                v147 = not v149;
            end;
        end;

        u25.Visible = v147;
        u53.Visible = u58 and (v146 == "Active" and true or v146 == "Returning");
        local v150;

        if Kit.Narrow then
            v150 = Kit.Base.X - 16;
            u8.Position = UDim2.new(1, -8, 0, 4 + (Kit.TopbarBottom or 0));

            if u53.Visible then
                v150 = Kit.Base.X - 16 - 112 - 8;
                u8.Position = UDim2.new(1, -128, 0, 4 + (Kit.TopbarBottom or 0));
            end;

            u25.Position = UDim2.fromOffset(8, 4 + (Kit.TopbarBottom or 0) + 62);
        else
            local v151 = u25.AbsoluteSize.X / math.max(0.01, Kit.Scale or 1);
            local math_floor_ret = math.floor(Kit.Base.X * 0.24);
            local math_clamp_ret = math.clamp(math_floor_ret, 230, 320);
            local math_min_ret = math.min(math_clamp_ret, Kit.Base.X - v137 - v138 - 16 - v151 - 16);
            v150 = math.max(200, math_min_ret);
            u8.Position = UDim2.new(1, -8 - v138, 0, 6);
            u25.Position = UDim2.fromOffset(8 + v137, 8);
        end;

        local v152 = u58 and Kit.laneColumns(true);

        if v152 then
            v150 = math.min(v150, v152.Right.W - v138);
        end;

        local v153;

        if u58 and not Kit.Narrow then
            v153 = Kit.lanesRoom();
        else
            v153 = nil;
        end;

        if not v152 then
            if v153 == nil then
                v152 = false;
            else
                v152 = 120 + v138 + 8 <= v153;
            end;
        end;

        u8.Size = UDim2.fromOffset(v150, 50);
        u1.TitleRight = v150 - 22 - 88 >= 90 and 44 or 6;

        if u1.TitleOnly then
            u17.Size = UDim2.new(1, -44 - u1.TitleRight, 1, -9);
        end;

        u19.Position = UDim2.new(0, 12, 1, -3);
        u1.TimerWidth = math.max(0.1, (v150 - 24) / v150);

        if Kit.Narrow then
            u53.Position = UDim2.new(1, -8, 0, 4 + (Kit.TopbarBottom or 0));
        elseif v152 then
            u53.Position = UDim2.new(1, -8 - v138, 0, 62);
        else
            u53.Position = UDim2.new(1, -8 - v138 - v150 - 8, 0, 12);
        end;

        if (v152 and not Kit.Narrow and true or false) ~= u53:HasTag("JBS_ToastAvoid") then
            if v152 and not Kit.Narrow then
                u53:AddTag("JBS_ToastAvoid");
            else
                u53:RemoveTag("JBS_ToastAvoid");
            end;
        end;

        placeDock();
    end;

    Kit.Resized:Connect(layout);
    Kit.LanesChanged:Connect(layout);

    local function pushRoomTop() -- Line: 844
        -- upvalues: Kit (copy), u8 (copy), u53 (copy)
        if not Kit.Narrow then
            Kit.roomTop(nil);

            return;
        end;

        local v154 = u8.AbsolutePosition.Y + u8.AbsoluteSize.Y;

        if u53.Visible then
            v154 = math.max(v154, u53.AbsolutePosition.Y + u53.AbsoluteSize.Y);
        end;

        Kit.roomTop(v154);
    end;

    for _, v in { u8, u53 } do
        v:GetPropertyChangedSignal("AbsolutePosition"):Connect(pushRoomTop);
        v:GetPropertyChangedSignal("AbsoluteSize"):Connect(pushRoomTop);
    end;

    u53:GetPropertyChangedSignal("Visible"):Connect(pushRoomTop);
    Kit.Resized:Connect(function() -- Line: 860
        -- upvalues: pushRoomTop (copy)
        task.defer(pushRoomTop);
    end);
    task.defer(pushRoomTop);

    if u22 then
        u22:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(placeDock);
    end;

    Kit.TouchZoneChanged:Connect(placeDock);
    table.insert(u6.StackListeners, layout);
    u25:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 869
        -- upvalues: Kit (copy), layout (copy)
        if not Kit.Narrow then
            layout();
        end;
    end);

    local function watchSeat(p155) -- Line: 874
        -- upvalues: layout (copy)
        if p155 then
            p155 = p155:WaitForChild("Humanoid", 10);
        end;

        if p155 then
            p155:GetPropertyChangedSignal("SeatPart"):Connect(layout);
        end;

        layout();
    end;

    if Players.LocalPlayer then
        Players.LocalPlayer.CharacterAdded:Connect(watchSeat);

        if Players.LocalPlayer.Character then
            task.spawn(watchSeat, Players.LocalPlayer.Character);
        end;
    end;

    layout();

    function u1.OnGameplay(p156) -- Line: 890
        -- upvalues: u58 (ref), layout (copy)
        u58 = p156;
        layout();
    end;

    local function currentSong(p157) -- Line: 896
        -- upvalues: Songs (ref)
        local v158;

        if p157 then
            v158 = p157.Session;
        else
            v158 = p157;
        end;

        local v159;

        if p157 then
            v159 = p157.Encore;
        else
            v159 = p157;
        end;

        local v160 = v158 and v158.SongId;

        if not v160 then
            if type(v159) == "table" then
                v160 = v159.SongId or nil;
            else
                v160 = nil;
            end;
        end;

        if not v160 and (p157 and (p157.Ballot and p157.Ballot.Winner)) then
            v160 = p157.Ballot.Options[p157.Ballot.Winner];

            if v160 then
                v160 = v160.SongId;
            end;
        end;

        if v160 then
            v160 = Songs.ById[v160];
        end;

        return v160, v158;
    end;

    local function serverNow() -- Line: 907
        -- upvalues: u7 (copy)
        if u7.Clock and u7.Clock.ServerNow then
            return u7.Clock.ServerNow();
        end;

        return workspace:GetServerTimeNow();
    end;

    local function soloistText(p161) -- Line: 916
        -- upvalues: DuetSides (ref), Kit (copy), u7 (copy), Arranger (ref), Chairs (ref), Instruments (ref)
        local v162;

        if p161 then
            v162 = p161.Session and p161.Session.Featured or p161.Encore;
        else
            v162 = p161;
        end;

        if type(v162) == "table" then
            return DuetSides.FeaturedText(v162, Kit.LocalUserId());
        end;

        local Gameplay = u7.Gameplay;

        if Gameplay then
            Gameplay = Gameplay.Live;
        end;

        local v163;

        if Gameplay then
            v163 = Gameplay.Plan;
        else
            v163 = Gameplay;
        end;

        if Gameplay then
            Gameplay = Gameplay.Session;
        end;

        if not (v163 and (Gameplay and (Gameplay.Assignments and (v163.Sections and (v163.SecPerBeat and type(Gameplay.StartTime) == "number"))))) then
            return nil;
        end;

        local v164;

        if u7.Clock and u7.Clock.ServerNow then
            v164 = u7.Clock.ServerNow();
        else
            v164 = workspace:GetServerTimeNow();
        end;

        local v165, v166, _, _, v167 = pcall(Arranger.Featured, v163, Gameplay.Assignments, (v164 - Gameplay.StartTime) / v163.SecPerBeat);

        if v165 then
            if v167 then
                v167 = Gameplay.Assignments[v167];
            end;
        else
            v167 = v165;
        end;

        if not (v165 and (type(v167) ~= "table" or v167.Sealed ~= true)) then
            return nil;
        end;

        local v168;

        if v166 then
            v168 = Chairs.ById[v166];
        else
            v168 = v166;
        end;

        if not v168 then
            return nil;
        end;

        local v169 = p161 and (p161.Band and p161.Band.Roster) and p161.Band.Roster[v166];

        if v169 then
            local v170 = v169.UserId == Kit.LocalUserId() and "You" or v169.Name;

            return string.format("Solo: %s, %s", v170, v168.Short);
        end;

        local success, result = pcall(Instruments.Get, v168.Default or "");
        local v171;

        if success and (result and result.Name) then
            v171 = result.Name;
        else
            v171 = v168.Short;
        end;

        return "Solo: " .. v171;
    end;

    local function myStateText() -- Line: 949
        -- upvalues: State (copy), Chairs (ref)
        local v172 = State.MyState();

        if State.SavedSeats() and State.AmFeatured() then
            return State.DuetOn and State.DuetOn() and "Your Duet" or "Your Featured Encore";
        end;

        if v172 == "Saved" then
            local v173 = State.MySavedChair();

            if v173 then
                v173 = Chairs.ById[v173];
            end;

            return "Chair saved · " .. (v173 and v173.Short or "");
        end;

        if v172 == "Active" or v172 == "Returning" then
            local v174 = State.MyChair();

            if v174 then
                v174 = Chairs.ById[v174];
            end;

            return (v172 == "Returning" and "Leaving after this song · " or "On stage · ") .. (v174 and v174.Short or "");
        end;

        if v172 ~= "Queued" then
            return v172 == "Practice" and "Practice room" or "In the audience";
        end;

        local v175 = State.MyNext();

        if v175 then
            v175 = Chairs.ById[v175];
        end;

        return "Joining next song · " .. (v175 and v175.Short or "");
    end;

    local u176 = nil;

    local function setBeat(p177) -- Line: 968
        -- upvalues: Kit (copy), u176 (ref), u16 (copy), RunService (ref), u7 (copy)
        if p177 then
            p177 = not Kit.Reduced();
        end;

        if p177 == (u176 ~= nil) then
            return;
        end;

        if p177 then
            u176 = RunService.RenderStepped:Connect(function() -- Line: 981
                -- upvalues: u7 (ref), Kit (ref), u16 (ref)
                local Gameplay = u7.Gameplay;

                if Gameplay then
                    Gameplay = Gameplay.Live;
                end;

                if not (Gameplay and (Gameplay.Plan and (Gameplay.Session and (Gameplay.Plan.SecPerBeat and type(Gameplay.Session.StartTime) == "number")))) then
                    return;
                end;

                local v178;

                if u7.Clock and u7.Clock.ServerNow then
                    v178 = u7.Clock.ServerNow();
                else
                    v178 = workspace:GetServerTimeNow();
                end;

                local v179 = (v178 - Gameplay.Session.StartTime) / Gameplay.Plan.SecPerBeat;

                if v179 < 0 then
                    return;
                end;

                local v180 = Kit.musicalBeat(Gameplay.Plan, v179);

                for i, v in { v180 % 1, (v180 + 0.5) % 1, v180 / 2 % 1 } do
                    u16[i].Size = UDim2.fromOffset(3, math.floor(8 * (1 - v) ^ 2 + 0.5) + 4);
                end;
            end);

            return;
        end;

        u176:Disconnect();
        u176 = nil;

        for _, v in u16 do
            v.Size = UDim2.fromOffset(3, 4);
        end;
    end;

    u1.Reopen = new("TextButton", {
        Name = "ReopenResults",
        Text = "",
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        ZIndex = 8,
        Visible = false,
        Size = UDim2.fromScale(1, 1),
        Parent = u8
    });
    local u181 = nil;

    local function practiceRun() -- Line: 1005
        -- upvalues: u7 (copy), Songs (ref)
        local Gameplay = u7.Gameplay;

        if Gameplay then
            Gameplay = Gameplay.Local;
        end;

        if Gameplay and (Gameplay.Kind == "Practice" and (Gameplay.Room and (Gameplay.Session and Songs.ById[Gameplay.Session.SongId]))) then
            return Gameplay;
        end;

        return nil;
    end;

    local function refreshPractice(p182) -- Line: 1013
        -- upvalues: Songs (ref), u1 (ref), u11 (copy), u10 (copy), u181 (ref), Theme (copy), u12 (copy), u14 (copy), setBeat (copy), fitText (copy), u17 (copy), Kit (copy), Chairs (ref), u18 (copy), u19 (copy), refreshBand (copy)
        local v183 = Songs.ById[p182.Session.SongId];
        u1.Reopen.Visible = false;
        u1.SetTitleOnly(false);
        u11.Visible = true;
        u10.Visible = false;

        if u181 ~= v183.Id then
            u181 = v183.Id;
            local v184 = v183.Art and v183.Art[1] or Theme.Color.Burgundy;
            local v185;

            if v183.Art then
                v185 = v183.Art[2] or v184;
            else
                v185 = v184;
            end;

            u12.Color = ColorSequence.new(v184, v185);
            u14.BackgroundColor3 = v185;
        end;

        setBeat(false);
        local ServerTimeNow = workspace:GetServerTimeNow();
        local v186 = p182.Session.EndTime or ServerTimeNow;
        local math_max_ret = math.max(0, v186 - ServerTimeNow);
        fitText(u17, { string.upper("Practice: " .. v183.Title), string.upper(v183.Title), "PRACTICE" }, { 17, 16, 15 });
        local v187 = math_max_ret <= 0.5 and "" or Kit.Format.Time(math_max_ret) .. "  ·  ";
        local Chair = p182.Chair;

        if Chair then
            Chair = Chairs.ById[Chair];
        end;

        fitText(u18, { v187 .. "Practicing · " .. (Chair and Chair.Short or ""), v187 .. "Practicing", (string.gsub(v187, "  ·  $", "")) }, { 13 });
        local math_max_ret2 = math.max(1, v186 - (p182.Session.StartTime or v186));
        u19.Size = UDim2.new(math.clamp(math_max_ret / math_max_ret2, 0, 1) * (u1.TimerWidth or 0.4), 0, 0, 3);
        refreshBand();
    end;

    local function refreshText() -- Line: 1037
        -- upvalues: u7 (copy), Songs (ref), refreshPractice (copy), State (copy), currentSong (copy), u2 (ref), u5 (ref), u6 (copy), u1 (ref), u11 (copy), u10 (copy), u181 (ref), Theme (copy), u12 (copy), u14 (copy), setBeat (copy), myStateText (copy), fitText (copy), u17 (copy), u19 (copy), refreshBand (copy), u3 (ref), u4 (ref), Kit (copy), Countdown (ref), soloistText (copy), u59 (ref), u18 (copy)
        local Gameplay = u7.Gameplay;

        if Gameplay then
            Gameplay = Gameplay.Local;
        end;

        if not (Gameplay and (Gameplay.Kind == "Practice" and (Gameplay.Room and (Gameplay.Session and Songs.ById[Gameplay.Session.SongId])))) then
            Gameplay = nil;
        end;

        if Gameplay then
            refreshPractice(Gameplay);

            return;
        end;

        local Current = State.Current;
        local v188 = State.Phase();
        local v189, v190 = currentSong(Current);
        local v191;

        if (v188 == "EncoreIntro" or v188 == "EncoreOutro") and State.DuetOn ~= nil then
            v191 = State.DuetOn();
        else
            v191 = false;
        end;

        local v192 = v191 and "Duet" or (u2[v188] or v188);

        if v188 == "Reveal" and v189 then
            v192 = v189.Title;
        elseif u5[v188] and (v188 ~= "Applause" and v189) then
            v192 = v192 .. ": " .. v189.Title;
        end;

        local v193 = u6.Windows and u6.Windows.Results;
        local v194;

        if v188 ~= "Results" and v188 ~= "Applause" or (u6.ResultsAt == nil or os.clock() - u6.ResultsAt >= 120) and (u6.AudienceResultsAt == nil or os.clock() - u6.AudienceResultsAt >= 120) then
            v194 = false;
        else
            v194 = not State.EncoreOn();

            if v194 then
                if v193 == nil then
                    v194 = false;
                else
                    v194 = not v193.IsOpen();
                end;
            end;
        end;

        u1.Reopen.Visible = v194;
        local v195;

        if u5[v188] == true then
            v195 = v189 ~= nil;
        else
            v195 = false;
        end;

        u11.Visible = v195;
        u10.Visible = not v195;

        if v195 and u181 ~= v189.Id then
            u181 = v189.Id;
            local v196 = v189.Art and v189.Art[1] or Theme.Color.Burgundy;
            local v197;

            if v189.Art then
                v197 = v189.Art[2] or v196;
            else
                v197 = v196;
            end;

            u12.Color = ColorSequence.new(v196, v197);
            u14.BackgroundColor3 = v197;
        end;

        local v198;

        if v188 == "Performing" then
            v198 = v195;
        else
            v198 = false;
        end;

        setBeat(v198);
        local v199 = State.TimeLeft();

        if v188 == "Performing" and (v190 and v190.EndTime) then
            local v200 = v190.EndTime - workspace:GetServerTimeNow();
            v199 = math.max(0, v200);
        end;

        local v201 = State.MyState();
        local v202;

        if v188 == "Reveal" or v188 == "Prepare" then
            v202 = (v201 == "Active" or v201 == "Returning") and true or myStateText() == "In the audience";
        else
            v202 = false;
        end;

        if v188 == "Performing" or v202 then
            if v195 then
                v195 = not v194;
            end;
        else
            v195 = v202;
        end;

        u1.SetTitleOnly(v195);

        if u1.TitleOnly then
            fitText(u17, { string.upper(v189.Title) }, { 17, 16, 15, 14, 13 });
            local UDim2_new = UDim2.new;
            local v203 = v199 / math.max(1, u1.PhaseTotal or 1);
            u19.Size = UDim2_new(math.clamp(v203, 0, 1) * (u1.TimerWidth or 0.4), 0, 0, 3);
            refreshBand();

            return;
        end;

        local v204;

        if v194 then
            v204 = { "VIEW RESULTS ›", string.upper(v192) };
        else
            v204 = { string.upper(v192) };
        end;

        if u5[v188] and (v188 ~= "Applause" and v189) then
            if v188 ~= "Reveal" then
                table.insert(v204, string.upper(v189.Title));
            end;

            table.insert(v204, string.upper(v191 and "Duet" or (u2[v188] or v188)));
        end;

        if u3[v188] then
            table.insert(v204, string.upper(v191 and "Duet" or u3[v188]));
        end;

        if u4[v188] then
            table.insert(v204, string.upper(v191 and "Duet" or u4[v188]));
        end;

        fitText(u17, v204, { 17, 16, 15 });
        local v205;

        if v188 == "Idle" or v199 <= 0.5 then
            v205 = "";
        else
            local Time = Kit.Format.Time;
            local v206;

            if v188 == "Voting" then
                v206 = Countdown.Shown(v199);
            else
                v206 = v199;
            end;

            v205 = Time(v206) .. "  ·  ";
        end;

        local v207;

        if v188 == "Performing" or u5[v188] and State.EncoreOn() then
            v207 = soloistText(Current);
        else
            v207 = nil;
        end;

        local v208;

        if v207 or not (v189 and u5[v188]) then
            v208 = v207;
        else
            v208 = v189.Genre;
        end;

        local v209 = myStateText();
        local v210 = { v205 .. (not v208 and "" or v208 .. "  ·  ") .. v209 };

        if v208 then
            local v211 = v205 .. v208;
            local v212 = v205 .. v209;
            local v213;

            if v207 then
                v213 = v211;
            else
                v213 = v212;
            end;

            table.insert(v210, v213);

            if v207 then
                v211 = v212;
            end;

            table.insert(v210, v211);
        end;

        local string_match_ret = string.match(v209, "^(.-) · ");

        if string_match_ret then
            table.insert(v210, v205 .. string_match_ret);
        end;

        if v205 ~= "" then
            local string_gsub_ret = string.gsub(v205, "  ·  $", "");
            table.insert(v210, string_gsub_ret);
        end;

        if u59 then
            local v214 = u1.CashText or "♪ 0";
            local string_gsub_ret = string.gsub(v205, "  ·  $", "");
            v210 = { v214 .. "  ·  " .. v205 .. v209 };

            if string_gsub_ret ~= "" then
                table.insert(v210, v214 .. "  ·  " .. string_gsub_ret);
            end;

            table.insert(v210, v214);
        end;

        fitText(u18, v210, { 13 });
        local v215 = v199 / math.max(1, u1.PhaseTotal or 1);
        local math_clamp_ret = math.clamp(v215, 0, 1);
        u19.Size = UDim2.new(math_clamp_ret * (u1.TimerWidth or 0.4), 0, 0, 3);
        refreshBand();
    end;

    State.PhaseChanged:Connect(function(p216, p217, p218) -- Line: 1153
        -- upvalues: u1 (ref), State (copy), Kit (copy), u17 (copy), Theme (copy), refreshText (copy)
        u1.PhaseTotal = math.max(1, State.TimeLeft());

        if p216 == "Performing" and (p218 and (p218.Session and p218.Session.EndTime)) then
            local v219 = p218.Session.EndTime - workspace:GetServerTimeNow();
            u1.PhaseTotal = math.max(1, v219);
        end;

        Kit.tween(u17, Theme.Motion.Hover, {
            TextTransparency = 0.6
        });
        task.delay(0.12, function() -- Line: 1159
            -- upvalues: refreshText (ref), Kit (ref), u17 (ref), Theme (ref)
            refreshText();
            Kit.tween(u17, Theme.Motion.Short, {
                TextTransparency = 0
            });
        end);
    end);
    State.Changed:Connect(refreshText);
    u1.Reopen.Activated:Connect(function() -- Line: 1165
        -- upvalues: Kit (copy), u6 (copy), refreshText (copy)
        Kit.sound("Click");

        if u6.AudienceResultsAt ~= nil and (u6.ResultsAt == nil or u6.AudienceResultsAt > u6.ResultsAt) and u6.ShowAudienceResults then
            u6.ShowAudienceResults();
        else
            u6.Open("Results");
        end;

        task.defer(refreshText);
    end);
    local u220 = State.MyState();
    State.Changed:Connect(function() -- Line: 1177
        -- upvalues: State (copy), u220 (ref), layout (copy)
        local v221 = State.MyState();

        if v221 ~= u220 then
            u220 = v221;
            layout();
        end;
    end);
    local u222 = nil;

    local function refreshProfile(p223) -- Line: 1186
        -- upvalues: Progression (ref), u1 (ref), Kit (copy), u26 (copy), u23 (copy), u222 (ref), new (copy), Theme (copy), State (copy), u63 (ref), layout (copy), u6 (copy), newBadge (copy)
        if not p223 then
            return;
        end;

        local v224 = Progression.Rank(p223.Reputation or 0);
        u1.CashText = "♪ " .. Kit.Format.Number(p223.JazzCash or 0);
        u26.Text = Kit.Format.Number(p223.JazzCash or 0);
        Kit.setChip(u23, v224.Name);

        if u222 and u222 < p223.JazzCash then
            local v225 = u26:FindFirstChildOfClass("UIScale") or new("UIScale", {
                Parent = u26
            });
            v225.Scale = 1.18;
            Kit.tween(v225, Theme.Motion.Medium, {
                Scale = 1
            }, Theme.Motion.EaseBack);
        end;

        u222 = p223.JazzCash;
        local Profile2 = State.Profile;
        local v226;

        if Profile2 then
            if type(Profile2.Ftue) == "table" and Profile2.Ftue.FirstSongDone ~= nil then
                v226 = Profile2.Ftue.FirstSongDone == true;
            elseif Profile2.Stats == nil then
                v226 = false;
            else
                v226 = (tonumber(Profile2.Stats.Songs) or 0) > 0;
            end;
        else
            v226 = nil;
        end;

        if v226 ~= nil then
            local v227 = u63;
            u63 = not v226;

            if v227 ~= u63 then
                layout();
            end;

            local Ftue = u6.Ftue;
            local v228 = p223.Stats and (tonumber(p223.Stats.Songs) or 0) or 0;

            if v227 then
                if v226 then
                    v227 = u1.SawStaged;
                else
                    v227 = v226;
                end;
            end;

            local v229;

            if v226 then
                if v228 <= 1 and Ftue ~= nil then
                    v229 = not Ftue.Saved("HudReveal");
                else
                    v229 = false;
                end;
            else
                v229 = v226;
            end;

            if v226 and (v227 or v229) and not u1.Revealed then
                u1.Revealed = true;
                newBadge("Wardrobe");
                newBadge("Shop");
                newBadge("Profile");

                if Ftue then
                    Ftue.Save("HudReveal");
                end;

                Kit.sound("LevelUp");
                task.delay(1, function() -- Line: 1224
                    -- upvalues: u6 (ref)
                    u6.Toast("New: the Wardrobe, the Shop and your Profile are open.", "Reward");
                end);
            end;

            if u63 then
                u1.SawStaged = true;
            end;
        end;

        if p223.MemoryMode and not u1.WarnedMemory then
            u1.WarnedMemory = true;
            task.delay(2, function() -- Line: 1234
                -- upvalues: u6 (ref)
                u6.Toast("Studio test mode: DataStores are unavailable, so progress will not be saved.", "Error");
            end);
        end;
    end;

    State.ProfileChanged:Connect(refreshProfile);
    refreshProfile(State.Profile);
    local u230 = AlertBadge.New(Kit, u28.Profile, {
        Size = 18,
        Z = 8,
        Pos = UDim2.fromOffset(8, 0)
    });

    local function refreshAlert() -- Line: 1246
        -- upvalues: AlertBadge (ref), u7 (copy), u230 (copy), u63 (ref)
        local v231 = AlertBadge.News(u7);
        local v232;

        if v231 == nil then
            v232 = false;
        else
            v232 = v231.Any and not u63;
        end;

        u230.Set(v232);
    end;

    State.ProfileChanged:Connect(refreshAlert);
    u7.Settings.Changed:Connect(refreshAlert);
    local v233 = AlertBadge.News(u7);
    local v234;

    if v233 == nil then
        v234 = false;
    else
        v234 = v233.Any and not u63;
    end;

    u230.Set(v234);
    task.spawn(function() -- Line: 1253
        -- upvalues: u8 (copy), AlertBadge (ref), u7 (copy), u230 (copy), u63 (ref)
        while u8.Parent do
            task.wait(20);
            local v235 = AlertBadge.News(u7);
            local v236;

            if v235 == nil then
                v236 = false;
            else
                v236 = v235.Any and not u63;
            end;

            u230.Set(v236);
        end;
    end);
    task.delay(2, function() -- Line: 1261
        -- upvalues: refreshProfile (copy), State (copy)
        refreshProfile(State.Profile);
    end);
    task.spawn(function() -- Line: 1265
        -- upvalues: u8 (copy), refreshText (copy), State (copy), Countdown (ref), setBeat (copy)
        local v237 = false;

        while u8.Parent do
            local success, result = pcall(refreshText);

            if not (success or v237) then
                warn("[JBS] top bar refresh failed:", result);
                v237 = true;
            end;

            task.wait(State.Phase() ~= "Voting" and 0.25 or Countdown.Wait(State.TimeLeft(), 0.25));
        end;

        setBeat(false);
    end);
    task.spawn(function() -- Line: 1281
        -- upvalues: u8 (copy), u58 (ref), Band (copy), Kit (copy), u48 (copy), u49 (copy), Theme (copy), u45 (copy)
        while u8.Parent do
            task.wait(4.5);

            if not u58 and (Band.Visible and (Band:GetAttribute("Style") == "Gold" and not Kit.Reduced())) then
                u48.Visible = true;
                u49.Offset = Vector2.new(-1, 0);
                Kit.tween(u49, Theme.Motion.Shine, {
                    Offset = Vector2.new(1, 0)
                }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
                Kit.tween(u45, Theme.Motion.Quick, {
                    Rotation = -12
                });
                task.delay(0.16, function() -- Line: 1289
                    -- upvalues: Kit (ref), u45 (ref), Theme (ref)
                    Kit.tween(u45, Theme.Motion.Long, {
                        Rotation = 0
                    }, Theme.Motion.EaseBack);
                end);
                task.delay(1.15, function() -- Line: 1292
                    -- upvalues: u48 (ref)
                    u48.Visible = false;
                end);
            end;
        end;
    end);
    local u238 = nil;

    function u1.EmphasizeJoin(p239) -- Line: 1304
        -- upvalues: u238 (ref), Band (copy), Kit (copy), u1 (ref)
        if p239 and (not u238 and Band:GetAttribute("Style") == "Gold") then
            local u240 = Kit.pulse(Band, "AccentBright", 1.4);
            local u241 = Band:GetAttributeChangedSignal("Style"):Connect(function() -- Line: 1308
                -- upvalues: Band (ref), u1 (ref)
                if Band:GetAttribute("Style") ~= "Gold" then
                    u1.EmphasizeJoin(false);
                end;
            end);

            u238 = function() -- Line: 1313
                -- upvalues: u241 (ref), u240 (copy)
                u241:Disconnect();
                u240();
            end;
        elseif not p239 and u238 then
            local v242 = u238;
            u238 = nil;
            v242();
        end;

        return u238 ~= nil;
    end;
end;

return u1;