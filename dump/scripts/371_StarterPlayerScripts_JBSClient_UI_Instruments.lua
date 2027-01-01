-- Decompiled with Potassium's decompiler.

local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Instruments = require(Shared.Instruments);
local Progression = require(Shared.Progression);
local SongInstruments = require(Shared.SongInstruments);
local u1 = {};
local u2 = {
    AltoSax = "A single-reed woodwind (it is made of brass, but the sound comes from a reed). Adolphe Sax invented the saxophone family in the 1840s. The alto plays lead in a big band sax section; Charlie Parker made it the voice of bebop.",
    TenorSax = "The tenor is the classic jazz solo saxophone, with a warm, husky middle range. Coleman Hawkins, Lester Young and John Coltrane each changed how it was played.",
    BariSax = "The baritone saxophone anchors the bottom of the sax section, often doubling the bass line. Its long tube is folded with a loop at the neck. Harry Carney played it in Duke Ellington\'s band for decades.",
    Clarinet = "A single-reed woodwind with a cylindrical bore. It was a lead voice of New Orleans jazz and the swing era (Benny Goodman, Artie Shaw), and big band sax players often double on it.",
    Flute = "A woodwind with no reed: the player blows across the edge of the mouth hole. In big band charts it is a common double for saxophonists, adding a light, airy colour.",
    Trumpet = "A brass instrument with three valves; the player\'s buzzing lips make the sound. Lead trumpet plays the highest notes in the band. Louis Armstrong, Dizzy Gillespie and Miles Davis are three of its giants.",
    Trombone = "A brass instrument that changes pitch with a slide instead of valves, through seven slide positions, which is why it can glide between notes. J.J. Johnson brought bebop speed to it.",
    BassTrombone = "A trombone with a wider bore and extra valve tubing, so it reaches lower notes. It holds down the bottom of the trombone section.",
    Piano = "Eighty-eight keys, each striking strings with a felt hammer. In a big band the pianist comps, playing chords behind the soloists. Duke Ellington, Count Basie and Thelonious Monk led from the piano.",
    EPiano = "An electric piano: in a Rhodes, hammers strike thin metal tines and pickups turn the vibration into a bell-like, glassy tone. It became a sound of 1970s jazz fusion (Herbie Hancock, Chick Corea). In the club it has its own tine-and-pickup samples.",
    Organ = "The jazz organ is usually a Hammond: drawbars mix pure tones, and a rotating Leslie speaker makes it swirl. Organ trios with Jimmy Smith made it a soul-jazz favourite. In the club it has its own drawbar samples with a rotary-speaker swirl.",
    Accordion = "A bellows pushes air over small metal reeds: the right hand plays a keyboard, the left hand buttons for bass notes and chords. Two reeds tuned a hair apart give it its shimmer. Art Van Damme brought it into jazz. In the club it is played from the piano\'s seat.",
    Vibraphone = "Tuned metal bars over tube resonators; spinning fans in the tubes give it a gentle vibrato, and a pedal lets notes ring. Lionel Hampton and Milt Jackson made it a jazz instrument.",
    JazzGuitar = "Usually a hollow-body archtop guitar. In a swing rhythm section it strums steady chords on every beat (Freddie Green with Count Basie); Charlie Christian and Wes Montgomery made it a solo voice.",
    UprightBass = "The double bass, with four strings tuned E, A, D and G. Jazz players mostly pluck it, walking one note per beat to outline the chords. Ray Brown and Charles Mingus are two of its masters.",
    ElectricBass = "A fretted bass guitar with pickups and an amplifier. It is at home in funk, fusion and smooth jazz; Jaco Pastorius changed what it could do.",
    Drums = "The drum kit: bass drum (played with the foot), snare, hi-hat (closed with a foot pedal), toms, and the ride cymbal that carries the swing pattern. Gene Krupa, Buddy Rich, Art Blakey and Max Roach drove great bands.",
    Brushes = "Wire brushes instead of sticks: swept across the snare head they make a soft swish, perfect for ballads and quiet choruses.",
    Congas = "Tall Afro-Cuban hand drums, played with open tones, slaps and muted strokes. Chano Pozo brought them into big band jazz with Dizzy Gillespie in the 1940s.",
    Bongos = "A pair of small joined drums, a higher and a lower one, played with the fingers and usually held between the knees.",
    Claves = "Two hardwood sticks struck together. The clave rhythm they play is the backbone of Afro-Cuban music and Latin jazz.",
    Cowbell = "A metal bell struck with a stick. In Latin jazz it often marks the beat in the loud sections of a tune.",
    Maracas = "A pair of rattles shaken in rhythm, a classic sound of Latin music.",
    Cabasa = "Loops of metal beads wrapped around a cylinder, twisted against the palm for a crisp, scratchy sound.",
    Triangle = "A steel bar bent into a triangle and struck with a metal beater; the ringing tone cuts through the whole band.",
    Woodblock = "A hollow block of wood struck with a stick for a sharp, dry click."
};
local u3 = { "C", "C#", "D", "Eb", "E", "F", "F#", "G", "Ab", "A", "Bb", "B" };

