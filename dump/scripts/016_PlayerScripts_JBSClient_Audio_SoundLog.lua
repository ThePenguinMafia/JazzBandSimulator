-- Decompiled with Potassium's decompiler.

local u1 = {
    On = false,
    Tap = nil,
    MaxDb = -1,
    OVER = 0.8912509381337456,
    CHECKS = 6,
    PENDING = 64,
    GIVE_UP = 120,
    KEEP = 16,
    SLOW = 3,
    WINDOW = 10,
    RING = 128,
    Spare = 0,
    Played = 0,
    Loader = 0,
    Redrop = 0,
    Over = 0,
    OverMax = 0,
    Timed = 0,
    Gone = 0,
    Next = 1,
    Total = 0,
    RunAt = nil,
    Loads = {},
    Remade = {},
    Ring = {}
};
local u2 = {};
local u3 = {};
local u4 = {};
local u5 = 1;
local u6 = nil;

local function born(p7, p8, p9) -- Line: 51
    -- upvalues: u2 (copy), u1 (copy), u3 (copy), u4 (copy)
    local v10 = #u2;

    if p7 == nil or (p8 == nil or u1.PENDING <= v10) then
        return;
    end;

    local v11 = v10 + 1;
    local v12 = p9 or os.clock();
    u2[v11] = p7;
    u3[v11] = p8;
    u4[v11] = v12;
end;

function u1.Born(p13, p14, p15, p16) -- Line: 59
    -- upvalues: born (copy)
    if p15 then
        pcall(born, p13, p14, p16);
    end;
end;

local function record(p17, p18) -- Line: 65
    -- upvalues: u1 (copy)
    local v19 = u1.Loads[p17];

    if not v19 then
        v19 = {
            N = 0,
            Max = 0
        };
        u1.Loads[p17] = v19;
    end;

    v19.N = v19.N + 1;
    v19[(v19.N - 1) % u1.KEEP + 1] = p18;

    if v19.Max < p18 then
        v19.Max = p18;
    end;

    local v20 = u1;
    v20.Timed = v20.Timed + 1;
end;

function u1.Step(p21) -- Line: 80
    -- upvalues: u1 (copy), u6 (ref), u2 (copy), u5 (ref), u4 (copy), record (copy), u3 (copy)
    local v22 = p21 or os.clock();
    local Tap = u1.Tap;

    if Tap then
        local v23 = tonumber(Tap.PeakLevel) or 0;

        if v23 ~= u6 then
            u6 = v23;

            if u1.OVER < v23 then
                local v24 = u1;
                v24.Over = v24.Over + 1;

                if u1.OverMax < v23 then
                    u1.OverMax = v23;
                end;
            end;
        end;
    end;

    local v25 = #u2;

    for i = 1, math.min(u1.CHECKS, v25) do
        if v25 < u5 then
            u5 = 1;
        end;

        local v26 = u2[u5];
        local v27 = v26.IsReady == true;
        local v28;

        if v27 or (v26.Parent == nil or v22 - u4[u5] > u1.GIVE_UP) then
            if v27 then
                record(u3[u5], v22 - u4[u5]);
            else
                local v29 = u1;
                v29.Gone = v29.Gone + 1;
            end;

            local v30 = u3[v25];
            local v31 = u4[v25];
            u2[u5] = u2[v25];
            u3[u5] = v30;
            u4[u5] = v31;
            u2[v25] = nil;
            u3[v25] = nil;
            u4[v25] = nil;
            v25 = v25 - 1;
            v28 = i;
        else
            u5 = u5 + 1;
            v28 = i;
        end;
    end;
end;

local function drop(p32, p33, p34, p35, p36) -- Line: 119
    -- upvalues: u1 (copy)
    if p32 == 3 then
        if u1.Remade[p33] and not p36 then
            local v37 = u1;
            v37.Redrop = v37.Redrop + 1;
        else
            local v38 = u1;
            v38.Loader = v38.Loader + 1;
        end;

        u1.Remade[p33] = nil;

        if p34 then
            u1.Remade[p34] = true;
        end;
    elseif p32 == 2 then
        local v39 = u1;
        v39.Played = v39.Played + 1;
    else
        local v40 = u1;
        v40.Spare = v40.Spare + 1;
    end;

    local v41 = u1;
    v41.Total = v41.Total + 1;
    u1.Ring[u1.Next] = p35 or os.clock();
    u1.Next = u1.Next % u1.RING + 1;
end;

function u1.Drop(p42, p43, p44, p45, p46) -- Line: 139
    -- upvalues: drop (copy)
    pcall(drop, p42, p43, p44, p45, p46);
end;

local function recent(p47) -- Line: 144
    -- upvalues: u1 (copy)
    local v48 = 0;

    for _, v in u1.Ring do
        if p47 - v <= u1.WINDOW then
            v48 = v48 + 1;
        end;
    end;

    return v48;
end;

function u1.Reset(p49) -- Line: 155
    -- upvalues: u1 (copy)
    u1.RunAt = p49 or os.clock();
    u1.Spare = 0;
    u1.Played = 0;
    u1.Loader = 0;
    u1.Redrop = 0;
    u1.Over = 0;
    u1.OverMax = 0;
    u1.Timed = 0;
    u1.Gone = 0;
    table.clear(u1.Loads);
end;

function u1.Clear() -- Line: 162
    -- upvalues: u1 (copy), u2 (copy), u3 (copy), u4 (copy), u5 (ref), u6 (ref)
    u1.Reset(nil);
    u1.On = false;
    u1.Tap = nil;
    u1.RunAt = nil;
    u1.Next = 1;
    u1.Total = 0;
    u1.MaxDb = -1;
    u1.OVER = 0.8912509381337456;
    table.clear(u1.Remade);
    table.clear(u1.Ring);
    table.clear(u2);
    table.clear(u3);
    table.clear(u4);
    u5 = 1;
    u6 = nil;
