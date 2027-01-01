-- Decompiled with Potassium's decompiler.

local Chords = require(script.Parent.Chords);
local v1 = {
    {
        Id = "Ionian",
        Name = "Ionian",
        Tones = { 0, 2, 4, 5, 7, 9, 11 }
    },
    {
        Id = "Dorian",
        Name = "Dorian",
        Tones = { 0, 2, 3, 5, 7, 9, 10 }
    },
    {
        Id = "Phrygian",
        Name = "Phrygian",
        Tones = { 0, 1, 3, 5, 7, 8, 10 }
    },
    {
        Id = "Lydian",
        Name = "Lydian",
        Tones = { 0, 2, 4, 6, 7, 9, 11 },
        Degrees = { "1", "2", "3", "#4", "5", "6", "7", "8" }
    },
    {
        Id = "Mixolydian",
        Name = "Mixolydian",
        Tones = { 0, 2, 4, 5, 7, 9, 10 }
    },
    {
        Id = "Aeolian",
        Name = "Aeolian",
        Tones = { 0, 2, 3, 5, 7, 8, 10 }
    },
    {
        Id = "Locrian",
        Name = "Locrian",
        Tones = { 0, 1, 3, 5, 6, 8, 10 }
    },
    {
        Id = "HarmonicMinor",
        Name = "Harmonic Minor",
        Tones = { 0, 2, 3, 5, 7, 8, 11 }
    },
    {
        Id = "MelodicMinor",
        Name = "Melodic Minor",
        Tones = { 0, 2, 3, 5, 7, 9, 11 }
    },
    {
        Id = "LydianDominant",
        Name = "Lydian Dominant",
        Tones = { 0, 2, 4, 6, 7, 9, 10 },
        Degrees = { "1", "9", "3", "#11", "5", "13", "b7", "8" }
    },
    {
        Id = "Altered",
        Name = "Altered",
        Tones = { 0, 1, 3, 4, 6, 8, 10 },
        Degrees = { "1", "b9", "#9", "3", "#11", "b13", "b7", "8" }
    },
    {
        Id = "PhrygianDominant",
        Name = "Phrygian Dominant",
        Tones = { 0, 1, 4, 5, 7, 8, 10 },
        Degrees = { "1", "b9", "3", "4", "5", "b13", "b7", "8" }
    },
    {
        Id = "MajorPentatonic",
        Name = "Major Pentatonic",
        Tones = { 0, 2, 4, 7, 9 }
    },
    {
        Id = "MinorPentatonic",
        Name = "Minor Pentatonic",
        Tones = { 0, 3, 5, 7, 10 }
    },
    {
        Id = "Blues",
        Name = "Blues",
        Tones = { 0, 3, 5, 6, 7, 10 },
        Degrees = { "1", "b3", "4", "b5", "5", "b7", "8", "b10" }
    },
    {
        Id = "BebopMajor",
        Name = "Bebop Major",
        Tones = { 0, 2, 4, 5, 7, 8, 9, 11 },
        Degrees = { "1", "2", "3", "4", "5", "#5", "6", "7" }
    },
    {
        Id = "BebopDominant",
        Name = "Bebop Dominant",
        Tones = { 0, 2, 4, 5, 7, 9, 10, 11 },
        Degrees = { "1", "2", "3", "4", "5", "6", "b7", "7" }
    },
    {
        Id = "WholeTone",
        Name = "Whole Tone",
        Tones = { 0, 2, 4, 6, 8, 10 },
        Degrees = { "1", "9", "3", "#11", "#5", "b7", "8", "9" }
    },
    {
        Id = "HalfWholeDim",
        Name = "Half-Whole Diminished",
        Tones = { 0, 1, 3, 4, 6, 7, 9, 10 },
        Degrees = { "1", "b9", "#9", "3", "#11", "5", "13", "b7" }
    },
    {
        Id = "WholeHalfDim",
        Name = "Whole-Half Diminished",
        Tones = { 0, 2, 3, 5, 6, 8, 9, 11 },
        Degrees = { "1", "2", "b3", "4", "b5", "b6", "6", "7" }
    },
    {
        Id = "LocrianNat2",
        Name = "Locrian Natural 2",
        Tones = { 0, 2, 3, 5, 6, 8, 10 },
        Degrees = { "1", "9", "b3", "11", "b5", "b13", "b7", "8" }
    }
};
local u2 = {};
local u3 = { "1", "b2", "2", "b3", "3", "4", "b5", "5", "b6", "6", "b7", "7", "8", "b9", "9", "#9", "10", "11", "#11", "12", "b13", "13" };

for _, v in v1 do
    u2[v.Id] = v;
end;

