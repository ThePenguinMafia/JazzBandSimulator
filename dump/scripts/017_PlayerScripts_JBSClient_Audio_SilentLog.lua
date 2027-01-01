-- Decompiled with Potassium's decompiler.

local u1 = {
    Held = nil,
    RING = 24,
    NOTES = 5,
    FRAME = 0.1,
    DRIFT = 0.1,
    Ring = {},
    Next = 1,
    Total = 0,
    Run = 0,
    RunAt = nil,
    N = 0,
    Described = 0,
    Moved = 0,
    MovedUnproven = 0,
    NewPlayer = 0,
    NewPlayerUnproven = 0,
    Never = 0,
    NeverUnproven = 0,
    Band = 0,
    BandNotReady = 0,
    Untested = 0,
    Testing = 0,
    Resting = 0,
    NeverProved = 0,
    Hitch = 0,
    FrameMax = 0,
    DriftMax = 0,
    PeakLo = 0,
    PeakHi = 0,
    BusLo = 0,
    BusHi = 0,
    TLo = 0,
    THi = 0,
    HeldLo = 0,
    HeldHi = 0,
    GrowLo = 0,
    GrowHi = 0,
    ShortLo = 0,
    ShortHi = 0,
    UseLo = 0,
    UseHi = 0,
    Held = require(script.Parent:WaitForChild("HeldVoices"))
};
local u2 = {
    Load = "Untested",
    Test = "Testing",
    Rest = "Resting"
};
local u3 = {
    Untested = "untested",
    Testing = "testing",
    Resting = "resting",
    NeverProved = "never proved (marked Ok)"
};
local u4 = {
    Ok = "as proven",
    Load = "untested",
    Test = "testing",
    Rest = "resting"
};
local u5 = nil;
local u6 = {};
local u7 = {};
local u8 = 1;
u6[1] = (-1 / 0);
u7[1] = 0;
u6[2] = (-1 / 0);
u7[2] = 0;
u6[3] = (-1 / 0);
u7[3] = 0;
u6[4] = (-1 / 0);
u7[4] = 0;
u6[5] = (-1 / 0);
u7[5] = 0;
u6[6] = (-1 / 0);
u7[6] = 0;
u6[7] = (-1 / 0);
u7[7] = 0;
u6[8] = (-1 / 0);
u7[8] = 0;

function u1.Reset(p9) -- Line: 65
    -- upvalues: u1 (copy), u5 (ref), u8 (ref), u6 (copy), u7 (copy)
    local v10 = u1;
    v10.Run = v10.Run + 1;

    if type(p9) ~= "number" then
        p9 = nil;
    end;

    u1.RunAt = p9;
    u1.N = 0;
    u1.Described = 0;
    u1.Moved = 0;
    u1.MovedUnproven = 0;
    u1.NewPlayer = 0;
    u1.NewPlayerUnproven = 0;
    u1.Never = 0;
    u1.NeverUnproven = 0;
    u1.Band = 0;
    u1.BandNotReady = 0;
    u1.Untested = 0;
    u1.Testing = 0;
    u1.Resting = 0;
    u1.NeverProved = 0;
    u1.Hitch = 0;
    u1.FrameMax = 0;
    u1.DriftMax = 0;
    u5 = nil;
    u8 = 1;
    u6[1] = (-1 / 0);
    u7[1] = 0;
    u6[2] = (-1 / 0);
    u7[2] = 0;
    u6[3] = (-1 / 0);
    u7[3] = 0;
    u6[4] = (-1 / 0);
    u7[4] = 0;
    u6[5] = (-1 / 0);
    u7[5] = 0;
    u6[6] = (-1 / 0);
    u7[6] = 0;
    u6[7] = (-1 / 0);
    u7[7] = 0;
    u6[8] = (-1 / 0);
    u7[8] = 0;
end;

function u1.Frame(p11) -- Line: 78
    -- upvalues: u5 (ref), u1 (copy), u6 (copy), u8 (ref), u7 (copy)
    local v12 = p11 or os.clock();

    if u5 and v12 - u5 >= u1.FRAME then
        u6[u8] = v12;
        u7[u8] = v12 - u5;
        u8 = u8 % 8 + 1;
    end;

    u5 = v12;
end;

