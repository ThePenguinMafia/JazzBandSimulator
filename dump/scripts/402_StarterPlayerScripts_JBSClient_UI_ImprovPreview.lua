-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local u1 = {};
local u2 = { { 0, 5, 0.6 }, { 0.6666666666666666, 4, 0.3 }, { 1, 3, 0.9 }, { 2, 1, 1.4 }, { 5, 1, 0.6 }, { 5.666666666666667, 3, 0.3 }, { 6, 5, 0.6 }, { 6.666666666666667, 7, 0.3 }, { 7, 8, 0.6 }, { 7.666666666666667, 7, 0.3 }, { 8, 3, 1.5 }, { 10, 5, 0.6 }, { 10.666666666666666, 6, 0.3 }, { 11, 5, 0.6 }, { 11.666666666666666, 3, 0.3 }, { 12, 1, 1.9 } };
local u3 = { {
        Symbol = "Dm7",
        Next = "G7",
        From = 0,
        To = 8,
        Degrees = { "1", "2", "b3", "4", "5", "6", "b7", "8" },
        Names = { "D", "E", "F", "G", "A", "B", "C", "D" },
        Roles = { "Root", "Tension", "Chord", "Tension", "Chord", "Tension", "Chord", "Root" }
    }, {
        Symbol = "G7",
        Next = "Dm7",
        From = 8,
        To = 16,
        Degrees = { "1", "2", "3", "4", "5", "6", "b7", "8" },
        Names = { "G", "A", "B", "C", "D", "E", "F", "G" },
        Roles = { "Root", "Tension", "Chord", "None", "Chord", "Tension", "Chord", "Root" }
    } };
local u4 = nil;

