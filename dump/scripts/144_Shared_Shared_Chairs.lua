-- Decompiled with Potassium's decompiler.

local v1 = {
    {
        Id = "ALTO_LEAD",
        Name = "Lead Alto Saxophone",
        Short = "Lead Alto",
        Section = "Saxophones",
        Default = "AltoSax",
        Lead = true,
        Role = "Section leader. Main melodies, high passages and exposed lines."
    },
    {
        Id = "ALTO_2",
        Name = "Second Alto Saxophone",
        Short = "2nd Alto",
        Section = "Saxophones",
        Default = "AltoSax",
        Lead = false,
        Role = "Harmony under the lead, counter-melodies and section voicings."
    },
    {
        Id = "ALTO_3",
        Name = "Third Alto Saxophone",
        Short = "3rd Alto",
        Section = "Saxophones",
        Default = "AltoSax",
        Lead = false,
        Role = "Middle harmony, rhythmic figures and section texture."
    },
    {
        Id = "TENOR_1",
        Name = "First Tenor Saxophone",
        Short = "1st Tenor",
        Section = "Saxophones",
        Default = "TenorSax",
        Lead = false,
        Role = "Warm melodies, blues phrasing, bebop runs and big solos."
    },
    {
        Id = "TENOR_2",
        Name = "Second Tenor Saxophone",
        Short = "2nd Tenor",
        Section = "Saxophones",
        Default = "TenorSax",
        Lead = false,
        Role = "Doubles the lead an octave down. Counter-lines and tenor features."
    },
    {
        Id = "BARI_1",
        Name = "First Baritone Saxophone",
        Short = "1st Baritone",
        Section = "Saxophones",
        Default = "BariSax",
        Lead = false,
        Role = "Low harmony, powerful accents and bass reinforcement."
    },
    {
        Id = "BARI_2",
        Name = "Second Baritone Saxophone",
        Short = "2nd Baritone",
        Section = "Saxophones",
        Default = "BariSax",
        Lead = false,
        Role = "Low guide tones, pads and ensemble weight."
    },
    {
        Id = "TROMBONE_1",
        Name = "First Trombone",
        Short = "1st Trombone",
        Section = "Trombones",
        Default = "Trombone",
        Lead = true,
        Role = "Lead trombone. Upper brass melodies, glissandos and solos."
    },
    {
        Id = "TROMBONE_2",
        Name = "Second Trombone",
        Short = "2nd Trombone",
        Section = "Trombones",
        Default = "Trombone",
        Lead = false,
        Role = "Harmonised trombone lines and rhythmic accents."
    },
    {
        Id = "TROMBONE_3",
        Name = "Third Trombone",
        Short = "3rd Trombone",
        Section = "Trombones",
        Default = "Trombone",
        Lead = false,
        Role = "Middle and lower brass voicings."
    },
    {
        Id = "TROMBONE_4",
        Name = "Bass Trombone",
        Short = "Bass Trombone",
        Section = "Trombones",
        Default = "Trombone",
        Lead = false,
        Role = "Low brass foundation. Switches to bass trombone when the chart calls for it.",
        Variants = { "Trombone", "BassTrombone" }
    },
    {
        Id = "TRUMPET_1",
        Name = "First Trumpet",
        Short = "Lead Trumpet",
        Section = "Trumpets",
        Default = "Trumpet",
        Lead = true,
        Role = "High lead lines, climaxes and shout choruses."
    },
    {
        Id = "TRUMPET_2",
        Name = "Second Trumpet",
        Short = "2nd Trumpet",
        Section = "Trumpets",
        Default = "Trumpet",
        Lead = false,
        Role = "Upper harmony, secondary melodies and the jazz solo chair."
    },
    {
        Id = "TRUMPET_3",
        Name = "Third Trumpet",
        Short = "3rd Trumpet",
        Section = "Trumpets",
        Default = "Trumpet",
        Lead = false,
        Role = "Middle harmony, rhythmic figures and featured passages."
    },
    {
        Id = "TRUMPET_4",
        Name = "Fourth Trumpet",
        Short = "4th Trumpet",
        Section = "Trumpets",
        Default = "Trumpet",
        Lead = false,
        Role = "Lower trumpet harmony, and the odd surprise solo."
    },
    {
        Id = "DRUMS",
        Name = "Drums",
        Short = "Drums",
        Section = "Rhythm",
        Default = "Drums",
        Lead = true,
        Role = "Time, swing, fills, set-ups and solos.",
        Variants = { "Drums", "Brushes" }
    },
    {
        Id = "BASS",
        Name = "Bass",
        Short = "Bass",
        Section = "Rhythm",
        Default = "UprightBass",
        Lead = false,
        Role = "Walking lines and grooves. Upright or electric to suit the chart.",
        Variants = { "UprightBass", "ElectricBass" }
    },
    {
        Id = "PIANO",
        Name = "Piano",
        Short = "Piano",
        Section = "Rhythm",
        Default = "Piano",
        Lead = false,
        Role = "Comping, voicings, intros, blues piano and solos. Electric piano on smooth, fusion and funk charts, organ on shuffles.",
        Variants = { "Piano", "EPiano", "Organ", "Accordion" }
    },
    {
        Id = "ACCESSORY",
        Name = "Accessory",
        Short = "Accessory",
        Section = "Rhythm",
        Default = "Vibraphone",
        Lead = false,
        Role = "The song\'s unique instrument: vibes, clarinet, flute or Latin percussion.",
        Variants = { "Vibraphone", "Clarinet", "Flute", "Congas", "Bongos", "Cowbell", "Claves", "Cabasa", "Maracas", "Triangle", "Woodblock" }
    },
    {
        Id = "GUITAR",
        Name = "Guitar",
        Short = "Guitar",
        Section = "Rhythm",
        Default = "JazzGuitar",
        Lead = false,
        Role = "Rhythm guitar: steady chords on the beat, comping and the odd solo.",
        Variants = { "JazzGuitar" }
    }
};
local u2 = {};