local function span(p13, p14, p15, p16) -- Line: 87
    if p16 then
        return p15, p15;
    end;

    return math.min(p13, p15), math.max(p14, p15);
end;

local function record(p17, p18, p19, p20, p21) -- Line: 94
    -- upvalues: u1 (copy), u6 (copy), u7 (copy), u2 (copy)
    local V = p17.V;
    local v22 = p18 == nil and (V.Handle == p17.H and "NewPlayer" or "Moved") or "Never";
    local Took = p17.Took;
    local TookOkAge = p17.TookOkAge;
    local v23;

    if type(TookOkAge) == "number" then
        v23 = TookOkAge < (1 / 0);
    else
        v23 = false;
    end;

    local v24 = not v23;
    local v25;

    if Took == nil then
        v25 = false;
    else
        v25 = Took ~= "Ok" and true or v24;
    end;

    local v26 = tonumber(p17.Max) or 0;
    local v27 = tonumber(p18) or 0;
    local math_max_ret = math.max(v26, v27);
    local Player = V.Player;
    local v28;

    if Player == nil then
        v28 = false;
    else
        v28 = Player.IsReady == true;
    end;

    local v29 = Took == nil and "none" or tostring(V.State);
    local Held = u1.Held;
    local v30 = #Held.All;
    local v31 = Held.Growing or 0;
    local v32 = Held.Short or 0;
    local v33 = tonumber(p21) or 0;
    local v34 = 0;
    local v35;

    if type(p17.Clk) == "number" and (type(p20) == "number" and (type(p17.Mix) == "number" and type(p19) == "number")) then
        for i = 1, 8 do
            local v36 = u6[i];
            local v37 = u7[i];
            local v38;

            if v34 < v37 and math.min(v36, p20 + u1.FRAME) - math.max(v36 - v37, p17.Clk) >= u1.FRAME then
                v34 = v37;
                v38 = i;
            else
                v38 = i;
            end;
        end;

        v35 = p20 - p17.Clk - (p19 - p17.Mix);
    else
        v35 = 0;
    end;

    local v39 = v34 > 0 and true or math.abs(v35) >= u1.DRIFT;
    local v40 = not u1.RunAt and -1 or p17.From - u1.RunAt;
    local v41 = p19 - p17.From;
    local v42 = u1.Described == 0;
    local v43 = u1;
    v43.Described = v43.Described + 1;

    if v22 == "Never" then
        local v44 = u1;
        v44.Never = v44.Never + 1;

        if Took == nil then
            local v45 = u1;
            v45.Band = v45.Band + 1;
            local v46 = u1;
            v46.BandNotReady = v46.BandNotReady + (v28 and 0 or 1);
            local BusLo = u1.BusLo;
            local BusHi = u1.BusHi;
            local v47, v48;

            if u1.Band == 1 then
                v47 = math_max_ret;
                v48 = v47;
                local v49 = v47;
                v47 = v48;
                v49 = v48;
            else
                v48 = math.min(BusLo, math_max_ret);
                v47 = math.max(BusHi, math_max_ret);
            end;

            u1.BusLo = v48;
            u1.BusHi = v47;
        else
            local v50 = u1;
            v50.NeverUnproven = v50.NeverUnproven + (v25 and 1 or 0);
            local PeakLo = u1.PeakLo;
            local PeakHi = u1.PeakHi;
            local v51, v52;

            if u1.Never - u1.Band == 1 then
                v51 = math_max_ret;
                v52 = v51;
                local v53 = v51;
                v51 = v52;
                v53 = v52;
            else
                v52 = math.min(PeakLo, math_max_ret);
                v51 = math.max(PeakHi, math_max_ret);
            end;

            u1.PeakLo = v52;
            u1.PeakHi = v51;
        end;
    elseif v22 == "Moved" then
        local v54 = u1;
        v54.Moved = v54.Moved + 1;
        local v55 = u1;
        v55.MovedUnproven = v55.MovedUnproven + (v25 and 1 or 0);
    else
        local v56 = u1;
        v56.NewPlayer = v56.NewPlayer + 1;
        local v57 = u1;
        v57.NewPlayerUnproven = v57.NewPlayerUnproven + (v25 and 1 or 0);
    end;

    local v58;

    if v25 then
        v58 = Took == "Ok" and "NeverProved" or u2[Took];
    else
        v58 = nil;
    end;

    if v58 then
        local v59 = u1;
        v59[v58] = v59[v58] + 1;
    end;

    if v39 then
        local v60 = u1;
        v60.Hitch = v60.Hitch + 1;
        u1.FrameMax = math.max(u1.FrameMax, v34);

        if math.abs(v35) > math.abs(u1.DriftMax) then
            u1.DriftMax = v35;
        end;
    end;

    local TLo = u1.TLo;
    local THi = u1.THi;
    local v61, v62;

    if v42 then
        v61 = v40;
        v62 = v61;
        local v63 = v61;
        v61 = v62;
        v63 = v62;
    else
        v62 = math.min(TLo, v40);
        v61 = math.max(THi, v40);
    end;

    u1.TLo = v62;
    u1.THi = v61;
    local HeldLo = u1.HeldLo;
    local HeldHi = u1.HeldHi;
    local v64, v65;

    if v42 then
        v64 = v30;
        v65 = v64;
        local v66 = v64;
        v64 = v65;
        v66 = v65;
    else
        v64 = math.min(HeldLo, v30);
        v65 = math.max(HeldHi, v30);
    end;

    u1.HeldLo = v64;
    u1.HeldHi = v65;
    local GrowLo = u1.GrowLo;
    local GrowHi = u1.GrowHi;
    local v67, v68;

    if v42 then
        v67 = v31;
        v68 = v67;
        local v69 = v67;
        v67 = v68;
        v69 = v68;
    else
        v68 = math.min(GrowLo, v31);
        v67 = math.max(GrowHi, v31);
    end;

    u1.GrowLo = v68;
    u1.GrowHi = v67;
    local ShortLo = u1.ShortLo;
    local ShortHi = u1.ShortHi;
    local v70, v71;

    if v42 then
        v70 = v32;
        v71 = v70;
        local v72 = v70;
        v70 = v71;
        v72 = v71;
    else
        v70 = math.min(ShortLo, v32);
        v71 = math.max(ShortHi, v32);
    end;

    u1.ShortLo = v70;
    u1.ShortHi = v71;
    local UseLo = u1.UseLo;
    local UseHi = u1.UseHi;
    local v73, v74;

    if v42 then
        v73 = v33;
        v74 = v73;
        local v75 = v73;
        v73 = v74;
        v75 = v74;
    else
        v74 = math.min(UseLo, v33);
        v73 = math.max(UseHi, v33);
    end;

    u1.UseLo = v74;
    u1.UseHi = v73;
    local v76 = u1.Ring[u1.Next];

    if v76 == nil then
        v76 = {};
        u1.Ring[u1.Next] = v76;
    end;

    u1.Next = u1.Next % u1.RING + 1;
    local v77 = u1;
    v77.Total = v77.Total + 1;
    local Run = u1.Run;
    local From = p17.From;
    v76.Seq = u1.Total;
    v76.Run = Run;
    v76.T = v40;
    v76.At = From;
    v76.Wait = v41;
    v76.Kind = v22;
    local v78 = p17.TookTries or -1;
    v76.Took = Took or "none";
    v76.Unproven = v25;
    v76.Tries = v78;
    v76.OkAge = v24 and -1 or TookOkAge;
    v76.State = v29;
    v76.Ready = v28;
    v76.Peak = math_max_ret;
    v76.Held = v30;
    v76.Growing = v31;
    v76.Short = v32;
    v76.InUse = v33;
    v76.Frame = v34;
    v76.Drift = v35;
    v76.Hitch = v39;