local function build(u5, u6) -- Line: 54
    -- upvalues: u2 (copy), u3 (copy), RunService (copy), u1 (copy)
    local Kit = u5.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local C = Kit.C;
    local u7 = {
        Keys = {},
        Bars = {},
        Ticks = {},
        Cells = {},
        Changes = {},
        Lines = {},
        lit = {}
    };
    local u8 = u5.Window({
        Name = "ImprovPreview",
        Title = "Improvised Solos",
        Subtitle = "A silent preview",
        NarrowMaxH = 560,
        Modal = true,
        MaxSize = Vector2.new(700, 480),

        OnOpen = function() -- Line: 60, Name: OnOpen
            -- upvalues: u7 (copy)
            u7.start();
        end,

        OnClose = function() -- Line: 63, Name: OnClose
            -- upvalues: u7 (copy)
            u7.stop();
        end
    });
    u7.win = u8;

    local function text(p9, p10, p11, p12, p13, p14, p15) -- Line: 70
        -- upvalues: Kit (copy)
        return Kit.text({
            Text = "",
            Wrap = false,
            Name = p10,
            Font = p11,
            Size = p12,
            X = p14 or Enum.TextXAlignment.Center,
            Color = p13,
            Parent = p9,
            Z = p15
        });
    end;

    local u16 = new("Frame", {
        Name = "Panel",
        BorderSizePixel = 0,
        ZIndex = 7,
        BackgroundColor3 = C.Black,
        Parent = u8.Body
    }, { Kit.corner(UDim.new(0, 12)), Kit.stroke("Accent", 2, 0.15) });
    u7.chord = Kit.text({
        Name = "Chord",
        Text = "",
        Font = "Display",
        Size = 30,
        Z = 9,
        Wrap = false,
        X = Enum.TextXAlignment.Left or Enum.TextXAlignment.Center,
        Color = C.Cream,
        Parent = u16
    });
    u7.pop = new("UIScale", {
        Parent = u7.chord
    });
    u7.next = Kit.text({
        Name = "Next",
        Text = "",
        Font = "DisplayLight",
        Size = 19,
        Z = 9,
        Wrap = false,
        X = Enum.TextXAlignment.Center,
        Color = C.CreamDim,
        Parent = u16
    });
    u7.turn = Kit.text({
        Name = "Turn",
        Text = "",
        Font = "BodyBold",
        Size = 17,
        Z = 9,
        Wrap = false,
        X = Enum.TextXAlignment.Right or Enum.TextXAlignment.Center,
        Color = C.BrassBright,
        Parent = u16
    });
    local u17 = new("Frame", {
        Name = "BeatStrip",
        BorderSizePixel = 0,
        ZIndex = 8,
        BackgroundColor3 = C.Charcoal,
        Parent = u16
    }, { Kit.corner(Theme.Radius.Pill) });

    local function piece(p18, p19, p20, p21, p22, p23, p24) -- Line: 73
        -- upvalues: new (copy), Kit (copy)
        return new("Frame", {
            BorderSizePixel = 0,
            Name = p19,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromOffset(p20, p21),
            BackgroundColor3 = p22,
            ZIndex = p24,
            Parent = p18
        }, { Kit.corner(p23) });
    end;

    local function mark(p25, p26) -- Line: 77
        -- upvalues: Kit (copy), new (copy), u7 (copy)
        local u27 = Kit.corner();
        local u28 = new("UIStroke", {
            Thickness = 2,
            Transparency = 1
        });
        local u29 = new("Frame", {
            Name = "Mark",
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromOffset(8, 8),
            ZIndex = p26,
            Parent = p25
        }, { u27, u28 });

        return u29, function(p30) -- Line: 80
            -- upvalues: u7 (ref), u29 (copy), u27 (copy), u28 (copy)
            local v31 = u7.roles[p30];
            u29.Visible = v31 ~= nil;

            if v31 then
                u29.Rotation = p30 == "Root" and 45 or 0;
                local v32;

                if p30 == "Root" then
                    v32 = UDim.new(0, 2);
                else
                    v32 = UDim.new(1, 0);
                end;

                u27.CornerRadius = v32;
                u29.BackgroundColor3 = v31;
                u28.Color = v31;
                u29.BackgroundTransparency = p30 == "Tension" and 1 or 0;
                u28.Transparency = p30 == "Tension" and 0 or 1;
            end;
        end;
    end;

    for i = 1, 9 do
        u7.Ticks[i] = piece(u17, "Tick", 2, 5, C.CreamDim, UDim.new(0, 0), 9);
        local _ = i;
    end;

    for i = 1, 4 do
        u7.Cells[i] = new("Frame", {
            Name = "Cell",
            BorderSizePixel = 0,
            ZIndex = 9,
            Position = UDim2.new((i - 1) / 4, 1, 0, 2),
            Size = UDim2.new(0.25, -2, 1, -4),
            Parent = u17
        }, { Kit.corner(UDim.new(0, 3)) });
        local _ = i;
    end;

    for i = 1, 2 do
        u7.Changes[i] = piece(u17, "NextChange", 8, 8, C.BrassBright, UDim.new(0, 0), 10);
        u7.Changes[i].Rotation = 45;
        local _ = i;
    end;

    u7.now = piece(u17, "Now", 10, 10, C.Cream, UDim.new(1, 0), 11);
    u7.now.Position = UDim2.fromScale(0.125, 0.5);
    u7.nowScale = new("UIScale", {
        Parent = u7.now
    });
    local u33 = new("Frame", {
        Name = "Ribbon",
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        ZIndex = 8,
        Parent = u16
    });
    u33:SetAttribute("ClipIntended", true);

    for i, v in u2 do
        u7.Bars[i] = piece(u33, "Bar", 10, 6, C.Cream, UDim.new(0, 4), 8);
        u7.Bars[i].AnchorPoint = Vector2.new(0, 1);

        if v[1] >= 6 and v[1] < 7.966666666666667 then
            new("UIStroke", {
                Thickness = 2,
                Color = C.Cream,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Parent = u7.Bars[i]
            });
        end;
    end;

    u7.Oct = {};
    u7.octRow = new("Frame", {
        Name = "OctaveKeys",
        BackgroundTransparency = 1,
        ZIndex = 10,
        AnchorPoint = Vector2.new(1, 0),
        Size = UDim2.fromOffset(0, 20),
        AutomaticSize = Enum.AutomaticSize.X,
        Parent = u16
    }, { Kit.list(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Right) });

    for i, v in { -1, 1 } do
        local v34 = Kit.text({
            Text = "",
            Font = "BodyBold",
            Size = 13,
            Z = 10,
            Wrap = false,
            Name = v == 1 and "OctaveUp" or "OctaveDown",
            X = Enum.TextXAlignment.Center,
            Color = C.CreamDim,
            Parent = u7.octRow
        });
        local UDim2_fromOffset_ret = UDim2.fromOffset(0, 20);
        local X = Enum.AutomaticSize.X;
        v34.LayoutOrder = i;
        v34.Size = UDim2_fromOffset_ret;
        v34.AutomaticSize = X;
        v34.BackgroundTransparency = 0.1;
        v34.BackgroundColor3 = C.CharcoalLift;
        new("UICorner", {
            CornerRadius = UDim.new(1, 0),
            Parent = v34
        });
        Kit.pad(0, 9, 0, 9).Parent = v34;
        u7.Oct[v] = v34;
    end;

    for i = 1, 8 do
        local v35 = new("Frame", {
            BorderSizePixel = 0,
            ZIndex = 8,
            Name = "Key" .. i,
            BackgroundColor3 = C.CharcoalSoft,
            Parent = u16
        }, { Kit.corner(UDim.new(0, 9)) });
        local v36 = {
            Pad = v35,
            Edge = new("UIStroke", {
                Thickness = 2,
                Transparency = 0.35,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Parent = v35
            }),
            Top = new("Frame", {
                Name = "Top",
                BorderSizePixel = 0,
                ZIndex = 9,
                Size = UDim2.new(1, 0, 0, 5),
                Parent = v35
            }, { Kit.corner(UDim.new(0, 3)) }),
            Main = Kit.text({
                Name = "Degree",
                Text = "",
                Font = "Display",
                Size = 22,
                Z = 10,
                Wrap = false,
                X = Enum.TextXAlignment.Center,
                Color = C.Cream,
                Parent = v35
            }),
            Sub = Kit.text({
                Name = "Note",
                Text = "",
                Font = "Body",
                Size = 13,
                Z = 10,
                Wrap = false,
                X = Enum.TextXAlignment.Center,
                Color = C.CreamDim,
                Parent = v35
            })
        };
        local v37, v38 = mark(v35, 10);
        v36.Mark = v37;
        v36.SetMark = v38;
        v36.Cap = new("Frame", {
            Name = "KeyCap",
            BorderSizePixel = 0,
            ZIndex = 10,
            AnchorPoint = Vector2.new(0.5, 1),
            BackgroundColor3 = C.Cream,
            Parent = v35
        }, { Kit.corner(UDim.new(0, 7)) });
        v36.CapEdge = new("UIStroke", {
            Thickness = 2.5,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Parent = v36.Cap
        });
        v36.Key = Kit.text({
            Name = "Key",
            Text = "",
            Font = "MonoBold",
            Size = 20,
            Z = 11,
            Wrap = false,
            X = Enum.TextXAlignment.Center,
            Color = C.Black,
            Parent = v36.Cap
        });
        v36.Key.Size = UDim2.fromScale(1, 1);
        v36.Up = Kit.text({
            Name = "Octave",
            Text = "",
            Font = "BodyBold",
            Size = 12,
            Z = 11,
            Wrap = false,
            X = Enum.TextXAlignment.Left or Enum.TextXAlignment.Center,
            Color = C.BrassBright,
            Parent = v35
        });
        v36.Up.Text = "up";
        local Up = v36.Up;
        local Up2 = v36.Up;
        local UDim2_fromOffset_ret = UDim2.fromOffset(5, 6);
        local UDim2_new_ret = UDim2.new(1, -10, 0, 14);
        Up.Position = UDim2_fromOffset_ret;
        Up2.Size = UDim2_new_ret;
        v36.Up.Visible = false;
        u7.Keys[i] = v36;
        local _ = i;
    end;

    for i = 1, 4 do
        local v39 = new("Frame", {
            BackgroundTransparency = 1,
            ZIndex = 7,
            Name = "Line" .. i,
            Parent = u8.Body
        });
        local v40 = new("Frame", {
            Name = "Pic",
            BackgroundTransparency = 1,
            ZIndex = 8,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0, 0.5),
            Size = UDim2.fromOffset(40, 24),
            Parent = v39
        });
        local v41 = Kit.text({
            Name = "Words",
            Text = "",
            Font = "BodyMedium",
            Size = 18,
            Z = 8,
            Dim = UDim2.new(1, -50, 1, 0),
            Pos = UDim2.fromOffset(50, 0),
            Parent = v39
        });
        u7.Lines[i] = {
            Row = v39,
            Pic = v40,
            Words = v41
        };
        local _ = i;
    end;

    local v42 = piece(u7.Lines[1].Pic, "Key", 22, 22, C.CharcoalSoft, UDim.new(0, 5), 8);
    v42.Position = UDim2.fromScale(0.5, 0.5);
    u7.lineEdge = new("UIStroke", {
        Thickness = 2,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = v42
    });
    local v43 = piece(u7.Lines[2].Pic, "Chord", 40, 24, C.CharcoalLift, UDim.new(1, 0), 8);
    v43.Position = UDim2.fromScale(0.5, 0.5);
    u7.lineChord = Kit.text({
        Name = "Symbol",
        Text = "",
        Font = "Display",
        Size = 13,
        Z = 9,
        Wrap = false,
        X = Enum.TextXAlignment.Center,
        Color = C.Cream,
        Parent = v43
    });
    u7.lineChord.Size = UDim2.fromScale(1, 1);
    local v44, v45 = mark(u7.Lines[3].Pic, 8);
    u7.setRoot = v45;
    local v46, v47 = mark(u7.Lines[3].Pic, 8);
    u7.setTone = v47;
    local UDim2_fromScale_ret = UDim2.fromScale(0.25, 0.5);
    local UDim2_fromScale_ret2 = UDim2.fromScale(0.75, 0.5);
    v44.Position = UDim2_fromScale_ret;
    v46.Position = UDim2_fromScale_ret2;
    u7.Lines[2].Words.Text = "Keys follow the chord: no wrong notes!";
    u7.Lines[3].Words.Text = "Marked keys sound best.";
    local v48 = piece(u7.Lines[4].Pic, "Up", 34, 20, C.BrassBright, UDim.new(1, 0), 8);
    v48.Position = UDim2.fromScale(0.5, 0.5);
    local v49 = Kit.text({
        Name = "Word",
        Text = "",
        Font = "BodyBold",
        Size = 12,
        Z = 9,
        Wrap = false,
        X = Enum.TextXAlignment.Center,
        Color = C.Black,
        Parent = v48
    });
    local UDim2_fromScale_ret3 = UDim2.fromScale(1, 1);
    v49.Text = "up";
    v49.Size = UDim2_fromScale_ret3;

    function u8.OnLayout(p50, p51) -- Line: 185
        -- upvalues: Kit (copy), u6 (copy), u7 (copy), u16 (copy), u17 (copy), u33 (copy), u2 (ref)
        local v52 = Kit.Base.Y < 520;
        local v53 = not v52 and p50 < 520;
        local v54 = u6.Input:DeviceKind();
        u7.Lines[1].Words.Text = v54 == "Gamepad" and "Make up your solo on eight buttons." or "Make up your solo on eight keys.";
        local v55 = u6.Input:KeyLabel("Octave", 1);
        local v56 = u6.Input:KeyLabel("Octave", 2);

        if v54 == "Touch" then
            v55 = "Octave up";
            v56 = "Octave down";
        end;

        u7.octShown = v55 ~= "" and true or v56 ~= "";
        local v57;

        if v54 == "Touch" then
            v57 = v55;
        else
            v57 = v55 .. ": up";
        end;

        u7.Oct[1].Text = v57;
        local v58;

        if v54 == "Touch" then
            v58 = v56;
        else
            v58 = v56 .. ": down";
        end;

        u7.Oct[-1].Text = v58;
        local v59 = u7.Oct[-1];
        u7.Oct[1].Visible = v55 ~= "";
        v59.Visible = v56 ~= "";
        local State = u6.State;
        local v60;

        if State == nil or State.HasPass == nil then
            v60 = false;
        else
            v60 = State.HasPass("ImprovPass") == true;
        end;

        u7.Lines[4].Words.Text = not u7.octShown and v60 and "Octave keys: pick them in Settings, Controls." or (not u7.octShown and "With the pass, hold an octave key to play an octave up or down." or (v54 == "Touch" and "Hold Octave up or Octave down for another octave." or string.format("Hold %s for an octave up, %s for down.", v55, v56)));
        local v61 = #u7.Lines;
        local v62;

        if v52 then
            v62 = math.floor(p50 * 0.64);
        else
            v62 = p50;
        end;

        local v63 = not v52 and 28 or math.floor((p51 - (v61 - 1) * 6) / v61);

        if not v52 then
            p51 = p51 - 14 - (v61 * v63 + (v61 - 1) * 6);
        end;

        local v64 = not v52 and 14 or v62 + 18;
        local v65 = v52 and 0 or p51 + 14;
        u16.Size = UDim2.fromOffset(v62, p51);

        for i, v in u7.Lines do
            local Row = v.Row;
            local Row2 = v.Row;
            local UDim2_fromOffset_ret = UDim2.fromOffset(v64, v65 + (i - 1) * (v63 + 6));
            local UDim2_fromOffset_ret2 = UDim2.fromOffset(p50 - v64, v63);
            Row.Position = UDim2_fromOffset_ret;
            Row2.Size = UDim2_fromOffset_ret2;
        end;

        local v66 = v62 < 480;
        local chord = u7.chord;
        local chord2 = u7.chord;
        local UDim2_fromOffset_ret = UDim2.fromOffset(14, 6);
        local UDim2_fromOffset_ret2 = UDim2.fromOffset(120, 36);
        chord.Position = UDim2_fromOffset_ret;
        chord2.Size = UDim2_fromOffset_ret2;
        local turn = u7.turn;
        local turn2 = u7.turn;
        local UDim2_fromOffset_ret3 = UDim2.fromOffset(v62 - 204, v66 and 4 or 6);
        local UDim2_fromOffset_ret4 = UDim2.fromOffset(190, v66 and 20 or 36);
        turn.Position = UDim2_fromOffset_ret3;
        turn2.Size = UDim2_fromOffset_ret4;
        local next = u7.next;
        local next2 = u7.next;
        local v67;

        if v66 then
            v67 = v62 - 204;
        else
            v67 = v62 / 2 - 95;
        end;

        local UDim2_fromOffset_ret5 = UDim2.fromOffset(v67, v66 and 24 or 6);
        local Size = u7.turn.Size;
        next.Position = UDim2_fromOffset_ret5;
        next2.Size = Size;
        local v68;

        if v66 then
            v68 = Enum.TextXAlignment.Right;
        else
            v68 = Enum.TextXAlignment.Center;
        end;

        u7.next.TextXAlignment = v68;
        Kit.minText(u7.next, v66 and 16 or 19);
        Kit.minText(u7.turn, v66 and 16 or 17);
        local UDim2_fromOffset_ret6 = UDim2.fromOffset(14, 48);
        local UDim2_fromOffset_ret7 = UDim2.fromOffset(v62 - 28, 10);
        u17.Position = UDim2_fromOffset_ret6;
        u17.Size = UDim2_fromOffset_ret7;
        u7.octRow.Position = UDim2.fromOffset(v62 - 14, 62);
        u7.octRow.Visible = u7.octShown;
        local v69 = v53 and 4 or 8;
        local v70 = v52 and v54 == "Touch" and 18 or 0;
        local math_floor_ret = math.floor((v62 - 20 - (v69 - 1) * 6 - v70) / v69);
        local math_max_ret = math.max(12, Kit.MinText);
        local v71 = 0;
        local v72 = v53 and 2 or 1;

        for i, v in u7.Keys do
            v.Word = u6.Input:KeyLabel("Improv", i);
            local v73 = utf8.len(v.Word) or 0;
            v71 = math.max(v71, v73);
        end;

        local v74;

        if v71 > 0 then
            v74 = v71 * 0.6 * math_max_ret <= math_floor_ret - 12;
        else
            v74 = false;
        end;

        local v75;

        if v53 then
            v75 = v74 and 92 or 66;
        else
            v75 = v74 and 100 or 84;
        end;

        local v76 = p51 - 10 - v72 * v75 - (v72 - 1) * 6;
        u7.mainY = v74 and 0.22 or 0.34;

        for i, v in u7.Keys do
            local v77;

            if v53 then
                v77 = (i - 1) % 4;
            else
                v77 = i - 1;
            end;

            v.X = 10 + v77 * (math_floor_ret + 6) + (i <= 4 and 0 or v70);
            local Pad = v.Pad;
            local Pad2 = v.Pad;
            local UDim2_fromOffset_ret8 = UDim2.fromOffset(v.X, v76 + (v53 and i > 4 and 0 or v72 - 1) * (v75 + 6));
            local UDim2_fromOffset_ret9 = UDim2.fromOffset(math_floor_ret, v75);
            Pad.Position = UDim2_fromOffset_ret8;
            Pad2.Size = UDim2_fromOffset_ret9;
            local Main = v.Main;
            local Main2 = v.Main;
            local UDim2_new_ret = UDim2.new(0, 0, u7.mainY, -10);
            local UDim2_new_ret2 = UDim2.new(1, 0, 0, 24);
            Main.Position = UDim2_new_ret;
            Main2.Size = UDim2_new_ret2;
            local Sub = v.Sub;
            local Sub2 = v.Sub;
            local UDim2_new_ret3 = UDim2.new(0, 0, v74 and 0.41 or 0.61, -7);
            local UDim2_new_ret4 = UDim2.new(1, 0, 0, 18);
            Sub.Position = UDim2_new_ret3;
            Sub2.Size = UDim2_new_ret4;
            v.Mark.Position = UDim2.new(0.5, 0, v74 and 0.575 or 0.84, 2);
            v.Cap.Visible = v74;
            local Cap = v.Cap;
            local Cap2 = v.Cap;
            local UDim2_new_ret5 = UDim2.new(0.5, 0, 1, -6);
            local UDim2_new_ret6 = UDim2.new(1, -8, 0, (math.floor(v75 * 0.26)));
            Cap.Position = UDim2_new_ret5;
            Cap2.Size = UDim2_new_ret6;
            v.Key.Text = v.Word;
            local minText = Kit.minText;
            local Key = v.Key;
            local v78 = utf8.len(v.Word) or 1;
            local v79 = (math_floor_ret - 12) / (math.max(1, v78) * 0.6);
            local math_floor_ret2 = math.floor(v79);
            minText(Key, (math.clamp(math_floor_ret2, math_max_ret, 20)));
            v.On = nil;
        end;

        u7.octUp = nil;
        u7.ribH = math.max(20, v76 - 6 - 62);
        local UDim2_fromOffset_ret8 = UDim2.fromOffset(0, 62);
        local UDim2_fromOffset_ret9 = UDim2.fromOffset(v62, u7.ribH);
        u33.Position = UDim2_fromOffset_ret8;
        u33.Size = UDim2_fromOffset_ret9;
        local v80 = {};
        local v81;

        if v53 then
            v81 = math.floor(math_floor_ret / 2) - 8;
        else
            v81 = math_floor_ret - 12;
        end;

        u7.barX = v80;
        u7.barW = v81;

        for i, v in u2 do
            local v82 = u7.Keys[v[2]];
            local barX = u7.barX;
            local v83;

            if v53 then
                if v[2] <= 4 then
                    v83 = v82.X + 4;
                else
                    v83 = v82.X + math.floor(math_floor_ret / 2) + 4;
                end;
            else
                v83 = v82.X + 6;
            end;

            barX[i] = v83;
        end;
    end;

    u8.Relayout();

    local function draw(p84, p85) -- Line: 270
        -- upvalues: u3 (ref), u7 (copy), C (copy), u2 (ref)
        local v86 = u3[p84 < 8 and 1 or 2];

        if u7.shown ~= v86 then
            u7.shown = v86;
            local lineChord = u7.lineChord;
            local Symbol = v86.Symbol;
            u7.chord.Text = v86.Symbol;
            lineChord.Text = Symbol;

            for i, v in u7.Keys do
                local v87 = v86.Roles[i];
                local v88 = u7.roles[v87];
                local Sub = v.Sub;
                local v89 = v86.Names[i];
                v.Main.Text = v86.Degrees[i];
                Sub.Text = v89;
                v.SetMark(v87);
                local v90;

                if v88 then
                    v90 = C.CharcoalSoft:Lerp(v88, v87 == "Root" and 0.2 or 0.13);
                else
                    v90 = C.CharcoalSoft;
                end;

                v.Rest = v90;
                v.On = nil;
            end;
        end;

        local next = u7.next;
        local string_format = string.format;
        local Next = v86.Next;
        local math_ceil_ret = math.ceil(v86.To - p84);
        next.Text = string_format("next  %s  in %d", Next, (math.max(1, math_ceil_ret)));
        local math_ceil_ret2 = math.ceil((16 - p84) / 4);
        local math_max_ret = math.max(1, math_ceil_ret2);
        u7.turn.Text = string.format("Your turn: %d bar%s", math_max_ret, math_max_ret == 1 and "" or "s");
        local v91 = p85 and 1 or math.clamp((p84 - v86.From) * 0.5 / 0.18, 0, 1);

        if v91 < 1 or u7.fading then
            u7.fading = v91 < 1;
            local v92 = (1 - v91) ^ 3;
            u7.chord.TextTransparency = v92;
            u7.pop.Scale = (1 - v91) ^ 2 * 0.1 + 1;

            for _, v in u7.Keys do
                local Sub = v.Sub;
                v.Main.TextTransparency = v92;
                Sub.TextTransparency = v92;
                v.Main.Position = UDim2.new(0, 0, u7.mainY, v92 * 6 + -10);
            end;
        end;

        table.clear(u7.lit);

        for i, v in u2 do
            local v93 = (p84 - v[1]) % 16;

            if v93 < v[3] then
                u7.lit[v[2]] = true;
            end;

            local v94 = math.min(1, v93 * 0.5 / 1.6) * u7.ribH;
            local v95 = math.max(0, (v93 - v[3]) * 0.5 / 1.6) * u7.ribH;
            local v96 = u7.Bars[i];
            v96.Visible = not p85 and v95 < u7.ribH;

            if v96.Visible then
                v96.Position = UDim2.new(0, u7.barX[i], 1, -v95);
                v96.Size = UDim2.fromOffset(u7.barW, (math.max(6, v94 - v95)));
                v96.BackgroundTransparency = math.min(0.9, v95 / u7.ribH);
            end;
        end;

        for i, v in u7.Keys do
            local v97 = u7.lit[i] == true;

            if v.On ~= v97 then
                v.On = v97;
                local v98 = u7.colors[i];
                local Pad = v.Pad;
                local v99;

                if v97 then
                    v99 = v98:Lerp(C.Black, 0.35);
                else
                    v99 = v.Rest;
                end;

                Pad.BackgroundColor3 = v99;
                v.Edge.Transparency = v97 and 0 or 0.35;
                local v100;

                if v97 then
                    v100 = C.Black;
                else
                    v100 = C.Cream;
                end;

                v.Main.TextColor3 = v100;
                local Cap = v.Cap;
                local v101;

                if v97 then
                    v101 = v98:Lerp(C.Cream, 0.4);
                else
                    v101 = C.Cream;
                end;

                Cap.BackgroundColor3 = v101;
                v.Cap.Position = UDim2.new(0.5, 0, 1, v97 and -3 or -6);
            end;
        end;

        local v102;

        if p84 >= 6 then
            v102 = p84 < 7.966666666666667;
        else
            v102 = false;
        end;

        if u7.octUp ~= v102 then
            u7.octUp = v102;
            local v103;

            if v102 then
                v103 = C.BrassBright;
            else
                v103 = C.CharcoalLift;
            end;

            u7.Oct[1].BackgroundColor3 = v103;
            local v104;

            if v102 then
                v104 = C.Black;
            else
                v104 = C.CreamDim;
            end;

            u7.Oct[1].TextColor3 = v104;

            for _, v in u7.Keys do
                v.Up.Visible = v102;
            end;
        end;

        for i, v in u7.Cells do
            v.Visible = p85;
            local v105;

            if i - 1 == math.floor(p84) % 4 then
                v105 = C.BrassBright;
            elseif i == 1 then
                v105 = C.CharcoalSoft:Lerp(C.Brass, 0.35);
            else
                v105 = C.CharcoalLift;
            end;

            v.BackgroundColor3 = v105;
        end;

        local math_ceil_ret3 = math.ceil(p84 - 1);

        for i, v in u7.Ticks do
            local v106 = math_ceil_ret3 + i - 1;
            local v107 = (v106 - p84) / 8 + 0.125;
            local v108 = v106 % 4 == 0;
            v.Visible = not p85 and v107 <= 1;
            v.Position = UDim2.fromScale(v107, 0.5);
            local v109;

            if v108 then
                v109 = UDim2.fromOffset(3, 10);
            else
                v109 = UDim2.fromOffset(2, 5);
            end;

            v.Size = v109;
            local v110;

            if v108 then
                v110 = C.Brass;
            else
                v110 = C.CreamDim;
            end;

            v.BackgroundColor3 = v110;
            v.BackgroundTransparency = v106 < p84 and 0.6 or 0.1;
        end;

        for i, v in u7.Changes do
            local v111 = (i * 8 - p84) / 8 + 0.125;
            local v112 = not p85;

            if v112 then
                if p84 < i * 8 then
                    v112 = v111 <= 1;
                else
                    v112 = false;
                end;
            end;

            v.Visible = v112;
            v.Position = UDim2.fromScale(v111, 0.5);
        end;

        u7.now.Visible = not p85;
        local v113 = (1 - math.clamp(p84 % 1 / 0.35, 0, 1)) ^ 2;
        u7.nowScale.Scale = (p84 % 4 < 1 and 0.5 or 0.25) * v113 + 1;
    end;

    function u7.start() -- Line: 368
        -- upvalues: u7 (copy), u5 (copy), u8 (copy), u6 (copy), Theme (copy), u2 (ref), RunService (ref), draw (copy), Kit (copy)
        if u7.conn or not table.find(u5.Stack, u8) then
            return;
        end;

        local ColorBlind = u6.Settings.Get().ColorBlind;
        u7.colors = Theme.LaneColors(ColorBlind, 8);
        u7.roles = Theme.RoleColors[ColorBlind] or Theme.RoleColors.Off;

        for i, v in u7.Keys do
            local Top = v.Top;
            local CapEdge = v.CapEdge;
            local v114 = u7.colors[i];
            local v115 = u7.colors[i];
            v.Edge.Color = u7.colors[i];
            Top.BackgroundColor3 = v114;
            CapEdge.Color = v115;
        end;

        for i, v in u2 do
            u7.Bars[i].BackgroundColor3 = u7.colors[v[2]];
        end;

        u7.lineEdge.Color = u7.colors[1];
        u7.setRoot("Root");
        u7.setTone("Chord");
        u7.shown = nil;
        u7.octUp = nil;

        if u7.api and u7.api.cover then
            u7.api.cover(true);
        end;

        local os_clock_ret = os.clock();
        local u116 = RunService:IsStudio();

        local function step() -- Line: 390
            -- upvalues: u116 (copy), u8 (ref), draw (ref), os_clock_ret (copy), Kit (ref)
            local v117 = u116 and u8.Frame:GetAttribute("DevBeat");
            draw((v117 or (os.clock() - os_clock_ret) / 0.5) % 16, Kit.Reduced());
        end;

        if u116 then
            u116 = u8.Frame:GetAttribute("DevBeat");
        end;

        draw((u116 or (os.clock() - os_clock_ret) / 0.5) % 16, Kit.Reduced());
        u7.conn = RunService.Heartbeat:Connect(step);
    end;

    function u7.stop() -- Line: 397
        -- upvalues: u7 (copy)
        if not u7.conn then
            return;
        end;

        u7.conn:Disconnect();
        u7.conn = nil;

        if u7.api and u7.api.cover then
            u7.api.cover(false);
        end;
    end;

    u6.Input.DeviceChanged:Connect(function() -- Line: 407
        -- upvalues: u7 (copy), u8 (copy)
        if u7.conn then
            u8.Relayout();
        end;
    end);

    if RunService:IsStudio() and u5.Screens.ImprovPreview == nil then
        u5.Screens.ImprovPreview = u1;
    end;

    return u7;
