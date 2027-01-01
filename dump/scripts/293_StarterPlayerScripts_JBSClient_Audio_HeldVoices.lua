-- Decompiled with Potassium's decompiler.

local u1 = {
    On = false,
    Speed = 0.0001,
    Short = 0,
    Trying = 0,
    Rebuilt = 0,
    Failed = 0,
    Tested = 0,
    Miss = 0,
    Lean = false,
    Growing = 0,
    NoProof = false,
    Ceiling = nil,
    AfterHeard = 0,
    AfterLost = 0,
    All = {},
    TestAtOnce = 2
};
local u2 = {};
local u3 = 0;
local u4 = {};
local u5 = {
    Line = 8,
    Chord = 12,
    Kit = 12
};
local u6 = {
    Line = 12,
    Chord = 20,
    Kit = 20
};
local u7 = {
    Line = 22,
    Chord = 32,
    Kit = 30
};
u1.FIRST = u5;
u1.MOST = u7;
local u8 = nil;
local u9 = {};
local u10 = {};
local u11 = {};
local u12 = {};
local u13 = {};
local u14 = {};

function u1.Setup(p15) -- Line: 107
    -- upvalues: u8 (ref), u1 (copy)
    u8 = p15;
    u1.On = true;
end;

local function attach(p16, p17) -- Line: 112
    -- upvalues: u8 (ref), u1 (copy)
    local AudioPlayer = Instance.new("AudioPlayer");
    AudioPlayer.Name = "Own";
    AudioPlayer.Asset = u8.Asset(p16.File);
    AudioPlayer.Looping = true;
    AudioPlayer.PlaybackSpeed = u1.Speed;
    AudioPlayer.Volume = 1;
    AudioPlayer.Parent = u8.Root;
    u8.Wire(AudioPlayer, p16.Gate, "Own");
    u8.Wire(AudioPlayer, p16.An, "OwnTap");
    p16.Player = AudioPlayer;
    p16.State = "Load";
    p16.Since = p17;
end;

local function make(p18, p19) -- Line: 125
    -- upvalues: u8 (ref), attach (copy), u9 (copy), u1 (copy)
    local AudioFader = Instance.new("AudioFader");
    AudioFader.Name = "OwnGate";
    AudioFader.Volume = 0;
    AudioFader.Parent = u8.Root;
    local AudioAnalyzer = Instance.new("AudioAnalyzer");
    AudioAnalyzer.Name = "OwnEar";
    AudioAnalyzer.SpectrumEnabled = false;
    AudioAnalyzer.Parent = u8.Root;
    u8.Keep(AudioAnalyzer);
    local AudioAnalyzer2 = Instance.new("AudioAnalyzer");
    AudioAnalyzer2.Name = "OwnAfter";
    AudioAnalyzer2.SpectrumEnabled = false;
    AudioAnalyzer2.Parent = u8.Root;
    u8.Keep(AudioAnalyzer2);
    local v20 = {
        Used = true,
        BusyUntil = (-1 / 0),
        EndAt = nil,
        Releasing = false,
        Base = 0,
        Handle = 0,
        StopAt = (-1 / 0),
        Tries = 0,
        OkAt = (-1 / 0),
        Took = "Load",
        TookTries = 0,
        TookOkAge = (1 / 0),
        Gate = AudioFader,
        An = AudioAnalyzer,
        After = AudioAnalyzer2,
        Bank = u8.Bank(p18),
        File = p18,
        Wire = u8.Wire(AudioFader, u8.Dest, "Own")
    };
    u8.Wire(AudioFader, AudioAnalyzer2, "OwnAfter");
    attach(v20, p19);
    table.insert(u9[p18], v20);
    table.insert(u1.All, v20);
end;

local function free(p21, p22) -- Line: 153
    local v23;

    if p21.BusyUntil <= p22 then
        v23 = not (p21.Pending or (p21.Releasing or p21.Arm)) and not p21.CutAt;
    else
        v23 = false;
    end;

    return v23;
end;

local function destroy(p24) -- Line: 157
    -- upvalues: u8 (ref)
    u8.Unkeep(p24.An);
    p24.Player:Destroy();
    p24.Gate:Destroy();
    p24.An:Destroy();

    if p24.After then
        u8.Unkeep(p24.After);
        p24.After:Destroy();
    end;
end;

function u1.Loud(p25, p26) -- Line: 169
    -- upvalues: u12 (copy)
    u12[p25] = u12[p25] or p26;
end;

