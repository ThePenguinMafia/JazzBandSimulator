-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Config = require(Shared.Config);
local OwnNeed = require(Shared.OwnNeed);
local DeviceVoices = require(script.Parent:WaitForChild("DeviceVoices"));
local u1 = {
    On = false,
    Budget = nil,
    FullUntil = (-1 / 0),
    FullHold = 1,
    Test = false,
    TestDev = nil,
    Lead = nil,
    LeadWhy = nil,
    Live = 90,
    BackOff = nil,
    CBack = nil,
    LookError = nil,
    RunAt = nil,
    CBackMore = nil,
    Fixed = 0,
    Voices = DeviceVoices,
    Merged = {},
    Count = {
        Merged = 0,
        HandOver = 0,
        Choked = 0,
        Burst = 0,
        Extras = 0,
        Bass = 0,
        Kit = 0,
        Leads = 0,
        Rest = 0,
        Live = 0,
        Bumped = 0
    },
    Own = {},
    Songs = setmetatable({}, {
        __mode = "k"
    }),
    Peak = {
        N = 0,
        Band = 0,
        Held = 0,
        Ui = 0,
        Over = 0,
        Last = (-1 / 0)
    }
};
local Phone = Config.Audio.Phone;
local Lean = Phone.Lean;
local TestMode = Lean.TestMode;
local u2 = {
    Ahead = 0.04,
    Least = 8,
    ShortFor = 1,
    Look = 0.25,
    Room = true,
    RoomMost = 10,
    RoomGap = 7
};
u1.Hard = u2;
local u3 = nil;
local u4 = {};
local u5 = 0;
local u6 = false;

function u1.Setup(u7) -- Line: 117
    -- upvalues: u3 (ref), u1 (copy), DeviceVoices (copy)
    u3 = u7;

    function u7.Quiet() -- Line: 121
        -- upvalues: u1 (ref), u7 (copy)
        for i in u1.Songs do
            if i.Stopped then
                u1.Songs[i] = nil;
            elseif not i.Silent then
                return false;
            end;
        end;

        if not u7.BandIdle() then
            return false;
        end;

        local v8 = u7.Now();

        for _, v in u7.ArmPools do
            for _, v2 in v do
                if not (v2.Arm or (v2.Gate or v8 >= v2.BusyUntil)) then
                    return false;
                end;
            end;
        end;

        for _, v in u7.Held.All do
            if v8 < v.BusyUntil or (v.Pending or v.Arm) then
                return false;
            end;
        end;

        return true;
    end;

    function u7.HeldOk() -- Line: 148
        -- upvalues: u7 (copy)
        local v9 = 0;

        for _, v in u7.Held.All do
            v9 = v9 + (v.State == "Ok" and 1 or 0);
        end;

        return v9;
    end;

    DeviceVoices.Setup(u7);
    u1.Watch();
end;

local u10 = nil;

local function uiBusy(p11, p12) -- Line: 179
    -- upvalues: u3 (ref)
    local v13 = 0;

    for _, v in u3.UiPool do
        local v14;

        if p12 then
            v14 = math.max(p11, v.StartAt or (-1 / 0));
        else
            v14 = p11;
        end;

        if v14 < v.BusyUntil and (v.StartAt or (-1 / 0)) <= v14 then
            if p12 then
                local v15 = 0;

                for _, v2 in u3.UiPool do
                    if v14 < v2.BusyUntil and (v2.StartAt or (-1 / 0)) <= v14 then
                        v15 = v15 + 1;
                    end;
                end;

                v13 = math.max(v13, v15);
            else
                v13 = v13 + 1;
            end;
        end;
    end;

    return v13;
end;

u1.UiBusy = uiBusy;

local function uiOver() -- Line: 202
    -- upvalues: uiBusy (copy), u3 (ref), Lean (copy)
    local v16 = uiBusy(u3.Now(), true) - Lean.Reserve;

    return math.max(0, v16);
end;

function u1.Band(p17, p18) -- Line: 205
    -- upvalues: u10 (ref), u1 (copy), Phone (copy), Lean (copy), uiBusy (copy), u3 (ref)
    local v19 = (u10() or (u1.Budget or Phone.Budget)) - Lean.System - Lean.Reserve - p18;
    local v20 = uiBusy(u3.Now(), true) - Lean.Reserve;
    local v21 = v19 - math.max(0, v20) - u1.Fixed;

    if not u1.Budget then
        v21 = math.min(v21, Phone.Levels[1].TouchVoices or Phone.Levels[1].Voices);
    end;

    local v22 = table.find(Phone.Levels, p17) or 1;

    return math.floor(v21 * (Lean.Shares[v22] or 1));
end;

local function busyIn(p23, p24, p25) -- Line: 216
    local v26 = 0;

    for _, v in p23 do
        for _, v2 in v do
            if p24 < v2.BusyUntil and not (v2.Gate or (v2.Arm or (v2.GaveWay or (v2.StartAt or (-1 / 0)) > p25))) then
                v26 = v26 + 1;
            end;
        end;
    end;

    return v26;
end;

