-- Decompiled with Potassium's decompiler.

local SoundService = game:GetService("SoundService");
local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local ContentProvider = game:GetService("ContentProvider");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");

local function consoleDevice() -- Line: 17
    -- upvalues: GuiService (copy)
    local success, result = pcall(function() -- Line: 18
        -- upvalues: GuiService (ref)
        return GuiService:IsTenFootInterface();
    end);

    if success then
        success = result == true;
    end;

    return success;
end;

local Shared = ReplicatedStorage:WaitForChild("JBS"):WaitForChild("Shared");
local Config = require(Shared.Config);
local SampleBanks = require(Shared.SampleBanks);
local Chairs = require(Shared.Chairs);
local Instruments = require(Shared.Instruments);
local u1 = {
    Ready = false,
    Status = {
        State = "Loading",
        Seconds = 0,
        Failed = {}
    },
    StatusChanged = require(Shared.Signal).new()
};
local u2 = {
    Tap = nil,
    Expect = 0,
    Heard = 0,
    Silent = 0,
    Late = 0,
    Skipped = 0,
    Cold = 0,
    PerNote = 0,
    List = {},
    Lat = {}
};
local SfxBoard = require(script.Parent:WaitForChild("SfxBoard"));
local SoundQueue = require(Shared.SoundQueue);
local HeldVoices = require(script.Parent:WaitForChild("HeldVoices"));
u2.Log = require(script.Parent:WaitForChild("SilentLog"));
u1.Lean = require(script.Parent:WaitForChild("LeanMix"));
local Aliases = SfxBoard.Aliases;
u1.UIAliases = Aliases;
local u3 = {
    Band = true,
    Mine = true
};
local u4 = {
    UprightBass = 0.75,
    ElectricBass = 0.68,
    Piano = 0.69,
    EPiano = 0.71,
    Organ = 0.53,
    JazzGuitar = 0.35,
    Vibraphone = 0.75,
    EPiano_Fallback = 0.69,
    Organ_Fallback = 0.43
};
local u5 = {
    UprightBass = 1.1,
    ElectricBass = 1,
    Piano = 0.8,
    EPiano = 0.82,
    Organ = 0.61,
    JazzGuitar = 0.65,
    Vibraphone = 0.75,
    EPiano_Fallback = 0.8,
    Organ_Fallback = 0.5
};
local u6 = (SampleBanks.Set == "GS" or SampleBanks.Set == "GS2") and {
    EPiano = { { "AudioTremolo", {
                Frequency = 4.2,
                Depth = 0.14
            } }, { "AudioChorus", {
                Depth = 0.12,
                Mix = 0.25,
                Rate = 0.6
            } } },
    Organ = { { "AudioChorus", {
                Depth = 0.25,
                Mix = 0.4,
                Rate = 6.2
            } }, { "AudioTremolo", {
                Frequency = 6.2,
                Depth = 0.15
            } } },
    Kit = { { "AudioFilter", {
                FilterType = "Lowpass24dB",
                Frequency = 7000,
                Q = 0.707
            } } },
    Perc = { { "AudioFilter", {
                FilterType = "Lowpass24dB",
                Frequency = 16000,
                Q = 0.707
            } } }
} or {
    EPiano = { { "AudioFilter", {
                FilterType = "Lowpass12dB",
                Frequency = 3000,
                Q = 0.707
            } }, { "AudioTremolo", {
                Frequency = 4.2,
                Depth = 0.14
            } }, { "AudioChorus", {
                Depth = 0.12,
                Mix = 0.25,
                Rate = 0.6
            } } },
    UprightBass = { { "AudioFilter", {
                FilterType = "Lowpass12dB",
                Frequency = 2000,
                Q = 0.707
            } } },
    ElectricBass = { { "AudioFilter", {
                FilterType = "Lowpass12dB",
                Frequency = 2000,
                Q = 0.707
            } } },
    JazzGuitar = { { "AudioFilter", {
                FilterType = "Lowpass12dB",
                Frequency = 2500,
                Q = 0.707
            } } },
    Piano = { { "AudioFilter", {
                FilterType = "Lowpass12dB",
                Frequency = 4500,
                Q = 0.707
            } } },
    Kit = { { "AudioFilter", {
                FilterType = "Lowpass12dB",
                Frequency = 7000,
                Q = 0.707
            } } }
};
local u7 = {
    EPiano = "Piano",
    Organ = "Piano"
};
local u8 = {
    EPiano = {
        {
            "AudioEqualizer",
            {
                LowGain = 2,
                MidGain = 1.5,
                HighGain = -9,
                MidRange = NumberRange.new(500, 2400)
            }
        },
        { "AudioTremolo", {
                Frequency = 4.6,
                Depth = 0.32
            } },
        { "AudioChorus", {
                Depth = 0.18,
                Mix = 0.35,
                Rate = 0.7
            } }
    },
    Organ = {
        {
            "AudioEqualizer",
            {
                LowGain = 3,
                MidGain = 0,
                HighGain = -4,
                MidRange = NumberRange.new(400, 3000)
            }
        },
        { "AudioDistortion", {
                Level = 0.12
            } },
        { "AudioChorus", {
                Depth = 0.3,
                Mix = 0.5,
                Rate = 6.2
            } },
        { "AudioTremolo", {
                Frequency = 6.2,
                Depth = 0.22
            } }
    }
};
u1.OwnKeys = require(script.Parent:WaitForChild("OwnKeys"));
u1.OwnKeys.Extend(u4, u5, u6, u7, u8);
require(Shared:WaitForChild("BandLevels")).TrimGains(u4, u5);
u1.Drums = require(script.Parent:WaitForChild("DrumKit")).Extend(u6);
local v9 = {};
local u10 = {};
local u11 = {};
local u12 = nil;
local u13 = nil;
local u14 = {};
local u15 = nil;
local u16 = 0;
local u17 = {};
local u18 = {};
local u19 = {};
local u20 = nil;
local u21 = {};
local u22 = {
    Skipped = 0,
    Open = {},
    ReadyAt = {},
    Wanted = {}
};
local u23 = {
    EKeys = 16
};
local u24 = {};
local u25 = {};
local u26 = {
    EKeys = true
};
local u27 = {
    Saxophones = 0.83,
    Trombones = 1.08,
    Trumpets = 1.06,
    Rhythm = 1
};
local u28 = {};
local u29 = {
    Attack = 0.06,
    Swell = 1.2,
    SwellTime = 2.5
};

local function busGain(p30, p31) -- Line: 90
    -- upvalues: u3 (copy)
    local v32 = tonumber(p31) or 0;
    local math_clamp_ret = math.clamp(v32, 0, 1);

    if u3[p30] then
        return (math_clamp_ret / 0.5) ^ 2;
    end;

    return math_clamp_ret;
end;

local u33 = {
    TRUMPET_1 = 1.17,
    ALTO_LEAD = 1.08,
    TROMBONE_1 = 1.08
};
local u34 = {
    Saxophones = 0.9,
    Trombones = 0.92,
    Trumpets = 0.82,
    Rhythm = 1
};
local u35 = 0;
local u36 = {
    Kick = 0.63
};

for i, v in SampleBanks.Files do
    v9[v.Bank] = v9[v.Bank] or {};
    table.insert(v9[v.Bank], i);
end;

for i, v in v9 do
    table.sort(v, function(p37, p38) -- Line: 193
        local v39 = string.sub(p37, 1, 4) == "ACC_";
        local v40 = string.sub(p38, 1, 4) == "ACC_";

        if v39 == v40 then
            return p37 < p38;
        end;

        return v40;
    end);
    u10[i] = v[1];
end;

u10.Perc = SampleBanks.Instruments.Drums.File;

local function fileUrl(p41) -- Line: 204
    -- upvalues: SampleBanks (copy)
    local v42 = SampleBanks.Files[p41] or SampleBanks.LayerFiles[p41];

    if v42.Cloud == "" then
        return v42.Local;
    end;

    return v42.Cloud;
end;

local function assetOf(p43) -- Line: 213
    -- upvalues: u14 (copy), SampleBanks (copy)
    local v44 = u14[p43];

    if not v44 then
        local v45 = SampleBanks.Files[p43] or SampleBanks.LayerFiles[p43];

        if v45.Cloud == "" then
            v44 = v45.Local;
        else
            v44 = v45.Cloud;
        end;

        u14[p43] = v44;
    end;

    return v44;
end;

local function retryUrl(p46) -- Line: 224
    -- upvalues: SampleBanks (copy), u14 (copy), RunService (copy)
    local v47 = SampleBanks.Files[p46] or SampleBanks.LayerFiles[p46];

    if v47.Cloud ~= "" and (u14[p46] == v47.Cloud and RunService:IsStudio()) then
        return v47.Local;
    end;

    local v48 = u14[p46];

    if not v48 then
        local v49 = SampleBanks.Files[p46] or SampleBanks.LayerFiles[p46];

        if v49.Cloud == "" then
            v48 = v49.Local;
        else
            v48 = v49.Cloud;
        end;

        u14[p46] = v48;
    end;

    return v48;
end;

local function wire(p50, p51, p52) -- Line: 232
    local Wire = Instance.new("Wire");
    Wire.Name = p52 or "Wire";
    Wire.SourceInstance = p50;
    Wire.TargetInstance = p51;
    Wire.Parent = p50;

    return Wire;
end;

local function fader(p53, p54) -- Line: 241
    -- upvalues: u15 (ref)
    local AudioFader = Instance.new("AudioFader");
    AudioFader.Name = p53;
    AudioFader.Volume = p54 or 1;
    AudioFader.Parent = u15;

    return AudioFader;
end;

local u55 = {
    Open = 20000,
    Smooth = 0.35,
    Grow = 1.5,
    Zones = { {
            Name = "Hall",
            Lo = Vector3.new(-46, -10, -31),
            Hi = Vector3.new(46, 40, 61),
            Cutoff = 20000,
            Gain = 1
        }, {
            Name = "Alcove",
            Lo = Vector3.new(-55, -10, 44),
            Hi = Vector3.new(-46, 40, 54),
            Cutoff = 20000,
            Gain = 1
        }, {
            Name = "Room",
            Lo = Vector3.new(-91, -10, -2),
            Hi = Vector3.new(-67.5, 24, 46),
            Cutoff = 420,
            Gain = 0.1
        }, {
            Name = "Wing",
            Lo = Vector3.new(-91, -10, -2),
            Hi = Vector3.new(-46, 24, 46),
            Cutoff = 1300,
            Gain = 0.3
        } },
    Outside = {
        Name = "Outside",
        Cutoff = 600,
        Gain = 0.13
    }
};
local u56 = {
    Gain = 1,
    Bypassed = true,
    Zone = u55.Zones[1],
    LogF = math.log(u55.Open),
    Freq = u55.Open
};

local function buildGraph() -- Line: 295
    -- upvalues: u15 (ref), SoundService (copy), u21 (copy), Config (copy), u3 (copy), u11 (copy), u12 (ref), u56 (copy), u55 (copy), u13 (ref), u2 (copy)
    u15 = Instance.new("Folder");
    u15.Name = "JBS_Audio";
    u15.Parent = SoundService;
    local AudioDeviceOutput = Instance.new("AudioDeviceOutput");
    AudioDeviceOutput.Parent = u15;
    local AudioLimiter = Instance.new("AudioLimiter");
    AudioLimiter.MaxLevel = -1;
    pcall(function() -- Line: 304
        -- upvalues: AudioLimiter (copy)
        AudioLimiter.Release = 0.12;
    end);
    AudioLimiter.Parent = u15;
    local Wire = Instance.new("Wire");
    Wire.Name = "Wire";
    Wire.SourceInstance = AudioLimiter;
    Wire.TargetInstance = AudioDeviceOutput;
    Wire.Parent = AudioLimiter;
    local AudioCompressor = Instance.new("AudioCompressor");
    AudioCompressor.Threshold = -14;
    AudioCompressor.Ratio = 2;
    AudioCompressor.Attack = 0.01;
    AudioCompressor.Release = 0.25;
    pcall(function() -- Line: 314
        -- upvalues: AudioCompressor (copy)
        AudioCompressor.MakeupGain = 2;
    end);
    AudioCompressor.Parent = u15;
    local Wire2 = Instance.new("Wire");
    Wire2.Name = "Wire";
    Wire2.SourceInstance = AudioCompressor;
    Wire2.TargetInstance = AudioLimiter;
    Wire2.Parent = AudioCompressor;
    local Master = Config.Audio.DefaultVolumes.Master;
    local AudioFader = Instance.new("AudioFader");
    AudioFader.Name = "Master";
    AudioFader.Volume = Master or 1;
    AudioFader.Parent = u15;
    u21.Master = AudioFader;
    local AudioFader2 = Instance.new("AudioFader");
    AudioFader2.Name = "Headroom";
    AudioFader2.Volume = 0.5;
    AudioFader2.Parent = u15;
    u21.Headroom = AudioFader2;
    local Master2 = u21.Master;
    local Wire3 = Instance.new("Wire");
    Wire3.Name = "Wire";
    Wire3.SourceInstance = Master2;
    Wire3.TargetInstance = AudioFader2;
    Wire3.Parent = Master2;
    local Wire4 = Instance.new("Wire");
    Wire4.Name = "Wire";
    Wire4.SourceInstance = AudioFader2;
    Wire4.TargetInstance = AudioCompressor;
    Wire4.Parent = AudioFader2;
    local AudioReverb = Instance.new("AudioReverb");
    AudioReverb.Name = "Room";
    AudioReverb.DecayTime = 1.35;
    AudioReverb.DryLevel = -80;
    AudioReverb.WetLevel = -9;
    AudioReverb.Density = 0.9;
    AudioReverb.Diffusion = 0.85;
    AudioReverb.Parent = u15;
    local Master3 = u21.Master;
    local Wire5 = Instance.new("Wire");
    Wire5.Name = "Wire";
    Wire5.SourceInstance = AudioReverb;
    Wire5.TargetInstance = Master3;
    Wire5.Parent = AudioReverb;
    u21.Reverb = AudioReverb;

    for _, v in { "Band", "Mine", "Crowd", "Ambience", "UI" } do
        local v57 = Config.Audio.DefaultVolumes[v] or 1;
        local v58 = tonumber(v57) or 0;
        local math_clamp_ret = math.clamp(v58, 0, 1);

        if u3[v] then
            math_clamp_ret = (math_clamp_ret / 0.5) ^ 2;
        end;

        local AudioFader3 = Instance.new("AudioFader");
        AudioFader3.Name = v;
        AudioFader3.Volume = math_clamp_ret or 1;
        AudioFader3.Parent = u15;
        u21[v] = AudioFader3;
        u11[v] = v57;

        if v ~= "Mine" then
            local v59 = u21[v];
            local Master4 = u21.Master;
            local Wire6 = Instance.new("Wire");
            Wire6.Name = "Wire";
            Wire6.SourceInstance = v59;
            Wire6.TargetInstance = Master4;
            Wire6.Parent = v59;
        end;
    end;

    u11.Master = Config.Audio.DefaultVolumes.Master;
    local v60 = Config.Audio.MineLift or 1;
    local AudioFader3 = Instance.new("AudioFader");
    AudioFader3.Name = "MineOut";
    AudioFader3.Volume = v60 or 1;
    AudioFader3.Parent = u15;
    u21.MineOut = AudioFader3;
    local Mine = u21.Mine;
    local Wire6 = Instance.new("Wire");
    Wire6.Name = "Wire";
    Wire6.SourceInstance = Mine;
    Wire6.TargetInstance = AudioFader3;
    Wire6.Parent = Mine;
    local Master4 = u21.Master;
    local Wire7 = Instance.new("Wire");
    Wire7.Name = "Wire";
    Wire7.SourceInstance = AudioFader3;
    Wire7.TargetInstance = Master4;
    Wire7.Parent = AudioFader3;
    local AudioFader4 = Instance.new("AudioFader");
    AudioFader4.Name = "MineSend";
    AudioFader4.Volume = 0.45;
    AudioFader4.Parent = u15;
    local Wire8 = Instance.new("Wire");
    Wire8.Name = "Wire";
    Wire8.SourceInstance = AudioFader3;
    Wire8.TargetInstance = AudioFader4;
    Wire8.Parent = AudioFader3;
    local Wire9 = Instance.new("Wire");
    Wire9.Name = "Wire";
    Wire9.SourceInstance = AudioFader4;
    Wire9.TargetInstance = AudioReverb;
    Wire9.Parent = AudioFader4;
    local AudioFader5 = Instance.new("AudioFader");
    AudioFader5.Name = "CrowdSend";
    AudioFader5.Volume = 0.6;
    AudioFader5.Parent = u15;
    local Crowd = u21.Crowd;
    local Wire10 = Instance.new("Wire");
    Wire10.Name = "Wire";
    Wire10.SourceInstance = Crowd;
    Wire10.TargetInstance = AudioFader5;
    Wire10.Parent = Crowd;
    local Wire11 = Instance.new("Wire");
    Wire11.Name = "Wire";
    Wire11.SourceInstance = AudioFader5;
    Wire11.TargetInstance = AudioReverb;
    Wire11.Parent = AudioFader5;
    u12 = Instance.new("Attachment");
    u12.Name = "JBS_Listener";
    u12.Parent = workspace.Terrain;
    local AudioListener = Instance.new("AudioListener");
    AudioListener.Name = "BandListener";
    AudioListener.AudioInteractionGroup = "Band";
    AudioListener.Parent = u12;
    local AudioFader6 = Instance.new("AudioFader");
    AudioFader6.Name = "BandIn";
    AudioFader6.Volume = 1;
    AudioFader6.Parent = u15;
    u21.BandIn = AudioFader6;
    local Wire12 = Instance.new("Wire");
    Wire12.Name = "Wire";
    Wire12.SourceInstance = AudioListener;
    Wire12.TargetInstance = AudioFader6;
    Wire12.Parent = AudioListener;
    local AudioFilter = Instance.new("AudioFilter");
    AudioFilter.Name = "BandWalls";
    u56.FilterOk = pcall(function() -- Line: 374
        -- upvalues: AudioFilter (copy), u55 (ref)
        AudioFilter.FilterType = "Lowpass12dB";
        AudioFilter.Frequency = u55.Open;
        AudioFilter.Q = 0.707;
    end);
    pcall(function() -- Line: 379
        -- upvalues: AudioFilter (copy)
        AudioFilter.Bypass = true;
    end);
    AudioFilter.Parent = u15;
    local AudioFader7 = Instance.new("AudioFader");
    AudioFader7.Name = "BandWallsGain";
    AudioFader7.Volume = 1;
    AudioFader7.Parent = u15;
    local Wire13 = Instance.new("Wire");
    Wire13.Name = "Wire";
    Wire13.SourceInstance = AudioFader6;
    Wire13.TargetInstance = AudioFilter;
    Wire13.Parent = AudioFader6;
    local Wire14 = Instance.new("Wire");
    Wire14.Name = "Wire";
    Wire14.SourceInstance = AudioFilter;
    Wire14.TargetInstance = AudioFader7;
    Wire14.Parent = AudioFilter;
    local Band = u21.Band;
    local Wire15 = Instance.new("Wire");
    Wire15.Name = "Wire";
    Wire15.SourceInstance = AudioFader7;
    Wire15.TargetInstance = Band;
    Wire15.Parent = AudioFader7;
    u56.Filter = AudioFilter;
    u56.Fader = AudioFader7;
    local v61 = tonumber(u11.Band) or 0;
    local math_clamp_ret = math.clamp(v61, 0, 1);

    if u3.Band then
        math_clamp_ret = (math_clamp_ret / 0.5) ^ 2;
    end;

    local AudioFader8 = Instance.new("AudioFader");
    AudioFader8.Name = "BandSend";
    AudioFader8.Volume = math_clamp_ret or 1;
    AudioFader8.Parent = u15;
    u21.BandSend = AudioFader8;
    local Wire16 = Instance.new("Wire");
    Wire16.Name = "Wire";
    Wire16.SourceInstance = AudioFader7;
    Wire16.TargetInstance = AudioFader8;
    Wire16.Parent = AudioFader7;
    local Wire17 = Instance.new("Wire");
    Wire17.Name = "Wire";
    Wire17.SourceInstance = AudioFader8;
    Wire17.TargetInstance = AudioReverb;
    Wire17.Parent = AudioFader8;
    local success, result = pcall(Instance.new, "AudioAnalyzer");

    if success and result then
        result.Name = "HealthTap";
        pcall(function() -- Line: 400
            -- upvalues: result (copy)
            result.SpectrumEnabled = false;
        end);
        result.Parent = u15;
        local Wire18 = Instance.new("Wire");
        Wire18.Name = "Wire";
        Wire18.SourceInstance = AudioFader6;
        Wire18.TargetInstance = result;
        Wire18.Parent = AudioFader6;
        u13 = result;
    end;

    local success2, result2 = pcall(Instance.new, "AudioAnalyzer");

    if success2 and result2 then
        result2.Name = "OwnTap";
        pcall(function() -- Line: 411
            -- upvalues: result2 (copy)
            result2.SpectrumEnabled = false;
        end);
        result2.Parent = u15;
        local Mine2 = u21.Mine;
        local Wire18 = Instance.new("Wire");
        Wire18.Name = "Wire";
        Wire18.SourceInstance = Mine2;
        Wire18.TargetInstance = result2;
        Wire18.Parent = Mine2;
        u2.Tap = result2;
    end;

    local AudioListener2 = Instance.new("AudioListener");
    AudioListener2.Name = "CrowdListener";
    AudioListener2.AudioInteractionGroup = "Crowd";
    AudioListener2.Parent = u12;
    local AudioFilter2 = Instance.new("AudioFilter");
    AudioFilter2.Name = "CrowdWalls";
    pcall(function() -- Line: 428
        -- upvalues: AudioFilter2 (copy), u55 (ref)
        AudioFilter2.FilterType = "Lowpass12dB";
        AudioFilter2.Frequency = u55.Open;
        AudioFilter2.Q = 0.707;
    end);
    pcall(function() -- Line: 433
        -- upvalues: AudioFilter2 (copy)
        AudioFilter2.Bypass = true;
    end);
    AudioFilter2.Parent = u15;
    local AudioFader9 = Instance.new("AudioFader");
    AudioFader9.Name = "CrowdWallsGain";
    AudioFader9.Volume = 1;
    AudioFader9.Parent = u15;
    local Wire18 = Instance.new("Wire");
    Wire18.Name = "Wire";
    Wire18.SourceInstance = AudioListener2;
    Wire18.TargetInstance = AudioFilter2;
    Wire18.Parent = AudioListener2;
    local Wire19 = Instance.new("Wire");
    Wire19.Name = "Wire";
    Wire19.SourceInstance = AudioFilter2;
    Wire19.TargetInstance = AudioFader9;
    Wire19.Parent = AudioFilter2;
    local Crowd2 = u21.Crowd;
    local Wire20 = Instance.new("Wire");
    Wire20.Name = "Wire";
    Wire20.SourceInstance = AudioFader9;
    Wire20.TargetInstance = Crowd2;
    Wire20.Parent = AudioFader9;
    u56.CrowdFilter = AudioFilter2;
    u56.CrowdFader = AudioFader9;
end;

local function markerPosition(p62) -- Line: 444
    -- upvalues: Chairs (copy)
    local JazzClub = workspace:FindFirstChild("JazzClub");
    local v63 = JazzClub and (JazzClub:FindFirstChild("Stage") and JazzClub.Stage:FindFirstChild("Markers")) and JazzClub.Stage.Markers:FindFirstChild(p62);

    if v63 then
        return v63.Position + Vector3.new(0, 4, 0);
    end;

    local Index = Chairs.ById[p62].Index;
    local v64 = -40 - math.floor(Index / 7) * 6;

    return Vector3.new(Index % 7 * 6 - 18, 6, v64);
end;

function u1.ChairDistance(p65) -- Line: 455
    -- upvalues: u25 (copy), u12 (ref)
    local v66 = u25[p65];

    return not (v66 and (v66.Parent and u12)) and (1 / 0) or (v66.Parent.WorldPosition - u12.WorldPosition).Magnitude;
end;

function u1.RefreshEmitters() -- Line: 460
    -- upvalues: Chairs (copy), u25 (copy), markerPosition (copy)
    for _, v in Chairs.List do
        local v67 = u25[v.Id];

        if v67 then
            v67.Parent.WorldPosition = markerPosition(v.Id);
        end;
    end;
end;

local function buildEmitters() -- Line: 469
    -- upvalues: Chairs (copy), markerPosition (copy), Config (copy), u25 (copy), u20 (ref)
    for _, v in Chairs.List do
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "JBS_Chair_" .. v.Id;
        Attachment.WorldPosition = markerPosition(v.Id);
        Attachment.Parent = workspace.Terrain;
        local AudioEmitter = Instance.new("AudioEmitter");
        AudioEmitter.Name = "Emitter";
        AudioEmitter.AudioInteractionGroup = "Band";
        AudioEmitter:SetDistanceAttenuation(Config.Audio.StageEmitterCurve);
        AudioEmitter.Parent = Attachment;
        u25[v.Id] = AudioEmitter;
    end;

    u20 = Instance.new("Attachment");
    u20.Name = "JBS_Crowd";
    u20.Parent = workspace.Terrain;
    local AudioEmitter = Instance.new("AudioEmitter");
    AudioEmitter.Name = "Emitter";
    AudioEmitter.AudioInteractionGroup = "Crowd";
    AudioEmitter:SetDistanceAttenuation({
        [0] = 1,
        [60] = 0.8,
        [100] = 0.45,
        [160] = 0.16,
        [240] = 0
    });
    AudioEmitter.Parent = u20;
    u25.__Crowd = AudioEmitter;
    local JazzClub = workspace:FindFirstChild("JazzClub");
    local v68 = JazzClub and JazzClub:FindFirstChild("Spawns") and JazzClub.Spawns:FindFirstChild("Floor");
    u20.WorldPosition = not v68 and Vector3.new(0, 6, 10) or v68.Position + Vector3.new(0, 4, 0);
end;

local u69 = 0;
local u70 = 0;
local u71 = false;
local u72 = 0;

local function placeAt(p73, p74, p75, p76) -- Line: 533
    p73.PlaybackRegion = NumberRange.new(math.max(0, p74 - 0.01), p75);
    p73.TimePosition = p76 or p74;
end;

local u77 = {};
local u78 = 0;
local u79 = 0;
local u80 = false;
local u81 = {};
local u82 = {};
local u83 = {};
local u84 = nil;
local u85 = {};
local u86 = 0;
local u87 = nil;
local u88 = false;
local u89 = {
    Stock = 4,
    Back = 30,
    Sweep = 0,
    Files = nil,
    Prune = 0,
    Dropped = 0,
    Since = {},
    Seen = {},
    Log = require(script.Parent:WaitForChild("SoundLog")),
    Soft = require(script.Parent:WaitForChild("SoloStatic"))
};

function u89.Pc() -- Line: 572
    -- upvalues: u89 (copy)
    u89.M = u89.M or require(script.Parent:WaitForChild("StockHeal"));

    return u89.M;
end;

local function makePlayer(p90) -- Line: 577
    -- upvalues: u89 (copy), u22 (copy), u14 (copy), SampleBanks (copy), u15 (ref), u87 (ref)
    local v91 = (u89.New or Instance.new)("AudioPlayer");
    v91.Name = "Voice";
    local v92;

    if u22.Open[p90] then
        v92 = u14[p90];

        if not v92 then
            local v93 = SampleBanks.Files[p90] or SampleBanks.LayerFiles[p90];

            if v93.Cloud == "" then
                v92 = v93.Local;
            else
                v92 = v93.Cloud;
            end;

            u14[p90] = v92;
        end;
    else
        v92 = "";
    end;

    v91.Asset = v92;
    u89.Log.Born(v91, p90, u22.Open[p90]);
    v91.Looping = false;
    v91.Volume = 0;
    v91.Parent = u15;

    if u87 then
        v91:SetAttribute("JBSBorn", os.clock());
    end;

    return v91;
end;

local u94 = 0;
local u95 = false;
local u96 = {
    Ahead = 0.4,
    Depth = 6,
    OwnLead = 0.36,
    HoldMax = 1.5,
    NoBand = false,
    Commit = 0.12,
    Open = 0.02,
    Starts = 0,
    Late = 0,
    Frame = 0.016666666666666666,
    Exact = 0,
    GateLead = 0.021333333333333333,
    GateCommit = false,
    Speed = Config.Audio.Armed.Speed
};

local function setVol(p97, p98) -- Line: 615
    if p97.Warm or p97.OpenAt then
        p97.WarmVol = p98;

        return;
    end;

    (p97.Gate or p97.Player).Volume = p98;
end;

local function volOf(p99) -- Line: 623
    return (p99.Gate or p99.Player).Volume;
end;

local function quiet(p100) -- Line: 626
    -- upvalues: HeldVoices (copy), u16 (ref), u89 (copy)
    if p100.Gate then
        HeldVoices.Park(p100, u16);
    else
        u89.Soft.Stop(p100.Player, p100.Warm or (p100.OpenAt or p100.Base == 0));
    end;

    p100.StopAt = u16;
    p100.Expr = nil;
    p100.Env = nil;
    p100.Fade = nil;
    p100.CutAt = nil;
    p100.OpenAt = nil;
end;

local function freshReady(p101, p102) -- Line: 638
    -- upvalues: u87 (ref)
    if not p101.IsReady or p101.Asset ~= p102 then
        return false;
    end;

    local v103 = u87 and os.clock() - (p101:GetAttribute("JBSBorn") or 0) < u87;

    return not v103;
end;

function u89.Pick(p104, p105) -- Line: 646
    -- upvalues: u89 (copy)
    for i, v in p104 or {} do
        if v.Asset == p105 and (v.IsReady or not u89.Seen[v]) then
            return table.remove(p104, i);
        end;
    end;

    return nil;
end;

local function canReuse(p106, p107) -- Line: 661
    -- upvalues: u80 (ref), u88 (ref), u95 (ref), u16 (ref)
    if not (u80 and (p106.Used and not (u88 or u95))) then
        return false;
    end;

    local Player = p106.Player;
    local v108;

    if Player.Asset == p107 then
        v108 = Player.IsReady and not Player.IsPlaying and u16 - (p106.StopAt or (-1 / 0)) >= 0.1;
    else
        v108 = false;
    end;

    return v108;
end;

