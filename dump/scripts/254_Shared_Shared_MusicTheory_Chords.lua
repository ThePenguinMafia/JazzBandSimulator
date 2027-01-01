-- Decompiled with Potassium's decompiler.

local Pitch = require(script.Parent.Pitch);
local u1 = {};

local function q(p2: string, p3: string, p4: table, p5: table, p6: table, p7: string) -- Line: 22
    -- upvalues: u1 (copy)
    u1[p2] = {
        Id = p2,
        Kind = p3,
        Tones = p4,
        Guide = p5,
        Color = p6,
        Scale = p7
    };
end;

u1.maj = {
    Id = "maj",
    Kind = "maj",
    Scale = "Ionian",
    Tones = { 0, 4, 7 },
    Guide = { 4, 9 },
    Color = { 14, 9 }
};
u1["6"] = {
    Id = "6",
    Kind = "maj",
    Scale = "Ionian",
    Tones = { 0, 4, 7, 9 },
    Guide = { 4, 9 },
    Color = { 14 }
};
u1["69"] = {
    Id = "69",
    Kind = "maj",
    Scale = "Ionian",
    Tones = { 0, 4, 7, 9, 14 },
    Guide = { 4, 9 },
    Color = { 14 }
};
u1.maj7 = {
    Id = "maj7",
    Kind = "maj",
    Scale = "Ionian",
    Tones = { 0, 4, 7, 11 },
    Guide = { 4, 11 },
    Color = { 14 }
};
u1.maj9 = {
    Id = "maj9",
    Kind = "maj",
    Scale = "Ionian",
    Tones = { 0, 4, 7, 11, 14 },
    Guide = { 4, 11 },
    Color = { 14 }
};
u1["maj7#11"] = {
    Id = "maj7#11",
    Kind = "maj",
    Scale = "Lydian",
    Tones = { 0, 4, 7, 11, 18 },
    Guide = { 4, 11 },
    Color = { 14, 18 }
};
u1.m = {
    Id = "m",
    Kind = "min",
    Scale = "Dorian",
    Tones = { 0, 3, 7 },
    Guide = { 3, 10 },
    Color = { 14 }
};
u1.m6 = {
    Id = "m6",
    Kind = "min",
    Scale = "Dorian",
    Tones = { 0, 3, 7, 9 },
    Guide = { 3, 9 },
    Color = { 14 }
};
u1.m7 = {
    Id = "m7",
    Kind = "min",
    Scale = "Dorian",
    Tones = { 0, 3, 7, 10 },
    Guide = { 3, 10 },
    Color = { 14, 17 }
};
u1.m9 = {
    Id = "m9",
    Kind = "min",
    Scale = "Dorian",
    Tones = { 0, 3, 7, 10, 14 },
    Guide = { 3, 10 },
    Color = { 14, 17 }
};
u1.m11 = {
    Id = "m11",
    Kind = "min",
    Scale = "Dorian",
    Tones = { 0, 3, 7, 10, 17 },
    Guide = { 3, 10 },
    Color = { 14, 17 }
};
u1.mM7 = {
    Id = "mM7",
    Kind = "min",
    Scale = "MelodicMinor",
    Tones = { 0, 3, 7, 11 },
    Guide = { 3, 11 },
    Color = { 14 }
};
u1["7"] = {
    Id = "7",
    Kind = "dom",
    Scale = "Mixolydian",
    Tones = { 0, 4, 7, 10 },
    Guide = { 4, 10 },
    Color = { 14, 21 }
};
u1["9"] = {
    Id = "9",
    Kind = "dom",
    Scale = "Mixolydian",
    Tones = { 0, 4, 7, 10, 14 },
    Guide = { 4, 10 },
    Color = { 14, 21 }
};
u1["13"] = {
    Id = "13",
    Kind = "dom",
    Scale = "Mixolydian",
    Tones = { 0, 4, 10, 14, 21 },
    Guide = { 4, 10 },
    Color = { 14, 21 }
};
u1["7sus"] = {
    Id = "7sus",
    Kind = "sus",
    Scale = "Mixolydian",
    Tones = { 0, 5, 7, 10 },
    Guide = { 5, 10 },
    Color = { 14, 21 }
};
u1["7b9"] = {
    Id = "7b9",
    Kind = "dom",
    Scale = "HalfWholeDim",
    Tones = { 0, 4, 7, 10, 13 },
    Guide = { 4, 10 },
    Color = { 13, 21 }
};
u1["7#9"] = {
    Id = "7#9",
    Kind = "dom",
    Scale = "HalfWholeDim",
    Tones = { 0, 4, 7, 10, 15 },
    Guide = { 4, 10 },
    Color = { 15 }
};
u1["7alt"] = {
    Id = "7alt",
    Kind = "dom",
    Scale = "Altered",
    Tones = { 0, 4, 10, 13, 20 },
    Guide = { 4, 10 },
    Color = { 13, 15, 20 }
};
u1["7#11"] = {
    Id = "7#11",
    Kind = "dom",
    Scale = "LydianDominant",
    Tones = { 0, 4, 7, 10, 18 },
    Guide = { 4, 10 },
    Color = { 14, 18 }
};
u1["7#5"] = {
    Id = "7#5",
    Kind = "aug",
    Scale = "WholeTone",
    Tones = { 0, 4, 8, 10 },
    Guide = { 4, 10 },
    Color = { 14 }
};
u1.m7b5 = {
    Id = "m7b5",
    Kind = "hdim",
    Scale = "LocrianNat2",
    Tones = { 0, 3, 6, 10 },
    Guide = { 3, 10 },
    Color = { 14 }
};
u1.dim7 = {
    Id = "dim7",
    Kind = "dim",
    Scale = "WholeHalfDim",
    Tones = { 0, 3, 6, 9 },
    Guide = { 3, 9 },
    Color = { 14 }
};
u1.aug = {
    Id = "aug",
    Kind = "aug",
    Scale = "WholeTone",
    Tones = { 0, 4, 8 },
    Guide = { 4, 8 },
    Color = { 14 }
};
local u8 = {
    [""] = "maj",
    M = "maj",
    maj = "maj",
    ["6/9"] = "69",
    M7 = "maj7",
    ["^7"] = "maj7",
    maj9 = "maj9",
    ["-"] = "m",
    min = "m",
    ["-7"] = "m7",
    min7 = "m7",
    ["-9"] = "m9",
    ["-6"] = "m6",
    ["m(maj7)"] = "mM7",
    mmaj7 = "mM7",
    ["-maj7"] = "mM7",
    sus = "7sus",
    sus4 = "7sus",
    ["7sus4"] = "7sus",
    ["9sus"] = "7sus",
    ["9sus4"] = "7sus",
    ["13sus"] = "7sus",
    ["7b13"] = "7alt",
    ["7#9b13"] = "7alt",
    alt = "7alt",
    ["9#11"] = "7#11",
    ["13#11"] = "7#11",
    ["7+"] = "7#5",
    aug7 = "7#5",
    ["+7"] = "7#5",
    ["+"] = "aug",
    ["ø"] = "m7b5",
    ["ø7"] = "m7b5",
    ["-7b5"] = "m7b5",
    o7 = "dim7",
    dim = "dim7",
    o = "dim7",
    ["7b9b13"] = "7alt",
    ["13b9"] = "7b9",
    ["7#9#5"] = "7alt"
};
local v9 = {
    Qualities = u1
};
local u10 = {};