function u1.BusyAt(p27) -- Line: 231
    -- upvalues: u1 (copy), u2 (copy), busyIn (copy), u3 (ref)
    local v28;

    if u1.On then
        v28 = p27 + u2.Ahead;
    else
        v28 = p27;
    end;

    return busyIn(u3.Pools, p27, v28) + busyIn(u3.ArmPools, p27, v28);
end;

local function soundingIn(p29, p30) -- Line: 238
    local v31 = 0;

    for _, v in p29 do
        for _, v2 in v do
            if p30 < v2.BusyUntil and not (v2.Gate or (v2.Arm or (v2.StartAt or (-1 / 0)) > p30)) then
                v31 = v31 + 1;
            end;
        end;
    end;

    return v31;
end;

local function plain(p32, p33) -- Line: 251
    local v34;

    if p32 == nil then
        v34 = false;
    else
        if p33 then
            p33 = p33.Kind or (p33.LegIn or p33.LegOut);
        end;

        v34 = not p33;
    end;

    return v34;
end;

local function sweep(p35) -- Line: 255
    -- upvalues: u4 (copy), u1 (copy)
    for i, v in u4 do
        local v36 = i;
        local v37 = v;

        for i2 = #v, 1, -1 do
            local v38 = v37[i2];
            local v39;

            if v38.V.Handle == v38.H and (v38.V.Pending and v38.At >= p35 - 1) then
                v39 = i2;
            else
                table.remove(v37, i2);
                v39 = i2;
            end;
        end;

        if #v37 == 0 then
            u4[v36] = nil;
        end;
    end;

    for i, v in u1.Merged do
        if v.Handle ~= i then
            u1.Merged[i] = nil;
        end;
    end;
end;

function u1.Merge(p40, p41, p42, p43, p44, p45, p46, p47) -- Line: 276
    -- upvalues: u4 (copy), Lean (copy), u3 (ref), u1 (copy)
    local v48;

    if p44 == nil then
        v48 = false;
    else
        if p47 then
            p47 = p47.Kind or (p47.LegIn or p47.LegOut);
        end;

        v48 = not p47;
    end;

    if not v48 then
        return nil;
    end;

    local v49 = u4[p40 .. ":" .. p41];

    for i = #(v49 or {}), 1, -1 do
        local v50 = v49[i];
        local V = v50.V;
        local v51;

        if V.Handle == v50.H and (V.Pending and not V.Releasing) then
            if math.abs(v50.At - p43) <= Lean.Merge.Start and (math.abs(v50.Dur - p44) <= Lean.Merge.Length and math.abs(v50.Speed / p42 - 1) <= Lean.Merge.Pitch) then
                local math_sqrt_ret = math.sqrt((V.Base or 0) ^ 2 + p45 ^ 2);
                V.Base = math_sqrt_ret;
                V.Want = math_sqrt_ret;
                u3.SetVol(V, math_sqrt_ret * (V.Gain or 1) * (V.Shape or 1));
                V.Prio = math.max(V.Prio or 0, p46);

                if V.EndAt and p43 + p44 > V.EndAt then
                    V.BusyUntil = V.BusyUntil + (p43 + p44 - V.EndAt);
                    V.EndAt = p43 + p44;
                end;

                u1.Merged[v50.H] = V;
                local Count = u1.Count;
                Count.Merged = Count.Merged + 1;

                return v50.H;
            end;

            v51 = i;
        else
            table.remove(v49, i);
            v51 = i;
        end;
    end;

    return nil;
end;

function u1.Add(p52, p53, p54, p55, p56, p57, p58, p59) -- Line: 304
    -- upvalues: u4 (copy), u5 (ref), sweep (copy), u3 (ref)
    if p52 then
        local v60;

        if p58 == nil then
            v60 = false;
        else
            if p59 then
                p59 = p59.Kind or (p59.LegIn or p59.LegOut);
            end;

            v60 = not p59;
        end;

        if v60 then
            local v61 = p54 .. ":" .. p55;
            local v62 = u4[v61];

            if not v62 then
                v62 = {};
                u4[v61] = v62;
            end;

            table.insert(v62, {
                H = p52,
                V = p53,
                At = p57,
                Dur = p58,
                Speed = p56
            });
            u5 = u5 + 1;

            if u5 % 256 == 0 then
                sweep(u3.Now());
            end;
        end;
    end;
end;

function u1.HandOver(p63, p64) -- Line: 323
    -- upvalues: u1 (copy), u3 (ref), Lean (copy)
    if not (u1.On and (p63 and not u1.Merged[p63])) then
        return;
    end;

    local v65 = u3.Handles[p63];

    if not (v65 and (v65.Handle == p63 and not (v65.Expr or (v65.Links or (v65.Releasing or (v65.Gate or not (v65.EndAt and (v65.EndAt > p64 - u3.Release0 and (v65.StartAt or (-1 / 0)) < p64 - 0.03)))))))) then
        return;
    end;

    v65.EndAt = math.min(v65.EndAt, p64);
    v65.ReleaseTime = Lean.HandOver;
    local v66 = u3.Now();
    v65.BusyUntil = math.max(v66, v65.EndAt) + Lean.HandOver + 0.02;
    local Count = u1.Count;
    Count.HandOver = Count.HandOver + 1;