local function renew(p109, p110, p111) -- Line: 670
    -- upvalues: u14 (copy), SampleBanks (copy), u80 (ref), u88 (ref), u95 (ref), u16 (ref), u79 (ref), u94 (ref), u81 (copy), u87 (ref), u82 (copy), u78 (ref), u77 (copy), u89 (copy), makePlayer (copy), u83 (copy)
    local u112 = p110 or p109.File;
    local v113 = u112;
    local u114 = u14[v113];

    if not u114 then
        local v115 = SampleBanks.Files[v113] or SampleBanks.LayerFiles[v113];

        if v115.Cloud == "" then
            u114 = v115.Local;
        else
            u114 = v115.Cloud;
        end;

        u14[v113] = u114;
    end;

    p109.SimReadyAt = nil;

    if not p109.Used and p109.Player.Asset == u114 then
        p109.Used = true;

        return;
    end;

    if p111 then
        local v116;

        if u80 and (p109.Used and not (u88 or u95)) then
            local Player = p109.Player;

            if Player.Asset == u114 then
                v116 = Player.IsReady and not Player.IsPlaying and u16 - (p109.StopAt or (-1 / 0)) >= 0.1;
            else
                v116 = false;
            end;
        else
            v116 = false;
        end;

        if v116 then
            u79 = u79 + 1;
            u94 = u94 + 1;
            p109.File = u112;

            return;
        end;
    end;

    p109.Used = true;
    local u117 = u81[u112];

    local function fresh() -- Line: 687
        -- upvalues: u117 (copy), u114 (copy), u87 (ref)
        for i, v in u117 or {} do
            local v118;

            if v.IsReady and u114 == v.Asset then
                local v119 = u87 and os.clock() - (v:GetAttribute("JBSBorn") or 0) < u87;
                v118 = not v119;
            else
                v118 = false;
            end;

            if v118 then
                return table.remove(u117, i);
            end;
        end;

        return nil;
    end;

    local function played() -- Line: 695
        -- upvalues: u88 (ref), u82 (ref), u112 (ref), u114 (copy), u79 (ref)
        if u88 then
            return nil;
        end;

        local v120 = u82[u112];

        for i, v in v120 or {} do
            if v.IsReady and v.Asset == u114 then
                u79 = u79 + 1;

                return table.remove(v120, i);
            end;
        end;

        return nil;
    end;

    local v121;

    if u80 then
        v121 = played() or fresh();
    else
        v121 = fresh() or played();
    end;

    if not v121 then
        u78 = u78 + 1;
        u77[u112] = math.min(20, (u77[u112] or 4) + 2);
        v121 = u89.Pick(u117, u114) or makePlayer(u112);

        if u87 then
            local os_clock_ret = os.clock();
            local v122 = v121:GetAttribute("JBSBorn") or os.clock();
            p109.SimReadyAt = u16 + math.max(0, u87 - (os_clock_ret - v122));
        end;
    end;

    local Player = p109.Player;
    local File = p109.File;
    u89.Since[v121] = nil;
    p109.Player = v121;
    p109.File = u112;
    local Wire = Instance.new("Wire");
    Wire.Name = "Wire";
    Wire.SourceInstance = v121;
    Wire.TargetInstance = nil;
    Wire.Parent = v121;
    p109.Wire = Wire;

    if Player then
        table.insert(u83, {
            Player = Player,
            File = File,
            From = u16,
            Vol = not Player.IsPlaying and 0 or Player.Volume
        });
    end;
end;

local function claim(p123, p124, p125, p126) -- Line: 740
    -- upvalues: renew (copy)
    if not p123.Gate then
        renew(p123, p125, p126);
    end;

    p123.Wire.TargetInstance = p124;
end;

local u127 = {};

local function fileReady(p128) -- Line: 750
    -- upvalues: u127 (copy), u14 (copy), SampleBanks (copy)
    local v129 = u127[p128];
    local v130;

    if v129 == nil then
        v130 = false;
    else
        v130 = false;
        local Asset = v129.Asset;
        local v131 = u14[p128];

        if not v131 then
            local v132 = SampleBanks.Files[p128] or SampleBanks.LayerFiles[p128];

            if v132.Cloud == "" then
                v131 = v132.Local;
            else
                v131 = v132.Cloud;
            end;

            u14[p128] = v131;
        end;

        if Asset == v131 then
            v130 = v129.IsReady == true;
        end;
    end;

    return v130;
end;

local u133 = {};

local function layerReady(p134) -- Line: 761
    -- upvalues: SampleBanks (copy), u127 (copy), u14 (copy)
    local v135;

    if SampleBanks.LayerFiles[p134] == nil then
        v135 = false;
    else
        local v136 = u127[p134];

        if v136 == nil then
            v135 = false;
        else
            v135 = false;
            local Asset = v136.Asset;
            local v137 = u14[p134];

            if not v137 then
                local v138 = SampleBanks.Files[p134] or SampleBanks.LayerFiles[p134];

                if v138.Cloud == "" then
                    v137 = v138.Local;
                else
                    v137 = v138.Cloud;
                end;

                u14[p134] = v137;
            end;

            if Asset == v137 then
                v135 = v136.IsReady == true;
            end;
        end;
    end;

    return v135;
end;

function u22.Has(p139) -- Line: 768
    -- upvalues: u22 (copy)
    local v140 = u22.ReadyAt[p139];

    if v140 and os.clock() - v140 >= 0.15 then
        return true;
    end;

    local v141 = u22;
    v141.Skipped = v141.Skipped + 1;

    if not v140 and u22.Queue then
        u22.Queue:Bump(p139);
    end;

    return false;
end;

function u22.All(p142) -- Line: 781
    -- upvalues: u22 (copy)
    for _, v in p142 do
        if not u22.ReadyAt[v] then
            return false;
        end;
    end;

    return true;
end;