end;

function u1.Open(p118, p119, p120) -- Line: 418
    -- upvalues: u4 (ref), build (copy)
    u4 = u4 or build(p118, p119);
    local win = u4.win;

    if win.Frame.Visible and not table.find(p118.Stack, win) then
        win.Frame.Visible = false;
    end;

    u4.api = p120;
    win.Open();
end;

function u1.IsOpen() -- Line: 429
    -- upvalues: u4 (ref)
    local v121;

    if u4 == nil then
        v121 = false;
    else
        v121 = u4.conn ~= nil;
    end;

    return v121;
end;

function u1.Close() -- Line: 433
    -- upvalues: u1 (copy), u4 (ref)
    if u1.IsOpen() then
        u4.win.Close(true);
    end;
end;

function u1.DevState() -- Line: 439
    -- upvalues: u4 (ref), u1 (copy)
    local v122 = {};

    for i, v in u4 and u4.Lines or {} do
        v122[i] = v.Words.Text;
    end;

    local v123 = {
        Made = u4 ~= nil,
        Open = u1.IsOpen()
    };
    v123.Chord = u4 and u4.shown and u4.shown.Symbol;
    v123.Caps = u4 and u4.Keys[1].Cap.Visible;
    local v124 = u4 and tostring(u4.Keys[1].Pad.Size);
    v123.Key = v124;
    v123.Ribbon = u4 and u4.ribH;
    v123.Octave = u4 and u4.octUp == true;
    v123.OctaveKeys = u4 and (u4.octShown and { u4.Oct[-1].Text, u4.Oct[1].Text }) or nil;
    v123.Lines = v122;

    return v123;
end;

return u1;