end;

function u1.Silent(p79, p80, p81, p82, p83) -- Line: 178
    -- upvalues: u1 (copy), record (copy)
    local v84 = u1;
    v84.N = v84.N + 1;
    pcall(record, p79, p80, p81, p82, p83);
end;

local function fmt(p85, p86, p87) -- Line: 183
    local string_format_ret = string.format(p87, p85);
    local string_format_ret2 = string.format(p87, p86);

    if string_format_ret == string_format_ret2 then
        return string_format_ret;
    end;

    return string_format_ret .. "-" .. string_format_ret2;
end;

local function described(p88) -- Line: 189
    -- upvalues: u4 (copy)
    local string_format_ret = string.format("[%.1f s: %s +%.2f s; ", p88.T, p88.Kind == "Moved" and "moved on at" or (p88.Kind == "NewPlayer" and "new player at" or "never loud by"), p88.Wait);
    local v89;

    if p88.Took == "none" then
        v89 = string_format_ret .. string.format("a band voice, %s, bus peak %.2f", p88.Ready and "ready" or "not ready", p88.Peak);
    else
        v89 = string_format_ret .. string.format("taken %s (%s%s), now %s, %s, peak %.2f", u4[p88.Took] or tostring(p88.Took), p88.Tries <= 0 and "" or string.format("%d failed, ", p88.Tries), p88.OkAge < 0 and "never proved" or string.format("proved %.1f s before", p88.OkAge), p88.State, p88.Ready and "ready" or "not ready", p88.Peak);
    end;

    return v89 .. string.format("; held %d, growing %d, short %d, in use %d; %s%s]", p88.Held, p88.Growing, p88.Short, p88.InUse, p88.Frame <= 0 and "" or string.format("long frame %.2f s, ", p88.Frame), math.abs(p88.Drift) < 0.005 and "mixer on time" or string.format("mixer %.2f s %s", math.abs(p88.Drift), p88.Drift > 0 and "behind" or "ahead"));