end;

function u1.Choke(p67, p68) -- Line: 339
    -- upvalues: u1 (copy), u3 (ref)
    if not (u1.On and p67) then
        return;
    end;

    local v69 = u3.Handles[p67];

    if not (v69 and (v69.Handle == p67 and not (v69.Releasing or v69.EndAt and v69.EndAt <= p68))) then
        return;
    end;

    u3.Release(p67, p68);
    local Count = u1.Count;
    Count.Choked = Count.Choked + 1;
end;

local function lines(p70) -- Line: 356
    local v71 = false;

    for _, v in p70 or {} do
        if v ~= "Line" then
            return false;
        end;

        v71 = true;
    end;

    return v71;
end;

function u1.Wants(p72, p73) -- Line: 366
    -- upvalues: u3 (ref), u1 (copy), Phone (copy), Lean (copy), u10 (ref), OwnNeed (copy)
    local Held = u3.Held;
    local v74 = (u1.Budget or Phone.Budget) - Lean.System - Lean.Reserve - Phone.Least;
    local v75 = u10();

    if v75 then
        local v76 = false;

        for _, v in p73 or {} do
            if v ~= "Line" then
                v76 = false;
                break;
            end;

            v76 = true;
        end;

        if v76 then
            v74 = math.max(v74, v75 - Lean.System - Lean.Reserve - Phone.Least);
        end;
    end;

    Held.Ceiling = v74;

    return OwnNeed.Wants(p72, p73, Held.FIRST, Held.MOST, v74);
end;

function u1.Measured(p77, p78, p79, p80) -- Line: 378
    -- upvalues: u1 (copy), u3 (ref)
    u1.Budget = p77;

    if p79 then
        u3.Held.NoProof = true;
    end;

    print("[JBS] audio: " .. tostring(p80));

    for _, v in u3.Held.All do
        u3.Held.Suspect(v, u3.Now());
    end;
end;

function u1.SetOn(p81) -- Line: 394
    -- upvalues: u1 (copy), u3 (ref), DeviceVoices (copy)
    u1.On = p81;

    if not u3 then
        return;
    end;

    u3.Held.Lean = p81;
    local v82;

    if p81 then
        v82 = DeviceVoices.NoSignal == true;
    else
        v82 = p81;
    end;

    u3.Held.NoProof = v82;

    if not p81 then
        DeviceVoices.Cancel();
    end;
end;

local u83 = nil;
local u84 = nil;

function u1.Step() -- Line: 408
    -- upvalues: u1 (copy), DeviceVoices (copy), u3 (ref), u83 (ref), u84 (ref)
    if u1.On and DeviceVoices.State ~= "Done" then
        local success, result = pcall(DeviceVoices.Step, os.clock());

        if not success then
            pcall(DeviceVoices.Stop);
            warn("[JBS] audio: the device voice test stopped:", result);
        end;
    end;

    if u1.On and u3 then
        debug.profilebegin("JBS LeanPeak");
        local success, result = pcall(u83, u3.Now());
        debug.profileend();

        if not success then
            u84(result);
        end;
    end;
end;

local u85 = {
    BASS = "Bass",
    DRUMS = "Kit",
    ALTO_LEAD = "Leads",
    TRUMPET_1 = "Leads",
    TROMBONE_1 = "Leads"
};

function u1.Scan(p86, p87, p88, p89, p90) -- Line: 456
    local v91 = 0;
    local v92 = nil;
    local v93 = nil;
    local v94 = 0;

    for i = #p86, 1, -1 do
        local v95 = p86[i];
        local v96 = p87[v95.Handle];
        local v97;

        if v96 and (v96.Handle == v95.Handle and v96.Pending) then
            if math.abs(v95.At - p88) <= p90 then
                v94 = v94 + 1;

                if v95.Chair == p89 then
                    v91 = v91 + 1;
                end;

                v95.Prio = math.max(v95.Prio, v96.Prio or 0);

                if v92 == nil or v95.Prio < v92.Prio then
                    v97 = i;
                    v93 = v97;
                    v92 = v95;
                    local v98 = v97;
                    v97 = v93;
                    v98 = v93;
                    v93 = v97;
                else
                    v97 = i;
                end;
            else
                v97 = i;
            end;
        else
            table.remove(p86, i);

            if v93 then
                v93 = v93 - 1;
            end;

            v97 = i;
        end;
    end;

    return v94, v91, v92, v93;
end;

function u1.Skipped(p99, p100) -- Line: 481
    -- upvalues: u1 (copy), u85 (copy)
    local v101 = (p100 or 0) >= u1.Live and "Live" or (u85[p99] or "Rest");
    local Count = u1.Count;
    Count[v101] = Count[v101] + 1;
end;

function u1.Full(p102, p103) -- Line: 488
    -- upvalues: u1 (copy), u3 (ref)
    if u1.BusyAt(p102) < p103 then
        return false;
    end;

    u1.FullUntil = u3.Now() + u1.FullHold;

    return true;
end;

