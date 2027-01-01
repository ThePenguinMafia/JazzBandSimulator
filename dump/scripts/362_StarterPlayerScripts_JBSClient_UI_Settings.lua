-- Decompiled with Potassium's decompiler.

local UserInputService = game:GetService("UserInputService");
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Config = require(Shared.Config);
local Input = require(script.Parent.Parent.Gameplay.Input);
local PadListen = require(script.Parent.PadListen);
local Community = require(script.Parent.Parent.Core.Community);
local u1 = {};
local u2 = { { "Master", "Master volume" }, { "Band", "The band" }, { "Mine", "My instrument" }, { "Crowd", "Crowd" }, { "UI", "Menu sounds" } };
local u3 = {
    Lanes = { "D", "F", "J", "K" },
    Improv = { "A", "S", "D", "F", "J", "K", "L", "Semicolon" },
    Octave = table.clone(Config.Improv.OctaveKeys)
};
local u4 = {
    Escape = true,
    Tab = true,
    Slash = true,
    Return = true,
    Backspace = true,
    Unknown = true,
    F9 = true,
    F11 = true,
    F12 = true,
    LeftSuper = true,
    RightSuper = true
};
local u5 = {
    Return = true
};
local u6 = { "Octave up (hold)", "Octave down (hold)" };
local u7 = {
    Semicolon = ";",
    Comma = ",",
    Period = ".",
    Quote = "\'",
    LeftBracket = "[",
    RightBracket = "]",
    Minus = "-",
    Equals = "=",
    BackSlash = "\\",
    Space = "Space",
    LeftShift = "L Shift",
    RightShift = "R Shift",
    LeftControl = "L Ctrl",
    RightControl = "R Ctrl",
    LeftAlt = "L Alt",
    RightAlt = "R Alt",
    Return = "Enter"
};
local u8 = {
    Keyboard = "keyboard & mouse",
    Gamepad = "controller",
    Touch = "touch screen"
};

local function keyLabel(p9) -- Line: 44
    -- upvalues: u7 (copy), Input (copy)
    if u7[p9] then
        return u7[p9];
    end;

    local string_match_ret = string.match(p9, "^Keypad(%w+)$");

    if string_match_ret then
        return "Num " .. string_match_ret;
    end;

    local v10 = Input.KeyboardLabel(p9);

    if v10 == p9 then
        return ({
            Zero = "0",
            One = "1",
            Two = "2",
            Three = "3",
            Four = "4",
            Five = "5",
            Six = "6",
            Seven = "7",
            Eight = "8",
            Nine = "9"
        })[p9] or p9;
    end;

    return v10;
end;

local function pct(p11) -- Line: 61
    return string.format("%d%%", (math.floor(p11 * 100 + 0.5)));
end;

