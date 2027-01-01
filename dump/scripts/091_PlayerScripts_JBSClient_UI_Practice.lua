-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local GuiService = game:GetService("GuiService");
local UserInputService = game:GetService("UserInputService");
local ContextActionService = game:GetService("ContextActionService");
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Songs = require(Shared.Songs);
local SongGroups = require(Shared.SongGroups);
local Chairs = require(Shared.Chairs);
local Config = require(Shared.Config);
local Timing = require(Shared.Timing);
local ImprovLock = require(script.Parent.ImprovLock);
local FireWord = require(script.Parent:WaitForChild("FireWord"));
local DiffLock = require(script.Parent:WaitForChild("DiffLock"));
local PracticeSections = require(Shared:WaitForChild("PracticeSections"));
local PracticeLoop = require(script.Parent.Parent:WaitForChild("Gameplay"):WaitForChild("PracticeLoop"));
local PracticeSide = require(script.Parent:WaitForChild("PracticeSide"));
local ImprovHUD = require(script.Parent.Parent:WaitForChild("Gameplay"):WaitForChild("ImprovHUD"));
local u1 = {};
local success, result = pcall(function() -- Line: 73
    -- upvalues: Shared (copy)
    return require(Shared:FindFirstChild("PracticeSeat"));
end);
local u2 = not (success and (type(result) == "table" and type(result.SPEEDS) == "table")) and {
    Normal = 1,
    Slow = 0.75
} or result.SPEEDS;

