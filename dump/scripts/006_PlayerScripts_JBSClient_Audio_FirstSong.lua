-- Decompiled with Potassium's decompiler.

local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local Arranger = require(Shared.Arranger);
local Instruments = require(Shared.Instruments);
local SampleBanks = require(Shared.SampleBanks);
local Songs = require(Shared.Songs);
local SongSounds = require(Shared.SongSounds);
local Clock = require(script.Parent.Parent.Core.Clock);
local AudioEngine = require(script.Parent.AudioEngine);
local v1 = {};
local u2 = {};

local function orderOf(p3) -- Line: 21
    -- upvalues: Songs (copy), u2 (copy), Arranger (copy), SongSounds (copy), SampleBanks (copy), Instruments (copy)
    if not Songs.ById[p3 or ""] then
        return {};
    end;

    local v4 = u2[p3];

    if not v4 then
        local u5 = Songs.ById[p3];
        local success, result = pcall(function() -- Line: 28
            -- upvalues: Arranger (ref), u5 (copy), SongSounds (ref), SampleBanks (ref), Instruments (ref)
            local v6 = Arranger.Build(u5, Arranger.DefaultAssignments(u5, Arranger.Plan(u5)), Arranger.ResolveVariants(u5));

            return SongSounds.Order(v6, -8, SampleBanks, Instruments);
        end);
        v4 = not success and {} or result;
        u2[p3] = v4;
    end;

    return v4;
end;

local function allIn() -- Line: 38
    -- upvalues: AudioEngine (copy)
    local State = AudioEngine.Status.State;

    return State == "Ready" and true or State == "Partial";
end;

function v1.In(p7) -- Line: 44
    -- upvalues: AudioEngine (copy), orderOf (copy)
    if not AudioEngine.Ready then
        return false;
    end;

    local State = AudioEngine.Status.State;

    return State == "Ready" and true or State == "Partial" or AudioEngine.FilesIn((orderOf(p7)));
end;

function v1.Start(u8, u9) -- Line: 51
    -- upvalues: AudioEngine (copy), Clock (copy), SongSounds (copy), SampleBanks (copy), Instruments (copy), orderOf (copy)
    local u10 = nil;

    local function update() -- Line: 53
        -- upvalues: AudioEngine (ref), u8 (copy), u9 (copy), Clock (ref), u10 (ref), SongSounds (ref), SampleBanks (ref), Instruments (ref), orderOf (ref)
        local State = AudioEngine.Status.State;

        if State == "Ready" and true or State == "Partial" then
            return;
        end;

        local Current = u8.Current;
        local v11 = {};
        local Live = u9.Live;
        local v12 = Live and Live.Session;

        if not v12 then
            if Current then
                v12 = Current.Session;
            else
                v12 = Current;
            end;
        end;

        if Live and (Live.Plan and Live.Plan.SecPerBeat) then
            local v13 = (Clock.ServerNow() - Live.Session.StartTime) / Live.Plan.SecPerBeat;
            local v14 = tostring(Live.Session.Id) .. ":" .. math.floor(v13 / 16);

            if v14 == u10 then
                return;
            end;

            u10 = v14;
            v11[1] = SongSounds.Order(Live.Plan, math.max(-8, v13), SampleBanks, Instruments);
        else
            local v15;

            if Current then
                v15 = Current.Ballot;
            else
                v15 = Current;
            end;

            if Current then
                Current = Current.Encore;
            end;

            local v16 = SongSounds.Songs(v12, v15, Current);
            local table_concat_ret = table.concat(v16, ",");

            if table_concat_ret == u10 or table_concat_ret == "" then
                return;
            end;

            u10 = table_concat_ret;

            for _, v in v16 do
                local v17 = orderOf(v);
                table.insert(v11, v17);
            end;
        end;

        AudioEngine.Want(SongSounds.Merge(v11));
    end;

    u8.Changed:Connect(update);
    u9.LiveStarted:Connect(update);
    task.spawn(function() -- Line: 85
        -- upvalues: AudioEngine (ref), update (copy)
        while true do
            local State = AudioEngine.Status.State;
            local v18;

            if State == "Ready" then
                v18 = true;
            elseif State == "Partial" then
                v18 = true;
            else
                v18 = false;
            end;

            if v18 then
                return;
            end;

            local success, result = pcall(update);

            if not success then
                warn("[JBS] first song\'s sounds:", result);
            end;

            task.wait(1);
        end;
    end);
end;

return v1;