function v9.Parse(p11: string) -- Line: 66
    -- upvalues: u10 (copy), Pitch (copy), u1 (copy), u8 (copy)
    local v12 = u10[p11];

    if v12 then
        return v12;
    end;

    local string_match_ret, v13 = string.match(p11, "^([^/]+)/([A-G][#b]?)$");
    local v14 = string_match_ret or p11;
    local v15 = Pitch.NameLength(v14);
    local v16 = Pitch.Pc((string.sub(v14, 1, v15)));
    local string_sub_ret = string.sub(v14, v15 + 1);
    local v17 = u1[string_sub_ret] and string_sub_ret and string_sub_ret or u8[string_sub_ret];
    local v18;

    if v17 then
        v18 = u1[v17];
    else
        v18 = v17;
    end;

    assert(v18, "Unknown chord quality \'" .. string_sub_ret .. "\' in " .. p11);
    local v19 = {
        Symbol = p11,
        Root = v16,
        Quality = u1[v17]
    };
    local v20;

    if v13 then
        v20 = Pitch.Pc(v13);
    else
        v20 = nil;
    end;

    v19.Bass = v20;
    u10[p11] = v19;

    return v19;
end;

function v9.PitchClasses(p21: table) -- Line: 84
    local v22 = {};

    for i, v in p21.Quality.Tones do
        v22[i] = (p21.Root + v) % 12;
    end;

    return v22;