function u1.Bump(p104, p105, p106) -- Line: 505
    -- upvalues: u3 (ref), Lean (copy), u1 (copy), u2 (copy)
    local v107 = u3.Now();
    local Warm = u3.Warm;
    local v108;

    if Warm and Warm.ReadAt then
        local v109 = os.clock() - Warm.ReadAt;
        v108 = math.clamp(v109, 0, 0.5);
    else
        v108 = Warm and Warm.Frame or 0.016666666666666666;
    end;

    local v110 = v107 + 0.03 + v108;

    if Lean.MistakePrio <= p105 then
        p105 = math.min(p105, u1.Live);
    end;

    local v111;

    if u1.On then
        v111 = p106 + u2.Ahead;
    else
        v111 = p106;
    end;

    local v112 = (1 / 0);
    local v113 = nil;
    local v114 = nil;

    for i, v in p104 do
        local v115 = u3.Handles[v.Handle];

        if v115 and (v115.Handle == v.Handle and (v115.Pending and not (v115.GaveWay or (v115.Gate or (v115.Arm or p106 >= v115.BusyUntil))))) then
            local v116 = v115.StartAt or v.At;
            local math_max_ret = math.max(v.Prio, v115.Prio or 0);

            if math_max_ret < p105 and (v116 <= v111 and v110 < v116) then
                local v117 = math_max_ret * 1000 + (u1.Merged[v.Handle] and 500 or 0) - (v116 - v107);

                if v117 < v112 then
                    v114 = i;
                    v113 = v;
                    v112 = v117;
                end;
            end;
        end;
    end;

    if not v113 then
        return false;
    end;

    u3.SetVol(u3.Handles[v113.Handle], 0);
    u3.Cancel(v113.Handle);
    table.remove(p104, v114);
    local Count = u1.Count;
    Count.Bumped = Count.Bumped + 1;
    u1.Skipped(v113.Chair, v113.Prio);

    return true;
end;

local u118 = setmetatable({}, {
    __mode = "k"
});
u1.OrderCache = u118;

