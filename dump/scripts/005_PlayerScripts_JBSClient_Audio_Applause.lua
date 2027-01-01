-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Parent = script.Parent.Parent;
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local ApplauseTiming = require(Shared.ApplauseTiming);
local Instruments = require(Shared.Instruments);
local Net = require(Shared.Net);
local SoloTurn = require(Shared.SoloTurn);
local SoloCast = require(Shared.SoloCast);
local Clock = require(Parent.Core.Clock);
local State = require(Parent.Core.State);
local AudioEngine = require(script.Parent.AudioEngine);
local v1 = {};
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = {};

local function saltOf(p6) -- Line: 39
    local v7 = 0;

    for i = 1, #p6 do
        v7 = (v7 * 31 + string.byte(p6, i)) % 9973;
        local _ = i;
    end;

    return v7;
end;

local function whistle(p8, u9) -- Line: 47
    -- upvalues: AudioEngine (copy)
    task.delay(math.max(0, p8), function() -- Line: 48
        -- upvalues: u9 (copy), AudioEngine (ref)
        if not u9 or u9() then
            AudioEngine.PlayCrowd("Whistle", 0.45, 1.04);
        end;
    end);
end;

local function live() -- Line: 56
    -- upvalues: u2 (ref), u3 (ref)
    local v10 = u2 and u2.Live;

    if u3 and (v10 and (v10.Plan and (v10.Session and v10.Session.Id == u3.Id))) then
        return v10;
    end;

    return nil;
end;

local function items(p11) -- Line: 67
    -- upvalues: u3 (ref), ApplauseTiming (copy), SoloCast (copy)
    local Plan = p11.Plan;
    local Session = p11.Session;

    if u3.Plan == Plan and (u3.For == Plan.Assignments and u3.Featured == Session.Featured) then
        return u3.Items;
    end;

    local Assignments = Plan.Assignments;
    local Featured = Session.Featured;
    u3.Plan = Plan;
    u3.For = Assignments;
    u3.Featured = Featured;
    local v12 = {};
    local v13 = ApplauseTiming.SongEnd(Plan);
    local v14 = ApplauseTiming.StartAt(v13.E, v13.On);

    if not Session.Featured then
        for i, v in Plan.Assignments or {} do
            if not SoloCast.IsSealed(v) then
                local v15 = ApplauseTiming.SoloEnd(Plan, i);
                local v16;

                if v15 then
                    v16 = ApplauseTiming.ClapAt(v15);
                else
                    v16 = v15;
                end;

                if v15 and v16 < v14 - ApplauseTiming.NearEnd then
                    local v17 = {
                        Kind = "Solo",
                        Key = i,
                        Slot = i,
                        At = v16,
                        End = v15,
                        Judged = ApplauseTiming.Judged(v)
                    };
                    local v18 = tostring(u3.Id) .. ":" .. tostring(i);
                    local v19 = 0;

                    for i2 = 1, #v18 do
                        v19 = (v19 * 31 + string.byte(v18, i2)) % 9973;
                        local _ = i2;
                    end;

                    v17.Salt = v19;
                    table.insert(v12, v17);
                end;
            end;
        end;
    end;

    table.insert(v12, {
        Key = "End",
        Kind = "End",
        Salt = 0,
        At = v14,
        End = v13
    });
    u3.Items = v12;

    return v12;
end;

local function wordOf(p20) -- Line: 96
    -- upvalues: u3 (ref)
    if p20.Kind == "End" then
        return "End";
    end;

    local v21 = u3.Words[p20.Slot];

    if not v21 then
        if p20.Judged then
            return "Great";
        end;

        v21 = "Perfect";
    end;

    return v21;
end;