local function test(p27, p28) -- Line: 173
    -- upvalues: u12 (copy), u3 (ref), u1 (copy)
    local Player = p27.Player;
    local v29 = u12[p27.File] or NumberRange.new(0.3, 0.8);
    p27.State = "Test";
    p27.Since = p28;
    p27.Gate.Volume = 0;
    Player.LoopRegion = v29;
    u3 = u3 + 1;
    local Min = v29.Min;
    local v30 = math.max(0, v29.Max - v29.Min) * 0.25;
    Player.TimePosition = Min + math.min(u3 % 5 * 0.0117, v30);
    Player.PlaybackSpeed = 1;

    if not Player.IsPlaying then
        Player:Play();
    end;

    local v31 = u1;
    v31.Tested = v31.Tested + 1;
end;

local function proven(p32, p33) -- Line: 187
    -- upvalues: u1 (copy)
    p32.State = "Ok";
    p32.OkAt = p33;
    p32.Tries = 0;
    p32.Player.PlaybackSpeed = u1.Speed;
    p32.Player.LoopRegion = NumberRange.new(0, 0);
end;

local function trust(p34, p35) -- Line: 194
    -- upvalues: u1 (copy)
    if not p34.Player.IsPlaying then
        p34.Player:Play();
    end;

    p34.State = "Ok";
    p34.OkAt = p35;
    p34.Tries = 0;
    p34.Player.PlaybackSpeed = u1.Speed;
    p34.Player.LoopRegion = NumberRange.new(0, 0);
end;

function u1.Bind(p36, p37, p38) -- Line: 207
    -- upvalues: u1 (copy), u9 (copy), u10 (copy), u13 (copy), u14 (copy), u7 (copy), u11 (copy), u5 (copy)
    if not u1.On then
        return;
    end;

    for i, v in u9 do
        if p36[i] == nil then
            local v39 = i;

            for _, v2 in v do
                v2.Drop = true;
            end;

            u9[v39] = nil;
            u10[v39] = nil;
            u13[v39] = nil;
            u14[v39] = nil;
        end;
    end;

    local v40;

    if p38 then
        v40 = u1.Ceiling or (1 / 0);

        for i in p36 do
            v40 = v40 - (p38[i] or 0);
        end;
    else
        v40 = (1 / 0);
    end;

    for i, v in p36 do
        if p38 and p38[i] then
            local math_min_ret = math.min(u14[i] ~= p38[i] and 0 or (u13[i] or 0) - 2, v40, u7[v] - p38[i]);
            local math_max_ret = math.max(0, math_min_ret);
            v40 = v40 - math_max_ret;
            local v41 = p38[i];
            u13[i] = math_max_ret;
            u14[i] = v41;
            local math_min_ret2 = math.min(u7[v], p38[i] + math_max_ret);
            u11[i] = v;
            u10[i] = math_min_ret2;
        else
            local math_max_ret = math.max(u5[v], (u10[i] or 0) - 2);
            u11[i] = v;
            u10[i] = math_max_ret;
        end;

        u9[i] = u9[i] or {};
        local v42 = i;

        for i2 = #u9[i], u10[i] + 1, -1 do
            u9[v42][i2].Drop = true;
            table.remove(u9[v42], i2);
            local _ = i2;
        end;

        for _, v2 in u9[v42] do
            if v2.State == "Ok" and p37 - v2.OkAt > 2 then
                v2.State = "Load";
                v2.Since = p37;
            end;
        end;
    end;
end;