function u1.Start(u12, u13) -- Line: 65
    -- upvalues: u1 (copy), u2 (copy), Config (copy), Community (copy), pct (copy), Input (copy), u8 (copy), u6 (copy), u3 (copy), PadListen (copy), UserInputService (copy), u4 (copy), u5 (copy), keyLabel (copy)
    local Kit = u12.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local Settings = u13.Settings;
    local u14 = {
        Setters = {}
    };
    local LaneLooks = require(game:GetService("ReplicatedStorage").JBS.Shared.LaneLooks);

    local function wornLane() -- Line: 73
        -- upvalues: u13 (copy)
        local v15 = u13.State and u13.State.Profile;

        return v15 and v15.Equipped and v15.Equipped.Lane;
    end;

    local u16 = nil;
    u16 = u12.Window({
        Name = "Settings",
        Title = "Settings",
        Subtitle = "Changes save automatically.",
        MaxSize = Vector2.new(980, 680),
        Tabs = { {
                Id = "Audio",
                Text = "Audio"
            }, {
                Id = "Play",
                Text = "Gameplay"
            }, {
                Id = "Controls",
                Text = "Controls"
            }, {
                Id = "Display",
                Text = "Display"
            } },

        OnTab = function(p17) -- Line: 84, Name: OnTab
            -- upvalues: u14 (copy), u1 (ref)
            if u14.capture then
                u1.StopCapture();
            end;

            for i, v in u14.Pages do
                v.Visible = i == p17;
            end;
        end,

        OnOpen = function(p18) -- Line: 92, Name: OnOpen
            -- upvalues: u1 (ref), u16 (ref)
            u1.Sync();
            u16.SetTab(p18 and p18.Tab or (u16.Tab or "Audio"));
        end,

        OnClose = function() -- Line: 96, Name: OnClose
            -- upvalues: u1 (ref), Settings (copy)
            u1.StopCapture();
            Settings.Flush();
        end
    });
    u14.Pages = {};

    for _, v in { "Audio", "Play", "Controls", "Display" } do
        local v19 = Kit.scroll({
            Kind = "List",
            Name = v,
            Parent = u16.Body
        });
        v19.ZIndex = 7;
        v19.Visible = false;
        Kit.pad(4, 14, 16, 4).Parent = v19;
        Kit.list(Enum.FillDirection.Vertical, 10).Parent = v19;
        u14.Pages[v] = v19;
    end;

    local function heading(p20, p21, p22) -- Line: 110
        -- upvalues: Kit (copy)
        return Kit.text({
            Font = "Display",
            Size = 17,
            Color = "Accent",
            Z = 7,
            Text = string.upper(p21),
            Dim = UDim2.new(1, 0, 0, 26),
            Order = p22,
            Parent = p20
        });
    end;

    local function place(p23, p24, p25) -- Line: 116
        p23.LayoutOrder = p25;
        p23.Parent = p24;

        for _, descendant in p23:GetDescendants() do
            if descendant:IsA("GuiObject") then
                descendant.ZIndex = math.max(descendant.ZIndex, 8);
            end;
        end;

        return p23;
    end;

    local Audio = u14.Pages.Audio;
    heading(Audio, "Volume", 1);

    local function hint(p26, p27, p28) -- Line: 113
        -- upvalues: Kit (copy)
        return Kit.text({
            Size = 14,
            Color = "TextDim",
            Z = 7,
            Text = p27,
            Dim = UDim2.new(1, 0, 0, 0),
            Auto = Enum.AutomaticSize.Y,
            Order = p28,
            Parent = p26
        });
    end;

    local function sliderRow(p29, u30, p31, p32, p33, p34, p35, p36) -- Line: 135
        -- upvalues: Settings (copy), Kit (copy), place (copy), u14 (copy)
        local v37 = Settings.Ranges and Settings.Ranges[u30];
        local u38;

        if v37 then
            u38 = v37[3];
        else
            u38 = Settings.Defaults and (Settings.Defaults[u30] or 1) or 1;
        end;

        local v40, u41 = Kit.slider({
            Name = "Slider_" .. u30,
            Label = p31,
            Min = p32,
            Max = p33,
            Step = p34,
            Value = Settings.Get()[u30] or u38,
            Default = u38,
            Format = p35,

            OnChanged = function(p39) -- Line: 138, Name: OnChanged
                -- upvalues: Settings (ref), u30 (copy)
                Settings.Set({
                    [u30] = p39
                });
            end
        });
        place(v40, p29, p36);

        u14.Setters[u30] = function(p42) -- Line: 142
            -- upvalues: u41 (copy), u30 (copy), u38 (copy)
            u41(p42[u30] or u38);
        end;
    end;

    local function choiceRow(p43, u44, p45, p46, p47, u48) -- Line: 146
        -- upvalues: Kit (copy), Settings (copy), place (copy), u14 (copy)
        local v50, u51 = Kit.segmented({
            Label = p45,
            Options = p46,
            Value = Settings.Get()[u44],

            OnChanged = function(p49) -- Line: 147, Name: OnChanged
                -- upvalues: u48 (copy), Settings (ref), u44 (copy)
                if u48 then
                    u48(p49);

                    return;
                end;

                Settings.Set({
                    [u44] = p49
                });
            end
        });
        place(v50, p43, p47);

        u14.Setters[u44] = function(p52) -- Line: 155
            -- upvalues: u51 (copy), u44 (copy)
            u51(p52[u44]);
        end;

        return v50, u51;
    end;

    local function toggleRow(p53, u54, p55, p56, p57) -- Line: 126
        -- upvalues: Kit (copy), Settings (copy), place (copy), u14 (copy)
        local v59, u60 = Kit.toggle({
            Name = "Toggle_" .. u54,
            Label = p55,
            Hint = p56,
            Value = Settings.Get()[u54],

            OnChanged = function(p58) -- Line: 127, Name: OnChanged
                -- upvalues: Settings (ref), u54 (copy)
                Settings.Set({
                    [u54] = p58
                });
            end
        });
        place(v59, p53, p57);

        u14.Setters[u54] = function(p61) -- Line: 131
            -- upvalues: u60 (copy), u54 (copy)
            u60(p61[u54]);
        end;
    end;

    for i, v in u2 do
        local u62 = v[1];
        local u63 = Config.Audio.DefaultVolumes[u62] or 1;
        local v65, u66 = Kit.slider({
            Min = 0,
            Max = 1,
            Step = 0.05,
            Name = "Slider_Vol" .. u62,
            Label = v[2],
            Value = Settings.Get().Volumes[u62] or u63,
            Default = u63,

            OnChanged = function(p64) -- Line: 167, Name: OnChanged
                -- upvalues: Settings (copy), u62 (copy)
                Settings.Set({
                    Volumes = {
                        [u62] = p64
                    }
                });
            end
        });
        place(v65, Audio, 1 + i);

        u14.Setters["Vol" .. u62] = function(p67) -- Line: 171
            -- upvalues: u66 (copy), u62 (copy), u63 (copy)
            u66(p67.Volumes[u62] or u63);
        end;
    end;

    hint(Audio, "The band and My instrument start at 50%. Turn either up to 100% to make it louder.", #u2 + 1 + 1);
    place(Kit.button({
        Name = "ResetVolumes",
        Text = "Reset volumes",
        Style = "Ghost",
        TextSize = 15,
        Size = UDim2.fromOffset(220, 52),

        OnClick = function() -- Line: 178, Name: OnClick
            -- upvalues: Settings (copy), Config (ref), u1 (ref), u12 (copy)
            Settings.Set({
                Volumes = table.clone(Config.Audio.DefaultVolumes)
            });
            u1.Sync();
            u12.Toast("Volumes reset.", "Info");
        end
    }), Audio, #u2 + 1 + 2);
    heading(Audio, "Community", #u2 + 1 + 3);
    hint(Audio, "Join our Roblox community for news, updates and new songs.", #u2 + 1 + 4);
    place(Kit.button({
        Name = "JoinCommunity",
        Text = "Join our community",
        Style = "Gold",
        TextSize = 16,
        Size = UDim2.fromOffset(260, 52),

        OnClick = function() -- Line: 186, Name: OnClick
            -- upvalues: Community (ref), u12 (copy)
            local v68, v69 = Community.Words(Community.Prompt());

            if v68 then
                u12.Toast(v68, v69);
            end;
        end
    }), Audio, #u2 + 1 + 5);
    local Play = u14.Pages.Play;
    heading(Play, "Notes", 1);
    hint(Play, "Your difficulty is picked at the top of Join the Band.", 2);
    local v70 = Settings.Ranges and Settings.Ranges.NoteSpeed or { 0.5, 7.5, Config.DefaultNoteSpeed };
    sliderRow(Play, "NoteSpeed", "Note speed", v70[1], v70[2], 0.1, function(p71) -- Line: 205
        return string.format("%.1fx", p71);
    end, 4);
    local v72 = Settings.Ranges and (Settings.Ranges.NoteSize or { 0.1, 2.5, 1 }) or { 0.1, 2.5, 1 };
    sliderRow(Play, "NoteSize", "Note size", v72[1], v72[2], 0.05, pct, 5);
    hint(Play, "How big the notes and the shapes they land on are. They never get wider than their lane. On a phone they fill the lane sooner.", 6);
    toggleRow(Play, "ReverseNotes", "Reverse notes", "Notes rise from the bottom to a hit line at the top.", 7);
    heading(Play, "Mistakes", 9);

    local function id(p73) -- Line: 222
        return p73.Mistakes == false and "Off" or "On";
    end;

    local v75, u76 = Kit.segmented({
        Name = "Mistakes",
        Options = { {
                Id = "On",
                Text = "On"
            }, {
                Id = "Off",
                Text = "Off"
            } },
        Value = Settings.Get().Mistakes == false and "Off" or "On",

        OnChanged = function(p74) -- Line: 225, Name: OnChanged
            -- upvalues: Settings (copy)
            Settings.Set({
                Mistakes = p74 == "On"
            });
        end
    });
    place(v75, Play, 10);

    function u14.Setters.Mistakes(p77) -- Line: 229
        -- upvalues: u76 (copy)
        u76(p77.Mistakes == false and "Off" or "On");
    end;

    hint(Play, "Off: you hear no mistakes, yours or anyone else\'s.", 11);
    heading(Play, "Musicians", 12);
    toggleRow(Play, "HeadBob", "Head bobbing", "Musicians nod and bob to the beat, and your view sways with it while you play. Off: heads, bodies and your view keep still.", 13);
    heading(Play, "Timing", 20);
    hint(Play, "Sound and picture reach every device a little late. Set your timing, and your hits count when you feel the beat.", 21);

    local function pairRow(p78, p79, u80, p81, u82, p83) -- Line: 244
        -- upvalues: Kit (copy), new (copy), place (copy), Play (copy)
        local u84 = Kit.list(Enum.FillDirection.Horizontal, 14, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center);
        local u85 = new("Frame", {
            BackgroundTransparency = 1,
            ZIndex = 8,
            Name = p78,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y
        }, { u84 });
        u80.LayoutOrder = p83 and 2 or 1;
        p81.LayoutOrder = p83 and 1 or 2;
        u80.Size = UDim2.new(1, -(u82 + 20), 0, 0);
        u80.Parent = u85;
        p81.Parent = u85;
        local u86 = false;

        local function fit() -- Line: 251
            -- upvalues: u85 (copy), u86 (ref), u80 (copy), u82 (copy), u84 (copy)
            local X = u85.AbsoluteSize.X;

            if X < 2 or X < 480 == u86 then
                return;
            end;

            u86 = X < 480;
            u80.Size = UDim2.new(1, u86 and 0 or -(u82 + 20), 0, 0);
            local v87;

            if u86 then
                v87 = Enum.FillDirection.Vertical;
            else
                v87 = Enum.FillDirection.Horizontal;
            end;

            u84.FillDirection = v87;
            u84.Padding = UDim.new(0, u86 and 6 or 14);
        end;

        u85:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit);
        task.defer(fit);
        place(u85, Play, p79);

        return u85;
    end;

    local function ms(p88) -- Line: 266
        return p88 == 0 and "0 ms" or string.format("%+d ms", p88);
    end;

    u14.timingLine = Kit.text({
        Name = "Now",
        Text = "",
        Size = 15,
        Color = "TextDim",
        Z = 9,
        Dim = UDim2.new(1, 0, 0, 0),
        Auto = Enum.AutomaticSize.Y
    });
    pairRow("TimingTest", 22, u14.timingLine, Kit.button({
        Name = "SetTiming",
        Text = "Set my timing",
        Style = "Gold",
        TextSize = 16,
        Z = 9,
        Size = UDim2.fromOffset(250, 52),

        OnClick = function() -- Line: 270, Name: OnClick
            -- upvalues: u1 (ref)
            u1.Calibrate();
        end
    }), 250, true);
    u14.songLine = Kit.text({
        Name = "FromHits",
        Text = "",
        Size = 15,
        Color = "Text",
        Z = 9,
        Dim = UDim2.new(1, 0, 0, 0),
        Auto = Enum.AutomaticSize.Y
    });
    u14.songUse = Kit.button({
        Name = "UseHits",
        Text = "Use it",
        Style = "Secondary",
        TextSize = 16,
        Z = 9,
        Size = UDim2.fromOffset(150, 52),

        OnClick = function() -- Line: 274, Name: OnClick
            -- upvalues: Input (ref), u1 (ref), Settings (copy), u12 (copy), u8 (ref)
            local v89 = Input.DeviceKind();
            local v90 = u1.HitTiming(v89);

            if v90 then
                Settings.SetTimingFor(v89, v90.Judge);
                u1.Sync();
                local Judge = v90.Judge;
                u12.Toast(string.format("Timing for %s set to %s.", u8[v89] or "this device", Judge == 0 and "0 ms" or string.format("%+d ms", Judge)), "Success");
            end;
        end
    });
    u14.songRow = pairRow("TimingFromHits", 23, u14.songLine, u14.songUse, 150);

    local function timingSlider(p91, p92, p93, p94) -- Line: 284
        -- upvalues: Kit (copy), ms (copy), place (copy), Play (copy)
        local v95, v96 = Kit.slider({
            Min = -300,
            Max = 300,
            Step = 1,
            Nudge = 5,
            Value = 0,
            Default = 0,
            Name = p91,
            Label = p92,
            Format = ms,
            OnChanged = p94
        });
        place(v95, Play, p93);

        return v95:FindFirstChild("Title", true), v96;
    end;

    local u98, u99 = timingSlider("Slider_HitTiming", "Hit timing", 24, function(p97) -- Line: 290
        -- upvalues: Settings (copy), Input (ref)
        Settings.SetTimingFor(Input.DeviceKind(), p97);
    end);
    hint(Play, "Your hits say LATE? Move it right. EARLY? Move it left.", 25);
    local u101, u102 = timingSlider("Slider_NotePosition", "Note position", 26, function(p100) -- Line: 294
        -- upvalues: Settings (copy), Input (ref)
        Settings.SetTimingFor(Input.DeviceKind(), nil, p100);
    end);
    hint(Play, "Notes land after the sound? Move it right. Before it? Move it left.", 27);
    u14.offsetSummary = hint(Play, "", 28);

    function u1.HitTiming(p103) -- Line: 300
        -- upvalues: u13 (copy)
        local Gameplay = u13.Gameplay;

        return Gameplay and (Gameplay.HitTimingFor and Gameplay.HitTimingFor(p103)) or nil;
    end;

    function u14.Setters.AudioOffset() -- Line: 304
        -- upvalues: Input (ref), u8 (ref), Settings (copy), u99 (copy), u102 (copy), u98 (copy), u101 (copy), u14 (copy), u1 (ref)
        local v104 = Input.DeviceKind();
        local v105 = u8[v104] or "this device";
        local v106 = Settings.JudgeOffsetFor(v104);
        local v107 = Settings.VisualOffsetFor(v104);
        u99(v106);
        u102(v107);
        u98.Text = "Hit timing (" .. v105 .. ")";
        u101.Text = "Note position (" .. v105 .. ")";
        local v108 = string.upper((string.sub(v105, 1, 1))) .. string.sub(v105, 2);
        local timingLine = u14.timingLine;
        local v109;

        if v106 == 0 and v107 == 0 then
            v109 = v108 .. ": not set yet. It takes about a minute.";
        else
            v109 = string.format("%s: %s. New headphones or speakers? Set it again.", v108, v106 == 0 and "0 ms" or string.format("%+d ms", v106));
        end;

        timingLine.Text = v109;
        local v110 = u1.HitTiming(v104);
        u14.songRow.Visible = v110 ~= nil;

        if v110 then
            local v111 = math.abs(v110.Off) >= 8;
            u14.songUse.Visible = v111;
            local songLine = u14.songLine;
            local v112;

            if v111 then
                local string_format = string.format;
                local N = v110.N;
                local math_abs_ret = math.abs(v110.Off);
                local Judge = v110.Judge;
                v112 = string_format("Your last %d hits were about %d ms %s. Set it to %s?", N, math_abs_ret, v110.Off > 0 and "late" or "early", Judge == 0 and "0 ms" or string.format("%+d ms", Judge));
            else
                v112 = string.format("Your last %d hits fit this timing.", v110.N);
            end;

            songLine.Text = v112;
        end;

        local v113 = {};

        for _, v in { { "Keyboard", "Keyboard & mouse" }, { "Gamepad", "Controller" }, { "Touch", "Touch screen" } } do
            local string_format = string.format;
            local v114 = v[2];
            local v115 = Settings.JudgeOffsetFor(v[1]);
            local v116 = v115 == 0 and "0 ms" or string.format("%+d ms", v115);
            table.insert(v113, string_format("%s %s", v114, v116));
        end;

        u14.offsetSummary.Text = "Saved for each: " .. table.concat(v113, "  ·  ");
    end;

    place(Kit.button({
        Name = "ResetOffsets",
        Text = "Reset timing on every device",
        Style = "Ghost",
        TextSize = 15,
        Size = UDim2.fromOffset(300, 52),

        OnClick = function() -- Line: 330, Name: OnClick
            -- upvalues: Settings (copy), u1 (ref), u12 (copy)
            Settings.ResetCalibration();
            u1.Sync();
            u12.Toast("Timing is back to 0 on every device.", "Info");
        end
    }), Play, 29);

    function u1.Calibrate() -- Line: 338
        -- upvalues: u13 (copy), u12 (copy), u16 (ref), u8 (ref)
        local Gameplay = u13.Gameplay;

        if not (Gameplay and Gameplay.StartCalibration) then
            u12.Toast("The timing test is not available right now.", "Error");

            return;
        end;

        if u13.State.MyState() == "Active" and u13.State.Phase() == "Performing" then
            u12.Toast("Set your timing between songs, not while you\'re playing.", "Info");

            return;
        end;

        u16.Close(true);

        local function back() -- Line: 349
            -- upvalues: u12 (ref)
            u12.Open("Settings", {
                Tab = "Play"
            });
        end;

        local v118, v119, v120 = pcall(Gameplay.StartCalibration, Gameplay, function(p117) -- Line: 352
            -- upvalues: u12 (ref), u8 (ref)
            if type(p117) == "table" then
                local Toast = u12.Toast;
                local string_format = string.format;
                local string_lower_ret = string.lower(u8[p117.Device == "KeyboardMouse" and "Keyboard" or p117.Device] or "this device");
                local Judge = p117.Judge;
                Toast(string_format("Timing for %s set to %s.", string_lower_ret, Judge == 0 and "0 ms" or string.format("%+d ms", Judge)), "Success");
            end;

            u12.Open("Settings", {
                Tab = "Play"
            });
        end);

        if v118 then
            if v119 == false then
                u12.Toast(type(v120) ~= "string" and "The timing test could not start." or v120, "Info");
                u12.Open("Settings", {
                    Tab = "Play"
                });
            end;

            return;
        end;

        warn("[JBS UI] the timing test failed: " .. tostring(v119));
        u12.Toast("The timing test could not start.", "Error");
        u12.Open("Settings", {
            Tab = "Play"
        });
    end;

    heading(Play, "Tips", 40);
    toggleRow(Play, "Hints", "Show tips", "Short tips now and then, like how to play a FALL note. Each stops once used.", 41);
    place(Kit.button({
        Text = "Show all tips again",
        Style = "Ghost",
        TextSize = 15,
        Size = UDim2.fromOffset(260, 52),

        OnClick = function() -- Line: 372, Name: OnClick
            -- upvalues: u12 (copy)
            local v121 = u12.Hints and u12.Hints.Reset();
            u12.Toast(v121 and "Tips reset. They will show again when they can help." or "Tips could not be reset right now.", v121 and "Info" or "Error");
        end
    }), Play, 42);
    local Controls = u14.Pages.Controls;
    u14.keyItems = { heading(Controls, "Rhythm lanes (keyboard)", 0), hint(Controls, "Select a lane, then press the key you want. Esc cancels. Each key can only be used once per mode.", 1) };
    u14.cellNames = {};
    u14.keyButtons = {
        Lanes = {},
        Improv = {},
        Octave = {}
    };
    u14.padButtons = {
        Lanes = {},
        Improv = {},
        Octave = {}
    };
    u14.stripes = {};

    local function bindRow(u122, p123, u124, p125) -- Line: 390
        -- upvalues: new (copy), Kit (copy), u6 (ref), u1 (ref), u14 (copy), Theme (copy), place (copy), Controls (copy)
        local v126 = u122 == "Octave";
        local v127 = new("Frame", {
            BackgroundTransparency = 1,
            ZIndex = 8,
            Name = u124 .. u122,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y
        });
        local v128 = Kit.grid(UDim2.fromOffset(v126 and 170 or 104, 76), 10);
        v128.HorizontalAlignment = Enum.HorizontalAlignment.Left;
        v128.Parent = v127;

        for i = 1, p123 do
            local v129 = new("Frame", {
                BackgroundTransparency = 1,
                ZIndex = 8,
                LayoutOrder = i,
                Parent = v127
            });
            local v130;

            if v126 then
                v130 = u6[i];
            else
                v130 = (u122 == "Lanes" and "Lane " or "Note ") .. i;
            end;

            local v131 = Kit.text({
                Size = 13,
                Color = "TextDim",
                Z = 8,
                Text = v130,
                Dim = UDim2.new(1, 0, 0, 18),
                X = Enum.TextXAlignment.Center,
                Parent = v129
            });
            local v133 = Kit.button({
                Text = "",
                Style = "Ghost",
                TextSize = 20,
                Font = "MonoBold",
                Z = 9,
                Name = u124 .. u122 .. i,
                Pos = UDim2.fromOffset(0, 20),
                Size = UDim2.new(1, 0, 0, 56),
                Parent = v129,

                OnClick = function(p132) -- Line: 400, Name: OnClick
                    -- upvalues: u124 (copy), u1 (ref), u122 (copy), i (copy)
                    if u124 == "Pad" then
                        u1.CapturePad(u122, i, p132);

                        return;
                    end;

                    u1.Capture(u122, i, p132);
                end
            });
            u14.cellNames[v133] = { v131, v130 };

            if not v126 then
                local v134 = {
                    BorderSizePixel = 0,
                    ZIndex = 11,
                    AnchorPoint = Vector2.new(0.5, 1),
                    Position = UDim2.new(0.5, 0, 1, -4),
                    Size = UDim2.new(0.5, 0, 0, 3)
                };
                local v135;

                if u122 == "Lanes" then
                    v135 = Theme.Lanes;
                else
                    v135 = Theme.ImprovLanes;
                end;

                v134.BackgroundColor3 = v135[i];
                v134.Parent = v133;
                local v136 = new("Frame", v134, { Kit.corner(Theme.Radius.Pill) });
                table.insert(u14.stripes, {
                    Frame = v136,
                    Set = u122,
                    Index = i
                });
            end;

            local v137;

            if u124 == "Pad" then
                u14.padButtons[u122][i] = v133;
                v137 = i;
            else
                u14.keyButtons[u122][i] = v133;
                v137 = i;
            end;
        end;

        place(v127, Controls, p125);

        return v127;
    end;

    local keyItems = u14.keyItems;
    local v138 = bindRow("Lanes", 4, "Key", 2);
    table.insert(keyItems, v138);
    table.insert(u14.keyItems, heading(Controls, "Improv notes (keyboard)", 3));
    local keyItems2 = u14.keyItems;
    local v139 = bindRow("Improv", 8, "Key", 4);
    table.insert(keyItems2, v139);
    u14.octItems = { heading(Controls, "Improv octave (keyboard)", 5), bindRow("Octave", 2, "Key", 6), hint(Controls, "Hold one while you press improv notes to play them an octave up or down; let go to come back. Not on drums or percussion. Pressing Shift five times can open Windows Sticky Keys: pick another key if it does.", 7) };
    local keyItems3 = u14.keyItems;
    local v141 = place(Kit.button({
        Text = "Reset keys to default",
        Style = "Ghost",
        TextSize = 15,
        Size = UDim2.fromOffset(260, 52),

        OnClick = function() -- Line: 432, Name: OnClick
            -- upvalues: u1 (ref), Settings (copy), u3 (ref), u12 (copy)
            local v140 = u1.HasImprovPass();
            Settings.Set({
                Keys = {
                    Lanes = table.clone(u3.Lanes),
                    Improv = table.clone(u3.Improv),
                    Octave = table.clone(u3.Octave)
                }
            });
            u1.Sync();
            u12.Toast(v140 and "Keys reset to D F J K, A S D F J K L ; and Enter / Shift for the octave." or "Keys reset to D F J K and A S D F J K L ;", "Info");
        end
    }), Controls, 8);
    table.insert(keyItems3, v141);
    heading(Controls, "Gamepad", 9);
    hint(Controls, "Press A (or Cross) on a box, then the button you want. View/Select cancels.", 10);
    local _, u143 = choiceRow(Controls, "PadLayout", "Rhythm lanes", { {
            Id = "Shoulders",
            Text = "Shoulders"
        }, {
            Id = "Face",
            Text = "Face buttons"
        }, {
            Id = "DPad",
            Text = "D-pad"
        } }, 11, function(p142) -- Line: 442
        -- upvalues: Settings (copy)
        Settings.Set({
            PadLayout = p142,
            PadKeys = {
                Lanes = {}
            }
        });
    end);
    bindRow("Lanes", 4, "Pad", 12);
    local _, u145 = choiceRow(Controls, "PadImprov", "Improv notes", { {
            Id = "Spec",
            Text = "D-pad + face"
        }, {
            Id = "Shoulders",
            Text = "Shoulders + face"
        } }, 13, function(p144) -- Line: 446
        -- upvalues: Settings (copy)
        Settings.Set({
            PadImprov = p144,
            PadKeys = {
                Improv = {}
            }
        });
    end);
    bindRow("Improv", 8, "Pad", 14);
    u14.octPad = bindRow("Octave", 2, "Pad", 15);

    function u14.Setters.PadLayout(p146) -- Line: 453
        -- upvalues: u143 (copy)
        local v147;

        if type(p146.PadKeys) == "table" and type(p146.PadKeys.Lanes) == "table" then
            v147 = #p146.PadKeys.Lanes > 0;
        else
            v147 = false;
        end;

        u143(v147 and "Custom" or p146.PadLayout);
    end;

    function u14.Setters.PadImprov(p148) -- Line: 457
        -- upvalues: u145 (copy)
        local v149;

        if type(p148.PadKeys) == "table" and type(p148.PadKeys.Improv) == "table" then
            v149 = #p148.PadKeys.Improv > 0;
        else
            v149 = false;
        end;

        u145(v149 and "Custom" or p148.PadImprov);
    end;

    hint(Controls, "Pick a layout, or set a lane\'s own button, the D-pad too (a button already in use swaps places). The D-pad can\'t press opposite directions together: for piano and vibes chords, Shoulders + face lets both hands play at once.", 16);
    place(Kit.button({
        Text = "Reset gamepad buttons",
        Style = "Ghost",
        TextSize = 15,
        Size = UDim2.fromOffset(260, 52),

        OnClick = function() -- Line: 462, Name: OnClick
            -- upvalues: Settings (copy), u1 (ref), u12 (copy)
            Settings.Set({
                PadKeys = {
                    Lanes = {},
                    Improv = {},
                    Octave = {}
                }
            });
            u1.Sync();
            u12.Toast("Gamepad buttons follow the chosen layouts again.", "Info");
        end
    }), Controls, 17);
    sliderRow(Controls, "TriggerThreshold", "Trigger pull to play a note (LT / RT)", 0.1, 0.9, 0.05, pct, 18);
    toggleRow(Controls, "PadChords", "Controller chords (piano, guitar, vibes)", "Hold LT for a triad, RT for a 7th chord.", 19);
    heading(Controls, "Touch", 20);
    local v150 = { {
            Id = "Auto",
            Text = "Auto"
        }, {
            Id = "Row",
            Text = "One row"
        }, {
            Id = "Split",
            Text = "Split (thumbs)"
        } };

    if Settings.Options == nil or Settings.Options.RhythmTouchLayout ~= nil then
        choiceRow(Controls, "RhythmTouchLayout", "Four-lane touch pads", v150, 21);
    end;

    choiceRow(Controls, "ImprovTouchLayout", "Improv keys on touch screens", v150, 22);
    hint(Controls, "Split puts the pads under your thumbs, inside the screen\'s safe area. Auto uses it on phones. Held upright, a phone has lanes across the whole screen and the improv keys in two rows.", 23);

    local function rangeRow(u151, p152, p153, p154, p155, u156) -- Line: 478
        -- upvalues: Settings (copy), sliderRow (copy), Controls (copy), u14 (copy)
        if Settings.Ranges then
            u156 = Settings.Ranges[u151] or u156;
        end;

        if u156 then
            sliderRow(Controls, u151, p152, u156[1], u156[2], p153, p154, p155);
            local u157 = u14.Setters[u151];

            u14.Setters[u151] = function(p158) -- Line: 483
                -- upvalues: u157 (copy), u151 (copy), u156 (copy)
                local v159 = {};
                local v160;

                if type(p158[u151]) == "number" then
                    v160 = p158[u151];
                else
                    v160 = u156[3];
                end;

                v159[u151] = v160;
                u157(v159);
            end;
        end;
    end;

    rangeRow("TouchPadSize", "Touch pad size", 0.05, pct, 24, { 0.8, 1.5, 1 });
    rangeRow("TouchSplitRaise", "Split pads: raise from the bottom", 0.02, pct, 25, { 0, 0.4, 0 });
    rangeRow("TouchSplitInset", "Split pads: move in from the sides", 0.01, pct, 26, { 0, 0.2, 0 });
    hint(Controls, "Pad size applies to the four-lane pads and the split improv keys. Raise and move-in are a share of the screen height and width, for thumbs that rest higher or further in.", 27);
    sliderRow(Controls, "TouchSpacing", "Touch key spacing", 0.8, 1.4, 0.05, pct, 28);
    toggleRow(Controls, "LaneLabels", "Show key labels on lanes", "Shows the key or button for each lane on the hit line.", 29);
    hint(Controls, "On touch screens, tap the lane pads at the bottom of the screen. With a controller, B closes menus and the View/Select button jumps to the top bar.", 30);
    u14.capture = nil;

    function u1.StopCapture(p161) -- Line: 499
        -- upvalues: u14 (copy), u1 (ref)
        local capture = u14.capture;
        u14.capture = nil;

        if u14.hold and not p161 then
            u14.hold.Stop();
            u14.hold = nil;
        end;

        if capture then
            if capture.Conn then
                capture.Conn:Disconnect();
            end;

            u1.SyncKeys();
        end;
    end;

    local function listenFor(p162, p163, u164, p165, u166, u167) -- Line: 516
        -- upvalues: u1 (ref), Kit (copy), u14 (copy), PadListen (ref), Input (ref), u16 (ref), u12 (copy)
        u1.StopCapture();
        Kit.setButtonText(u164, "…");
        Kit.setStyle(u164, "Gold");
        local v168 = u14.cellNames[u164];

        if v168 then
            v168[1].Text = "Press now";
        end;

        local u169 = {
            Set = p162,
            Index = p163
        };
        u14.capture = u169;
        u14.hold = PadListen.Start({
            Home = u164,
            Buttons = p165,
            All = Input.PadBindable,

            CanSelect = function() -- Line: 528, Name: CanSelect
                -- upvalues: u16 (ref), u12 (ref), u164 (copy)
                local v170 = u16.IsOpen() and u12.OnScreen(u164, u16.Frame.Parent);

                return v170;
            end,

            OnButton = function(p171) -- Line: 531, Name: OnButton
                -- upvalues: u166 (copy), u169 (copy)
                u166(u169, p171);
            end,

            OnOther = function(p172) -- Line: 534, Name: OnOther
                -- upvalues: u14 (ref), u169 (copy), u1 (ref), u167 (copy)
                if u14.capture == u169 then
                    u1.StopCapture(true);

                    if u167 then
                        u167(p172);
                    end;
                end;
            end,

            OnCancel = function() -- Line: 542, Name: OnCancel
                -- upvalues: u14 (ref), u169 (copy), u1 (ref)
                if u14.capture == u169 then
                    u1.StopCapture(true);
                end;
            end
        });

        return u169;
    end;

    function u1.Capture(u173, u174, p175) -- Line: 550
        -- upvalues: listenFor (copy), u12 (copy), UserInputService (ref), u14 (copy), u1 (ref), u4 (ref), u5 (ref), keyLabel (ref), Settings (copy), u3 (ref), u6 (ref), Kit (copy)
        local u176 = listenFor(u173, u174, p175, {}, function() -- Line: 553
        end, function() -- Line: 553
            -- upvalues: u12 (ref)
            u12.Toast(
                "This box is for a keyboard key. Your controller\'s buttons are further down, under Gamepad.",
                "Info"
            );
        end);
        u176.Conn = UserInputService.InputBegan:Connect(function(p177) -- Line: 556
            -- upvalues: u14 (ref), u176 (copy), u1 (ref), u4 (ref), u173 (copy), u5 (ref), u12 (ref), keyLabel (ref), Settings (ref), u3 (ref), u174 (copy), u6 (ref), Kit (ref)
            if u14.capture ~= u176 or p177.UserInputType ~= Enum.UserInputType.Keyboard then
                return;
            end;

            local Name = p177.KeyCode.Name;

            if Name == "Escape" then
                u1.StopCapture();

                return;
            end;

            if u4[Name] and (u173 ~= "Octave" or not u5[Name]) then
                u12.Toast(keyLabel(Name) .. " is reserved. Pick another key.", "Error");

                return;
            end;

            local Keys = Settings.Get().Keys;
            local v178 = Keys[u173] or u3[u173];

            for i, v in v178 do
                if i ~= u174 and v == Name then
                    local Toast = u12.Toast;
                    local string_format = string.format;
                    local v179 = keyLabel(Name);
                    local v180;

                    if u173 == "Octave" then
                        v180 = u6[i];
                    elseif u173 == "Lanes" then
                        v180 = "lane " .. i;
                    else
                        v180 = "note " .. i;
                    end;

                    Toast(string_format("%s is already %s. Pick a different key.", v179, v180), "Error");

                    return;
                end;
            end;

            local v181 = u173 == "Octave" and "Improv" or (u173 == "Improv" and u1.HasImprovPass() and "Octave" or nil);

            for i, v in not v181 and {} or (Keys[v181] or u3[v181]) do
                if v == Name then
                    local Toast = u12.Toast;
                    local string_format = string.format;
                    local v182 = keyLabel(Name);
                    local v183;

                    if v181 == "Octave" then
                        v183 = u6[i];
                    else
                        v183 = "improv note " .. i;
                    end;

                    Toast(string_format("%s is already %s. Pick a different key.", v182, v183), "Error");

                    return;
                end;
            end;

            local table_clone_ret = table.clone(v178);
            table_clone_ret[u174] = Name;
            Settings.Set({
                Keys = {
                    [u173] = table_clone_ret
                }
            });
            Kit.sound("Confirm");
            u14.hold.Take(Name);
            u1.StopCapture(true);
        end);
    end;

    function u1.AssignPad(p184, p185) -- Line: 598
        -- upvalues: u14 (copy), Input (ref), Settings (copy), PadListen (ref), u12 (copy), u1 (ref), u6 (ref), Kit (copy)
        if u14.capture ~= p184 then
            return;
        end;

        local v186 = p184.Set == "Lanes" and "Rhythm" or (p184.Set == "Octave" and "Octave" or "Improv");
        local v187 = Input.ResolvePad(Settings.Get(), v186);
        local v188, v189;

        if p184.Set == "Octave" then
            v188, v189 = PadListen.PlaceOctave(v187, Input.ResolvePad(Settings.Get(), "Improv"), p184.Index, p185);

            if not v188 then
                u12.Toast(string.format("%s is already an improv note. Pick another button.", Input.PadLabel(p185)), "Error");
                u1.StopCapture(true);

                return;
            end;
        else
            v188, v189 = PadListen.Place(v187, p184.Index, p185);
        end;

        if v189 then
            local Toast = u12.Toast;
            local string_format = string.format;
            local v190;

            if p184.Set == "Octave" then
                v190 = u6[v189];
            else
                v190 = string.format("%s %d", p184.Set == "Lanes" and "Lane" or "Note", v189);
            end;

            Toast(string_format("%s now uses %s.", v190, Input.PadLabel(v188[v189])), "Info");
        end;

        Settings.Set({
            PadKeys = {
                [p184.Set] = v188
            }
        });
        Kit.sound("Confirm");
        u1.StopCapture(true);
    end;

    function u1.CapturePad(p191, p192, p193) -- Line: 622
        -- upvalues: listenFor (copy), Input (ref), u1 (ref)
        listenFor(p191, p192, p193, Input.PadBindable, u1.AssignPad);
    end;

    function u1.HasImprovPass() -- Line: 626
        -- upvalues: u13 (copy)
        local State = u13.State;
        local v194;

        if State == nil or State.HasPass == nil then
            v194 = false;
        else
            v194 = State.HasPass("ImprovPass") == true;
        end;

        return v194;
    end;

    function u1.SyncOctave() -- Line: 630
        -- upvalues: u1 (ref), PadListen (ref), UserInputService (ref), u14 (copy)
        local v195 = u1.HasImprovPass();
        local v196 = PadListen.KeyboardRows(UserInputService.KeyboardEnabled, UserInputService.GamepadEnabled);

        for _, v in u14.keyItems do
            v.Visible = v196;
        end;

        for _, v in u14.octItems do
            v.Visible = v195 and v196;
        end;

        u14.octPad.Visible = v195;
    end;

    if u13.State and u13.State.PassesChanged then
        u13.State.PassesChanged:Connect(function() -- Line: 643
            -- upvalues: u1 (ref)
            u1.SyncOctave();
        end);
    end;

    function u1.SyncKeys() -- Line: 647
        -- upvalues: u14 (copy), Settings (copy), u3 (ref), Kit (copy), keyLabel (ref), Input (ref), u1 (ref), LaneLooks (copy), u13 (copy), Theme (copy)
        for _, v in u14.cellNames do
            if v[1].Text ~= v[2] then
                v[1].Text = v[2];
            end;
        end;

        local v197 = Settings.Get();
        local v198 = v197.Keys or u3;

        for i, v in u14.keyButtons do
            local v199 = i;

            for i2, v2 in v do
                Kit.setButtonText(v2, (keyLabel((v198[v199] or u3[v199])[i2] or "?")));
                Kit.setStyle(v2, "Ghost");
            end;
        end;

        local v200 = Input.ResolvePad(v197, "Improv");

        for i, v in u14.padButtons do
            local v201 = Input.ResolvePad(v197, i == "Lanes" and "Rhythm" or (i == "Octave" and "Octave" or "Improv"));
            local v202 = i;

            for i2, v2 in v do
                local v203 = v201[i2];

                if v202 == "Octave" and (v203 and table.find(v200, v203)) then
                    v203 = nil;
                end;

                local setButtonText = Kit.setButtonText;
                local v204;

                if v203 then
                    v204 = Input.PadLabel(v203);
                else
                    v204 = v202 == "Octave" and "None" or "?";
                end;

                setButtonText(v2, v204);
                Kit.setStyle(v2, "Ghost");
            end;
        end;

        u1.SyncOctave();
        local v205 = u13.State and u13.State.Profile;
        local v206 = LaneLooks.Colors(v205 and v205.Equipped and v205.Equipped.Lane, v197.ColorBlind);
        local v207 = Theme.LaneColors(v197.ColorBlind, 8);

        for _, v in u14.stripes do
            local v208;

            if v.Set == "Lanes" then
                v208 = v206;
            else
                v208 = v207;
            end;

            v.Frame.BackgroundColor3 = v208[v.Index];
        end;
    end;

    local Display = u14.Pages.Display;
    heading(Display, "Graphics", -3);
    local Detail = require(script.Parent.Parent.Core.Detail);
    local v210, u211 = Kit.toggle({
        Name = "Toggle_LowDetail",
        Label = "Low Detail",
        Hint = "On by default on phones, tablets and consoles. Fewer shadows, glow and decorations for a smoother game.",
        Value = Detail.Low(),

        OnChanged = function(p209) -- Line: 691, Name: OnChanged
            -- upvalues: Settings (copy), Detail (copy)
            Settings.Set({
                LowDetail = Detail.Choose(p209 == true, Detail.Auto())
            });
        end
    });
    place(v210, Display, -2);

    function u14.Setters.LowDetail() -- Line: 695
        -- upvalues: u211 (copy), Detail (copy)
        u211(Detail.Low());
    end;

    heading(Display, "Highway", 1);
    sliderRow(Display, "LaneWidth", "Lane width", 0.75, 1.5, 0.05, pct, 2);
    local v212 = Settings.Ranges and (Settings.Ranges.LaneOpacity2 or { 0.1, 1, 0.5 }) or { 0.1, 1, 0.5 };
    sliderRow(Display, "LaneOpacity2", "Lane opacity", v212[1], v212[2], 0.05, pct, 3);
    hint(Display, "100% is solid; lower lets the stage show through.", 4);
    toggleRow(Display, "CompactHUD", "Compact HUD", "Smaller score, combo and song info, so more of the stage shows around the lanes.", 5);
    toggleRow(Display, "HitSounds", "Hit sounds", "A chime at combo milestones. On a PC also a soft tick on Perfect and Great hits.", 6);
    hint(Display, "Text never goes below 12 px on phones.", 7);
    heading(Display, "Button Style", 8);
    choiceRow(Display, "ButtonStyle", nil, LaneLooks.StyleOptions(), 9);
    local u213 = require(script.Parent.LanePreview).Row(Display, 8, 68);
    u213.Frame.LayoutOrder = 10;

    function u14.Setters.ButtonStyleRow(p214) -- Line: 721
        -- upvalues: u213 (copy), u13 (copy)
        local v215 = u13.State and u13.State.Profile;
        u213.Show(p214.ButtonStyle, v215 and v215.Equipped and v215.Equipped.Lane, p214.ColorBlind);
    end;

    hint(Display, "Only the look changes: the timing is the same. In Original and Arrows every lane has its own shape, so the lanes read without color. Lane skins are in the Wardrobe, under Lanes.", 11);
    heading(Display, "Audience", 20);
    choiceRow(Display, "AudienceEffects", "Audience effects", { {
            Id = "Full",
            Text = "Full"
        }, {
            Id = "Reduced",
            Text = "Reduced"
        }, {
            Id = "Off",
            Text = "Off"
        } }, 21);
    hint(Display, "Floating reactions and tip bursts from the crowd. Reduced keeps a few and clears them away from your lanes; Off hides them. You can still react and tip.", 22);

    function u1.Sync() -- Line: 731
        -- upvalues: Settings (copy), u14 (copy), u1 (ref)
        local v216 = Settings.Get();

        for _, v in u14.Setters do
            pcall(v, v216);
        end;

        u1.SyncKeys();
    end;

    Settings.Changed:Connect(function() -- Line: 738
        -- upvalues: u16 (ref), u1 (ref)
        if u16.IsOpen() then
            u1.Sync();
        end;
    end);
    Input.DeviceChanged:Connect(function() -- Line: 743
        -- upvalues: u16 (ref), u14 (copy), u1 (ref)
        if u16.IsOpen() and not u14.capture then
            u1.Sync();
        end;
    end);
    u1.Window = u16;
    u1.Sync();
    u16.SetTab("Audio");
end;

return u1;