local function play(p22, p23, p24, p25) -- Line: 101
    -- upvalues: u3 (ref), AudioEngine (copy), Clock (copy)
    local v26 = p22.Kind == "End" and "End" or (u3.Words[p22.Slot] or (p22.Judged and "Great" or "Perfect"));
    local v27 = u3.Ready[p22.Key];
    u3.Ready[p22.Key] = nil;

    if v27 and v27.Kind ~= v26 then
        AudioEngine.CancelApplause(v27);
        v27 = nil;
    end;

    local v28 = v27 or AudioEngine.PrepareApplause(v26, p22.Salt);
    local v29 = p23 or p24;
    local StartApplause = AudioEngine.StartApplause;
    local v30;

    if Clock.HasMixer() and p24 < v29 then
        v30 = Clock.MixerAt(u3.Start + v29);
    else
        v30 = nil;
    end;

    StartApplause(v28, v30, p25);
    local u31 = {
        Word = v26,
        At = p22.At,
        Start = v29,
        Handle = v28
    };

    if p22.Kind == "Solo" and p22.End.Improv then
        u31.At = v29;
    end;

    u3.Played[p22.Key] = u31;

    if p22.Kind == "End" then
        local u32 = u3;

        local function u33() -- Line: 119
            -- upvalues: u32 (copy), u31 (copy)
            return u32.Played.End == u31;
        end;

        task.delay(math.max(0, v29 - p24 + 0.8), function() -- Line: 48
            -- upvalues: u33 (copy), AudioEngine (ref)
            if not u33 or u33() then
                AudioEngine.PlayCrowd("Whistle", 0.45, 1.04);
            end;
        end);
    end;
end;

local function consider(p34, p35) -- Line: 125
    -- upvalues: AudioEngine (copy), u3 (ref), ApplauseTiming (copy), play (copy)
    local v36 = AudioEngine.BandLead() + 0.3;
    local math_max_ret = math.max(0.8, v36);
    local At = p34.At;

    if p34.Kind == "Solo" and p34.End.Improv then
        local End = p34.End;

        if p35 < End.W - End.Bar - 1 then
            return;
        end;

        if not u3.Ready[p34.Key] and p35 < End.W then
            u3.Ready[p34.Key] = AudioEngine.PrepareApplause(p34.Kind == "End" and "End" or (u3.Words[p34.Slot] or (p34.Judged and "Great" or "Perfect")), p34.Salt);
        end;

        local v37 = u3.Log[p34.Slot];
        local math_max_ret2 = math.max(v37 and (v37.N or 0) or 0, End.Written and 1 or 0);
        local ImprovStart = ApplauseTiming.ImprovStart;
        local W = End.W;
        local Bar = End.Bar;
        local v38 = {
            N = math_max_ret2,
            Held = v37 and (v37.Held or 0) or 0
        };

        if v37 then
            v37 = v37.Off;
        end;

        v38.Off = v37;
        At = ImprovStart(W, Bar, v38, p35, math_max_ret);

        if At or End.W + ApplauseTiming.Late >= p35 then
            if not At then
                return;
            end;
        else
            At = End.W - ApplauseTiming.Lead;
        end;
    end;

    local v39 = ApplauseTiming.Moment(At, p35);

    if v39 ~= "skip" then
        if v39 == "now" then
            play(p34, nil, p35);

            return;
        end;

        if At - math_max_ret <= p35 and (p34.Kind == "End" or not (p34.Judged and (not u3.Words[p34.Slot] and At - 0.6 > p35))) then
            play(p34, At, p35);
        end;

        return;
    end;

    AudioEngine.CancelApplause(u3.Ready[p34.Key]);
    u3.Ready[p34.Key] = nil;
    u3.Played[p34.Key] = true;
end;

local function step() -- Line: 157
    -- upvalues: u2 (ref), u3 (ref), AudioEngine (copy), Clock (copy), items (copy), consider (copy)
    local v40 = u2 and u2.Live;

    if not (u3 and (v40 and (v40.Plan and (v40.Session and v40.Session.Id == u3.Id)))) then
        v40 = nil;
    end;

    if not (v40 and AudioEngine.Ready) then
        return;
    end;

    local v41 = Clock.SongTime(v40.Session);

    for _, v in items(v40) do
        if not u3.Played[v.Key] then
            consider(v, v41);
        end;
    end;