function u1.Step(p43) -- Line: 250
    -- upvalues: u1 (copy), u10 (copy), u9 (copy), u8 (ref), make (copy), u2 (copy), destroy (copy), test (copy), attach (copy)
    if not u1.On then
        return;
    end;

    u1.AfterStep(p43);

    for i, v in u10 do
        if #u9[i] < v and u8.Has(i) then
            make(i, p43);
            break;
        end;
    end;

    table.clear(u2);
    local v44 = 0;
    local v45 = 0;
    local v46 = 0;
    local v47 = 0;
    local v48 = 0;

    for i = #u1.All, 1, -1 do
        local v49 = u1.All[i];
        local v50 = false;
        local v51;

        if v49.BusyUntil <= p43 then
            v51 = not (v49.Pending or (v49.Releasing or v49.Arm)) and not v49.CutAt;
        else
            v51 = false;
        end;

        local v52;

        if v51 then
            if v49.Drop then
                table.remove(u1.All, i);
                destroy(v49);
                v52 = i;
            else
                local Player = v49.Player;

                if v49.State == "Ok" then
                    if Player.IsReady and Player.Asset == u8.Asset(v49.File) then
                        if Player.IsPlaying or u1.NoProof then
                            if not (Player.IsPlaying and (v45 ~= 0 or p43 - v49.OkAt <= 20)) then
                                if u1.NoProof then
                                    if not v49.Player.IsPlaying then
                                        v49.Player:Play();
                                    end;

                                    v49.State = "Ok";
                                    v49.OkAt = p43;
                                    v49.Tries = 0;
                                    v49.Player.PlaybackSpeed = u1.Speed;
                                    v49.Player.LoopRegion = NumberRange.new(0, 0);
                                else
                                    test(v49, p43);
                                end;
                            end;
                        else
                            Player:Play();
                            v49.State = "Load";
                            v49.Since = p43;
                            table.insert(u2, v49);
                            v50 = true;
                        end;
                    else
                        v49.State = "Load";
                        v49.Since = p43;
                    end;
                elseif v49.State == "Load" then
                    if Player.IsReady and Player.Asset == u8.Asset(v49.File) then
                        if u1.NoProof then
                            if not v49.Player.IsPlaying then
                                v49.Player:Play();
                            end;

                            v49.State = "Ok";
                            v49.OkAt = p43;
                            v49.Tries = 0;
                            v49.Player.PlaybackSpeed = u1.Speed;
                            v49.Player.LoopRegion = NumberRange.new(0, 0);
                        elseif v49.Tries > 0 then
                            test(v49, p43);
                        else
                            if not Player.IsPlaying then
                                Player:Play();
                            end;

                            table.insert(u2, v49);
                            v50 = true;
                        end;
                    elseif p43 - v49.Since > 10 or Player.Asset ~= u8.Asset(v49.File) then
                        Player:Destroy();
                        attach(v49, p43);
                        local v53 = u1;
                        v53.Rebuilt = v53.Rebuilt + 1;
                    end;
                elseif v49.State == "Test" then
                    local v54 = p43 - v49.Since;

                    if u1.NoProof or v54 >= 0.05 and v49.An.PeakLevel > 0.01 then
                        v49.State = "Ok";
                        v49.OkAt = p43;
                        v49.Tries = 0;
                        v49.Player.PlaybackSpeed = u1.Speed;
                        v49.Player.LoopRegion = NumberRange.new(0, 0);
                    elseif (v49.Tries == 0 and 0.45 or 1.5) < v54 then
                        v49.Tries = v49.Tries + 1;
                        local v55 = u1;
                        v55.Failed = v55.Failed + 1;

                        if v49.Tries == 1 then
                            test(v49, p43);
                        else
                            Player:Stop();
                            v49.State = "Rest";
                            v49.Since = p43;
                        end;
                    end;
                elseif p43 - v49.Since >= 0.12 then
                    if v49.Tries % 3 == 0 then
                        Player:Destroy();
                        attach(v49, p43);
                        local v56 = u1;
                        v56.Rebuilt = v56.Rebuilt + 1;
                    else
                        test(v49, p43);
                    end;
                end;

                if v49.State == "Test" then
                    v45 = v45 + 1;
                    v44 = v44 + (v49.Tries == 0 and 1 or 0);

                    if u1.Lean and v49.OkAt == (-1 / 0) then
                        v46 = v46 + 1;
                    end;
                elseif v50 then
                    v45 = v45 + 1;

                    if u1.Lean and v49.OkAt == (-1 / 0) then
                        v46 = v46 + 1;
                    end;
                end;

                v47 = v47 + (v49.Tries > 0 and 1 or 0);

                if v49.State == "Ok" or (v49.Tries <= 0 or not Player.IsReady) then
                    v52 = i;
                else
                    v48 = v48 + 1;
                    v52 = i;
                end;
            end;
        else
            v44 = v44 + (v49.State == "Test" and v49.Tries == 0 and 1 or 0);
            v52 = i;
        end;
    end;

    while v44 < (u1.TestAtOnce or 2) and #u2 > 0 do
        local v57 = 1;

        for i = 2, #u2 do
            local v58 = u2[i];
            local v59 = u2[v57];
            local v60 = v58.OkAt == (-1 / 0);
            local v61 = v59.OkAt == (-1 / 0);
            local v62;

            if v60 and not v61 or v60 == v61 and v58.Since <= v59.Since then
                v57 = i;
                v62 = v57;
                local v63 = v57;
                v57 = v62;
                v63 = v62;
            else
                v62 = i;
            end;
        end;

        test(table.remove(u2, v57), p43);
        v44 = v44 + 1;
    end;

    table.clear(u2);
    u1.Short = v48;
    u1.Trying = v47;
    u1.Growing = v46;
end;