local u9 = {
    List = v1,
    ById = u2,

    EightSlots = function(p4: string) -- Line: 51, Name: EightSlots
        -- upvalues: u2 (copy)
        local v5 = u2[p4];
        local v6 = "Unknown scale " .. tostring(p4);
        assert(v5, v6);
        local Tones = v5.Tones;
        local table_clone_ret = table.clone(Tones);

        if #Tones == 7 then
            table.insert(table_clone_ret, 12);
        elseif #Tones < 8 then
            local v7 = 1;

            while #table_clone_ret < 8 do
                table.insert(table_clone_ret, Tones[v7] + 12);
                v7 = v7 + 1;
            end;
        end;

        while #table_clone_ret > 8 do
            table.remove(table_clone_ret);
        end;

        return table_clone_ret;
    end,

    DegreeLabel = function(p8: number) -- Line: 73, Name: DegreeLabel
        -- upvalues: u3 (copy)
        return u3[p8] or (u3[p8 % 12] or tostring(p8));
    end
};

function u9.DegreeLabels(p10: string) -- Line: 77
    -- upvalues: u2 (copy), u9 (copy), u3 (copy)
    local v11 = u2[p10];

    if v11 and v11.Degrees then
        return v11.Degrees;
    end;

    local v12 = {};

    for i, v in u9.EightSlots(p10) do
        v12[i] = u3[v] or tostring(v);
    end;

    return v12;
end;

local u13 = {
    Root = 0,
    Chord = 0,
    Tension = 1,
    Avoid = 2
};

function u9.LaneSet(p14: string, u15: any) -- Line: 96
    -- upvalues: u2 (copy), u9 (copy), u13 (copy), Chords (copy), u3 (copy)
    local v16 = u2[p14];
    local v17 = "Unknown scale " .. tostring(p14);
    assert(v16, v17);
    local Tones = v16.Tones;

    if #Tones >= 7 then
        return u9.EightSlots(p14), p14, table.clone(u9.DegreeLabels(p14));
    end;

    local u18 = {};

    for _, v in Tones do
        u18[v] = true;
    end;

    local v19;

    if u15 then
        v19 = u2[u15.Quality.Scale];
    else
        v19 = u15;
    end;

    if v19 and #v19.Tones == 7 then
        local v20 = true;

        for _, v in Tones do
            if v20 then
                v20 = table.find(v19.Tones, v) ~= nil;
            end;
        end;

        if v20 then
            return u9.EightSlots(v19.Id), v19.Id, table.clone(u9.DegreeLabels(v19.Id));
        end;
    end;

    local u21 = 7 - #Tones;
    local u22 = {};

    local function take(p23: table) -- Line: 120
        -- upvalues: u15 (copy), u13 (ref), Chords (ref), u22 (copy), u21 (copy), u18 (copy)
        table.sort(p23, function(p24, p25) -- Line: 121
            -- upvalues: u15 (ref), u13 (ref), Chords (ref)
            local v26 = u15 and (u13[Chords.Role(u15, u15.Root + p24)] or 1) or 1;
            local v27 = u15 and (u13[Chords.Role(u15, u15.Root + p25)] or 1) or 1;

            if v26 == v27 then
                return p24 < p25;
            end;

            return v26 < v27;
        end);

        for _, v in p23 do
            if u21 <= #u22 then
                return;
            end;

            if not u18[v] then
                u18[v] = true;
                table.insert(u22, v);
            end;
        end;
    end;

    local v28 = {};

    for _, v in not v19 and {} or v19.Tones do
        if v > 0 and (v < 12 and not u18[v]) then
            table.insert(v28, v);
        end;
    end;

    take(v28);

    if #u22 < u21 then
        local v29 = {};

        for i = 1, 11 do
            local v30;

            if u18[i] then
                v30 = i;
            else
                table.insert(v29, i);
                v30 = i;
            end;
        end;

        take(v29);
    end;

    local v31 = {};

    for _, v in u22 do
        v31[v] = true;
    end;

    local v32 = {};

    for i = 0, 11 do
        local v33;

        if u18[i] then
            table.insert(v32, i);
            v33 = i;
        else
            v33 = i;
        end;
    end;

    table.insert(v32, 12);
    local v34 = {};

    for i, v in Tones do
        local v35;

        if v16.Degrees then
            v35 = v16.Degrees[i];
        else
            v35 = u3[v] or tostring(v);
        end;

        v34[v] = v35;
    end;

    local v36 = {};

    for i, v in v32 do
        if v == 12 then
            v36[i] = "8";
        elseif v31[v] then
            v36[i] = v == 3 and u18[4] and "#9" or (u3[v] or tostring(v));
        else
            v36[i] = v34[v] or (u3[v] or tostring(v));
        end;
    end;

    return v32, p14, v36;
end;

return u9;