function u1.Start(u3, u4) -- Line: 81
    -- upvalues: Players (copy), SongGroups (copy), Songs (copy), Chairs (copy), Config (copy), DiffLock (copy), FireWord (copy), ImprovLock (copy), PracticeSections (copy), Timing (copy), PracticeLoop (copy), u1 (copy), u2 (ref), ContextActionService (copy), PracticeSide (copy), ImprovHUD (copy), GuiService (copy), UserInputService (copy)
    local Kit = u3.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local State = u4.State;
    local Gameplay = u4.Gameplay;
    local LocalPlayer = Players.LocalPlayer;
    local u5 = {};
    local u6 = {
        room = nil,
        winRoom = 1,
        chair = nil,
        section = "Saxophones",
        difficulty = nil,
        mode = "Rhythm",
        speed = "Normal",
        metro = false,
        part = "Whole",
        partSong = nil,
        busy = false,
        leaving = false,
        run = nil,
        result = nil,
        last = nil,
        card = false,
        cardToken = nil,
        seatedAt = 0,
        jumpAt = 0,
        wasInMap = false,
        song = (SongGroups.ByTitle(Songs.List)[1] or Songs.List[1]).Id
    };

    local function call(p7, ...) -- Line: 105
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

    local function attrRoom() -- Line: 117
        -- upvalues: LocalPlayer (copy)
        local v11 = LocalPlayer and LocalPlayer:GetAttribute("JBS_PracticeRoom");

        if type(v11) == "number" then
            return v11;
        end;

        return nil;
    end;

    local function sessionRoom() -- Line: 121
        -- upvalues: LocalPlayer (copy), u6 (copy)
        local v12 = LocalPlayer and LocalPlayer:GetAttribute("JBS_PracticeRoom");

        if type(v12) ~= "number" then
            v12 = nil;
        end;

        return v12 or u6.room;
    end;

    local function practiceMap() -- Line: 125
        -- upvalues: State (copy)
        local Current = State.Current;

        if Current then
            Current = Current.Band;
        end;

        return (type(Current) ~= "table" or type(Current.Practice) ~= "table") and {} or Current.Practice;
    end;

    local function myMapRoom() -- Line: 130
        -- upvalues: LocalPlayer (copy), State (copy)
        local v13;

        if LocalPlayer then
            local Current = State.Current;

            if Current then
                Current = Current.Band;
            end;

            v13 = ((type(Current) ~= "table" or type(Current.Practice) ~= "table") and {} or Current.Practice)[tostring(LocalPlayer.UserId)] or nil;
        else
            v13 = nil;
        end;

        return v13;
    end;

    local function roomInUse(p14) -- Line: 134
        -- upvalues: LocalPlayer (copy), State (copy), u6 (copy)
        local v15 = LocalPlayer and tostring(LocalPlayer.UserId);
        local Current = State.Current;

        if Current then
            Current = Current.Band;
        end;

        for i, v in (type(Current) ~= "table" or type(Current.Practice) ~= "table") and {} or Current.Practice do
            if tonumber(v) == p14 and tostring(i) ~= v15 then
                return true;
            end;
        end;

        local v16 = LocalPlayer and LocalPlayer:GetAttribute("JBS_PracticeRoom");

        if type(v16) ~= "number" then
            v16 = nil;
        end;

        if (v16 or u6.room) == p14 then
            return false;
        end;

        local JazzClub = workspace:FindFirstChild("JazzClub");

        if JazzClub then
            JazzClub = JazzClub:FindFirstChild("PracticeRooms");
        end;

        if JazzClub then
            JazzClub = JazzClub:FindFirstChild("Room" .. tostring(p14));
        end;

        local v17;

        if JazzClub == nil then
            v17 = false;
        else
            v17 = JazzClub:GetAttribute("InSession") == true;
        end;

        return v17;
    end;

    local function freeRoom() -- Line: 152
        -- upvalues: roomInUse (copy)
        local JazzClub = workspace:FindFirstChild("JazzClub");

        if JazzClub then
            JazzClub = JazzClub:FindFirstChild("PracticeRooms");
        end;

        local v18 = 0;

        for _, v in not JazzClub and {} or JazzClub:GetChildren() do
            local v19 = tonumber(string.match(v.Name, "^Room(%d+)$"));

            if v19 and v18 < v19 then
                v18 = v19;
            end;
        end;

        for i = 1, v18 <= 0 and 4 or v18 do
            if not roomInUse(i) then
                return i;
            end;

            local _ = i;
        end;

        return nil;
    end;

    local function blocked() -- Line: 170
        -- upvalues: State (copy), roomInUse (copy), u6 (copy), LocalPlayer (copy), freeRoom (copy), u5 (copy)
        local v20 = State.MyState();

        if v20 == "Active" or v20 == "Returning" then
            return "Leave the stage to practice";
        end;

        if v20 == "Saved" then
            return "Leave the band to practice";
        end;

        if State.EncoreOn() and State.AmFeatured() then
            return "Your Featured Encore is on";
        end;

        if roomInUse(u6.winRoom) and u6.anyRoom then
            local v21 = LocalPlayer and LocalPlayer:GetAttribute("JBS_PracticeRoom");

            if type(v21) ~= "number" then
                v21 = nil;
            end;

            local v22 = not (v21 or u6.room) and freeRoom();

            if v22 then
                u6.winRoom = v22;

                if u5.titleRoom then
                    u5.titleRoom();
                end;
            end;
        end;

        return roomInUse(u6.winRoom) and (u6.anyRoom and "Every room is in use" or "Room in use") or nil;
    end;

    local u23 = nil;
    local u25 = u3.Window({
        Name = "Practice",
        Title = "Practice Room",
        Subtitle = "Pick a song and an instrument, then press Play.",
        NarrowMaxH = 860,
        MaxSize = Vector2.new(980, 620),

        Selection = function() -- Line: 203, Name: Selection
            -- upvalues: u23 (ref)
            return u23;
        end,

        OnOpen = function(p24) -- Line: 209, Name: OnOpen
            -- upvalues: u5 (copy)
            if u5.onOpen then
                u5.onOpen(p24);
            end;
        end,

        OnClose = function() -- Line: 214, Name: OnClose
            -- upvalues: u5 (copy)
            if u5.onClose then
                u5.onClose();
            end;
        end
    });
    local Body = u25.Body;
    local u26 = Kit.scroll({
        Name = "Songs",
        Kind = "List",
        Parent = Body
    });
    u26.ZIndex = 7;
    Kit.pad(2, 10, 8, 2).Parent = u26;
    local v27 = Kit.list(Enum.FillDirection.Vertical, 8);
    v27.Parent = u26;
    Kit.ownCanvasY(u26, v27);
    local u28 = {};

    for i, v in SongGroups.ByTitle(Songs.List) do
        local v29 = new("TextButton", {
            Text = "",
            AutoButtonColor = false,
            BorderSizePixel = 0,
            ZIndex = 9,
            Selectable = true,
            Name = v.Id,
            Size = UDim2.new(1, 0, 0, 60),
            LayoutOrder = i,
            SelectionImageObject = Kit.SelectionRing,
            Paint = {
                BackgroundColor3 = "PanelLift"
            },
            Parent = u26
        }, { Kit.corner(Theme.Radius.Medium), Kit.stroke("StrokeSoft", 1.5, 0.4) });
        local v30 = v.Art or {};
        new("Frame", {
            BorderSizePixel = 0,
            ZIndex = 10,
            Size = UDim2.new(0, 8, 1, -16),
            Position = UDim2.fromOffset(8, 8),
            BackgroundColor3 = Color3.new(1, 1, 1),
            Parent = v29
        }, { Kit.corner(Theme.Radius.Pill), Kit.gradient(v30[1] or Color3.new(1, 1, 1), v30[2] or (v30[1] or Color3.new(1, 1, 1)), 90) });
        Kit.text({
            Font = "BodyBold",
            Size = 15,
            Z = 10,
            Truncate = true,
            Wrap = false,
            Text = v.Title,
            Dim = UDim2.new(1, -60, 0, 22),
            Pos = UDim2.fromOffset(24, 8),
            Parent = v29
        });
        Kit.text({
            Size = 13,
            Color = "TextDim",
            Z = 10,
            Truncate = true,
            Wrap = false,
            Text = v.Genre or "",
            Dim = UDim2.new(1, -34, 0, 20),
            Pos = UDim2.fromOffset(24, 31),
            Parent = v29
        });
        Kit.text({
            Name = "Fav",
            Text = "★",
            Font = "BodyBold",
            Size = 18,
            Color = "AccentBright",
            Z = 10,
            Dim = UDim2.fromOffset(24, 24),
            Anchor = Vector2.new(1, 0),
            Pos = UDim2.new(1, -8, 0, 6),
            X = Enum.TextXAlignment.Center,
            Parent = v29
        }).Visible = false;
        v29.Activated:Connect(function() -- Line: 244
            -- upvalues: Kit (copy), u6 (copy), v (copy), u5 (copy)
            Kit.sound("Click");
            u6.song = v.Id;

            if u5.refresh then
                u5.refresh();
            end;
        end);
        u28[v.Id] = v29;
    end;

    local u31 = Kit.scroll({
        Name = "Options",
        Kind = "List",
        AutoCanvas = Enum.AutomaticSize.None,
        Parent = Body
    });
    u31.ZIndex = 7;
    Kit.pad(3, 10, 8, 3).Parent = u31;

    local function group(p32, p33) -- Line: 258
        -- upvalues: new (copy), u31 (copy), Kit (copy)
        local v34 = new("Frame", {
            BackgroundTransparency = 1,
            ZIndex = 8,
            Name = p32,
            Size = UDim2.new(1, 0, 0, 76),
            Parent = u31
        });
        Kit.text({
            Name = "Heading",
            Font = "Display",
            Size = 15,
            Color = "Accent",
            Z = 8,
            Truncate = true,
            Wrap = false,
            Text = p33,
            Dim = UDim2.new(1, 0, 0, 20),
            Parent = v34
        });

        return v34;
    end;

    local u35 = group("InstrumentChoice", "INSTRUMENT");
    local v36 = {};

    local function choiceRow(p37, p38, p39, u40) -- Line: 264
        -- upvalues: new (copy), Kit (copy)
        local v41 = new("Frame", {
            Name = "Row",
            BackgroundTransparency = 1,
            ZIndex = 8,
            Position = UDim2.fromOffset(0, 24),
            Size = UDim2.new(1, 0, 0, 52),
            Parent = p37
        }, { Kit.list(Enum.FillDirection.Horizontal, p39) });
        local v42 = #p38;
        local v43 = {};

        for i, v in p38 do
            local v44 = Kit.button({
                Style = "Ghost",
                TextSize = 16,
                Z = 9,
                Name = v.Id,
                Text = v.Text,
                Size = UDim2.new(1 / v42, -p39 * (v42 - 1) / v42, 1, 0),
                Order = i,
                Parent = v41,

                OnClick = function() -- Line: 272, Name: OnClick
                    -- upvalues: u40 (copy), v (copy)
                    u40(v.Id);
                end
            });
            local Label = v44.Label;
            local Label2 = v44.Label;
            local UDim2_new_ret = UDim2.new(1, -4, 1, 0);
            local UDim2_fromOffset_ret = UDim2.fromOffset(2, 0);
            Label.Size = UDim2_new_ret;
            Label2.Position = UDim2_fromOffset_ret;
            Kit.scaleDown(v44.Label, 12);
            v43[v.Id] = v44;
        end;

        return v41, v43;
    end;

    local function mark(p45, p46) -- Line: 283
        -- upvalues: Kit (copy)
        for i, v in p45 do
            local v47 = i == p46 and "Gold" or "Ghost";

            if v:GetAttribute("Style") ~= v47 then
                Kit.setStyle(v, v47);
            end;
        end;
    end;

    for _, v in Chairs.Sections do
        table.insert(v36, {
            Id = v.Id,
            Text = v.Name
        });
    end;

    local u49, u50 = choiceRow(u35, v36, 6, function(p48) -- Line: 298
        -- upvalues: u5 (copy)
        u5.pickSection(p48);
    end);
    local u51 = new("Frame", {
        Name = "Chairs",
        BackgroundTransparency = 1,
        ZIndex = 8,
        Size = UDim2.new(1, 0, 0, 52),
        Parent = u35
    });
    local u52 = Kit.grid(UDim2.fromOffset(110, 52), 6);
    u52.HorizontalAlignment = Enum.HorizontalAlignment.Left;
    u52.Parent = u51;
    local u53 = {};

    for i, v in Chairs.List do
        local v54 = Kit.button({
            Style = "Ghost",
            TextSize = 15,
            Z = 9,
            Name = v.Id,
            Text = v.Short,
            Order = i,
            Parent = u51,

            OnClick = function() -- Line: 307, Name: OnClick
                -- upvalues: u6 (copy), v (copy), u5 (copy)
                u6.chair = v.Id;
                u5.refresh();
            end
        });
        local Label = v54.Label;
        local Label2 = v54.Label;
        local UDim2_new_ret = UDim2.new(1, -6, 1, 0);
        local UDim2_fromOffset_ret = UDim2.fromOffset(3, 0);
        Label.Size = UDim2_new_ret;
        Label2.Position = UDim2_fromOffset_ret;
        Kit.scaleDown(v54.Label, 12);
        u53[v.Id] = v54;
    end;

    local u55 = group("DifficultyChoice", "DIFFICULTY");
    local u56 = Kit.text({
        Name = "Note",
        Text = "Not used in Improv only",
        Size = 13,
        Color = "TextDim",
        Z = 8,
        Truncate = true,
        Wrap = false,
        Dim = UDim2.new(0.62, 0, 0, 20),
        Anchor = Vector2.new(1, 0),
        Pos = UDim2.new(1, 0, 0, 0),
        X = Enum.TextXAlignment.Right,
        Parent = u55
    });
    u56.Visible = false;
    local u57 = {};

    for _, v in Config.Difficulties do
        table.insert(u57, {
            Id = v.Id,
            Text = v.Name
        });
    end;

    local u60, u61 = choiceRow(u55, u57, 4, function(p58) -- Line: 326
        -- upvalues: DiffLock (ref), u3 (copy), u6 (copy), u5 (copy)
        local v59 = DiffLock.Message(p58);

        if v59 then
            u3.Toast(v59, "Error");

            return;
        end;

        u6.difficulty = p58;
        u5.refresh();
    end);
    u60:FindFirstChildOfClass("UIListLayout"):Destroy();
    u5.diffLocks = {};

    local function placeDiffs(p62, p63) -- Line: 340
        -- upvalues: u57 (copy), u61 (copy), u60 (copy)
        local v64 = #u57;
        local v65;

        if v64 * 100 + (v64 - 1) * 4 <= p62 then
            v65 = v64;
        else
            v65 = math.ceil(v64 / 2);
        end;

        for i, v in u57 do
            local v66;

            if i <= v65 then
                v66 = v65;
            else
                v66 = v64 - v65;
            end;

            local v67;

            if i <= v65 then
                v67 = i - 1;
            else
                v67 = i - v65 - 1;
            end;

            u61[v.Id].Size = UDim2.new(1 / v66, (v66 - 1) * -4 / v66, 0, p63);
            u61[v.Id].Position = UDim2.new(v67 / v66, v67 * 4 / v66, 0, i <= v65 and 0 or p63 + 4);
        end;

        local v68 = v65 < v64 and 2 or 1;
        u60.Size = UDim2.new(1, 0, 0, v68 * p63 + (v68 - 1) * 4);

        return v68;
    end;

    for i, v in u61 do
        if FireWord.Burns(i) then
            FireWord.AttachLabel(v.Label, {
                Button = v
            });
        end;

        u5.diffLocks[i] = DiffLock.Dress(v, i);
    end;

    local u69 = group("PlayChoice", "PLAY");
    local u70 = nil;
    local u72, u73 = choiceRow(u69, { {
            Id = "Rhythm",
            Text = "Written part"
        }, {
            Id = "Improv",
            Text = "Improv only"
        } }, 6, function(p71) -- Line: 367
        -- upvalues: u70 (ref), u6 (copy), u5 (copy)
        if p71 == "Improv" and not u70.Owned() then
            u70.Press(function() -- Line: 369
                -- upvalues: u6 (ref), u5 (ref)
                u6.mode = "Improv";
                u5.refresh();
            end);

            return;
        end;

        u70.Forget();
        u6.mode = p71;
        u5.refresh();
    end);
    u70 = ImprovLock.New(u3, u4, u73.Improv);
    local u74 = Kit.text({
        Name = "PassHint",
        Size = 13,
        Color = "TextDim",
        Z = 8,
        Text = PracticeSections.PASS_MESSAGE,
        Dim = UDim2.new(1, 0, 0, 20),
        Parent = u69
    });
    u74.Visible = false;
    local u75 = group("SpeedChoice", "SPEED");
    local u77, u78 = choiceRow(u75, { {
            Id = "Normal",
            Text = "Normal"
        }, {
            Id = "Slow",
            Text = "Slow"
        } }, 6, function(p76) -- Line: 385
        -- upvalues: u6 (copy), u5 (copy)
        u6.speed = p76;
        u5.refresh();
    end);
    local u79 = group("SectionChoice", "SECTION");
    local u80 = Kit.text({
        Name = "Note",
        Text = "A section repeats until you press Stop",
        Size = 13,
        Color = "TextDim",
        Z = 8,
        Truncate = true,
        Wrap = false,
        Dim = UDim2.new(0.7, 0, 0, 20),
        Anchor = Vector2.new(1, 0),
        Pos = UDim2.new(1, 0, 0, 0),
        X = Enum.TextXAlignment.Right,
        Parent = u79
    });
    local u81 = new("Frame", {
        Name = "Sections",
        BackgroundTransparency = 1,
        ZIndex = 8,
        Position = UDim2.fromOffset(0, 24),
        Size = UDim2.new(1, 0, 0, 64),
        Parent = u79
    });
    local u82 = {};

    for i = 1, PracticeSections.MAX + 1 do
        local v83 = Kit.button({
            Text = "",
            Style = "Ghost",
            TextSize = 15,
            Z = 9,
            Name = "Section" .. i,
            Order = i,
            Parent = u81,

            OnClick = function() -- Line: 399, Name: OnClick
                -- upvalues: u5 (copy), i (copy)
                u5.pickPart(i);
            end
        });
        local Label = v83.Label;
        local Label2 = v83.Label;
        local UDim2_new_ret = UDim2.new(1, -10, 1, -24);
        local UDim2_fromOffset_ret = UDim2.fromOffset(5, 3);
        Label.Size = UDim2_new_ret;
        Label2.Position = UDim2_fromOffset_ret;
        Kit.scaleDown(v83.Label, 12);
        local v84 = Kit.text({
            Name = "Bars",
            Text = "",
            Size = 13,
            Color = "TextDim",
            Z = 10,
            Truncate = true,
            Wrap = false,
            Dim = UDim2.new(1, -10, 0, 18),
            Anchor = Vector2.new(0, 1),
            Pos = UDim2.new(0, 5, 1, -4),
            X = Enum.TextXAlignment.Center,
            Parent = v83
        });
        v83.Visible = false;
        u82[i] = {
            Button = v83,
            Sub = v84
        };
        local _ = i;
    end;

    local u85 = Kit.text({
        Name = "ImprovLine",
        Text = "",
        Size = 15,
        Z = 8,
        Dim = UDim2.new(1, 0, 0, 62),
        Pos = UDim2.fromOffset(0, 24),
        Y = Enum.TextYAlignment.Top,
        Parent = u79
    });
    u85.Visible = false;
    local u86 = Kit.text({
        Name = "SectionHint",
        Text = "",
        Size = 14,
        Color = "TextDim",
        Z = 8,
        Dim = UDim2.new(1, 0, 0, 20),
        Y = Enum.TextYAlignment.Top,
        Parent = u79
    });
    u5.partShown = {};
    local u87 = new("Frame", {
        Name = "Footer",
        BackgroundTransparency = 1,
        ZIndex = 8,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        Size = UDim2.new(1, 0, 0, 82),
        Parent = Body
    });
    local u88 = Kit.text({
        Name = "Summary",
        Text = "",
        Size = 14,
        Color = "TextDim",
        Z = 8,
        Truncate = true,
        Wrap = false,
        Dim = UDim2.new(1, 0, 0, 20),
        X = Enum.TextXAlignment.Center,
        Parent = u87
    });
    u23 = Kit.button({
        Name = "PlayButton",
        Text = "Play",
        Style = "Gold",
        TextSize = 20,
        Z = 9,
        Sound = false,
        Pos = UDim2.fromOffset(0, 26),
        Size = UDim2.new(1, 0, 0, 56),
        Parent = u87,

        OnClick = function() -- Line: 422, Name: OnClick
            -- upvalues: u5 (copy)
            u5.begin(u5.windowOpts());
        end
    });
    Kit.scaleDown(u23.Label, 14);
    local u89 = {
        ow = 400,
        touch = 52
    };

    function u5.placeOptions() -- Line: 429
        -- upvalues: u89 (copy), u49 (copy), u72 (copy), u77 (copy), placeDiffs (copy), Kit (copy), u52 (copy), Chairs (ref), u6 (copy), u51 (copy), u35 (copy), u55 (copy), u74 (copy), u69 (copy), u75 (copy), u79 (copy), u85 (copy), u5 (copy), u81 (copy), u86 (copy), u31 (copy)
        local ow = u89.ow;
        local touch = u89.touch;
        local v90 = 24 + touch;

        for _, v in { u49, u72, u77 } do
            v.Size = UDim2.new(1, 0, 0, touch);
        end;

        local v91 = v90 + (placeDiffs(ow, touch) - 1) * (touch + 4);
        local math_floor_ret = math.floor((ow + 6) / ((Kit.Compact and 88 or 110) + 6));
        local math_max_ret = math.max(2, math_floor_ret);
        u52.CellSize = UDim2.fromOffset(math.floor((ow - (math_max_ret - 1) * 6) / math_max_ret), 52);
        local v92 = 0;

        for _, v in Chairs.List do
            if v.Section == u6.section then
                v92 = v92 + 1;
            end;
        end;

        local math_ceil_ret = math.ceil(v92 / math_max_ret);
        local math_max_ret2 = math.max(1, math_ceil_ret);
        local v93 = math_max_ret2 * touch + (math_max_ret2 - 1) * 6;
        u51.Position = UDim2.fromOffset(0, v90 + 6);
        u51.Size = UDim2.new(1, 0, 0, v93);
        local v94 = 0;
        u35.Position = UDim2.fromOffset(0, v94);
        u35.Size = UDim2.new(1, 0, 0, v90 + 6 + v93);
        local v95 = v94 + (v90 + 6 + v93 + 14);
        u55.Position = UDim2.fromOffset(0, v95);
        u55.Size = UDim2.new(1, 0, 0, v91);
        local v96 = v95 + (v91 + 14);
        local v97 = ow >= 520;
        local v98 = u74.Visible and (v97 and 36 or 20) or 0;
        u74.Position = UDim2.fromOffset(0, v90 + 4);
        u74.Size = UDim2.new(1, 0, 0, v98);
        local v99 = v90 + (v98 <= 0 and 0 or v98 + 4);
        u69.Position = UDim2.fromOffset(0, v96);
        local v100;

        if v97 then
            v100 = UDim2.new(0.5, -7, 0, v99);
        else
            v100 = UDim2.new(1, 0, 0, v99);
        end;

        u69.Size = v100;

        if not v97 then
            v96 = v96 + (v99 + 14);
        end;

        local v101;

        if v97 then
            v101 = UDim2.new(0.5, 7, 0, v96);
        else
            v101 = UDim2.fromOffset(0, v96);
        end;

        u75.Position = v101;
        local v102;

        if v97 then
            v102 = u69.Size;
        else
            v102 = UDim2.new(1, 0, 0, v90);
        end;

        u75.Size = v102;

        if v97 then
            v90 = v99;
        end;

        local v103 = v96 + v90 + 14;
        u79.Position = UDim2.fromOffset(0, v103);
        local v104;

        if u85.Visible then
            u85.Size = UDim2.new(1, 0, 0, 62);
            v104 = 86;
        else
            local v105 = u5.partShown or {};
            local math_floor_ret2 = math.floor((ow + 6) / 166);
            local math_clamp_ret = math.clamp(math_floor_ret2, 2, 4);
            local math_max_ret3 = math.max(64, touch);

            for i, v in v105 do
                local v106 = (i - 1) % math_clamp_ret;
                v.Size = UDim2.new(1 / math_clamp_ret, (math_clamp_ret - 1) * -6 / math_clamp_ret, 0, math_max_ret3);
                v.Position = UDim2.new(v106 / math_clamp_ret, v106 * 6 / math_clamp_ret, 0, (i - 1) // math_clamp_ret * (math_max_ret3 + 6));
            end;

            local math_ceil_ret2 = math.ceil(#v105 / math_clamp_ret);
            local math_max_ret4 = math.max(1, math_ceil_ret2);
            local v107 = math_max_ret4 * math_max_ret3 + (math_max_ret4 - 1) * 6;
            u81.Size = UDim2.new(1, 0, 0, v107);
            local v108 = v107 + 24;
            local v109 = ow < 420 and 38 or 20;
            u86.Position = UDim2.fromOffset(0, v108 + 6);
            u86.Size = UDim2.new(1, 0, 0, v109);
            v104 = v108 + (v109 + 6);
        end;

        u79.Size = UDim2.new(1, 0, 0, v104);
        u31.CanvasSize = UDim2.fromOffset(0, v103 + v104 + 3 + 8);
    end;

    function u25.OnLayout(p110, p111) -- Line: 506
        -- upvalues: Kit (copy), u87 (copy), u88 (copy), u23 (ref), u26 (copy), u31 (copy), u89 (copy), u5 (copy)
        local v112 = Kit.Base.Y < 520;
        local math_max_ret = math.max(56, Kit.MinTouch);
        local v113;

        if v112 then
            v113 = math_max_ret;
        else
            v113 = math_max_ret + 26;
        end;

        u87.Size = UDim2.new(1, 0, 0, v113);
        u88.Position = UDim2.new();

        if v112 then
            u88.Size = UDim2.new(0.42, -10, 1, 0);
            u88.TextXAlignment = Enum.TextXAlignment.Left;
            u88.TextWrapped = true;
            u23.Position = UDim2.fromScale(0.42, 0);
            u23.Size = UDim2.new(0.58, 0, 1, 0);
        else
            u88.Size = UDim2.new(1, 0, 0, 20);
            u88.TextXAlignment = Enum.TextXAlignment.Center;
            u88.TextWrapped = false;
            u23.Position = UDim2.fromOffset(0, 26);
            u23.Size = UDim2.new(1, 0, 0, math_max_ret);
        end;

        local math_max_ret2 = math.max(0, p111 - v113 - 10);
        u26.Position = UDim2.new();

        if p110 < 640 then
            local math_clamp_ret = math.clamp(math_max_ret2 * 0.34, 120, 200);
            local math_floor_ret = math.floor(math_clamp_ret);
            u26.Size = UDim2.new(1, 0, 0, math_floor_ret);
            u31.Position = UDim2.fromOffset(0, math_floor_ret + 8);
            u31.Size = UDim2.new(1, 0, 0, (math.max(0, math_max_ret2 - math_floor_ret - 8)));
            u89.ow = p110 - 3 - 10;
        else
            u26.Size = UDim2.new(0.38, -8, 0, math_max_ret2);
            u31.Position = UDim2.new(0.38, 8, 0, 0);
            u31.Size = UDim2.new(0.62, -8, 0, math_max_ret2);
            u89.ow = math.floor(p110 * 0.62) - 8 - 3 - 10;
        end;

        u89.touch = math.max(52, Kit.MinTouch);
        u5.placeOptions();
    end;

    u25.Relayout();

    function u5.stars() -- Line: 545
        -- upvalues: State (copy), u28 (copy)
        local Profile = State.Profile;
        local v114 = Profile and (type(Profile.Favorites) == "table" and Profile.Favorites) or {};

        for i, v in u28 do
            local Fav = v:FindFirstChild("Fav");

            if Fav then
                Fav.Visible = v114[i] == true;
            end;
        end;
    end;

    function u5.refreshFooter() -- Line: 557
        -- upvalues: Songs (ref), u6 (copy), Chairs (ref), Timing (ref), PracticeLoop (ref), u5 (copy), FireWord (ref), u88 (copy), blocked (copy), Kit (copy), u23 (ref)
        local v115 = Songs.ById[u6.song];
        local v116 = u6.chair and Chairs.ById[u6.chair];
        local v117 = { v115 and v115.Title or "?", v116 and v116.Short or "?", Timing.DifficultyName(u6.difficulty) };
        local v118 = u6.mode == "Improv";

        if v118 then
            v117[3] = "Improv only";
            local v119 = PracticeLoop.SongImprov(u6.song, u6.chair);

            if v119 then
                table.insert(v117, v119.Name);
            end;
        else
            local v120 = u5.partPick();

            if v120 then
                table.insert(v117, v120.Label);
            end;
        end;

        if u6.speed == "Slow" then
            table.insert(v117, "Slow");
        end;

        local SetLine = FireWord.SetLine;
        local table_concat_ret = table.concat(v117, " · ");
        local v121;

        if v118 or not FireWord.Burns(u6.difficulty) then
            v121 = nil;
        else
            v121 = v117[3];
        end;

        SetLine(u88, table_concat_ret, v121, {
            Rows = "Own",
            Tier = "Inline",
            At = #(v117[1] .. " · " .. v117[2] .. " · ") + 1,
            Cut = #v117[1]
        });
        local v122 = blocked();
        local v123;

        if v122 == nil then
            v123 = not u6.busy;
        else
            v123 = false;
        end;

        Kit.setEnabled(u23, v123);
        Kit.setButtonText(u23, v122 or (u6.busy and "One moment…" or "Play"));
    end;

    function u5.refresh() -- Line: 587
        -- upvalues: u6 (copy), u70 (ref), u28 (copy), Kit (copy), mark (copy), u50 (copy), u53 (copy), Chairs (ref), u61 (copy), u73 (copy), u78 (copy), u5 (copy)
        if u6.mode == "Improv" and not u70.Owned() then
            u6.mode = "Rhythm";
        end;

        for i, v in u28 do
            local v124 = i == u6.song;
            Kit.paint(v, "BackgroundColor3", v124 and "Primary" or "PanelLift");
            local v125 = v:FindFirstChildOfClass("UIStroke");

            if v125 then
                Kit.paint(v125, "Color", v124 and "AccentBright" or "StrokeSoft");
                v125.Transparency = v124 and 0 or 0.4;
            end;
        end;

        mark(u50, u6.section);

        for i, v in u53 do
            v.Visible = Chairs.ById[i].Section == u6.section;
        end;

        mark(u53, u6.chair);
        mark(u61, u6.difficulty);
        mark(u73, u6.mode);
        mark(u78, u6.speed);
        u5.refreshParts();
        u5.placeOptions();
        u5.refreshFooter();
    end;

    function u5.partPick() -- Line: 614
        -- upvalues: u6 (copy), PracticeLoop (ref)
        if u6.partSong ~= u6.song or u6.part == "Whole" then
            return nil;
        end;

        for _, v in PracticeLoop.SongSections(u6.song) do
            if v.Id == u6.part then
                return v;
            end;
        end;

        return nil;
    end;

    function u5.sectionRole(p126) -- Line: 628
        -- upvalues: PracticeLoop (ref), u6 (copy), PracticeSections (ref)
        local v127, v128 = PracticeLoop.SectionSolo(u6.song, u6.chair, p126);

        if p126 and (v127 == "Part" and PracticeLoop.SectionNotes(u6.song, u6.chair, u6.difficulty, p126) == 0) then
            return nil, PracticeSections.REST;
        end;

        return v127, v128;
    end;

    function u5.pickPart(p129) -- Line: 635
        -- upvalues: PracticeLoop (ref), u6 (copy), u5 (copy)
        local v130 = PracticeLoop.SongSections(u6.song);
        local v131;

        if p129 > 1 then
            v131 = v130[p129 - 1];
        else
            v131 = nil;
        end;

        if v131 and not u5.sectionRole(v131) then
            return;
        end;

        local song = u6.song;
        u6.part = not v131 and "Whole" or v131.Id;
        u6.partSong = song;
        u5.refresh();
    end;

    function u5.refreshParts() -- Line: 645
        -- upvalues: u6 (copy), PracticeLoop (ref), u82 (copy), u5 (copy), Kit (copy), PracticeSections (ref), u80 (copy), u85 (copy), u86 (copy), u56 (copy), u61 (copy), u74 (copy), u70 (ref)
        local v132 = u6.mode == "Improv";

        if u6.partSong ~= u6.song then
            local song = u6.song;
            u6.part = "Whole";
            u6.partSong = song;
        end;

        local v133 = v132 and {} or PracticeLoop.SongSections(u6.song);
        local v134 = {};
        local v135 = {};
        local v136 = nil;

        for i = 2, #u82 do
            local v137 = v133[i - 1];
            local v138;

            if v137 and not v132 then
                local v139, v140 = u5.sectionRole(v137);
                v134[i] = { v139, v140 };

                if v139 or v137.Id ~= u6.part then
                    v138 = i;
                else
                    u6.part = "Whole";
                    v138 = i;
                end;
            else
                v138 = i;
            end;
        end;

        for i, v in u82 do
            local v141;

            if i > 1 then
                v141 = v133[i - 1];
            else
                v141 = nil;
            end;

            local v142 = not v132 and (i == 1 and true or v141 ~= nil);
            v.Button.Visible = v142;

            if v142 then
                table.insert(v135, v.Button);
                local v143;

                if v141 then
                    v143 = v141.Label;
                else
                    v143 = PracticeSections.WHOLE;
                end;

                Kit.setButtonText(v.Button, v143);
                local v144, v145;

                if v141 then
                    v144 = v134[i][1];
                    v145 = v134[i][2];
                else
                    v144 = "Part";
                    v145 = nil;
                end;

                Kit.setEnabled(v.Button, v144 ~= nil);
                v.Button.Selectable = v144 ~= nil;

                if v141 then
                    if v141.Id == u6.part then
                        v136 = v144;
                    end;
                end;

                local v146 = tostring(v145);
                local Sub = v.Sub;
                local v147;

                if v141 then
                    if v144 then
                        if v141.Solo then
                            v147 = v141.Bars .. " · solo";
                        else
                            v147 = v141.Bars;
                        end;
                    else
                        v147 = string.upper((string.sub(v146, 1, 1))) .. string.sub(v146, 2);
                    end;
                else
                    v147 = "Plays to the end";
                end;

                Sub.Text = v147;
                local v148;

                if v141 then
                    v148 = v141.Id == u6.part;
                else
                    v148 = u6.part == "Whole";
                end;

                local v149 = v148 and "Gold" or "Ghost";

                if v.Button:GetAttribute("Style") ~= v149 then
                    Kit.setStyle(v.Button, v149);
                end;

                Kit.paint(v.Sub, "TextColor3", v148 and "OnGold" or "TextDim");
            end;
        end;

        u5.partShown = v135;
        u80.Visible = not v132;
        u85.Visible = v132;

        if v132 then
            u85.Text = PracticeSections.ImprovLine(PracticeLoop.SongImprov(u6.song, u6.chair));
        end;

        u86.Visible = not v132;
        u86.Text = v132 and "" or PracticeSections.SectionLine(u5.partPick(), v136);
        u56.Visible = v132;

        for _, v in u61 do
            Kit.setEnabled(v, not v132);
            v.Selectable = not v132;
        end;

        u74.Visible = not u70.Owned();
    end;

    function u5.pickSection(p150) -- Line: 713
        -- upvalues: u6 (copy), Chairs (ref), u5 (copy)
        u6.section = p150;

        if not (u6.chair and (Chairs.ById[u6.chair] and Chairs.ById[u6.chair].Section == p150)) then
            for _, v in Chairs.List do
                if v.Section == p150 then
                    u6.chair = v.Id;
                    break;
                end;
            end;
        end;

        u5.refresh();
    end;

    function u5.titleRoom() -- Line: 726
        -- upvalues: u25 (copy), u6 (copy)
        u25.Title.Text = string.upper("Practice Room " .. tostring(u6.winRoom));
    end;

    function u1.OpenFromDock() -- Line: 733
        -- upvalues: u25 (copy), State (copy), u3 (copy), LocalPlayer (copy), u6 (copy), freeRoom (copy)
        if u25.IsOpen() then
            u25.Close();

            return;
        end;

        local v151 = State.MyState();

        if v151 == "Active" or v151 == "Returning" then
            u3.Toast("Leave the stage to practice.", "Info");

            return;
        end;

        local v152 = LocalPlayer and LocalPlayer:GetAttribute("JBS_PracticeRoom");

        if type(v152) ~= "number" then
            v152 = nil;
        end;

        local v153 = v152 or u6.room or freeRoom();

        if v153 then
            u3.Open("Practice", {
                Any = true,
                Room = v153
            });

            return;
        end;

        u3.Toast("Every practice room is in use right now. Try again in a moment.", "Info");
    end;

    function u5.onOpen(p154) -- Line: 753
        -- upvalues: u6 (copy), LocalPlayer (copy), u5 (copy), Chairs (ref), State (copy), Timing (ref), u4 (copy), Config (ref), DiffLock (ref)
        local v155;

        if p154 then
            v155 = tonumber(p154.Room);
        else
            v155 = p154;
        end;

        local v156;

        if type(p154) == "table" then
            v156 = p154.Any == true;
        else
            v156 = false;
        end;

        u6.anyRoom = v156;
        local v157 = LocalPlayer and LocalPlayer:GetAttribute("JBS_PracticeRoom");

        if type(v157) ~= "number" then
            v157 = nil;
        end;

        local v158 = v157 or u6.room;

        if not v158 then
            if v155 then
                v158 = math.floor(v155);
            else
                v158 = u6.winRoom;
            end;
        end;

        u6.winRoom = v158;
        u5.titleRoom();

        if not (u6.chair and Chairs.ById[u6.chair]) then
            local v159 = State.MySavedChair() or (State.MyChair() or State.MyNext());
            u6.chair = not (v159 and Chairs.ById[v159]) and "ALTO_LEAD" or v159;
        end;

        u6.section = Chairs.ById[u6.chair].Section;
        u6.difficulty = Timing.CurrentDifficultyId(u6.difficulty) or (Timing.CurrentDifficultyId(u4.Settings.Get().Difficulty) or Config.DefaultDifficulty);

        if DiffLock.Needs(u6.difficulty) then
            u6.difficulty = Config.DefaultDifficulty;
        end;

        for _, v in u5.diffLocks or {} do
            v();
        end;

        u5.hideCard();
        u5.cardOwed = nil;
        u5.stars();
        u5.refresh();
    end;

    function u5.cardWanted() -- Line: 783
        -- upvalues: LocalPlayer (copy), u6 (copy), u3 (copy)
        local v160 = false;
        local v161 = LocalPlayer and LocalPlayer:GetAttribute("JBS_PracticeRoom");

        if type(v161) ~= "number" then
            v161 = nil;
        end;

        if (v161 or u6.room) ~= nil then
            v160 = not (u6.run or u6.busy or (u6.leaving or u6.card)) and not u3.Playing;
        end;

        return v160;
    end;

    function u5.onClose() -- Line: 786
        -- upvalues: u5 (copy), u3 (copy)
        task.defer(function() -- Line: 787
            -- upvalues: u5 (ref), u3 (ref)
            if not u5.cardWanted() then
                return;
            end;

            if #u3.Stack == 0 then
                u5.showCard();

                return;
            end;

            u5.cardOwed = true;
        end);
    end;

    table.insert(u3.StackListeners, function(p162) -- Line: 798
        -- upvalues: u5 (copy), u3 (copy)
        if u5.cardOwed and (not p162 and #u3.Stack == 0) then
            u5.cardOwed = nil;

            if u5.cardWanted() then
                u5.showCard();
            end;
        end;
    end);

    function u5.windowOpts() -- Line: 807
        -- upvalues: u6 (copy), u2 (ref), PracticeLoop (ref), u5 (copy)
        local v163 = {
            Loop = "Off",
            SongId = u6.song,
            Chair = u6.chair,
            Difficulty = u6.difficulty,
            Mode = u6.mode,
            Room = u6.winRoom,
            Tempo = u2[u6.speed] or 1,
            Metronome = u6.metro
        };

        if u6.mode == "Improv" then
            local v164 = PracticeLoop.SongImprov(u6.song, u6.chair);

            if v164 then
                v163.ImprovOnly = {
                    FromQ = v164.FromQ,
                    ToQ = v164.ToQ,
                    Slot = v164.Slot,
                    Name = v164.Name
                };

                return v163;
            end;
        else
            local v165 = u5.partPick();

            if v165 then
                v163.Section = {
                    FromQ = v165.FromQ,
                    ToQ = v165.ToQ,
                    Slot = v165.Slot,
                    Name = v165.Label
                };
            end;
        end;

        return v163;
    end;

    function u5.instrument(p166, p167) -- Line: 826
        -- upvalues: Gameplay (copy), Chairs (ref)
        local v168, v169;

        if Gameplay and Gameplay.PracticeInstrument then
            v168, v169 = pcall(Gameplay.PracticeInstrument, p166, p167);
        else
            v168 = false;
            v169 = nil;
        end;

        local v170 = Chairs.ById[p167];

        if v168 and type(v169) == "string" then
            return v169;
        end;

        if v170 then
            v170 = v170.Default;
        end;

        return v170;
    end;

    function u5.begin(p171) -- Line: 838
        -- upvalues: u6 (copy), u3 (copy), PracticeSections (ref), call (copy), u5 (copy), u4 (copy), Kit (copy), u25 (copy)
        if u6.busy or (u6.leaving or not p171) then
            return;
        end;

        if p171.Mode == "Improv" and not p171.ImprovOnly then
            u3.Toast(PracticeSections.ImprovLine(nil), "Error");

            return;
        end;

        local v172, v173 = call("CanPractice", p171);

        if not v172 then
            u3.Toast(type(v173) ~= "string" and "Practice could not start." or v173, "Error");

            return;
        end;

        u6.busy = true;
        u5.refreshFooter();
        local v174 = u4.Actions.Call("Practice", {
            room = p171.Room,
            chair = p171.Chair,
            inst = u5.instrument(p171.SongId, p171.Chair),
            improv = p171.ImprovOnly and true or nil
        });
        u6.busy = false;

        if not v174.ok then
            u3.Toast(v174.err or "That room is busy.", "Error");
            u5.refreshFooter();
            u5.verify();

            return;
        end;

        local Room = p171.Room;
        local table_clone_ret = table.clone(p171);
        u6.room = Room;
        u6.last = table_clone_ret;
        u6.result = nil;
        u6.seatedAt = os.clock();
        Kit.sound("Confirm");
        u5.hideCard();
        local v175 = {};
        u6.run = v175;
        u25.Close(true);
        p171.Metronome = u6.metro;
        local v176, v177 = call("StartPractice", p171);

        if not v176 then
            if u6.run == v175 then
                u6.run = nil;
            end;

            u3.Toast(type(v177) ~= "string" and "Practice could not start." or v177, "Error");
            u5.showCard();
        end;

        u5.refreshHud();
    end;

    function u5.stopRun() -- Line: 886
        -- upvalues: u6 (copy), call (copy)
        if u6.run then
            u6.run = nil;
            call("StopPractice");
        end;
    end;

    function u5.loopKind() -- Line: 894
        -- upvalues: u6 (copy)
        local v178 = u6.run and u6.last;

        if not v178 then
            return nil;
        end;

        if v178.ImprovOnly then
            return "Improv", v178.ImprovOnly.Name;
        end;

        if v178.Section then
            return "Section", v178.Section.Name;
        end;

        return nil;
    end;

    function u5.stopLoop() -- Line: 909
        -- upvalues: u5 (copy), LocalPlayer (copy), u6 (copy), u25 (copy), u3 (copy)
        if not u5.loopKind() then
            return;
        end;

        u5.stopRun();
        u5.refreshHud();
        task.defer(function() -- Line: 915
            -- upvalues: LocalPlayer (ref), u6 (ref), u25 (ref), u3 (ref)
            local v179 = LocalPlayer and LocalPlayer:GetAttribute("JBS_PracticeRoom");

            if type(v179) ~= "number" then
                v179 = nil;
            end;

            if (v179 or u6.room) and not (u6.run or (u6.busy or (u6.leaving or u25.IsOpen()))) then
                local Open = u3.Open;
                local v180 = {};
                local v181 = LocalPlayer and LocalPlayer:GetAttribute("JBS_PracticeRoom");

                if type(v181) ~= "number" then
                    v181 = nil;
                end;

                v180.Room = v181 or u6.room;
                Open("Practice", v180);
            end;
        end);
    end;

    function u5.endSession() -- Line: 923
        -- upvalues: u5 (copy), u6 (copy), u25 (copy)
        u5.stopRun();
        u6.room = nil;
        u6.last = nil;
        u6.result = nil;
        u5.hideCard();
        u5.refreshHud();

        if u25.IsOpen() then
            u5.refreshFooter();
        end;
    end;

    function u5.leave(p182) -- Line: 935
        -- upvalues: u6 (copy), u5 (copy), u4 (copy), u3 (copy)
        if u6.leaving then
            return;
        end;

        u6.leaving = true;
        u5.stopRun();
        u5.hideCard();
        local v183 = u4.Actions.Call("LeavePractice", p182 == true and {
            stay = true
        } or nil);
        u6.leaving = false;

        if not v183.ok and v183.err then
            u3.Toast(v183.err, "Error");
        end;

        u5.endSession();
    end;

    function u5.verify() -- Line: 951
        -- upvalues: u6 (copy), LocalPlayer (copy), State (copy), u5 (copy)
        task.delay(0.5, function() -- Line: 952
            -- upvalues: u6 (ref), LocalPlayer (ref), State (ref), u5 (ref)
            if u6.room and not (u6.busy or u6.leaving) then
                local v184 = LocalPlayer and LocalPlayer:GetAttribute("JBS_PracticeRoom");

                if type(v184) ~= "number" then
                    v184 = nil;
                end;

                if v184 == nil then
                    local v185;

                    if LocalPlayer then
                        local Current = State.Current;

                        if Current then
                            Current = Current.Band;
                        end;

                        v185 = ((type(Current) ~= "table" or type(Current.Practice) ~= "table") and {} or Current.Practice)[tostring(LocalPlayer.UserId)] or nil;
                    else
                        v185 = nil;
                    end;

                    if v185 == nil then
                        u5.endSession();
                    end;
                end;
            end;
        end);
    end;

    function u1.Taken() -- Line: 962
        -- upvalues: u5 (copy)
        u5.endSession();
    end;

    function u1.InSession() -- Line: 967
        -- upvalues: LocalPlayer (copy), u6 (copy)
        local v186 = LocalPlayer and LocalPlayer:GetAttribute("JBS_PracticeRoom");

        if type(v186) ~= "number" then
            v186 = nil;
        end;

        return (v186 or u6.room) ~= nil;
    end;

    function u1.Status() -- Line: 972
        -- upvalues: LocalPlayer (copy), u6 (copy), State (copy), u5 (copy)
        local v187 = {};
        local v188 = LocalPlayer and LocalPlayer:GetAttribute("JBS_PracticeRoom");

        if type(v188) ~= "number" then
            v188 = nil;
        end;

        v187.Room = v188 or u6.room;
        local v189 = LocalPlayer and LocalPlayer:GetAttribute("JBS_PracticeRoom");

        if type(v189) ~= "number" then
            v189 = nil;
        end;

        v187.Attr = v189;
        local v190;

        if LocalPlayer then
            local Current = State.Current;

            if Current then
                Current = Current.Band;
            end;

            v190 = ((type(Current) ~= "table" or type(Current.Practice) ~= "table") and {} or Current.Practice)[tostring(LocalPlayer.UserId)] or nil;
        else
            v190 = nil;
        end;

        v187.Map = v190;
        v187.Run = u6.run ~= nil;
        v187.Card = u6.card;
        v187.Busy = u6.busy;
        v187.Song = u6.song;
        v187.Chair = u6.chair;
        v187.Difficulty = u6.difficulty;
        v187.Mode = u6.mode;
        v187.Speed = u6.speed;
        v187.Metronome = u6.metro;
        v187.Result = u6.result and u6.result.Accuracy;
        v187.Part = u6.part;
        v187.Loop = u5.loopKind();
        v187.Stop = u5.stopShown and u5.stopShown() or false;
        v187.Line = u5.lineText and u5.lineText() or nil;

        return v187;
    end;

    local function hudButton(p191, p192, p193, p194, p195) -- Line: 983
        -- upvalues: Kit (copy), u3 (copy)
        local v196 = Kit.button({
            Text = "",
            Style = "Ghost",
            TextSize = 15,
            Z = 5,
            Name = p191,
            Anchor = Vector2.new(1, 0),
            Size = UDim2.fromOffset(200, 52),
            Parent = u3.Layers.HUD,
            OnClick = p195
        });
        v196.Visible = false;
        v196:AddTag("JBS_ToastAvoid");
        local v197 = Kit.text({
            Name = "Caption",
            Text = "",
            Font = "BodyBold",
            Size = 12,
            Z = 7,
            Wrap = false,
            Dim = UDim2.new(1, -4, 0, 17),
            Pos = UDim2.new(0, 2, 0.5, 3),
            X = Enum.TextXAlignment.Center,
            Parent = v196
        });
        v197.Visible = false;

        return {
            Button = v196,
            Caption = v197,
            Glyph = p192,
            WideToken = p193,
            TabW = p194
        };
    end;

    local function setHud(p198, p199, p200, p201, p202) -- Line: 991
        -- upvalues: Kit (copy)
        local Button = p198.Button;

        if Button:GetAttribute("Style") ~= p202 then
            Kit.setStyle(Button, p202);
        end;

        if not p199 then
            if p198.Icon then
                p198.Icon.Visible = false;
            end;

            p198.Caption.Visible = false;
            Kit.setButtonText(Button, p200);

            if Button:GetAttribute("Glyph") ~= p198.Glyph or Button:GetAttribute("GlyphToken") ~= p198.WideToken then
                Kit.setButtonIcon(Button, p198.Glyph, p198.WideToken);
            end;

            Button.Size = UDim2.fromOffset(200, 52);

            return;
        end;

        if Button.Label.Text ~= "" then
            Kit.setButtonText(Button, "");
        end;

        if Button:GetAttribute("Glyph") ~= nil then
            Kit.setButtonIcon(Button, nil);
        end;

        local v203 = p202 == "Gold" and "OnGold" or (p198.WideToken or "Accent");

        if p198.IconToken ~= v203 then
            if p198.Icon then
                p198.Icon:Destroy();
            end;

            p198.Icon = Kit.icon(p198.Glyph, Button, 22, 7, v203);
            p198.Icon.Name = "TabIcon";
            p198.Icon.AnchorPoint = Vector2.new(0.5, 1);
            p198.Icon.Position = UDim2.new(0.5, 0, 0.5, 2);
            p198.IconToken = v203;
        end;

        p198.Icon.Visible = true;
        p198.Caption.Text = p201;
        p198.Caption.Visible = true;
        Kit.paint(p198.Caption, "TextColor3", p202 == "Gold" and "OnGold" or "Text");
        Button.Size = UDim2.fromOffset(p198.TabW, 56);
    end;

    local u204 = hudButton("LeavePractice", "door", "Text", 64, function() -- Line: 1031
        -- upvalues: u5 (copy)
        u5.leave(false);
    end);
    local u205 = hudButton("PracticeMetronome", "note", nil, 84, function() -- Line: 1034
        -- upvalues: u6 (copy), Gameplay (copy), call (copy), u5 (copy)
        u6.metro = not u6.metro;

        if Gameplay and Gameplay.Mode == "Practice" then
            call("SetMetronome", u6.metro);
        end;

        u5.refreshHud();
    end);
    local u206 = Kit.button({
        Name = "PracticeStop",
        Text = "Stop",
        Style = "Gold",
        TextSize = 15,
        Z = 5,
        Anchor = Vector2.new(1, 0),
        Size = UDim2.fromOffset(150, 52),
        Parent = u3.Layers.HUD,

        OnClick = function() -- Line: 1047, Name: OnClick
            -- upvalues: u5 (copy)
            u5.stopLoop();
        end
    });
    u206.Visible = false;
    u206:AddTag("JBS_ToastAvoid");
    Kit.scaleDown(u206.Label, 12);
    local u207 = new("Frame", {
        Name = "StopSquare",
        BorderSizePixel = 0,
        ZIndex = 7,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.fromOffset(16, 16),
        Paint = {
            BackgroundColor3 = "OnGold"
        },
        Parent = u206
    }, { Kit.corner(UDim.new(0, 3)) });
    local u208 = Kit.text({
        Name = "Caption",
        Text = "Stop",
        Font = "BodyBold",
        Size = 12,
        Color = "OnGold",
        Z = 7,
        Wrap = false,
        Dim = UDim2.new(1, -4, 0, 17),
        Pos = UDim2.new(0, 2, 0.5, 3),
        X = Enum.TextXAlignment.Center,
        Parent = u206
    });
    local u209 = Kit.text({
        Name = "PracticeLoopLine",
        Text = "",
        Font = "BodyBold",
        Size = 14,
        Color = "AccentBright",
        Z = 5,
        Truncate = true,
        Wrap = false,
        Dim = UDim2.fromOffset(320, 20),
        Anchor = Vector2.new(1, 0),
        X = Enum.TextXAlignment.Right,
        Y = Enum.TextYAlignment.Top,
        Parent = u3.Layers.HUD
    });
    Kit.outlined(u209, true);
    u209.Visible = false;
    u209:AddTag("JBS_ToastAvoid");

    function u5.stopShown() -- Line: 1062
        -- upvalues: u206 (copy)
        return u206.Visible;
    end;

    function u5.lineText() -- Line: 1065
        -- upvalues: u209 (copy)
        if u209.Visible then
            return u209.Text;
        end;

        return nil;
    end;

    local u210 = false;

    local function bindPad(p211) -- Line: 1071
        -- upvalues: u210 (ref), ContextActionService (ref), u4 (copy), u5 (copy)
        if p211 == u210 then
            return;
        end;

        u210 = p211;

        if p211 then
            ContextActionService:BindActionAtPriority("JBS_PracticeStop", function(p212, p213, u214) -- Line: 1077
                -- upvalues: u4 (ref), u5 (ref)
                if p213 ~= Enum.UserInputState.Begin then
                    return Enum.ContextActionResult.Pass;
                end;

                local Input = u4.Input;
                local success2, result2 = pcall(function() -- Line: 1082
                    -- upvalues: Input (copy), u214 (copy)
                    local v215;

                    if Input == nil or Input.IsLaneKey == nil then
                        v215 = false;
                    else
                        v215 = Input.IsLaneKey(u214.KeyCode);
                    end;

                    return v215;
                end);

                if success2 and result2 then
                    return Enum.ContextActionResult.Pass;
                end;

                task.spawn(u5.stopLoop);

                return Enum.ContextActionResult.Sink;
            end, false, Enum.ContextActionPriority.High.Value + 10, Enum.KeyCode.ButtonSelect);

            return;
        end;

        ContextActionService:UnbindAction("JBS_PracticeStop");
    end;

    local function pushHudRoom() -- Line: 1097
        -- upvalues: Kit (copy), u204 (copy), u205 (copy), u206 (copy), u209 (copy)
        local v216 = nil;

        if Kit.Narrow == true then
            for _, v in {
                u204.Button,
                u205.Button,
                u206,
                u209
            } do
                if v.Visible then
                    v216 = math.max(v216 or (-1 / 0), v.AbsolutePosition.Y + v.AbsoluteSize.Y);
                end;
            end;
        end;

        Kit.room("PracticeHud", v216 ~= nil, v216);
    end;

    for _, v in {
        u204.Button,
        u205.Button,
        u206,
        u209
    } do
        local v217 = v;

        for _, v2 in { "Visible", "AbsolutePosition", "AbsoluteSize" } do
            v217:GetPropertyChangedSignal(v2):Connect(pushHudRoom);
        end;
    end;

    local u218 = {
        Gui = nil,
        Queued = false
    };

    function u5.sideRoom(p219) -- Line: 1120
        -- upvalues: Kit (copy), PracticeSide (ref), u218 (copy), u3 (copy)
        local math_max_ret = math.max(Kit.Scale or 1, 0.01);
        local Y = Kit.Base.Y;

        if p219 ~= "Improv" then
            local v220 = Kit.laneColumns();

            return v220 and {
                Left = v220.Left.X + v220.Left.W,
                Right = v220.Right.X,
                Bottom = v220.Left.Y + v220.Left.H,
                BottomRight = v220.Right.Y + v220.Right.H
            } or nil;
        end;

        local v221 = PracticeSide.ImprovGuess(Kit.Base.X, Y, math_max_ret, PracticeSide.SideNeed(64, 64));
        local Gui = u218.Gui;
        local v222;

        if Gui then
            v222 = Gui:FindFirstChild("Panel");
        else
            v222 = Gui;
        end;

        if Gui and (Gui.Enabled and (v222 and (v222:IsA("GuiObject") and (v222.Visible and v222.AbsoluteSize.X > 1)))) then
            local AbsolutePosition = u3.Layers.HUD.AbsolutePosition;
            v221.Left = (v222.AbsolutePosition.X - AbsolutePosition.X) / math_max_ret;
            v221.Right = (v222.AbsolutePosition.X + v222.AbsoluteSize.X - AbsolutePosition.X) / math_max_ret;
            v221.Bottom = Y - 8;
            v221.BottomRight = Y - 8;

            for _, child in Gui:GetChildren() do
                if child ~= v222 and (child:IsA("GuiObject") and (child.Visible and child.AbsoluteSize.X > 1)) then
                    local v223 = (child.AbsolutePosition.X - AbsolutePosition.X) / math_max_ret;
                    local v224 = v223 + child.AbsoluteSize.X / math_max_ret;
                    local v225 = (child.AbsolutePosition.Y - AbsolutePosition.Y) / math_max_ret;

                    if v223 < v221.Left - 8 and v224 > 12 then
                        v221.Bottom = math.min(v221.Bottom, v225);
                    end;

                    if v221.Right + 8 < v224 and v223 < Kit.Base.X - 12 then
                        v221.BottomRight = math.min(v221.BottomRight, v225);
                    end;
                end;
            end;
        end;

        return v221;
    end;

    function u5.sideMoved() -- Line: 1157
        -- upvalues: u218 (copy), u206 (copy), u205 (copy), u5 (copy)
        if not u218.Queued and (u206.Visible or u205.Button.Visible) then
            u218.Queued = true;
            task.defer(function() -- Line: 1160
                -- upvalues: u218 (ref), u5 (ref)
                u218.Queued = false;
                u5.refreshHud();
            end);
        end;
    end;

    function u5.hookSide() -- Line: 1166
        -- upvalues: u218 (copy), Players (ref), u5 (copy)
        local v226;

        if u218.Gui == nil then
            v226 = Players.LocalPlayer and Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");
        else
            v226 = false;
        end;

        if v226 then
            v226 = v226:FindFirstChild("JBS_Improv");
        end;

        local v227 = v226 and v226:IsA("ScreenGui") and v226:FindFirstChild("Panel");

        if not v227 then
            return;
        end;

        u218.Gui = v226;
        v226:GetPropertyChangedSignal("Enabled"):Connect(u5.sideMoved);

        for _, child in v226:GetChildren() do
            if child:IsA("GuiObject") then
                local v228 = child;

                for _, v in { "Visible", "AbsolutePosition", "AbsoluteSize" } do
                    v228:GetPropertyChangedSignal(v):Connect(u5.sideMoved);
                end;
            end;
        end;
    end;

    Kit.LanesChanged:Connect(u5.sideMoved);

    function u5.refreshHud() -- Line: 1186
        -- upvalues: LocalPlayer (copy), u6 (copy), Kit (copy), setHud (copy), u204 (copy), u205 (copy), Gameplay (copy), u5 (copy), u206 (copy), u209 (copy), bindPad (copy), ImprovHUD (ref), PracticeSide (ref), u4 (copy), u207 (copy), u208 (copy), PracticeSections (ref), pushHudRoom (copy)
        local v229 = LocalPlayer and LocalPlayer:GetAttribute("JBS_PracticeRoom");

        if type(v229) ~= "number" then
            v229 = nil;
        end;

        local v230 = (v229 or u6.room) ~= nil;
        local Compact = Kit.Compact;
        setHud(u204, Compact, "Leave practice", "Leave", "Danger");
        setHud(u205, Compact, u6.metro and "Metronome: On" or "Metronome: Off", "Metronome", u6.metro and "Gold" or "Ghost");
        local v231;

        if v230 then
            v231 = not u6.card;
        else
            v231 = v230;
        end;

        u204.Button.Visible = v231;
        local v232;

        if v230 then
            if Gameplay == nil then
                v232 = false;
            else
                v232 = Gameplay.Mode == "Practice";
            end;
        else
            v232 = v230;
        end;

        u205.Button.Visible = v232;
        local v233 = Kit.TopInset + 8;
        u204.Button.Position = UDim2.new(1, -12, 0, v233);

        if Kit.Narrow then
            u205.Button.Position = UDim2.new(1, not u204.Button.Visible and -12 or -12 - (Compact and 64 or 200) - 8, 0, v233);
        else
            u205.Button.Position = UDim2.new(1, -12, 0, v233 + (Compact and 64 or 60));
        end;

        u205.Button.AnchorPoint = Vector2.new(1, 0);
        local v234, v235 = u5.loopKind();

        if v230 then
            if v234 == nil then
                v230 = false;
            else
                v230 = not u6.card;

                if v230 then
                    if Gameplay == nil then
                        v230 = false;
                    else
                        v230 = Gameplay.Mode == "Practice";
                    end;
                end;
            end;
        end;

        u206.Visible = v230;
        u209.Visible = v230;
        bindPad(v230);
        local v236;

        if Compact then
            v236 = not Kit.Narrow;
        else
            v236 = Compact;
        end;

        local SetSideNeed = ImprovHUD.SetSideNeed;
        local v237;

        if v236 and (v230 and v234 == "Improv") then
            v237 = PracticeSide.SideNeed(64, 64) * (Kit.Scale or 1);
        else
            v237 = nil;
        end;

        SetSideNeed(v237);
        local v238 = nil;

        if v236 and (v230 or u205.Button.Visible) then
            u5.hookSide();
            local v239 = u5.sideRoom(v234);

            if v239 then
                v238 = PracticeSide.Place(v239, {
                    LeaveW = 64,
                    RowH = 56,
                    BaseX = Kit.Base.X,
                    Top = v233,
                    StopW = v230 and 64 or nil,
                    MetroW = u205.Button.Visible and 84 or nil
                });

                if v238.MetroX then
                    local Button = u205.Button;
                    local v240;

                    if v238.MetroRight then
                        v240 = Vector2.new(1, 0);
                    else
                        v240 = Vector2.new(0, 0);
                    end;

                    Button.AnchorPoint = v240;
                    u205.Button.Position = UDim2.fromOffset(v238.MetroX, v238.MetroY);
                end;
            end;
        end;

        if v230 then
            local v241 = u4.Input and u4.Input.DeviceKind and u4.Input:DeviceKind() == "Gamepad";
            u207.Visible = Compact;
            u208.Visible = Compact;

            if Compact then
                Kit.setButtonText(u206, "");
                u206.Size = UDim2.fromOffset(64, 56);
            else
                Kit.setButtonText(u206, not (v241 and u4.Input.PadLabel) and "Stop" or "Stop (" .. u4.Input.PadLabel("ButtonSelect") .. ")");
                u206.Size = UDim2.fromOffset(150, 52);
            end;

            local v242 = Compact and 64 or 200;
            local v243 = Compact and 84 or 200;
            local v244 = Compact and 56 or 52;
            local Vector2_new_ret = Vector2.new(1, 0);
            local Vector2_new_ret2 = Vector2.new(1, 0);
            u206.AnchorPoint = Vector2_new_ret;
            u209.AnchorPoint = Vector2_new_ret2;
            u209.TextXAlignment = Enum.TextXAlignment.Right;

            if v238 then
                if not v238.StopRight then
                    u206.AnchorPoint = Vector2.new(0, 0);
                end;

                u206.Position = UDim2.fromOffset(v238.StopX, v238.StopY);
                u209.AnchorPoint = Vector2.new(0, 0);
                u209.TextXAlignment = Enum.TextXAlignment.Left;
                u209.Position = UDim2.fromOffset(v238.LineX, v238.LineY);
                u209.Size = UDim2.fromOffset(v238.LineW, v238.Lines * PracticeSide.LINE_H);
                u209.TextWrapped = v238.Lines > 1;
            elseif Kit.Narrow then
                u206.Position = UDim2.new(1, -12 - v242 - 8 - v243 - 8, 0, v233);
                u209.Position = UDim2.new(1, -12, 0, v233 + v244 + 4);
                u209.Size = UDim2.fromOffset(math.max(160, Kit.Base.X - 24), 20);
                u209.TextWrapped = false;
            elseif Compact then
                u206.Position = UDim2.new(1, -12 - v242 - 8, 0, v233);
                u209.Position = UDim2.new(1, -12, 0, v233 + 64 + v244 + 6);
                u209.Size = UDim2.fromOffset(180, 36);
                u209.TextWrapped = true;
            else
                u206.Size = UDim2.fromOffset(200, 52);
                u206.Position = UDim2.new(1, -12, 0, v233 + 120);
                u209.Position = UDim2.new(1, -12, 0, v233 + 120 + v244 + 6);
                u209.Size = UDim2.fromOffset(200, 36);
                u209.TextWrapped = true;
            end;

            local v245 = Gameplay.PracticeInfo and Gameplay.PracticeInfo();
            local v246;

            if v245 then
                v246 = v245.Loops;
            else
                v246 = v245;
            end;

            if v245 then
                v245 = v245.Last;
            end;

            local v247;

            if v238 == nil then
                v247 = false;
            else
                v247 = not u209.TextWrapped;
            end;

            u209.Text = PracticeSections.HudLine(v234, v235, v246, v245, v247);
        end;

        pushHudRoom();
    end;

    local u248 = new("CanvasGroup", {
        Name = "PracticeCard",
        BackgroundTransparency = 1,
        GroupTransparency = 1,
        Visible = false,
        ZIndex = 6,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(420, 200),
        Parent = u3.Layers.HUD
    });
    u248:AddTag("JBS_ToastAvoid");
    local u249 = new("UIScale", {
        Scale = 1,
        Parent = u248
    });
    local v250 = Kit.panel({
        Name = "Panel",
        Deco = true,
        Z = 6,
        Pos = UDim2.fromOffset(3, 3),
        Size = UDim2.new(1, -6, 1, -6),
        Parent = u248
    });
    v250.Active = true;
    new("TextButton", {
        Name = "CursorFree",
        Text = "",
        BackgroundTransparency = 1,
        Selectable = false,
        Active = false,
        AutoButtonColor = false,
        Modal = true,
        Size = UDim2.fromOffset(1, 1),
        Parent = u248
    });
    local u251 = Kit.text({
        Name = "Title",
        Text = "Practice done",
        Font = "Display",
        Size = 26,
        Color = "Accent",
        Z = 8,
        Wrap = false,
        Dim = UDim2.new(1, -40, 0, 34),
        Pos = UDim2.fromOffset(20, 18),
        X = Enum.TextXAlignment.Center,
        Parent = v250
    });
    Kit.scaleDown(u251, 18);
    local u252 = Kit.text({
        Name = "Percent",
        Text = "",
        Font = "Display",
        Size = 44,
        Color = "AccentBright",
        Z = 8,
        Wrap = false,
        Dim = UDim2.new(1, -40, 0, 54),
        Pos = UDim2.fromOffset(20, 60),
        X = Enum.TextXAlignment.Center,
        Parent = v250
    });
    local u253 = new("Frame", {
        Name = "Actions",
        BackgroundTransparency = 1,
        ZIndex = 8,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 18, 1, -18),
        Size = UDim2.new(1, -36, 0, 52),
        Parent = v250
    }, { Kit.list(Enum.FillDirection.Horizontal, 8) });

    local function cardButton(p254, p255, p256, p257, p258, p259) -- Line: 1306
        -- upvalues: Kit (copy), u253 (copy)
        local v260 = Kit.button({
            TextSize = 16,
            Z = 9,
            Name = p254,
            Text = p255,
            Style = p256,
            Size = UDim2.new(0.3333333333333333, -5.333333333333333, 1, 0),
            Order = p257,
            Parent = u253,
            Sound = p258,
            OnClick = p259
        });
        local Label = v260.Label;
        local Label2 = v260.Label;
        local UDim2_new_ret = UDim2.new(1, -6, 1, 0);
        local UDim2_fromOffset_ret = UDim2.fromOffset(3, 0);
        Label.Size = UDim2_new_ret;
        Label2.Position = UDim2_fromOffset_ret;
        Kit.scaleDown(v260.Label, 12);

        return v260;
    end;

    local u263 = cardButton("PlayAgain", "Play again", "Gold", 1, false, function() -- Line: 1312
        -- upvalues: u6 (copy), u5 (copy), u3 (copy), LocalPlayer (copy)
        if u6.last then
            u5.begin(table.clone(u6.last));

            return;
        end;

        u5.hideCard();
        local Open = u3.Open;
        local v261 = {};
        local v262 = LocalPlayer and LocalPlayer:GetAttribute("JBS_PracticeRoom");

        if type(v262) ~= "number" then
            v262 = nil;
        end;

        v261.Room = v262 or u6.room;
        Open("Practice", v261);
    end);
    cardButton("ChangeSong", "Change song", "Ghost", 2, nil, function() -- Line: 1320
        -- upvalues: u5 (copy), u3 (copy), LocalPlayer (copy), u6 (copy)
        u5.hideCard();
        local Open = u3.Open;
        local v264 = {};
        local v265 = LocalPlayer and LocalPlayer:GetAttribute("JBS_PracticeRoom");

        if type(v265) ~= "number" then
            v265 = nil;
        end;

        v264.Room = v265 or u6.room;
        Open("Practice", v264);
    end);
    cardButton("Leave", "Leave", "Ghost", 3, nil, function() -- Line: 1324
        -- upvalues: u5 (copy)
        u5.leave(false);
    end);

    function u5.placeCard() -- Line: 1328
        -- upvalues: Kit (copy), u252 (copy), u253 (copy), u248 (copy)
        local math_max_ret = math.max(52, Kit.MinTouch);
        local v266 = (u252.Visible and 62 or 0) + 52 + 16 + math_max_ret + 18;
        u253.Size = UDim2.new(1, -36, 0, math_max_ret);
        u248.Size = UDim2.fromOffset(math.min(420, Kit.Base.X - 24), v266 + 6);
        u248.Position = UDim2.new(0.5, 0, 0.5, Kit.TopInset / 2);
    end;

    function u5.showCard() -- Line: 1336
        -- upvalues: LocalPlayer (copy), u6 (copy), u251 (copy), u252 (copy), Kit (copy), u5 (copy), u248 (copy), u249 (copy), Theme (copy), u4 (copy), GuiService (ref), u263 (copy)
        local v267 = LocalPlayer and LocalPlayer:GetAttribute("JBS_PracticeRoom");

        if type(v267) ~= "number" then
            v267 = nil;
        end;

        local v268 = v267 or u6.room;

        if not v268 then
            return;
        end;

        local result2 = u6.result;
        u251.Text = result2 and "Practice done" or "Practice Room " .. tostring(v268);
        u252.Text = not result2 and "" or Kit.Format.Pct(result2.Accuracy, 2);
        u252.Visible = result2 ~= nil;
        u5.placeCard();
        local card = u6.card;
        u6.card = true;
        u6.cardToken = nil;
        u248.Visible = true;
        u248.Interactable = true;

        if not card then
            u248.GroupTransparency = 1;
            u249.Scale = 0.92;
            Kit.tween(u249, Theme.Motion.Open, {
                Scale = 1
            }, Theme.Motion.EaseBack);
            Kit.tween(u248, Theme.Motion.Open, {
                GroupTransparency = 0
            });
        end;

        u5.refreshHud();

        if u4.Input and (u4.Input.DeviceKind and u4.Input:DeviceKind() == "Gamepad") then
            GuiService.SelectedObject = u263;
        end;
    end;

    function u5.hideCard() -- Line: 1363
        -- upvalues: u6 (copy), u248 (copy), GuiService (ref), Kit (copy), Theme (copy), u5 (copy)
        if not u6.card then
            return;
        end;

        u6.card = false;
        local u269 = {};
        u6.cardToken = u269;
        u248.Interactable = false;
        local SelectedObject = GuiService.SelectedObject;

        if SelectedObject and SelectedObject:IsDescendantOf(u248) then
            GuiService.SelectedObject = nil;
        end;

        Kit.tween(u248, Theme.Motion.Close, {
            GroupTransparency = 1
        });
        task.delay(Kit.Reduced() and 0.15 or Theme.Motion.Close, function() -- Line: 1376
            -- upvalues: u6 (ref), u269 (copy), u248 (ref)
            if u6.cardToken == u269 and not u6.card then
                u248.Visible = false;
            end;
        end);
        u5.refreshHud();
    end;

    if Gameplay and Gameplay.ModeChanged then
        Gameplay.ModeChanged:Connect(function(p270) -- Line: 1386
            -- upvalues: u6 (copy), LocalPlayer (copy), State (copy), u25 (copy), Gameplay (copy), u5 (copy)
            if p270 ~= "Practice" and u6.run then
                u6.run = nil;
                task.defer(function() -- Line: 1390
                    -- upvalues: LocalPlayer (ref), u6 (ref), State (ref), u25 (ref), Gameplay (ref), u5 (ref)
                    local v271 = LocalPlayer and LocalPlayer:GetAttribute("JBS_PracticeRoom");

                    if type(v271) ~= "number" then
                        v271 = nil;
                    end;

                    if (v271 or u6.room) and not (u6.leaving or (u6.busy or (State.MyChair() or (u25.IsOpen() or Gameplay.Mode == "Practice")))) then
                        u5.showCard();
                    end;
                end);
            end;

            u5.refreshHud();
        end);
    end;

    if Gameplay and Gameplay.PracticeFinished then
        Gameplay.PracticeFinished:Connect(function(p272) -- Line: 1400
            -- upvalues: LocalPlayer (copy), u6 (copy)
            local v273 = LocalPlayer and LocalPlayer:GetAttribute("JBS_PracticeRoom");

            if type(v273) ~= "number" then
                v273 = nil;
            end;

            if (v273 or u6.room) and type(p272) == "table" then
                u6.result = p272;
            end;
        end);
    end;

    if LocalPlayer then
        local u274;

        if LocalPlayer then
            u274 = LocalPlayer:GetAttribute("JBS_PracticeRoom");
        else
            u274 = LocalPlayer;
        end;

        if type(u274) ~= "number" then
            u274 = nil;
        end;

        LocalPlayer:GetAttributeChangedSignal("JBS_PracticeRoom"):Connect(function() -- Line: 1410
            -- upvalues: LocalPlayer (copy), u6 (copy), u274 (ref), u5 (copy)
            local v275 = LocalPlayer and LocalPlayer:GetAttribute("JBS_PracticeRoom");

            if type(v275) ~= "number" then
                v275 = nil;
            end;

            if v275 then
                u6.room = v275;
            elseif u274 ~= nil then
                task.delay(0.25, function() -- Line: 1415
                    -- upvalues: LocalPlayer (ref), u6 (ref), u5 (ref)
                    local v276 = LocalPlayer and LocalPlayer:GetAttribute("JBS_PracticeRoom");

                    if type(v276) ~= "number" then
                        v276 = nil;
                    end;

                    if v276 == nil and (u6.room ~= nil and not (u6.busy or u6.leaving)) then
                        u5.endSession();
                    end;
                end);
            end;

            u274 = v275;
            u5.refreshHud();
        end);

        if u274 then
            u6.room = u274;
        end;
    end;

    State.Changed:Connect(function() -- Line: 1429
        -- upvalues: LocalPlayer (copy), State (copy), u6 (copy), u5 (copy), u25 (copy)
        local v277;

        if LocalPlayer then
            local Current = State.Current;

            if Current then
                Current = Current.Band;
            end;

            v277 = ((type(Current) ~= "table" or type(Current.Practice) ~= "table") and {} or Current.Practice)[tostring(LocalPlayer.UserId)] or nil;
        else
            v277 = nil;
        end;

        local v278 = v277 ~= nil;

        if u6.wasInMap and not v278 then
            task.delay(0.5, function() -- Line: 1432
                -- upvalues: LocalPlayer (ref), State (ref), u6 (ref), u5 (ref)
                local v279;

                if LocalPlayer then
                    local Current = State.Current;

                    if Current then
                        Current = Current.Band;
                    end;

                    v279 = ((type(Current) ~= "table" or type(Current.Practice) ~= "table") and {} or Current.Practice)[tostring(LocalPlayer.UserId)] or nil;
                else
                    v279 = nil;
                end;

                if v279 == nil and (u6.room ~= nil and not (u6.busy or u6.leaving)) then
                    u5.endSession();
                end;
            end);
        end;

        u6.wasInMap = v278;
        u5.refreshHud();

        if u25.IsOpen() then
            u5.refreshFooter();
        end;
    end);
    UserInputService.JumpRequest:Connect(function() -- Line: 1449
        -- upvalues: LocalPlayer (copy), u6 (copy), u3 (copy), GuiService (ref), UserInputService (ref), u4 (copy), u5 (copy)
        local v280 = LocalPlayer and LocalPlayer:GetAttribute("JBS_PracticeRoom");

        if type(v280) ~= "number" then
            v280 = nil;
        end;

        if not (v280 or u6.room) or (u6.busy or (u6.leaving or #u3.Stack > 0)) then
            return;
        end;

        local os_clock_ret = os.clock();

        if os_clock_ret - u6.seatedAt < 1 or os_clock_ret - u6.jumpAt < 1 then
            return;
        end;

        if GuiService.SelectedObject ~= nil or UserInputService:GetFocusedTextBox() ~= nil then
            return;
        end;

        local Input = u4.Input;
        local success2, result2 = pcall(function() -- Line: 1461
            -- upvalues: Input (copy), UserInputService (ref)
            local v281;

            if Input == nil or Input.IsLaneKey == nil then
                v281 = false;
            else
                v281 = UserInputService:IsKeyDown(Enum.KeyCode.Space) and Input.IsLaneKey(Enum.KeyCode.Space) or UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonA) and Input.IsLaneKey(Enum.KeyCode.ButtonA);
            end;

            return v281;
        end);

        if success2 and result2 then
            return;
        end;

        u6.jumpAt = os_clock_ret;
        task.spawn(function() -- Line: 1470
            -- upvalues: u5 (ref), u3 (ref)
            u5.leave(true);
            u3.Toast("You stood up, so practice ended.", "Info");
        end);
    end);
    State.ProfileChanged:Connect(u5.stars);
    State.PassesChanged:Connect(function() -- Line: 1477
        -- upvalues: u25 (copy), u5 (copy)
        if u25.IsOpen() then
            u5.refresh();
        end;
    end);
    Kit.Resized:Connect(function() -- Line: 1482
        -- upvalues: u5 (copy), u6 (copy)
        u5.refreshHud();

        if u6.card then
            u5.placeCard();
        end;
    end);

    if Gameplay and Gameplay.PracticeLoopChanged then
        Gameplay.PracticeLoopChanged:Connect(function() -- Line: 1490
            -- upvalues: u5 (copy)
            u5.refreshHud();
        end);
    end;

    if u4.Input and u4.Input.DeviceChanged then
        u4.Input.DeviceChanged:Connect(function() -- Line: 1495
            -- upvalues: u206 (copy), u5 (copy)
            if u206.Visible then
                u5.refreshHud();
            end;
        end);
    end;

    u5.refreshHud();
end;

return u1;