local function nextChair(p119, p120) -- Line: 548
    local v121 = p119[p120 == nil and 1 or (p119.At[p120] or #p119) + 1];

    if v121 == nil then
        return nil;
    end;

    return v121, p119.Part[v121];
end;

function u1.Order(p122, p123, p124) -- Line: 555
    -- upvalues: u1 (copy), u3 (ref), u118 (copy), nextChair (copy)
    if not (u1.On and (u3 and u1.FullUntil > u3.Now())) then
        return p122;
    end;

    local v125 = u118[p122];
    local v126;

    if v125 == nil then
        v126 = false;
    else
        v126 = v125.Mine == p123;
    end;

    if v126 then
        local v127 = 0;

        for i, v in p122 do
            v127 = v127 + 1;

            if v125.Part[i] ~= v then
                v126 = false;
                break;
            end;
        end;

        if v126 then
            v126 = v127 == #v125;
        end;
    end;

    if not v126 then
        v125 = {
            Mine = p123,
            Part = {},
            At = {}
        };
        local u128 = {};

        for i, v in p122 do
            table.insert(v125, i);
            v125.Part[i] = v;
            u128[i] = i == p123 and (1 / 0) or p124(i, i, nil, v.Instrument);
        end;

        table.sort(v125, function(p129, p130) -- Line: 580
            -- upvalues: u128 (copy)
            if u128[p129] == u128[p130] then
                return p129 < p130;
            end;

            return u128[p129] > u128[p130];
        end);

        for i = 1, #v125 do
            v125.At[v125[i]] = i;
            local _ = i;
        end;

        u118[p122] = v125;
    end;

    return nextChair, v125, nil;
end;

function u1.TestBudget(p131, p132, p133) -- Line: 612
    -- upvalues: TestMode (copy)
    local v134 = p133 or TestMode;

    if type(p131) ~= "number" or (p131 ~= p131 or (p131 <= 0 or type(p132) ~= "number")) then
        return nil, nil;
    end;

    local MarginLeast = v134.MarginLeast;
    local math_ceil_ret = math.ceil(v134.Margin * p131);
    local math_max_ret = math.max(MarginLeast, math_ceil_ret);
    local v135 = math.floor(p131) - math_max_ret;
    local math_min_ret = math.min(v135, v134.Most);

    if math_min_ret <= p132 then
        return nil, math_max_ret;
    end;

    return math_min_ret, math_max_ret;
end;

u10 = function() -- Line: 626
    -- upvalues: u1 (copy), DeviceVoices (copy)
    if u1.On and (u1.Test and (u1.Budget and not u1.BackOff)) then
        return u1.TestBudget(DeviceVoices.Limit, u1.Budget);
    end;

    return nil;
end;

local function heldYield() -- Line: 634
    -- upvalues: u3 (ref)
    if u3 and u3.CapNow then
        local _, v136, v137 = u3.CapNow();

        if v136 then
            return v136, v137 or 0;
        end;
    end;

    return u3 and #u3.Held.All or 0, 0;
end;

function u1.RoomFloor(p138) -- Line: 653
    -- upvalues: u2 (copy), u1 (copy), u3 (ref), DeviceVoices (copy), uiBusy (copy)
    if not (u2.Room and (u1.On and (u3 and u1.Budget))) then
        return nil, nil;
    end;

    local Limit = DeviceVoices.Limit;

    if type(Limit) ~= "number" or (Limit ~= Limit or Limit <= 0) then
        return nil, nil;
    end;

    local v139 = math.floor(Limit) - u2.RoomGap - (p138 or 0) - uiBusy(u3.Now(), true) - u1.Fixed;
    local Least = u2.Least;
    local math_min_ret = math.min(u2.RoomMost, v139);

    return math.max(Least, math_min_ret), v139;
end;

function u1.Least(p140, p141) -- Line: 681
    -- upvalues: Phone (copy), u1 (copy), u2 (copy), u10 (ref), TestMode (copy), Lean (copy), uiBusy (copy), u3 (ref)
    if (p141 or 0) > 0 then
        return Phone.Least;
    end;

    local v142 = u1.RoomFloor(p140);

    if not v142 then
        if u1.On then
            v142 = u2.Least;
        else
            v142 = Phone.Least;
        end;
    end;

    local v143 = u10();

    if not v143 then
        return v142;
    end;

    local Least = TestMode.Least;
    local v144 = v143 - Lean.System - Lean.Reserve - (p140 or 0);
    local v145 = uiBusy(u3.Now(), true) - Lean.Reserve;
    local v146 = v144 - math.max(0, v145);
    local math_min_ret = math.min(Least, v146);

    return math.max(v142, math_min_ret);
end;

function u1.Press(p147, p148) -- Line: 696
    local v149 = (tonumber(p147) or 0.25) + 0.1;
    local v150 = -(tonumber(p148) or 0);

    return v149 + math.max(0, v150);
end;

local u151 = 0;

local function peakReset() -- Line: 707
    -- upvalues: u1 (copy)
    local Peak = u1.Peak;
    Peak.N = 0;
    Peak.Band = 0;
    Peak.Held = 0;
    Peak.Ui = 0;
    Peak.Over = 0;
    Peak.Last = (-1 / 0);
    Peak.Tracks = nil;
end;

function u1.RunLead(p152, p153, p154) -- Line: 712
    -- upvalues: u1 (copy), TestMode (copy), u151 (ref), u3 (ref)
    local v155;

    if u1.On and (u1.Test and (p152 and not u1.CBack)) then
        v155 = math.max(TestMode.Lead, p153 or 0);
    else
        v155 = nil;
    end;

    u1.LeadWhy = nil;

    if u1.On and (u1.Test and (p152 and u1.CBack)) then
        u1.LeadWhy = "backed off: " .. u1.CBack;
    end;

    if v155 and (p154 and p154 <= v155) then
        u1.LeadWhy = string.format("your timing value needs %.2f s ahead, no shorter than today\'s %.2f", p153 or 0, p154);
        v155 = nil;
    end;

    u1.Lead = v155;
    local Peak = u1.Peak;
    Peak.N = 0;
    Peak.Band = 0;
    Peak.Held = 0;
    Peak.Ui = 0;
    Peak.Over = 0;
    Peak.Last = (-1 / 0);
    Peak.Tracks = nil;
    u151 = u3 and u3.Held and (u3.Held.Miss or 0) or 0;
    local v156;

    if u3 then
        v156 = u3.Now();
    else
        v156 = nil;
    end;

    u1.RunAt = v156;

    return v155;
end;

local u157 = nil;
local u158 = 0;
local u159 = (-1 / 0);

local function readSwitch() -- Line: 734
    -- upvalues: u1 (copy), Players (copy), TestMode (copy), u157 (ref), u159 (ref), u158 (ref), heldYield (copy), u151 (ref), u3 (ref)
    local Test = u1.Test;
    local LocalPlayer = Players.LocalPlayer;
    local v160;

    if LocalPlayer == nil then
        v160 = false;
    else
        v160 = LocalPlayer:GetAttribute(TestMode.Attribute) == true;
    end;

    if u1.TestDev == nil then
        u1.Test = v160 == true;
    else
        u1.Test = u1.TestDev == true;
    end;

    if u1.Test ~= Test then
        u1.BackOff = nil;
        u1.CBack = nil;
        u1.CBackMore = nil;
        u157 = nil;
        u159 = (-1 / 0);
        u158 = select(2, heldYield());
        u151 = u3 and u3.Held and (u3.Held.Miss or 0) or 0;
        print(string.format("[JBS] audio: phone mix test mode %s (%s)%s", u1.Test and "ON" or "off", u1.TestDev == nil and "the owner\'s switch" or "Studio test", not u1.Test and ": today\'s numbers, the band\'s at once and your part\'s from your next song" or string.format(": the band\'s share from the measured limit less a margin (%d%%, at least %d) at once; a one-line part of yours %.2f s ahead, with its held voices sized for it, from your next song", math.floor(TestMode.Margin * 100 + 0.5), TestMode.MarginLeast, TestMode.Lead)));
    end;
end;

function u1.Watch() -- Line: 755
    -- upvalues: Players (copy), u6 (ref), TestMode (copy), readSwitch (copy)
    local LocalPlayer = Players.LocalPlayer;

    if u6 or not LocalPlayer then
        return;
    end;

    u6 = true;
    LocalPlayer:GetAttributeChangedSignal(TestMode.Attribute):Connect(readSwitch);
    readSwitch();
end;

function u1.SetTestDev(p161) -- Line: 766
    -- upvalues: u1 (copy), readSwitch (copy)
    if p161 ~= true and p161 ~= false then
        p161 = nil;
    end;

    u1.TestDev = p161;
    readSwitch();
end;

local function backOff(p162, p163, p164) -- Line: 776
    -- upvalues: u1 (copy)
    if not p162 then
        u1.BackOff = p163;
        print("[JBS] audio: phone mix test mode backs off B: the band goes back to today\'s share for the rest of your visit (" .. p163 .. "; turn the switch off and on to try again)");

        return;
    end;

    u1.CBack = p163;
    u1.CBackMore = p164;
    print("[JBS] audio: phone mix test mode backs off C: " .. (u1.Lead and "your one-line part goes back to today\'s lead and held voices from your next song (" or "C stays off from your next song (this run was not given C; ") .. p163 .. (p164 or "") .. "; turn the switch off and on to try again)");
end;

u83 = function(p165) -- Line: 788
    -- upvalues: u1 (copy), soundingIn (copy), u3 (ref), Lean (copy), DeviceVoices (copy), u10 (ref), u159 (ref), u2 (copy), u158 (ref), u157 (ref), u151 (ref)
    local Peak = u1.Peak;
    local v166 = soundingIn(u3.Pools, p165) + soundingIn(u3.ArmPools, p165);
    local v167 = #u3.Held.All;
    local v168 = 0;

    for _, v in u3.UiPool do
        if p165 < v.BusyUntil and (v.StartAt or (-1 / 0)) <= p165 then
            v168 = v168 + 1;
        end;
    end;

    local v169 = v166 + v167 + Lean.System + v168 + u1.Fixed;

    if Peak.N < v169 then
        Peak.N = v169;
        Peak.Band = v166;
        Peak.Held = v167;
        Peak.Ui = v168;
        local v170;

        if u1.Fixed > 0 then
            v170 = u1.Fixed;
        else
            v170 = nil;
        end;

        Peak.Tracks = v170;
    end;

    local Limit = DeviceVoices.Limit;
    local v171 = p165 - Peak.Last;

    if type(Limit) == "number" and (Limit <= v169 and (v171 > 0 and v171 < 0.25)) then
        Peak.Over = Peak.Over + v171;
    end;

    Peak.Last = p165;

    if not u1.Test then
        return;
    end;

    local v172 = u10() ~= nil;

    if p165 - u159 >= u2.Look then
        u159 = p165;
        local v173, v174;

        if u3 and u3.CapNow then
            local _, v175, v176 = u3.CapNow();

            if v175 then
                v173 = v176 or 0;
            elseif u3 then
                v174 = #u3.Held.All;
                v173 = 0;
            else
                v173 = 0;
            end;
        elseif u3 then
            v174 = #u3.Held.All;
            v173 = 0;
        else
            v173 = 0;
        end;

        if v172 and u158 < v173 then
            u1.BackOff = "a note of yours went silent";
            print("[JBS] audio: phone mix test mode backs off B: the band goes back to today\'s share for the rest of your visit (a note of yours went silent; turn the switch off and on to try again)");
            v172 = false;
        end;

        u158 = v173;
    end;

    if v172 and (u3.Held.Short or 0) > 0 then
        u157 = u157 or p165;

        if p165 - u157 >= u2.ShortFor then
            local string_format_ret, _ = string.format("a held voice of yours could not get in for %g s", u2.ShortFor);
            u1.BackOff = string_format_ret;
            print("[JBS] audio: phone mix test mode backs off B: the band goes back to today\'s share for the rest of your visit (" .. string_format_ret .. "; turn the switch off and on to try again)");
        end;
    else
        u157 = nil;
    end;

    local v177 = u3.Held.Miss or 0;

    if u1.Lead and (not u1.CBack and u151 < v177) then
        local v178 = 0;

        for _, v in u3.Held.All do
            v178 = v178 + (v.OkAt == (-1 / 0) and 1 or 0);
        end;

        local string_format_ret = string.format(", %.1f s after your song began, with %d of your %d held voices not yet proven", p165 - (u1.RunAt or p165), v178, #u3.Held.All);
        u1.CBack = "a note of yours found no free held voice";
        u1.CBackMore = string_format_ret;
        print("[JBS] audio: phone mix test mode backs off C: " .. (u1.Lead and "your one-line part goes back to today\'s lead and held voices from your next song (" or "C stays off from your next song (this run was not given C; ") .. "a note of yours found no free held voice" .. (string_format_ret or "") .. "; turn the switch off and on to try again)");
    end;

    u151 = v177;
end;

u84 = function(p179) -- Line: 845
    -- upvalues: u1 (copy)
    if not u1.LookError then
        u1.LookError = tostring(p179);
        warn("[JBS] audio: point 13\'s device peak and back-off check failed (the peak stops counting; test mode backs off):", p179);
    end;

    if u1.Test then
        if not u1.BackOff then
            u1.BackOff = "the back-off check failed";
            print("[JBS] audio: phone mix test mode backs off B: the band goes back to today\'s share for the rest of your visit (the back-off check failed; turn the switch off and on to try again)");
        end;

        if not u1.CBack then
            u1.CBack = "the back-off check failed";
            u1.CBackMore = nil;
            print("[JBS] audio: phone mix test mode backs off C: " .. (u1.Lead and "your one-line part goes back to today\'s lead and held voices from your next song (" or "C stays off from your next song (this run was not given C; ") .. "the back-off check failed; turn the switch off and on to try again)");
        end;
    end;
end;

function u1.PeakText() -- Line: 861
    -- upvalues: u1 (copy), DeviceVoices (copy), Lean (copy)
    local Peak = u1.Peak;
    local Limit = DeviceVoices.Limit;

    return string.format("; device peak %d of %s since your song began (band %d, held %d, system %d, busy UI %d%s), %.1f s at or over it", Peak.N, type(Limit) ~= "number" and "its limit (not measured)" or string.format("its limit %d", Limit), Peak.Band, Peak.Held, Lean.System, Peak.Ui, not Peak.Tracks and "" or string.format(", tracks %d", Peak.Tracks), Peak.Over);
end;

function u1.TestText() -- Line: 870
    -- upvalues: u1 (copy), DeviceVoices (copy), u3 (ref)
    if not u1.Test then
        return "";
    end;

    local Limit = DeviceVoices.Limit;
    local v180, v181;

    if u1.Budget and type(Limit) == "number" then
        v180, v181 = u1.TestBudget(Limit, u1.Budget);
    else
        v180 = nil;
        v181 = nil;
    end;

    local v182, v183;

    if u3 and u3.CapNow then
        local v184, v185;
        v184, v182, v185 = u3.CapNow();

        if v182 then
            v183 = v185 or 0;
        else
            v182 = u3 and #u3.Held.All or 0;
            v183 = 0;
        end;
    else
        v182 = u3 and #u3.Held.All or 0;
        v183 = 0;
    end;

    local v186;

    if u1.BackOff then
        v186 = string.format("band share: today\'s numbers, backed off for the rest of your visit (%s)", u1.BackOff);
    elseif v180 then
        v186 = string.format("band share from the limit %d less margin %d = %d (not today\'s budget %d), floor %d", Limit, v181, v180, u1.Budget, u1.Least(v182, v183));
    else
        v186 = not v181 and "band share: today\'s numbers (no measured limit)" or string.format("band share: today\'s numbers (limit %d less margin %d is no more than today\'s budget %d)", Limit, v181, u1.Budget);
    end;

    local string_format = string.format;
    local v187;

    if u1.Lead then
        v187 = string.format("%.2f s ahead this run (today 0.36), held voices sized for it%s", u1.Lead, not u1.CBack and "" or string.format("; backed off, today\'s from your next song (%s)", u1.CBack));
    elseif u1.LeadWhy then
        v187 = string.format("as today (%s)", u1.LeadWhy);
    else
        v187 = not u1.CBack and "as today (not a one-line part, or not since your last song began)" or string.format("as today from your next song (backed off: %s)", u1.CBack);
    end;

    return string_format("; TEST MODE B+C on: %s; your one-line part %s", v186, v187);
end;

function u1.SkipText() -- Line: 896
    -- upvalues: u1 (copy)
    local Count = u1.Count;

    return string.format("%d bass, %d kit, %d leads, %d rest (and %d solo or other players\' notes or mistakes); %d waiting ones cancelled for a higher part", Count.Bass, Count.Kit, Count.Leads, Count.Rest, Count.Live, Count.Bumped);
end;

function u1.CapText() -- Line: 904
    -- upvalues: u3 (ref), u1 (copy), uiBusy (copy), Lean (copy), Phone (copy), DeviceVoices (copy), u2 (copy)
    if not (u3 and u3.CapNow) then
        return "band cap: none on a PC";
    end;

    local v188, v189, v190, v191 = u3.CapNow();

    if not v188 then
        return "band cap: none (full band)";
    end;

    if not u1.On then
        return string.format("band cap %d (point 11 off)", v191);
    end;

    local v192 = uiBusy(u3.Now(), true) - Lean.Reserve;
    local math_max_ret = math.max(0, v192);
    local v193 = table.find(Phone.Levels, v188) or 1;
    local v194 = u1.Band(v188, v189);
    local v195, v196;

    if u1.Test and (u1.Budget and not u1.BackOff) then
        v195, v196 = u1.TestBudget(DeviceVoices.Limit, u1.Budget);
    else
        v195 = nil;
        v196 = nil;
    end;

    local v197 = u1.Least(v189, v190);
    local v198, v199;

    if v190 <= 0 then
        v198, v199 = u1.RoomFloor(v189);
    else
        v199 = nil;
        v198 = nil;
    end;

    local v200 = not v199 and 0 or uiBusy(u3.Now(), true);
    local string_format = string.format;
    local v201;

    if v195 then
        v201 = string.format("test mode: limit %d less margin %d = %d", DeviceVoices.Limit, v196, v195);
    else
        v201 = string.format("budget %d%s", u1.Budget or Phone.Budget, u1.Budget and "" or " not measured");
    end;

    return string_format("band cap %d (%s less %d system, %d reserve, %d held%s: %d%s; floor %d%s%s%s)", v191, v201, Lean.System, Lean.Reserve, v189, math_max_ret <= 0 and "" or string.format(", %d ui", math_max_ret), v194, v193 <= 1 and "" or string.format(" at level %d", v193), v197, not v199 and "" or string.format(" (room: limit %d less %d, %d held%s: %d%s)", math.floor(DeviceVoices.Limit), u2.RoomGap, v189, v200 <= 0 and "" or string.format(", %d busy UI", v200), v199, v198 < v197 and "; test mode\'s floor wins" or ""), v190 <= 0 and "" or string.format("; %d given up", v190), v191 < math.max(v194 - v190, v197) and "; stepping aside for your voices" or "") .. u1.PeakText();
end;

function u1.StockText() -- Line: 943
    -- upvalues: u3 (ref)
    if not (u3 and u3.Spares) then
        return "sound players: not counted on a PC";
    end;

    local v202 = 0;
    local v203 = 0;
    local v204 = 0;

    for _, v in u3.Spares do
        v202 = v202 + #v;
    end;

    for _, v in u3.Used do
        v203 = v203 + #v;
    end;

    local v205 = 0;

    for _ in u3.Loaders do
        v205 = v205 + 1;
    end;

    for _, v in u3.Pools do
        v204 = v204 + #v;
    end;

    for _, v in u3.ArmPools do
        v204 = v204 + #v;
    end;

    return string.format("sound players: %d stocked (%d spare, %d played, %d loaders), %d on voices, %d fading out", v202 + v203 + v205, v202, v203, v205, v204, #u3.Retiring);
end;

function u1.LogText(p206) -- Line: 971
    -- upvalues: u3 (ref), u1 (copy)
    if not u3 then
        return "";
    end;

    local Own = u1.Own;

    return string.format("; point 12: %s; band notes skipped: %s; your notes %d cut under 40 ms, %d left out of the count, %d early taps at the tap; %s", u1.CapText(), u1.SkipText(), Own.Clipped or 0, p206 or 0, Own.Early or 0, u1.StockText());
end;

function u1.Text() -- Line: 981
    -- upvalues: u1 (copy), DeviceVoices (copy), Phone (copy)
    if not u1.On then
        return "";
    end;

    local Count = u1.Count;

    return string.format("; point 11: %s; %d doublings merged, %d hand-overs, %d strokes choked, %d mistakes left out of bursts (%d extras)", DeviceVoices.Text or "device voices: " .. string.lower(DeviceVoices.State) .. ", budget " .. tostring(u1.Budget or Phone.Budget), Count.Merged, Count.HandOver, Count.Choked, Count.Burst, Count.Extras) .. u1.TestText();
end;

function u1.Stats() -- Line: 992
    -- upvalues: u1 (copy), DeviceVoices (copy), u10 (ref), heldYield (copy), u2 (copy), u3 (ref)
    local table_clone_ret = table.clone(u1.Count);
    local Budget = u1.Budget;
    local Limit = DeviceVoices.Limit;
    local NoSignal = DeviceVoices.NoSignal;
    local State = DeviceVoices.State;
    local Why = DeviceVoices.Why;
    table_clone_ret.On = u1.On;
    table_clone_ret.Budget = Budget;
    table_clone_ret.Limit = Limit;
    table_clone_ret.NoSignal = NoSignal;
    table_clone_ret.State = State;
    table_clone_ret.Why = Why;
    local Test = u1.Test;
    local TestDev = u1.TestDev;
    local v207 = u10();
    local v208 = u1.Least(heldYield());
    local Lead = u1.Lead;
    table_clone_ret.Test = Test;
    table_clone_ret.TestDev = TestDev;
    table_clone_ret.TestBudget = v207;
    table_clone_ret.Least = v208;
    table_clone_ret.Lead = Lead;

    if u1.On then
        local Peak = u1.Peak;
        local CBack = u1.CBack;
        local N = Peak.N;
        local Band = Peak.Band;
        local Held = Peak.Held;
        local Ui = Peak.Ui;
        local Over = Peak.Over;
        table_clone_ret.BackOff = u1.BackOff;
        table_clone_ret.CBack = CBack;
        table_clone_ret.Peak = N;
        table_clone_ret.PeakBand = Band;
        table_clone_ret.PeakHeld = Held;
        table_clone_ret.PeakUi = Ui;
        table_clone_ret.PeakOver = Over;
        local CBackMore = u1.CBackMore;
        table_clone_ret.LookError = u1.LookError;
        table_clone_ret.CBackMore = CBackMore;

        if u2.Room then
            local l_select = select;
            local RoomFloor = u1.RoomFloor;
            local v209;

            if u3 and u3.CapNow then
                local v210, v211;
                v210, v209, v211 = u3.CapNow();

                if not v209 then
                    v209 = u3 and #u3.Held.All or 0;
                end;
            else
                v209 = u3 and #u3.Held.All or 0;
            end;

            table_clone_ret.Room = l_select(2, RoomFloor(v209));
        end;
    end;

    return table_clone_ret;
end;

return u1;