function u1.Take(p64, p65) -- Line: 375
    -- upvalues: u9 (copy), u1 (copy), u10 (copy), u7 (copy), u6 (copy), u11 (copy), u13 (copy)
    local v66 = nil;
    local v67 = nil;

    for _, v in u9[p64] or {} do
        local v68;

        if v.BusyUntil <= p65 then
            v68 = not (v.Pending or (v.Releasing or v.Arm)) and not v.CutAt;
        else
            v68 = false;
        end;

        if v68 and (v.Player.IsReady and p65 - v.StopAt >= 0.03) then
            if v.State == "Ok" then
                if v67 == nil or v.StopAt < v67.StopAt then
                    v67 = v;
                end;
            elseif v66 == nil or (v.Player.IsPlaying or not v66.Player.IsPlaying) then
                v66 = v;
            end;
        end;
    end;

    local v69 = v67 or v66;

    if not v69 then
        if u10[p64] then
            local v70 = u1;
            v70.Miss = v70.Miss + 1;
            local v71 = u10[p64];
            local v72;

            if u1.Lean then
                v72 = u7;
            else
                v72 = u6;
            end;

            local v73 = v72[u11[p64]];
            local math_max_ret = math.max(u10[p64], #u9[p64] + 2);
            u10[p64] = math.min(v73, math_max_ret);
            u13[p64] = (u13[p64] or 0) + u10[p64] - v71;
        end;

        return nil;
    end;

    local Tries = v69.Tries;
    local v74 = p65 - v69.OkAt;
    v69.Took = v69.State;
    v69.TookTries = Tries;
    v69.TookOkAge = v74;

    if v69 ~= v67 then
        local OkAt = v69.OkAt;
        v69.State = "Ok";
        v69.OkAt = OkAt;
        v69.Tries = 0;
        v69.Player.PlaybackSpeed = u1.Speed;
        v69.Player.LoopRegion = NumberRange.new(0, 0);
    end;

    return v69;
end;

function u1.Park(p75, p76) -- Line: 410
    -- upvalues: u1 (copy)
    p75.Gate.Volume = 0;
    p75.Player.PlaybackSpeed = u1.Speed;
    p75.StopAt = p76;
end;

function u1.AfterStep(p77) -- Line: 419
    -- upvalues: u4 (copy), u1 (copy)
    for i = #u4, 1, -1 do
        local v78 = u4[i];
        local V = v78.V;
        local After = V.After;
        local v79;

        if V.Handle == v78.H then
            if math.max(After.PeakLevel or 0, After.RmsLevel or 0) >= math.max(v78.Pre * (V.WarmVol or (V.Gate.Volume or 0)), 1e-6) then
                local v80 = u1;
                v80.AfterHeard = v80.AfterHeard + 1;
                table.remove(u4, i);
                v79 = i;
            elseif v78.Until < p77 then
                local v81 = u1;
                v81.AfterLost = v81.AfterLost + 1;
                table.remove(u4, i);
                v79 = i;
            else
                v79 = i;
            end;
        else
            local v82 = u1;
            v82.AfterLost = v82.AfterLost + 1;
            table.remove(u4, i);
            v79 = i;
        end;
    end;
end;

function u1.Proved(p83, p84, p85, p86) -- Line: 439
    -- upvalues: u4 (copy), u1 (copy)
    p83.OkAt = p84;

    if p85 and (p83.After and #u4 < 400) then
        local v87 = {
            V = p83,
            H = p85,
            Pre = tonumber(p86) or 0,
            Until = p84 + 0.15
        };
        table.insert(u4, v87);
        u1.AfterStep(p84);
    end;
end;

function u1.AfterReset() -- Line: 448
    -- upvalues: u4 (copy), u1 (copy)
    table.clear(u4);
    u1.AfterHeard = 0;
    u1.AfterLost = 0;
end;

function u1.AfterText() -- Line: 454
    -- upvalues: u1 (copy), u4 (copy)
    return string.format("your notes after their gates: %d of %d heard%s", u1.AfterHeard, u1.AfterHeard + u1.AfterLost, #u4 <= 0 and "" or string.format(" (%d still listened for)", #u4));
end;

function u1.Suspect(p88, p89) -- Line: 458
    if p88.State == "Ok" then
        p88.State = "Load";
        p88.Since = p89;
    end;
end;

function u1.Stats() -- Line: 465
    -- upvalues: u9 (copy), u1 (copy)
    local v90 = {};
    local v91 = 0;

    for i, v in u9 do
        table.insert(v90, string.format("%s %d", i, #v));
    end;

    for _, v in u1.All do
        v91 = v91 + (v.State == "Ok" and 1 or 0);
    end;

    table.sort(v90);

    return {
        Voices = #u1.All,
        Ok = v91,
        Short = u1.Short,
        Rebuilt = u1.Rebuilt,
        Failed = u1.Failed,
        Tested = u1.Tested,
        Miss = u1.Miss,
        Files = table.concat(v90, ", "),
        AfterHeard = u1.AfterHeard,
        AfterLost = u1.AfterLost
    };
end;

return u1;