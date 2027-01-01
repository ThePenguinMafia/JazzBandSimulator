-- Decompiled with Potassium's decompiler.

local Pitch = require(script.Parent.Pitch);
local Scales = require(script.Parent.Scales);
local Chords = require(script.Parent.Chords);
local Config = require(script.Parent.Parent.Config);
local u1 = {};
u1.__index = u1;

function u1.ParseChart(p2: string, p3: number) -- Line: 58
    local v4 = nil;
    local v5 = {};

    for i in string.gmatch(p2, "[^|]+") do
        local v6 = {};

        for i2 in string.gmatch(i, "%S+") do
            table.insert(v6, i2);
        end;

        if #v6 ~= 0 then
            local v7 = {};

            if v6[1] == "%" and v4 then
                for _, v in v4 do
                    table.insert(v7, { v[1], v[2] });
                end;
            else
                local v8 = 0;
                local v9 = 0;

                for _, v in v6 do
                    local string_match_ret = string.match(v, ":(%d+%.?%d*)$");

                    if string_match_ret then
                        v8 = v8 + tonumber(string_match_ret);
                    else
                        v9 = v9 + 1;
                    end;
                end;

                local v10 = v9 <= 0 and 0 or (p3 - v8) / v9;

                for _, v in v6 do
                    local string_match_ret, v11 = string.match(v, "^(.-):(%d+%.?%d*)$");
                    local v12 = {};
                    local v13;

                    if v11 then
                        v13 = tonumber(v11);
                    else
                        v13 = v10;
                    end;

                    v12[1], v12[2] = string_match_ret or v, v13;
                    table.insert(v7, v12);
                end;
            end;

            for _, v in v7 do
                table.insert(v5, v);
            end;

            v4 = v7;
        end;
    end;

    return v5;
end;

function u1.new(p14: boolean) -- Line: 98
    -- upvalues: u1 (copy)
    return setmetatable({
        Segments = {},
        Flats = p14,
        _maps = {}
    }, u1);
end;

function u1.LaneOffsets(p15: any, p16: number) -- Line: 104
    -- upvalues: Pitch (copy)
    if type(p15) ~= "table" or #p15 ~= 8 then
        return nil, "a lane override needs exactly 8 entries";
    end;

    local v17 = (-1 / 0);
    local v18 = {};
    local v19 = {};

    for i = 1, 8 do
        local v20 = p15[i];
        local v21, v22;

        if type(v20) == "number" then
            if v20 ~= math.floor(v20) or (v20 < -12 or v20 > 24) then
                return nil, "lane " .. i .. ": an offset must be a whole number from -12 to 24";
            end;

            v21 = i;
            v22 = v20;
        else
            if type(v20) ~= "string" then
                return nil, "lane " .. i .. ": a number or a note name";
            end;

            local success, result = pcall(Pitch.Pc, v20);

            if not (success and string.match(v20, "^[A-G][#b]?$")) then
                return nil, "lane " .. i .. ": bad note name " .. v20;
            end;

            v22 = (result - p16) % 12;
            v21 = i;

            while v22 <= v17 do
                v22 = v22 + 12;
            end;

            v18[v21] = v20;
        end;

        if v22 <= v17 then
            return nil, "lane " .. v21 .. ": lanes must go upwards";
        end;

        if v22 > 24 then
            return nil, "lane " .. v21 .. ": more than two octaves above the root";
        end;

        v19[v21] = v22;
        v17 = v22;
    end;

    return v19, v18;
end;