end;

local function loads() -- Line: 175
    -- upvalues: u1 (copy)
    local v50 = {};
    local v51 = {};

    for i, v in u1.Loads do
        local v52 = v;

        for i2 = 1, math.min(v.N, u1.KEEP) do
            table.insert(v50, v52[i2]);
            local _ = i2;
        end;

        table.insert(v51, { i, v52.Max });
    end;

    table.sort(v50);
    table.sort(v51, function(p53, p54) -- Line: 184
        local v55;

        if p53[2] > p54[2] then
            v55 = true;
        elseif p53[2] == p54[2] then
            v55 = p53[1] < p54[1];
        else
            v55 = false;
        end;

        return v55;
    end);
    local v56;

    if #v50 > 0 then
        v56 = v50[math.ceil(#v50 / 2)];
    else
        v56 = nil;
    end;

    return v56, v51;
end;

local function words(p57) -- Line: 190
    -- upvalues: u1 (copy), loads (copy)
    local v58 = p57 or os.clock();
    local v59 = 0;

    for _, v in u1.Ring do
        if v58 - v <= u1.WINDOW then
            v59 = v59 + 1;
        end;
    end;

    local string_format = string.format;
    local v60 = u1.Spare + u1.Played + u1.Loader + u1.Redrop;
    local Spare = u1.Spare;
    local Played = u1.Played;
    local Loader = u1.Loader;
    local Redrop = u1.Redrop;
    local v61;

    if u1.RING <= v59 then
        v61 = v59 .. "+";
    else
        v61 = tostring(v59);
    end;

    local v62 = string_format("; sound log: drops %d (%d spare, %d played, %d loader, %d loader re-drop), %s in the last 10 s", v60, Spare, Played, Loader, Redrop, v61);
    local v63, v64 = loads();
    local v65;

    if v63 then
        local v66 = {};

        for i = 1, math.min(u1.SLOW, #v64) do
            v66[i] = string.format("%s %.1f", v64[i][1], v64[i][2]);
            local _ = i;
        end;

        v65 = v62 .. string.format("; made to ready %.1f s mid, %.1f max (%d timed; slowest %s)", v63, v64[1][2], u1.Timed, table.concat(v66, ", "));
    else
        v65 = v62 .. "; made to ready: none timed";
    end;

    if u1.Tap then
        return v65 .. string.format("; master over %g dBFS: %d blocks, max %s", u1.MaxDb, u1.Over, u1.Over <= 0 and "-" or string.format("%+.1f dB", math.log10(u1.OverMax) * 20));
    end;

    return v65 .. "; master tap off";
end;

function u1.Text(p67) -- Line: 217
    -- upvalues: u1 (copy), words (copy)
    if not u1.On then
        return "";
    end;

    local success, result = pcall(words, p67);

    return not success and "" or result;
end;

function u1.Stats(u68) -- Line: 226
    -- upvalues: loads (copy), u1 (copy), u2 (copy), words (copy)
    local success, result = pcall(function() -- Line: 227
        -- upvalues: u68 (ref), loads (ref), u1 (ref), u2 (ref), words (ref)
        u68 = u68 or os.clock();
        local v69, v70 = loads();
        local v71 = {};

        for i = 1, math.min(u1.SLOW, #v70) do
            v71[i] = {
                File = v70[i][1],
                Max = v70[i][2]
            };
            local _ = i;
        end;

        local v72 = {
            On = u1.On,
            Tap = u1.Tap ~= nil,
            Spare = u1.Spare,
            Played = u1.Played,
            Loader = u1.Loader,
            Redrop = u1.Redrop
        };
        local v73 = u68;
        local v74 = 0;

        for _, v in u1.Ring do
            if v73 - v <= u1.WINDOW then
                v74 = v74 + 1;
            end;
        end;

        v72.Recent = v74;
        v72.Total = u1.Total;
        v72.Over = u1.Over;
        local v75;

        if u1.Over > 0 then
            v75 = math.log10(u1.OverMax) * 20;
        else
            v75 = nil;
        end;

        v72.OverMaxDb = v75;
        v72.Timed = u1.Timed;
        v72.Gone = u1.Gone;
        v72.Pending = #u2;
        v72.MidS = v69;
        local v76;

        if v70[1] then
            v76 = v70[1][2];
        else
            v76 = nil;
        end;

        v72.MaxS = v76;
        v72.Slowest = v71;
        v72.Text = words(u68);

        return v72;
    end);

    return not success and {
        Error = tostring(result)
    } or result;
end;

function u1.Attach(u77, p78) -- Line: 246
    -- upvalues: u1 (copy)
    if type(p78) == "number" then
        u1.MaxDb = p78;
        u1.OVER = 10 ^ (p78 / 20);
    end;

    pcall(function() -- Line: 250
        -- upvalues: u77 (copy), u1 (ref)
        local v79 = u77 and u77:FindFirstChildOfClass("AudioCompressor");

        if not v79 then
            return;
        end;

        local AudioAnalyzer = Instance.new("AudioAnalyzer");
        AudioAnalyzer.Name = "MasterTap";
        pcall(function() -- Line: 257
            -- upvalues: AudioAnalyzer (copy)
            AudioAnalyzer.SpectrumEnabled = false;
        end);
        AudioAnalyzer.Parent = u77;
        local Wire = Instance.new("Wire");
        Wire.Name = "MasterTapWire";
        Wire.SourceInstance = v79;
        Wire.TargetInstance = AudioAnalyzer;
        Wire.Parent = AudioAnalyzer;
        u1.Tap = AudioAnalyzer;
    end);
    u1.On = true;
end;

return u1;