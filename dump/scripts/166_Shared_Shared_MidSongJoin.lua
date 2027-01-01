-- Decompiled with Potassium's decompiler.

local Config = require(script.Parent.Config);
local Timing = require(script.Parent.Timing);
local u21 = {
    JoinPoint = function(p1, p2, p3) -- Line: 28, Name: JoinPoint
        -- upvalues: Timing (copy)
        local v4 = p1.Meter or 4;
        local v5 = Timing.MusicalBeat(p1, (p2 + (p3 or 0)) / p1.SecPerBeat) / v4 - 1e-6;
        local math_ceil_ret = math.ceil(v5);
        local math_max_ret = math.max(0, math_ceil_ret);

        return Timing.BeatTime(p1, math_max_ret * v4), math_max_ret;
    end,

    REST = 1000000,

    Open = function(p6, p7, p8) -- Line: 44, Name: Open
        -- upvalues: Config (copy)
        local MidSong = Config.MidSong;

        if type(p6) ~= "number" or (type(p7) ~= "number" or p6 ~= p6) then
            return false;
        end;

        if type(p8) ~= "number" then
            p8 = p6 + MidSong.LeadSeconds;
        end;

        if p7 - p8 < MidSong.MinLeftSeconds then
            return false;
        end;

        return true, p8;
    end,

    Trim = function(p9, p10) -- Line: 59, Name: Trim
        local v11 = 0;
        local v12 = 0;

        for _, v in p9.Notes do
            if v.T >= p10 - 1e-6 then
                v11 = v11 + 1;
                v12 = v12 + 1;
            end;
        end;

        p9.FullJudged = p9.Judged;
        p9.FullNotes = #p9.Notes;
        p9.From = p10;
        p9.CountedNotes = v11;
        p9.Judged = v12;

        return p9;
    end,

    Counts = function(p13, p14) -- Line: 76, Name: Counts
        local v15;

        if type(p13) == "table" then
            v15 = p13.From;
        else
            v15 = false;
        end;

        local v16;

        if v15 == nil then
            v16 = true;
        elseif type(p14) == "table" then
            v16 = (tonumber(p14.T) or (-1 / 0)) >= v15 - 1e-6;
        else
            v16 = false;
        end;

        return v16;
    end,

    NotesOf = function(p17) -- Line: 82, Name: NotesOf
        return type(p17) == "table" and type(p17.Notes) == "table" and (p17.From == nil and #p17.Notes or (tonumber(p17.CountedNotes) or 0)) or 0;
    end,

    Share = function(p18) -- Line: 91, Name: Share
        if type(p18) ~= "table" or p18.From == nil then
            return 1;
        end;

        local v19 = tonumber(p18.FullJudged) or 0;

        if v19 <= 0 then
            return 1;
        end;

        local v20 = (tonumber(p18.Judged) or 0) / v19;

        return math.clamp(v20, 0, 1);
    end
};

function u21.CountsAsSong(p22) -- Line: 103
    -- upvalues: u21 (copy), Config (copy)
    return u21.Share(p22) >= Config.MidSong.FullShare - 1e-9;
end;

function u21.Scale(p23, p24) -- Line: 108
    if p24 >= 1 then
        return p23;
    end;

    local v25 = p23 * math.max(0, p24) + 0.5;

    return math.floor(v25);
end;

return u21;