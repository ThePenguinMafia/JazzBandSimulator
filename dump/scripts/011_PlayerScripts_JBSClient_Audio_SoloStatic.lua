-- Decompiled with Potassium's decompiler.

local Shared = game:GetService("ReplicatedStorage"):WaitForChild("JBS"):WaitForChild("Shared");
local u1 = (require(Shared.Config).Audio.Phone or {}).SoloStatic or {};
local u2 = {
    Lean = false,
    Ready = false,
    On = false,
    Keep = nil,
    Read = nil,
    Os = nil,
    STEPS = 2,
    FLOOR = 0.04,
    CAP = 0.25,
    AUDIBLE = 0.001,
    Thawed = 0,
    ThawLate = 0,
    Soft = 0,
    Loud = 0,
    Capped = 0,
    Early = 0,
    Most = 0,
    Cut = 0,
    Choked = 0,
    BandThaw = u1.BandThaw ~= false,
    Mode = u1.SoftStop == nil and "Lean" or u1.SoftStop,
    RelayChoke = u1.RelayChoke ~= false,
    Log = u1.Log ~= false
};
local u3 = {};
local u4 = {};
local u5 = {};
local u6 = {};
local u7 = {};
local u8 = nil;

local function soft(p9, p10) -- Line: 59
    local v11;

    if p9 == "All" then
        v11 = true;
    elseif p9 == "Lean" or p9 == true then
        v11 = p10 == true;
    else
        v11 = false;
    end;

    return v11;
end;

local SoundService = game:GetService("SoundService");

local function read() -- Line: 66
    -- upvalues: u2 (copy), SoundService (copy), u8 (ref)
    if u2.Read then
        return u2.Read();
    end;

    local success, result = pcall(SoundService.GetMixerTime, SoundService);

    if success and (type(result) == "number" and (result == result and (result ~= 0 and math.abs(result) < 1000000000000))) then
        return result;
    end;

    return u8;
end;

local function find(p12) -- Line: 77
    -- upvalues: u3 (copy)
    for i = #u3, 1, -1 do
        if u3[i] == p12 then
            return i;
        end;

        local _ = i;
    end;

    return nil;
end;

local function remove(p13) -- Line: 86
    -- upvalues: u3 (copy), u4 (copy), u5 (copy), u6 (copy), u7 (copy)
    local v14 = #u3;
    local v15 = u4[v14];
    local v16 = u5[v14];
    local v17 = u6[v14];
    local v18 = u7[v14];
    u3[p13] = u3[v14];
    u4[p13] = v15;
    u5[p13] = v16;
    u6[p13] = v17;
    u7[p13] = v18;
    u3[v14] = nil;
    u4[v14] = nil;
    u5[v14] = nil;
    u6[v14] = nil;
    u7[v14] = nil;
end;

function u2.Setup(p19, p20) -- Line: 93
    -- upvalues: u2 (copy)
    u2.Lean = p19 == true;
    u2.Keep = p20;
    u2.Ready = true;
    local Mode = u2.Mode;
    local Lean = u2.Lean;
    local v21;

    if Mode == "All" then
        v21 = true;
    elseif Mode == "Lean" or Mode == true then
        v21 = Lean == true;
    else
        v21 = false;
    end;

    u2.On = v21;
end;

function u2.Thaw(p22) -- Line: 101
    -- upvalues: u2 (copy)
    local v23 = u2;
    v23.Thawed = v23.Thawed + 1;

    if p22 < 0 then
        local v24 = u2;
        v24.ThawLate = v24.ThawLate + 1;
    end;
end;