local function stepPlayers() -- Line: 791
    -- upvalues: u89 (copy), u16 (ref), u83 (copy), u82 (copy), u127 (copy), u88 (ref), u80 (ref), u14 (copy), SampleBanks (copy), u81 (copy), u77 (copy), makePlayer (copy), u17 (copy), u22 (copy), u1 (copy)
    u89.Soft.Step(u16);

    for i = #u83, 1, -1 do
        local v143 = u83[i];
        local v144 = u16 - v143.From;
        local v145;

        if v144 < 0.03 and v143.Vol > 0 then
            local v146 = 1 - v144 / 0.03;
            v143.Player.Volume = v143.Vol * v146 * v146;
            v145 = i;
        elseif v143.Stopped then
            if v144 >= 0.13 then
                local Player = v143.Player;
                local File = v143.File;
                local v147;

                if File then
                    v147 = u82[File];
                else
                    v147 = File;
                end;

                if File and not v147 then
                    v147 = {};
                    u82[File] = v147;
                end;

                local v148 = v147 and (u127[File] and not u88);

                if v148 then
                    if #v147 < (u80 and 16 or 6) then
                        v148 = Player.Parent;

                        if v148 then
                            local Asset = Player.Asset;
                            local v149 = u14[File];

                            if not v149 then
                                local v150 = SampleBanks.Files[File] or SampleBanks.LayerFiles[File];

                                if v150.Cloud == "" then
                                    v149 = v150.Local;
                                else
                                    v149 = v150.Cloud;
                                end;

                                u14[File] = v149;
                            end;

                            v148 = Asset == v149;
                        end;
                    else
                        v148 = false;
                    end;
                end;

                if v148 and (Player.IsReady and not Player.IsPlaying) then
                    v145 = i;

                    for _, child in Player:GetChildren() do
                        child:Destroy();
                    end;

                    Player.Volume = 0;
                    u89.Since[Player] = nil;
                    table.insert(v147, Player);
                    table.remove(u83, v145);
                elseif v148 and (u80 and v144 < 1) then
                    v145 = i;
                else
                    Player:Destroy();
                    table.remove(u83, i);
                    v145 = i;
                end;
            else
                v145 = i;
            end;
        else
            v143.Stopped = true;
            u89.Soft.Stop(v143.Player, false, true);
            v145 = i;
        end;
    end;

    local function topUp(p151, p152) -- Line: 830
        -- upvalues: u81 (ref), u14 (ref), SampleBanks (ref), u82 (ref), u89 (ref), u77 (ref), u80 (ref), makePlayer (ref)
        local v153 = u81[p151];

        if not v153 then
            v153 = {};
            u81[p151] = v153;
        end;

        local v154 = u14[p151];

        if not v154 then
            local v155 = SampleBanks.Files[p151] or SampleBanks.LayerFiles[p151];

            if v155.Cloud == "" then
                v154 = v155.Local;
            else
                v154 = v155.Cloud;
            end;

            u14[p151] = v154;
        end;

        for _, v in { v153, u82[p151] or {} } do
            local v156 = v;

            for i = #v, 1, -1 do
                local v157;

                if v156[i].Asset == v154 then
                    v157 = i;
                else
                    v156[i]:Destroy();
                    table.remove(v156, i);
                    v157 = i;
                end;
            end;
        end;

        local v158 = 0;

        for _, v in v153 do
            if not u89.Seen[v] or v.IsReady then
                v158 = v158 + 1;
            end;
        end;

        local v159 = u77[p151] or p152;

        for i = 1, math.min(2, v159 - v158, u80 and 2 or 2 * v159 - #v153) do
            local v160 = makePlayer(p151);
            table.insert(v153, v160);
            local _ = i;
        end;
    end;

    for i, v in SampleBanks.Files do
        if u17[v.Bank] then
            local v161 = u127[i];
            local v162;

            if v161 == nil then
                v162 = false;
            else
                v162 = false;
                local Asset = v161.Asset;
                local v163 = u14[i];

                if not v163 then
                    local v164 = SampleBanks.Files[i] or SampleBanks.LayerFiles[i];

                    if v164.Cloud == "" then
                        v163 = v164.Local;
                    else
                        v163 = v164.Cloud;
                    end;

                    u14[i] = v163;
                end;

                if Asset == v163 then
                    v162 = v161.IsReady == true;
                end;
            end;

            if v162 then
                topUp(i, 4);
            end;
        end;
    end;

    for i, v in SampleBanks.LayerFiles do
        if u17[v.Bank] and u127[i] then
            local v165 = u127[i];
            local v166;

            if v165 == nil then
                v166 = false;
            else
                v166 = false;
                local Asset = v165.Asset;
                local v167 = u14[i];

                if not v167 then
                    local v168 = SampleBanks.Files[i] or SampleBanks.LayerFiles[i];

                    if v168.Cloud == "" then
                        v167 = v168.Local;
                    else
                        v167 = v168.Cloud;
                    end;

                    u14[i] = v167;
                end;

                if Asset == v167 then
                    v166 = v165.IsReady == true;
                end;
            end;

            if v166 then
                topUp(i, 2);
            end;
        end;
    end;

    if not u89.Files then
        u89.Files = {};

        for i in SampleBanks.Files do
            table.insert(u89.Files, i);
        end;

        for i in SampleBanks.LayerFiles do
            table.insert(u89.Files, i);
        end;

        table.sort(u89.Files);
    end;

    u89.Sweep = u89.Sweep % math.max(1, #u89.Files) + 1;
    local v169 = u89.Files[u89.Sweep];

    if not (v169 and u22.ReadyAt[v169]) then
        return;
    end;

    local u170 = u14[v169];

    if not u170 then
        local v171 = SampleBanks.Files[v169] or SampleBanks.LayerFiles[v169];

        if v171.Cloud == "" then
            u170 = v171.Local;
        else
            u170 = v171.Cloud;
        end;

        u14[v169] = u170;
    end;

    local function stale(p172, p173, p174) -- Line: 889
        -- upvalues: u170 (copy), u89 (ref), u16 (ref)
        if p172.Asset == u170 and p172.IsReady then
            u89.Seen[p172] = true;

            if u89.Since[p172] then
                u89.Since[p172] = nil;
            end;

            return false;
        end;

        local v175 = p173 or u89.Seen[p172];

        if not (v175 or p174) then
            return false;
        end;

        local v176 = u89.Since[p172];

        if not v176 then
            u89.Since[p172] = u16;

            return false;
        end;

        if v175 then
            p174 = u89.Stock;
        end;

        return p174 <= u16 - v176;
    end;

    for i, v in { u81[v169] or {}, u82[v169] or {} } do
        local v177 = v;
        local v178 = i;

        for i2 = #v, 1, -1 do
            local v179 = v177[i2];
            local v180;

            if v178 == 1 and not u80 then
                v180 = u89.Pc().Fresh;
            else
                v180 = nil;
            end;

            local v181;

            if stale(v179, v178 == 2, v180) then
                local Seen = u89.Seen;
                u89.Since[v179] = nil;
                Seen[v179] = nil;
                table.remove(v177, i2);
                v179:Destroy();
                local v182 = u89;
                v182.Dropped = v182.Dropped + 1;
                u89.Log.Drop(v178, v179);
                v181 = i2;
            else
                v181 = i2;
            end;
        end;
    end;

    local v183 = u127[v169];

    if v183 and (u22.Open[v169] and stale(v183, nil, u89.Back)) then
        local v184 = makePlayer(v169);
        v184.Name = "Loader";
        u127[v169] = v184;
        u89.Since[v184] = u16;
        v183:Destroy();
        local v185 = u89;
        v185.Dropped = v185.Dropped + 1;
        u89.Log.Drop(3, v183, v184, nil, u89.Seen[v183]);

        if u89.Seen[v183] and not u80 then
            u89.Pc().Lost(u16, u1.StockTest);
        end;

        local Seen = u89.Seen;
        u89.Since[v183] = nil;
        Seen[v183] = nil;
    end;

    local v186 = u89;
    v186.Prune = v186.Prune - 1;

    if u89.Prune <= 0 then
        u89.Prune = 600;

        for _, v in { u89.Since, u89.Seen } do
            local v187 = v;

            for i in v do
                if not i.Parent then
                    v187[i] = nil;
                end;
            end;
        end;
    end;
end;

u1.StockTest = {
    Heal = u89,
    Step = stepPlayers,
    Spares = u81,
    Used = u82,
    Loaders = u127,
    Want = u77,
    Pools = u17,
    Loading = u22,
    Retiring = u83,

    Set = function(p188, p189) -- Line: 949, Name: Set
        -- upvalues: RunService (copy), u80 (ref), u16 (ref)
        if RunService:IsStudio() then
            u80 = p188;
            u16 = p189;
        end;
    end
};

local function silentRegion(p190) -- Line: 958
    -- upvalues: SampleBanks (copy)
    local v191 = {};

    for _, v in SampleBanks.Instruments do
        local v192 = v;

        for _, v2 in v.Slots or {} do
            if (v2.File or v192.File) == p190 then
                table.insert(v191, { v2.Start, v2.Start + v2.Length });
            end;
        end;

        for _, v2 in v192.Hits or {} do
            if (v2.File or v192.File) == p190 then
                table.insert(v191, { v2.Start, v2.Start + v2.Length });
            end;
        end;
    end;

    table.sort(v191, function(p193, p194) -- Line: 972
        return p193[1] < p194[1];
    end);

    if #v191 < 2 then
        return nil;
    end;

    local v195 = v191[1][2];

    for i = 2, #v191 do
        local v196 = v191[i];

        if v196[1] - v195 >= 0.08 and v196[1] - v195 <= 2 then
            return NumberRange.new(v195 + 0.02, v196[1] - 0.02);
        end;

        v195 = math.max(v195, v196[2]);
        local _ = i;
    end;

    return nil;
end;

local function keep(p197) -- Line: 990
    -- upvalues: u85 (copy), u84 (ref)
    if not p197 or u85[p197] then
        return;
    end;

    local v198;

    if u84 then
        local v199 = u84;
        v198 = Instance.new("Wire");
        v198.Name = "KeepAlive";
        v198.SourceInstance = v199;
        v198.TargetInstance = p197;
        v198.Parent = v199;
    else
        v198 = true;
    end;

    u85[p197] = v198;
end;

function u89.Unkeep(p200) -- Line: 997
    -- upvalues: u85 (copy)
    local v201 = u85[p200];
    u85[p200] = nil;

    if v201 and v201 ~= true then
        v201:Destroy();
    end;
end;

local Perc = u10.Perc;
local u202 = nil;

local function startKeepAlive() -- Line: 1011
    -- upvalues: u202 (ref), u22 (copy), Perc (copy), u84 (ref), silentRegion (copy), u15 (ref), makePlayer (copy), u85 (copy), u14 (copy), SampleBanks (copy)
    if u202 == "bad" or (u202 == "checking" or not u22.Open[Perc]) then
        return;
    end;

    if not u84 then
        local v203 = silentRegion(Perc);

        if not (v203 and u15) then
            u202 = "bad";

            return;
        end;

        local v204 = makePlayer(Perc);
        v204.Name = "KeepAlive";
        local Min = v203.Min;
        local Max = v203.Max;
        v204.PlaybackRegion = NumberRange.new(math.max(0, Min - 0.01), Max);
        v204.TimePosition = Min;
        v204.LoopRegion = v203;
        v204.Looping = true;
        v204.Volume = 0;
        u84 = v204;

        for i in u85 do
            local Wire = Instance.new("Wire");
            Wire.Name = "KeepAlive";
            Wire.SourceInstance = v204;
            Wire.TargetInstance = i;
            Wire.Parent = v204;
            u85[i] = Wire;
        end;
    end;

    local Asset = u84.Asset;
    local v205 = Perc;
    local v206 = u14[v205];

    if not v206 then
        local v207 = SampleBanks.Files[v205] or SampleBanks.LayerFiles[v205];

        if v207.Cloud == "" then
            v206 = v207.Local;
        else
            v206 = v207.Cloud;
        end;

        u14[v205] = v206;
    end;

    if Asset ~= v206 then
        u84:Stop();
        u84.Volume = 0;
        local v208 = Perc;
        local v209 = u14[v208];

        if not v209 then
            local v210 = SampleBanks.Files[v208] or SampleBanks.LayerFiles[v208];

            if v210.Cloud == "" then
                v209 = v210.Local;
            else
                v209 = v210.Cloud;
            end;

            u14[v208] = v209;
        end;

        u84.Asset = v209;
        u202 = nil;
    end;

    if not u84.IsReady then
        return;
    end;

    if u202 ~= nil then
        if u202 == "ok" and not u84.IsPlaying then
            u84.Volume = 1;
            u84:Play();
        end;

        return;
    end;

    u202 = "checking";
    local u211 = u84;
    task.spawn(function() -- Line: 1044
        -- upvalues: u211 (copy), u202 (ref)
        local success, result = pcall(u211.GetWaveformAsync, u211, u211.PlaybackRegion, 128);
        local v212;

        if success and (type(result) == "table" and #result > 0) then
            v212 = 0;

            for _, v in result do
                local math_abs_ret = math.abs(v);
                v212 = math.max(v212, math_abs_ret);
            end;
        else
            v212 = (1 / 0);
        end;

        if v212 <= 0.0001 then
            u202 = "ok";

            return;
        end;

        u202 = "bad";
        warn("[JBS] the silent keep-alive region is not silent; it stays off:", u211.PlaybackRegion, v212);
    end);
end;

local u213 = {};

local function newVoice(p214, p215, p216) -- Line: 1071
    -- upvalues: u10 (copy), makePlayer (copy), u21 (copy)
    local v217 = p216 or u10[p214];
    local v218 = makePlayer(v217);
    local v219 = p215 or u21.Mine;
    local Wire = Instance.new("Wire");
    Wire.Name = "Wire";
    Wire.SourceInstance = v218;
    Wire.TargetInstance = v219;
    Wire.Parent = v218;

    return {
        BusyUntil = (-1 / 0),
        EndAt = nil,
        Releasing = false,
        Base = 0,
        Handle = 0,
        Player = v218,
        Wire = Wire,
        Bank = p214,
        File = v217
    };
end;

local function buildPools() -- Line: 1078
    -- upvalues: Config (copy), SampleBanks (copy), u23 (copy), u213 (copy), newVoice (copy), u17 (copy), u18 (copy), u21 (copy), makePlayer (copy), u127 (copy), u24 (copy), u19 (copy)
    local table_clone_ret = table.clone(Config.Audio.VoicesPerBank);

    for i in SampleBanks.Banks do
        if table_clone_ret[i] == nil and u23[i] then
            table_clone_ret[i] = u23[i];
        end;
    end;

    for i, v in table_clone_ret do
        if SampleBanks.Banks[i] then
            u213[i] = v * 2;
            local v220 = i;
            local v221 = {};

            for i2 = 1, v do
                local v222 = newVoice(v220);
                table.insert(v221, v222);
                local _ = i2;
            end;

            u17[v220] = v221;
        end;
    end;

    for i = 1, 10 do
        local v223 = newVoice("Perc", u21.UI, SampleBanks.Instruments.UI.File);
        table.insert(u18, v223);
        local _ = i;
    end;

    for i in SampleBanks.Files do
        local v224 = makePlayer(i);
        v224.Name = "Loader";
        u127[i] = v224;
    end;

    for _, v in { "Drums", "LatinPerc", "UI", "City" } do
        local v225 = SampleBanks.Instruments[v];

        if v225 then
            for i, v2 in v225.Hits do
                u24[i] = v2;
                u19[i] = v225.Layers;
            end;
        end;
    end;
end;

local u226 = nil;

function u22.Layers() -- Line: 1117
    -- upvalues: Config (copy), u226 (ref), UserInputService (copy), GuiService (copy), SampleBanks (copy), u17 (copy), u89 (copy)
    local v227 = Config.Audio.LayerFiles or {};
    local v228 = u226;

    if v228 == nil then
        local v229;

        if UserInputService.TouchEnabled then
            v228 = not (UserInputService.KeyboardEnabled and UserInputService.MouseEnabled);

            if not v228 then
                v228, v229 = pcall(function() -- Line: 18
                    -- upvalues: GuiService (ref)
                    return GuiService:IsTenFootInterface();
                end);

                if v228 then
                    v228 = v229 == true;
                end;
            end;
        else
            v228, v229 = pcall(function() -- Line: 18
                -- upvalues: GuiService (ref)
                return GuiService:IsTenFootInterface();
            end);

            if v228 then
                v228 = v229 == true;
            end;
        end;
    end;

    local v230 = {};
    local v231;

    if v228 then
        v231 = v227.Touch;
    else
        v231 = v227.Other;
    end;

    if v231 then
        for i, v in SampleBanks.LayerFiles do
            if u17[v.Bank] then
                table.insert(v230, i);
            end;
        end;

        table.sort(v230);
    end;

    if v228 then
        return v230;
    end;

    return u89.Pc().Fit(v230, SampleBanks.Files, SampleBanks.LayerFiles);
end;

local function allocate(p232, p233, p234) -- Line: 1139
    -- upvalues: u80 (ref), u88 (ref), u14 (copy), SampleBanks (copy), u16 (ref), u95 (ref), u17 (copy), u213 (copy), newVoice (copy)
    local v235 = nil;
    local v236 = (1 / 0);
    local v237 = nil;
    local v238 = (1 / 0);
    local v239;

    if p234 and (u80 and not u88) then
        v239 = u14[p234];

        if not v239 then
            local v240 = SampleBanks.Files[p234] or SampleBanks.LayerFiles[p234];

            if v240.Cloud == "" then
                v239 = v240.Local;
            else
                v239 = v240.Cloud;
            end;

            u14[p234] = v239;
        end;
    else
        v239 = nil;
    end;

    local v241 = nil;

    for _, v in p232 do
        if v.BusyUntil <= u16 and not v.Pending then
            if not v239 then
                return v;
            end;

            if v.Used then
                local v242;

                if u80 and (v.Used and not (u88 or u95)) then
                    local Player = v.Player;

                    if Player.Asset == v239 then
                        v242 = Player.IsReady and not Player.IsPlaying and u16 - (v.StopAt or (-1 / 0)) >= 0.1;
                    else
                        v242 = false;
                    end;
                else
                    v242 = false;
                end;

                if v242 then
                    return v;
                end;

                if not (v.Used or (v.Player.Asset ~= v239 or not v.Player.IsReady)) then
                    return v;
                end;
            elseif not (v.Used or (v.Player.Asset ~= v239 or not v.Player.IsReady)) then
                return v;
            end;

            v241 = v241 or v;
        elseif not v.Pending then
            if (v.Prio or 0) >= 1000 then
                if v.BusyUntil < v238 then
                    v238 = v.BusyUntil;
                    v237 = v;
                end;
            elseif v.BusyUntil < v236 then
                v236 = v.BusyUntil;
                v235 = v;
            end;
        end;
    end;

    if v241 then
        return v241;
    end;

    local v243 = v235 or v237;
    local v244 = p232[1] and p232[1].Bank;

    if not (v244 and (u17[v244] == p232 and #p232 < (u213[v244] or 0))) then
        if v243 then
            v243.EndAt = nil;
            v243.Releasing = false;
        end;

        return v243;
    end;

    local v245 = newVoice(v244);
    v245.Used = true;
    table.insert(p232, v245);

    return v245;
end;

local function target(p246) -- Line: 1190
    -- upvalues: u21 (copy), u25 (copy)
    if p246 == "Mine" then
        return u21.Mine;
    end;

    if p246 == "UI" then
        return u21.UI;
    end;

    if p246 == "Crowd" then
        return u25.__Crowd;
    end;

    if p246 == "Ambience" then
        return u21.Ambience;
    end;

    if p246 == "Band2D" then
        return u21.Band;
    end;

    return u25[p246] or u21.Band;
end;

local u247 = {};

local function fxInput(p248, p249, p250) -- Line: 1208
    -- upvalues: u8 (copy), u6 (copy), u247 (copy), u15 (ref), u1 (copy), u85 (copy), u84 (ref)
    local v251;

    if p250 then
        v251 = u8;
    else
        v251 = u6;
    end;

    local v252 = v251[p248];

    if not (v252 and p249) then
        return p249;
    end;

    if p250 then
        p248 = p248 .. "_Fallback";
    end;

    local v253 = u247[p248];

    if not v253 then
        v253 = {};
        u247[p248] = v253;
    end;

    if v253[p249] and v253[p249].Parent then
        return v253[p249];
    end;

    local v254 = nil;
    local v255 = nil;

    for _, v in v252 do
        local success, result = pcall(Instance.new, v[1]);

        if success and result then
            result.Name = p248 .. "_" .. v[1];

            for i, v2 in v[2] do
                pcall(function() -- Line: 1228
                    -- upvalues: result (copy), i (copy), v2 (copy)
                    result[i] = v2;
                end);
            end;

            result.Parent = u15;
            u1.OwnKeys.Made(v252, result);

            if v254 then
                local Wire = Instance.new("Wire");
                Wire.Name = "FX";
                Wire.SourceInstance = v254;
                Wire.TargetInstance = result;
                Wire.Parent = v254;
            end;

            v254 = result;
            v255 = v255 or result;
        end;
    end;

    if not v255 then
        return p249;
    end;

    local Wire = Instance.new("Wire");
    Wire.Name = "FXOut";
    Wire.SourceInstance = v254;
    Wire.TargetInstance = p249;
    Wire.Parent = v254;
    v253[p249] = v255;

    if v255 then
        if u85[v255] then
            return v255;
        end;

        local v256;

        if u84 then
            local v257 = u84;
            v256 = Instance.new("Wire");
            v256.Name = "KeepAlive";
            v256.SourceInstance = v257;
            v256.TargetInstance = v255;
            v256.Parent = v257;
        else
            v256 = true;
        end;

        u85[v255] = v256;
    end;

    return v255;
end;

local u258 = {};
local Random_new_ret = Random.new();
local Feel = Config.Audio.Feel;
local u259 = {};
local Random_new_ret2 = Random.new();

local function chairFeel(p260) -- Line: 1306
    -- upvalues: u259 (copy), Feel (copy)
    local v261 = u259[p260];

    if not v261 then
        local v262 = 7;

        for i = 1, #p260 do
            v262 = (v262 * 31 + string.byte(p260, i)) % 2147483647;
            local _ = i;
        end;

        local Random_new_ret3 = Random.new(v262);
        local v263 = Feel.Scale and (Feel.Scale[p260] or 1) or 1;
        v261 = {
            Ms = (Random_new_ret3:NextNumber() * 2 - 1) * Feel.Ms * v263,
            Cents = (Random_new_ret3:NextNumber() * 2 - 1) * Feel.Cents * v263,
            K = v263
        };
        u259[p260] = v261;
    end;

    return v261;
end;

local function allocateFor(p264, p265, p266, p267) -- Line: 1340
    -- upvalues: HeldVoices (copy), u16 (ref), allocate (copy), u21 (copy), u1 (copy)
    local v268 = p266 == "Mine" and (p267 and HeldVoices.On) and HeldVoices.Take(p267, u16);

    if v268 then
        return v268;
    end;

    local v269 = allocate(p264, p265, p267);

    if v269 or p266 ~= "Mine" then
        return v269;
    end;

    local v270 = (-1 / 0);
    local v271 = nil;

    for _, v in p264 do
        if v.Pending and (v.StartAt and (v270 < v.StartAt and v.Wire.TargetInstance ~= u21.Mine)) then
            v270 = v.StartAt;
            v271 = v;
        end;
    end;

    if v271 then
        u1.Cancel(v271.Handle);
        v271.Links = nil;
    end;

    return v271;
end;

local function allocateFree(p272) -- Line: 1365
    -- upvalues: u16 (ref)
    for _, v in p272 do
        if v.BusyUntil <= u16 and not v.Pending then
            return v;
        end;
    end;

    return nil;
end;

local Phone = Config.Audio.Phone;
local Lookahead = Config.Audio.Lookahead;
local Probe = Config.Audio.Probe;
local u273 = {
    Tap = nil,
    Cur = nil,
    Next = (-1 / 0),
    Need = nil,
    Count = 0,
    Heard = 0,
    Lost = 0,
    Off = false,
    Pick = nil,
    Slots = nil,
    SimSlow = nil,
    SimLate = 0,
    Turn = 0,
    CycleAt = nil,
    Keep = nil,
    List = {},
    Lead = Config.Audio.Lookahead,
    Kinds = {},
    Order = { "Fresh", "Played", "Frozen" }
};
local u274 = {};
local u275 = {
    BASS = 80,
    DRUMS = 75,
    ALTO_LEAD = 70,
    TROMBONE_1 = 70,
    TRUMPET_1 = 70,
    TENOR_1 = 60,
    TRUMPET_2 = 60,
    BARI_1 = 60,
    GUITAR = 40,
    ACCESSORY = 35,
    PERC = 30
};
local u276 = {
    Busy = 0,
    Lost = 0,
    Gaps = 0,
    Thinned = 0,
    Cut = 0,
    Peak = 0,
    Active = 0,
    Typical = nil,
    Warm = 0,
    Run = 0,
    RunFrames = 0,
    WinT = 0,
    WinBusy = 0,
    WinLost = 0,
    Clean = 0,
    Changes = 0,
    QuietUntil = (-1 / 0),
    CamJumps = 0,
    InUse = 0,
    Cold = 0,
    Late = 0,
    Trial = nil,
    Undone = 0,
    Block = {},
    Blocks = {}
};

local function hitVariant(p277, p278, p279, p280, p281) -- Line: 1274
    -- upvalues: u19 (copy), SampleBanks (copy), u258 (copy), Random_new_ret (copy), u127 (copy), u14 (copy), u133 (copy)
    local v282 = u19[p278];
    local Base = SampleBanks.Base;

    if not (p277.Layers and (v282 and Base)) then
        return p277;
    end;

    local v283 = SampleBanks.LayerFor(v282, p279);
    local v284 = u258[p280];

    if v284 and (v284.Layer == v283 and (p281 - v284.At < 0.6 and Random_new_ret:NextNumber() < 0.4)) then
        local v285 = v283 == Base and (SampleBanks.MidiVel(p279) < (v282[Base] or 0) and "p" or "f") or Base;

        if v282[v285] and (v285 == Base or p277.Layers[v285]) then
            v283 = v285;
        end;
    end;

    u258[p280] = {
        Layer = v283,
        At = p281
    };
    local v286 = v283 and v283 ~= Base and p277.Layers[v283];

    if v286 then
        local File = v286.File;
        local v287;

        if SampleBanks.LayerFiles[File] == nil then
            v287 = false;
        else
            local v288 = u127[File];

            if v288 == nil then
                v287 = false;
            else
                v287 = false;
                local Asset = v288.Asset;
                local v289 = u14[File];

                if not v289 then
                    local v290 = SampleBanks.Files[File] or SampleBanks.LayerFiles[File];

                    if v290.Cloud == "" then
                        v289 = v290.Local;
                    else
                        v289 = v290.Cloud;
                    end;

                    u14[File] = v289;
                end;

                if Asset == v289 then
                    v287 = v288.IsReady == true;
                end;
            end;
        end;

        if v287 then
            u133[v283] = (u133[v283] or 0) + 1;

            return v286;
        end;
    end;

    u133[Base] = (u133[Base] or 0) + 1;

    return p277;
end;

local u291 = {
    Level = 0,
    Floor = 0,
    Reason = "full",
    Sim = nil,
    SimUntil = (-1 / 0),
    Yield = 0,
    YieldAt = (-1 / 0),
    AsideAt = (-1 / 0),
    Asides = 0,
    AsideRow = 0,
    ShortWas = (1 / 0)
};

local function applyFeel(p292, p293, p294, p295) -- Line: 1321
    -- upvalues: Feel (copy), chairFeel (copy), Random_new_ret2 (copy)
    if not Feel or type(p292) ~= "string" then
        return p293, 1, p294;
    end;

    local v296 = chairFeel(p292);
    local v297 = v296.Ms + (Random_new_ret2:NextNumber() * 2 - 1) * Feel.JitterMs * v296.K;
    local v298 = not p295 and 1 or 2 ^ ((v296.Cents + (Random_new_ret2:NextNumber() * 2 - 1) * Feel.JitterCents * v296.K) / 1200);

    if p294 and Feel.Vel then
        local v299 = p294 * (1 + (Random_new_ret2:NextNumber() * 2 - 1) * Feel.Vel);
        p294 = math.clamp(v299, 0, 1);
    end;

    return p293 + v297 / 1000, v298, p294;
end;

local u300 = {
    PIANO = 2,
    GUITAR = 2,
    ACCESSORY = 2
};

local function pickSlot(p301, p302, p303) -- Line: 1253
    -- upvalues: SampleBanks (copy), u127 (copy), u14 (copy), u133 (copy)
    if p303 and p301.LayerSlots then
        local v304 = SampleBanks.LayerFor(p301.Layers, p303);

        if v304 and (v304 ~= SampleBanks.Base and p301.LayerSlots[v304]) then
            local v305, v306 = SampleBanks.PickSlot(p301, p302, v304);

            if v305 then
                local File = v305.File;
                local v307;

                if SampleBanks.LayerFiles[File] == nil then
                    v307 = false;
                else
                    local v308 = u127[File];

                    if v308 == nil then
                        v307 = false;
                    else
                        v307 = false;
                        local Asset = v308.Asset;
                        local v309 = u14[File];

                        if not v309 then
                            local v310 = SampleBanks.Files[File] or SampleBanks.LayerFiles[File];

                            if v310.Cloud == "" then
                                v309 = v310.Local;
                            else
                                v309 = v310.Cloud;
                            end;

                            u14[File] = v309;
                        end;

                        if Asset == v309 then
                            v307 = v308.IsReady == true;
                        end;
                    end;
                end;

                if v307 then
                    u133[v304] = (u133[v304] or 0) + 1;

                    return v305, v306;
                end;
            end;
        end;

        u133[SampleBanks.Base or "base"] = (u133[SampleBanks.Base or "base"] or 0) + 1;
    end;

    return SampleBanks.PickSlot(p301, p302);
end;

for _, v in u273.Order do
    u273.Kinds[v] = {
        N = 0,
        Lost = 0,
        DeepN = 0,
        DeepMax = nil,
        List = {}
    };
end;

local u311 = nil;

local function bandNote(p312) -- Line: 1433
    local v313;

    if p312 == "Mine" or (p312 == "UI" or p312 == "Crowd") then
        v313 = false;
    else
        v313 = p312 ~= "Ambience";
    end;

    return v313;
end;

local function notePrio(p314, p315, p316, p317) -- Line: 1437
    -- upvalues: u1 (copy), Phone (copy), Config (copy), u275 (copy)
    if p314 == "Mine" or p314 == "UI" then
        return 1000;
    end;

    if p314 == "Crowd" or p314 == "Ambience" then
        return 10;
    end;

    if p316 then
        return (p316 ~= "mistake" or not u1.Lean.On) and 90 or Phone.Lean.MistakePrio;
    end;

    local AccessoryLead = Config.Audio.AccessoryLead;

    return not (AccessoryLead and (AccessoryLead.Prio and (p317 and (p315 == AccessoryLead.Chair and (AccessoryLead.Level and AccessoryLead.Level[p317]))))) and (u275[p315] or 40) or AccessoryLead.Prio;
end;

u1.NotePrio = notePrio;

local function setMixLevel(p318, p319) -- Line: 1454
    -- upvalues: u291 (copy), Phone (copy), u276 (copy), u274 (copy), u80 (ref), u1 (copy)
    local math_clamp_ret = math.clamp(p318, u291.Floor, #Phone.Levels);

    if math_clamp_ret == u291.Level then
        return;
    end;

    u291.Level = math_clamp_ret;
    u291.Reason = p319;
    local v320 = u276;
    v320.Changes = v320.Changes + 1;
    u276.Clean = 0;
    table.clear(u274);
    local v321 = Phone.Levels[math_clamp_ret];
    local l_print = print;
    local string_format = string.format;
    local v322;

    if v321 then
        local v323;

        if u80 then
            v323 = v321.TouchVoices or v321.Voices;
        else
            v323 = v321.Voices;
        end;

        v322 = string.format("%d starts, %d voices", v321.Starts, v323);
    else
        v322 = "full band";
    end;

    l_print(string_format("[JBS] audio: band mix level %d (%s): %s; %d gaps, %d notes thinned so far", math_clamp_ret, p319, v322, u276.Gaps, u276.Thinned));

    if u276.Changes <= 6 and p319 ~= "dev" then
        u1.Report("AudioHealth", string.format("L%d_%s", math_clamp_ret, p319));
    end;
end;

function u291.Cap(p324) -- Line: 1476
    -- upvalues: u80 (ref), u1 (copy), HeldVoices (copy), Phone (copy), u291 (copy), u16 (ref)
    if not u80 then
        return p324.Voices;
    end;

    local v325;

    if u1.Lean.On then
        v325 = u1.Lean.Band(p324, #HeldVoices.All);
    else
        local v326 = p324.TouchVoices or p324.Voices;
        local math_max_ret = math.max(Phone.Budget - #HeldVoices.All, Phone.Stage);
        v325 = math.min(v326, math_max_ret);
    end;

    local v327 = v325 - u291.Yield;

    if (HeldVoices.Short > 0 or HeldVoices.Growing > 0) and u16 - u291.AsideAt < Phone.AsideFor then
        local math_min_ret = math.min(v327, Phone.Aside);

        return math.max(math_min_ret, Phone.Least);
    end;

    local v328;

    if u1.Lean.On then
        v328 = u1.Lean.Least(#HeldVoices.All, u291.Yield);
    else
        v328 = Phone.Least;
    end;

    return math.max(v327, v328);
end;

function u291.Lost() -- Line: 1492
    -- upvalues: HeldVoices (copy), u291 (copy), Phone (copy), u16 (ref)
    if HeldVoices.NoProof then
        return;
    end;

    u291.Yield = math.min(u291.Yield + 3, Phone.YieldMax);
    u291.YieldAt = u16;
end;

function u291.MakeRoom() -- Line: 1502
    -- upvalues: u291 (copy), u16 (ref), Phone (copy), HeldVoices (copy), u17 (copy), u276 (copy)
    if u291.Yield > 0 and u16 - u291.YieldAt > Phone.YieldBack then
        local v329 = u291;
        v329.Yield = v329.Yield - 1;
        u291.YieldAt = u16;
    end;

    if HeldVoices.Trying ~= 0 or HeldVoices.Growing ~= 0 then
        if HeldVoices.Short ~= 0 or HeldVoices.Growing ~= 0 then
            local v330;

            if u291.AsideRow >= 3 then
                v330 = Phone.AsideRest;
            else
                v330 = Phone.AsideEvery;
            end;

            if u16 - u291.AsideAt >= v330 then
                u291.AsideRow = HeldVoices.Trying == 0 and 0 or (HeldVoices.Trying < u291.ShortWas and 1 or u291.AsideRow + 1);
                u291.ShortWas = HeldVoices.Trying;
                u291.AsideAt = u16;
                local v331 = u291;
                v331.Asides = v331.Asides + 1;
                local v332 = {};

                for _, v in u17 do
                    for _, v2 in v do
                        if not (v2.Gate or (v2.Pending or (v2.Releasing or (u16 >= v2.BusyUntil or (v2.Prio or 1000) >= 1000)))) then
                            table.insert(v332, v2);
                        end;
                    end;
                end;

                table.sort(v332, function(p333, p334) -- Line: 1526
                    return p333.Prio < p334.Prio;
                end);

                for i = 1, #v332 - Phone.Aside do
                    local v335 = v332[i];
                    v335.GaveWay = true;
                    v335.Releasing = true;
                    v335.Fade = nil;
                    local Volume = (v335.Gate or v335.Player).Volume;
                    v335.EndAt = u16;
                    v335.ReleaseFrom = u16;
                    v335.ReleaseVol = Volume;
                    v335.BusyUntil = u16 + 0.07 + 0.02;
                    local v336 = u276;
                    v336.Cut = v336.Cut + 1;
                    local _ = i;
                end;

                return;
            end;
        end;

        return;
    end;

    u291.AsideRow = 0;
    u291.ShortWas = (1 / 0);
end;

local function admit(p337, p338, p339) -- Line: 1541
    -- upvalues: Phone (copy), u291 (copy), u1 (copy), u274 (copy), u28 (copy), u300 (copy), u276 (copy), u17 (copy), u16 (ref)
    local v340 = Phone.Levels[u291.Level];

    if not v340 then
        return true;
    end;

    local Lean = u1.Lean;
    local v341, v342, v343, v344 = Lean.Scan(u274, u28, p339, p338, Phone.Window);

    if p337 < 90 and (u300[p338] or (1 / 0)) <= v342 then
        local v345 = u276;
        v345.Thinned = v345.Thinned + 1;
        Lean.Skipped(p338);

        return false;
    end;

    if v340.Starts <= v341 then
        local v346 = u276;
        v346.Thinned = v346.Thinned + 1;

        if not v343 or p337 <= v343.Prio then
            Lean.Skipped(p338, p337);

            return false;
        end;

        u1.Cancel(v343.Handle);
        table.remove(u274, v344);
        Lean.Skipped(v343.Chair, v343.Prio);
    end;

    local v347 = u291.Cap(v340) + (p337 ~= Phone.Lean.MistakePrio and 0 or Phone.Lean.Reserve);
    local v348;

    if Lean.On then
        v348 = Lean.Full(p339, v347);
    else
        v348 = v347 <= u276.Active;
    end;

    if v348 then
        local v349 = (1 / 0);
        local v350 = nil;

        for _, v in u17 do
            for _, v2 in v do
                if not v2.Pending then
                    local v351;

                    if Lean.On then
                        v351 = p339;
                    else
                        v351 = u16;
                    end;

                    if v351 < v2.BusyUntil and not v2.GaveWay then
                        local v352 = nil;

                        if (v2.Prio or 1000) >= 1000 then
                            v352 = nil;
                        elseif v2.Releasing then
                            v352 = -1000000 + (v2.ReleaseFrom or 0);
                        elseif (v2.Prio or 1000) < p337 then
                            v352 = v2.Prio * 1000 + ((v2.StartAt or u16) - u16);
                        end;

                        if v352 and v352 < v349 then
                            v350 = v2;
                            v349 = v352;
                        end;
                    end;
                end;
            end;
        end;

        if not v350 then
            local v353 = u276;
            v353.Thinned = v353.Thinned + 1;

            if Lean.On and Lean.Bump(u274, p337, p339) then
                return true;
            end;

            Lean.Skipped(p338, p337);

            return false;
        end;

        v350.GaveWay = true;

        if not v350.Releasing then
            v350.EndAt = u16;
            v350.BusyUntil = u16 + 0.07 + 0.02;
            v350.Releasing = true;
            v350.ReleaseFrom = u16;
            v350.ReleaseVol = v350.Player.Volume;
            v350.Fade = nil;
        end;

        local v354 = u276;
        v354.Active = v354.Active - 1;
        local v355 = u276;
        v355.Cut = v355.Cut + 1;
    end;

    return true;
end;

u1.MixTest = {
    Admit = admit,
    Queued = u274,
    Handles = u28,
    Pools = u17,
    Mix = u291,
    Health = u276,
    SetVol = setVol,
    Warm = u96
};

local function track(p356, p357, p358, p359, p360, p361) -- Line: 1622
    -- upvalues: u71 (ref), u16 (ref), Lookahead (copy), u276 (copy), u291 (copy), u274 (copy)
    p356.Prio = p358;
    p356.Want = p356.Base;

    if u71 then
        p356.Player:SetAttribute("QAChair", p359 or "");
        p356.Player:SetAttribute("QAPrio", p358);
    end;

    if p360 <= u16 + Lookahead and not p356.Gate then
        local v362 = u276;
        v362.Active = v362.Active + 1;

        if u276.Active > u276.Peak then
            u276.Peak = u276.Active;
        end;
    end;

    if p361 and (u291.Level > 0 and p356.Pending) then
        table.insert(u274, {
            At = p360,
            Prio = p358,
            Handle = p357,
            Chair = p359
        });
    end;

    if u291.Sim and p361 then
        if u276.Active > u291.Sim then
            u291.SimUntil = p360 + 0.25;
        end;

        if p360 < u291.SimUntil then
            p356.Base = 0;

            if p356.Warm or p356.OpenAt then
                p356.WarmVol = 0;

                return;
            end;

            (p356.Gate or p356.Player).Volume = 0;
        end;
    end;
end;

local function probeSlow() -- Line: 1650
    -- upvalues: u273 (copy), Phone (copy)
    local v363 = not u273.Off;

    if v363 then
        if u273.Need == nil then
            v363 = false;
        else
            v363 = u273.Need > Phone.SlowAt;
        end;
    end;

    return v363;
end;

local function stepDown(p364, p365) -- Line: 1655
    -- upvalues: u291 (copy), Phone (copy), u16 (ref), u276 (copy), u273 (copy), setMixLevel (copy)
    if u291.Level >= #Phone.Levels or u16 < (u276.Block[p364] or (-1 / 0)) then
        return false;
    end;

    u276.Trial = {
        Windows = 0,
        Lost = 0,
        Busy = 0,
        Reason = p364,
        From = u291.Level,
        Ratio = p365,
        Need = u273.Need
    };
    setMixLevel(u291.Level + 1, p364);
    u276.Trial.Level = u291.Level;

    return true;
end;

local function mixWindow(p366, p367) -- Line: 1674
    -- upvalues: u276 (copy), Phone (copy), u273 (copy), u291 (copy), setMixLevel (copy), u16 (ref), stepDown (copy)
    local Trial = u276.Trial;

    if not Trial then
        local v368 = not u273.Off;

        if v368 then
            if u273.Need == nil then
                v368 = false;
            else
                v368 = u273.Need > Phone.SlowAt;
            end;
        end;

        if v368 and stepDown("slow", p366) then
            return;
        end;

        if Phone.StepDownAt > p366 then
            if p366 < Phone.StepDownAt / 3 and not v368 then
                local v369 = u276;
                v369.Clean = v369.Clean + p367;

                if u276.Clean >= Phone.StepUpAfter and u291.Level > u291.Floor then
                    setMixLevel(u291.Level - 1, "clean");

                    return;
                end;
            else
                u276.Clean = 0;
            end;

            return;
        end;

        u276.Clean = 0;
        stepDown("gaps", p366);

        return;
    end;

    Trial.Windows = Trial.Windows + 1;
    Trial.Lost = Trial.Lost + u276.WinLost;
    Trial.Busy = Trial.Busy + u276.WinBusy;

    if Trial.Windows < Phone.Trial then
        return;
    end;

    local v370;

    if Trial.Reason == "slow" then
        if u273.Need == nil or Trial.Need == nil then
            v370 = false;
        else
            v370 = u273.Need <= Trial.Need * 0.75;
        end;
    else
        v370 = Trial.Lost / math.max(1, Trial.Busy) <= Trial.Ratio * 0.5;
    end;

    if v370 or u291.Level ~= Trial.Level then
        u276.Trial = nil;

        return;
    end;

    if u291.Level < #Phone.Levels then
        Trial.Windows = 0;
        Trial.Lost = 0;
        Trial.Busy = 0;
        setMixLevel(u291.Level + 1, Trial.Reason);
        Trial.Level = u291.Level;

        return;
    end;

    u276.Trial = nil;
    local v371 = (u276.Blocks[Trial.Reason] or 0) + 1;
    u276.Blocks[Trial.Reason] = v371;
    u276.Block[Trial.Reason] = u16 + Phone.Block * 2 ^ (v371 - 1);
    local v372 = u276;
    v372.Undone = v372.Undone + 1;
    setMixLevel(Trial.From, "undo");
end;

local function healthStep(p373, p374, p375, p376) -- Line: 1732
    -- upvalues: u276 (copy), u13 (ref), u16 (ref), Phone (copy), mixWindow (copy)
    u276.Active = p375;

    if not u13 then
        return;
    end;

    if u16 < u276.QuietUntil then
        u276.Run = 0;
        u276.RunFrames = 0;

        return;
    end;

    local RmsLevel = u13.RmsLevel;

    if p374 < 2 or (type(RmsLevel) ~= "number" or (not p376 or p376 <= 0)) then
        u276.Run = 0;
        u276.RunFrames = 0;

        return;
    end;

    local v377 = math.log10(RmsLevel + 1e-6) * 20 - math.log10(p376) * 10;

    if u276.Typical == nil then
        u276.Typical = v377;

        return;
    end;

    local v378 = u276;
    v378.Busy = v378.Busy + 1;
    local v379 = u276;
    v379.Warm = v379.Warm + 1;
    local v380 = u276;
    v380.WinBusy = v380.WinBusy + 1;

    if u276.Warm > 60 and v377 < u276.Typical - Phone.GapDb then
        local v381 = u276;
        v381.Run = v381.Run + p373;
        local v382 = u276;
        v382.RunFrames = v382.RunFrames + 1;

        if u276.Run > Phone.MaxGap then
            u276.Typical = v377;
            u276.Run = 0;
            u276.RunFrames = 0;
        end;
    else
        if u276.Run >= 0.04 then
            local v383 = u276;
            v383.Gaps = v383.Gaps + 1;
            local v384 = u276;
            v384.Lost = v384.Lost + u276.RunFrames;
            local v385 = u276;
            v385.WinLost = v385.WinLost + u276.RunFrames;
        end;

        u276.Run = 0;
        u276.RunFrames = 0;
        local v386 = u276;
        v386.Typical = v386.Typical + (v377 - u276.Typical) * math.min(1, p373 * 0.7);
    end;

    local v387 = u276;
    v387.WinT = v387.WinT + p373;

    if u276.WinT >= Phone.StepWindow then
        if u276.WinBusy >= 90 then
            mixWindow(u276.WinLost / u276.WinBusy, u276.WinT);
        end;

        u276.WinT = 0;
        u276.WinBusy = 0;
        u276.WinLost = 0;
    end;
end;

function u1.OwnExpect(p388, p389) -- Line: 1797
    -- upvalues: u28 (copy), u2 (copy), u96 (copy), u16 (ref)
    local v390;

    if p388 then
        v390 = u28[p388];
    else
        v390 = p388;
    end;

    if not (v390 and (u2.Tap and type(p389) == "number")) then
        return;
    end;

    if #u2.List < 400 then
        local v391 = {
            Max = 0,
            H = p388,
            V = v390,
            From = p389,
            Until = p389 + 0.35,
            Clk = u96.ReadAt,
            Mix = u16,
            Took = v390.Took,
            TookTries = v390.TookTries,
            TookOkAge = v390.TookOkAge
        };

        if v390.Gate then
            local Player = v390.Player;
            v391.A = v390.An;
            v391.P = Player;
            local v392 = u2;
            v392.PerNote = v392.PerNote + 1;
        end;

        table.insert(u2.List, v391);
        local v393 = u2;
        v393.Expect = v393.Expect + 1;
    end;
end;

function u1.OwnCheckReset() -- Line: 1815
    -- upvalues: u2 (copy), HeldVoices (copy), u291 (copy), u16 (ref), u89 (copy)
    u2.PerNote = 0;
    table.clear(u2.List);
    table.clear(u2.Lat);
    u2.Expect = 0;
    u2.Heard = 0;
    u2.Silent = 0;
    u2.Late = 0;
    u2.Skipped = 0;
    u2.Cold = 0;
    HeldVoices.Miss = 0;
    HeldVoices.Rebuilt = 0;
    HeldVoices.Failed = 0;
    u291.Asides = 0;
    HeldVoices.AfterReset();
    u2.Log.Reset(u16);
    u89.Log.Reset();
    u291.Yield = math.floor(u291.Yield / 2);
end;

function u1.OwnCheckDrop() -- Line: 1829
    -- upvalues: u2 (copy)
    local v394 = #u2.List;
    u2.Expect = math.max(0, u2.Expect - v394);
    table.clear(u2.List);

    return v394;
end;

function u1.OwnCheckStats() -- Line: 1837
    -- upvalues: u2 (copy), u96 (copy), HeldVoices (copy), u291 (copy), u80 (ref), Phone (copy)
    local table_clone_ret = table.clone(u2.Lat);
    table.sort(table_clone_ret);

    local function q(p395) -- Line: 1840
        -- upvalues: table_clone_ret (copy)
        if #table_clone_ret == 0 then
            return nil;
        end;

        local math_ceil_ret = math.ceil(#table_clone_ret * p395);
        local v396 = table_clone_ret[math.clamp(math_ceil_ret, 1, #table_clone_ret)] * 1000 + 0.5;

        return math.floor(v396);
    end;

    local v397 = {
        Expect = u2.Expect,
        Heard = u2.Heard,
        Silent = u2.Silent,
        Late = u2.Late,
        Skipped = u2.Skipped,
        Cold = u2.Cold,
        Waiting = #u2.List
    };
    local v398;

    if #table_clone_ret == 0 then
        v398 = nil;
    else
        local math_ceil_ret = math.ceil(#table_clone_ret * 0.5);
        local v399 = table_clone_ret[math.clamp(math_ceil_ret, 1, #table_clone_ret)] * 1000 + 0.5;
        v398 = math.floor(v399);
    end;

    v397.MidMs = v398;
    local v400;

    if #table_clone_ret == 0 then
        v400 = nil;
    else
        local math_ceil_ret = math.ceil(#table_clone_ret * 0.9);
        local v401 = table_clone_ret[math.clamp(math_ceil_ret, 1, #table_clone_ret)] * 1000 + 0.5;
        v400 = math.floor(v401);
    end;

    v397.P90Ms = v400;
    v397.Tap = u2.Tap ~= nil;
    v397.PerNote = u2.PerNote;
    v397.Frozen = u96.Starts;
    v397.FrozenLate = u96.Late;
    v397.Exact = u96.Exact;
    local v402;

    if HeldVoices.On then
        v402 = HeldVoices.Stats();
    else
        v402 = nil;
    end;

    v397.Held = v402;
    v397.Asides = u291.Asides;
    v397.Yield = u291.Yield;
    local v403;

    if u80 and Phone.Levels[u291.Level] then
        v403 = u291.Cap(Phone.Levels[u291.Level]);
    else
        v403 = nil;
    end;

    v397.Cap = v403;
    v397.Lean = u80;

    return v397;
end;

local function ownStep() -- Line: 1857
    -- upvalues: u2 (copy), u21 (copy), u16 (ref), u96 (copy), u276 (copy), u291 (copy), HeldVoices (copy)
    local List = u2.List;
    local Tap = u2.Tap;
    u2.Log.Frame();

    if #List == 0 or not Tap then
        return;
    end;

    local math_max_ret = math.max(Tap.PeakLevel or 0, Tap.RmsLevel or 0);
    local v404 = not u21.Mine and 1 or u21.Mine.Volume;

    for i = #List, 1, -1 do
        local v405 = List[i];
        local V = v405.V;
        local v406;

        if u16 >= v405.From then
            local v407 = v405.A ~= nil;
            local v408;

            if V.Fade then
                v408 = V.Fade.To;
            else
                v408 = V.Handle == v405.H and (V.Gain or 1) or 1;
            end;

            local v409 = (V.Base or 0) * v408 * (v407 and 1 or v404);
            local v410;

            if v407 then
                v410 = math.max(v405.A.PeakLevel or 0, v405.A.RmsLevel or 0);
            else
                v410 = math_max_ret;
            end;

            if V.Cancelled == v405.H then
                local v411 = u2;
                v411.Skipped = v411.Skipped + 1;
                table.remove(List, i);
                v406 = i;
            elseif v407 and (V.Handle ~= v405.H or V.Player ~= v405.P) then
                local v412 = u2;
                v412.Silent = v412.Silent + 1;
                u2.Log.Silent(v405, nil, u16, u96.ReadAt, u276.InUse);
                u291.Lost();
                table.remove(List, i);
                v406 = i;
            elseif V.Handle == v405.H and V.Releasing and (V.ReleaseFrom or u16) <= v405.From + 0.05 or v409 < 0.01 then
                local v413 = u2;
                v413.Skipped = v413.Skipped + 1;
                table.remove(List, i);
                v406 = i;
            elseif v409 * 0.12 <= v410 and (v407 or (V.Handle ~= v405.H or V.Player.IsReady)) then
                local v414 = u16 - v405.From;
                local v415 = u2;
                v415.Heard = v415.Heard + 1;

                if v414 > 0.12 then
                    local v416 = u2;
                    v416.Late = v416.Late + 1;
                end;

                if #u2.Lat < 3000 then
                    table.insert(u2.Lat, v414);
                end;

                if v407 then
                    HeldVoices.Proved(V, u16, v405.H, v410 * 0.12);
                end;

                table.remove(List, i);
                v406 = i;
            elseif u16 > v405.Until then
                local v417 = u2;
                v417.Silent = v417.Silent + 1;
                u2.Log.Silent(v405, v410 / v409, u16, u96.ReadAt, u276.InUse);

                if v407 then
                    HeldVoices.Suspect(V, u16);
                    u291.Lost();
                end;

                table.remove(List, i);
                v406 = i;
            elseif v405.Max * v409 < v410 then
                v405.Max = v410 / v409;
                v406 = i;
            else
                v406 = i;
            end;
        else
            v406 = i;
        end;
    end;
end;

function u1.KeepOwnSpares(p418, p419, u420) -- Line: 1925
    -- upvalues: Instruments (copy), SampleBanks (copy), u1 (copy), u77 (copy), HeldVoices (copy), u22 (copy), u26 (copy), u7 (copy), u16 (ref)
    local success, result = pcall(Instruments.Get, p418);

    if success then
        if result then
            success = SampleBanks.Instruments[result.Sample];
        else
            success = result;
        end;
    end;

    if not success then
        return;
    end;

    local v421 = {
        [success.File or ""] = true
    };

    for _, v in success.Slots or {} do
        if v.File then
            v421[v.File] = true;
        end;
    end;

    for _, v in success.Hits or {} do
        local v422 = u1.Drums.Index(v, "Mine");

        if v422.File then
            v421[v422.File] = true;
        end;
    end;

    for i in v421 do
        if SampleBanks.Files[i] then
            local v423 = u77[i] or 4;
            local math_min_ret = math.min(p419, 20);
            u77[i] = math.max(v423, math_min_ret);
        end;
    end;

    if HeldVoices.On then
        local u424 = {};

        local function add(p425) -- Line: 1950
            -- upvalues: result (copy), HeldVoices (ref), u424 (copy), SampleBanks (ref), u1 (ref), u420 (copy)
            local v426 = (p425.Hits == nil or p425.Slots ~= nil) and (result.Mono and "Line" or "Chord") or "Kit";

            for _, v in p425.Slots or {} do
                local v427 = v.File or p425.File;
                local v428;

                if v.LoopStart then
                    v428 = v.LoopStart;
                else
                    v428 = v.Start;
                end;

                HeldVoices.Loud(v427, NumberRange.new(v428, (math.min(v.LoopEnd or (1 / 0), v428 + 0.5, v.Start + v.Length))));
                local v429;

                if SampleBanks.Files[v427] then
                    v429 = v426;
                else
                    v429 = nil;
                end;

                u424[v427] = v429;
            end;

            for i, v in p425.Hits or {} do
                local v430 = u1.Drums.Index(v, "Mine");
                local v431 = v430.File or p425.File;

                if not u1.Drums.Spare(result, i, v430, u420) then
                    if v430.Length >= 0.3 then
                        HeldVoices.Loud(v431, NumberRange.new(v430.Start, v430.Start + 0.25));
                    end;

                    local v432;

                    if SampleBanks.Files[v431] then
                        v432 = v426;
                    else
                        v432 = nil;
                    end;

                    u424[v431] = v432;
                end;
            end;
        end;

        add(success);
        u22.OwnWait = nil;
        local v433 = u26[success.Bank] and SampleBanks.Instruments[u7[result.Sample]];

        if v433 then
            for i in u424 do
                if not u22.ReadyAt[i] then
                    u22.OwnWait = {
                        Inst = p418,
                        N = p419,
                        Sample = result.Sample,
                        Need = u420
                    };
                end;
            end;

            if u22.OwnWait then
                add(v433);
            end;
        end;

        local Bind = HeldVoices.Bind;
        local v434;

        if u420 and u1.Lean.On then
            v434 = u1.Lean.Wants(u420, u424);
        else
            v434 = nil;
        end;

        Bind(u424, u16, v434);
    end;
end;

function u1.DropOwnVoices() -- Line: 1991
    -- upvalues: u22 (copy), HeldVoices (copy), u16 (ref)
    u22.OwnWait = nil;

    if HeldVoices.On then
        HeldVoices.Bind({}, u16);
    end;
end;

local function probeSlots() -- Line: 2010
    -- upvalues: u273 (copy), SampleBanks (copy), u17 (copy)
    if u273.Slots then
        return u273.Slots;
    end;

    local v435 = {};

    for _, v in SampleBanks.Instruments do
        if v.Kind == "Pitched" and (u17[v.Bank] and v.Slots) then
            local v436 = v;

            for _, v2 in v.Slots do
                local v437 = {
                    File = v2.File or v436.File,
                    Min = v2.Start,
                    Max = v2.Start + math.min(v2.Length, 1.5)
                };
                table.insert(v435, v437);
            end;
        end;
    end;

    u273.Slots = v435;

    return v435;
end;

local function probeLine(p438) -- Line: 2026
    print("[JBS] audio: " .. p438);
end;

local function probeDone(p439, p440) -- Line: 2030
    -- upvalues: u273 (copy), Probe (copy)
    local Cur = u273.Cur;
    u273.Cur = nil;
    pcall(function() -- Line: 2033
        -- upvalues: Cur (copy)
        Cur.Player:Stop();
    end);

    if u273.Order[u273.Turn % #u273.Order + 1] == "Fresh" or p440 then
        u273.Keep = nil;
        Cur.Player:Destroy();
    else
        u273.Keep = {
            Player = Cur.Player,
            File = Cur.File
        };
    end;

    local v441 = u273.Kinds[Cur.Kind or "Fresh"];

    if v441 then
        v441.N = v441.N + 1;

        if p440 then
            v441.Lost = v441.Lost + 1;
        else
            table.insert(v441.List, p439);

            if #v441.List > 30 then
                table.remove(v441.List, 1);
            end;
        end;

        if Cur.Deep then
            v441.DeepN = v441.DeepN + 1;
            v441.DeepMax = math.max(v441.DeepMax or 0, p439);
        end;
    end;

    if Cur.Kind and Cur.Kind ~= "Fresh" then
        return;
    end;

    local v442 = u273;
    v442.Count = v442.Count + 1;

    if p440 then
        local v443 = u273;
        v443.Lost = v443.Lost + 1;

        if u273.Heard == 0 then
            if u273.Lost >= Probe.NoSignal then
                u273.Off = true;
                local string_format_ret = string.format("start-delay probe off (nothing heard by its analyzer); band lead %.2f s", u273.Lead);
                print("[JBS] audio: " .. string_format_ret);
            end;

            return;
        end;
    else
        local v444 = u273;
        v444.Heard = v444.Heard + 1;
    end;

    table.insert(u273.List, p439);

    if #u273.List > Probe.Keep then
        table.remove(u273.List, 1);
    end;

    local table_clone_ret = table.clone(u273.List);
    table.sort(table_clone_ret);
    local v445 = table_clone_ret[#table_clone_ret - (#table_clone_ret >= 4 and 1 or 0)];
    u273.Need = v445;
    local math_clamp_ret = math.clamp(v445 + Probe.Margin, Probe.Min, Probe.Max);
    local Lead = u273.Lead;

    if Lead >= math_clamp_ret then
        math_clamp_ret = math.max(math_clamp_ret, Lead - Probe.Fall);
    end;

    u273.Lead = math_clamp_ret;

    if u273.Lead - Lead >= 0.1 then
        local string_format_ret = string.format("band lead %.2f s (this device\'s note start delay is %d ms)", u273.Lead, (math.floor(v445 * 1000 + 0.5)));
        print("[JBS] audio: " .. string_format_ret);
    end;
end;

local function probeStart(p446) -- Line: 2096
    -- upvalues: u273 (copy), probeSlots (copy), u16 (ref), u96 (copy), u14 (copy), SampleBanks (copy), u81 (copy), Probe (copy)
    local Pick = u273.Pick;

    if not (p446 and Pick) then
        local v447 = probeSlots();
        Pick = v447[math.random(1, (math.max(1, #v447)))];
    end;

    if not Pick then
        u273.Next = u16 + 0.5;

        return;
    end;

    u273.Turn = u273.Turn % #u273.Order + 1;
    local v448 = u273.Order[u273.Turn];
    local v449 = nil;
    local v450 = false;
    local Keep = u273.Keep;
    u273.Keep = nil;

    if v448 ~= "Fresh" and (Keep and (Keep.Player.Parent and (Keep.Player.IsReady and not Keep.Player.IsPlaying))) then
        local v451 = {};
        local v452 = {};

        for _, v in probeSlots() do
            if v.File == Keep.File then
                table.insert(v451, v);

                if v.Min >= u96.Depth then
                    table.insert(v452, v);
                end;
            end;
        end;

        if #v452 > 0 then
            v451 = v452;
        end;

        if #v451 > 0 then
            v449 = Keep.Player;
            Pick = v451[math.random(1, #v451)];
            v450 = true;
        end;
    end;

    if not v449 then
        if Keep then
            Keep.Player:Destroy();
            v448 = "Fresh";
        else
            v448 = "Fresh";
        end;
    end;

    local File = Pick.File;
    local v453 = u14[File];

    if not v453 then
        local v454 = SampleBanks.Files[File] or SampleBanks.LayerFiles[File];

        if v454.Cloud == "" then
            v453 = v454.Local;
        else
            v453 = v454.Cloud;
        end;

        u14[File] = v453;
    end;

    if not v449 then
        local v455 = u81[Pick.File];

        for i, v in v455 or {} do
            if v.IsReady and v.Asset == v453 then
                v449 = table.remove(v455, i);
                break;
            end;
        end;
    end;

    if not v449 then
        u273.Next = u16 + 0.5;

        return;
    end;

    if not v450 then
        local Tap = u273.Tap;
        local Wire = Instance.new("Wire");
        Wire.Name = "Probe";
        Wire.SourceInstance = v449;
        Wire.TargetInstance = Tap;
        Wire.Parent = v449;
    end;

    local Min = Pick.Min;
    local Max = Pick.Max;
    v449.PlaybackRegion = NumberRange.new(math.max(0, Min - 0.01), Max);
    v449.TimePosition = Min;
    v449.Looping = false;
    local v456 = u16 + math.max(Probe.Lead, u273.SimSlow or 0);

    if v448 == "Frozen" then
        v456 = u16 + u96.Ahead;
        v449.PlaybackSpeed = u96.Speed;
        v449.Volume = 0;
        v449:Play();
    else
        v449.PlaybackSpeed = 1;
        v449.Volume = 1;
        v449:Play(v456);
    end;

    u273.Cur = {
        Player = v449,
        Req = u16,
        Kind = v448,
        Go = v456,
        Frozen = v448 == "Frozen",
        Deep = Pick.Min >= u96.Depth,
        File = Pick.File
    };

    if v448 == "Fresh" then
        local v457;

        if p446 then
            v457 = Probe.Every;
        else
            v457 = Probe.Idle;
        end;

        u273.CycleAt = u16 + v457;
    end;

    local v458;

    if u273.Order[u273.Turn % #u273.Order + 1] == "Fresh" then
        v458 = math.max(u273.CycleAt or u16, u16 + 0.1);
    else
        v458 = u16 + 0.1;
    end;

    u273.Next = v458;
end;

local function probeStep() -- Line: 2178
    -- upvalues: u273 (copy), u15 (ref), u16 (ref), probeDone (copy), Probe (copy), probeStart (copy)
    if u273.Off or not u15 then
        return;
    end;

    if not u273.Tap then
        local AudioAnalyzer = Instance.new("AudioAnalyzer");
        AudioAnalyzer.Name = "ProbeTap";
        AudioAnalyzer.Parent = u15;
        u273.Tap = AudioAnalyzer;
    end;

    local Cur = u273.Cur;

    if Cur then
        if Cur.Frozen then
            if u16 >= Cur.Go - 0.008 then
                Cur.Frozen = false;
                Cur.Player.PlaybackSpeed = 1;
                Cur.Player.Volume = 1;
            end;

            return;
        end;

        local v459;

        if Cur.Kind == "Frozen" then
            v459 = Cur.Go;
        else
            v459 = Cur.Req;
        end;

        local PeakLevel = u273.Tap.PeakLevel;

        if type(PeakLevel) == "number" and PeakLevel > 0.001 then
            probeDone(u16 - v459, false);

            return;
        end;

        if u16 - v459 >= Probe.Wait then
            probeDone(Probe.Wait, true);
        end;

        return;
    end;

    if u16 < u273.Next then
        return;
    end;

    local PeakLevel = u273.Tap.PeakLevel;

    if type(PeakLevel) == "number" and PeakLevel > 0.001 then
        u273.Next = u16 + 0.2;

        return;
    end;

    local v460;

    if u273.Pick == nil then
        v460 = false;
    else
        v460 = u16 - u273.Pick.T < 2;
    end;

    probeStart(v460);
end;

local function probeNote(p461, p462, p463) -- Line: 2220
    -- upvalues: u273 (copy), u16 (ref)
    local Pick = u273.Pick;

    if not Pick then
        Pick = {};
        u273.Pick = Pick;
    end;

    local math_min_ret = math.min(p463, p462 + 1.5);
    Pick.File = p461;
    Pick.Min = p462;
    Pick.Max = math_min_ret;
    Pick.T = u16;
end;

local function probeStats() -- Line: 2230
    -- upvalues: u273 (copy)
    local table_clone_ret = table.clone(u273.List);
    table.sort(table_clone_ret);
    local math_ceil_ret = math.ceil(#table_clone_ret / 2);
    local v464 = table_clone_ret[math.max(1, math_ceil_ret)];
    local v465 = {};
    local v466 = {};

    for _, v in u273.Order do
        local v467 = u273.Kinds[v];
        local table_clone_ret2 = table.clone(v467.List);
        table.sort(table_clone_ret2);

        local function ms(p468) -- Line: 2240
            if not p468 then
                return "?";
            end;

            local math_floor_ret = math.floor(p468 * 1000 + 0.5);

            return tostring(math_floor_ret);
        end;

        local string_format = string.format;
        local string_lower_ret = string.lower(v);
        local math_ceil_ret2 = math.ceil(#table_clone_ret2 / 2);
        local v469 = table_clone_ret2[math.max(1, math_ceil_ret2)];
        local v470;

        if v469 then
            local math_floor_ret = math.floor(v469 * 1000 + 0.5);
            v470 = tostring(math_floor_ret);
        else
            v470 = "?";
        end;

        local v471 = table_clone_ret2[#table_clone_ret2];
        local v472;

        if v471 then
            local math_floor_ret = math.floor(v471 * 1000 + 0.5);
            v472 = tostring(math_floor_ret);
        else
            v472 = "?";
        end;

        local DeepMax = v467.DeepMax;
        local v473;

        if DeepMax then
            local math_floor_ret = math.floor(DeepMax * 1000 + 0.5);
            v473 = tostring(math_floor_ret);
        else
            v473 = "?";
        end;

        local v474 = string_format("%s %s/%s ms (deep %s), %d of %d heard", string_lower_ret, v470, v472, v473, v467.N - v467.Lost, v467.N);
        v465[v] = v474;
        table.insert(v466, v474);
    end;

    local v475 = {
        Lead = math.floor(u273.Lead * 1000 + 0.5) / 1000
    };
    local v476;

    if u273.Need then
        v476 = math.floor(u273.Need * 1000 + 0.5);
    else
        v476 = nil;
    end;

    v475.NeedMs = v476;
    local v477;

    if v464 then
        v477 = math.floor(v464 * 1000 + 0.5);
    else
        v477 = nil;
    end;

    v475.MidMs = v477;
    local v478;

    if #table_clone_ret > 0 then
        v478 = math.floor(table_clone_ret[#table_clone_ret] * 1000 + 0.5);
    else
        v478 = nil;
    end;

    v475.MaxMs = v478;
    v475.Probes = u273.Count;
    v475.Heard = u273.Heard;
    v475.Lost = u273.Lost;
    v475.Off = u273.Off;
    v475.SimSlow = u273.SimSlow;
    v475.SimLate = u273.SimLate;
    v475.Kinds = v465;
    v475.KindsText = table.concat(v466, "; ");

    return v475;
end;

local function thaw(p479) -- Line: 2260
    p479.Player.PlaybackSpeed = p479.Warm;

    if p479.WarmGo then
        p479.WarmGo = nil;
        p479.Player:Play();
    end;

    local v480 = p479.WarmVol or 0;
    p479.Warm = nil;
    p479.WarmVol = nil;

    if p479.Warm or p479.OpenAt then
        p479.WarmVol = v480;

        return;
    end;

    (p479.Gate or p479.Player).Volume = v480;
end;

function u96.Start(p481) -- Line: 2275
    -- upvalues: u16 (ref), u96 (copy), u89 (copy)
    local v482 = p481.StartAt - u16;
    local v483;

    if p481.Gate then
        v483 = not u96.GateCommit;
    else
        v483 = u89.Soft.BandThaw and (p481.Prio or 1000) < 1000;
    end;

    if v482 > (not v483 and 0.003 or u96.GateLead + math.clamp(u96.Frame - 0.016666666666666666, 0, 0.03333333333333333)) then
        if v482 <= math.max(u96.Commit, u96.Frame * 2.5) and not v483 then
            if p481.WarmGo then
                p481.WarmGo = nil;
                p481.Player:Play();
            end;

            p481.Player.PlaybackSpeed = p481.Warm;
            p481.PlanId = p481.Player:Play(p481.StartAt);
            local v484;

            if v482 < 0.045 then
                v484 = u16;
            else
                v484 = u16 + u96.Open;
            end;

            p481.Warm = nil;
            p481.OpenAt = v484;
            local v485 = u96;
            v485.Exact = v485.Exact + 1;
        end;

        return;
    end;

    if v483 and not p481.Gate then
        u89.Soft.Thaw(v482);
    end;

    p481.Player.PlaybackSpeed = p481.Warm;

    if p481.WarmGo then
        p481.WarmGo = nil;
        p481.Player:Play();
    end;

    local v486 = p481.WarmVol or 0;
    p481.Warm = nil;
    p481.WarmVol = nil;

    if p481.Warm or p481.OpenAt then
        p481.WarmVol = v486;

        return;
    end;

    (p481.Gate or p481.Player).Volume = v486;
end;

function u96.OpenUp(p487) -- Line: 2295
    -- upvalues: u16 (ref)
    if p487.OpenAt and u16 >= p487.OpenAt then
        p487.OpenAt = nil;
        local v488 = p487.WarmVol or 0;

        if p487.Warm or p487.OpenAt then
            p487.WarmVol = v488;
        else
            (p487.Gate or p487.Player).Volume = v488;
        end;

        p487.WarmVol = nil;
    end;
end;

local function startVoice(p489, p490, p491, p492, p493, p494, p495, p496, p497, p498) -- Line: 2305
    -- upvalues: u89 (copy), u96 (copy), u16 (ref), u273 (copy), u70 (ref), u276 (copy), u69 (ref), u71 (ref), u35 (ref), u28 (copy)
    local Player = p489.Player;
    u89.Soft.Now(Player);
    p489.Warm = nil;
    p489.WarmGo = nil;
    p489.WarmVol = nil;
    p489.Hold = nil;
    p489.CutAt = nil;
    p489.OpenAt = nil;
    p489.PlanId = nil;

    if p489.Gate then
        p489.Gate.Volume = 0;
        Player.PlaybackSpeed = u96.Speed;
        Player.LoopRegion = p491 or NumberRange.new(p490.Max + 0.01, p490.Max + 0.11);
        Player.TimePosition = p490.Min;

        if not Player.IsPlaying then
            Player:Play();
        end;

        p494 = math.max(p494, u16);
        local v499;

        if p491 then
            v499 = nil;
        else
            v499 = p490.Max - 0.07 * p492;
        end;

        p489.CutAt = v499;
    else
        Player.PlaybackRegion = NumberRange.new(math.max(0, p490.Min - 0.01), p490.Max);

        if p491 then
            Player.LoopRegion = p491;
            Player.Looping = true;
        else
            Player.Looping = false;
        end;

        Player.PlaybackSpeed = p492;
        Player.Volume = p493;
    end;

    p489.Base = p493;
    p489.Gain = 1;
    p489.SpeedBase = p492;
    p489.Expr = nil;
    p489.Shape = nil;
    p489.Env = nil;
    p489.Fade = nil;
    p489.Links = nil;
    p489.Releasing = false;
    p489.ReleaseTime = nil;
    p489.Tap = false;
    p489.GaveWay = nil;
    p489.Prio = 1000;
    p489.Want = nil;
    local v500 = u16 - p494;
    local v501;

    if p496 and u273.SimSlow then
        v501 = u16 + u273.SimSlow;
    else
        v501 = nil;
    end;

    if p489.SimReadyAt and (not v501 or v501 < p489.SimReadyAt) then
        v501 = p489.SimReadyAt;
    end;

    p489.SimReadyAt = nil;

    if v501 and v501 <= p494 then
        v501 = nil;
    elseif v501 then
        local v502 = u273;
        v502.SimLate = v502.SimLate + 1;
    end;

    if p489.Gate then
        p489.Pending = true;
        p489.Warm = p492;
        p489.WarmVol = p493;
        local v503 = u96;
        v503.Starts = v503.Starts + 1;

        if not p498 and p494 <= u16 + 0.012 then
            p489.Player.PlaybackSpeed = p489.Warm;

            if p489.WarmGo then
                p489.WarmGo = nil;
                p489.Player:Play();
            end;

            local v504 = p489.WarmVol or 0;
            p489.Warm = nil;
            p489.WarmVol = nil;

            if p489.Warm or p489.OpenAt then
                p489.WarmVol = v504;
            else
                (p489.Gate or p489.Player).Volume = v504;
            end;
        end;
    elseif v500 > 0 and not p498 then
        u70 = u70 + 1;
        local v505 = u276;
        v505.Late = v505.Late + 1;
        Player.TimePosition = p490.Min + v500 * p492;

        if v501 then
            Player:Play(v501);
        else
            Player:Play();
        end;
    else
        Player.TimePosition = p490.Min;
        p489.Pending = true;

        if p497 and not v501 or p498 then
            Player.PlaybackSpeed = u96.Speed;
            Player.Volume = 0;
            p489.Warm = p492;
            p489.WarmVol = p493;

            if u16 < p494 - u96.Ahead and not p498 then
                p489.WarmGo = p494 - u96.Ahead;
            else
                Player:Play();
            end;

            local v506 = u96;
            v506.Starts = v506.Starts + 1;
        else
            Player:Play(v501 or p494);
        end;
    end;

    p489.StartAt = p494;
    p489.Hold = p498 or nil;

    if p489.Gate and (p489.Warm and not p498) then
        u96.Start(p489);
        u96.OpenUp(p489);
    end;

    u69 = u69 + 1;

    if u71 then
        Player:SetAttribute("QAAt", (math.max(p494, u16)));
    end;

    local v507;

    if p495 then
        v507 = p494 + p495;
    else
        v507 = nil;
    end;

    p489.EndAt = v507;
    local v508 = (p490.Max - p490.Min) / p492;

    if p491 and not p495 then
        p489.BusyUntil = (1 / 0);
    else
        local v509;

        if p495 and p491 then
            v509 = p494 + p495 + 0.07 + 0.02;
        else
            v509 = p494 + math.min(v508, (p495 or v508) + 0.07) + 0.02;
        end;

        p489.BusyUntil = v509;
    end;

    u35 = u35 + 1;
    p489.Handle = u35;
    u28[u35] = p489;

    return u35;
end;

local u510 = {
    Dt = 0.016666666666666666,
    Max = 12,
    MaxTouch = 4,
    Prio = 30,
    Mod = require(Shared.Articulation),
    Live = {}
};

function u510.budget(p511, p512, p513) -- Line: 2425
    -- upvalues: u510 (copy), u291 (copy), u16 (ref), u226 (ref), u275 (copy)
    local v514 = u510.Dt > 0.022222222222222223 and 0.064 or 0.043;

    if u291.Level > 0 and p511 ~= "Mine" then
        return 0, v514;
    end;

    for i = #u510.Live, 1, -1 do
        local v515 = u510.Live[i];
        local v516;

        if v515[1].Handle == v515[2] and v515[1].BusyUntil > u16 then
            v516 = i;
        else
            table.remove(u510.Live, i);
            v516 = i;
        end;
    end;

    local v517;

    if u226 then
        v517 = u510.MaxTouch;
    else
        v517 = u510.Max;
    end;

    return math.clamp(v517 - #u510.Live, 0, u226 and (p511 ~= "Mine" and (not p513 and (u275[p512] or 0) < 70)) and 0 or ((p511 == "Mine" or u226) and 1 or 2)), v514;
end;

function u510.plan(p518, p519, p520, p521, p522) -- Line: 2443
    -- upvalues: u510 (copy), HeldVoices (copy), u226 (ref), u291 (copy)
    local table_clone_ret = table.clone(p519);
    table_clone_ret.Family = u510.Mod.Family(p518);
    local v523, v524 = u510.budget(p520, p521, p522);
    table_clone_ret.Voices = v523;
    table_clone_ret.Dwell = v524;

    if p520 == "Mine" and (HeldVoices.On and (table_clone_ret.Family ~= "Keys" and table_clone_ret.Family ~= "Vibes")) then
        table_clone_ret.Voices = 0;
    end;

    table_clone_ret.Sparse = u226 or u291.Level > 0;

    return u510.Mod.Plan(table_clone_ret);
end;

function u510.preset(p525, p526) -- Line: 2455
    -- upvalues: u510 (copy)
    local _, v527 = u510.Mod.At(p525.Expr.Plan, p526, p525.Expr.J);

    if v527 then
        p525.Shape = v527;
        local v528 = p525.Base * (p525.Gain or 1) * v527;

        if p525.Warm or p525.OpenAt then
            p525.WarmVol = v528;

            return;
        end;

        (p525.Gate or p525.Player).Volume = v528;
    end;
end;

function u510.extras(u529, p530, u531) -- Line: 2464
    -- upvalues: pickSlot (copy), u16 (ref), u22 (copy), u77 (copy), renew (copy), startVoice (copy), track (copy), u510 (copy)
    local function start(p532, p533, p534, p535, p536, p537, p538) -- Line: 2465
        -- upvalues: pickSlot (ref), u531 (copy), u16 (ref), u22 (ref), u77 (ref), renew (ref), startVoice (ref), track (ref), u510 (ref), u529 (copy)
        local v539, v540 = pickSlot(u531.Def, u531.Pitch + p532, u531.Velocity);
        local v541 = v539.File or u531.Def.File;

        if p533 < u16 + 0.05 or not u22.ReadyAt[v541] then
            return false;
        end;

        local v542 = nil;

        for _, v in u531.Pool do
            if v.BusyUntil <= u16 and not v.Pending then
                v542 = v;
                break;
            end;
        end;

        if not v542 then
            return false;
        end;

        u77[v541] = math.max(u77[v541] or 4, 6);
        local Dest = u531.Dest;

        if not v542.Gate then
            renew(v542, v541, nil);
        end;

        v542.Wire.TargetInstance = Dest;
        local v543;

        if v539.LoopStart and (v539.LoopEnd and (p534 - p533) * v540 * 1.2 > v539.LoopStart - v539.Start - 0.02) then
            v543 = NumberRange.new(v539.LoopStart, v539.LoopEnd);
        else
            v543 = nil;
        end;

        local v544 = startVoice(v542, NumberRange.new(v539.Start, v539.Start + v539.Length), v543, v540 * u531.Speed, p535, p533, p534 - p533);
        track(v542, v544, u510.Prio, u531.Chair, p533, false);
        v542.Expr = {
            Plan = p536,
            At = p537,
            J = p538
        };
        u510.preset(v542, p533 - p537);
        table.insert(u510.Live, { v542, v544 });
        u529.Links = u529.Links or {};
        table.insert(u529.Links, { v542, v544 });

        return true;
    end;

    for i, v in p530.X or {} do
        if not start(v.S, u531.At + v.From - u510.Mod.Pre, u531.At + p530.Dur + p530.Tail, u531.Vol, p530, u531.At, i + 1) then
            for i2 = #p530.X, i, -1 do
                table.remove(p530.X, i2);
                local _ = i2;
            end;

            p530.Jump = nil;
            break;
        end;
    end;

    for _, v in p530.Run or {} do
        local v545 = u531.At + v.At;
        start(v.Pitch - u531.Pitch, v545, v545 + v.Dur + 0.03, u531.Vol * v.Vel, u510.Mod.RunNote(v.Dur), v545, nil);
    end;
end;

u22.Live = {};

local function liveSample(p546) -- Line: 2508
    -- upvalues: u22 (copy), SampleBanks (copy), u17 (copy), u1 (copy)
    if u22.Live[p546] then
        return true;
    end;

    local v547 = SampleBanks.Instruments[p546];

    if not (v547 and u17[v547.Bank]) then
        return false;
    end;

    for _, v in v547.Slots or {} do
        if not u22.ReadyAt[v.File or v547.File] then
            return false;
        end;
    end;

    u22.Live[p546] = true;
    local OwnWait = u22.OwnWait;

    if OwnWait and OwnWait.Sample == p546 then
        u1.KeepOwnSpares(OwnWait.Inst, OwnWait.N, OwnWait.Need);
    end;

    return true;
end;

function u1.Note(p548, p549, p550, p551, p552, p553, p554, p555, p556, p557, p558) -- Line: 2534
    -- upvalues: u1 (copy), Instruments (copy), SampleBanks (copy), u26 (copy), u7 (copy), liveSample (copy), u22 (copy), u16 (ref), applyFeel (copy), pickSlot (copy), u17 (copy), notePrio (copy), u5 (copy), u4 (copy), admit (copy), allocateFor (copy), fxInput (copy), u21 (copy), u25 (copy), u78 (ref), renew (copy), u2 (copy), u510 (copy), u80 (ref), u96 (copy), startVoice (copy), track (copy), u273 (copy), u29 (copy)
    if not u1.Ready then
        return nil;
    end;

    local v559 = Instruments.Get(p548);
    local v560 = SampleBanks.Instruments[v559.Sample];
    local v561;

    if v560 and (u26[v560.Bank] and (u7[v559.Sample] and not liveSample(v559.Sample))) then
        if u22.Queue then
            u22.Queue:Bump(v560.File);
        end;

        v560 = SampleBanks.Instruments[u7[v559.Sample]];
        v561 = true;
    else
        v561 = false;
    end;

    if not v560 or v560.Kind ~= "Pitched" then
        return nil;
    end;

    if p550 < u16 - 0.1 then
        return nil;
    end;

    local v562 = u1.OwnKeys.Length(v560, p551, p553);
    local v563;

    if p553 == "Mine" or (p553 == "UI" or p553 == "Crowd") then
        v563 = false;
    else
        v563 = p553 ~= "Ambience";
    end;

    local v564;

    if v563 and (p555 and not p556) then
        p550, v564, p552 = applyFeel(p555, p550, p552, true);
    else
        v564 = 1;
    end;

    local v565, v566 = pickSlot(v560, p549, p552 or 0.7);
    local v567 = v566 * v564;
    local v568 = u17[v560.Bank];

    if not (v568 and u22.Has(v565.File or v560.File)) then
        return nil;
    end;

    local v569 = notePrio(p553, p555, p556, p548);
    local v570;

    if p553 == "Mine" then
        v570 = u5;
    else
        v570 = u4;
    end;

    local v571;

    if v561 then
        v571 = p548 .. "_Fallback";
    else
        v571 = p548;
    end;

    local v572 = v560.Gain * 1.6 * (p552 or 0.7) ^ 1.5 * (v570[v571] or (v570[p548] or 1)) * (p557 or 1);
    local v573 = v563 and not p556 and u1.Lean.On;
    local v574;

    if v573 then
        v574 = u1.Lean.Merge(v565.File or v560.File, v565.Start, v567, p550, v562, v572, v569, p554);
    else
        v574 = v573;
    end;

    if v574 then
        return v574;
    end;

    if v563 and not admit(v569, p555, p550) then
        return nil;
    end;

    local v575 = allocateFor(v568, p550, p553, v565.File or v560.File);

    if not v575 then
        return nil;
    end;

    local v576;

    if p553 == "Mine" then
        v576 = u21.Mine;
    elseif p553 == "UI" then
        v576 = u21.UI;
    elseif p553 == "Crowd" then
        v576 = u25.__Crowd;
    elseif p553 == "Ambience" then
        v576 = u21.Ambience;
    elseif p553 == "Band2D" then
        v576 = u21.Band;
    else
        v576 = u25[p553] or u21.Band;
    end;

    local v577 = fxInput(p548, v576, v561);
    local v578 = v565.File or v560.File;

    if not v575.Gate then
        renew(v575, v578, true);
    end;

    v575.Wire.TargetInstance = v577;

    if p553 == "Mine" and u78 < u78 then
        local v579 = u2;
        v579.Cold = v579.Cold + 1;
    end;

    local NumberRange_new_ret = NumberRange.new(v565.Start, v565.Start + v565.Length);
    local v580 = 0;
    local v581, v582;

    if p554 and (p554.Kind or (p554.LegIn or p554.LegOut)) then
        v581 = u510.plan(v559, p554, p553, p555, p556);

        if v581.Pre > 0 and p550 - v581.Pre >= u16 + 0.02 then
            v580 = v581.Pre;
        elseif v581.In then
            v581.In = {
                From = 0,
                Dur = 0.05
            };
        end;

        if v562 then
            v562 = math.max(v562, v581.Dur + v581.Tail);
        end;

        v582 = u510.Mod.Top(v581);
    else
        v581 = nil;
        v582 = 0;
    end;

    local v583;

    if v565.LoopStart and v565.LoopEnd and (v562 == nil or (v562 + v580) * v567 * 2 ^ (v582 / 12) > v565.LoopStart - v565.Start - 0.02) then
        v583 = NumberRange.new(v565.LoopStart, v565.LoopEnd);
    else
        v583 = nil;
    end;

    local v584 = u80;

    if v584 then
        if p553 == "Mine" then
            v584 = true;
        else
            v584 = v563 and not u96.NoBand and v565.Start >= u96.Depth;
        end;
    end;

    local v585;

    if v562 then
        v585 = v562 + v580;
    else
        v585 = v562;
    end;

    local v586 = startVoice(v575, NumberRange_new_ret, v583, v567, v572, p550 - v580, v585, v563, v584, p558);
    v575.Family = u510.Mod.Family(v559);
    local v587;

    if v563 then
        v587 = u25[p553] ~= nil;
    else
        v587 = v563;
    end;

    v575.Tap = v587;
    track(v575, v586, v569, p555, p550, v563);

    if v563 then
        local v588 = v565.File or v560.File;
        local Start = v565.Start;
        local v589 = v565.Start + v565.Length;
        local Pick = u273.Pick;

        if not Pick then
            Pick = {};
            u273.Pick = Pick;
        end;

        local math_min_ret = math.min(v589, Start + 1.5);
        Pick.File = v588;
        Pick.Min = Start;
        Pick.Max = math_min_ret;
        Pick.T = u16;
    end;

    if v573 then
        u1.Lean.Add(v586, v575, v565.File or v560.File, v565.Start, v567, p550, v562, p554);
    end;

    if v581 then
        v575.Expr = {
            J = 1,
            Plan = v581,
            At = p550
        };

        if v575.EndAt then
            v575.BusyUntil = math.max(v575.BusyUntil, v575.EndAt + 0.07 + 0.02);
        end;

        if v581.X or v581.Run then
            u510.extras(v575, v581, {
                Pool = v568,
                Def = v560,
                Pitch = p549,
                Velocity = p552,
                Speed = v564,
                Vol = v572,
                Dest = v577,
                At = p550,
                Chair = p555
            });
        end;

        u510.preset(v575, -v580);
    end;

    if v561 and u1.OwnKeys.Holds[p548] then
        v575.Env = u29;
        local v590 = v572 * 0.2;

        if v575.Warm or v575.OpenAt then
            v575.WarmVol = v590;
        else
            (v575.Gate or v575.Player).Volume = v590;
        end;

        local v591 = nil;

        for _, v in v568 do
            if v.BusyUntil <= u16 and not v.Pending then
                v591 = v;
                break;
            end;
        end;

        if v591 then
            local v592, v593 = SampleBanks.PickSlot(v560, p549 + 12);
            local v594 = v592.File or v560.File;

            if not v591.Gate then
                renew(v591, v594, nil);
            end;

            v591.Wire.TargetInstance = v577;
            local v595 = startVoice(v591, NumberRange.new(v592.Start, v592.Start + v592.Length), nil, v593 * v564, v572 * 0.35, p550, v562);
            track(v591, v595, v569, p555, p550, false);
            v591.Env = u29;
            local v596 = v572 * 0.35 * 0.2;

            if v591.Warm or v591.OpenAt then
                v591.WarmVol = v596;
            else
                (v591.Gate or v591.Player).Volume = v596;
            end;

            v575.Links = {
                { v591, v595 }
            };
        end;
    end;

    return v586;
end;

local function clampNum(p597, p598, p599) -- Line: 2659
    local v600 = tonumber(p597);

    if v600 == nil or v600 ~= v600 then
        return nil;
    end;

    return math.clamp(v600, p598, p599);
end;

function u1.PlayRegion(p601, p602, p603, p604, p605) -- Line: 2666
    -- upvalues: u1 (copy), u17 (copy), u16 (ref), SampleBanks (copy), u10 (copy), allocate (copy), u21 (copy), u25 (copy), renew (copy), startVoice (copy), track (copy)
    if not (u1.Ready and (type(p602) == "table" and type(p603) == "number")) then
        return nil;
    end;

    local v606 = u17[p601];

    if not v606 or p603 < u16 - 0.1 then
        return nil;
    end;

    local v607 = tonumber(p602.Start);
    local v608;

    if v607 == nil or v607 ~= v607 then
        v608 = nil;
    else
        v608 = math.clamp(v607, 0, 3600);
    end;

    local v609 = tonumber(p602.Length);
    local v610;

    if v609 == nil or v609 ~= v609 then
        v610 = nil;
    else
        v610 = math.clamp(v609, 0.01, 30);
    end;

    local v611 = tonumber(p602.Speed);
    local v612;

    if v611 == nil or v611 ~= v611 then
        v612 = nil;
    else
        v612 = math.clamp(v611, 0.25, 4);
    end;

    local v613 = tonumber(p602.Dur);
    local v614;

    if v613 == nil or v613 ~= v613 then
        v614 = nil;
    else
        v614 = math.clamp(v613, 0.02, 8);
    end;

    local v615 = tonumber(p602.Vel);
    local v616;

    if v615 == nil or v615 ~= v615 then
        v616 = nil;
    else
        v616 = math.clamp(v615, 0, 1);
    end;

    if not (v608 and (v610 and (v612 and v614))) then
        return nil;
    end;

    local File = p602.File;
    local v617;

    if type(File) == "string" then
        v617 = SampleBanks.Files[File] or nil;
    else
        v617 = nil;
    end;

    if not v617 or v617.Bank ~= p601 then
        File = u10[p601];
    end;

    local v618 = allocate(v606, p603);

    if not v618 then
        return nil;
    end;

    local v619;

    if p605 == "Mine" then
        v619 = u21.Mine;
    elseif p605 == "UI" then
        v619 = u21.UI;
    elseif p605 == "Crowd" then
        v619 = u25.__Crowd;
    elseif p605 == "Ambience" then
        v619 = u21.Ambience;
    elseif p605 == "Band2D" then
        v619 = u21.Band;
    else
        v619 = u25[p605] or u21.Band;
    end;

    if not v618.Gate then
        renew(v618, File, nil);
    end;

    v618.Wire.TargetInstance = v619;
    local v620 = tonumber(p604);
    local v621;

    if v620 == nil or v620 ~= v620 then
        v621 = nil;
    else
        v621 = math.clamp(v620, 0, 4);
    end;

    local v622 = nil;
    local v623 = tonumber(p602.LoopStart);
    local v624;

    if v623 == nil or v623 ~= v623 then
        v624 = nil;
    else
        v624 = math.clamp(v623, 0, 3600);
    end;

    local v625 = tonumber(p602.LoopEnd);
    local v626;

    if v625 == nil or v625 ~= v625 then
        v626 = nil;
    else
        v626 = math.clamp(v625, 0, 3600);
    end;

    if v624 and (v626 and (v624 < v626 and (v608 <= v624 and v614 * v612 > v624 - v608 - 0.02))) then
        v622 = NumberRange.new(v624, v626);
    end;

    local v627 = startVoice(v618, NumberRange.new(v608, v608 + v610), v622, v612, (v621 or 1) * 1.6 * (v616 or 0.7) ^ 1.5, p603, v614);
    track(v618, v627, 1000, nil, p603, false);

    return v627;
end;

function u1.Express(p628, p629, p630, p631) -- Line: 2704
    -- upvalues: u28 (copy), u16 (ref), u510 (copy)
    local v632;

    if p628 then
        v632 = u28[p628];
    else
        v632 = p628;
    end;

    if not v632 or v632.Handle ~= p628 then
        return false;
    end;

    local v633 = p629 == "Fall" and true or p629 == "Doit";

    if not (v633 or (p629 == "Gliss" or (p629 == "Bend" or p629 == "Vibrato"))) then
        return false;
    end;

    local v634;

    if v632.Releasing then
        if not v633 or (v632.GaveWay or (v632.ReleaseTime or (not v632.ReleaseFrom or u16 - v632.ReleaseFrom > 0.05600000000000001))) then
            return false;
        end;

        local v635 = (v632.Gate or v632.Player).Volume / math.max(0.0001, v632.Base * (v632.Gain or 1));
        v634 = math.clamp(v635, 0, 1);
        v632.Releasing = false;
    else
        v634 = 1;
    end;

    local math_max_ret = math.max(u16, v632.StartAt or u16, p631 or u16);
    local _, v636 = u510.budget("Mine");
    local v637 = u510.Mod.Perform({
        Kind = p629,
        Semis = p630 or (p629 == "Doit" and 4 or (v633 and -5 or nil)),
        Family = v632.Family,
        Dwell = v636,
        Remain = not v632.EndAt and 0.5 or math.max(0, v632.EndAt - math_max_ret)
    });

    for _, v in v637.Gain or {} do
        v[2] = v[2] * v634;
    end;

    v632.Expr = {
        J = 1,
        Plan = v637,
        At = math_max_ret
    };

    if v633 then
        v632.EndAt = math_max_ret + v637.Dur;
        v632.BusyUntil = v632.EndAt + 0.07 + 0.02;
    end;

    return true;
end;

function u1.Shape(p638, p639, p640) -- Line: 2740
    -- upvalues: u28 (copy), u510 (copy)
    local v641;

    if p638 then
        v641 = u28[p638];
    else
        v641 = p638;
    end;

    if not (v641 and (v641.Handle == p638 and (not v641.Releasing and p639))) then
        return;
    end;

    local table_clone_ret = table.clone(p639);
    table_clone_ret.Family = v641.Family;
    table_clone_ret.Voices = 0;
    table_clone_ret.LegIn = nil;
    local _, v642 = u510.budget("Mine");
    table_clone_ret.Dwell = v642;
    local v643 = u510.Mod.Plan(table_clone_ret);
    v641.Expr = {
        J = 1,
        Plan = v643,
        At = p640
    };

    if v641.EndAt then
        v641.EndAt = math.max(v641.EndAt, p640 + v643.Dur + v643.Tail);
        v641.BusyUntil = v641.EndAt + 0.07 + 0.02;
    end;
end;

function u1.NoteTail(p644) -- Line: 2758
    -- upvalues: u28 (copy)
    local v645;

    if p644 then
        v645 = u28[p644];
    else
        v645 = p644;
    end;

    return not (v645 and (v645.Handle == p644 and v645.Expr)) and 0 or v645.Expr.Plan.Tail;
end;

function u1.ShiftExpr(p646, p647) -- Line: 2764
    -- upvalues: u28 (copy)
    local v648;

    if p646 then
        v648 = u28[p646];
    else
        v648 = p646;
    end;

    if not (v648 and (v648.Handle == p646 and v648.Expr)) then
        return;
    end;

    local Expr = v648.Expr;
    Expr.At = Expr.At + p647;

    for _, v in v648.Links or {} do
        if v[1].Handle == v[2] and (v[1].Expr and v[1].Expr.J) then
            local Expr2 = v[1].Expr;
            Expr2.At = Expr2.At + p647;
        end;
    end;
end;

function u1.Hit(p649, p650, p651, p652, p653, p654, p655, p656, p657, p658, p659) -- Line: 2778
    -- upvalues: u1 (copy), u24 (copy), u16 (ref), u22 (copy), u18 (copy), u17 (copy), applyFeel (copy), notePrio (copy), admit (copy), hitVariant (copy), allocateFor (copy), u78 (ref), fxInput (copy), u21 (copy), u25 (copy), renew (copy), u2 (copy), u36 (copy), u80 (ref), u96 (copy), startVoice (copy), track (copy)
    if not u1.Ready then
        return nil;
    end;

    local v660 = u1.Drums.Play(u24[p649], p653);
    local v661 = v660 and (v660.Fx or "Kit") or "Kit";

    if not (v660 and (p650 >= u16 - 0.08 and u22.Has(v660.File))) then
        return nil;
    end;

    local v662;

    if p653 == "UI" then
        v662 = u18;
    else
        v662 = u17.Perc;
    end;

    local v663;

    if p653 == "Mine" or (p653 == "UI" or p653 == "Crowd") then
        v663 = false;
    else
        v663 = p653 ~= "Ambience";
    end;

    local v664;

    if p653 == "UI" or p653 == "Crowd" then
        v664 = false;
    else
        v664 = p653 ~= "Ambience";
    end;

    if v663 and (v664 and (p656 and not p657)) then
        local v665;
        p650, v665, p652 = applyFeel(p656, p650, p652, false);
    end;

    local v666 = notePrio(p653, p656, p657);

    if v663 and not admit(v666, p656, p650) then
        return nil;
    end;

    if v664 then
        local v667 = tostring(p656 or p653) .. ":" .. p649;
        local v668;
        v668, p652 = u1.Drums.Pick(v660, p652 or 0.7, v667, p659);
        v660 = v668 or hitVariant(v660, p649, p652, v667, p650);
    end;

    local v669 = allocateFor(v662, p650, p653, v660.File);

    if not v669 then
        return nil;
    end;

    local v670;

    if v664 then
        local v671;

        if p653 == "Mine" then
            v671 = u21.Mine;
        elseif p653 == "UI" then
            v671 = u21.UI;
        elseif p653 == "Crowd" then
            v671 = u25.__Crowd;
        elseif p653 == "Ambience" then
            v671 = u21.Ambience;
        elseif p653 == "Band2D" then
            v671 = u21.Band;
        else
            v671 = u25[p653] or u21.Band;
        end;

        v670 = fxInput(v661, v671);
    elseif p653 == "Mine" then
        v670 = u21.Mine;
    elseif p653 == "UI" then
        v670 = u21.UI;
    elseif p653 == "Crowd" then
        v670 = u25.__Crowd;
    elseif p653 == "Ambience" then
        v670 = u21.Ambience;
    elseif p653 == "Band2D" then
        v670 = u21.Band;
    else
        v670 = u25[p653] or u21.Band;
    end;

    local File = v660.File;

    if not v669.Gate then
        renew(v669, File, true);
    end;

    v669.Wire.TargetInstance = v670;

    if p653 == "Mine" and u78 < u78 then
        local v672 = u2;
        v672.Cold = v672.Cold + 1;
    end;

    local v673 = 1.25 * (p652 or 0.7) ^ 1.4 * (p655 or 1) * (v660.Gain or 1) * (v664 and (u36[p649] or 1) or 1);
    local NumberRange_new_ret = NumberRange.new(v660.Start, v660.Start + v660.Length);
    local v674 = v660.Length / (p654 or 1);
    local v675;

    if p651 then
        v675 = math.min(v674, p651);
    else
        v675 = nil;
    end;

    if v675 and v674 - 0.01 <= v675 then
        v675 = nil;
    end;

    local v676 = u80;

    if v676 then
        if v662 == u18 then
            v676 = false;
        elseif p653 == "Mine" then
            v676 = true;
        else
            v676 = v663 and not u96.NoBand and v660.Start >= u96.Depth;
        end;
    end;

    local v677;

    if v663 then
        v677 = v662 ~= u18;
    else
        v677 = v663;
    end;

    local v678 = startVoice(v669, NumberRange_new_ret, nil, p654 or 1, v673, p650, v675, v677, v676, p658);

    if v662 ~= u18 then
        track(v669, v678, v666, p656, p650, v663);
    end;

    return v678;
end;

function u1.SetGain(p679, p680) -- Line: 2834
    -- upvalues: u28 (copy), u1 (copy)
    local v681;

    if p679 then
        v681 = u28[p679];
    else
        v681 = p679;
    end;

    if v681 and (v681.Handle == p679 and not v681.Releasing) then
        v681.Gain = p680;
        local v682 = v681.Base * p680 * (v681.Shape or 1);

        if v681.Warm or v681.OpenAt then
            v681.WarmVol = v682;
        else
            (v681.Gate or v681.Player).Volume = v682;
        end;

        for _, v in v681.Links or {} do
            u1.SetGain(v[2], p680);
        end;
    end;
end;

function u1.FadeGain(p683, p684, p685) -- Line: 2850
    -- upvalues: u28 (copy), u16 (ref), u1 (copy)
    local v686;

    if p683 then
        v686 = u28[p683];
    else
        v686 = p683;
    end;

    if not (v686 and (v686.Handle == p683 and not v686.Releasing)) then
        return false;
    end;

    if v686.Pending or v686.StartAt and v686.StartAt > u16 + 0.01 then
        v686.Fade = nil;
        u1.SetGain(p683, p684);

        return true;
    end;

    local v687 = v686.Gain or 1;
    v686.Fade = {
        From = v687,
        To = p684,
        T0 = u16,
        Dur = math.max(0.005, p685 or 0.025)
    };
    v686.Gain = v687 + (p684 - v687) * 0.4;
    local v688 = v686.Base * v686.Gain * (v686.Shape or 1);

    if v686.Warm or v686.OpenAt then
        v686.WarmVol = v688;
    else
        (v686.Gate or v686.Player).Volume = v688;
    end;

    for _, v in v686.Links or {} do
        u1.FadeGain(v[2], p684, p685);
    end;

    return true;
end;

function u1.Fire(p689, p690, p691) -- Line: 2874
    -- upvalues: u28 (copy), u1 (copy), u16 (ref), u96 (copy)
    local v692;

    if p689 then
        v692 = u28[p689];
    else
        v692 = p689;
    end;

    if not (v692 and (v692.Handle == p689 and not v692.Releasing)) then
        return false;
    end;

    if not v692.Hold then
        return u1.FadeGain(p689, p690);
    end;

    v692.Hold = nil;
    local math_max_ret = math.max(u16, p691 or u16);
    local v693;

    if v692.Expr then
        v693 = v692.Expr.At;
    else
        v693 = v692.StartAt;
    end;

    local v694 = math_max_ret - v693;
    v692.StartAt = math.max(u16, v692.StartAt + v694);
    v692.EndAt = v692.EndAt and v692.EndAt + v694;
    v692.BusyUntil = v692.BusyUntil + v694;
    u1.ShiftExpr(p689, v694);
    u1.SetGain(p689, p690);

    if v692.Warm then
        u96.Start(v692);
        u96.OpenUp(v692);
        v692.Pending = u16 < v692.StartAt;
    end;

    return true;
end;

function u1.Detune(p695, p696) -- Line: 2899
    -- upvalues: u28 (copy), u1 (copy)
    local v697;

    if p695 then
        v697 = u28[p695];
    else
        v697 = p695;
    end;

    if not (v697 and (v697.Handle == p695 and (not v697.Releasing and v697.SpeedBase))) then
        return false;
    end;

    v697.SpeedBase = v697.SpeedBase * 2 ^ ((p696 or 0) / 12);

    if v697.Expr then
        v697.Expr = nil;
        v697.Shape = nil;

        for _, v in v697.Links or {} do
            u1.Cancel(v[2]);
        end;

        v697.Links = nil;
    end;

    if v697.Warm then
        v697.Warm = v697.SpeedBase;
    else
        v697.Player.PlaybackSpeed = v697.SpeedBase;
    end;

    return true;
end;

function u1.NoteTimes(p698) -- Line: 2922
    -- upvalues: u28 (copy)
    local v699;

    if p698 then
        v699 = u28[p698];
    else
        v699 = p698;
    end;

    if v699 and v699.Handle == p698 then
        return v699.StartAt, v699.EndAt;
    end;

    return nil, nil;
end;

function u1.Release(p700, p701, p702) -- Line: 2931
    -- upvalues: u28 (copy), u16 (ref), u1 (copy)
    local v703;

    if p700 then
        v703 = u28[p700];
    else
        v703 = p700;
    end;

    if v703 and v703.Handle == p700 then
        if v703.Hold or v703.Pending and v703.StartAt and (p701 or u16) < v703.StartAt - 0.001 then
            if not v703.Gate or (v703.Hold or (v703.Warm or v703.PlanId)) then
                u1.Cancel(p700);

                return;
            end;

            v703.Pending = false;
            v703.Expr = nil;
            v703.Env = nil;
        end;

        v703.EndAt = p701 or u16;

        if p702 and not (v703.Pending or v703.Releasing) then
            v703.EndAt = u16;
            v703.ReleaseTime = p702;
            local Volume = (v703.Gate or v703.Player).Volume;
            v703.Releasing = true;
            v703.ReleaseFrom = u16;
            v703.ReleaseVol = Volume;
        end;

        v703.BusyUntil = math.max(u16, v703.EndAt) + 0.07 + 0.02;

        for _, v in v703.Links or {} do
            u1.Release(v[2], p701, p702);
        end;
    end;
end;

function u1.Cancel(p704) -- Line: 2954
    -- upvalues: u28 (copy), HeldVoices (copy), u16 (ref), u89 (copy), u1 (copy)
    local v705;

    if p704 then
        v705 = u28[p704];
    else
        v705 = p704;
    end;

    if v705 and v705.Handle == p704 then
        if v705.PlanId and v705.Pending then
            pcall(v705.Player.Cancel, v705.Player, v705.PlanId);
        end;

        if v705.Gate then
            HeldVoices.Park(v705, u16);
        else
            u89.Soft.Stop(v705.Player, v705.Warm or (v705.OpenAt or v705.Base == 0));
        end;

        v705.StopAt = u16;
        v705.Expr = nil;
        v705.Env = nil;
        v705.Fade = nil;
        v705.CutAt = nil;
        v705.OpenAt = nil;
        v705.Warm = nil;
        v705.WarmGo = nil;
        v705.WarmVol = nil;
        v705.Hold = nil;
        v705.Pending = false;
        v705.EndAt = nil;
        v705.BusyUntil = (-1 / 0);
        v705.Cancelled = p704;
        u28[p704] = nil;

        for _, v in v705.Links or {} do
            u1.Cancel(v[2]);
        end;
    end;
end;

local Armed = Config.Audio.Armed;
local u706 = {
    Fired = 0,
    Missed = 0,
    Borrowed = 0,
    Soon = 0,
    Cap = 1,
    Pools = {},
    Need = {},
    Redo = {},
    Notes = require(Shared.ArmedNotes),
    Attacks = require(Shared.SampleAttacks)
};

function u706.lead() -- Line: 3002
    -- upvalues: u706 (copy), u273 (copy), Armed (copy)
    return u706.Notes.Lead(u273.Need, (math.max(Armed.Lead, u273.Lead)));
end;

function u1.ArmLead() -- Line: 3005
    -- upvalues: u706 (copy)
    return u706.lead();
end;

function u1.OwnLead() -- Line: 3010
    -- upvalues: u96 (copy)
    return u96.OwnLead;
end;

function u706.max(p707) -- Line: 3015
    -- upvalues: u226 (ref), Armed (copy)
    if p707 == "Perc" then
        if u226 then
            return Armed.Max;
        end;

        return Armed.MaxPerc;
    end;

    if u226 then
        return Armed.MaxTouch;
    end;

    return Armed.Max;
end;

function u706.trim(p708) -- Line: 3023
    -- upvalues: u16 (ref), Armed (copy), u1 (copy)
    local v709 = nil;

    for _, v in p708 do
        if not (v.Arm or (v.Pending or (v.Releasing or u16 >= v.BusyUntil)) or ((v.StartAt or u16) > u16 - Armed.Tail or v709 ~= nil and v.StartAt >= v709.StartAt)) then
            v709 = v;
        end;
    end;

    if v709 then
        u1.Release(v709.Handle, u16);
    end;
end;

function u706.spareReady(p710) -- Line: 3038
    -- upvalues: u14 (copy), SampleBanks (copy), u81 (copy), u82 (copy)
    local v711 = 0;
    local v712 = u14[p710];

    if not v712 then
        local v713 = SampleBanks.Files[p710] or SampleBanks.LayerFiles[p710];

        if v713.Cloud == "" then
            v712 = v713.Local;
        else
            v712 = v713.Cloud;
        end;

        u14[p710] = v712;
    end;

    for _, v in { u81[p710] or {}, u82[p710] or {} } do
        for _, v2 in v do
            if v2.IsReady and v2.Asset == v712 then
                v711 = v711 + 1;
            end;
        end;
    end;

    return v711 >= 3;
end;

function u706.one(p714, p715) -- Line: 3053
    -- upvalues: u1 (copy), u22 (copy), u706 (copy), HeldVoices (copy), u16 (ref), renew (copy), startVoice (copy), u69 (ref), Armed (copy), u14 (copy), SampleBanks (copy), newVoice (copy), u77 (copy)
    local v716 = u1.Drums.Turn(p714);

    if not u22.ReadyAt[v716.File] then
        if u22.Queue then
            u22.Queue:Bump(v716.File);
        end;

        return false;
    end;

    local v717 = u706.Pools[v716.Bank];

    if not v717 then
        v717 = {};
        u706.Pools[v716.Bank] = v717;
    end;

    if v716.Own and HeldVoices.On then
        local v718 = HeldVoices.Take(v716.File, u16);

        if not v718 then
            if v716.Kit then
                u706.trim(HeldVoices.All);
            end;

            return false;
        end;

        local Dest = v716.Dest;
        local File = v716.File;

        if not v718.Gate then
            renew(v718, File, nil);
        end;

        v718.Wire.TargetInstance = Dest;
        startVoice(v718, v716.Region, v716.Loop, 1, 0, u16, nil, false, true, true);
        u69 = u69 - 1;
        v718.BusyUntil = (1 / 0);
        v718.Arm = {
            Key = v716.Key,
            Spec = v716,
            Ready = u16 + Armed.Ready,
            Since = u16
        };
        table.insert(v717, v718);

        return true;
    end;

    local v719 = nil;
    local v720 = nil;

    for _, v in v717 do
        if not (v.Arm or (v.Pending or v.BusyUntil > u16)) then
            if v.Used then
                if v719 == nil then
                    v719 = u706.spareReady(v716.File);
                end;

                if v719 then
                    v720 = v;
                    break;
                end;
            else
                local Asset = v.Player.Asset;
                local File = v716.File;
                local v721 = u14[File];

                if not v721 then
                    local v722 = SampleBanks.Files[File] or SampleBanks.LayerFiles[File];

                    if v722.Cloud == "" then
                        v721 = v722.Local;
                    else
                        v721 = v722.Cloud;
                    end;

                    u14[File] = v721;
                end;

                if Asset == v721 then
                    if v.Player.IsReady then
                        v720 = v;
                        break;
                    end;
                else
                    if v719 == nil then
                        v719 = u706.spareReady(v716.File);
                    end;

                    if v719 then
                        v720 = v;
                        break;
                    end;
                end;
            end;
        end;
    end;

    if not v720 then
        if p715 then
            return false;
        end;

        if #v717 < u706.max(v716.Bank) then
            local v723 = newVoice(v716.Bank, v716.Dest, v716.File);
            table.insert(v717, v723);
        elseif v719 == nil and v716.Kit then
            u706.trim(v717);
        elseif v719 == false then
            u77[v716.File] = math.min(20, (u77[v716.File] or 4) + 2);
        end;

        return false;
    end;

    local Dest = v716.Dest;
    local File = v716.File;

    if not v720.Gate then
        renew(v720, File, nil);
    end;

    v720.Wire.TargetInstance = Dest;
    local v724 = u16 + u706.lead();
    startVoice(v720, v716.Region, v716.Loop, Armed.Speed, 0, v724, nil);
    u69 = u69 - 1;
    v720.BusyUntil = (1 / 0);
    v720.Arm = {
        Key = v716.Key,
        Spec = v716,
        Ready = v724 + Armed.Ready,
        Since = u16
    };

    return true;
end;

function u706.out(p725) -- Line: 3128
    -- upvalues: u706 (copy)
    local v726 = p725.Gate and u706.Pools[p725.Bank];
    local v727;

    if v726 then
        v727 = table.find(v726, p725);
    else
        v727 = v726;
    end;

    if v727 then
        table.remove(v726, v727);
    end;
end;

function u706.drop(p728) -- Line: 3136
    -- upvalues: u706 (copy), u1 (copy)
    u706.out(p728);
    p728.Arm = nil;
    u1.Cancel(p728.Handle);
end;

function u706.sync(p729, p730) -- Line: 3145
    -- upvalues: u706 (copy), u14 (copy), SampleBanks (copy), u16 (ref), Armed (copy)
    u706[p729] = p730;
    local v731 = {};
    local v732 = {};
    local v733 = 0;

    for _, v in { u706.Improv or {}, u706.Solo or {} } do
        for _, v2 in v do
            if v731[v2.Key] == nil then
                v731[v2.Key] = 0;
                table.insert(v732, v2);
            end;
        end;

        for i, v2 in u706.Notes.Needs(v, u706.Cap) do
            v731[i] = math.max(v731[i], v2);
            v733 = math.max(v733, v731[i]);
        end;
    end;

    u706.Need = v731;
    local v734 = {};

    for _, v in u706.Pools do
        for _, v2 in table.clone(v) do
            local Arm = v2.Arm;

            if Arm then
                local v735 = v734[Arm.Key];

                if not v735 then
                    v735 = {};
                    v734[Arm.Key] = v735;
                end;

                if #v735 >= (v731[Arm.Key] or 0) or Arm.Spec.Dest.Parent == nil then
                    u706.drop(v2);
                else
                    local Asset = v2.Player.Asset;
                    local File = v2.File;
                    local v736 = u14[File];

                    if not v736 then
                        local v737 = SampleBanks.Files[File] or SampleBanks.LayerFiles[File];

                        if v737.Cloud == "" then
                            v736 = v737.Local;
                        else
                            v736 = v737.Cloud;
                        end;

                        u14[File] = v736;
                    end;

                    if Asset == v736 then
                        table.insert(v735, v2);
                    else
                        u706.drop(v2);
                    end;
                end;
            end;
        end;
    end;

    for _, v in v734 do
        local v738 = v;
        local v739 = false;

        for _, v2 in v do
            v739 = v739 or u16 - v2.Arm.Since > Armed.MaxAge;
        end;

        if v739 then
            local v740 = {};

            for i, v2 in v738 do
                v740[i] = {
                    Since = v2.Arm.Since,
                    Ready = u16 >= v2.Arm.Ready
                };
            end;

            local v741 = u706.Notes.Expired(v740, u16, Armed.MaxAge);

            if v741 then
                u706.drop(table.remove(v738, v741));
            end;
        end;
    end;

    local v742 = {};

    for i = 1, v733 do
        local v743 = i;

        for _, v in v732 do
            local Key = v.Key;

            if not v742[Key] and (v734[Key] and #v734[Key] or 0) < math.min(v743, v731[Key]) then
                if u706.one(v) then
                    v734[Key] = v734[Key] or {};
                    table.insert(v734[Key], true);
                else
                    v742[Key] = true;
                end;
            end;
        end;
    end;
end;

function u706.def(p744) -- Line: 3216
    -- upvalues: Instruments (copy), SampleBanks (copy), u26 (copy), u7 (copy), liveSample (copy), u17 (copy), u1 (copy)
    local v745 = Instruments.Get(p744);
    local v746;

    if v745 then
        v746 = SampleBanks.Instruments[v745.Sample];
    else
        v746 = v745;
    end;

    local v747;

    if v746 and (u26[v746.Bank] and (u7[v745.Sample] and not liveSample(v745.Sample))) then
        v746 = SampleBanks.Instruments[u7[v745.Sample]];
        v747 = true;
    else
        v747 = false;
    end;

    if v746 and (v746.Kind == "Pitched" and (u17[v746.Bank] and not (v747 and u1.OwnKeys.Holds[p744]))) then
        return v746, v747;
    end;

    return nil;
end;

function u706.noteSpec(p748, p749, p750) -- Line: 3230
    -- upvalues: u706 (copy), SampleBanks (copy), Armed (copy), fxInput (copy), u21 (copy), u25 (copy)
    local v751, v752 = u706.def(p748);

    if not v751 then
        return nil;
    end;

    local v753 = SampleBanks.PickSlot(v751, p749);
    local v754;

    if v753.LoopStart and v753.LoopEnd then
        v754 = NumberRange.new(v753.LoopStart, v753.LoopEnd);
    else
        v754 = nil;
    end;

    local v755 = v753.File or v751.File;
    local v756 = v753.Start + (p750 ~= "Mine" and 0 or u706.Notes.Skip(u706.Attacks, v755, v753.Root, Armed.Skip, v753.Length / 2));
    local v757 = {
        Own = p750 == "Mine",
        Inst = p748,
        Root = v753.Root,
        Key = p748 .. (v752 and "~" or ":") .. v755 .. "@" .. v756 .. ":" .. p750,
        Bank = v751.Bank,
        File = v755
    };
    local v758;

    if p750 == "Mine" then
        v758 = u21.Mine;
    elseif p750 == "UI" then
        v758 = u21.UI;
    elseif p750 == "Crowd" then
        v758 = u25.__Crowd;
    elseif p750 == "Ambience" then
        v758 = u21.Ambience;
    elseif p750 == "Band2D" then
        v758 = u21.Band;
    else
        v758 = u25[p750] or u21.Band;
    end;

    v757.Dest = fxInput(p748, v758, v752);
    v757.Region = NumberRange.new(v756, v753.Start + v753.Length);
    v757.Loop = v754;

    return v757, v751, v753, v752;
end;

function u706.hitSpec(p759, p760) -- Line: 3247
    -- upvalues: u1 (copy), u24 (copy), u17 (copy), u10 (copy), fxInput (copy), u21 (copy), u25 (copy)
    local v761 = u1.Drums.Index(u24[p759], p760);

    if not (v761 and (u17.Perc and p760 ~= "UI")) then
        return nil;
    end;

    local v762;

    if p760 == "Crowd" then
        v762 = false;
    else
        v762 = p760 ~= "Ambience";
    end;

    local v763 = {
        Kit = true,
        Bank = "Perc",
        Own = p760 == "Mine",
        H = v761,
        Key = "Hit:" .. p759 .. ":" .. p760,
        File = v761.File or u10.Perc
    };
    local v764;

    if v762 then
        local v765;

        if p760 == "Mine" then
            v765 = u21.Mine;
        elseif p760 == "UI" then
            v765 = u21.UI;
        elseif p760 == "Crowd" then
            v765 = u25.__Crowd;
        elseif p760 == "Ambience" then
            v765 = u21.Ambience;
        elseif p760 == "Band2D" then
            v765 = u21.Band;
        else
            v765 = u25[p760] or u21.Band;
        end;

        v764 = fxInput(v761.Fx or "Kit", v765);
    elseif p760 == "Mine" then
        v764 = u21.Mine;
    elseif p760 == "UI" then
        v764 = u21.UI;
    elseif p760 == "Crowd" then
        v764 = u25.__Crowd;
    elseif p760 == "Ambience" then
        v764 = u21.Ambience;
    elseif p760 == "Band2D" then
        v764 = u21.Band;
    else
        v764 = u25[p760] or u21.Band;
    end;

    v763.Dest = v764;
    v763.Region = NumberRange.new(v761.Start, v761.Start + v761.Length);

    return v763;
end;

function u706.ready(p766) -- Line: 3261
    -- upvalues: u706 (copy), u16 (ref)
    local v767 = nil;

    for _, v in u706.Pools[p766.Bank] or {} do
        local Arm = v.Arm;

        if Arm and (Arm.Key == p766.Key and (u16 >= Arm.Ready and (v.Player.IsReady and (v767 == nil or Arm.Since < v767.Arm.Since)))) then
            v767 = v;
        end;
    end;

    return v767;
end;

function u706.near(p768, p769) -- Line: 3273
    -- upvalues: u706 (copy), u16 (ref), Armed (copy)
    local v770 = {};
    local v771 = {};

    for _, v in u706.Pools[p768.Bank] or {} do
        local Arm = v.Arm;

        if Arm and (Arm.Spec.Inst == p768.Inst and (Arm.Spec.Own and (Arm.Spec.Dest == p768.Dest and (Arm.Key ~= p768.Key and (u16 >= Arm.Ready and v.Player.IsReady))))) then
            table.insert(v770, {
                Root = Arm.Spec.Root,
                Since = Arm.Since
            });
            table.insert(v771, v);
        end;
    end;

    local v772 = u706.Notes.Borrow(v770, p769, Armed.Borrow);

    if v772 then
        return v771[v772];
    end;

    return nil;
end;

function u706.soon(p773) -- Line: 3288
    -- upvalues: u706 (copy), u16 (ref), Armed (copy)
    local v774 = nil;

    for _, v in u706.Pools[p773.Bank] or {} do
        local Arm = v.Arm;

        if Arm and (Arm.Key == p773.Key and (Arm.Ready - u16 <= Armed.Soon and (v.Player.IsReady and (v774 == nil or Arm.Ready < v774.Arm.Ready)))) then
            v774 = v;
        end;
    end;

    return v774;
end;

function u706.refill(p775) -- Line: 3300
    -- upvalues: u706 (copy), u16 (ref)
    if not u706.one(p775) then
        u706.Redo[p775.Key] = {
            Spec = p775,
            Until = u16 + 0.3
        };
    end;
end;

function u706.step() -- Line: 3306
    -- upvalues: u706 (copy), u16 (ref)
    for i, v in u706.Redo do
        local v776 = v;
        local v777 = i;
        local v778 = 0;

        for _, v2 in u706.Pools[v.Spec.Bank] or {} do
            if v2.Arm and v2.Arm.Key == v777 then
                v778 = v778 + 1;
            end;
        end;

        if u16 > v776.Until or ((u706.Need[v777] or 0) <= v778 or u706.one(v776.Spec, true)) then
            u706.Redo[v777] = nil;
        end;
    end;
end;

function u706.fire(p779, p780, p781, p782) -- Line: 3322
    -- upvalues: u706 (copy), u16 (ref), Armed (copy), u510 (copy), Instruments (copy), u69 (ref)
    local v783 = u706.ready(p779);

    if not v783 and p779.Own then
        if p782 then
            v783 = u706.near(p779, p782);
        else
            v783 = p782;
        end;

        if v783 then
            local v784 = u706;
            v784.Borrowed = v784.Borrowed + 1;
            p780 = 2 ^ ((p782 - v783.Arm.Spec.Root) / 12);
        else
            v783 = u706.soon(p779);

            if v783 then
                local v785 = u706;
                v785.Soon = v785.Soon + 1;
            end;
        end;
    end;

    if not v783 then
        local v786 = u706;
        v786.Missed = v786.Missed + 1;

        return nil;
    end;

    local Arm = v783.Arm;
    local math_max_ret = math.max(u16, Arm.Ready - Armed.Ready);
    local v787 = p781 * (Arm.Spec.Scale or 1);
    u706.out(v783);
    v783.Arm = nil;
    v783.Warm = nil;
    v783.WarmVol = nil;
    v783.Hold = nil;
    v783.Player.PlaybackSpeed = p780;

    if v783.Warm or v783.OpenAt then
        v783.WarmVol = v787;
    else
        (v783.Gate or v783.Player).Volume = v787;
    end;

    if v783.Gate and v783.CutAt then
        v783.CutAt = Arm.Spec.Region.Max - 0.07 * p780;
    end;

    v783.Base = v787;
    v783.Gain = 1;
    v783.Want = v787;
    v783.SpeedBase = p780;
    local v788;

    if Arm.Spec.Inst then
        v788 = u510.Mod.Family(Instruments.Get(Arm.Spec.Inst));
    else
        v788 = nil;
    end;

    v783.Expr = nil;
    v783.Shape = nil;
    v783.Family = v788;
    v783.Pending = u16 < math_max_ret;
    v783.StartAt = math_max_ret;
    v783.EndAt = nil;
    v783.Prio = 1000;
    v783.BusyUntil = Arm.Spec.Loop and (1 / 0) or math_max_ret + (Arm.Spec.Region.Max - Arm.Spec.Region.Min) / p780 + 0.02;
    local v789 = u706;
    v789.Fired = v789.Fired + 1;
    u69 = u69 + 1;
    u706.refill(Arm.Spec);

    return v783.Handle;
end;

function u1.ArmImprov(p790, p791, p792) -- Line: 3368
    -- upvalues: u1 (copy), HeldVoices (copy), u226 (ref), Armed (copy), u706 (copy)
    if not u1.Ready then
        return;
    end;

    local v793 = p792 or "Mine";
    local v794;

    if HeldVoices.On then
        v794 = 1;
    elseif u226 then
        v794 = Armed.OwnTouch;
    else
        v794 = Armed.Own;
    end;

    u706.Cap = math.floor(v794 * 1.5);
    local v795 = {};

    for _, v in p791 do
        local v796;

        if v.H then
            v796 = u706.hitSpec(v.H, v793);
        else
            v796 = u706.noteSpec(p790, v.P, v793);
        end;

        if v796 then
            local v797;

            if v.H and not HeldVoices.On then
                v797 = Armed.Own;
            else
                v797 = math.min(v.N or v794, v794);
            end;

            v796.Need = v797;
            v796.G = v.G;
            table.insert(v795, v796);
        end;
    end;

    u706.sync("Improv", v795);
end;

function u1.DisarmImprov() -- Line: 3389
    -- upvalues: u706 (copy)
    if u706.Improv and #u706.Improv > 0 then
        u706.sync("Improv", {});
    end;
end;

function u1.ArmSolo(p798) -- Line: 3397
    -- upvalues: u1 (copy), u706 (copy), u291 (copy), Armed (copy)
    if not (u1.Ready and (#p798 ~= 0 or u706.Solo and #u706.Solo > 0)) then
        return;
    end;

    local v799 = {};

    for _, v in p798 do
        local v800;

        if v.H then
            v800 = u706.hitSpec(v.H, v.Where);
        else
            v800 = u706.noteSpec(v.Inst, v.P, v.Where);
        end;

        if v800 then
            local v801;

            if u291.Level > 0 then
                v801 = Armed.PerKeyThin;
            else
                v801 = Armed.PerKey;
            end;

            v800.Need = math.clamp(v.N or 1, 1, v801);
            table.insert(v799, v800);
        end;
    end;

    u706.sync("Solo", v799);
end;

function u1.HasArmed(p802, p803, p804, p805) -- Line: 3413
    -- upvalues: u1 (copy), u706 (copy)
    if not u1.Ready then
        return false;
    end;

    local v806;

    if p804 then
        v806 = u706.hitSpec(p804, p805);
    else
        v806 = u706.noteSpec(p802, p803, p805);
    end;

    local v807;

    if v806 == nil then
        v807 = false;
    else
        v807 = u706.ready(v806) ~= nil;
    end;

    return v807;
end;

function u1.PlayArmed(p808, p809, p810, p811, p812) -- Line: 3423
    -- upvalues: u1 (copy), u706 (copy), u5 (copy), u4 (copy)
    if not u1.Ready then
        return nil;
    end;

    local v813 = p811 or "Mine";
    local v814, v815, v816, v817 = u706.noteSpec(p808, p809, v813);

    if not v814 then
        return nil;
    end;

    local v818;

    if v813 == "Mine" then
        v818 = u5;
    else
        v818 = u4;
    end;

    local v819;

    if v817 then
        v819 = p808 .. "_Fallback";
    else
        v819 = p808;
    end;

    return u706.fire(v814, 2 ^ ((p809 - v816.Root) / 12), v815.Gain * 1.6 * (p810 or 0.7) ^ 1.5 * (v818[v819] or (v818[p808] or 1)) * (p812 or 1), p809);
end;

function u1.PlayArmedHit(p820, p821, p822, p823, p824) -- Line: 3439
    -- upvalues: u1 (copy), u706 (copy), u24 (copy), u36 (copy)
    if not u1.Ready then
        return nil;
    end;

    local v825 = p822 or "Mine";
    local v826 = u706.hitSpec(p820, v825);

    if not v826 then
        return nil;
    end;

    local v827;

    if v825 == "Crowd" then
        v827 = false;
    else
        v827 = v825 ~= "Ambience";
    end;

    local v828 = u1.Drums.Index(u24[p820], v825);

    return u706.fire(v826, p823 or 1, 1.25 * (p821 or 0.7) ^ 1.4 * (p824 or 1) * (v828 and v828.Gain or 1) * (v827 and (u36[p820] or 1) or 1));
end;

function u1.ArmStats() -- Line: 3456
    -- upvalues: u706 (copy), Armed (copy), u16 (ref)
    local v829 = {
        Armed = 0,
        Ready = 0,
        Sounding = 0,
        Voices = 0,
        Fired = u706.Fired,
        Missed = u706.Missed,
        Borrowed = u706.Borrowed,
        Soon = u706.Soon
    };
    local v830 = u706.lead() * 1000 + 0.5;
    v829.Lead = math.floor(v830) / 1000;
    v829.Skip = Armed.Skip;

    for _, v in u706.Pools do
        for _, v2 in v do
            v829.Voices = v829.Voices + 1;

            if v2.Arm then
                v829.Armed = v829.Armed + 1;

                if u16 >= v2.Arm.Ready then
                    v829.Ready = v829.Ready + 1;
                end;
            elseif u16 < v2.BusyUntil then
                v829.Sounding = v829.Sounding + 1;
            end;
        end;
    end;

    return v829;
end;

function u1.StopAll() -- Line: 3477
    -- upvalues: u706 (copy), u17 (copy), HeldVoices (copy), u16 (ref), u89 (copy), u28 (copy)
    table.clear(u706.Redo);

    for _, v in { u17, u706.Pools } do
        for _, v2 in v do
            for _, v3 in v2 do
                v3.Arm = nil;

                if v3.Gate then
                    HeldVoices.Park(v3, u16);
                else
                    u89.Soft.Stop(v3.Player, v3.Warm or (v3.OpenAt or v3.Base == 0));
                end;

                v3.StopAt = u16;
                v3.Expr = nil;
                v3.Env = nil;
                v3.Fade = nil;
                v3.CutAt = nil;
                v3.OpenAt = nil;
                v3.Warm = nil;
                v3.WarmGo = nil;
                v3.WarmVol = nil;
                v3.Hold = nil;
                v3.Releasing = false;
                v3.Pending = false;
                v3.EndAt = nil;
                v3.BusyUntil = (-1 / 0);
            end;
        end;
    end;

    for _, v in u706.Pools do
        local v831 = v;

        for i = #v, 1, -1 do
            local v832;

            if v831[i].Gate then
                table.remove(v831, i);
                v832 = i;
            else
                v832 = i;
            end;
        end;
    end;

    table.clear(u28);
end;

local u833 = {};

local function playSwap(u834, p835, p836, p837, p838, u839) -- Line: 3508
    -- upvalues: u15 (ref), u21 (copy), u25 (copy), u16 (ref), u1 (copy), placeAt (copy)
    local PlaybackRegionsEnabled = u834.PlaybackRegionsEnabled;
    local AudioPlayer = Instance.new("AudioPlayer");
    AudioPlayer.Name = "SfxSwap_" .. u834.Name;
    AudioPlayer.Asset = u834.SoundId;
    AudioPlayer.Parent = u15;
    local v840;

    if p835 == "Mine" then
        v840 = u21.Mine;
    elseif p835 == "UI" then
        v840 = u21.UI;
    elseif p835 == "Crowd" then
        v840 = u25.__Crowd;
    elseif p835 == "Ambience" then
        v840 = u21.Ambience;
    elseif p835 == "Band2D" then
        v840 = u21.Band;
    else
        v840 = u25[p835] or u21.Band;
    end;

    local Wire = Instance.new("Wire");
    Wire.Name = "Wire";
    Wire.SourceInstance = AudioPlayer;
    Wire.TargetInstance = v840;
    Wire.Parent = AudioPlayer;
    AudioPlayer.Ended:Once(function() -- Line: 3515
        -- upvalues: AudioPlayer (copy)
        task.delay(0.2, function() -- Line: 3516
            -- upvalues: AudioPlayer (ref)
            AudioPlayer:Destroy();
        end);
    end);
    AudioPlayer.Looping = false;
    AudioPlayer.PlaybackSpeed = u834.PlaybackSpeed;
    AudioPlayer.Volume = p837 * p838 * 1.25;

    local function v843(u841) -- Line: 3523
        -- upvalues: u16 (ref), AudioPlayer (copy), u1 (ref), PlaybackRegionsEnabled (copy), placeAt (ref), u834 (copy), u839 (copy)
        task.delay(math.max(0, u841 - u16) + 30, function() -- Line: 3524
            -- upvalues: AudioPlayer (ref)
            if AudioPlayer.Parent then
                AudioPlayer:Destroy();
            end;
        end);
        local task_delay = task.delay;
        local v842 = u841 - u16 - math.max(0.4, u1.BandLead());
        task_delay(math.max(0, v842), function() -- Line: 3529
            -- upvalues: AudioPlayer (ref), PlaybackRegionsEnabled (ref), placeAt (ref), u834 (ref), u839 (ref), u841 (copy), u16 (ref)
            if AudioPlayer.Parent then
                if PlaybackRegionsEnabled then
                    pcall(placeAt, AudioPlayer, u834.PlaybackRegion.Min, u834.PlaybackRegion.Max);
                else
                    AudioPlayer.TimePosition = u839 or 0;
                end;

                if u841 > u16 + 0.02 then
                    AudioPlayer:Play(u841);

                    return;
                end;

                AudioPlayer:Play();
            end;
        end);
    end;

    if p836 then
        v843(p836);
    end;

    return AudioPlayer, v843;
end;

function u1.PlayUIAt(p844, p845, p846) -- Line: 3552
    -- upvalues: u1 (copy), SfxBoard (copy), playSwap (copy), u24 (copy), Aliases (copy), u833 (copy), RunService (copy)
    if not u1.Ready then
        return nil;
    end;

    if u1.TestQuiet and p844 ~= "Click" then
        return nil;
    end;

    local v847, v848, v849, v850 = SfxBoard.Lookup(p844);

    if v847 == "Off" then
        return nil;
    end;

    if v847 == "Swap" then
        playSwap(v848, "UI", p845, p846 or 0.8, v849);

        return nil;
    end;

    local v851 = (p846 or 0.8) * v849;

    if v850 then
        return u1.Hit(v850, p845, nil, v851, "UI", v848.PlaybackSpeed);
    end;

    if u24[p844] then
        return u1.Hit(p844, p845, nil, v851, "UI");
    end;

    local v852 = Aliases[p844];

    if not v852 then
        if not u833[p844] then
            u833[p844] = true;

            if RunService:IsStudio() then
                warn("[JBS] unknown UI sound (silent): " .. tostring(p844));
            end;
        end;

        return nil;
    end;

    local v853 = nil;

    for _, v in v852 do
        v853 = v853 or u1.Hit(v[1], p845 + (v[4] or 0), nil, v851, "UI", v[2] or 1, v[3] or 1);
    end;

    return v853;
end;

function u1.PlayUI(p854, p855) -- Line: 3592
    -- upvalues: u1 (copy), u16 (ref)
    if not u1.Ready then
        return;
    end;

    u1.PlayUIAt(p854, u16 + 0.01, p855);
end;

function u1.HasUISound(p856) -- Line: 3599
    -- upvalues: u24 (copy), Aliases (copy)
    return u24[p856] ~= nil and true or Aliases[p856] ~= nil;
end;

function u1.PlayCrowd(p857, p858, p859) -- Line: 3603
    -- upvalues: u1 (copy), SfxBoard (copy), playSwap (copy), u16 (ref)
    if not u1.Ready then
        return;
    end;

    local v860, v861, v862 = SfxBoard.Lookup(p857);

    if v860 == "Off" then
        return;
    end;

    if v860 == "Swap" then
        return playSwap(v861, "Crowd", u16 + 0.02, p858 or 0.7, v862);
    end;

    u1.Hit(p857, u16 + 0.02, nil, (p858 or 0.7) * v862, "Crowd", p859 or 1);
end;

u1.Clap = {
    Last = nil,
    Player = nil,
    Count = 0,
    Fade = 0.7,
    In = 0.9,
    Hold = 2.4,
    Out = 2.4,
    Band = 0.010000000000000002,
    BandOver = 6,
    Low = 0.06,
    High = 0.16,
    Boost = 3,
    Limit = 0,
    Drive = 3,
    Top = 1.3
};

function u1.PrepareApplause(p863, p864) -- Line: 3634
    -- upvalues: u1 (copy), SfxBoard (copy), playSwap (copy), u15 (ref)
    if not u1.Ready then
        return nil;
    end;

    local u865 = SfxBoard.Applause(p863);
    local v866, v867, u868 = SfxBoard.Lookup(u865);

    if v866 == "Bank" and p863 == "End" then
        return {
            Bank = true,
            Kind = p863
        };
    end;

    if v866 ~= "Swap" then
        return nil;
    end;

    local Clap = u1.Clap;
    local v869 = SfxBoard.Head(u865, v867);
    local v870, v871 = playSwap(v867, "Crowd", nil, 0.8, u868, v869);
    local AudioAnalyzer = Instance.new("AudioAnalyzer");
    AudioAnalyzer.SpectrumEnabled = false;
    AudioAnalyzer.Parent = v870;
    local Wire = Instance.new("Wire");
    Wire.Name = "Wire";
    Wire.SourceInstance = v870;
    Wire.TargetInstance = AudioAnalyzer;
    Wire.Parent = v870;
    local v872 = {
        Kind = p863,
        Name = u865,
        Salt = p864 or 0,
        Player = v870,
        Start = v871,
        Tap = AudioAnalyzer,
        Head = v869
    };

    if p863 ~= "End" then
        function v872.LiftOf(p873) -- Line: 3656
            -- upvalues: Clap (copy), SfxBoard (ref), u865 (copy), u868 (copy)
            local v874 = Clap.Drive * SfxBoard.Lift(u865, p873) * (0.8 * u868 * 1.25) / Clap.Boost;

            return math.clamp(v874, 0, 10);
        end;

        local AudioFader = Instance.new("AudioFader");
        AudioFader.Name = "ClapGain";
        AudioFader.Volume = 1;
        AudioFader.Parent = u15;
        v872.Pre = AudioFader;
        v872.Pre.Parent = v870;
        local AudioLimiter = Instance.new("AudioLimiter");
        pcall(function() -- Line: 3662
            -- upvalues: AudioLimiter (copy), Clap (copy)
            AudioLimiter.MaxLevel = Clap.Limit;
            AudioLimiter.Release = 0.05;
        end);
        AudioLimiter.Parent = v870;
        local Pre = v872.Pre;
        local Wire2 = Instance.new("Wire");
        Wire2.Name = "Wire";
        Wire2.SourceInstance = Pre;
        Wire2.TargetInstance = AudioLimiter;
        Wire2.Parent = Pre;
        local AudioFader2 = Instance.new("AudioFader");
        AudioFader2.Name = "ClapTop";
        AudioFader2.Volume = 0;
        AudioFader2.Parent = u15;
        v872.Fader = AudioFader2;
        v872.Fader.Parent = v870;
        local Fader = v872.Fader;
        local Wire3 = Instance.new("Wire");
        Wire3.Name = "Wire";
        Wire3.SourceInstance = AudioLimiter;
        Wire3.TargetInstance = Fader;
        Wire3.Parent = AudioLimiter;

        for _, child in v870:GetChildren() do
            if child:IsA("Wire") and (child.SourceInstance == v870 and child.TargetInstance ~= AudioAnalyzer) then
                local Fader2 = v872.Fader;
                local TargetInstance = child.TargetInstance;
                local Wire4 = Instance.new("Wire");
                Wire4.Name = "Wire";
                Wire4.SourceInstance = Fader2;
                Wire4.TargetInstance = TargetInstance;
                Wire4.Parent = Fader2;
                child.TargetInstance = v872.Pre;
            end;
        end;

        v870.Volume = Clap.Boost;
        local v875 = v867.TimeLength <= 0 and (1 / 0) or v867.TimeLength / math.max(0.05, v867.PlaybackSpeed) - v869;
        local math_clamp_ret = math.clamp((v875 - 0.2) / (Clap.In + Clap.Out), 0.2, 1);
        local v876 = Clap.Out * math_clamp_ret;
        v872.In = Clap.In * math_clamp_ret;
        v872.Out = v876;
        v872.Hold = math.clamp(v875 - v872.In - v872.Out - 0.1, 0.1, Clap.Hold);
    end;

    return v872;
end;

function u1.StartApplause(u877, p878, p879) -- Line: 3689
    -- upvalues: u1 (copy), u16 (ref)
    if not u877 or (u877.At or u877.Cancelled) then
        return nil;
    end;

    local Clap = u1.Clap;
    local math_max_ret = math.max(u16 + 0.02, p878 or u16);
    u877.At = math_max_ret;

    if u877.Bank then
        u877.Voice = u1.Hit("Applause", math_max_ret, nil, 0.9, "Crowd", 1);

        return u877;
    end;

    local Player = u877.Player;
    local Fader = u877.Fader;

    if p879 then
        local math_min_ret = math.min(p879.In, u877.In or 0);
        local math_min_ret2 = math.min(p879.Hold, u877.Hold or 0);
        u877.In = math_min_ret;
        u877.Hold = math_min_ret2;
    end;

    local math_sqrt_ret = math.sqrt(Clap.Band);
    local math_clamp_ret = math.clamp(math_sqrt_ret, Clap.Low, Clap.High);
    local u880 = u877.LiftOf and u877.LiftOf(math_clamp_ret);

    if u877.Pre then
        u877.Pre.Volume = u880;
    end;

    u877.Start(math_max_ret);
    task.delay(math_max_ret - u16, function() -- Line: 3710
        -- upvalues: u877 (copy), Player (copy), Clap (copy), Fader (copy), math_clamp_ret (copy), u880 (copy)
        if u877.Cancelled or not Player.Parent then
            return;
        end;

        local TweenService = game:GetService("TweenService");
        local Player2 = Clap.Player;

        if Player2 and Player2.Parent then
            local Fader2 = Clap.Fader;

            if not Fader2 or Fader2.Parent ~= Player2 then
                Fader2 = Player2;
            end;

            local v881 = TweenService:Create(Fader2, TweenInfo.new(Clap.Fade), {
                Volume = 0
            });
            v881.Completed:Once(function() -- Line: 3719
                -- upvalues: Player2 (copy)
                Player2:Destroy();
            end);
            v881:Play();
        end;

        local Name = u877.Name;
        local v882 = Clap.Count + 1;
        Clap.Player = Player;
        Clap.Last = Name;
        Clap.Count = v882;
        local Kind = u877.Kind;
        local Salt = u877.Salt;
        Clap.Tap = u877.Tap;
        Clap.Level = 0;
        Clap.Peak = 0;
        Clap.Kind = Kind;
        Clap.Salt = Salt;
        Clap.Fader = Fader;

        if not Fader then
            return;
        end;

        Clap.Goal = math_clamp_ret;
        Clap.Lift = u880;
        TweenService:Create(Fader, TweenInfo.new(u877.In, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Volume = Clap.Top
        }):Play();
        task.wait(u877.In + u877.Hold);

        if not Player.Parent or Clap.Player ~= Player then
            return;
        end;

        local v883 = TweenService:Create(Fader, TweenInfo.new(u877.Out, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            Volume = 0
        });
        v883.Completed:Once(function() -- Line: 3736
            -- upvalues: Player (ref)
            Player:Destroy();
        end);
        v883:Play();
    end);

    return u877;
end;

function u1.PlayApplause(p884, p885, p886, p887) -- Line: 3744
    -- upvalues: u1 (copy)
    return u1.StartApplause(u1.PrepareApplause(p884, p886), p885, p887);
end;

function u1.CancelApplause(p888) -- Line: 3749
    -- upvalues: u1 (copy), u16 (ref)
    if not p888 or (p888.Cancelled or p888.Player and u1.Clap.Player == p888.Player) then
        return;
    end;

    p888.Cancelled = true;

    if p888.Player then
        p888.Player:Destroy();

        return;
    end;

    if p888.Voice and u16 < p888.At then
        u1.Cancel(p888.Voice);
    end;
end;

function u1.Clapping(p889) -- Line: 3764
    -- upvalues: u1 (copy), u13 (ref), SfxBoard (copy)
    if not u1.Ready then
        return nil;
    end;

    local Clap = u1.Clap;
    local v890 = u13 and u13.RmsLevel or 0;

    if v890 > 0.01 then
        Clap.Band = Clap.Band + (v890 * v890 - Clap.Band) * math.min(1, (p889 or 0.016) / Clap.BandOver);
    end;

    if SfxBoard.Lookup(SfxBoard.Applause("End")) ~= "Swap" then
        return nil;
    end;

    local Player = Clap.Player;
    local Tap = Clap.Tap;
    local v891 = not (Player and (Player.Parent and (Player.IsPlaying and (Tap and Tap.Parent)))) and 0 or Tap.RmsLevel;

    if Clap.Fader and Clap.Fader.Parent == Player then
        v891 = v891 * Clap.Fader.Volume;
    end;

    Clap.Level = Clap.Level or 0;
    Clap.Level = Clap.Level + (v891 - Clap.Level) * math.min(1, (Clap.Level < v891 and 12 or 3) * (p889 or 0.016));
    Clap.Peak = math.max(Clap.Peak or 0, Clap.Level);

    if Clap.Peak < 0.00001 then
        return 0;
    end;

    return Clap.Level / Clap.Peak, Clap.Kind, Clap.Count, Clap.Salt;
end;

function u1.DevSfx(p892) -- Line: 3793
    -- upvalues: SfxBoard (copy), u1 (copy)
    local v893 = SfxBoard.DevState();

    if p892 then
        local v894, _, _, v895 = SfxBoard.Lookup(p892);
        v893.Mode = v894;
        v893.Slice = v895;
    end;

    local Clap = u1.Clap;
    local Player = Clap.Player;
    local v896 = {
        Last = Clap.Last,
        Count = Clap.Count
    };
    local v897;

    if Player == nil or Player.Parent == nil then
        v897 = false;
    else
        v897 = Player.IsPlaying;
    end;

    v896.Playing = v897;
    v896.Length = Player and Player.Parent and Player.TimeLength;
    v896.Volume = Player and Player.Parent and Player.Volume;
    v896.Level = Clap.Level;
    v896.Peak = Clap.Peak;
    v896.Band = math.sqrt(Clap.Band);
    v896.Goal = Clap.Goal;
    v896.Lift = Clap.Lift;
    v893.Clap = v896;

    return v893;
end;

function u1.SetVolume(p898, p899) -- Line: 3806
    -- upvalues: u21 (copy), u11 (copy), u1 (copy), u3 (copy)
    local v900 = u21[p898];

    if v900 and (v900:IsA("AudioFader") and type(p899) == "number") then
        u11[p898] = math.clamp(p899, 0, 1);
        local v901;

        if u1.TestQuiet and table.find(u1.TEST_QUIET_BUSES, p898) then
            v901 = 0;
        else
            local v902 = tonumber(p899) or 0;
            v901 = math.clamp(v902, 0, 1);

            if u3[p898] then
                v901 = (v901 / 0.5) ^ 2;
            end;
        end;

        v900.Volume = v901;

        if p898 == "Band" and u21.BandSend then
            u21.BandSend.Volume = v900.Volume;
        end;
    end;
end;

u1.TEST_QUIET_BUSES = { "Band", "Mine", "Crowd", "Ambience" };
u1.TestQuiet = false;
u1.TestQuietToken = 0;

function u1.SetTestQuiet(p903, p904) -- Line: 3831
    -- upvalues: u1 (copy), u21 (copy), u11 (copy), Config (copy), u3 (copy)
    local u905 = p903 and true or false;

    if u1.TestQuiet == u905 then
        return;
    end;

    u1.TestQuiet = u905;

    if u21.UI then
        local v906 = u11.UI or (Config.Audio.DefaultVolumes.UI or 1);
        local UI = u21.UI;

        if u905 then
            v906 = math.max(v906, p904 or 0);
        end;

        local v907 = tonumber(v906) or 0;
        local math_clamp_ret = math.clamp(v907, 0, 1);

        if u3.UI then
            math_clamp_ret = (math_clamp_ret / 0.5) ^ 2;
        end;

        UI.Volume = math_clamp_ret;
    end;

    local v908 = u1;
    v908.TestQuietToken = v908.TestQuietToken + 1;
    local TestQuietToken = u1.TestQuietToken;
    local TEST_QUIET_BUSES = u1.TEST_QUIET_BUSES;
    local u909 = {};

    for _, v in TEST_QUIET_BUSES do
        local v910 = u21[v];
        u909[v] = not v910 and 0 or v910.Volume;
    end;

    local os_clock_ret = os.clock();
    local u911 = u905 and 0.15 or 0.3;
    task.spawn(function() -- Line: 3850
        -- upvalues: u1 (ref), TestQuietToken (copy), os_clock_ret (copy), u911 (copy), TEST_QUIET_BUSES (copy), u21 (ref), u905 (ref), u11 (ref), Config (ref), u3 (ref), u909 (copy)
        while u1.TestQuietToken == TestQuietToken do
            local v912 = (os.clock() - os_clock_ret) / u911;
            local math_min_ret = math.min(1, v912);

            for _, v in TEST_QUIET_BUSES do
                local v913 = u21[v];

                if v913 then
                    local v914;

                    if u905 then
                        v914 = 0;
                    else
                        local v915 = tonumber(u11[v] or (Config.Audio.DefaultVolumes[v] or 1)) or 0;
                        v914 = math.clamp(v915, 0, 1);

                        if u3[v] then
                            v914 = (v914 / 0.5) ^ 2;
                        end;
                    end;

                    v913.Volume = u909[v] + (v914 - u909[v]) * math_min_ret;

                    if v == "Band" and u21.BandSend then
                        u21.BandSend.Volume = v913.Volume;
                    end;
                end;
            end;

            if math_min_ret >= 1 then
                break;
            end;

            task.wait();
        end;
    end);
end;

function u1.GetVolume(p916) -- Line: 3872
    -- upvalues: u11 (copy), Config (copy)
    return u11[p916] or Config.Audio.DefaultVolumes[p916] or 1;
end;

u1.BusGain = busGain;

function u1.SetPerforming(p917) -- Line: 3881
    -- upvalues: u21 (copy), Config (copy)
    local BandIn = u21.BandIn;

    if BandIn then
        BandIn.Volume = p917 and (Config.Audio.PerformDuck or 1) or 1;
    end;
end;

function u1.ChairGain(p918, p919, p920) -- Line: 3892
    -- upvalues: Chairs (copy), Config (copy), u34 (copy), u27 (copy), u33 (copy)
    local v921 = Chairs.ById[p918];

    if not v921 then
        return 1;
    end;

    local AccessoryLead = Config.Audio.AccessoryLead;

    if AccessoryLead then
        if p920 then
            if p918 == AccessoryLead.Chair then
                if p919 then
                    AccessoryLead = AccessoryLead.Own;
                else
                    AccessoryLead = AccessoryLead.Band;
                end;
            else
                AccessoryLead = false;
            end;
        else
            AccessoryLead = p920;
        end;
    end;

    local v922 = AccessoryLead and AccessoryLead[p920] or 1;

    if p919 then
        return (u34[v921.Section] or 1) * v922;
    end;

    return (u27[v921.Section] or 1) * (u33[p918] or 1) * v922;
end;

function u1.ChairLevel(p923, p924, p925, p926, p927) -- Line: 3911
    -- upvalues: Config (copy)
    local AccessoryLead = Config.Audio.AccessoryLead;

    if not AccessoryLead or (p925 or (not p924 or p923 ~= AccessoryLead.Chair)) then
        return 1;
    end;

    local v928 = p927 and "OwnLevel" or "Level";
    local v929 = p926 and AccessoryLead.Songs and AccessoryLead.Songs[p926];

    return v929 and v929[v928] and v929[v928][p924] or AccessoryLead[v928] and AccessoryLead[v928][p924] or 1;
end;

function u1.SoloLevel(p930, p931, p932, p933, p934) -- Line: 3927
    -- upvalues: Config (copy)
    local SoloMix = Config.Audio.SoloMix;

    if not SoloMix then
        return 1;
    end;

    if p931 then
        return (SoloMix.Lift[p930] or (SoloMix.Lift.Other or 1)) * (p932 or (SoloMix.Slot or 1)) * (p933 and SoloMix.KitSolo and (SoloMix.KitSolo[p930] or 1) or 1);
    end;

    local v935;

    if p934 then
        v935 = SoloMix.DuckOwn;
    else
        v935 = nil;
    end;

    return v935 or SoloMix.Duck or 1;
end;

function u1.MistakeNoise(p936, p937, p938, p939, p940) -- Line: 3942
    -- upvalues: SfxBoard (copy), u1 (copy)
    local v941 = p936 == "Brass" and "BrassFlub" or nil;

    if not v941 then
        return nil;
    end;

    local v942, _, v943 = SfxBoard.Lookup(v941);

    if v942 == "Off" then
        return nil;
    end;

    return u1.Hit(v941, p937, nil, p938, p939, 0.94 + math.random() * 0.12, v943 or 1, p940, "mistake");
end;

function u1.MixerNow() -- Line: 3954
    -- upvalues: u16 (ref)
    return u16;
end;

function u1.ColdStarts() -- Line: 3960
    -- upvalues: u78 (ref)
    return u78;
end;

function u1.HitFiles(p944) -- Line: 3965
    -- upvalues: u1 (copy), u24 (copy)
    local v945 = {};

    for _, v in p944 do
        local v946 = u1.Drums.Index(u24[v], "UI");

        if v946 and not table.find(v945, v946.File) then
            table.insert(v945, v946.File);
        end;
    end;

    return v945;
end;

function u1.BandLead() -- Line: 3978
    -- upvalues: u273 (copy)
    return u273.Lead;
end;

function u1.DevVoices() -- Line: 3983
    -- upvalues: u69 (ref), u70 (ref), u1 (copy), u17 (copy), u16 (ref), SampleBanks (copy), u26 (copy), liveSample (copy), u127 (copy), u14 (copy), u133 (copy), u89 (copy), HeldVoices (copy)
    local v947 = {
        Started = u69,
        Late = u70,
        Status = u1.Status.State,
        Failed = table.concat(u1.Status.Failed, ","),
        LoadSeconds = u1.Status.Seconds
    };
    u69 = 0;
    u70 = 0;
    local v948 = 0;
    local v949 = 0;

    for i, v in u17 do
        local v950 = 0;
        local v951 = 0;

        for _, v2 in v do
            if v2.Pending then
                v950 = v950 + 1;
            elseif v2.Player.IsPlaying then
                v951 = v951 + 1;
            end;

            if v2.Warm then
                v948 = v948 + 1;

                if v2.StartAt and (not v2.Hold and u16 - v2.StartAt > 0.1) then
                    v949 = v949 + 1;
                end;
            end;
        end;

        v947[i] = string.format("%d playing, %d pending of %d", v951, v950, #v);
    end;

    v947.FrozenNow = v948;
    v947.FrozenStuck = v949;
    v947.BankLive = {};

    for i, v in SampleBanks.Instruments do
        if u26[v.Bank] then
            v947.BankLive[i] = liveSample(i);
        end;
    end;

    v947.Loading = u1.DevLoading();
    v947.Armed = u1.ArmStats();
    local v952 = 0;
    local v953 = 0;
    local v954 = {};

    for i in SampleBanks.LayerFiles do
        if u127[i] then
            v952 = v952 + 1;
            local v955 = u127[i];
            local v956;

            if v955 == nil then
                v956 = false;
            else
                v956 = false;
                local Asset = v955.Asset;
                local v957 = u14[i];

                if not v957 then
                    local v958 = SampleBanks.Files[i] or SampleBanks.LayerFiles[i];

                    if v958.Cloud == "" then
                        v957 = v958.Local;
                    else
                        v957 = v958.Cloud;
                    end;

                    u14[i] = v957;
                end;

                if Asset == v957 then
                    v956 = v955.IsReady == true;
                end;
            end;

            if v956 then
                v953 = v953 + 1;
            end;
        end;
    end;

    for i, v in u133 do
        v954[i] = v;
    end;

    local v959 = {
        Set = SampleBanks.Set,
        Use = v954,
        Files = string.format("%d of %d ready", v953, v952)
    };
    v959.Shed = u89.M and u89.M.Shed;
    v947.Layers = v959;
    v947.City = u1.DevCity();
    v947.Walls = u1.DevWalls();
    v947.Mix = u1.MixHealth();
    local v960;

    if HeldVoices.On then
        v960 = HeldVoices.Stats();
    else
        v960 = nil;
    end;

    v947.Held = v960;

    return v947;
end;

function u1.MixHealth() -- Line: 4036
    -- upvalues: u276 (copy), u291 (copy), u78 (ref), u79 (ref), u94 (ref), u96 (copy), u80 (ref), Phone (copy), u16 (ref), probeStats (copy), u1 (copy), u2 (copy), u89 (copy)
    local Trial = u276.Trial;
    local v961 = {
        Level = u291.Level,
        Floor = u291.Floor,
        Reason = u291.Reason,
        Sim = u291.Sim,
        Busy = u276.Busy,
        Lost = u276.Lost,
        Gaps = u276.Gaps,
        Thinned = u276.Thinned,
        Cut = u276.Cut,
        Peak = u276.Peak,
        Active = u276.Active,
        InUse = u276.InUse,
        Changes = u276.Changes,
        CamJumps = u276.CamJumps
    };
    local v962;

    if u276.Typical then
        v962 = math.floor(u276.Typical * 10 + 0.5) / 10;
    else
        v962 = nil;
    end;

    v961.TypicalDb = v962;
    v961.Cold = u78;
    v961.Reused = u79;
    v961.InPlace = u94;
    v961.Late = u276.Late;
    v961.Undone = u276.Undone;
    v961.Clean = u276.Clean;
    v961.Frozen = u96.Starts;
    v961.FrozenLate = u96.Late;
    v961.Yield = u291.Yield;
    v961.Asides = u291.Asides;
    v961.WarmBand = u80 and not u96.NoBand;
    local v963;

    if Trial then
        v963 = string.format("%s from %d, %d/%d windows", Trial.Reason, Trial.From, Trial.Windows, Phone.Trial);
    else
        v963 = nil;
    end;

    v961.Trial = v963;
    local v964;

    if u16 < (u276.Block.gaps or (-1 / 0)) then
        v964 = math.floor(u276.Block.gaps - u16);
    else
        v964 = nil;
    end;

    v961.BlockGaps = v964;
    local v965;

    if u16 < (u276.Block.slow or (-1 / 0)) then
        v965 = math.floor(u276.Block.slow - u16);
    else
        v965 = nil;
    end;

    v961.BlockSlow = v965;
    v961.Probe = probeStats();
    v961.Lean = u1.Lean.Stats();
    v961.Silent = u2.Log.Stats();
    v961.Sound = u89.Log.Stats();
    v961.Static = u89.Soft.Stats();
    v961.Exact = u96.Exact;

    return v961;
end;

function u1.DeviceTag() -- Line: 4056
    -- upvalues: u226 (ref), GuiService (copy)
    if u226 == nil then
        return "?";
    end;

    if not u226 then
        return "pc";
    end;

    local success, result = pcall(function() -- Line: 18
        -- upvalues: GuiService (ref)
        return GuiService:IsTenFootInterface();
    end);

    if success then
        success = result == true;
    end;

    return success and "console" or "phone";
end;

function u1.DevPhoneMix(p966) -- Line: 4076
    -- upvalues: RunService (copy), u276 (copy), u78 (ref), u79 (ref), u94 (ref), u96 (copy), u89 (copy), u291 (copy), u1 (copy), u273 (copy), HeldVoices (copy), u80 (ref), u87 (ref), u95 (ref), u88 (ref), u82 (copy), Probe (copy), Armed (copy), Phone (copy), setMixLevel (copy), u16 (ref)
    if not RunService:IsStudio() then
        return nil;
    end;

    local v967 = type(p966) ~= "table" and {} or p966;

    if v967.Reset then
        for _, v in { "Busy", "Lost", "Gaps", "Thinned", "Cut", "Peak", "Changes", "Clean", "WinT", "WinBusy", "WinLost", "Late", "Undone" } do
            u276[v] = 0;
        end;

        u276.Trial = nil;
        table.clear(u276.Block);
        table.clear(u276.Blocks);
        u78 = 0;
        u79 = 0;
        u94 = 0;
        u96.Starts = 0;
        u96.Late = 0;
        u96.Exact = 0;
        u89.Dropped = 0;
        u291.Yield = 0;

        for i in u1.Lean.Count do
            u1.Lean.Count[i] = 0;
        end;

        table.clear(u273.List);
        u273.Need = nil;
        u273.Count = 0;
        u273.Heard = 0;
        u273.Lost = 0;
        u273.SimLate = 0;

        for _, v in u273.Kinds do
            table.clear(v.List);
            v.N = 0;
            v.Lost = 0;
            v.DeepN = 0;
            v.DeepMax = nil;
        end;
    end;

    if v967.NoWarmBand ~= nil then
        u96.NoBand = v967.NoWarmBand == true;
    end;

    if v967.NoHeld ~= nil then
        HeldVoices.On = u80 and v967.NoHeld ~= true;
    end;

    for _, v in { "GateCommit", "GateLead" } do
        if v967[v] ~= nil then
            u96[v] = v967[v];
        end;
    end;

    u89.Soft.Dev(v967);

    if v967.NoLean ~= nil then
        u1.Lean.SetOn(u80 and v967.NoLean ~= true);
    end;

    if type(v967.Limit) == "number" and u1.Lean.On then
        u1.Lean.Voices.Set((math.floor(v967.Limit)));
    end;

    if v967.Test ~= nil then
        u1.Lean.SetTestDev(v967.Test);
    end;

    if v967.SimSlow ~= nil then
        local v968;

        if type(v967.SimSlow) == "number" then
            v968 = v967.SimSlow;
        else
            v968 = nil;
        end;

        u273.SimSlow = v968;
    end;

    if v967.SimLoad ~= nil then
        local v969;

        if type(v967.SimLoad) == "number" and v967.SimLoad > 0 then
            v969 = v967.SimLoad;
        else
            v969 = nil;
        end;

        u87 = v969;
    end;

    if v967.NoInPlace ~= nil then
        u95 = v967.NoInPlace == true;
    end;

    if v967.NoReuse ~= nil then
        u88 = v967.NoReuse == true;

        if u88 then
            for _, v in u82 do
                for _, v2 in v do
                    v2:Destroy();
                end;

                table.clear(v);
            end;
        end;
    end;

    if v967.Probe == false then
        u273.Off = true;

        if u273.Cur then
            u273.Cur.Player:Destroy();
            u273.Cur = nil;
        end;

        if u273.Keep then
            u273.Keep.Player:Destroy();
            u273.Keep = nil;
        end;
    elseif v967.Probe == true then
        u273.Off = false;
    end;

    if type(v967.Lead) == "number" then
        u273.Lead = math.clamp(v967.Lead, Probe.Min, Probe.Max);
    end;

    if type(v967.Skip) == "string" then
        local v970;

        if v967.Skip == "off" then
            v970 = nil;
        else
            v970 = v967.Skip;
        end;

        Armed.Skip = v970;
    end;

    if v967.Sim ~= nil then
        local v971;

        if type(v967.Sim) == "number" then
            v971 = v967.Sim;
        else
            v971 = nil;
        end;

        u291.Sim = v971;
        u291.SimUntil = (-1 / 0);
    end;

    if type(v967.Floor) == "number" then
        local math_floor_ret = math.floor(v967.Floor);
        u291.Floor = math.clamp(math_floor_ret, 0, #Phone.Levels);
    end;

    if type(v967.Level) == "number" then
        u291.Level = -1;
        setMixLevel(math.floor(v967.Level), "dev");
    end;

    if type(v967.Unload) == "number" then
        for i = 1, math.min(v967.Unload, #HeldVoices.All) do
            local v972 = HeldVoices.All[i];
            local v973;

            if v972.BusyUntil <= u16 and not (v972.Pending or v972.Arm) then
                v972.Player.Asset = "";
                v973 = i;
            else
                v973 = i;
            end;
        end;
    end;

    local v974 = u1.MixHealth();
    local v975;

    if HeldVoices.On then
        v975 = HeldVoices.Stats();
    else
        v975 = nil;
    end;

    v974.Held = v975;
    v974.Dropped = u89.Dropped;

    return v974;
end;

local u976 = require(script.Parent:WaitForChild("Ambience")).new({
    NewVoice = newVoice,
    Claim = claim,
    PlaceAt = placeAt,
    Keep = keep,
    Fader = fader,
    Wire = wire,
    HitIndex = u24,
    Buses = u21,

    Root = function() -- Line: 4197, Name: Root
        -- upvalues: u15 (ref)
        return u15;
    end,

    Listener = function() -- Line: 4200, Name: Listener
        -- upvalues: u12 (ref)
        return u12;
    end
});

function u1.DevCity() -- Line: 4206
    -- upvalues: u976 (copy)
    return u976.Dev();
end;

function u1.DevCar() -- Line: 4211
    -- upvalues: u976 (copy)
    u976.Car();
end;

local function shapeVoice(p977) -- Line: 4217
    -- upvalues: u16 (ref), u510 (copy)
    local Env = p977.Env;
    local v978;

    if Env then
        local v979 = u16 - p977.StartAt;
        v978 = math.clamp(v979 / Env.Attack, 0.2, 1) * (1 + Env.Swell * math.clamp(v979 / Env.SwellTime, 0, 1));
    else
        v978 = 1;
    end;

    local Expr = p977.Expr;
    local v980 = Env ~= nil;

    if Expr then
        local v981, v982 = u510.Mod.At(Expr.Plan, u16 - Expr.At, Expr.J);

        if v981 ~= Expr.Semis then
            Expr.Semis = v981;
            p977.Player.PlaybackSpeed = p977.SpeedBase * 2 ^ (v981 / 12);
        end;

        if v982 then
            v978 = v978 * v982;
            v980 = true;
        end;
    end;

    if v980 then
        p977.Shape = v978;

        if not p977.Releasing then
            local v983 = p977.Base * (p977.Gain or 1) * v978;

            if p977.Warm or p977.OpenAt then
                p977.WarmVol = v983;

                return;
            end;

            (p977.Gate or p977.Player).Volume = v983;
        end;
    end;
end;

local function inZone(p984, p985, p986) -- Line: 4246
    local Lo = p984.Lo;
    local Hi = p984.Hi;
    local v987;

    if p985.X >= Lo.X - p986 and (p985.X <= Hi.X + p986 and (p985.Y >= Lo.Y - p986 and (p985.Y <= Hi.Y + p986 and p985.Z >= Lo.Z - p986))) then
        v987 = p985.Z <= Hi.Z + p986;
    else
        v987 = false;
    end;

    return v987;
end;

local function updateWalls(p988, p989) -- Line: 4252
    -- upvalues: u55 (copy), u56 (copy), inZone (copy)
    local Outside = u55.Outside;

    if u56.Zone ~= u55.Outside and inZone(u56.Zone, p989, u55.Grow) then
        Outside = u56.Zone;
    end;

    for _, v in u55.Zones do
        if v == Outside then
            break;
        end;

        if inZone(v, p989, 0) then
            Outside = v;
            break;
        end;
    end;

    u56.Zone = Outside;
    local v990 = 1 - math.exp(-p988 / u55.Smooth);
    local v991 = u56.Gain + (Outside.Gain - u56.Gain) * v990;
    local v992 = u56.LogF + (math.log(Outside.Cutoff) - u56.LogF) * v990;

    if math.abs(Outside.Gain - v991) < 0.001 then
        v991 = Outside.Gain;
    end;

    local v993 = math.log(Outside.Cutoff) - v992;

    if math.abs(v993) < 0.005 then
        v992 = math.log(Outside.Cutoff);
    end;

    u56.LogF = v992;

    if math.abs(v991 - u56.Gain) > 0.0001 or u56.Fader.Volume ~= v991 then
        u56.Gain = v991;
        u56.Fader.Volume = v991;
        u56.CrowdFader.Volume = v991;
    end;

    if u56.FilterOk then
        local math_exp_ret = math.exp(v992);
        local u994 = u55.Open * 0.98 <= math_exp_ret;

        if u994 ~= u56.Bypassed then
            u56.Bypassed = u994;
            pcall(function() -- Line: 4287
                -- upvalues: u56 (ref), u994 (copy)
                u56.Filter.Bypass = u994;
                u56.CrowdFilter.Bypass = u994;
            end);
        end;

        if not u994 and math.abs(math_exp_ret - u56.Freq) > u56.Freq * 0.01 then
            u56.Freq = math_exp_ret;
            u56.Filter.Frequency = math_exp_ret;
            u56.CrowdFilter.Frequency = math_exp_ret;
        end;
    end;
end;

function u1.ZoneAt(p995) -- Line: 4301
    -- upvalues: u55 (copy), inZone (copy)
    if typeof(p995) ~= "Vector3" then
        return nil;
    end;

    for _, v in u55.Zones do
        if inZone(v, p995, 0) then
            return v.Name;
        end;
    end;

    return u55.Outside.Name;
end;

function u1.DevWalls() -- Line: 4314
    -- upvalues: u56 (copy)
    local v996 = {
        Zone = u56.Zone.Name,
        Gain = math.floor(u56.Gain * 1000 + 0.5) / 1000
    };
    local v997 = math.exp(u56.LogF) + 0.5;
    v996.Cutoff = math.floor(v997);
    v996.Bypassed = u56.Bypassed;
    v996.FilterOk = u56.FilterOk == true;
    v996.Fader = u56.Fader and math.floor(u56.Fader.Volume * 1000 + 0.5) / 1000 or nil;
    v996.Crowd = u56.CrowdFader and {
        Fader = math.floor(u56.CrowdFader.Volume * 1000 + 0.5) / 1000,
        Cutoff = math.floor(u56.CrowdFilter.Frequency + 0.5),
        Bypassed = u56.CrowdFilter.Bypass
    } or nil;

    return v996;
end;

local function stepVoice(p998) -- Line: 4326
    -- upvalues: u16 (ref), u96 (copy), u1 (copy), shapeVoice (copy), HeldVoices (copy), u89 (copy), u28 (copy)
    if p998.WarmGo and u16 >= p998.WarmGo then
        p998.WarmGo = nil;
        p998.Player:Play();
    end;

    if p998.Hold then
        if u16 - p998.StartAt > u96.HoldMax and not p998.Arm then
            u1.Cancel(p998.Handle);
        end;

        return false, nil;
    end;

    if p998.Warm and p998.StartAt then
        if (p998.Gate or (p998.Prio or 1000) >= 1000) and u16 - p998.StartAt > (p998.Gate and not u96.GateCommit and (u96.Frame > u96.GateLead and 0.016666666666666666 or 0) or 0.03) then
            local v999 = u96;
            v999.Late = v999.Late + 1;
        end;

        u96.Start(p998);
    end;

    u96.OpenUp(p998);

    if p998.Pending and (p998.StartAt and u16 >= p998.StartAt) then
        p998.Pending = false;
    end;

    local v1000 = nil;
    local v1001, v1002;

    if p998.Pending or u16 < p998.BusyUntil then
        v1001 = true;
        local v1003 = not p998.StartAt and -1 or u16 - p998.StartAt;
        v1002 = (p998.Want or (p998.Base or 0)) * (p998.Gain or 1);

        if p998.Tap and not (p998.Pending or (p998.Releasing or (v1003 < 0.12 or (v1003 > 0.8 or ((p998.Shape or 1) < 0.5 or p998.EndAt and p998.EndAt <= u16 + 0.03))))) then
            if v1002 < 0.03 then
                v1002 = v1000;
            end;
        else
            v1002 = v1000;
        end;
    else
        v1002 = v1000;
        v1001 = false;
    end;

    local Fade = p998.Fade;

    if Fade then
        if p998.Releasing then
            p998.Fade = nil;
        else
            local math_clamp_ret = math.clamp((u16 - Fade.T0) / Fade.Dur, 0, 1);
            local v1004 = Fade.From + (Fade.To - Fade.From) * math_clamp_ret;

            if math_clamp_ret >= 1 then
                p998.Fade = nil;
                v1004 = Fade.To;
            end;

            if Fade.To >= Fade.From and (p998.Gain or 0) < v1004 or Fade.To < Fade.From and v1004 < (p998.Gain or 1) then
                p998.Gain = v1004;
                local v1005 = p998.Base * v1004 * (p998.Shape or 1);

                if p998.Warm or p998.OpenAt then
                    p998.WarmVol = v1005;
                else
                    (p998.Gate or p998.Player).Volume = v1005;
                end;
            end;
        end;
    end;

    if (p998.Expr or p998.Env) and (not p998.Pending and p998.StartAt) then
        shapeVoice(p998);
    end;

    if not (p998.Releasing or p998.Pending) and (p998.EndAt and u16 >= p998.EndAt - 0.008 or p998.CutAt and (u16 >= p998.BusyUntil or p998.Player.TimePosition >= p998.CutAt)) then
        p998.Releasing = true;
        p998.ReleaseFrom = u16;
        p998.ReleaseVol = (p998.Gate or p998.Player).Volume;
    end;

    if p998.Releasing then
        local math_max_ret = math.max(0, 1 - (u16 - p998.ReleaseFrom) / (p998.ReleaseTime or 0.07));

        if math_max_ret <= 0 and (not p998.ReleaseTime or (p998.Gate or p998.Player).Volume <= 0) then
            if p998.Gate then
                HeldVoices.Park(p998, u16);
            else
                u89.Soft.Stop(p998.Player, p998.Warm or (p998.OpenAt or p998.Base == 0));
            end;

            p998.StopAt = u16;
            p998.Expr = nil;
            p998.Env = nil;
            p998.Fade = nil;
            p998.CutAt = nil;
            p998.OpenAt = nil;

            if p998.Gate then
                p998.BusyUntil = math.min(p998.BusyUntil, u16);
            end;

            p998.Releasing = false;
            p998.EndAt = nil;
            p998.Expr = nil;
            u28[p998.Handle] = nil;

            return v1001, v1002;
        end;

        local v1006 = (p998.ReleaseVol or p998.Base * (p998.Gain or 1)) * math_max_ret * math_max_ret;

        if p998.Warm or p998.OpenAt then
            p998.WarmVol = v1006;

            return v1001, v1002;
        end;

        (p998.Gate or p998.Player).Volume = v1006;
    end;

    return v1001, v1002;
end;

u1.MixTest.Step = stepVoice;

function u1.HeldText() -- Line: 4410
    -- upvalues: HeldVoices (copy), u2 (copy), u89 (copy), u291 (copy), u1 (copy)
    if not HeldVoices.On then
        return u2.Log.Text() .. "no held voices" .. u89.Log.Text() .. u89.Soft.Text();
    end;

    local v1007 = HeldVoices.Stats();

    return u2.Log.Text() .. string.format("held voices: %d of %d working (%s), %d tests failed, %d made new, %d notes found none free; %s; the band made room %d times and gives up %d voices", v1007.Ok, v1007.Voices, v1007.Files, v1007.Failed, v1007.Rebuilt, v1007.Miss, HeldVoices.AfterText(), u291.Asides, u291.Yield) .. u1.Lean.Text() .. u89.Log.Text() .. u89.Soft.Text();
end;

local u1008 = {
    T = 0,
    Band = 0,
    Frames = 0,
    FrameT = 0,
    Reported = false
};

local function healthLine(p1009) -- Line: 4426
    -- upvalues: u1008 (copy), u273 (copy), u16 (ref), probeStats (copy), u291 (copy), u276 (copy), u78 (ref), u79 (ref), u2 (copy), u1 (copy), u96 (copy), u89 (copy)
    local v1010 = u1008;
    v1010.Frames = v1010.Frames + 1;
    v1010.FrameT = v1010.FrameT + p1009;

    if not u273.Pick or u16 - u273.Pick.T > 2 then
        return;
    end;

    v1010.Band = v1010.Band + p1009;
    v1010.T = v1010.T + p1009;

    if v1010.T < 20 and (v1010.Band < 10 or v1010.Band - p1009 >= 10) then
        return;
    end;

    v1010.T = 0;
    local v1011 = probeStats();
    local v1012 = v1010.FrameT <= 0 and 0 or v1010.Frames / v1010.FrameT;
    v1010.Frames = 0;
    v1010.FrameT = 0;
    local v1013 = string.format("health: band lead %.2f s; note start delay %s ms (mid %s; %d probes, %d unheard%s); band mix level %d (%s); %d gaps, %d thinned, %d cut, %d undone; voices %d near, %d in use, peak %d; %d cold, %d reused, %d late; %d fps; your notes %d heard (%d late), %d silent, %d cold; %s; %d started frozen (%d late); start by player: %s; %d stocked players dropped (lost their sound)", v1011.Lead, tostring(v1011.NeedMs or "?"), tostring(v1011.MidMs or "?"), v1011.Probes, v1011.Lost, v1011.Off and ", probe off" or "", u291.Level, u291.Reason, u276.Gaps, u276.Thinned, u276.Cut, u276.Undone, u276.Active, u276.InUse, u276.Peak, u78, u79, u276.Late, math.floor(v1012 + 0.5), u2.Heard, u2.Late, u2.Silent, u2.Cold, u1.HeldText(), u96.Starts, u96.Late, v1011.KindsText or "?", u89.Dropped) .. u1.Lean.LogText(u2.Skipped);
    print("[JBS] audio: " .. v1013);

    if not v1010.Reported and v1010.Band >= 60 then
        v1010.Reported = true;
        u1.Report("AudioHealth", string.format("lead%.2f_need%s_L%d_gaps%d_cold%d_fps%d", v1011.Lead, tostring(v1011.NeedMs or "x"), u291.Level, u276.Gaps, u78, (math.floor(v1012 + 0.5))));
    end;
end;

local function update(p1014) -- Line: 4456
    -- upvalues: SoundService (copy), u16 (ref), u96 (copy), u510 (copy), u72 (ref), u71 (ref), stepPlayers (copy), u89 (copy), HeldVoices (copy), u291 (copy), u1 (copy), u86 (ref), startKeepAlive (copy), u12 (ref), u311 (ref), u276 (copy), Lookahead (copy), u17 (copy), stepVoice (copy), u706 (copy), u18 (copy), healthStep (copy), ownStep (copy), u2 (copy), probeStep (copy), u273 (copy), healthLine (copy), u56 (copy), updateWalls (copy), u976 (copy)
    local success, result = pcall(SoundService.GetMixerTime, SoundService);

    if success and (type(result) == "number" and (result == result and (math.abs(result) < 1000000000000 and result ~= 0))) then
        u16 = result;
        u96.ReadAt = os.clock();
    end;

    local v1015 = u510;
    v1015.Dt = v1015.Dt + ((p1014 or 0.016666666666666666) - u510.Dt) * 0.05;
    u96.Frame = u510.Dt;
    u72 = u72 - p1014;

    if u72 <= 0 then
        u72 = 1;
        u71 = SoundService:GetAttribute("JBS_QATrace") == true;
    end;

    debug.profilebegin("JBS AudioPlayers");
    local success2, result2 = pcall(stepPlayers);
    debug.profileend();

    if not success2 then
        warn("[JBS] voice players step failed:", result2);
    end;

    pcall(u89.Log.Step);

    if HeldVoices.On then
        debug.profilebegin("JBS AudioHeldVoices");
        local success3, result3 = pcall(HeldVoices.Step, u16);

        if success3 then
            success3, result3 = pcall(u291.MakeRoom);
        end;

        debug.profileend();

        if not success3 then
            HeldVoices.On = false;
            warn("[JBS] held voices step failed:", result3);
        end;
    end;

    pcall(u1.Lean.Step);
    u86 = u86 - p1014;

    if u86 <= 0 then
        u86 = 1;
        pcall(startKeepAlive);
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        u12.WorldCFrame = workspace_CurrentCamera.CFrame;
        local Position = workspace_CurrentCamera.CFrame.Position;

        if u311 and (Position - u311).Magnitude > 6 then
            u276.QuietUntil = u16 + 1;
            local v1016 = u276;
            v1016.CamJumps = v1016.CamJumps + 1;
        end;

        u311 = Position;
    end;

    local v1017 = u16 + Lookahead;
    local v1018 = 0;
    local v1019 = 0;
    local v1020 = 0;
    local v1021 = 0;

    for _, v in u17 do
        for _, v2 in v do
            if not v2.Arm then
                local v1022, v1023 = stepVoice(v2);

                if v1022 and not v2.Gate then
                    v1018 = v1018 + 1;

                    if not v2.Pending or (v2.StartAt or (-1 / 0)) <= v1017 then
                        v1021 = v1021 + 1;
                    end;
                end;

                if v1023 then
                    v1019 = v1019 + 1;
                    v1020 = v1020 + v1023 * v1023;
                end;
            end;
        end;
    end;

    if next(u706.Redo) then
        u706.step();
    end;

    for _, v in u706.Pools do
        for _, v2 in v do
            if not (v2.Arm or (v2.Gate or not stepVoice(v2))) then
                v1021 = v1021 + 1;
            end;
        end;
    end;

    for _, v in u18 do
        if v.Pending and (v.StartAt and u16 >= v.StartAt) then
            v.Pending = false;
        end;
    end;

    u276.InUse = v1018;
    healthStep(p1014 or 0.016666666666666666, v1019, v1021, v1020);
    local success3, result3 = pcall(ownStep);

    if not success3 then
        u2.Tap = nil;
        warn("[JBS] audio own-note check stopped:", result3);
    end;

    local success4, result4 = pcall(probeStep);

    if not success4 then
        u273.Off = true;
        warn("[JBS] audio start-delay probe stopped:", result4);
    end;

    pcall(healthLine, p1014 or 0.016666666666666666);

    if u56.Fader and workspace_CurrentCamera then
        local success5, result5 = pcall(updateWalls, p1014 or 0.016666666666666666, workspace_CurrentCamera.CFrame.Position);

        if not success5 then
            u56.Fader.Volume = 1;
            pcall(function() -- Line: 4560
                -- upvalues: u56 (ref)
                u56.Filter.Bypass = true;
            end);
            pcall(function() -- Line: 4563
                -- upvalues: u56 (ref)
                u56.CrowdFader.Volume = 1;
                u56.CrowdFilter.Bypass = true;
            end);
            u56.Fader = nil;
            warn("[JBS] band walls stopped:", result5);
        end;
    end;

    if workspace_CurrentCamera then
        u976.Update(p1014 or 0.016666666666666666, workspace_CurrentCamera.CFrame.Position);
    end;
end;

local u1024 = {};
local u1025 = false;
local u1026 = nil;

local function getActions() -- Line: 4584
    -- upvalues: u1026 (ref)
    if u1026 == nil then
        local success, result = pcall(function() -- Line: 4586
            return require(script.Parent.Parent.Core.Actions);
        end);

        if not success then
            result = false;
        end;

        u1026 = result;
    end;

    return u1026 or nil;
end;

function u1.Report(p1027, p1028) -- Line: 4594
    -- upvalues: u1024 (copy), u1025 (ref), u1026 (ref)
    if type(p1028) == "string" and #p1028 > 120 then
        p1028 = string.sub(p1028, 1, 120);
    end;

    table.insert(u1024, {
        kind = p1027,
        detail = p1028
    });

    if u1025 or #u1024 > 20 then
        return;
    end;

    u1025 = true;
    task.spawn(function() -- Line: 4603
        -- upvalues: u1026 (ref), u1024 (ref), u1025 (ref)
        if u1026 == nil then
            local success, result = pcall(function() -- Line: 4586
                return require(script.Parent.Parent.Core.Actions);
            end);

            if not success then
                result = false;
            end;

            u1026 = result;
        end;

        local v1029 = u1026 or nil;

        while #u1024 > 0 do
            local table_remove_ret = table.remove(u1024, 1);

            if v1029 then
                pcall(v1029.Call, "Report", table_remove_ret);
            end;
        end;

        u1025 = false;
    end);
end;

local function setStatus(p1030, p1031, p1032) -- Line: 4615
    -- upvalues: u1 (copy)
    u1.Status = {
        State = p1030,
        Failed = p1031 or {},
        Seconds = p1032 or 0
    };
    u1.StatusChanged:Fire(u1.Status);
end;

local function reportPlatform() -- Line: 4620
    -- upvalues: UserInputService (copy), GuiService (copy), u1 (copy)
    local u1033 = "?";
    pcall(function() -- Line: 4622
        -- upvalues: u1033 (ref)
        u1033 = require(script.Parent.Parent.Gameplay.Input).DeviceKind();
    end);
    local v1034 = UserInputService.TouchEnabled and "T" or "";
    local v1035 = UserInputService.GamepadEnabled and "G" or "";
    local success, result = pcall(function() -- Line: 18
        -- upvalues: GuiService (ref)
        return GuiService:IsTenFootInterface();
    end);

    if success then
        success = result == true;
    end;

    local v1036 = v1034 .. v1035 .. (success and "C" or "") .. (UserInputService.KeyboardEnabled and "K" or "") .. (UserInputService.MouseEnabled and "M" or "");
    local u1037 = "";
    pcall(function() -- Line: 4630
        -- upvalues: u1037 (ref), UserInputService (ref)
        u1037 = UserInputService.PreferredInput.Name;
    end);
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v1038;

    if workspace_CurrentCamera then
        v1038 = workspace_CurrentCamera.ViewportSize;
    else
        v1038 = Vector2.zero;
    end;

    u1.Report("Platform", string.format("%s|%s|%s|%dx%d", tostring(u1033), v1036, u1037, math.floor(v1038.X), (math.floor(v1038.Y))));
end;

function u22.Start(p1039) -- Line: 4639
    -- upvalues: u22 (copy), u127 (copy), u14 (copy), SampleBanks (copy), makePlayer (copy)
    u22.Open[p1039] = true;
    local v1040 = u127[p1039];

    if v1040 then
        local v1041 = u14[p1039];

        if not v1041 then
            local v1042 = SampleBanks.Files[p1039] or SampleBanks.LayerFiles[p1039];

            if v1042.Cloud == "" then
                v1041 = v1042.Local;
            else
                v1041 = v1042.Cloud;
            end;

            u14[p1039] = v1041;
        end;

        v1040.Asset = v1041;

        return;
    end;

    local v1043 = makePlayer(p1039);
    v1043.Name = "Loader";
    u127[p1039] = v1043;
end;

function u22.Failed(u1044) -- Line: 4652
    -- upvalues: ContentProvider (copy), u14 (copy), SampleBanks (copy)
    local success, result = pcall(function() -- Line: 4653
        -- upvalues: ContentProvider (ref), u1044 (copy), u14 (ref), SampleBanks (ref)
        local v1045 = u1044;
        local v1046 = u14[v1045];

        if not v1046 then
            local v1047 = SampleBanks.Files[v1045] or SampleBanks.LayerFiles[v1045];

            if v1047.Cloud == "" then
                v1046 = v1047.Local;
            else
                v1046 = v1047.Cloud;
            end;

            u14[v1045] = v1046;
        end;

        return ContentProvider:GetAssetFetchStatus(v1046);
    end);

    if success then
        if typeof(result) == "EnumItem" then
            success = result.Name == "Failure" and true or result.Name == "TimedOut";
        else
            success = false;
        end;
    end;

    return success;
end;

function u22.Reload(u1048) -- Line: 4661
    -- upvalues: u14 (copy), SampleBanks (copy), RunService (copy), u127 (copy)
    local v1049 = SampleBanks.Files[u1048] or SampleBanks.LayerFiles[u1048];
    local v1050;

    if v1049.Cloud == "" or (u14[u1048] ~= v1049.Cloud or not RunService:IsStudio()) then
        v1050 = u14[u1048];

        if not v1050 then
            local v1051 = SampleBanks.Files[u1048] or SampleBanks.LayerFiles[u1048];

            if v1051.Cloud == "" then
                v1050 = v1051.Local;
            else
                v1050 = v1051.Cloud;
            end;

            u14[u1048] = v1050;
        end;
    else
        v1050 = v1049.Local;
    end;

    u14[u1048] = v1050;
    local u1052 = u127[u1048];
    u1052.Asset = "";
    task.delay(0.1, function() -- Line: 4665
        -- upvalues: u1052 (copy), u1048 (copy), u14 (ref), SampleBanks (ref)
        local v1053 = u1048;
        local v1054 = u14[v1053];

        if not v1054 then
            local v1055 = SampleBanks.Files[v1053] or SampleBanks.LayerFiles[v1053];

            if v1055.Cloud == "" then
                v1054 = v1055.Local;
            else
                v1054 = v1055.Cloud;
            end;

            u14[v1053] = v1054;
        end;

        u1052.Asset = v1054;
    end);
end;

function u22.Came(p1056) -- Line: 4670
    -- upvalues: u22 (copy), u127 (copy), u89 (copy), u1 (copy), u10 (copy), u17 (copy), u14 (copy), SampleBanks (copy), u18 (copy)
    u22.ReadyAt[p1056] = os.clock();

    if u127[p1056] then
        u89.Seen[u127[p1056]] = true;
    end;

    u1.Ready = true;

    for i, v in u10 do
        for _, v2 in v == p1056 and (u17[i] or {}) or {} do
            if not v2.Used and v2.Player.Asset == "" then
                local Player = v2.Player;
                local v1057 = u14[p1056];

                if not v1057 then
                    local v1058 = SampleBanks.Files[p1056] or SampleBanks.LayerFiles[p1056];

                    if v1058.Cloud == "" then
                        v1057 = v1058.Local;
                    else
                        v1057 = v1058.Cloud;
                    end;

                    u14[p1056] = v1057;
                end;

                Player.Asset = v1057;
            end;
        end;
    end;

    for _, v in u18 do
        if v.File == p1056 and (not v.Used and v.Player.Asset == "") then
            local Player = v.Player;
            local v1059 = u14[p1056];

            if not v1059 then
                local v1060 = SampleBanks.Files[p1056] or SampleBanks.LayerFiles[p1056];

                if v1060.Cloud == "" then
                    v1059 = v1060.Local;
                else
                    v1059 = v1060.Cloud;
                end;

                u14[p1056] = v1059;
            end;

            Player.Asset = v1059;
        end;
    end;
end;

function u1.Want(p1061) -- Line: 4692
    -- upvalues: u22 (copy)
    u22.Wanted = p1061;
    u22.WantedAt = u22.WantedAt or os.clock();

    if u22.Queue then
        u22.Queue:Want(p1061);
    end;
end;

function u1.SongIn() -- Line: 4701
    -- upvalues: u1 (copy), u22 (copy)
    local State = u1.Status.State;

    if State == "Ready" or State == "Partial" then
        return true;
    end;

    local v1062;

    if u22.Queue == nil or #u22.Wanted <= 0 then
        v1062 = false;
    else
        v1062 = u22.Queue:WantDone();
    end;

    return v1062;
end;

function u1.FilesIn(p1063) -- Line: 4710
    -- upvalues: u22 (copy)
    local Queue = u22.Queue;

    if not Queue then
        return false;
    end;

    if Queue:AllSettled(p1063) then
        return true;
    end;

    for i = #p1063, 1, -1 do
        Queue:Bump(p1063[i]);
        local _ = i;
    end;

    return false;
end;

function u22.ServerList() -- Line: 4725
    -- upvalues: SampleBanks (copy)
    local FirstSounds = game:GetService("ReplicatedFirst"):FindFirstChild("FirstSounds");

    if FirstSounds then
        FirstSounds = FirstSounds:GetAttribute("Sounds");
    end;

    if type(FirstSounds) ~= "string" then
        return {};
    end;

    local v1064 = {};

    for i, v in SampleBanks.Files do
        v1064[string.match(v.Cloud or "", "%d+") or ""] = i;
    end;

    local v1065 = {};

    for i in string.gmatch(FirstSounds, "%d+") do
        table.insert(v1065, v1064[i]);
    end;

    return v1065;
end;

function u22.Run() -- Line: 4742
    -- upvalues: u22 (copy), SampleBanks (copy), u17 (copy), u26 (copy), SoundQueue (copy), fileReady (copy), u15 (ref), SfxBoard (copy), u1 (copy), setStatus (copy), u976 (copy), reportPlatform (copy)
    local os_clock_ret = os.clock();
    u22.T0 = os_clock_ret;
    local v1066 = {};
    local v1067 = {};

    for i, v in SampleBanks.Files do
        table.insert(v1066, i);

        if u17[v.Bank] and not u26[v.Bank] then
            table.insert(v1067, i);
        end;
    end;

    local File = SampleBanks.Instruments.UI.File;
    table.sort(v1066, function(p1068, p1069) -- Line: 4753
        -- upvalues: File (copy)
        if p1068 == File == (p1069 == File) then
            return p1068 < p1069;
        end;

        return p1068 == File;
    end);
    local v1070 = SoundQueue.new({
        First = 18,
        Retry = 12,
        Base = v1066,
        Later = u22.Layers(),
        Open = u22.Start,
        Ready = fileReady,
        Failed = u22.Failed,
        Reload = u22.Reload,
        OnReady = u22.Came
    });
    u22.Queue = v1070;

    if #u22.Wanted == 0 then
        u22.Wanted = u22.ServerList();
    end;

    v1070:Want(u22.Wanted);
    u15:SetAttribute("Loading", true);

    local function since() -- Line: 4769
        -- upvalues: os_clock_ret (copy)
        local v1071 = (os.clock() - os_clock_ret) * 10 + 0.5;

        return math.floor(v1071) / 10;
    end;

    local function noCloud(p1072) -- Line: 4772
        -- upvalues: SampleBanks (ref)
        for _, v in p1072 do
            if SampleBanks.Files[v].Cloud == "" then
                return "|nocloud";
            end;
        end;

        return "";
    end;

    if #u22.Wanted == 0 then
        local v1073 = { SampleBanks.Instruments.Drums.File };

        for _, v in { "UprightBass", "Piano", "JazzGuitar" } do
            local v1074 = SampleBanks.Instruments[v];

            for _, v2 in v1074.Slots or {} do
                local v1075 = v2.File or v1074.File;

                if not table.find(v1073, v1075) then
                    table.insert(v1073, v1075);
                end;
            end;
        end;

        v1070:Want(v1073);
    end;

    local v1076 = os_clock_ret + 1.5;
    local v1077 = false;
    local v1078 = nil;

    while true do
        if #u22.Wanted > 0 or (v1076 < os.clock() or not v1070:WantDone()) then
            v1070:Step(os.clock());
        end;

        if not (v1077 or (#u22.Wanted <= 0 or not v1070:WantDone())) then
            local v1079 = (os.clock() - os_clock_ret) * 10 + 0.5;
            u22.SongSeconds = math.floor(v1079) / 10;
            print(string.format("[JBS] audio: the first song\'s sounds are in after %.1f s (%d files)", u22.SongSeconds, #u22.Wanted));
            SfxBoard.Preload();
            v1077 = true;
        end;

        if u1.Status.State == "Loading" and next(v1070.RetryAt) then
            local v1080 = v1070:Missing(v1067);
            local v1081 = (os.clock() - os_clock_ret) * 10 + 0.5;
            setStatus("Retrying", v1080, math.floor(v1081) / 10);
        end;

        local v1082;

        if v1070:AllSettled(v1067) then
            local v1083 = v1070:Missing(v1067);
            v1082 = #v1083 == 0 and "Ready" or "Partial";

            if v1082 == v1078 then
                v1082 = v1078;
            else
                local v1084 = (os.clock() - os_clock_ret) * 10 + 0.5;
                local v1085 = math.floor(v1084) / 10;

                if v1078 == nil then
                    u976.Start();
                    SfxBoard.Preload();

                    if v1085 > 10 then
                        u1.Report("AudioLoadSlow", v1085);
                    end;

                    reportPlatform();
                elseif v1082 == "Ready" then
                    u976.Restart();
                end;

                u1.Ready = true;
                setStatus(v1082, v1083, v1085);

                if v1082 == "Ready" then
                    u1.Report("AudioReady", v1085);
                else
                    local Report = u1.Report;
                    local table_concat_ret = table.concat(v1083, ",");
                    local v1086 = "";

                    for _, v in v1083 do
                        if SampleBanks.Files[v].Cloud == "" then
                            v1086 = "|nocloud";
                            break;
                        end;
                    end;

                    Report("AudioLoadFailed", table_concat_ret .. v1086);
                end;
            end;

            if v1082 == "Ready" and (v1070:AllSettled(v1070.O.Base) and (v1070:AllSettled(v1070.O.Later) and #v1070:Missing(v1070.O.Base) == 0)) then
                break;
            end;
        else
            v1082 = v1078;
        end;

        if os.clock() - os_clock_ret > 240 then
            break;
        end;

        task.wait(v1082 == "Ready" and 0.25 or 0.05);
        v1078 = v1082;
    end;

    local v1087 = (os.clock() - os_clock_ret) * 10 + 0.5;
    u22.Done = math.floor(v1087) / 10;
end;

function u1.DevLoading() -- Line: 4846
    -- upvalues: u22 (copy), u1 (copy)
    local v1088 = 0;
    local v1089 = {};
    local v1090 = {};

    for i, v in u22.ReadyAt do
        v1088 = v1088 + 1;
        table.insert(v1089, { i, v });
    end;

    table.sort(v1089, function(p1091, p1092) -- Line: 4852
        return p1091[2] < p1092[2];
    end);

    for i, v in v1089 do
        v1089[i] = string.format("%s %.2f-%.2f", v[1], (u22.Queue.OpenAt[v[1]] or 0) - (u22.T0 or 0), v[2] - (u22.T0 or 0));
    end;

    for i, v in not u22.Queue and {} or u22.Queue.State do
        if v ~= "Ready" then
            table.insert(v1090, i .. ":" .. v);
        end;
    end;

    return {
        Ready = v1088,
        Open = table.concat(v1090, " "),
        Wanted = table.concat(u22.Wanted, " "),
        Order = table.concat(v1089, ", "),
        Skipped = u22.Skipped,
        SongSeconds = u22.SongSeconds,
        Done = u22.Done,
        State = u1.Status.State
    };
end;

function u1.Start() -- Line: 4867
    -- upvalues: SoundService (copy), buildGraph (copy), u89 (copy), u15 (ref), buildEmitters (copy), buildPools (copy), u21 (copy), u85 (copy), u84 (ref), u25 (copy), GuiService (copy), u226 (ref), UserInputService (copy), u80 (ref), u202 (ref), u1 (copy), u28 (copy), u22 (copy), SampleBanks (copy), u127 (copy), u14 (copy), HeldVoices (copy), wire (copy), keep (copy), assetOf (copy), u17 (copy), setVol (copy), u706 (copy), u18 (copy), u81 (copy), u82 (copy), u83 (copy), u96 (copy), Phone (copy), u291 (copy), u16 (ref), u276 (copy), u273 (copy), u2 (copy), setMixLevel (copy), Probe (copy), SfxBoard (copy), u976 (copy), RunService (copy), update (copy), setStatus (copy)
    pcall(function() -- Line: 4868
        -- upvalues: SoundService (ref)
        SoundService.DefaultListenerLocation = Enum.ListenerLocation.None;
    end);
    buildGraph();
    u89.Log.Attach(u15, -1);
    buildEmitters();
    buildPools();

    for _, v in { "Mine", "Band", "UI", "Ambience" } do
        local v1093 = u21[v];

        if v1093 then
            if not u85[v1093] then
                local v1094;

                if u84 then
                    local v1095 = u84;
                    v1094 = Instance.new("Wire");
                    v1094.Name = "KeepAlive";
                    v1094.SourceInstance = v1095;
                    v1094.TargetInstance = v1093;
                    v1094.Parent = v1095;
                else
                    v1094 = true;
                end;

                u85[v1093] = v1094;
            end;
        end;
    end;

    for _, v in u25 do
        if v then
            if not u85[v] then
                local v1096;

                if u84 then
                    local v1097 = u84;
                    v1096 = Instance.new("Wire");
                    v1096.Name = "KeepAlive";
                    v1096.SourceInstance = v1097;
                    v1096.TargetInstance = v;
                    v1096.Parent = v1097;
                else
                    v1096 = true;
                end;

                u85[v] = v1096;
            end;
        end;
    end;

    local success, result = pcall(function() -- Line: 18
        -- upvalues: GuiService (ref)
        return GuiService:IsTenFootInterface();
    end);

    if success then
        success = result == true;
    end;

    local v1098;

    if UserInputService.TouchEnabled then
        v1098 = not (UserInputService.KeyboardEnabled and UserInputService.MouseEnabled) or success;
    else
        v1098 = success;
    end;

    u226 = v1098;
    u80 = u226 == true;
    u89.Soft.Setup(u80, function() -- Line: 4890
        -- upvalues: u202 (ref), u84 (ref)
        local v1099;

        if u84 == nil then
            v1099 = false;
        else
            v1099 = u84.IsPlaying;
        end;

        return u202, v1099;
    end);
    u1.Drums.Setup(u226, u28, u1.Release, function(p1100) -- Line: 4894
        -- upvalues: u22 (ref), SampleBanks (ref), u127 (ref), u14 (ref)
        local v1101 = u22.ReadyAt[p1100];
        local v1102;

        if SampleBanks.LayerFiles[p1100] then
            if SampleBanks.LayerFiles[p1100] == nil then
                v1102 = false;
            else
                local v1103 = u127[p1100];

                if v1103 == nil then
                    v1102 = false;
                else
                    v1102 = false;
                    local Asset = v1103.Asset;
                    local v1104 = u14[p1100];

                    if not v1104 then
                        local v1105 = SampleBanks.Files[p1100] or SampleBanks.LayerFiles[p1100];

                        if v1105.Cloud == "" then
                            v1104 = v1105.Local;
                        else
                            v1104 = v1105.Cloud;
                        end;

                        u14[p1100] = v1104;
                    end;

                    if Asset == v1104 then
                        return v1103.IsReady == true;
                    end;
                end;
            end;
        elseif v1101 == nil then
            v1102 = false;
        else
            v1102 = os.clock() - v1101 >= 0.15;
        end;

        return v1102;
    end, function(p1106) -- Line: 4897
        -- upvalues: u22 (ref)
        if u22.Queue then
            u22.Queue:Bump(p1106);
        end;
    end);

    if u80 then
        HeldVoices.Setup({
            Root = u15,
            Wire = wire,
            Keep = keep,
            Unkeep = u89.Unkeep,
            Asset = assetOf,
            Dest = u21.Mine,

            Has = function(p1107) -- Line: 4905, Name: Has
                -- upvalues: u22 (ref)
                return u22.ReadyAt[p1107] ~= nil;
            end,

            Bank = function(p1108) -- Line: 4908, Name: Bank
                -- upvalues: SampleBanks (ref)
                return (SampleBanks.Files[p1108] or SampleBanks.LayerFiles[p1108]).Bank;
            end
        });
        u17.__Own = HeldVoices.All;
        u1.Lean.Setup({
            Release0 = 0.07,
            SetVol = setVol,
            Handles = u28,
            Pools = u17,
            ArmPools = u706.Pools,
            UiPool = u18,
            Release = u1.Release,
            Held = HeldVoices,
            Root = u15,
            Wire = wire,
            Keep = keep,
            Unkeep = u89.Unkeep,
            Dest = u21.Mine,
            Asset = assetOf,
            Report = u1.Report,
            Measured = u1.Lean.Measured,
            Cancel = u1.Cancel,
            Spares = u81,
            Used = u82,
            Loaders = u127,
            Retiring = u83,
            Warm = u96,

            CapNow = function() -- Line: 4920, Name: CapNow
                -- upvalues: Phone (ref), u291 (ref), HeldVoices (ref)
                local v1109 = Phone.Levels[u291.Level];
                local v1110 = #HeldVoices.All;
                local Yield = u291.Yield;
                local v1111;

                if v1109 then
                    v1111 = u291.Cap(v1109);
                else
                    v1111 = v1109;
                end;

                return v1109, v1110, Yield, v1111;
            end,

            Now = function() -- Line: 4924, Name: Now
                -- upvalues: u16 (ref)
                return u16;
            end,

            Has = function(p1112) -- Line: 4927, Name: Has
                -- upvalues: u22 (ref)
                return u22.ReadyAt[p1112] ~= nil;
            end,

            BandIdle = function() -- Line: 4930, Name: BandIdle
                -- upvalues: u276 (ref), u273 (ref), u16 (ref), u2 (ref)
                local v1113;

                if u276.InUse == 0 and (not u273.Pick or u16 - u273.Pick.T > 1) then
                    v1113 = #u2.List == 0;
                else
                    v1113 = false;
                end;

                return v1113;
            end,

            ProbeHeard = function() -- Line: 4933, Name: ProbeHeard
                -- upvalues: u273 (ref)
                return u273.Heard > 0;
            end
        });
        u1.Lean.On = true;
        HeldVoices.Lean = true;
    end;

    if u226 then
        u291.Floor = Phone.TouchFloor;
        setMixLevel(Phone.TouchLevel, success and "console" or "touch");
        u273.Lead = math.max(u273.Lead, Probe.TouchStart);
    end;

    SfxBoard.Start();
    u976.Build();
    RunService.Heartbeat:Connect(update);
    task.spawn(function() -- Line: 4948
        -- upvalues: u22 (ref), SampleBanks (ref), u127 (ref), u14 (ref), setStatus (ref)
        local success2, result2 = pcall(u22.Run);

        if not success2 then
            warn("[JBS] the sound loader failed, loading everything at once:", result2);

            for i in SampleBanks.Files do
                u22.Start(i);
                task.spawn(function() -- Line: 4954
                    -- upvalues: i (copy), u127 (ref), u14 (ref), SampleBanks (ref), u22 (ref)
                    while true do
                        local v1114 = i;
                        local v1115 = u127[v1114];
                        local v1116;

                        if v1115 == nil then
                            v1116 = false;
                        else
                            v1116 = false;
                            local Asset = v1115.Asset;
                            local v1117 = u14[v1114];

                            if not v1117 then
                                local v1118 = SampleBanks.Files[v1114] or SampleBanks.LayerFiles[v1114];

                                if v1118.Cloud == "" then
                                    v1117 = v1118.Local;
                                else
                                    v1117 = v1118.Cloud;
                                end;

                                u14[v1114] = v1117;
                            end;

                            if Asset == v1117 then
                                v1116 = v1115.IsReady == true;
                            end;
                        end;

                        if v1116 then
                            u22.Came(i);

                            return;
                        end;

                        task.wait(0.25);
                    end;
                end);
            end;

            setStatus("Partial", {}, 0);
        end;
    end);
    task.delay(3, u1.RefreshEmitters);
    workspace.DescendantAdded:Connect(function(p1119) -- Line: 4966
        -- upvalues: u1 (ref)
        if p1119.Name == "Markers" then
            task.delay(1, u1.RefreshEmitters);
        end;
    end);
end;

return u1;