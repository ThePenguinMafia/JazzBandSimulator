-- Decompiled with Potassium's decompiler.

local Charts = require(script.Parent.Charts);
local SoloCast = require(script.Parent.SoloCast);
local Timing = require(script.Parent.Timing);
local u1 = {
    Lead = 0.3,
    KitTail = 0.35,
    Gap = 0.35,
    KitHit = 0.25,
    Late = 2,
    Fix = 1.5,
    NearEnd = 1
};
local u2 = setmetatable({}, {
    __mode = "k"
});

local function cacheOf(p3) -- Line: 23
    -- upvalues: u2 (copy)
    local v4 = u2[p3];

    if not v4 or v4.Assignments ~= p3.Assignments then
        v4 = {
            Assignments = p3.Assignments,
            Solo = {}
        };
        u2[p3] = v4;
    end;

    return v4;
end;

function u1.SongEnd(p5) -- Line: 33
    -- upvalues: cacheOf (copy), u1 (copy)
    local v6 = cacheOf(p5);

    if v6.Song then
        return v6.Song;
    end;

    local SecPerBeat = p5.SecPerBeat;
    local v7 = 0;
    local v8 = 0;

    for _, v in p5.Parts do
        for _, v2 in v.Events do
            if not v2.ci then
                local v9 = v2.b * SecPerBeat;
                local v10 = v2.d * SecPerBeat;

                if not v2.p then
                    v10 = math.min(v10, u1.KitTail);
                end;

                v7 = math.max(v7, v9 + v10);
                v8 = math.max(v8, v9);
            end;
        end;
    end;

    local math_min_ret = math.min(v7, p5.EndBeat * SecPerBeat);
    v6.Song = {
        E = math_min_ret,
        On = math.min(v8, math_min_ret)
    };

    return v6.Song;
end;

function u1.SoloEnd(p11, p12) -- Line: 60
    -- upvalues: SoloCast (copy), cacheOf (copy), Charts (copy), Timing (copy)
    local v13 = p11.Slots and p11.Slots[p12];
    local v14 = p11.Assignments and p11.Assignments[p12];

    if not v13 or SoloCast.IsSealed(v14) then
        return nil;
    end;

    local v15 = cacheOf(p11);

    if v15.Solo[p12] ~= nil then
        return v15.Solo[p12] or nil;
    end;

    local SecPerBeat = p11.SecPerBeat;
    local v16 = nil;
    local v17 = nil;

    for _, v in p11.Parts do
        for _, v2 in v.Events do
            if v2.solo and not (v2.comp or (v2.b < v13.StartBeat - 0.001 or v2.b >= v13.EndBeat - 0.001)) then
                local v18 = v2.b * SecPerBeat;
                v16 = math.max(v16 or 0, v18 + v2.d * SecPerBeat);
                v17 = math.max(v17 or 0, v18);
            end;
        end;
    end;

    local v19 = {
        Improv = false,
        W = nil,
        From = nil,
        Bar = nil,
        Written = v16 ~= nil,
        Chairs = {},
        E = v16,
        On = v17
    };

    for _, v in { v14.Chair or false, v14.Partner or false } do
        if v then
            local v20 = v;

            for _, v2 in Charts.ImprovWindows(p11, v) do
                if v2.Slot == p12 and v2.Role ~= "Comp" then
                    v19.W = math.max(v19.W or v2.EndT, v2.EndT);
                    v19.From = math.min(v19.From or v2.StartT, v2.StartT);
                    v19.Chairs[v20] = true;
                end;
            end;
        end;
    end;

    if v19.W then
        v19.Bar = (p11.Meter or 4) * Timing.SecPerBeatAt(p11, v19.W / SecPerBeat - 0.01);

        if not v16 or v16 <= v19.W then
            local W = v19.W;
            local v21 = v17 or v19.W;
            v19.Improv = true;
            v19.E = W;
            v19.On = v21;
        end;
    end;

    if not v19.E then
        v19 = false;
    end;

    v15.Solo[p12] = v19;

    return v15.Solo[p12] or nil;
end;

function u1.StartAt(p22, p23, p24) -- Line: 104
    -- upvalues: u1 (copy)
    local math_max_ret = math.max(p23, p22 - (p24 or u1.Lead));

    return math.min(p22, math_max_ret);
end;

function u1.ClapAt(p25) -- Line: 109
    -- upvalues: u1 (copy)
    if p25.Improv then
        return p25.W - u1.Lead;
    end;

    return u1.StartAt(p25.E, p25.On);
end;

function u1.ImprovStart(p26, p27, p28, p29, p30) -- Line: 120
    -- upvalues: u1 (copy)
    if type(p28) ~= "table" or (p28.N or 0) <= 0 then
        return nil;
    end;

    local v31 = p26 - u1.Lead;

    if (p28.Held or 0) <= 0 and (p28.Off and p26 - p27 <= p29) then
        local math_max_ret = math.max(p26 - p27, p28.Off + u1.Gap);

        if math_max_ret <= p29 and math_max_ret < v31 then
            return math_max_ret;
        end;
    end;

    if v31 - (p30 or 0) <= p29 then
        return v31;
    end;

    return nil;
end;

function u1.Moment(p32, p33) -- Line: 138
    -- upvalues: u1 (copy)
    return p33 < p32 and "wait" or (p33 - p32 <= u1.Late and "now" or "skip");
end;

function u1.Judged(p34) -- Line: 146
    if type(p34) ~= "table" then
        return false;
    end;

    local v35;

    if p34.UserId == nil or p34.Mode == "Improv" then
        if p34.Partner == nil or p34.PartnerUserId == nil then
            v35 = false;
        else
            v35 = (p34.PartnerMode or p34.Mode) ~= "Improv";
        end;
    else
        v35 = true;
    end;

    return v35;
end;

return u1;