end;

local function setWord(p42, p43, p44) -- Line: 171
    -- upvalues: u3 (ref), u2 (ref), AudioEngine (copy), Clock (copy), items (copy), play (copy), ApplauseTiming (copy)
    if not (u3 and (type(p42) == "number" and type(p43) == "string")) then
        return;
    end;

    u3.Words[p42] = p43;
    local v45 = u2 and u2.Live;

    if not (u3 and (v45 and (v45.Plan and (v45.Session and v45.Session.Id == u3.Id)))) then
        v45 = nil;
    end;

    if not (v45 and AudioEngine.Ready) then
        return;
    end;

    local v46 = Clock.SongTime(v45.Session);

    for _, v in items(v45) do
        if v.Key == p42 then
            local v47 = u3.Played[p42];

            if v47 then
                if v47 ~= true and (v47.Word ~= p43 and not u3.Played.End) then
                    if v47.At - v46 >= 0.4 then
                        AudioEngine.CancelApplause(v47.Handle);
                        u3.Played[p42] = nil;
                        play(v, v47.At, v46);
                    elseif v46 <= v47.At + ApplauseTiming.Fix then
                        local Clap = AudioEngine.Clap;
                        local math_max_ret = math.max(v47.At, v46 + 0.4);
                        play(v, math_max_ret, v46, {
                            In = 0.4,
                            Hold = math.max(0.3, Clap.In + Clap.Hold - (math_max_ret - v47.At) - 0.4)
                        });
                        local v48 = u3.Played[p42];
                        u3.Played[p42].At = v47.At;
                        v48.Fixed = true;
                    end;
                end;
            elseif p44 and v.End.Improv then
                local v49 = u3.Log[p42] or {
                    N = 0,
                    Held = 0,
                    On = {}
                };
                v49.N = math.max(1, v49.N);
                u3.Log[p42] = v49;
            end;
        end;
    end;
end;