local function noteName(p4) -- Line: 50
    -- upvalues: u3 (copy)
    return u3[p4 % 12 + 1] .. tostring(p4 // 12 - 1);
end;

local u5 = {
    [0] = "concert pitch (reads and sounds the same notes)",
    [2] = "a B-flat instrument: sounds a whole step lower than written",
    [9] = "an E-flat instrument: sounds a major sixth lower than written",
    [12] = "sounds an octave lower than written",
    [14] = "a B-flat instrument: sounds a major ninth lower than written",
    [21] = "an E-flat instrument: sounds an octave and a major sixth lower than written"
};

function u1.Start(p6, u7) -- Line: 63
    -- upvalues: SongInstruments (copy), u1 (copy), Instruments (copy), Progression (copy), u3 (copy), u5 (copy), u2 (copy)
    local Kit = p6.Kit;
    local new = Kit.new;
    local Theme = Kit.Theme;
    local v8 = SongInstruments.List();
    local u9 = {
        sel = v8[1] or "AltoSax",
        buttons = {}
    };
    local u11 = p6.Window({
        Name = "Instruments",
        Title = "The Instrument Hall",
        Subtitle = "Every instrument in our songs, up close.",
        MaxSize = Vector2.new(1100, 660),

        OnOpen = function(p10) -- Line: 71, Name: OnOpen
            -- upvalues: u9 (copy), u1 (ref)
            if p10 and (p10.InstrumentId and u9.buttons[p10.InstrumentId]) then
                u9.sel = p10.InstrumentId;
            end;

            u1.Refresh();

            if u9.preview then
                u9.preview:SetLive(true, true);
                u9.preview:SetSpin(true);
            end;
        end,

        OnClose = function() -- Line: 81, Name: OnClose
            -- upvalues: u9 (copy)
            if u9.preview then
                u9.preview:Release();
            end;
        end
    });
    local u12 = Kit.scroll({
        Name = "List",
        Kind = "List",
        Size = UDim2.new(0.32, -8, 1, 0),
        Parent = u11.Body
    });
    u12.ZIndex = 7;
    Kit.pad(2, 10, 8, 2).Parent = u12;
    Kit.list(Enum.FillDirection.Vertical, 6).Parent = u12;

    for i, v in v8 do
        local v13 = Instruments.All[v];

        if v13 then
            u9.buttons[v] = Kit.button({
                Style = "Ghost",
                TextSize = 15,
                Font = "BodyMedium",
                Z = 8,
                Name = v,
                Text = v13.Name,
                Size = UDim2.new(1, 0, 0, 48),
                Order = i,
                Parent = u12,

                OnClick = function() -- Line: 93, Name: OnClick
                    -- upvalues: u9 (copy), v (copy), u1 (ref)
                    u9.sel = v;
                    u1.Refresh();
                end
            });
        end;
    end;

    local u14 = Kit.panel({
        Name = "Exhibit",
        Color = "PanelLift",
        Z = 7,
        Clip = true,
        Deco = true,
        Pos = UDim2.new(0.32, 8, 0, 0),
        Size = UDim2.new(0.68, -8, 1, 0),
        Parent = u11.Body,
        Radius = Theme.Radius.Medium
    });
    local u15 = new("Frame", {
        Name = "Model",
        BackgroundTransparency = 1,
        ZIndex = 8,
        Size = UDim2.new(0.42, 0, 1, -20),
        Position = UDim2.fromOffset(10, 10),
        Parent = u14
    });
    u9.preview = Kit.instrumentPreview(u9.sel, u15, 9);
    local u16 = Kit.scroll({
        Name = "Info",
        Kind = "List",
        Pos = UDim2.new(0.42, 10, 0, 10),
        Size = UDim2.new(0.58, -20, 1, -20),
        Parent = u14
    });
    u16.ZIndex = 8;
    Kit.pad(6, 10, 10, 6).Parent = u16;
    Kit.list(Enum.FillDirection.Vertical, 8).Parent = u16;
    u9.title = Kit.text({
        Text = "",
        Font = "Display",
        Size = 28,
        Color = "Accent",
        Order = 1,
        Z = 9,
        Truncate = true,
        Wrap = false,
        Dim = UDim2.new(1, 0, 0, 36),
        Parent = u16
    });
    u9.meta = Kit.text({
        Text = "",
        Font = "BodyMedium",
        Size = 15,
        Color = "TextDim",
        Order = 2,
        Z = 9,
        Rich = true,
        Dim = UDim2.new(1, 0, 0, 0),
        Auto = Enum.AutomaticSize.Y,
        Parent = u16
    });
    Kit.divider(3).Parent = u16;
    u9.blurb = Kit.text({
        Text = "",
        Size = 17,
        Order = 4,
        Z = 9,
        Dim = UDim2.new(1, 0, 0, 0),
        Auto = Enum.AutomaticSize.Y,
        Parent = u16
    });
    u9.mine = Kit.text({
        Text = "",
        Size = 15,
        Color = "AccentBright",
        Order = 5,
        Z = 9,
        Rich = true,
        Dim = UDim2.new(1, 0, 0, 0),
        Auto = Enum.AutomaticSize.Y,
        Parent = u16
    });
    Kit.scaleDown(u9.title, 20);

    function u11.OnLayout(p17, p18) -- Line: 114
        -- upvalues: u12 (copy), u14 (copy), u15 (copy), u16 (copy)
        local v19 = p17 < 640;
        local math_clamp_ret = math.clamp(p18 * 0.28, 130, 180);
        local math_floor_ret = math.floor(math_clamp_ret);
        local v20;

        if v19 then
            v20 = UDim2.new(1, 0, 0, math_floor_ret);
        else
            v20 = UDim2.new(0.32, -8, 1, 0);
        end;

        u12.Size = v20;
        local v21;

        if v19 then
            v21 = UDim2.fromOffset(0, math_floor_ret + 8);
        else
            v21 = UDim2.new(0.32, 8, 0, 0);
        end;

        u14.Position = v21;
        local v22;

        if v19 then
            v22 = UDim2.new(1, 0, 1, -(math_floor_ret + 8));
        else
            v22 = UDim2.new(0.68, -8, 1, 0);
        end;

        u14.Size = v22;
        local math_clamp_ret2 = math.clamp((p18 - math_floor_ret - 8) * 0.36, 110, 170);
        local math_floor_ret2 = math.floor(math_clamp_ret2);
        local v23;

        if v19 then
            v23 = UDim2.new(1, -20, 0, math_floor_ret2);
        else
            v23 = UDim2.new(0.42, 0, 1, -20);
        end;

        u15.Size = v23;
        local v24;

        if v19 then
            v24 = UDim2.fromOffset(10, math_floor_ret2 + 16);
        else
            v24 = UDim2.new(0.42, 10, 0, 10);
        end;

        u16.Position = v24;
        local v25;

        if v19 then
            v25 = UDim2.new(1, -20, 1, -(math_floor_ret2 + 26));
        else
            v25 = UDim2.new(0.58, -20, 1, -20);
        end;

        u16.Size = v25;
    end;

    u11.Relayout();

    function u1.Refresh() -- Line: 127
        -- upvalues: Instruments (ref), u9 (copy), Kit (copy), u11 (copy), Progression (ref), u3 (ref), u5 (ref), u2 (ref), u7 (copy)
        local v26 = Instruments.All[u9.sel];

        if not v26 then
            return;
        end;

        for i, v in u9.buttons do
            Kit.setStyle(v, i == u9.sel and "Gold" or "Ghost");
        end;

        u9.preview:SetInstrument(u9.sel);

        if u11.IsOpen() then
            u9.preview:SetLive(true, true);
            u9.preview:SetSpin(true);
        end;

        u9.title.Text = v26.Name;
        local v27 = Progression.Families[v26.Id] or v26.Family;
        local v28 = { "<b>Family:</b> " .. tostring(v27) };

        if v26.Kit then
            table.insert(v28, "<b>Played as:</b> a kit of separate sounds (no pitch range)");
        else
            local string_format = string.format;
            local v29 = v26.Range[1];
            local v30 = u3[v29 % 12 + 1] .. tostring(v29 // 12 - 1);
            local v31 = v26.Range[2];
            local v32 = u3[v31 % 12 + 1] .. tostring(v31 // 12 - 1);
            table.insert(v28, string_format("<b>Range in the club\'s book:</b> %s to %s (concert)", v30, v32));
            local v33 = u5[v26.Written] or string.format("written %d semitones above concert", v26.Written);
            table.insert(v28, "<b>Reading:</b> " .. v33);
        end;

        u9.meta.Text = table.concat(v28, "\n");
        u9.blurb.Text = u2[v26.Id] or "";
        local Profile = u7.State.Profile;
        local v34 = Profile and (Profile.Mastery and Profile.Mastery.Families) and Profile.Mastery.Families[v27];
        u9.mine.Text = (not v34 or v34 <= 0) and "You have not played this family yet. Join the band and pick a chair that uses it!" or string.format("<b>Your %s mastery:</b> level %d", tostring(v27), (Progression.Level(v34)));
    end;

    u1.Window = u11;
end;

return u1;