function u2.Stop(p25, p26, p27) -- Line: 110
    -- upvalues: u3 (copy), u2 (copy), SoundService (copy), u8 (ref), u4 (copy), u5 (copy), u6 (copy), u7 (copy)
    if not p25 then
        return;
    end;

    if #u3 > 0 then
        local v28 = nil;

        for i = #u3, 1, -1 do
            if u3[i] == p25 then
                v28 = i;
                break;
            end;

            local _ = i;
        end;

        if v28 then
            return;
        end;
    end;

    local v29 = p25.IsPlaying == false;

    if p26 or (v29 or not u2.On) then
        if not (p26 or (v29 or (tonumber(p25.Volume) or 0) <= u2.AUDIBLE)) then
            local v30 = u2;
            v30.Cut = v30.Cut + 1;
        end;

        if p27 then
            p25.Volume = 0;
        end;

        p25:Stop();

        return;
    end;

    local v31 = tonumber(p25.Volume) or 0;
    p25.Volume = 0;
    local v32 = u2;
    v32.Soft = v32.Soft + 1;

    if u2.AUDIBLE < v31 then
        local v33 = u2;
        v33.Loud = v33.Loud + 1;
    end;

    local v34;

    if u2.Read then
        v34 = u2.Read();
    else
        local v35;
        v35, v34 = pcall(SoundService.GetMixerTime, SoundService);

        if not (v35 and (type(v34) == "number" and (v34 == v34 and (v34 ~= 0 and math.abs(v34) < 1000000000000)))) then
            v34 = u8;
        end;
    end;

    local v36 = #u3 + 1;
    local v37;

    if u2.Os then
        v37 = u2.Os();
    else
        v37 = os.clock();
    end;

    u3[v36] = p25;
    u4[v36] = v34;
    u5[v36] = v34;
    u6[v36] = 0;
    u7[v36] = v37;

    if u2.Most < v36 then
        u2.Most = v36;
    end;
end;

function u2.Now(p38) -- Line: 145
    -- upvalues: u3 (copy), u4 (copy), u5 (copy), u6 (copy), u7 (copy), u2 (copy)
    if #u3 == 0 then
        return;
    end;

    local v39 = nil;

    for i = #u3, 1, -1 do
        if u3[i] == p38 then
            v39 = i;
            break;
        end;

        local _ = i;
    end;

    if v39 then
        local v40 = #u3;
        local v41 = u4[v40];
        local v42 = u5[v40];
        local v43 = u6[v40];
        local v44 = u7[v40];
        u3[v39] = u3[v40];
        u4[v39] = v41;
        u5[v39] = v42;
        u6[v39] = v43;
        u7[v39] = v44;
        u3[v40] = nil;
        u4[v40] = nil;
        u5[v40] = nil;
        u6[v40] = nil;
        u7[v40] = nil;
        local v45 = u2;
        v45.Early = v45.Early + 1;
        pcall(p38.Stop, p38);
    end;
end;

function u2.Step(p46) -- Line: 158
    -- upvalues: u8 (ref), u3 (copy), u2 (copy), u5 (copy), u6 (copy), u4 (copy), u7 (copy)
    u8 = p46;
    local v47 = #u3;

    if v47 == 0 then
        return;
    end;

    local v48;

    if u2.Os then
        v48 = u2.Os();
    else
        v48 = os.clock();
    end;

    for i = v47, 1, -1 do
        if p46 ~= u5[i] then
            u5[i] = p46;
            local v49 = u6;
            v49[i] = v49[i] + 1;
        end;

        local v50;

        if u6[i] >= u2.STEPS then
            v50 = u4[i] == nil and true or p46 - u4[i] >= u2.FLOOR;
        else
            v50 = false;
        end;

        local v51;

        if v50 or v48 - u7[i] >= u2.CAP then
            if not v50 then
                local v52 = u2;
                v52.Capped = v52.Capped + 1;
            end;

            local v53 = u3[i];
            local v54 = #u3;
            local v55 = u4[v54];
            local v56 = u5[v54];
            local v57 = u6[v54];
            local v58 = u7[v54];
            u3[i] = u3[v54];
            u4[i] = v55;
            u5[i] = v56;
            u6[i] = v57;
            u7[i] = v58;
            u3[v54] = nil;
            u4[v54] = nil;
            u5[v54] = nil;
            u6[v54] = nil;
            u7[v54] = nil;
            pcall(v53.Stop, v53);
            v51 = i;
        else
            v51 = i;
        end;
    end;
end;

function u2.Waiting() -- Line: 183
    -- upvalues: u3 (copy)
    return #u3;
end;

function u2.Choke() -- Line: 188
    -- upvalues: u2 (copy)
    if not (u2.RelayChoke and u2.Lean) then
        return false;
    end;

    local v59 = u2;
    v59.Choked = v59.Choked + 1;

    return true;
end;