local function improvNote(p50) -- Line: 211
    -- upvalues: u2 (ref), u3 (ref), items (copy), ApplauseTiming (copy), Instruments (copy)
    local v51 = u2 and u2.Live;

    if not (u3 and (v51 and (v51.Plan and (v51.Session and v51.Session.Id == u3.Id)))) then
        v51 = nil;
    end;

    if not (v51 and (type(p50) == "table" and (type(p50.c) == "string" and (type(p50.at) == "number" and p50.r ~= "c")))) then
        return;
    end;

    local v52 = p50.at - u3.Start;

    for _, v in items(v51) do
        local End = v.End;

        if v.Kind == "Solo" and (End.Chairs[p50.c] and (End.From - 1 <= v52 and v52 <= End.W + 1)) then
            local v53 = u3.Log[v.Slot];

            if not v53 then
                v53 = {
                    N = 0,
                    Held = 0,
                    On = {}
                };
                u3.Log[v.Slot] = v53;
            end;

            v53.On = v53.On or {};
            local v54 = p50.c .. ":" .. tostring(p50.l);

            if p50.on and p50.h then
                v53.N = v53.N + 1;
                v53.Off = math.max(v53.Off or 0, v52 + ApplauseTiming.KitHit);
            elseif p50.on then
                v53.N = v53.N + 1;
                local v55 = v51.Plan.Parts[p50.c];

                if v55 then
                    v55 = v55.Instrument;
                end;

                local success, result = pcall(Instruments.Get, v55);

                if success and (result and result.Mono) then
                    for i in v53.On do
                        if string.sub(i, 1, #p50.c + 1) == p50.c .. ":" then
                            v53.On[i] = nil;
                        end;
                    end;
                end;

                v53.On[v54] = true;
            elseif not p50.h and v53.On[v54] then
                v53.On[v54] = nil;
                v53.Off = math.max(v53.Off or 0, v52);
            end;

            local v56 = 0;

            for _ in v53.On do
                v56 = v56 + 1;
            end;

            v53.Held = v56;
        end;
    end;
end;

local function dropReady() -- Line: 256
    -- upvalues: u3 (ref), AudioEngine (copy)
    for i, v in u3 and u3.Ready or {} do
        AudioEngine.CancelApplause(v);
        u3.Ready[i] = nil;
    end;
end;

local function started(p57) -- Line: 263
    -- upvalues: u3 (ref), dropReady (copy), u4 (ref)
    if p57 then
        p57 = p57.Session;
    end;

    if not p57 then
        return;
    end;

    if not u3 or u3.Id ~= p57.Id then
        dropReady();
        u3 = {
            Id = p57.Id,
            Start = p57.StartTime,
            Played = {},
            Words = {},
            Log = {},
            Ready = {}
        };

        if u4 == p57.Id then
            u3.Played.End = true;
        end;
    end;

    u3.Plan = nil;
end;

local function ended() -- Line: 279
    -- upvalues: u3 (ref), dropReady (copy), Clock (copy), AudioEngine (copy)
    if not u3 then
        return;
    end;

    dropReady();
    local v58 = Clock.ServerNow() - u3.Start + Clock.Lead;

    for i, v in u3.Played do
        if v ~= true and (v58 < v.Start and v.Handle) then
            AudioEngine.CancelApplause(v.Handle);
            u3.Played[i] = nil;
        end;
    end;
end;

function v1.Start(p59) -- Line: 293
    -- upvalues: u2 (ref), started (copy), ended (copy), RunService (copy), step (copy), u3 (ref), Net (copy), improvNote (copy), SoloTurn (copy), setWord (copy), u5 (copy), AudioEngine (copy), State (copy), u4 (ref)
    u2 = p59;
    p59.LiveStarted:Connect(started);
    p59.LiveEnded:Connect(ended);

    if p59.Live then
        started(p59.Live);
    end;

    RunService.Heartbeat:Connect(function() -- Line: 300
        -- upvalues: step (ref), u3 (ref), u2 (ref)
        local success, result = pcall(step);

        if not success then
            warn("[JBS] applause:", result);

            if u3 then
                u3.Items = {};
                u3.Plan = nil;
                u3.For = nil;
                local v60 = u2 and u2.Live;

                if not (u3 and (v60 and (v60.Plan and (v60.Session and v60.Session.Id == u3.Id)))) then
                    v60 = nil;
                end;

                if v60 then
                    local Assignments = v60.Plan.Assignments;
                    local Featured = v60.Session.Featured;
                    u3.Plan = v60.Plan;
                    u3.For = Assignments;
                    u3.Featured = Featured;
                end;
            end;
        end;
    end);
    Net.Event("ImprovRelay").OnClientEvent:Connect(improvNote);
    Net.Event("Spotlight").OnClientEvent:Connect(function(p61) -- Line: 314
        -- upvalues: SoloTurn (ref), u2 (ref), u3 (ref), setWord (ref), u5 (ref), AudioEngine (ref)
        if type(p61) ~= "table" or p61.Kind ~= "SoloClap" and p61.Kind ~= "SoloResult" then
            return;
        end;

        local Word = p61.Word;

        if p61.Kind == "SoloResult" then
            Word = SoloTurn.WordLines(p61);

            if Word then
                Word = Word[3];
            end;

            if p61.Form == "Encore" or not Word then
                return;
            end;
        end;

        local v62 = u2 and u2.Live;

        if not (u3 and (v62 and (v62.Plan and (v62.Session and v62.Session.Id == u3.Id)))) then
            v62 = nil;
        end;

        if v62 and tostring(p61.Session) == tostring(u3.Id) then
            setWord(p61.Slot, Word, p61.Kind == "SoloResult");

            return;
        end;

        if p61.Kind == "SoloResult" then
            local v63 = tostring(p61.Session) .. ":" .. tostring(p61.Slot);

            if not u5[v63] then
                u5[v63] = true;
                local PlayApplause = AudioEngine.PlayApplause;
                local v64 = 0;

                for i = 1, #v63 do
                    v64 = (v64 * 31 + string.byte(v63, i)) % 9973;
                    local _ = i;
                end;

                PlayApplause(Word, nil, v64);
            end;
        end;
    end);
    State.PhaseChanged:Connect(function(p65) -- Line: 338
        -- upvalues: State (ref), u2 (ref), u3 (ref), u4 (ref), AudioEngine (ref)
        local v66 = State.Session();

        if p65 == "Applause" and v66 then
            local v67 = u2 and u2.Live;

            if not (u3 and (v67 and (v67.Plan and (v67.Session and v67.Session.Id == u3.Id)))) then
                v67 = nil;
            end;

            if not (v67 and u3.Id == v66.Id or u3 and (u3.Id == v66.Id and u3.Played.End)) then
                u4 = v66.Id;
                AudioEngine.PlayApplause("End");
                local u68 = nil;
                task.delay(0.8, function() -- Line: 48
                    -- upvalues: u68 (copy), AudioEngine (ref)
                    if not u68 or u68() then
                        AudioEngine.PlayCrowd("Whistle", 0.45, 1.04);
                    end;
                end);
            end;
        end;
    end);
end;

function v1.DevState() -- Line: 351
    -- upvalues: u3 (ref), Clock (copy), AudioEngine (copy)
    local v69 = {};
    v69.Id = u3 and u3.Id;
    local v70 = u3 and Clock.ServerNow() - u3.Start + Clock.Lead;
    v69.T = v70;
    v69.Items = {};

    for _, v in u3 and u3.Items or {} do
        local v71 = u3.Played[v.Key];
        local v72 = {
            Key = v.Key,
            At = v.At,
            E = v.End.E,
            On = v.End.On,
            Improv = v.End.Improv,
            Judged = v.Judged
        };

        if type(v71) == "table" then
            local Start = v71.Start;
            local Fixed = v71.Fixed;
            v72.Word = v71.Word;
            v72.Start = Start;
            v72.Fixed = Fixed;
            local Handle = v71.Handle;

            if Handle and Handle.At then
                v72.AskedMixer = Handle.At;
                v72.EndMixer = Clock.MixerAt(u3.Start + v.End.E);
                local Player = Handle.Player;

                if Player and (Player.Parent and Player.IsPlaying) then
                    v72.Heard = AudioEngine.MixerNow() - (Player.TimePosition - Handle.Head) / math.max(0.05, Player.PlaybackSpeed);
                end;
            end;
        else
            v72.Skipped = v71 == true and true or nil;
        end;

        table.insert(v69.Items, v72);
    end;

    return v69;
end;

function v1.MeasureHead(p73, p74) -- Line: 377
    -- upvalues: AudioEngine (copy), RunService (copy)
    local v75 = AudioEngine.PlayApplause(p73, AudioEngine.MixerNow() + 0.6);

    if not (v75 and v75.Tap) then
        return nil;
    end;

    local os_clock_ret = os.clock();
    local v76 = {};

    while os.clock() - os_clock_ret < (p74 or 5) and v75.Player.Parent do
        RunService.Heartbeat:Wait();

        if v75.Player.IsPlaying and v75.Player.TimePosition > 0 then
            table.insert(v76, { v75.Player.TimePosition, v75.Tap.RmsLevel });
        end;
    end;

    local v77 = 0;
    local v78 = nil;
    local v79 = {};

    for _, v in v76 do
        v77 = math.max(v77, v[2]);
    end;

    for i, v in v76 do
        if not v78 and v[2] > v77 * 0.1 then
            v78 = v[1];
        end;

        if v[1] < 1.5 and i % 4 == 1 then
            table.insert(v79, string.format("%.2f:%.4f", v[1], v[2]));
        end;
    end;

    return {
        Kind = p73,
        Head = v78,
        Started = v75.Head,
        Peak = v77,
        N = #v76,
        Curve = table.concat(v79, " ")
    };
end;

return v1;