for i, v in v1 do
    v.Index = i;
    u2[v.Id] = v;
end;

local u3 = {
    List = v1,
    ById = u2,
    Sections = { {
            Id = "Saxophones",
            Name = "Saxophones",
            Size = 7
        }, {
            Id = "Trombones",
            Name = "Trombones",
            Size = 4
        }, {
            Id = "Trumpets",
            Name = "Trumpets",
            Size = 4
        }, {
            Id = "Rhythm",
            Name = "Rhythm",
            Size = 5
        } },
    JoinOrder = { "ALTO_LEAD", "TRUMPET_1", "TROMBONE_1", "TENOR_1", "BARI_1", "ALTO_2", "TRUMPET_2", "TROMBONE_2", "TENOR_2", "BARI_2", "ALTO_3", "TRUMPET_3", "TROMBONE_3", "TRUMPET_4", "TROMBONE_4", "DRUMS", "BASS", "PIANO", "ACCESSORY", "GUITAR" }
};

function u3.NextOpen(p4: function) -- Line: 100
    -- upvalues: u3 (copy)
    for _, v in u3.JoinOrder do
        if p4(v) then
            return v;
        end;
    end;

    return nil;
end;

function u3.Get(p5: string) -- Line: 109
    -- upvalues: u2 (copy)
    return u2[p5];
end;

u3.JoinNowPhases = {
    Idle = true,
    Voting = true,
    Reveal = true,
    Prepare = true,
    Performing = true,
    Applause = true,
    Results = true
};

function u3.CanJoinNow(p6: string?) -- Line: 120
    -- upvalues: u3 (copy)
    local v7;

    if type(p6) == "string" then
        v7 = u3.JoinNowPhases[p6] == true;
    else
        v7 = false;
    end;

    return v7;
end;

function u3.BeforeCountIn(p8: string?, p9: number, p10: number?, p11: number?) -- Line: 128
    local v12;

    if p8 == "Prepare" and type(p10) == "number" then
        v12 = p9 < p10 - (p11 or 0);
    else
        v12 = false;
    end;

    return v12;
end;

u3.SwitchPhases = {
    Idle = true,
    Voting = true,
    Reveal = true,
    Results = true
};

function u3.SwitchRefusal(p13: string?) -- Line: 140
    -- upvalues: u3 (copy)
    return (type(p13) ~= "string" or not u3.SwitchPhases[p13]) and (p13 == "Applause" and "One moment: you can switch when your results are in." or (p13 == "Prepare" and "The song is about to start. You can switch after it." or "You can switch chairs between songs.")) or nil;
end;

return u3;