end;

function v9.IsChordTone(p23: table, p24: number) -- Line: 92
    for _, v in p23.Quality.Tones do
        if (p23.Root + v) % 12 == p24 % 12 then
            return true;
        end;
    end;

    return false;
end;

function v9.FourTones(p25: table, p26: boolean?) -- Line: 103
    local Quality = p25.Quality;
    local v27;

    if Quality.Kind == "maj" then
        v27 = {
            0,
            4,
            7,
            table.find(Quality.Tones, 11) ~= nil and 11 or 9
        };
    elseif Quality.Kind == "min" then
        local v28;

        if table.find(Quality.Tones, 9) == nil then
            v28 = false;
        else
            v28 = not table.find(Quality.Tones, 10);
        end;

        v27 = {
            0,
            3,
            7,
            table.find(Quality.Tones, 11) ~= nil and 11 or (v28 and 9 or 10)
        };
    elseif Quality.Kind == "dom" then
        v27 = Quality.Id == "7b9" and { 1, 4, 7, 10 } or (Quality.Id == "7alt" and { 0, 4, 8, 10 } or { 0, 4, 7, 10 });
    else
        v27 = Quality.Kind == "sus" and { 0, 5, 7, 10 } or (Quality.Kind == "hdim" and { 0, 3, 6, 10 } or (Quality.Kind == "dim" and { 0, 3, 6, 9 } or { 0, 4, 8, 10 }));
    end;

    if p26 and (Quality.Kind ~= "dim" and (Quality.Kind ~= "hdim" and v27[1] == 0)) then
        v27[1] = 2;
    end;

    local v29 = {};

    for i, v in v27 do
        v29[i] = (p25.Root + v) % 12;
    end;

    return v29;
end;

function v9.Rootless(p30: table, p31: number, p32: string) -- Line: 139
    -- upvalues: Pitch (copy)
    local Quality = p30.Quality;
    local v33 = Quality.Guide[1];
    local v34 = Quality.Guide[2];
    local v35 = (Quality.Id == "7b9" or Quality.Id == "7alt") and 13 or (Quality.Id == "7#9" and 15 or 14);
    local v36 = Quality.Kind == "dom" and (Quality.Id ~= "7alt" and Quality.Id ~= "7#5") and 9 or ((Quality.Kind == "hdim" or Quality.Kind == "dim") and 6 or ((Quality.Kind == "aug" or Quality.Id == "7alt") and 8 or 7));
    local v37 = p32 == "A" and {
        v33,
        v36,
        v34,
        v35
    } or {
        v34,
        v35,
        v33 + 12,
        v36 + 12
    };
    local v38 = Pitch.Nearest((p30.Root + v37[1]) % 12, p31);
    local v39 = { v38 };

    for i = 2, #v37 do
        local v40 = v38 + (v37[i] - v37[1]);
        local v41 = i;

        while v40 <= v39[v41 - 1] do
            v40 = v40 + 12;
        end;

        v39[v41] = v40;
    end;

    return v39;
end;

function v9.DefaultScale(p42: table) -- Line: 161
    return p42.Quality.Scale;
end;

function v9.Role(p43: table, p44: number) -- Line: 170
    local v45 = (p44 - p43.Root) % 12;

    if v45 == 0 then
        return "Root";
    end;

    local Quality = p43.Quality;
    local v46 = {};

    for _, v in Quality.Tones do
        if v < 12 then
            v46[v] = true;
        end;
    end;

    if v46[v45] then
        return "Chord";
    end;

    if v45 == 7 and not (v46[6] or v46[8]) then
        return "Chord";
    end;

    for _, v in Quality.Tones do
        if v >= 12 and v % 12 == v45 then
            return "Tension";
        end;
    end;

    for _, v in Quality.Color do
        if v % 12 == v45 then
            return "Tension";
        end;
    end;

    return Quality.Kind == "dom" and (v45 == 1 or (v45 == 3 or v45 == 8)) and "Tension" or (v46[(v45 - 1) % 12] and "Avoid" or "Tension");
end;

return v9;