end;

local function words() -- Line: 206
    -- upvalues: u1 (copy), u3 (copy), described (copy)
    local v90 = {};

    if u1.Moved > 0 then
        table.insert(v90, string.format("%d voice moved on (%d unproven)", u1.Moved, u1.MovedUnproven));
    end;

    if u1.NewPlayer > 0 then
        table.insert(v90, string.format("%d voice got a new player (%d unproven)", u1.NewPlayer, u1.NewPlayerUnproven));
    end;

    if u1.Never > u1.Band then
        local string_format = string.format;
        local v91 = u1.Never - u1.Band;
        local NeverUnproven = u1.NeverUnproven;
        local PeakHi = u1.PeakHi;
        local string_format_ret = string.format("%.2f", u1.PeakLo);
        local string_format_ret2 = string.format("%.2f", PeakHi);

        if string_format_ret ~= string_format_ret2 then
            string_format_ret = string_format_ret .. "-" .. string_format_ret2;
        end;

        table.insert(v90, string_format("%d never loud (%d unproven; analyzer peak %s of expected)", v91, NeverUnproven, string_format_ret));
    end;

    if u1.Band > 0 then
        local string_format = string.format;
        local Band = u1.Band;
        local BusHi = u1.BusHi;
        local string_format_ret = string.format("%.2f", u1.BusLo);
        local string_format_ret2 = string.format("%.2f", BusHi);

        if string_format_ret ~= string_format_ret2 then
            string_format_ret = string_format_ret .. "-" .. string_format_ret2;
        end;

        table.insert(v90, string_format("%d never loud on a band voice (bus peak %s of expected, %d player not ready)", Band, string_format_ret, u1.BandNotReady));
    end;

    local v92;

    if #v90 > 0 then
        v92 = string.format("%d silent: %s", u1.N, table.concat(v90, ", "));
    else
        v92 = string.format("%d silent", u1.N);
    end;

    if u1.Untested + u1.Testing + u1.Resting + u1.NeverProved > 0 then
        local v93 = {};

        for _, v in { "Untested", "Testing", "Resting", "NeverProved" } do
            if u1[v] > 0 then
                table.insert(v93, string.format("%d %s", u1[v], u3[v]));
            end;
        end;

        v92 = v92 .. "; unproven when taken: " .. table.concat(v93, ", ");
    end;

    if u1.Described > 0 then
        local v94;

        if u1.Hitch > 0 then
            local v95 = {};

            if u1.FrameMax > 0 then
                table.insert(v95, string.format("longest frame %.2f s", u1.FrameMax));
            end;

            if math.abs(u1.DriftMax) >= u1.DRIFT then
                local string_format = string.format;
                local math_abs_ret = math.abs(u1.DriftMax);
                table.insert(v95, string_format("mixer clock %.2f s %s", math_abs_ret, u1.DriftMax > 0 and "behind" or "ahead"));
            end;

            v94 = string.format("hitch in %d (%s)", u1.Hitch, table.concat(v95, ", "));
        else
            v94 = "no hitch";
        end;

        local string_format = string.format;
        local THi = u1.THi;
        local string_format_ret = string.format("%.1f", u1.TLo);
        local string_format_ret2 = string.format("%.1f", THi);

        if string_format_ret ~= string_format_ret2 then
            string_format_ret = string_format_ret .. "-" .. string_format_ret2;
        end;

        local HeldHi = u1.HeldHi;
        local string_format_ret3 = string.format("%d", u1.HeldLo);
        local string_format_ret4 = string.format("%d", HeldHi);

        if string_format_ret3 ~= string_format_ret4 then
            string_format_ret3 = string_format_ret3 .. "-" .. string_format_ret4;
        end;

        local GrowHi = u1.GrowHi;
        local string_format_ret5 = string.format("%d", u1.GrowLo);
        local string_format_ret6 = string.format("%d", GrowHi);

        if string_format_ret5 ~= string_format_ret6 then
            string_format_ret5 = string_format_ret5 .. "-" .. string_format_ret6;
        end;

        local ShortHi = u1.ShortHi;
        local string_format_ret7 = string.format("%d", u1.ShortLo);
        local string_format_ret8 = string.format("%d", ShortHi);

        if string_format_ret7 ~= string_format_ret8 then
            string_format_ret7 = string_format_ret7 .. "-" .. string_format_ret8;
        end;

        local UseHi = u1.UseHi;
        local string_format_ret9 = string.format("%d", u1.UseLo);
        local string_format_ret10 = string.format("%d", UseHi);

        if string_format_ret9 ~= string_format_ret10 then
            string_format_ret9 = string_format_ret9 .. "-" .. string_format_ret10;
        end;

        v92 = v92 .. string_format("; at %s s into the run; held %s, growing %s, short %s, in use %s; %s", string_format_ret, string_format_ret3, string_format_ret5, string_format_ret7, string_format_ret9, v94);
    end;

    if u1.N > u1.Described then
        v92 = v92 .. string.format("; %d not described (an error)", u1.N - u1.Described);
    end;

    local math_min_ret = math.min(u1.NOTES, u1.Described, #u1.Ring);

    if math_min_ret > 0 then
        local v96 = {};

        for i = math_min_ret, 1, -1 do
            local v97 = u1.Ring[(u1.Next - 1 - i) % u1.RING + 1];
            local v98;

            if v97 and v97.Run == u1.Run then
                local v99 = described(v97);
                table.insert(v96, v99);
                v98 = i;
            else
                v98 = i;
            end;
        end;

        v92 = v92 .. (math_min_ret >= u1.Described and "; one by one: " or string.format("; the last %d one by one: ", math_min_ret)) .. table.concat(v96, " ");
    end;

    return v92;
end;

function u1.Text() -- Line: 268
    -- upvalues: u1 (copy), words (copy)
    if u1.N == 0 then
        return "";
    end;

    local success, result = pcall(words);

    return not success and "" or result .. "; ";
end;

local function stats() -- Line: 276
    -- upvalues: u1 (copy), words (copy)
    local v100 = #u1.Ring;
    local v101 = u1.RING > v100 and 1 or u1.Next;
    local v102 = {};

    for i = 0, v100 - 1 do
        v102[i + 1] = table.clone(u1.Ring[(v101 - 1 + i) % v100 + 1]);
        local _ = i;
    end;

    local success, result = pcall(words);
    local v103 = {
        Ring = v102,
        Text = (u1.N <= 0 or not success) and "" or result,
        Total = u1.Total,
        Run = u1.Run,
        RunAt = u1.RunAt
    };

    for _, v in { "N", "Described", "Moved", "MovedUnproven", "NewPlayer", "NewPlayerUnproven", "Never", "NeverUnproven", "Band", "BandNotReady", "Untested", "Testing", "Resting", "NeverProved", "Hitch", "FrameMax", "DriftMax" } do
        v103[v] = u1[v];
    end;

    return v103;
end;

function u1.Stats() -- Line: 298
    -- upvalues: stats (copy)
    local success, result = pcall(stats);

    return not success and {
        Error = tostring(result)
    } or result;
end;

return u1;