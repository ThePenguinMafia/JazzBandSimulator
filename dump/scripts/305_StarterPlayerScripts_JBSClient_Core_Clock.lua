-- Decompiled with Potassium's decompiler.

local SoundService = game:GetService("SoundService");
local RunService = game:GetService("RunService");
local u1 = {
    MixerOffset = 0,
    AudioOffset = 0,
    VisualOffset = 0,
    Lead = 0,
    LeadTarget = 0
};
local u2 = false;

function u1.ServerNow() -- Line: 27
    return workspace:GetServerTimeNow();
end;

local function sample() -- Line: 31
    -- upvalues: SoundService (copy)
    local success, result = pcall(SoundService.GetMixerTime, SoundService);

    if success and (type(result) == "number" and (result == result and (result ~= 0 and math.abs(result) <= 1000000000000))) then
        return result - workspace:GetServerTimeNow();
    end;

    return nil;
end;

u1.DriftActive = false;
u1.Drift = {
    Reports = 0,
    Fixes = 0,
    Snaps = 0,
    Last = nil,
    Samples = {},
    Recent = {}
};
local u3 = 0;
local u4 = 0;
local u5 = nil;

local function percentile(p6, p7) -- Line: 62
    if #p6 == 0 then
        return 0;
    end;

    local math_ceil_ret = math.ceil(p7 * #p6);

    return p6[math.clamp(math_ceil_ret, 1, #p6)];
end;

local function sendDrift() -- Line: 70
    -- upvalues: u1 (copy), u5 (ref)
    local Drift = u1.Drift;
    local Samples = Drift.Samples;

    if #Samples < 8 then
        return;
    end;

    local table_clone_ret = table.clone(Samples);
    table.sort(table_clone_ret);
    local v8 = {};

    for i, v in Samples do
        v8[i] = math.abs(v);
    end;

    table.sort(v8);
    local v9;

    if #table_clone_ret == 0 then
        v9 = 0;
    else
        local math_ceil_ret = math.ceil(0.5 * #table_clone_ret);
        v9 = table_clone_ret[math.clamp(math_ceil_ret, 1, #table_clone_ret)];
    end;

    local math_floor_ret = math.floor(v9 + 0.5);
    local v10;

    if #v8 == 0 then
        v10 = 0;
    else
        local math_ceil_ret = math.ceil(0.95 * #v8);
        v10 = v8[math.clamp(math_ceil_ret, 1, #v8)];
    end;

    local math_floor_ret2 = math.floor(v10 + 0.5);
    Drift.Last = {
        Median = math_floor_ret,
        P95 = math_floor_ret2,
        N = #Samples
    };
    Drift.Reports = Drift.Reports + 1;
    table.clear(Samples);

    if u5 == nil then
        local success, result = pcall(function() -- Line: 89
            return require(script.Parent.Parent.Audio.AudioEngine);
        end);
        local v11;

        if success and (result and result.Report) then
            v11 = result.Report;
        else
            v11 = false;
        end;

        u5 = v11;
    end;

    if u5 then
        u5("SyncDrift", string.format("m%d_p%d", math_floor_ret, math_floor_ret2));
    end;
end;

local function driftStep(p12) -- Line: 99
    -- upvalues: u1 (copy), u4 (ref), u3 (ref), sendDrift (copy)
    local os_clock_ret = os.clock();

    if not u1.DriftActive then
        u4 = os_clock_ret + 30;

        return;
    end;

    if os_clock_ret < u3 then
        return;
    end;

    u3 = os_clock_ret + 0.25;
    local Drift = u1.Drift;
    local v13 = (p12 - u1.MixerOffset) * 1000;
    table.insert(Drift.Samples, v13);

    if #Drift.Samples > 480 then
        table.remove(Drift.Samples, 1);
    end;

    table.insert(Drift.Recent, v13);

    if #Drift.Recent > 8 then
        table.remove(Drift.Recent, 1);
    end;

    if #Drift.Recent >= 8 then
        local table_clone_ret = table.clone(Drift.Recent);
        table.sort(table_clone_ret);
        local v14;

        if #table_clone_ret == 0 then
            v14 = 0;
        else
            local math_ceil_ret = math.ceil(0.5 * #table_clone_ret);
            v14 = table_clone_ret[math.clamp(math_ceil_ret, 1, #table_clone_ret)];
        end;

        if math.abs(v14) > 15 then
            local v15 = u1;
            v15.MixerOffset = v15.MixerOffset + math.clamp(v14 / 1000, -0.01, 0.01);
            Drift.Fixes = Drift.Fixes + 1;
            table.clear(Drift.Recent);
        end;
    end;

    if u4 <= os_clock_ret then
        u4 = os_clock_ret + 30;
        sendDrift();
    end;
end;

function u1.SetDriftActive(p16) -- Line: 136
    -- upvalues: u1 (copy), u4 (ref), sendDrift (copy)
    local v17 = p16 == true;

    if v17 and not u1.DriftActive then
        u4 = os.clock() + 30;
        table.clear(u1.Drift.Samples);
        table.clear(u1.Drift.Recent);
    elseif not v17 and u1.DriftActive then
        sendDrift();
    end;

    u1.DriftActive = v17;
end;

function u1.Update(p18) -- Line: 148
    -- upvalues: SoundService (copy), u2 (ref), u1 (copy), driftStep (copy)
    local success, result = pcall(SoundService.GetMixerTime, SoundService);
    local v19;

    if success and (type(result) == "number" and (result == result and (result ~= 0 and math.abs(result) <= 1000000000000))) then
        v19 = result - workspace:GetServerTimeNow();
    else
        v19 = nil;
    end;

    if v19 then
        if u2 and math.abs(v19 - u1.MixerOffset) <= 0.25 then
            driftStep(v19);
            local v20 = u1;
            v20.MixerOffset = v20.MixerOffset + (v19 - u1.MixerOffset) * math.min(1, p18 * 2);
        else
            if u2 then
                local Drift = u1.Drift;
                Drift.Snaps = Drift.Snaps + 1;
            end;

            u1.MixerOffset = v19;
            u2 = true;
        end;
    end;

    if u1.Lead ~= u1.LeadTarget then
        local v21 = p18 * 0.07;

        if math.abs(u1.LeadTarget - u1.Lead) <= v21 then
            u1.Lead = u1.LeadTarget;

            return;
        end;

        local v22 = u1;

        if u1.LeadTarget <= u1.Lead then
            v21 = -v21;
        end;

        v22.Lead = v22.Lead + v21;
    end;
end;

function u1.HasMixer() -- Line: 174
    -- upvalues: u2 (ref)
    return u2;
end;

function u1.MixerAt(p23: number) -- Line: 180
    -- upvalues: u1 (copy)
    return p23 + u1.MixerOffset - u1.Lead;
end;

function u1.JudgeTime(p24: any, p25: number) -- Line: 185
    -- upvalues: u1 (copy)
    return p25 - p24.StartTime + u1.Lead - u1.AudioOffset;
end;

function u1.HeardTime(p26) -- Line: 191
    -- upvalues: u1 (copy)
    return u1.SongTime(p26) + u1.VisualOffset;
end;

function u1.MixerSeen(p27: number) -- Line: 197
    -- upvalues: u1 (copy)
    return p27 + u1.MixerOffset + u1.VisualOffset;
end;

function u1.MixerNow() -- Line: 202
    -- upvalues: u1 (copy)
    return workspace:GetServerTimeNow() + u1.MixerOffset;
end;

function u1.SongTime(p28) -- Line: 207
    -- upvalues: u1 (copy)
    return workspace:GetServerTimeNow() - p28.StartTime + u1.Lead;
end;

function u1.Start() -- Line: 211
    -- upvalues: RunService (copy), u1 (copy)
    RunService.Heartbeat:Connect(u1.Update);
    u1.Update(1);
end;

return u1;