function u1.Add(p23: any, p24: string, p25: number, p26: number, p27: string?, p28: table?) -- Line: 145
    -- upvalues: Chords (copy), u1 (copy), Scales (copy)
    local v29 = Chords.Parse(p24);
    local v30, v31, v32;

    if p28 == nil then
        v30 = nil;
        v31 = nil;
        v32 = nil;
    else
        local v33;
        v32, v33 = u1.LaneOffsets(p28, v29.Root);
        local v34 = "Lane override on " .. p24 .. " at beat " .. p25 .. ": " .. tostring(v33);
        assert(v32, v34);
        v30 = v33;
        local v35 = {};

        for i, v in v32 do
            v35[i] = tostring(v) .. (v33[i] or "");
        end;

        v31 = table.concat(v35, ",");
    end;

    local v36 = p23.Segments[#p23.Segments];

    if v36 and (v36.Chord.Symbol == p24 and (math.abs(v36.EndBeat - p25) < 1e-6 and (p27 == nil or p27 == v36.Scale))) and v31 == v36.LaneKey then
        v36.EndBeat = p25 + p26;

        return;
    end;

    local v37 = p27 or Chords.DefaultScale(v29);
    local v38 = {
        Index = #p23.Segments + 1,
        StartBeat = p25,
        EndBeat = p25 + p26,
        Chord = v29,
        Scale = v37,
        LaneScale = v37,
        Offsets = v32 or {}
    };

    if v32 then
        local v39 = {};

        for i, v in v32 do
            v39[i] = Scales.DegreeLabel(v);
        end;

        v38.Degrees = v39;
        v38.Spell = v30;
        v38.LaneKey = v31;
    else
        local v40, v41, v42 = Scales.LaneSet(v37, v29);
        v38.Offsets = v40;
        v38.LaneScale = v41;
        v38.Degrees = v42;
    end;

    table.insert(p23.Segments, v38);
end;

function u1.IndexAt(p43: any, p44: number) -- Line: 187
    local Segments = p43.Segments;
    local v45 = 1;
    local v46 = #Segments;

    if v46 == 0 then
        return 0;
    end;

    if p44 < Segments[1].StartBeat then
        return 1;
    end;

    while v45 < v46 do
        local v47 = (v45 + v46 + 1) // 2;

        if Segments[v47].StartBeat <= p44 + 1e-9 then
            v45 = v47;
        else
            v46 = v47 - 1;
        end;
    end;

    return v45;
end;

function u1.At(p48: any, p49: number) -- Line: 207
    return p48.Segments[p48:IndexAt(p49)];
end;

function u1.HomeRoot(p50: any, p51: number, u52: number, p53: number?) -- Line: 214
    -- upvalues: Config (copy), Pitch (copy)
    local Improv = Config.Improv;
    local v54 = Improv.LeapLimit or 9;
    local v55 = Improv.HomeBand or 9;
    local ImprovCenter = p50.ImprovCenter;
    local u56 = p50.Range[1];
    local u57 = p50.Range[2];

    local function fits(p58: number) -- Line: 218
        -- upvalues: u56 (copy), u52 (copy), u57 (copy)
        local v59;

        if u56 <= p58 then
            v59 = p58 + u52 <= u57;
        else
            v59 = false;
        end;

        return v59;
    end;

    local v60 = Pitch.Nearest(p51, ImprovCenter);
    local v61;

    if u56 <= v60 then
        v61 = v60 + u52 <= u57;
    else
        v61 = false;
    end;

    if not v61 then
        local v62 = v60 + 12;
        local v63;

        if u56 <= v62 then
            v63 = v62 + u52 <= u57;
        else
            v63 = false;
        end;

        if v63 then
            v60 = v60 + 12;
        else
            local v64 = v60 - 12;
            local v65;

            if u56 <= v64 then
                v65 = v64 + u52 <= u57;
            else
                v65 = false;
            end;

            if v65 then
                v60 = v60 - 12;
            end;
        end;
    end;

    if p53 and v54 <= math.abs(v60 - p53) then
        for _, v in { v60 + 12, v60 - 12 } do
            if math.abs(v - ImprovCenter) <= v55 then
                local v66;

                if u56 <= v then
                    v66 = v + u52 <= u57;
                else
                    v66 = false;
                end;

                if v66 and math.abs(v - p53) < math.abs(v60 - p53) then
                    v60 = v;
                end;
            end;
        end;
    end;

    return v60;
end;

function u1.LaneMaps(p67: any, p68: any, p69: number, p70: number) -- Line: 239
    -- upvalues: Pitch (copy), u1 (copy), Chords (copy), Scales (copy)
    local v71 = p67:IndexAt(p69);
    local v72 = p68.Id .. "@" .. v71;
    local v73 = p67._maps[v72];

    if v73 then
        return v73;
    end;

    local ImprovCenter = p68.ImprovCenter;
    local v74 = nil;
    local v75 = {};

    while v71 <= #p67.Segments and p67.Segments[v71].StartBeat < p70 + 1e-6 do
        local v76 = p67.Segments[v71];
        local v77 = 0;

        if v76.LaneKey then
            local v78 = v76.Offsets[1];
            local v79 = v76.Offsets[#v76.Offsets];
            local v80 = (1 / 0);

            for i = -1, 1 do
                local v81 = Pitch.Nearest(v76.Chord.Root, ImprovCenter) + i * 12;
                local v82 = math.abs(v81 - ImprovCenter) * 0.35 + (not v74 and 0 or math.abs(v81 - v74));

                if v81 + v79 > p68.Range[2] or v81 + v78 < p68.Range[1] then
                    v82 = v82 + 40;
                end;

                local v83;

                if v82 < v80 then
                    v77 = v81;
                    v80 = v82;
                    v83 = i;
                else
                    v83 = i;
                end;
            end;
        else
            v77 = u1.HomeRoot(p68, v76.Chord.Root, v76.Offsets[#v76.Offsets], v74);
        end;

        local Spell = v76.Spell;
        v74 = v77;
        local v84 = {};
        local v85 = {};
        local v86 = {};

        for i, v in v76.Offsets do
            local v87 = v77 + v;
            v84[i] = v87;
            v85[i] = Spell and Spell[i] or Pitch.Name(v87 % 12, p67.Flats);
            v86[i] = Chords.IsChordTone(v76.Chord, v87 % 12);
        end;

        v75[v71] = {
            Segment = v76,
            Pitches = v84,
            Names = v85,
            Degrees = v76.Degrees or Scales.DegreeLabels(v76.LaneScale or v76.Scale),
            ChordTone = v86,
            Root = v77
        };
        v71 = v71 + 1;
    end;

    p67._maps[v72] = v75;

    return v75;
end;

function u1.LanePitch(p88: any, p89: any, p90: number, p91: number, p92: number, p93: number) -- Line: 289
    if p93 < 1 or p93 > 8 then
        return nil;
    end;

    local v94 = p88:LaneMaps(p89, p90, p91)[p88:IndexAt(p92)];

    if v94 then
        return v94.Pitches[p93];
    end;

    return nil;
end;

return u1;