function u2.Clear() -- Line: 197
    -- upvalues: u2 (copy), u1 (copy), u3 (copy), u4 (copy), u5 (copy), u6 (copy), u7 (copy), u8 (ref)
    local v60 = u1.SoftStop == nil and "Lean" or u1.SoftStop;
    local v61 = u1.RelayChoke ~= false;
    local v62 = u1.Log ~= false;
    u2.BandThaw = u1.BandThaw ~= false;
    u2.Mode = v60;
    u2.RelayChoke = v61;
    u2.Log = v62;
    u2.Lean = false;
    u2.Ready = false;
    u2.On = false;
    u2.Keep = nil;
    u2.Reset();
    table.clear(u3);
    table.clear(u4);
    table.clear(u5);
    table.clear(u6);
    table.clear(u7);
    u8 = nil;
    u2.Read = nil;
    u2.Os = nil;
end;

function u2.Reset() -- Line: 209
    -- upvalues: u2 (copy)
    u2.Thawed = 0;
    u2.ThawLate = 0;
    u2.Soft = 0;
    u2.Loud = 0;
    u2.Capped = 0;
    u2.Early = 0;
    u2.Most = 0;
    u2.Cut = 0;
    u2.Choked = 0;
end;

function u2.Dev(p63) -- Line: 215
    -- upvalues: u2 (copy), u3 (copy), u4 (copy), u5 (copy), u6 (copy), u7 (copy)
    if type(p63) ~= "table" then
        return;
    end;

    if p63.Reset then
        u2.Reset();
    end;

    if p63.BandCommit ~= nil then
        u2.BandThaw = p63.BandCommit ~= true;
    end;

    if p63.SoftStop ~= nil then
        u2.Mode = p63.SoftStop == true and "Lean" or p63.SoftStop;
        local Mode = u2.Mode;
        local Lean = u2.Lean;
        local v64;

        if Mode == "All" then
            v64 = true;
        elseif Mode == "Lean" or Mode == true then
            v64 = Lean == true;
        else
            v64 = false;
        end;

        u2.On = v64;

        if not u2.On then
            for i = #u3, 1, -1 do
                local v65 = u3[i];
                local v66 = #u3;
                local v67 = u4[v66];
                local v68 = u5[v66];
                local v69 = u6[v66];
                local v70 = u7[v66];
                u3[i] = u3[v66];
                u4[i] = v67;
                u5[i] = v68;
                u6[i] = v69;
                u7[i] = v70;
                u3[v66] = nil;
                u4[v66] = nil;
                u5[v66] = nil;
                u6[v66] = nil;
                u7[v66] = nil;
                pcall(v65.Stop, v65);
                local _ = i;
            end;
        end;
    end;

    if p63.RelayChoke ~= nil then
        u2.RelayChoke = p63.RelayChoke == true;
    end;
end;

function u2.Stats() -- Line: 242
    -- upvalues: u2 (copy), u3 (copy)
    return {
        BandThaw = u2.BandThaw,
        SoftStop = u2.On,
        Mode = u2.Mode,
        RelayChoke = u2.RelayChoke,
        Lean = u2.Lean,
        Thawed = u2.Thawed,
        ThawLate = u2.ThawLate,
        Soft = u2.Soft,
        Loud = u2.Loud,
        Capped = u2.Capped,
        Early = u2.Early,
        Most = u2.Most,
        Waiting = #u3,
        Cut = u2.Cut,
        Choked = u2.Choked
    };
end;

function u2.Text() -- Line: 251
    -- upvalues: u2 (copy)
    if not (u2.Ready and (u2.Log and (u2.Lean or u2.On))) then
        return "";
    end;

    local v71 = "not known";

    if u2.Keep then
        local v72, v73, v74 = pcall(u2.Keep);

        if v72 then
            v71 = string.format("%s, %s", tostring(v73 or "not checked"), v74 and "playing" or "not playing");
        end;
    end;

    local string_format = string.format;
    local v75 = not u2.BandThaw and "others\' deep notes by Play(at) (thaw off)" or string.format("%d others\' deep notes thawed (%d a block late)", u2.Thawed, u2.ThawLate);
    local v76;

    if u2.On then
        v76 = string.format("%d notes faded to 0 before their stop (%d still sounding then, %d by the time cap, %d taken back for a new note; at most %d waiting)", u2.Soft, u2.Loud, u2.Capped, u2.Early, u2.Most);
    else
        v76 = string.format("soft stop off: %d notes stopped while sounding", u2.Cut);
    end;

    return string_format("; static fix: %s; %s; %s; keep-alive %s", v75, v76, not (u2.RelayChoke and u2.Lean) and "relay choke off" or string.format("%d other players\' kit strokes one a piece", u2.Choked), v71);
end;

return u2;